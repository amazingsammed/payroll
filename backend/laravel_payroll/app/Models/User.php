<?php

namespace App\Models;

use Database\Factories\UserFactory;
use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Attributes\Hidden;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Support\Carbon;
use Illuminate\Support\Str;
use Laravel\Fortify\Contracts\PasskeyUser;
use Laravel\Fortify\PasskeyAuthenticatable;
use Laravel\Fortify\TwoFactorAuthenticatable;
use Laravel\Sanctum\HasApiTokens;

/**
 * @property int $id
 * @property string $name
 * @property string $email
 * @property Carbon|null $email_verified_at
 * @property string $password
 * @property string|null $two_factor_secret
 * @property string|null $two_factor_recovery_codes
 * @property Carbon|null $two_factor_confirmed_at
 * @property string|null $remember_token
 * @property Carbon|null $created_at
 * @property Carbon|null $updated_at
 */
#[Fillable(['name', 'email', 'password', 'organization_id', 'phone', 'is_active', 'locale'])]
#[Hidden(['password', 'two_factor_secret', 'two_factor_recovery_codes', 'remember_token'])]
class User extends Authenticatable implements MustVerifyEmail, PasskeyUser
{
    /** @use HasFactory<UserFactory> */
    use HasApiTokens, HasFactory, Notifiable, PasskeyAuthenticatable, TwoFactorAuthenticatable;

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
            'is_active' => 'boolean',
            'last_login_at' => 'datetime',
        ];
    }

    /**
     * Get the user's initials
     */
    public function initials(): string
    {
        $initials = Str::initials($this->name, true);

        return Str::length($initials) > 1
            ? Str::substr($initials, 0, 1).Str::substr($initials, -1)
            : $initials;
    }

    public function organizations()
    {
        return $this->belongsToMany(Organization::class, 'organization_user')
            ->withPivot(['is_default', 'status'])
            ->withTimestamps();
    }

    public function roles()
    {
        return $this->belongsToMany(Role::class, 'role_user')
            ->withPivot(['organization_id'])
            ->withTimestamps();
    }

    public function employee()
    {
        return $this->hasOne(Employee::class);
    }

    public function currentOrganizationId(): ?int
    {
        return app(\App\Support\TenantContext::class)->id() ?? $this->organization_id;
    }

    public function rolesForOrganization(?int $organizationId = null): \Illuminate\Support\Collection
    {
        $organizationId ??= $this->currentOrganizationId();

        return $this->roles
            ->where('pivot.organization_id', $organizationId)
            ->values();
    }

    public function hasPermission(string $permission, ?int $organizationId = null): bool
    {
        $organizationId ??= $this->currentOrganizationId();
        $roles = $this->rolesForOrganization($organizationId);

        if ($roles->contains(fn (Role $role) => $role->slug === 'super_admin')) {
            return true;
        }

        $roleIds = $roles->pluck('id');

        return \Illuminate\Support\Facades\DB::table('permission_role')
            ->join('permissions', 'permissions.id', '=', 'permission_role.permission_id')
            ->whereIn('permission_role.role_id', $roleIds)
            ->where('permissions.slug', $permission)
            ->exists();
    }

    public function permissionSlugs(?int $organizationId = null): array
    {
        $organizationId ??= $this->currentOrganizationId();
        $roles = $this->rolesForOrganization($organizationId);

        if ($roles->contains(fn (Role $role) => $role->slug === 'super_admin')) {
            return Permission::query()->pluck('slug')->all();
        }

        return \Illuminate\Support\Facades\DB::table('permission_role')
            ->join('permissions', 'permissions.id', '=', 'permission_role.permission_id')
            ->whereIn('permission_role.role_id', $roles->pluck('id'))
            ->distinct()
            ->pluck('permissions.slug')
            ->all();
    }
}
