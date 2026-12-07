<?php

namespace App\Models;

class ImportError extends BaseModel
{
    protected function casts(): array
    {
        return ['row_data' => 'array'];
    }
}
