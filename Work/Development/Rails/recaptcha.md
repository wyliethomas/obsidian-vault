
# Configure reCAPTCHA in Rails
### References
Commit: [https://github.com/PXP200/travel_ninja/pull/32/commits/5af7ef848d1d69444f10d4632becf507310c60d6](https://github.com/PXP200/travel_ninja/pull/32/commits/5af7ef848d1d69444f10d4632becf507310c60d6)

Starting point: [https://stackoverflow.com/questions/27877549/how-to-verify-recaptcha-using-rails](https://stackoverflow.com/questions/27877549/how-to-verify-recaptcha-using-rails)


## Table of Contents
1. [Setup](#setup)
    1. [Load the button](#load-the-button)
    2. [Configure Rails](#configure-rails)
4. [Ongoing](#ongoing)

<br>

# Setup
## Load the button
Follow instructions in Google Cloud Console > Security > reCAPTCHA to generate your site keys

Add the javascript tag to your head and the g-recaptcha div to your form, replacing `[SITE_ID]`
```html
<script src="https://www.google.com/recaptcha/enterprise.js" async defer></script>
```
```html
<div class="g-recaptcha" data-sitekey="[SITE_ID]" data-action="LOGIN"></div><br>
```
_Note: The script tag is valid as of Nov 2024, but may not work later on._

<br>

## Configure Rails
Open gemfile and add 
```gemfile
gem 'httparty'
```
<br>

Run a build to make the gem accessible
```bash
docker compose build
```
OR
```bash
bundle install
```

<br>

Create a class in the models directory `app/models/recaptcha_verify.rb`
```rb
class RecaptchaVerify
  def initialize(response)
    @response = response
  end

  def self.verify(response)
    new(response).verify
  end

  def verify
    recaptcha_response = HTTParty.get(recaptcha_url(@response, Figaro.env.recaptcha_secret))
    response_success?(recaptcha_response)
  end

  private
  def recaptcha_url(response, secret)
    "https://www.google.com/recaptcha/api/siteverify?secret=#{secret}&response=#{response}"
  end

  def secret
    # load your secret here or hardcode it
  end

  def response_success?(response)
    response.fetch('success')
  end
end
```

<br>

Open `/config/application.yml` and add
```yml
recaptcha_secret: '{RECAPTCHA_SECRET}'
```

<br>

In the controller method where you submit a form to (ex: `contact_do`):
```rb
  # Transform google's "g-recaptcha-response" key to "g_recaptcha_response" so we can use it in rails
  params.deep_transform_keys! { |key| key.tr('-', '_') }

  # Verify CAPTCHA
  if RecaptchaVerify.verify(params[:g_recaptcha_response])
    # proceed
    p "*" * 50
    p "You passed the captcha"
    p "*" * 50

    #TODO: Submit and send the form

  else
    # output some flash warning and render same action or redirect_to :back
    p "*" * 50
    p "You failed the captcha.. robot"
    p "*" * 50

    flash[:error] = "Please fill out the reCAPTCHA."
    # TODO: Render page to land on
  end
```
<br>

# Ongoing
To add a captcha checkbox to other forms on your site, you just need to add the form tag
```html
<div class="g-recaptcha" data-sitekey="[SITE_ID]" data-action="LOGIN"></div><br>
```

<br>

And verify the CAPTCHA in the controller you're posting to
```rb
  # Transform google's "g-recaptcha-response" key to "g_recaptcha_response" so we can use it in rails
  params.deep_transform_keys! { |key| key.tr('-', '_') }

  # Verify CAPTCHA
  if RecaptchaVerify.verify(params[:g_recaptcha_response])
    # proceed
    p "*" * 50
    p "You passed the captcha"
    p "*" * 50

    #TODO: Submit and send the form

  else
    # output some flash warning and render same action or redirect_to :back
    p "*" * 50
    p "You failed the captcha.. robot"
    p "*" * 50

    flash[:error] = "Please fill out the reCAPTCHA."
    # TODO: Render page to land on
  end
```

_Note: You may need to also add the script tag if it's not in the current template you're using._