<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\LoginHistory;
use App\Models\User;
use App\Support\TenantContext;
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

        $businessId = $user->bus_id ?? $user->businesses()->value('businesses.id');

        return $this->ok([
            'token' => $token,
            'token_type' => 'Bearer',
            'user' => $this->userPayload($user, $businessId),
        ], 'Signed in successfully.');
    }

    public function me(Request $request): JsonResponse
    {
        return $this->ok($this->userPayload($request->user(), $request->user()->currentBusinessId()));
    }

    public function logout(Request $request): JsonResponse
    {
        $request->user()->currentAccessToken()?->delete();

        return $this->ok(null, 'Signed out.');
    }

    public function businesses(Request $request): JsonResponse
    {
        $businesses = $request->user()->businesses()
            ->select('businesses.id', 'businesses.name', 'businesses.code', 'businesses.slug', 'businesses.base_currency', 'businesses.country_code')
            ->get()
            ->map(fn ($business) => [
                'id' => $business->id,
                'name' => $business->name,
                'code' => $business->code,
                'slug' => $business->slug,
                'currency' => $business->base_currency,
                'country_code' => $business->country_code,
                'is_default' => (bool) $business->pivot->is_default,
            ]);

        return $this->ok($businesses);
    }

    public function switchBusiness(Request $request): JsonResponse
    {
        $data = $request->validate(['bus_id' => ['required', 'integer']]);
        $user = $request->user();

        $membership = DB::table('business_user')
            ->where('user_id', $user->id)
            ->where('bus_id', $data['bus_id'])
            ->where('status', 'active')
            ->first();

        if (! $membership) {
            return $this->fail('You do not have access to that business.', 403);
        }

        DB::table('business_user')->where('user_id', $user->id)->update(['is_default' => false]);
        DB::table('business_user')->where('id', $membership->id)->update(['is_default' => true]);
        $user->forceFill(['bus_id' => $data['bus_id']])->save();

        app(TenantContext::class)->set((int) $data['bus_id']);

        return $this->ok($this->userPayload($user->fresh(), (int) $data['bus_id']), 'Business switched.');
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

        return $this->ok($this->userPayload($user->fresh(), $user->currentBusinessId()), 'Profile updated.');
    }

    private function userPayload(User $user, ?int $businessId): array
    {
        $roles = $user->rolesForBusiness($businessId);

        return [
            'id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'phone' => $user->phone,
            'bus_id' => $businessId,
            'employee_id' => $user->employee?->id,
            'roles' => $roles->map(fn ($role) => ['id' => $role->id, 'name' => $role->name, 'slug' => $role->slug])->values(),
            'permissions' => $user->permissionSlugs($businessId),
            'businesses' => $user->businesses()->pluck('businesses.id')->all(),
        ];
    }
}
