FROM fireflyiii/core:latest

# 1. Update global config values
RUN sed -i "s/'name' => 'Firefly III'/'name' => 'VenbaTransport'/g" /var/www/html/config/app.php || true
RUN sed -i "s/Firefly III/VenbaTransport/g" /var/www/html/config/firefly.php || true

# 2. Replace HTML-formatted logo tags: <b>Firefly</b>III -> <b>Venba</b>Transport
RUN find /var/www/html/resources/views/ /var/www/html/public/ -type f \( -name "*.twig" -o -name "*.blade.php" -o -name "*.js" -o -name "*.css" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>\s*III/<b>Venba<\/b>Transport/g' {} +

# 3. Replace other header variations (FireflyIII, Firefly III, <b>Firefly</b>)
RUN find /var/www/html/resources/views/ /var/www/html/public/ -type f \( -name "*.twig" -o -name "*.blade.php" -o -name "*.js" -o -name "*.css" \) \
    -exec sed -i -E 's/Firefly\s*III/VenbaTransport/g' {} +
RUN find /var/www/html/resources/views/ /var/www/html/public/ -type f \( -name "*.twig" -o -name "*.blade.php" -o -name "*.js" -o -name "*.css" \) \
    -exec sed -i -E 's/FireflyIII/VenbaTransport/g' {} +
RUN find /var/www/html/resources/views/ /var/www/html/public/ -type f \( -name "*.twig" -o -name "*.blade.php" -o -name "*.js" -o -name "*.css" \) \
    -exec sed -i -E 's/<b>Firefly<\/b>/<b>VenbaTransport<\/b>/g' {} +

# 4. Replace remaining strings across app translations
RUN find /var/www/html/resources/lang/ /var/www/html/app/ -type f -exec sed -i 's/Firefly III/VenbaTransport/g' {} +
