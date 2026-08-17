FROM fireflyiii/core:latest

# 1. Update app name in config files
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 2. Fix Header Logo & Mini Logo in Sidebar/Layout files
RUN sed -i -E 's/<strong>Firefly<\/strong>\s*III/<strong>Venba<\/strong>Transport/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true
RUN sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true
RUN sed -i -E 's/<strong>Firefly<\/strong>/<strong>Venba<\/strong>/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true
RUN sed -i -E 's/<b>Firefly<\/b>/<b>Venba<\/b>/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true
RUN sed -i -E 's/<span class="logo-mini">FF<\/span>/<span class="logo-mini">VT<\/span>/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true

# 3. Fix Login Page Layouts & Auth Templates
RUN find /var/www/html/resources/views/v2/auth/ /var/www/html/resources/views/auth/ /var/www/html/resources/views/layout/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/gi' {} +
RUN find /var/www/html/resources/views/v2/auth/ /var/www/html/resources/views/auth/ /var/www/html/resources/views/layout/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/<strong>Firefly<\/strong>\s*III/<strong>Venba<\/strong>Transport/gi' {} +
RUN find /var/www/html/resources/views/v2/auth/ /var/www/html/resources/views/auth/ /var/www/html/resources/views/layout/ -type f \( -name "*.twig" -o -name "*.blade.php" \) \
    -exec sed -i -E 's/\bFirefly III\b/VenbaTransport/gi' {} +

# 4. Safe UI Translation String Replacements (Word-bounded to avoid breaking code functions)
RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/\bFirefly III\b/VenbaTransport/gi' {} +
RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/\bFireflyIII\b/VenbaTransport/gi' {} +
