# Minify CSS in Jekyll
Jekyll has a built in Sass converter that runs at build time. It compiles a static CSS file that you can use in your layouts.

### Why minify CSS?

Minifying stylesheets can help reduce the file size of the stylesheets and decrease load times (especially on mobile).

### Considerations

Site performance can take a hit if there is too much unused CSS in a stylesheet when it's loaded onto a page.

<br>

## 1. Rename your file extensions
Rename your stylesheet file extensions from `.css` to `.scss`.

You can still write normal CSS, this just tells Jekyll what to minify.

<br>

## 2. Create a master stylesheet
If you have more than one stylesheet, create a `main.scss` file in your stylesheets directory and import all of your stylesheets. 

It should look something like this:
```scss
---
---

@charset 'UTF-8';

@import 'color.scss';
@import 'style-rtl.scss';
@import 'style.scss';
@import '../vendor/bootstrap-icons/bootstrap-icons.css';
@import '../vendor/swiper/swiper-bundle.min.css';
@import '../vendor/glightbox/css/glightbox.css';
@import '../vendor/aos/aos.css';
```
<br>A few important things to note here.
1. The empty frontmatter at the top is very important. This helps Jekyll know to process it as Sass.<br>

2. Any files that don't have `.scss` extensions will not be minified and will just be imported as normal. In your compiled file, you will see the import statements at the top, and then your minified css will follow it, like this:
```css
@import'../vendor/bootstrap-icons/bootstrap-icons.css';@import'../vendor/swiper/swiper-bundle.min.css';@import'../vendor/glightbox/css/glightbox.css';@import'../vendor/aos/aos.css';[data-bs-theme=light]{--bs-primary: #1d9bbe !important;--bs-primary-rgb: 29, 155, 190 !important;--bs-link-color:#1d9bbe !important;--bs-link-hover-color:#0c5f76 !important;--bs-link-color-rgb:29, 155, 190 !important; [...]
```

<br>

## 3. Update Jekyll config
Add this to your `_config.yml` file:
```yml
sass:
  sass_dir: assets/css
  style: compressed
```

<br>By default, `sass_dir` is `<project_root>/_scss`. If your stylesheets are elsewhere (like `<project_root>/assets/css`), you'll need to specify where they are.

<br>

## 4. Update your stylesheet tags
Now, all of your stylesheets will be compiled into one file. When jekyll compiles this, it goes to `_site/<sass_dir>/main.css`. 

You need to update your layout to import the minified stylesheet. In this example, your link tag will look like this:
```html
<link rel="stylesheet" type="text/css" href="/assets/css/main.css">
```

## 5. Build and check
In development, when you run `bundle exec jekyll serve` it compiles the css and update the `_site` directory. You can check this by looking for the file at the path you specified in the last step.

It will also be compiled when `bundle exec jekyll build` is run. So any time you push an update to a Cloudflare Pages project, it will compile the new changes and you'll be all set.

# Sources
+ [Jekyll Assets Documentation](https://jekyllrb.com/docs/assets/)