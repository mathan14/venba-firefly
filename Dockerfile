FROM fireflyiii/core:latest

# 1. Override the Laravel App Name directly in config files
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 2. Replace "Firefly III" in all TWIG and BLADE view templates (Fixes Title & Header)
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) -exec sed -i 's/Firefly III/VenbaTransport/g' {} +

# 3. Replace "Firefly III" in raw PHP files and language translation files
RUN find /var/www/html/app/ /var/www/html/resources/lang/ -type f -exec sed -i 's/Firefly III/VenbaTransport/g' {} +

# 4. Replace text in compiled CSS, JS, and SVG assets (Fixes Header Logo Graphic)
RUN find /var/www/html/public/ -type f \( -name "*.js" -o -name "*.css" -o -name "*.svg" \) -exec sed -i 's/Firefly III/VenbaTransport/g' {} +
