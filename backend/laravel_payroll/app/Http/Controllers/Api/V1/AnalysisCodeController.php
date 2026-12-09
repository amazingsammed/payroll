<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\AnalysisCode;
use App\Models\AnalysisCodeDimension;
use App\Support\TenantContext;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class AnalysisCodeController extends ApiController
{
    public function index(): JsonResponse
    {
        return $this->ok(
            AnalysisCode::query()
                ->with('dimensions')
                ->orderBy('name')
                ->get()
        );
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'code' => [
                'required',
                'string',
                'max:48',
                Rule::unique('analysis_codes', 'code')
                    ->where('organization_id', app(TenantContext::class)->requireId()),
            ],
            'name' => ['required', 'string', 'max:160'],
            'description' => ['nullable', 'string'],
            'is_active' => ['sometimes', 'boolean'],
        ]);

        return $this->created(AnalysisCode::query()->create($data), 'Analysis code created.');
    }

    public function update(Request $request, AnalysisCode $analysisCode): JsonResponse
    {
        $data = $request->validate([
            'code' => [
                'sometimes',
                'string',
                'max:48',
                Rule::unique('analysis_codes', 'code')
                    ->where('organization_id', app(TenantContext::class)->requireId())
                    ->ignore($analysisCode->id),
            ],
            'name' => ['sometimes', 'string', 'max:160'],
            'description' => ['nullable', 'string'],
            'is_active' => ['sometimes', 'boolean'],
        ]);

        $analysisCode->update($data);

        return $this->ok($analysisCode->fresh('dimensions'), 'Analysis code updated.');
    }

    public function destroy(AnalysisCode $analysisCode): JsonResponse
    {
        $analysisCode->delete();

        return $this->ok(null, 'Analysis code deleted.');
    }

    public function storeDimension(Request $request, AnalysisCode $analysisCode): JsonResponse
    {
        $data = $request->validate([
            'code' => [
                'required',
                'string',
                'max:64',
                Rule::unique('analysis_code_dimensions', 'code')
                    ->where('analysis_code_id', $analysisCode->id),
            ],
            'name' => ['required', 'string', 'max:160'],
            'sort_order' => ['sometimes', 'integer', 'min:0'],
            'is_active' => ['sometimes', 'boolean'],
            'metadata' => ['nullable', 'array'],
        ]);

        return $this->created($analysisCode->dimensions()->create($data), 'Analysis dimension created.');
    }

    public function updateDimension(Request $request, AnalysisCodeDimension $dimension): JsonResponse
    {
        $data = $request->validate([
            'code' => [
                'sometimes',
                'string',
                'max:64',
                Rule::unique('analysis_code_dimensions', 'code')
                    ->where('analysis_code_id', $dimension->analysis_code_id)
                    ->ignore($dimension->id),
            ],
            'name' => ['sometimes', 'string', 'max:160'],
            'sort_order' => ['sometimes', 'integer', 'min:0'],
            'is_active' => ['sometimes', 'boolean'],
            'metadata' => ['nullable', 'array'],
        ]);

        $dimension->update($data);

        return $this->ok($dimension->fresh(), 'Analysis dimension updated.');
    }

    public function destroyDimension(AnalysisCodeDimension $dimension): JsonResponse
    {
        $dimension->delete();

        return $this->ok(null, 'Analysis dimension deleted.');
    }
}
