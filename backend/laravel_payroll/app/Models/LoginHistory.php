<?php

namespace App\Models;

class LoginHistory extends BaseModel
{
    protected function casts(): array
    {
        return ['successful' => 'boolean', 'logged_in_at' => 'datetime'];
    }
}
