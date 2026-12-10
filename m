Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5A5606A31A
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 10:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=EqP8J7qI;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MrXkSVFY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=GrDIlG4T;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YFswZpsJ
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id AAF283E9077
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 11:23:17 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 4916B3C01F8
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:22:49 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id BEAF81400055
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:22:48 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id F067520025;
 Thu, 10 Dec 2026 10:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796898168; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Vd3yorFQ+i4RVVeMmRk2Xxf4vsuzmvlKUQcKDjc1jgU=;
 b=EqP8J7qIjFrp+/hB4Av9cP9A3II/eDh8IsR6sMI0fl89HKyVrmaV0dK+VCPHuDwH6I1MPN
 8Zkpf4xsuC5RkBALvuBt4CUFWzBVmWalzwNt+tlALgHopobYiwdQk9zGVf0kH06abhrp4m
 s1gu7OR0aD+jjiIPXbN4GOGLdb2MROA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796898168;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Vd3yorFQ+i4RVVeMmRk2Xxf4vsuzmvlKUQcKDjc1jgU=;
 b=MrXkSVFYe1iOfDI9/f1p29k10HrBSyQcPj6U05S/pKRqbnC6e4/2oznYO2sKNvr45kEhMp
 zTyjsutdNjnMsSAQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796898166; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Vd3yorFQ+i4RVVeMmRk2Xxf4vsuzmvlKUQcKDjc1jgU=;
 b=GrDIlG4TWYxH9j+Ay0Gi2JNPO47XZFlf6BNEvRWd9p9POAKNMeTSHRh/ei8YFdyVzJK2Z7
 CCHjnG1wMq1151t9fLjnJ5Z2gDZamSB9be0ceNEB0GmAMBkQKMUgJuv1QDhw8XuX8SOVP/
 /gbQRM8XTjpAl9sqQFtfKMam35C7Hro=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796898166;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Vd3yorFQ+i4RVVeMmRk2Xxf4vsuzmvlKUQcKDjc1jgU=;
 b=YFswZpsJH+X9D5YxAwp0VlYKfsaUoKTQ3Obg5KO0ZfeCj6/HvEV0PFUEd8irHtH3HCwBRo
 RwBjcGZ80Vv+uUBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6633613A58;
 Thu, 10 Dec 2026 10:22:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id FndhOHV9GmvaagAAD6G6ig:T2
 (envelope-from <pvorel@suse.cz>); Thu, 10 Dec 2026 10:22:46 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Thu, 10 Dec 2026 11:22:37 +0100
