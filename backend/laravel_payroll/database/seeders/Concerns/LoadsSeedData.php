<?php

namespace Database\Seeders\Concerns;

use JsonException;
use RuntimeException;

trait LoadsSeedData
{
    /**
     * Load a JSON seed data file from database/seeders/data.
     *
     * @return array<int|string, mixed>
     *
     * @throws JsonException
     */
    protected function loadSeedData(string $file): array
    {
        $path = database_path('seeders/data/'.$file);

        if (! is_file($path)) {
            throw new RuntimeException("Seed data file [{$file}] was not found at [{$path}].");
        }

        $data = json_decode((string) file_get_contents($path), true, flags: JSON_THROW_ON_ERROR);

        if (! is_array($data)) {
            throw new RuntimeException("Seed data file [{$file}] must contain a JSON object or array.");
        }

        return $data;
    }
}
