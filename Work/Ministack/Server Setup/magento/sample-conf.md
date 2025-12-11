# Magento sample conf
```conf
server {
    listen 80;
    server_name [machine].tailf05e51.ts.net;

    set $MAGE_ROOT /var/www/[project_name];
    set $MAGE_MODE production;

    access_log /var/log/nginx/teraflex_access.log;
    error_log /var/log/nginx/teraflex_error.log;

    root $MAGE_ROOT/pub;

    index index.php;
    autoindex off;
    charset off;

    # Deny access to sensitive files
    location ~* (\.git|\.svn|\.htaccess|\.env) {
        deny all;
    }

    location / {
        try_files $uri $uri/ /index.php$is_args$args;
    }

    # Static content
    location ~* \.(ico|jpg|jpeg|png|gif|css|js|woff|woff2|ttf|svg|eot|otf|mp4|webm|ogg|webp|avif|txt|xml|csv)$ {
        try_files $uri =404;
        access_log off;
        expires max;
    }

    # Disable .php execution in media directory
    location ~* ^/media/.*\.php$ {
        return 403;
    }

    # PHP handling
    location ~ (index|health_check)\.php$ {
        try_files $uri =404;
        include fastcgi_params;
        fastcgi_pass unix:/run/php/php7.4-fpm.sock;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        fastcgi_param MAGE_MODE $MAGE_MODE;
        fastcgi_buffers 1024 4k;
        fastcgi_index index.php;
    }

    # Prevent access to /app, /lib, /var etc
    location ^~ /(app|lib|var|vendor|phpserver|setup|update)/ {
        deny all;
    }

    # Allow access to pub/static (with caching)
    location ~* ^/static/ {
        expires max;
        access_log off;
        try_files $uri $uri/ /static.php?resource=$uri&$args;
    }

    # Allow access to pub/media
    location ~* ^/media/ {
        try_files $uri $uri/ /get.php?$args;
        access_log off;
    }
}

```

This worked best when you set up a [tailscale funnel](./tunnel.md) on the server your project is on, and then [reverse proxy it on the miniproxy server](../../miniproxy/mask-domains.md).
