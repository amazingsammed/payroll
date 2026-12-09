<?php

namespace Database\Seeders;

use App\Models\AnalysisCode;
use App\Models\AnalysisCodeDimension;
use App\Models\Branch;
use App\Models\Department;
use App\Models\Organization;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;

class AnalysisCodeSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $org = Organization::query()->orderBy('id')->firstOrFail();

        foreach ($this->loadSeedData('analysis_codes.json') as $row) {
            $code = AnalysisCode::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $row['code']],
                [
                    'name' => $row['name'],
                    'description' => $row['description'] ?? null,
                    'is_active' => $row['is_active'] ?? true,
                ]
            );

            foreach ($row['dimensions'] as $index => $dimension) {
                AnalysisCodeDimension::query()->updateOrCreate(
                    ['analysis_code_id' => $code->id, 'code' => $dimension['code']],
                    [
                        'organization_id' => $org->id,
                        'name' => $dimension['name'],
                        'sort_order' => $dimension['sort_order'] ?? $index,
                        'is_active' => $dimension['is_active'] ?? true,
                        'metadata' => $this->metadataFor($org, $row['code'], $dimension['code']),
                    ]
                );
            }
        }
    }

    /**
     * Link mirrored dropdown values back to their organization records.
     *
     * @return array<string, int>|null
     */
    private function metadataFor(Organization $org, string $code, string $valueCode): ?array
    {
        if ($code === 'department') {
            $department = Department::query()
                ->where('organization_id', $org->id)
                ->where('code', $valueCode)
                ->first();

            return $department ? ['department_id' => $department->id] : null;
        }

        if ($code === 'branch') {
            $branch = Branch::query()
                ->where('organization_id', $org->id)
                ->where('code', $valueCode)
                ->first();

            return $branch ? ['branch_id' => $branch->id] : null;
        }

        return null;
    }
}
