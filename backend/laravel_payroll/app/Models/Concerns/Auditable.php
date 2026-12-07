<?php

namespace App\Models\Concerns;

use App\Models\AuditLog;
use App\Support\TenantContext;

trait Auditable
{
    protected static function bootAuditable(): void
    {
        static::created(function ($model) {
            static::writeAudit($model, 'created', null, $model->getAttributes());
        });

        static::updated(function ($model) {
            static::writeAudit($model, 'updated', $model->getOriginal(), $model->getChanges());
        });

        static::deleted(function ($model) {
            static::writeAudit($model, 'deleted', $model->getOriginal(), null);
        });
    }

    protected static function writeAudit($model, string $action, ?array $old, ?array $new): void
    {
        $tenant = app(TenantContext::class);
        if (! $tenant->has()) {
            return;
        }

        $hidden = ['password', 'remember_token', 'two_factor_secret', 'two_factor_recovery_codes', 'api_key_hash'];
        $clean = function (?array $values) use ($hidden) {
            if ($values === null) {
                return null;
            }
            foreach ($hidden as $key) {
                unset($values[$key]);
            }

            return $values;
        };

        AuditLog::query()->create([
            'organization_id' => $model->organization_id ?? $tenant->id(),
            'user_id' => auth()->id(),
            'employee_id' => $model instanceof \App\Models\Employee ? $model->id : ($model->employee_id ?? null),
            'module' => $model->auditModule ?? strtolower(class_basename($model)),
            'action' => $action,
            'auditable_type' => $model::class,
            'auditable_id' => $model->getKey(),
            'old_values' => $clean($old),
            'new_values' => $clean($new),
            'ip_address' => request()?->ip(),
            'user_agent' => request()?->userAgent(),
            'source' => app()->runningInConsole() ? 'system' : 'api',
        ]);
    }
}
