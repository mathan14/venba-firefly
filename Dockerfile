FROM fireflyiii/core:latest

# 1. Configuration & App Name Overrides
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 2. HTML-Tagged Logo Replacements (<b> and <strong> tags, with/without spaces)
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<strong>Firefly<\/strong>\s*III/<strong>Venba<\/strong>Transport/gi' {} +

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/gi' {} +

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<strong>Firefly<\/strong>/<strong>Venba<\/strong>/gi' {} +

RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>/<b>Venba<\/b>/gi' {} +

# 3. Mini-Logo Sidebar Icon (FF -> VT)
RUN find /var/www/html/resources/views/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<span class="logo-mini">FF<\/span>/<span class="logo-mini">VT<\/span>/gi' {} +

# 4. Exact & Case-Insensitive String Replacements (Firefly III, FireFlyIII, FireflyIII, fireflyiii)
RUN find /var/www/html/resources/views/ /var/www/html/public/ -type f \( -name "*.twig" -o -name "*.blade.php" -o -name "*.js" -o -name "*.css" -o -name "*.svg" \) \
    -exec sed -i -E 's/Fire[Ff]ly\s*III/VenbaTransport/gi' {} +

RUN find /var/www/html/resources/views/ /var/www/html/public/ -type f \( -name "*.twig" -o -name "*.blade.php" -o -name "*.js" -o -name "*.css" -o -name "*.svg" \) \
    -exec sed -i -E 's/Fire[Ff]lyIII/VenbaTransport/gi' {} +

# 5. Application Core & Translation String Sweeps
RUN find /var/www/html/app/ /var/www/html/resources/lang/ /var/www/html/config/ -type f \
    -exec sed -i -E 's/Fire[Ff]ly\s*III/VenbaTransport/gi' {} +

RUN find /var/www/html/app/ /var/www/html/resources/lang/ /var/www/html/config/ -type f \
    -exec sed -i -E 's/Fire[Ff]lyIII/VenbaTransport/gi' {} +
