<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\ExportJob;
use App\Models\ExportTemplate;
use App\Services\ImportExport\ExportService;
use App\Support\TenantContext;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\Rule;

class ExportController extends ApiController
{
    public const TYPES = [
        'payroll-register', 'paye-schedule', 'ssnit-schedule', 'employee-register',
        'journal-lines', 'trial-balance', 'dimension-analysis', 'loan-balances', 'budget-variance',
    ];

    public function __construct(private readonly ExportService $exports) {}

    public function index(Request $request): JsonResponse
    {
        return $this->ok(ExportJob::query()
            ->when($request->filled('type'), fn ($q) => $q->where('type', $request->string('type')))
            ->orderByDesc('id')->paginate(25));
    }

    public function types(): JsonResponse
    {
        return $this->ok(self::TYPES);
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'type' => ['required', Rule::in(self::TYPES)],
            'format' => ['required', Rule::in(['csv', 'xlsx', 'json'])],
            'filters' => ['nullable', 'array'],
        ]);

        $job = ExportJob::query()->create([
            'bus_id' => app(TenantContext::class)->requireId(),
            'type' => $data['type'],
            'format' => $data['format'],
            'filters' => $data['filters'] ?? [],
            'status' => 'processing',
            'created_by' => $request->user()->id,
        ]);

        try {
            $this->exports->generate($job);
        } catch (\Throwable $exception) {
            $job->forceFill(['status' => 'failed'])->save();

            return $this->fail('Export failed: '.$exception->getMessage(), 422);
        }

        return $this->created([
            'job' => $job->fresh(),
            'download_url' => route('api.exports.download', $job->id),
        ], 'Export generated.');
    }

    public function download(ExportJob $job)
    {
        if ($job->status !== 'completed' || ! $job->file_path || ! Storage::disk('local')->exists($job->file_path)) {
            abort(404, 'Export file not found.');
        }

        return Storage::disk('local')->download($job->file_path);
    }

    public function templates(): JsonResponse
    {
        return $this->ok(ExportTemplate::query()->orderBy('name')->get());
    }

    public function storeTemplate(Request $request): JsonResponse
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:120'],
            'type' => ['required', Rule::in(self::TYPES)],
            'columns' => ['required', 'array', 'min:1'],
            'filters' => ['nullable', 'array'],
            'schedule' => ['nullable', 'string', 'max:32'],
        ]);

        return $this->created(ExportTemplate::query()->create(array_merge($data, ['is_active' => true])), 'Export template created.');
    }
}
