# Useful Rails Tricks

## HEAD request
Rails doesn't have a built-in `head` routing helper, but we can use the `match` method instead in the routes file.
```ruby
match "/auth/cas", to: "foos#bar", via: :head
```

src: [https://stackoverflow.com/questions/69817623/how-to-define-rails-route-for-a-head-request](https://stackoverflow.com/questions/69817623/how-to-define-rails-route-for-a-head-request)
