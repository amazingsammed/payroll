<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\ImportBatch;
use App\Services\ImportExport\ImportService;
use App\Support\TenantContext;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ImportController extends ApiController
{
    public function __construct(private readonly ImportService $imports) {}

    public function types(): JsonResponse
    {
        return $this->ok(collect(ImportService::TYPES)->map(fn ($columns, $type) => [
            'type' => $type,
            'columns' => $columns,
        ])->values());
    }

    public function template(string $type)
    {
        if (! isset(ImportService::TYPES[$type])) {
            abort(404, 'Unknown import type.');
        }

        $headers = ImportService::TYPES[$type];
        $filename = $type.'-import-template.csv';

        return response()->streamDownload(function () use ($headers) {
            $out = fopen('php://output', 'w');
            fputcsv($out, $headers);
            fputcsv($out, array_fill(0, count($headers), ''));
            fclose($out);
        }, $filename, ['Content-Type' => 'text/csv']);
    }

    public function index(Request $request): JsonResponse
    {
        $query = ImportBatch::query()->withCount('errors');

        if ($request->filled('type')) {
            $query->where('type', $request->string('type'));
        }

        return $this->ok($query->orderByDesc('id')->paginate(25));
    }

    public function upload(Request $request): JsonResponse
    {
        $data = $request->validate([
            'type' => ['required', 'string'],
            'file' => ['required', 'file', 'mimes:csv,txt,xlsx,xls,json', 'max:51200'],
            'mapping' => ['nullable', 'string'],
            'options' => ['nullable', 'string'],
        ]);

        if (! isset(ImportService::TYPES[$data['type']])) {
            return $this->fail('Unknown import type.', 422);
        }

        $mapping = $request->input('mapping') ? json_decode($request->input('mapping'), true) : null;
        $options = $request->input('options') ? json_decode($request->input('options'), true) : null;

        if ($request->input('mapping') && ! is_array($mapping)) {
            return $this->fail('The column mapping must be a valid JSON object.', 422);
        }

        $file = $request->file('file');
        $path = $file->store('imports/raw', 'local');

        $batch = ImportBatch::query()->create([
            'bus_id' => app(TenantContext::class)->requireId(),
            'type' => $data['type'],
            'original_filename' => $file->getClientOriginalName(),
            'stored_path' => $path,
            'status' => 'uploaded',
            'mapping' => $mapping,
            'options' => $options,
            'created_by' => $request->user()->id,
        ]);

        try {
            $result = $this->imports->validate($batch);
        } catch (\Throwable $exception) {
            $batch->forceFill(['status' => 'failed'])->save();

            return $this->fail('The file could not be parsed: '.$exception->getMessage(), 422);
        }

        return $this->created(array_merge(['batch' => $batch->fresh()], $result), 'File uploaded and validated. Review errors before committing.');
    }

    public function show(ImportBatch $batch): JsonResponse
    {
        return $this->ok([
            'batch' => $batch,
            'errors' => $batch->errors()->orderBy('row_number')->limit(500)->get(),
        ]);
    }

    public function commit(ImportBatch $batch): JsonResponse
    {
        try {
            $result = $this->imports->commit($batch);
        } catch (\Throwable $exception) {
            return $this->fail($exception->getMessage(), 422);
        }

        return $this->ok(array_merge($result, ['batch' => $batch->fresh()]), 'Import committed.');
    }

    public function downloadOriginal(ImportBatch $batch)
    {
        if (! Storage::disk('local')->exists($batch->stored_path)) {
            abort(404, 'Original import file is missing.');
        }

        return Storage::disk('local')->download($batch->stored_path, $batch->original_filename);
    }
}
