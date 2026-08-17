FROM fireflyiii/core:latest

# 1. Update app name in config files safely
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 2. Fix Header Logo, Login Page, and Sidebars recursively across all views
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<strong>Firefly<\/strong>\s*III/<strong>Venba<\/strong>Transport/gi' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/gi' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<span class="logo-mini">FF<\/span>/<span class="logo-mini">VT<\/span>/gi' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/\bFirefly III\b/VenbaTransport/gi' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/\bFireflyIII\b/VenbaTransport/gi' {} + || true

# 3. Safe UI Translation String Replacements
RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/\bFirefly III\b/VenbaTransport/gi' {} + || true

RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/\bFireflyIII\b/VenbaTransport/gi' {} + || true
