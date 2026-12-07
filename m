Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE47606A697
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 15:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=koRhpSUI;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AtBXHvMj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=x0bwvW0I;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=J5eOc14R
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 153ED3EA5D3
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 16:23:45 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 3F6993EA60E
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 16:22:43 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 544BC140076E
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 16:22:41 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 4981A1FE68;
 Mon,  7 Dec 2026 15:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796656959; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=up3bHqBjgXxwcNcPXJ12X4omTmKav1GFG+XThLA4uwY=;
 b=koRhpSUI6F3mWDgJzE3QRT27antmW/nhKgRv5nb1nCQ3nzmZyrveXW6tdRCZBgDGi7QlKM
 AHcmJxjT+PtddSZrtDfHMTHl8Ve/zheOB0SAGobZkKPtHS0JCyPvgBTwP/YAgeh82EWeRz
 RyyGb0CINzZN/OLJXuTM0kMJLWin3lQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796656959;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=up3bHqBjgXxwcNcPXJ12X4omTmKav1GFG+XThLA4uwY=;
 b=AtBXHvMjLY1V80pNSJwYWmgU/LcfXRvkOhGAhk2YSF93KqzhBq1FnDcx96bXUMuj9Ihp9J
 ZoDj7OVYyj0CgFBw==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=x0bwvW0I;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=J5eOc14R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796656957; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=up3bHqBjgXxwcNcPXJ12X4omTmKav1GFG+XThLA4uwY=;
 b=x0bwvW0IptYnc1JL6MT1E6hJFvD9o5bdP+H2uKOM1IzBo13iZKnTlzS0y1jFmA1waxEvxk
 Hj01jcIVyU9bEmFN/G0Q31HfvBh27LhtM7CPOr/pu4KmrgV8QJHOOJScLg8F4F6lMVi3eh
 7XsaUx5G0HQ8yExqVKdO97xiFo7Q/D4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796656957;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=up3bHqBjgXxwcNcPXJ12X4omTmKav1GFG+XThLA4uwY=;
 b=J5eOc14RIdB/sHSQsy8c9gKsn1rN4bSRbyNfLhsARik+r4rTx3d3sOm1NEGJvjyCeYku0R
 9RK7uZ5pLxjg4/BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D40C213996;
 Mon,  7 Dec 2026 15:22:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Ff3YFTzPFmulIAAAD6G6ig:T4
 (envelope-from <pvorel@suse.cz>); Mon, 07 Dec 2026 15:22:36 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Mon,  7 Dec 2026 16:22:10 +0100
Message-ID: <20261207152210.417149-4-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207152210.417149-1-pvorel@suse.cz>
References: <20261207152210.417149-1-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4981A1FE68
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-12.01 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; R_MISSING_CHARSET(0.50)[];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 TO_DN_SOME(0.00)[]; ARC_NA(0.00)[]; MIME_TRACE(0.00)[0:+];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_FIVE(0.00)[5];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[suse.cz,gmail.com,linux.dev];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,linaro.org:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 DKIM_TRACE(0.00)[suse.cz:+]; FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -12.01
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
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
