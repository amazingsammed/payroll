<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\LoginHistory;
use App\Models\Permission;
use App\Models\Role;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class UserController extends ApiController
{
    public function index(Request $request): JsonResponse
    {
        $orgId = app(\App\Support\TenantContext::class)->requireId();
        $users = User::query()
            ->where(function ($query) use ($orgId) {
                $query->whereHas('organizations', fn ($q) => $q->where('organizations.id', $orgId))
                    ->orWhere('organization_id', $orgId);
            })
            ->with('roles')
            ->orderBy('name')
            ->get()
            ->map(function (User $user) use ($orgId) {
                return [
                    'id' => $user->id,
                    'name' => $user->name,
                    'email' => $user->email,
                    'phone' => $user->phone,
                    'is_active' => $user->is_active,
                    'last_login_at' => $user->last_login_at?->toIso8601String(),
                    'employee_id' => $user->employee?->id,
                    'roles' => $user->rolesForOrganization($orgId)->map(fn ($role) => ['id' => $role->id, 'name' => $role->name, 'slug' => $role->slug])->values(),
                ];
            });

        return $this->ok($users);
    }

    public function store(Request $request): JsonResponse
    {
        $orgId = app(\App\Support\TenantContext::class)->requireId();
        $data = $request->validate([
            'name' => ['required', 'string', 'max:120'],
            'email' => ['required', 'email', 'max:160', 'unique:users,email'],
            'phone' => ['nullable', 'string', 'max:32'],
            'password' => ['required', 'string', 'min:8'],
            'role_ids' => ['required', 'array', 'min:1'],
            'role_ids.*' => ['integer', Rule::exists('roles', 'id')->where('organization_id', $orgId)],
            'employee_id' => ['nullable', 'integer', 'exists:employees,id'],
        ]);

        $user = DB::transaction(function () use ($data, $orgId) {
            $user = User::query()->create([
                'name' => $data['name'],
                'email' => $data['email'],
                'phone' => $data['phone'] ?? null,
                'password' => Hash::make($data['password']),
                'organization_id' => $orgId,
                'is_active' => true,
                'email_verified_at' => now(),
            ]);

            $user->organizations()->attach($orgId, ['is_default' => true, 'status' => 'active']);

            $roles = [];
            foreach ($data['role_ids'] as $roleId) {
                $roles[$roleId] = ['organization_id' => $orgId];
            }
            $user->roles()->attach($roles);

            if (! empty($data['employee_id'])) {
                \App\Models\Employee::query()->whereKey($data['employee_id'])->update(['user_id' => $user->id]);
            }

            return $user;
        });

        return $this->created($this->payload($user, $orgId), 'User created.');
    }

    public function update(Request $request, User $user): JsonResponse
    {
        $orgId = app(\App\Support\TenantContext::class)->requireId();
        $data = $request->validate([
            'name' => ['sometimes', 'string', 'max:120'],
            'phone' => ['nullable', 'string', 'max:32'],
            'is_active' => ['sometimes', 'boolean'],
            'role_ids' => ['sometimes', 'array'],
            'role_ids.*' => ['integer', Rule::exists('roles', 'id')->where('organization_id', $orgId)],
        ]);

        DB::transaction(function () use ($data, $user, $orgId) {
            $user->update(collect($data)->only(['name', 'phone', 'is_active'])->all());

            if (isset($data['role_ids'])) {
                $roles = [];
                foreach ($data['role_ids'] as $roleId) {
                    $roles[$roleId] = ['organization_id' => $orgId];
                }
                $user->roles()->detach();
                $user->roles()->attach($roles);
            }

            if (isset($data['is_active']) && ! $data['is_active']) {
                $user->tokens()->delete();
            }
        });

        return $this->ok($this->payload($user->fresh(), $orgId), 'User updated.');
    }

    public function roles(): JsonResponse
    {
        return $this->ok(Role::query()->with('permissions:id,slug,name,module')->orderBy('name')->get());
    }

    public function storeRole(Request $request): JsonResponse
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:120'],
            'slug' => ['required', 'string', 'max:64'],
            'description' => ['nullable', 'string'],
            'permission_ids' => ['nullable', 'array'],
            'permission_ids.*' => ['integer', 'exists:permissions,id'],
        ]);

        $role = Role::query()->create([
            'organization_id' => app(\App\Support\TenantContext::class)->requireId(),
            'name' => $data['name'],
            'slug' => $data['slug'],
            'description' => $data['description'] ?? null,
            'is_system' => false,
        ]);
        $role->permissions()->sync($data['permission_ids'] ?? []);

        return $this->created($role->load('permissions'), 'Role created.');
    }

    public function permissions(): JsonResponse
    {
        return $this->ok(Permission::query()->orderBy('module')->orderBy('slug')->get());
    }

    public function loginHistory(Request $request, User $user): JsonResponse
    {
        return $this->ok(LoginHistory::query()->where('user_id', $user->id)->orderByDesc('id')->limit(100)->get());
    }

    public function revokeSessions(Request $request, User $user): JsonResponse
    {
        $user->tokens()->delete();

        return $this->ok(null, 'All API sessions revoked.');
    }

    private function payload(User $user, int $orgId): array
    {
        return [
            'id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'phone' => $user->phone,
            'is_active' => $user->is_active,
            'employee_id' => $user->employee?->id,
            'roles' => $user->rolesForOrganization($orgId)->map(fn ($role) => ['id' => $role->id, 'name' => $role->name, 'slug' => $role->slug])->values(),
        ];
    }
}
