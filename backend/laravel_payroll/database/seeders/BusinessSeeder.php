<?php

namespace Database\Seeders;

use App\Models\Branch;
use App\Models\Business;
use App\Models\BusinessUnit;
use App\Models\CostCentre;
use App\Models\Department;
use App\Models\LegalEntity;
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

        $businesses = [];
        foreach ($data['businesses'] as $row) {
            $businesses[$row['code']] = Business::query()->updateOrCreate(
                ['code' => $row['code']],
                Arr::except($row, ['code'])
            );
        }

        $legalEntities = [];
        foreach ($data['legal_entities'] as $row) {
            $org = $businesses[$row['business']];
            $legalEntities[$row['code']] = LegalEntity::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['business', 'code']) + ['bus_id' => $org->id]
            );
        }

        $branches = [];
        foreach ($data['branches'] as $row) {
            $org = $businesses[$row['business']];
            $entity = $legalEntities[$row['legal_entity']] ?? null;
            $branches[$row['code']] = Branch::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['business', 'legal_entity', 'code']) + [
                    'bus_id' => $org->id,
                    'legal_entity_id' => $entity?->id,
                ]
            );
        }

        $departments = [];
        foreach ($data['departments'] as $row) {
            $org = $businesses[$row['business']];
            $branch = $branches[$row['branch']] ?? null;
            $departments[$row['code']] = Department::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['business', 'branch', 'code']) + [
                    'bus_id' => $org->id,
                    'branch_id' => $branch?->id,
                ]
            );
        }

        foreach ($data['cost_centres'] as $row) {
            $org = $businesses[$row['business']];
            $branch = $branches[$row['branch']] ?? null;
            $department = $departments[$row['department']] ?? null;

            CostCentre::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['business', 'branch', 'department', 'code']) + [
                    'bus_id' => $org->id,
                    'branch_id' => $branch?->id,
                    'department_id' => $department?->id,
                ]
            );
        }

        foreach ($data['business_units'] as $row) {
            $org = $businesses[$row['business']];

            BusinessUnit::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['business', 'code']) + ['bus_id' => $org->id]
            );
        }

        foreach ($data['projects'] as $row) {
            $org = $businesses[$row['business']];
            $branch = $branches[$row['branch']] ?? null;

            Project::query()->updateOrCreate(
                ['bus_id' => $org->id, 'code' => $row['code']],
                Arr::except($row, ['business', 'branch', 'code']) + [
                    'bus_id' => $org->id,
                    'branch_id' => $branch?->id,
                ]
            );
        }
    }
}
