# Jekyll SEO

## Update Gemfile
```Gemfile
gem "jekyll-sitemap"
gem "jekyll-seo-tag"
```

## Add these plugins to `_config.yml`
```yml
plugins:
  - jekyll-sitemap
  - jekyll-seo-tag
```

### Make sure the `url` is set in `_config.yml`
```yml
url: "https://yourdomain.com"
```

## Add SEO to `<head>` tag
```liquid
{% seo %}
```

## Results
### Sitemap
A sitemap.xml will be generated in your build output automatically.

### SEO
`jekyll-seo-tag` will generate the appropriate meta data and put it wherever your `{% seo %}` liquid import is.