<?php
declare(strict_types=1);

function assertImpl(string $message, bool $success): void
{
    if (!$success) {
        throw new \Exception($message);
    }
}

function checkThrows(callable $fn): bool
{
    try {
        // fn :: Unit -> a; pass null as the Unit value since PHP closures require the argument.
        $fn(null);
        return false;
    } catch (\Throwable) {
        return true;
    }
}