Message-ID: <20261210102239.194330-2-pvorel@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210102239.194330-1-pvorel@suse.cz>
References: <20261210102239.194330-1-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -10.30
X-Spamd-Result: default: False [-10.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; SUSPICIOUS_RECIPS(1.50)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; MID_CONTAINS_FROM(1.00)[];
 R_MISSING_CHARSET(0.50)[]; NEURAL_HAM_SHORT(-0.20)[-1.000];
 MIME_GOOD(-0.10)[text/plain]; ARC_NA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 FREEMAIL_CC(0.00)[suse.cz,open-hieco.net,gmail.com];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; TO_DN_SOME(0.00)[];
 MIME_TRACE(0.00)[0:+];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email];
 TAGGED_RCPT(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; FROM_HAS_DN(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; RCPT_COUNT_FIVE(0.00)[6];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2 1/3] fanotify: Use name_to_handle_at() fallback
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Amir Goldstein <amir73il@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Helps when LTP built with older headers than kernel support.

Follow-up: 7a5ccf18d6 ("syscalls: Add tests for name_to_handle_at()")
Acked-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Petr Vorel <petr.vorel@gmail.com>
---
 testcases/kernel/syscalls/fanotify/fanotify.h   | 4 +---
 testcases/kernel/syscalls/fanotify/fanotify13.c | 4 ----
 testcases/kernel/syscalls/fanotify/fanotify15.c | 4 ----
 testcases/kernel/syscalls/fanotify/fanotify16.c | 4 ----
 testcases/kernel/syscalls/fanotify/fanotify22.c | 5 -----
 testcases/kernel/syscalls/fanotify/fanotify27.c | 4 ----
 6 files changed, 1 insertion(+), 24 deletions(-)

diff --git a/testcases/kernel/syscalls/fanotify/fanotify.h b/testcases/kernel/syscalls/fanotify/fanotify.h
index 7977b4aa44..9eca183941 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify.h
+++ b/testcases/kernel/syscalls/fanotify/fanotify.h
@@ -13,6 +13,7 @@
 #include <errno.h>
 #include "lapi/fanotify.h"
 #include "lapi/fcntl.h"
+#include "lapi/name_to_handle_at.h"
 
 static inline int safe_fanotify_init(const char *file, const int lineno,
 	unsigned int flags, unsigned int event_f_flags)
@@ -66,8 +67,6 @@ static inline int safe_fanotify_mark(const char *file, const int lineno,
 #define SAFE_FANOTIFY_INIT(fan, mode)  \
 	safe_fanotify_init(__FILE__, __LINE__, (fan), (mode))
 
-#ifdef HAVE_NAME_TO_HANDLE_AT
-
 /*
  * Helper function used to obtain fsid and file_handle for a given path.
  * Used by test files correlated to FAN_REPORT_FID functionality.
@@ -125,7 +124,6 @@ static inline int fanotify_save_fid(const char *path,
 
 	return ret;
 }
-#endif /* HAVE_NAME_TO_HANDLE_AT */
 
 #define INIT_FANOTIFY_GROUP_TYPE(t) \
 	{ FAN_ ## t, "FAN_" #t }
diff --git a/testcases/kernel/syscalls/fanotify/fanotify13.c b/testcases/kernel/syscalls/fanotify/fanotify13.c
index a43fae8d6c..fdeee585b6 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify13.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify13.c
@@ -56,7 +56,6 @@
 #define TST_VARIANT_OVL_LOWER (tst_variant & 1)
 #define TST_VARIANT_OVL_WATCH (tst_variant > 2)
 
-#if defined(HAVE_NAME_TO_HANDLE_AT)
 struct event_t {
 	unsigned long long expected_mask;
 };
@@ -479,9 +478,6 @@ static struct tst_test test = {
 	}
 };
 
-#else
-	TST_TEST_TCONF("System does not have required name_to_handle_at() support");
-#endif
 #else
 	TST_TEST_TCONF("System does not have required fanotify support");
 #endif
diff --git a/testcases/kernel/syscalls/fanotify/fanotify15.c b/testcases/kernel/syscalls/fanotify/fanotify15.c
index 62974481eb..a943f3b60e 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify15.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify15.c
@@ -44,7 +44,6 @@
 #define FILE1 TEST_DIR"/file1"
 #define FILE2 TEST_DIR"/file2"
 
-#if defined(HAVE_NAME_TO_HANDLE_AT)
 struct event_t {
 	unsigned long long mask;
 	struct fanotify_fid_t *fid;
@@ -308,9 +307,6 @@ static struct tst_test test = {
 	}
 };
 
-#else
-	TST_TEST_TCONF("System does not have required name_to_handle_at() support");
-#endif
 #else
 	TST_TEST_TCONF("System does not have required fanotify support");
 #endif
diff --git a/testcases/kernel/syscalls/fanotify/fanotify16.c b/testcases/kernel/syscalls/fanotify/fanotify16.c
index 16fa1ef38d..d45ea94a3e 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify16.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify16.c
@@ -42,7 +42,6 @@
 
 #define BUF_SIZE 256
 
-#ifdef HAVE_NAME_TO_HANDLE_AT
 struct event_t {
 	unsigned long long mask;
 	struct fanotify_fid_t *fid;
@@ -817,9 +816,6 @@ static struct tst_test test = {
 	.needs_root = 1
 };
 
-#else
-	TST_TEST_TCONF("system does not have required name_to_handle_at() support");
-#endif
 #else
 	TST_TEST_TCONF("system doesn't have required fanotify support");
 #endif
diff --git a/testcases/kernel/syscalls/fanotify/fanotify22.c b/testcases/kernel/syscalls/fanotify/fanotify22.c
index 7edf753106..ae30ff3b39 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify22.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify22.c
@@ -44,8 +44,6 @@
 #define BAD_DIR BASE_DIR"/bad_dir"
 #define BAD_LINK BASE_DIR"/bad_link"
 
-#ifdef HAVE_NAME_TO_HANDLE_AT
-
 static char event_buf[BUF_SIZE];
 static int fd_notify;
 
@@ -418,9 +416,6 @@ static struct tst_test test = {
 	}
 };
 
-#else
-	TST_TEST_TCONF("system does not have required name_to_handle_at() support");
-#endif
 #else
 	TST_TEST_TCONF("system doesn't have required fanotify support");
 #endif
diff --git a/testcases/kernel/syscalls/fanotify/fanotify27.c b/testcases/kernel/syscalls/fanotify/fanotify27.c
index 50cf9f9ee9..3a7e4d3887 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify27.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify27.c
@@ -34,7 +34,6 @@
 #define FILE_B MOUNT_PATH "/file_b"
 #define EVENT_BUF_LEN 4096
 
-#if defined(HAVE_NAME_TO_HANDLE_AT)
 static int fanotify_fd = -1;
 static int file_fd = -1;
 static struct fanotify_fid_t victim_fid;
@@ -153,9 +152,6 @@ static struct tst_test test = {
 	}
 };
 
-#else
-	TST_TEST_TCONF("System does not have required name_to_handle_at() support");
-#endif
 #else
 	TST_TEST_TCONF("System does not have required fanotify support");
 #endif
-- 
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
