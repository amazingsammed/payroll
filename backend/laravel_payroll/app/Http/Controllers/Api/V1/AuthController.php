<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\LoginHistory;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\ValidationException;

class AuthController extends ApiController
{
    public function login(Request $request): JsonResponse
    {
        $credentials = $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required', 'string'],
            'device_name' => ['nullable', 'string', 'max:120'],
        ]);

        $user = User::query()->where('email', $credentials['email'])->first();

        if (! $user || ! Hash::check($credentials['password'], $user->password)) {
            LoginHistory::query()->create([
                'user_id' => $user?->id,
                'email' => $credentials['email'],
                'ip_address' => $request->ip(),
                'user_agent' => $request->userAgent(),
                'successful' => false,
                'logged_in_at' => now(),
            ]);

            throw ValidationException::withMessages(['email' => ['The provided credentials are incorrect.']]);
        }

        if (! $user->is_active) {
            return $this->fail('This account has been deactivated.', 403);
        }

        $token = $user->createToken($credentials['device_name'] ?? 'web', ['*'])->plainTextToken;

        $user->forceFill(['last_login_at' => now()])->save();

        LoginHistory::query()->create([
            'user_id' => $user->id,
            'email' => $user->email,
            'ip_address' => $request->ip(),
            'user_agent' => $request->userAgent(),
            'successful' => true,
            'logged_in_at' => now(),
        ]);

        $organizationId = $user->organization_id ?? $user->organizations()->value('organizations.id');

        return $this->ok([
            'token' => $token,
            'token_type' => 'Bearer',
            'user' => $this->userPayload($user, $organizationId),
        ], 'Signed in successfully.');
    }

    public function me(Request $request): JsonResponse
    {
        return $this->ok($this->userPayload($request->user(), $request->user()->currentOrganizationId()));
    }

    public function logout(Request $request): JsonResponse
    {
        $request->user()->currentAccessToken()?->delete();

        return $this->ok(null, 'Signed out.');
    }

    public function organizations(Request $request): JsonResponse
    {
        $organizations = $request->user()->organizations()
            ->select('organizations.id', 'organizations.name', 'organizations.code', 'organizations.slug', 'organizations.base_currency', 'organizations.country_code')
            ->get()
            ->map(fn ($organization) => [
                'id' => $organization->id,
                'name' => $organization->name,
                'code' => $organization->code,
                'slug' => $organization->slug,
                'currency' => $organization->base_currency,
                'country_code' => $organization->country_code,
                'is_default' => (bool) $organization->pivot->is_default,
            ]);

        return $this->ok($organizations);
    }

    public function switchOrganization(Request $request): JsonResponse
    {
        $data = $request->validate(['organization_id' => ['required', 'integer']]);
        $user = $request->user();

        $membership = DB::table('organization_user')
            ->where('user_id', $user->id)
            ->where('organization_id', $data['organization_id'])
            ->where('status', 'active')
            ->first();

        if (! $membership) {
            return $this->fail('You do not have access to that organization.', 403);
        }

        DB::table('organization_user')->where('user_id', $user->id)->update(['is_default' => false]);
        DB::table('organization_user')->where('id', $membership->id)->update(['is_default' => true]);
        $user->forceFill(['organization_id' => $data['organization_id']])->save();

        app(\App\Support\TenantContext::class)->set((int) $data['organization_id']);

        return $this->ok($this->userPayload($user->fresh(), (int) $data['organization_id']), 'Organization switched.');
    }

    public function updateProfile(Request $request): JsonResponse
    {
        $data = $request->validate([
            'name' => ['sometimes', 'string', 'max:120'],
            'phone' => ['nullable', 'string', 'max:32'],
            'locale' => ['nullable', 'string', 'max:8'],
            'current_password' => ['required_with:password', 'string'],
            'password' => ['nullable', 'string', 'min:8', 'confirmed'],
        ]);

        $user = $request->user();

        if (! empty($data['password'])) {
            if (! Hash::check($data['current_password'], $user->password)) {
                throw ValidationException::withMessages(['current_password' => ['The current password is incorrect.']]);
            }
            $data['password'] = Hash::make($data['password']);
        }

        $user->forceFill(collect($data)->except(['current_password'])->all())->save();

        return $this->ok($this->userPayload($user->fresh(), $user->currentOrganizationId()), 'Profile updated.');
    }

    private function userPayload(User $user, ?int $organizationId): array
    {
        $roles = $user->rolesForOrganization($organizationId);

        return [
            'id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'phone' => $user->phone,
            'organization_id' => $organizationId,
            'employee_id' => $user->employee?->id,
            'roles' => $roles->map(fn ($role) => ['id' => $role->id, 'name' => $role->name, 'slug' => $role->slug])->values(),
            'permissions' => $user->permissionSlugs($organizationId),
            'organizations' => $user->organizations()->pluck('organizations.id')->all(),
        ];
    }
}
