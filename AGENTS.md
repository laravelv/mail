# Agent Guide — laravel-v/mail

Standalone mail package. `SmtpMailer` validates and falls back to the log —
documented limitation, not a bug (see `laravel-v/laravel` parity doc). Keep
`Mailable` fields additive; `MailerService.sent_count` is the test hook.

Verify: `v vet . && v test .` (plus stock 0.5.2 loop before push).
