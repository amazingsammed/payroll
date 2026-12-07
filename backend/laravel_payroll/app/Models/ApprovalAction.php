<?php

namespace App\Models;

class ApprovalAction extends BaseModel
{
    protected function casts(): array
    {
        return ['acted_at' => 'datetime'];
    }

    public function request()
    {
        return $this->belongsTo(ApprovalRequest::class, 'approval_request_id');
    }
}
