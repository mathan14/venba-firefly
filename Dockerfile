FROM fireflyiii/core:latest

# 1. Override container environment variables (Fixes page title & dashboard header)
ENV SITE_TITLE="VenbaTransport"
ENV APP_NAME="VenbaTransport"

# 2. Config file overrides
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/'title' => 'Firefly III'/'title' => 'VenbaTransport'/g" /var/www/html/config/firefly.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 3. HTML Header & Mini-Logo Replacements (<b>, <strong>, logo-mini)
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<strong>Firefly<\/strong>\s*III/<strong>Venba<\/strong>Transport/g' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/g' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<strong>Firefly<\/strong>/<strong>Venba<\/strong>/g' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>/<b>Venba<\/b>/g' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<span class="logo-mini">FF<\/span>/<span class="logo-mini">VT<\/span>/g' {} + || true

# 4. Your working replacements for "Firefly III" (Safe across app, views, and translations)
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i 's/Firefly III/VenbaTransport/g' {} +

RUN find /var/www/html/app/ /var/www/html/resources/lang/ -type f \
    -exec sed -i 's/Firefly III/VenbaTransport/g' {} +

RUN find /var/www/html/public/ -type f \( -name "*.js" -o -name "*.css" -o -name "*.svg" \) \
    -exec sed -i 's/Firefly III/VenbaTransport/g' {} +

# 5. Non-space text replacements (Targeted strictly to UI views & translations to avoid breaking code)
RUN find /var/www/html/resources/views/ /var/www/html/resources/lang/ /var/www/html/public/ -type f \
    -exec sed -i 's/FireflyIII/VenbaTransport/g' {} + || true
