<?php

namespace App\Models;

class ApprovalWorkflow extends BaseModel
{
    protected function casts(): array
    {
        return ['levels' => 'array', 'is_active' => 'bool'];
    }
}
