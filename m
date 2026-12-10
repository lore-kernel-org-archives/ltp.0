Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1D1606A31A
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 10:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=eyAwJcki;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MHSS8LMA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=eyAwJcki;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MHSS8LMA
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id C60173E990E
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 11:23:36 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 2FA4F3E9DFA
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:22:54 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 9B0F7600830
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:22:53 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id A4B312236C;
 Thu, 10 Dec 2026 10:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796898167; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ld7Xql3kAkL740uP4d9NFOQaBz9rsep5I27LoQLlkRo=;
 b=eyAwJckirhYlz2TvxROPobXq4LyLmv+r1QmNpxuT8ingv5TESy77GHagf8vpFOITNvXRSM
 jfHq77yOIgGQQV2Z3joPULsyUTuws4brVoMCIDtsox2NYWhE8zJsW1KMosOqOzc38Utg0Y
 4vyQMjA9beFIyVfrDHBsn4hjCuCID44=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796898167;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ld7Xql3kAkL740uP4d9NFOQaBz9rsep5I27LoQLlkRo=;
 b=MHSS8LMA7Y0D2iO9L1Pa1+5NL8ueCicMlAcKqRH1fMRXh8wjqSo9HkR2XFvhifXuk+6wWn
 dhpfrluUG0ND8+Bg==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=eyAwJcki;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=MHSS8LMA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796898167; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ld7Xql3kAkL740uP4d9NFOQaBz9rsep5I27LoQLlkRo=;
 b=eyAwJckirhYlz2TvxROPobXq4LyLmv+r1QmNpxuT8ingv5TESy77GHagf8vpFOITNvXRSM
 jfHq77yOIgGQQV2Z3joPULsyUTuws4brVoMCIDtsox2NYWhE8zJsW1KMosOqOzc38Utg0Y
 4vyQMjA9beFIyVfrDHBsn4hjCuCID44=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796898167;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ld7Xql3kAkL740uP4d9NFOQaBz9rsep5I27LoQLlkRo=;
 b=MHSS8LMA7Y0D2iO9L1Pa1+5NL8ueCicMlAcKqRH1fMRXh8wjqSo9HkR2XFvhifXuk+6wWn
 dhpfrluUG0ND8+Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 15A1C13A5B;
 Thu, 10 Dec 2026 10:22:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id FndhOHV9GmvaagAAD6G6ig:T4
 (envelope-from <pvorel@suse.cz>); Thu, 10 Dec 2026 10:22:47 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Thu, 10 Dec 2026 11:22:39 +0100
Message-ID: <20261210102239.194330-4-pvorel@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210102239.194330-1-pvorel@suse.cz>
References: <20261210102239.194330-1-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Result: default: False [-2.92 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_SPAM(4.29)[97.85%]; SUSPICIOUS_RECIPS(1.50)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; MID_CONTAINS_FROM(1.00)[];
 R_MISSING_CHARSET(0.50)[]; NEURAL_HAM_SHORT(-0.20)[-1.000];
 MIME_GOOD(-0.10)[text/plain]; BAD_REP_POLICIES(0.10)[];
 MX_GOOD(-0.01)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.cz:email,linaro.org:email];
 ARC_NA(0.00)[]; MIME_TRACE(0.00)[0:+];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 TO_DN_SOME(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 DKIM_TRACE(0.00)[suse.cz:+]; RCVD_TLS_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,linaro.org:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[suse.cz,open-hieco.net,gmail.com];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 RCVD_VIA_SMTP_AUTH(0.00)[]; TAGGED_RCPT(0.00)[];
 RCPT_COUNT_FIVE(0.00)[6];
 RBL_NIXSPAM_FAIL(0.00)[2a07:de40:b281:104:10:150:64:97:query timed out];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -2.92
X-Spam-Level: 
X-Rspamd-Queue-Id: A4B312236C
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2 3/3] Rename lapi/name_to_handle_at.h ->
 tst_allocate_file_handle.h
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

Reflect the reality file does not contain fallbacks any more:
* Move header out of lapi/.
* Rename header by function name.

