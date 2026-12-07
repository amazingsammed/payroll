<?php

namespace App\Http\Controllers\Api\V1;

use App\Models\AuditLog;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class AuditController extends ApiController
{
    public function index(Request $request): JsonResponse
    {
        $query = AuditLog::query()->with(['user:id,name,email', 'employee:id,employee_number,first_name,last_name']);

        foreach (['module', 'action', 'auditable_type', 'auditable_id', 'user_id', 'employee_id'] as $filter) {
            if ($request->filled($filter)) {
                $query->where($filter, $request->input($filter));
            }
        }
        if ($request->filled('from')) {
            $query->whereDate('created_at', '>=', $request->date('from'));
        }
        if ($request->filled('to')) {
            $query->whereDate('created_at', '<=', $request->date('to'));
        }
        if ($search = $request->string('search')->toString()) {
            $query->where(fn ($q) => $q->where('module', 'like', "%{$search}%")->orWhere('action', 'like', "%{$search}%"));
        }

        return $this->ok($query->orderByDesc('id')->paginate(50));
    }

    public function show(AuditLog $auditLog): JsonResponse
    {
        return $this->ok($auditLog->load(['user:id,name,email', 'employee']));
    }

    public function modules(): JsonResponse
    {
        return $this->ok(AuditLog::query()->select('module')->distinct()->orderBy('module')->pluck('module'));
    }
}
