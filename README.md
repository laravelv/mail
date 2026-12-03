# laravel-v/mail

Mail for Laravel V (`import mail`): `Mailable` structs, `LogMailer` (local
dev), `SmtpMailer` (validates + log fallback), `MailerService` dispatcher.

## Install

```sh
mkdir -p .vmodules
git clone https://github.com/laravel-v/mail .vmodules/mail
git -C .vmodules/mail checkout v0.1.0
```

## Use

```v
import mail

mut m := mail.new_mailable('a@x.io', 'Hi', 'Body')
m.as_markdown()
mut svc := mail.new_mailer_service(mail.new_log_mailer('mail.log'))
svc.send(m)!
```
