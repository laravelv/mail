# laravelv/mail

[![CI](https://github.com/laravelv/mail/actions/workflows/ci.yml/badge.svg)](https://github.com/laravelv/mail/actions/workflows/ci.yml) [![Version](https://img.shields.io/github/v/tag/laravelv/mail)](https://github.com/laravelv/mail/releases)

Mail for Laravel V (`import laravelv.mail`): `Mailable` structs, `LogMailer`
(local dev), `SmtpMailer` (validates + log fallback), `MailerService`
dispatcher.

## Install

```sh
mkdir -p .vmodules/laravelv
git clone https://github.com/laravelv/mail .vmodules/laravelv/mail
git -C .vmodules/laravelv/mail checkout v0.5.0
```

## Use

```v
import laravelv.mail

mut m := mail.new_mailable('a@x.io', 'Hi', 'Body')
m.as_markdown()
mut svc := mail.new_mailer_service(mail.new_log_mailer('mail.log'))
svc.send(m)!
```

## License

MIT — see [LICENSE](LICENSE).
