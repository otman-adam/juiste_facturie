#!/bin/sh
set -eu

service cron start

echo "Starting PHP-FPM..."
exec php-fpm
