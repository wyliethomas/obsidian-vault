# ERROR 2006 (HY000) MySQL server has gone away
This usually happens when you try to import or insert a large volume of data into the MySQL database.

#### Source: [blog.chapagain.com](https://blog.chapagain.com.np/solved-error-2006-hy000-mysql-server-has-gone-away/)

## Inrease max_allowed_packet size
### Enter the MySQL CLI
```bash
mysql -u [USERNAME] -p
```

### Update the allowed packet size
While in the MySQL command line:
```bash
SHOW VARIABLES LIKE 'max_allowed_packet';
```
```bash
SET GLOBAL max_allowed_packet=1072731894;
```
_Note: MySQL accepts multiples of 1024 as the value and is supposed to round down if you don't put an exact multiple_

<br>

Quit to save the update
```bash
quit
```

<br>You can also increase the `wait_timeout` if you want.
```bash
SHOW VARIABLES LIKE 'wait_timeout';
```
```bash
SET GLOBAL wait_timeout=6000;
```
```bash
quit
```

<br>_Now, when you log back into MySQL, you should be able to see your variable(s) updated to the new value._

