FROM fireflyiii/core:latest

# 1. Update app configuration default names safely
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/'title' => 'Firefly III'/'title' => 'VenbaTransport'/g" /var/www/html/config/firefly.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 2. Fix Header / Sidebar Logos (Explicit HTML elements, Case-Sensitive)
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

# 3. Target Display Strings strictly with case-sensitivity (Preserves lowercase functions like fireflyconfig)
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/Firefly III/VenbaTransport/g' {} + || true

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/FireflyIII/VenbaTransport/g' {} + || true

# 4. Safe UI Translation String Replacements
RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/Firefly III/VenbaTransport/g' {} + || true

RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/FireflyIII/VenbaTransport/g' {} + || true
