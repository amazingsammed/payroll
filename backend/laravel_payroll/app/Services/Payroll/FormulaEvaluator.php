<?php

namespace App\Services\Payroll;

use InvalidArgumentException;

/**
 * Small, safe arithmetic expression evaluator for payroll formulas.
 *
 * Supports + - * / ( ), numeric literals, named variables and min/max/round.
 * No PHP code is ever evaluated, so stored formulas cannot execute arbitrary code.
 */
class FormulaEvaluator
{
    private array $tokens = [];

    private int $position = 0;

    /**
     * @param  array<string, float|int|string>  $variables
     */
    public function evaluate(string $expression, array $variables = []): float
    {
        $expression = trim($expression);
        if ($expression === '') {
            return 0.0;
        }

        $this->tokens = $this->tokenize($expression);
        $this->position = 0;
        $value = $this->parseExpression($variables);

        if ($this->position < count($this->tokens)) {
            throw new InvalidArgumentException('Unexpected token in payroll formula: '.$this->tokens[$this->position]);
        }

        return $value;
    }

    private function tokenize(string $expression): array
    {
        preg_match_all('/\s*(\d+(?:\.\d+)?|[A-Za-z_][A-Za-z0-9_]*|[+\-*/(),])/', $expression, $matches);

        return $matches[1];
    }

    private function parseExpression(array $variables): float
    {
        $value = $this->parseTerm($variables);

        while ($this->peek() === '+' || $this->peek() === '-') {
            $operator = $this->next();
            $right = $this->parseTerm($variables);
            $value = $operator === '+' ? $value + $right : $value - $right;
        }

        return $value;
    }

    private function parseTerm(array $variables): float
    {
        $value = $this->parseFactor($variables);

        while ($this->peek() === '*' || $this->peek() === '/') {
            $operator = $this->next();
            $right = $this->parseFactor($variables);
            if ($operator === '/' && $right == 0.0) {
                throw new InvalidArgumentException('Division by zero in payroll formula.');
            }
            $value = $operator === '*' ? $value * $right : $value / $right;
        }

        return $value;
    }

    private function parseFactor(array $variables): float
    {
        $token = $this->next();

        if ($token === null) {
            throw new InvalidArgumentException('Unexpected end of payroll formula.');
        }

        if ($token === '(') {
            $value = $this->parseExpression($variables);
            if ($this->next() !== ')') {
                throw new InvalidArgumentException('Missing closing parenthesis in payroll formula.');
            }

            return $value;
        }

        if ($token === '-') {
            return -$this->parseFactor($variables);
        }

        if (is_numeric($token)) {
            return (float) $token;
        }

        if (preg_match('/^[A-Za-z_][A-Za-z0-9_]*$/', $token)) {
            if ($this->peek() === '(') {
                return $this->parseFunction($token, $variables);
            }

            if (! array_key_exists($token, $variables)) {
                throw new InvalidArgumentException("Unknown variable [{$token}] in payroll formula.");
            }

            return (float) $variables[$token];
        }

        throw new InvalidArgumentException("Unexpected token [{$token}] in payroll formula.");
    }

    private function parseFunction(string $name, array $variables): float
    {
        $this->next(); // consume (
        $arguments = [];
        if ($this->peek() !== ')') {
            $arguments[] = $this->parseExpression($variables);
            while ($this->peek() === ',') {
                $this->next();
                $arguments[] = $this->parseExpression($variables);
            }
        }
        if ($this->next() !== ')') {
            throw new InvalidArgumentException("Missing closing parenthesis for [{$name}].");
        }

        return match ($name) {
            'min' => min($arguments),
            'max' => max($arguments),
            'round' => round($arguments[0] ?? 0, (int) ($arguments[1] ?? 0)),
            'abs' => abs($arguments[0] ?? 0),
            default => throw new InvalidArgumentException("Unknown function [{$name}] in payroll formula."),
        };
    }

    private function peek(): ?string
    {
        return $this->tokens[$this->position] ?? null;
    }

    private function next(): ?string
    {
        return $this->tokens[$this->position++] ?? null;
    }
}
