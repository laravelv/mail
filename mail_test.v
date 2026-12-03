module mail

import os

fn test_log_mailer_and_service() {
	path := os.join_path(os.temp_dir(), 'laravel_v_pkg_mail_test.log')
	os.rm(path) or {}
	mut m := new_mailable('a@x.io', 'Hi', 'Body')
	m.as_markdown()
	mailer := new_log_mailer(path)
	mailer.send(m) or { panic(err) }
	content := os.read_file(path) or { panic(err) }
	assert content.contains('a@x.io')
	mut svc := new_mailer_service(mailer)
	svc.send(m) or { panic(err) }
	assert svc.sent_count() == 1
	os.rm(path) or {}
}
