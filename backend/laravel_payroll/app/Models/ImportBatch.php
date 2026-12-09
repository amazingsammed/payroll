<?php

namespace App\Models;

use App\Models\Concerns\BelongsToBusiness;

class ImportBatch extends BaseModel
{
    use BelongsToBusiness;

    protected function casts(): array
    {
        return ['mapping' => 'array', 'options' => 'array', 'completed_at' => 'datetime'];
    }

    public function errors()
    {
        return $this->hasMany(ImportError::class);
    }
}
