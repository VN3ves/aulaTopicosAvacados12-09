# Usar a imagem oficial do PHP com Apache
FROM php:8.1-apache

# Instalar extensões PHP necessárias
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Habilitar mod_rewrite do Apache
RUN a2enmod rewrite

# Configurar Apache
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf

# Copiar arquivos da aplicação
COPY ./app/ /var/www/html/

# Dar permissões corretas para o Apache
RUN chown -R www-data:www-data /var/www/html/
RUN chmod -R 755 /var/www/html/

# Expor porta 80
EXPOSE 80

# Comando padrão do Apache
CMD ["apache2ctl", "-D", "FOREGROUND"]
