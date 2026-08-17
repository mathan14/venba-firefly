FROM fireflyiii/core:latest

# Replace the header text in the Blade view template
RUN sed -i 's/Firefly III/VenbaTransport/g' /var/www/html/resources/views/v2/layout/sidebar.blade.php \
    || sed -i 's/Firefly III/VenbaTransport/g' /var/www/html/resources/views/layout/sidebar.blade.php

# Clear the view cache so the changes compile immediately
RUN php artisan view:clear || true
