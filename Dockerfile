FROM fireflyiii/core:latest

# 1. Safely update app name in config files
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 2. Fix Header Logo & Mini Logo in Sidebar/Layout files ONLY (Prevents breaking Twig functions like fireflyconfig)
RUN sed -i -E 's/<strong>Firefly<\/strong>\s*III/<strong>Venba<\/strong>Transport/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true
RUN sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true
RUN sed -i -E 's/<strong>Firefly<\/strong>/<strong>Venba<\/strong>/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true
RUN sed -i -E 's/<b>Firefly<\/b>/<b>Venba<\/b>/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true
RUN sed -i -E 's/<span class="logo-mini">FF<\/span>/<span class="logo-mini">VT<\/span>/gi' /var/www/html/resources/views/partials/menu-sidebar.twig || true

# Apply same logo replaces to general layout files if present
RUN find /var/www/html/resources/views/layout/ -type f -name "*.twig" \
    -exec sed -i -E 's/<strong>Firefly<\/strong>\s*III/<strong>Venba<\/strong>Transport/gi' {} +
RUN find /var/www/html/resources/views/layout/ -type f -name "*.twig" \
    -exec sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/gi' {} +

# 3. Replace text in static translation files (Safe from code execution)
RUN find /var/www/html/resources/lang/ -type f \
    -exec sed -i -E 's/Fire[Ff]ly\s*III/VenbaTransport/gi' {} +
