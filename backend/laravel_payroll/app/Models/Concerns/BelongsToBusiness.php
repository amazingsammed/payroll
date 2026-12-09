<?php

namespace App\Models\Concerns;

use App\Support\TenantContext;
use Illuminate\Database\Eloquent\Builder;

trait BelongsToBusiness
{
    protected static function bootBelongsToBusiness(): void
    {
        static::addGlobalScope('business', function (Builder $builder) {
            $tenant = app(TenantContext::class);
            if ($tenant->has()) {
                $builder->where($builder->getModel()->getTable().'.bus_id', $tenant->id());
            }
        });

        static::creating(function ($model) {
            $tenant = app(TenantContext::class);
            if ($model->bus_id === null && $tenant->has()) {
                $model->bus_id = $tenant->id();
            }
        });
    }
}
