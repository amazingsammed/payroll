<?php

namespace App\Models;

use App\Models\Concerns\BelongsToOrganization;

class ImportBatch extends BaseModel
{
    use BelongsToOrganization;

    protected function casts(): array
    {
        return ['mapping' => 'array', 'options' => 'array', 'completed_at' => 'datetime'];
    }

    public function errors()
    {
        return $this->hasMany(ImportError::class);
    }
}