Acked-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Petr Vorel <petr.vorel@gmail.com>
---
 .../name_to_handle_at.h => tst_allocate_file_handle.h}      | 6 +++---
 testcases/kernel/syscalls/fanotify/fanotify.h               | 2 +-
 .../kernel/syscalls/name_to_handle_at/name_to_handle_at01.c | 2 +-
 .../kernel/syscalls/name_to_handle_at/name_to_handle_at02.c | 2 +-
 .../kernel/syscalls/name_to_handle_at/name_to_handle_at03.c | 2 +-
 .../kernel/syscalls/open_by_handle_at/open_by_handle_at01.c | 2 +-
 .../kernel/syscalls/open_by_handle_at/open_by_handle_at02.c | 2 +-
 7 files changed, 9 insertions(+), 9 deletions(-)
 rename include/{lapi/name_to_handle_at.h => tst_allocate_file_handle.h} (89%)

diff --git a/include/lapi/name_to_handle_at.h b/include/tst_allocate_file_handle.h
similarity index 89%
rename from include/lapi/name_to_handle_at.h
rename to include/tst_allocate_file_handle.h
index e5e29011bf..106a0aa4b5 100644
--- a/include/lapi/name_to_handle_at.h
+++ b/include/tst_allocate_file_handle.h
@@ -4,8 +4,8 @@
  * Author: Viresh Kumar <viresh.kumar@linaro.org>
  */
 
-#ifndef LAPI_NAME_TO_HANDLE_AT_H__
-#define LAPI_NAME_TO_HANDLE_AT_H__
+#ifndef TST_ALLOCATE_FILE_HANDLE_H__
+#define TST_ALLOCATE_FILE_HANDLE_H__
 
 #include <sys/syscall.h>
 #include "config.h"
@@ -41,4 +41,4 @@ allocate_file_handle(int dfd, const char *pathname)
 	return fhp;
 }
 
-#endif /* LAPI_NAME_TO_HANDLE_AT_H__ */
+#endif /* TST_ALLOCATE_FILE_HANDLE_H__ */
diff --git a/testcases/kernel/syscalls/fanotify/fanotify.h b/testcases/kernel/syscalls/fanotify/fanotify.h
index 9eca183941..9f2e261ddd 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify.h
+++ b/testcases/kernel/syscalls/fanotify/fanotify.h
@@ -13,7 +13,7 @@
 #include <errno.h>
 #include "lapi/fanotify.h"
 #include "lapi/fcntl.h"
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 static inline int safe_fanotify_init(const char *file, const int lineno,
 	unsigned int flags, unsigned int event_f_flags)
diff --git a/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at01.c b/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at01.c
index db6951e1a0..a0a5bd760a 100644
--- a/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at01.c
+++ b/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at01.c
@@ -14,7 +14,7 @@
 
 #define _GNU_SOURCE
 #include <sys/stat.h>
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #define TEST_FILE "test_file"
 #define TEST_DIR "test_dir"
diff --git a/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at02.c b/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at02.c
index 53e26f2ace..0874f9039b 100644
--- a/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at02.c
+++ b/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at02.c
@@ -8,7 +8,7 @@
  */
 
 #define _GNU_SOURCE
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #define TEST_FILE "test_file"
 
diff --git a/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at03.c b/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at03.c
index 2d18d59fc5..83744cc253 100644
--- a/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at03.c
+++ b/testcases/kernel/syscalls/name_to_handle_at/name_to_handle_at03.c
@@ -5,7 +5,7 @@
 
 #define _GNU_SOURCE
 #include <sys/stat.h>
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #define TEST_FILE "test_file"
 
diff --git a/testcases/kernel/syscalls/open_by_handle_at/open_by_handle_at01.c b/testcases/kernel/syscalls/open_by_handle_at/open_by_handle_at01.c
index 4621ac699c..b47365c7b9 100644
--- a/testcases/kernel/syscalls/open_by_handle_at/open_by_handle_at01.c
+++ b/testcases/kernel/syscalls/open_by_handle_at/open_by_handle_at01.c
@@ -14,7 +14,7 @@
 
 #define _GNU_SOURCE
 #include <sys/stat.h>
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #define TEST_FILE "test_file"
 #define TEST_DIR "test_dir"
diff --git a/testcases/kernel/syscalls/open_by_handle_at/open_by_handle_at02.c b/testcases/kernel/syscalls/open_by_handle_at/open_by_handle_at02.c
index 5958827f2e..a6b2756c71 100644
--- a/testcases/kernel/syscalls/open_by_handle_at/open_by_handle_at02.c
+++ b/testcases/kernel/syscalls/open_by_handle_at/open_by_handle_at02.c
@@ -10,7 +10,7 @@
 #define _GNU_SOURCE
 #include <linux/capability.h>
 #include "tst_capability.h"
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #define TEST_FILE "test_file"
 #define FOO_SYMLINK "foo_symlink"
-- 
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
