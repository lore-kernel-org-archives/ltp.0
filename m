Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2613B606A333
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 10:06:51 +0000 (UTC)
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id CC9C33E8E47
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 11:06:49 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 8990E3E6269
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 11:05:59 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id F13E3100053E
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 11:05:58 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 0BAA721E4D;
 Wed, 16 Dec 2026 10:05:58 +0000 (UTC)
Authentication-Results: smtp-out1.suse.de;
	none
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A60A51362A;
 Wed, 16 Dec 2026 10:05:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Qj5BHIViImsxFAAAD6G6ig:T4
 (envelope-from <pvorel@suse.cz>); Wed, 16 Dec 2026 10:05:57 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Wed, 16 Dec 2026 11:05:47 +0100
Message-ID: <20261216100547.27577-4-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216100547.27577-1-pvorel@suse.cz>
References: <20261216100547.27577-1-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Pre-Result: action=no action; module=replies;
 Message is reply to one we originated
X-Rspamd-Action: no action
X-Spam-Score: -4.00
X-Spamd-Result: default: False [-4.00 / 50.00];
	REPLY(-4.00)[]
X-Spam-Level: 
X-Rspamd-Queue-Id: 0BAA721E4D
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Pre-Result: action=no action; module=replies;
 Message is reply to one we originated
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH 3/3] Rename lapi/name_to_handle_at.h ->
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

Signed-off-by: Petr Vorel <pvorel@suse.cz>
---
I'd prefer if there was some common header where it could be added.
But I haven't found one, let's postpone cleanup for later.

Kind regards,
Petr

 .../name_to_handle_at.h => tst_allocate_file_handle.h}      | 6 +++---
 testcases/kernel/syscalls/fanotify/fanotify.h               | 2 +-
 testcases/kernel/syscalls/fanotify/fanotify13.c             | 2 +-
 testcases/kernel/syscalls/fanotify/fanotify15.c             | 2 +-
 testcases/kernel/syscalls/fanotify/fanotify16.c             | 2 +-
 testcases/kernel/syscalls/fanotify/fanotify22.c             | 2 +-
 testcases/kernel/syscalls/fanotify/fanotify27.c             | 2 +-
 .../kernel/syscalls/name_to_handle_at/name_to_handle_at01.c | 2 +-
 .../kernel/syscalls/name_to_handle_at/name_to_handle_at02.c | 2 +-
 .../kernel/syscalls/name_to_handle_at/name_to_handle_at03.c | 2 +-
 .../kernel/syscalls/open_by_handle_at/open_by_handle_at01.c | 2 +-
 .../kernel/syscalls/open_by_handle_at/open_by_handle_at02.c | 2 +-
 12 files changed, 14 insertions(+), 14 deletions(-)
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
diff --git a/testcases/kernel/syscalls/fanotify/fanotify13.c b/testcases/kernel/syscalls/fanotify/fanotify13.c
index da8f99591d..2e193acc94 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify13.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify13.c
@@ -38,7 +38,7 @@
 #include <errno.h>
 #include <unistd.h>
 #include "tst_test.h"
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #ifdef HAVE_SYS_FANOTIFY_H
 #include "fanotify.h"
diff --git a/testcases/kernel/syscalls/fanotify/fanotify15.c b/testcases/kernel/syscalls/fanotify/fanotify15.c
index 8e80d660f1..5d5b82bbba 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify15.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify15.c
@@ -24,7 +24,7 @@
 #include <sys/statfs.h>
 #include <sys/types.h>
 #include "tst_test.h"
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #ifdef HAVE_SYS_FANOTIFY_H
 #include "fanotify.h"
diff --git a/testcases/kernel/syscalls/fanotify/fanotify16.c b/testcases/kernel/syscalls/fanotify/fanotify16.c
index 4eace55c3c..970644645c 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify16.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify16.c
@@ -27,7 +27,7 @@
 #include <sys/mount.h>
 #include <sys/syscall.h>
 #include "tst_test.h"
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #ifdef HAVE_SYS_FANOTIFY_H
 #include "fanotify.h"
diff --git a/testcases/kernel/syscalls/fanotify/fanotify22.c b/testcases/kernel/syscalls/fanotify/fanotify22.c
index 1ccca9051f..875d10a081 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify22.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify22.c
@@ -29,7 +29,7 @@
 #include <sys/fanotify.h>
 #include <sys/types.h>
 #include <poll.h>
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #ifdef HAVE_SYS_FANOTIFY_H
 #include "fanotify.h"
diff --git a/testcases/kernel/syscalls/fanotify/fanotify27.c b/testcases/kernel/syscalls/fanotify/fanotify27.c
index 4159e46835..cedae58d7f 100644
--- a/testcases/kernel/syscalls/fanotify/fanotify27.c
+++ b/testcases/kernel/syscalls/fanotify/fanotify27.c
@@ -25,7 +25,7 @@
 #include <errno.h>
 #include <string.h>
 #include "tst_test.h"
-#include "lapi/name_to_handle_at.h"
+#include "tst_allocate_file_handle.h"
 
 #ifdef HAVE_SYS_FANOTIFY_H
 #include "fanotify.h"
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
2.56.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
