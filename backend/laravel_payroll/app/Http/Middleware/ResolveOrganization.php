<?php

namespace App\Http\Middleware;

use App\Support\TenantContext;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class ResolveOrganization
{
    public function handle(Request $request, Closure $next): Response
    {
        $user = $request->user();

        if (! $user) {
            return response()->json(['success' => false, 'message' => 'Unauthenticated.'], 401);
        }

        $requested = $request->header('X-Organization-Id');
        $memberships = \Illuminate\Support\Facades\DB::table('organization_user')
            ->where('user_id', $user->id)
            ->where('status', 'active')
            ->pluck('organization_id');

        if ($memberships->isEmpty() && $user->organization_id) {
            $memberships = collect([$user->organization_id]);
        }

        if ($memberships->isEmpty()) {
            return response()->json(['success' => false, 'message' => 'You do not belong to any organization.'], 403);
        }

        $organizationId = $requested ? (int) $requested : null;

        if ($organizationId && ! $memberships->contains($organizationId)) {
            return response()->json(['success' => false, 'message' => 'You do not have access to the requested organization.'], 403);
        }

        $organizationId ??= $user->organization_id && $memberships->contains($user->organization_id)
            ? $user->organization_id
            : $memberships->first();

        app(TenantContext::class)->set($organizationId);

        return $next($request);
    }
}
