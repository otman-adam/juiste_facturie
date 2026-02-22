#!/bin/bash
# Start the cron service
service cron start

# Display PHP-FPM version
echo "Starting PHP-FPM..."

# Execute PHP-FPM
exec php-fpm
