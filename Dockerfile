FROM fireflyiii/core:latest

# Find and replace "Firefly III" across all blade templates dynamically
RUN find /var/www/html/resources/views/ -type f -name "*.blade.php" -exec sed -i 's/Firefly III/VenbaTransport/g' {} +

# Clear view cache
RUN php artisan view:clear || true
