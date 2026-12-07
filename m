Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FA5606A686
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 15:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=jKBRpV63;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Dc0acmGi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=jKBRpV63;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Dc0acmGi
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 12FBA3EA5D3
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 16:22:57 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 5B8C03EA5C9
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 16:22:40 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 5768D600041
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 16:22:39 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 28031376C7;
 Mon,  7 Dec 2026 15:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796656957; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HhxZk/Ll3dXqFHaKz4BEAWqJZqCgMK8DN7ihmV18V5M=;
 b=jKBRpV63oHWE77NccD3QsDgnRwv+oXc472vYzBPBdHGwmcRW9kXSPkRTA5LUKObo3op4/9
 RRwrQevvSIiWMRgdHi9+Y+CJRhtdmykAiBJArAOAcAznZ1aHHVcnHFSjsDgFrrObhYn4fH
 jvIbRagXssdhpVbfqv/MRvMPp7/mvHo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796656957;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HhxZk/Ll3dXqFHaKz4BEAWqJZqCgMK8DN7ihmV18V5M=;
 b=Dc0acmGipiT7N76K/tRT/z1rvs0b6MWBNYolLS5JM7h/3hKP8awWEd16QlbGTlPYCajibi
 MURV1oJL/BBqDZBg==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=jKBRpV63;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Dc0acmGi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796656957; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HhxZk/Ll3dXqFHaKz4BEAWqJZqCgMK8DN7ihmV18V5M=;
 b=jKBRpV63oHWE77NccD3QsDgnRwv+oXc472vYzBPBdHGwmcRW9kXSPkRTA5LUKObo3op4/9
 RRwrQevvSIiWMRgdHi9+Y+CJRhtdmykAiBJArAOAcAznZ1aHHVcnHFSjsDgFrrObhYn4fH
 jvIbRagXssdhpVbfqv/MRvMPp7/mvHo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796656957;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HhxZk/Ll3dXqFHaKz4BEAWqJZqCgMK8DN7ihmV18V5M=;
 b=Dc0acmGipiT7N76K/tRT/z1rvs0b6MWBNYolLS5JM7h/3hKP8awWEd16QlbGTlPYCajibi
 MURV1oJL/BBqDZBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C804D1388F;
 Mon,  7 Dec 2026 15:22:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Ff3YFTzPFmulIAAAD6G6ig:T3
 (envelope-from <pvorel@suse.cz>); Mon, 07 Dec 2026 15:22:36 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Mon,  7 Dec 2026 16:22:09 +0100
Message-ID: <20261207152210.417149-3-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207152210.417149-1-pvorel@suse.cz>
References: <20261207152210.417149-1-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 28031376C7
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
 DBL_BLOCKED_OPENRESOLVER(0.00)[configure.ac:url,suse.cz:dkim,suse.cz:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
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
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH 2/3] lapi: Remove {name_to,
 open_by}_handle_at() fallbacks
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

name_to_handle_at() and open_by_handle_at() were added into various libc
long time ago:

* glibc 2.14 (2011; we support glibc >= 2.22)
* musl 1.1.21 (2019)
* uclibc-ng v1.0.35 (2020)

It should be safe to remove it.

Signed-off-by: Petr Vorel <pvorel@suse.cz>
---
 configure.ac                     |  1 -
 include/lapi/name_to_handle_at.h | 16 ----------------
 2 files changed, 17 deletions(-)

diff --git a/configure.ac b/configure.ac
index d75e94162d..a921235c60 100644
--- a/configure.ac
+++ b/configure.ac
@@ -136,7 +136,6 @@ AC_CHECK_FUNCS_ONCE([ \
     modify_ldt \
     mount_setattr \
     move_mount \
-    name_to_handle_at \
     open_tree \
     open_tree_attr \
     openat \
diff --git a/include/lapi/name_to_handle_at.h b/include/lapi/name_to_handle_at.h
index 7c76438ece..e5e29011bf 100644
--- a/include/lapi/name_to_handle_at.h
+++ b/include/lapi/name_to_handle_at.h
@@ -14,22 +14,6 @@
 #include "lapi/fcntl.h"
 #include "tst_buffers.h"
 
-#ifndef HAVE_NAME_TO_HANDLE_AT
-static inline int name_to_handle_at(int dfd, const char *pathname,
-                                    struct file_handle *handle,
-                                    int *mount_id, int flags)
-{
-	return tst_syscall(__NR_name_to_handle_at, dfd, pathname, handle,
-			   mount_id, flags);
-}
-
-static inline int open_by_handle_at(int mount_fd, struct file_handle *handle,
-                                    int flags)
-{
-	return tst_syscall(__NR_open_by_handle_at, mount_fd, handle, flags);
-}
-#endif /* HAVE_NAME_TO_HANDLE_AT */
-
 /* Returns a valid pointer on success, NULL on errors */
 static inline struct file_handle *
 allocate_file_handle(int dfd, const char *pathname)
-- 
2.56.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
