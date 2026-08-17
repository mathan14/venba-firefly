FROM fireflyiii/core:latest

# 1. Replace "Firefly III" in all Blade view templates (Login, Sidebar, Layouts)
RUN find /var/www/html/resources/views/ -type f -exec sed -i 's/Firefly III/VenbaTransport/g' {} +

# 2. Replace "Firefly III" in translation strings (JSON & PHP language files)
RUN find /var/www/html/resources/lang/ -type f -exec sed -i 's/Firefly III/VenbaTransport/g' {} +

# 3. Replace text in compiled JS/CSS asset files
RUN find /var/www/html/public/ -type f \( -name "*.js" -o -name "*.css" \) -exec sed -i 's/Firefly III/VenbaTransport/g' {} +

# 4. Wipe all Laravel view, route, and config caches during container build
RUN php artisan view:clear && \
    php artisan cache:clear && \
    php artisan config:clear
