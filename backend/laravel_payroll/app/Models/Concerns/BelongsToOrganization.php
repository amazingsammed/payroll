<?php

namespace App\Models\Concerns;

use App\Support\TenantContext;
use Illuminate\Database\Eloquent\Builder;

trait BelongsToOrganization
{
    protected static function bootBelongsToOrganization(): void
    {
        static::addGlobalScope('organization', function (Builder $builder) {
            $tenant = app(TenantContext::class);
            if ($tenant->has()) {
                $builder->where($builder->getModel()->getTable().'.organization_id', $tenant->id());
            }
        });

        static::creating(function ($model) {
            $tenant = app(TenantContext::class);
            if ($model->organization_id === null && $tenant->has()) {
                $model->organization_id = $tenant->id();
            }
        });
    }
}
