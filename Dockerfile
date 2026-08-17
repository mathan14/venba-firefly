FROM fireflyiii/core:latest

# 1. Force default config strings to VenbaTransport (Fixes browser tab middle segment "Firefly III")
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/'title' => 'Firefly III'/'title' => 'VenbaTransport'/g" /var/www/html/config/firefly.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 2. Fix Header Logo, Mini Logo, and Dashboard Headings recursively
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<strong>Firefly<\/strong>\s*III/<strong>Venba<\/strong>Transport/gi' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/gi' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<span class="logo-mini">FF<\/span>/<span class="logo-mini">VT<\/span>/gi' {} + || true

# 3. Replace all remaining standalone Firefly III occurrences across views (Fixes "Firefly III What's playing")
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/Firefly III/VenbaTransport/gi' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/FireflyIII/VenbaTransport/gi' {} + || true

# 4. Update UI Language Translations
RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/Firefly III/VenbaTransport/gi' {} + || true

RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/FireflyIII/VenbaTransport/gi' {} + || true
