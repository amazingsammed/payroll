<?php

namespace Database\Seeders;

use App\Models\Branch;
use App\Models\BusinessUnit;
use App\Models\CostCentre;
use App\Models\Department;
use App\Models\LegalEntity;
use App\Models\Organization;
use App\Models\Project;
use Database\Seeders\Concerns\LoadsSeedData;
use Illuminate\Database\Seeder;
use Illuminate\Support\Arr;

class BusinessSeeder extends Seeder
{
    use LoadsSeedData;

    public function run(): void
    {
        $data = $this->loadSeedData('businesses.json');

        $organizations = [];
        foreach ($data['organizations'] as $row) {
            $organizations[$row['code']] = Organization::query()->updateOrCreate(
                ['code' => $row['code']],
                Arr::except($row, ['code'])
            );
        }

        $legalEntities = [];
        foreach ($data['legal_entities'] as $row) {
            $org = $organizations[$row['organization']];
            $legalEntities[$row['code']] = LegalEntity::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['organization', 'code']) + ['organization_id' => $org->id]
            );
        }

        $branches = [];
        foreach ($data['branches'] as $row) {
            $org = $organizations[$row['organization']];
            $entity = $legalEntities[$row['legal_entity']] ?? null;
            $branches[$row['code']] = Branch::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['organization', 'legal_entity', 'code']) + [
                    'organization_id' => $org->id,
                    'legal_entity_id' => $entity?->id,
                ]
            );
        }

        $departments = [];
        foreach ($data['departments'] as $row) {
            $org = $organizations[$row['organization']];
            $branch = $branches[$row['branch']] ?? null;
            $departments[$row['code']] = Department::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['organization', 'branch', 'code']) + [
                    'organization_id' => $org->id,
                    'branch_id' => $branch?->id,
                ]
            );
        }

        foreach ($data['cost_centres'] as $row) {
            $org = $organizations[$row['organization']];
            $branch = $branches[$row['branch']] ?? null;
            $department = $departments[$row['department']] ?? null;

            CostCentre::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['organization', 'branch', 'department', 'code']) + [
                    'organization_id' => $org->id,
                    'branch_id' => $branch?->id,
                    'department_id' => $department?->id,
                ]
            );
        }

        foreach ($data['business_units'] as $row) {
            $org = $organizations[$row['organization']];

            BusinessUnit::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['organization', 'code']) + ['organization_id' => $org->id]
            );
        }

        foreach ($data['projects'] as $row) {
            $org = $organizations[$row['organization']];
            $branch = $branches[$row['branch']] ?? null;

            Project::query()->updateOrCreate(
                ['organization_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['organization', 'branch', 'code']) + [
                    'organization_id' => $org->id,
                    'branch_id' => $branch?->id,
                ]
            );
        }
    }
}
