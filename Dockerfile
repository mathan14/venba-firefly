FROM fireflyiii/core:latest

# 1. Update display name in config files safely (strings only)
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 2. Target UI HTML Layouts (<b>, <strong>, spaces, and mini-logo)
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<strong>Firefly<\/strong>\s*III/<strong>Venba<\/strong>Transport/gi' {} +

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/gi' {} +

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<strong>Firefly<\/strong>/<strong>Venba<\/strong>/gi' {} +

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>/<b>Venba<\/b>/gi' {} +

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<span class="logo-mini">FF<\/span>/<span class="logo-mini">VT<\/span>/gi' {} +

# 3. Clean up general text in views and assets (Twig, Blade, JS, CSS, SVG)
RUN find /var/www/html/resources/views/ /var/www/html/public/ -type f \( -name "*.twig" -o -name "*.blade.php" -o -name "*.js" -o -name "*.css" -o -name "*.svg" \) \
    -exec sed -i -E 's/Fire[Ff]ly\s*III/VenbaTransport/gi' {} +

RUN find /var/www/html/resources/views/ /var/www/html/public/ -type f \( -name "*.twig" -o -name "*.blade.php" -o -name "*.js" -o -name "*.css" -o -name "*.svg" \) \
    -exec sed -i -E 's/Fire[Ff]lyIII/VenbaTransport/gi' {} +

# 4. Replace UI translations without touching PHP namespaces
RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/Fire[Ff]ly\s*III/VenbaTransport/gi' {} +
