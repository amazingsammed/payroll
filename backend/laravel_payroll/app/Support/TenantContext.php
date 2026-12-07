<?php

namespace App\Support;

class TenantContext
{
    private ?int $organizationId = null;

    public function set(?int $organizationId): void
    {
        $this->organizationId = $organizationId;
    }

    public function id(): ?int
    {
        return $this->organizationId;
    }

    public function has(): bool
    {
        return $this->organizationId !== null;
    }

    public function requireId(): int
    {
        if ($this->organizationId === null) {
            throw new \RuntimeException('No organization context has been resolved for this request.');
        }

        return $this->organizationId;
    }
}
