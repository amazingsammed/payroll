<?php

namespace App\Http\Middleware;

use App\Support\TenantContext;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Symfony\Component\HttpFoundation\Response;

class ResolveBusiness
{
    public function handle(Request $request, Closure $next): Response
    {
        $user = $request->user();

        if (! $user) {
            return response()->json(['success' => false, 'message' => 'Unauthenticated.'], 401);
        }

        $requested = $request->header('X-Business-Id');
        $memberships = DB::table('business_user')
            ->where('user_id', $user->id)
            ->where('status', 'active')
            ->pluck('bus_id');

        if ($memberships->isEmpty() && $user->bus_id) {
            $memberships = collect([$user->bus_id]);
        }

        if ($memberships->isEmpty()) {
            return response()->json(['success' => false, 'message' => 'You do not belong to any business.'], 403);
        }

        $businessId = $requested ? (int) $requested : null;

        if ($businessId && ! $memberships->contains($businessId)) {
            return response()->json(['success' => false, 'message' => 'You do not have access to the requested business.'], 403);
        }

        $businessId ??= $user->bus_id && $memberships->contains($user->bus_id)
            ? $user->bus_id
            : $memberships->first();

        app(TenantContext::class)->set($businessId);

        return $next($request);
    }
}
