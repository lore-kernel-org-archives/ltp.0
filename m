Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E98F606A31D
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 10:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=lExilTt1;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=89gkcydy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=o6pn4pBz;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ft0/byOD
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 9E1673E9DE4
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 11:23:04 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id F05573C01F8
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:22:49 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 799242001D1
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:22:49 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 4C6602215F;
 Thu, 10 Dec 2026 10:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796898167; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bc7nSrknxeRqv5JvipUmXAQNNe8Rp2SUMWLw8hMP+9w=;
 b=lExilTt1xXq+jGPh8bsvC92yQrBy8DYjGlT18ey3r24xJb3jZCWMTDaGSh7AsZK2BFUJsc
 4akBVSDEI4e1ALkSs0uDEcLB7i5jzC4KFoKKSpxEIibwLJBMyQfru1TjEmPHxfTjeDWt5y
 b7AgGHJeL8gzVTfhhq2EPMz/5kfp08g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796898167;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bc7nSrknxeRqv5JvipUmXAQNNe8Rp2SUMWLw8hMP+9w=;
 b=89gkcydyVLaN6E/J5p62FoEFuWiHkpPQlFzf2HNRChbhnRTE0xxKqhlTZJk/cRgupkN3sA
 u8ABDiL/gdvXzfBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796898166; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bc7nSrknxeRqv5JvipUmXAQNNe8Rp2SUMWLw8hMP+9w=;
 b=o6pn4pBzyLJNWHjhrKE8xJ2fZ+ofvBXovZsttGwVq7q+8B4yR8mQd4BxzZOWV2Mf6g+RR9
 /ulx5niWCSSpx542fwuKMrwrj27ONzC588e7zLJ+ItCdWZZZQlzJEkVKFs3jlSVhpH0knj
 DRJ28kFRECc8xE8q7ySK77IzaJZ/fX0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796898166;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bc7nSrknxeRqv5JvipUmXAQNNe8Rp2SUMWLw8hMP+9w=;
 b=Ft0/byODRr1txTeSP0rPshXnHKHvVub5evcQX/HO5pqGiqwrmePr09iPEIr5fSCCjK6hgG
 wAIUvM6T6w5kM7Bw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B74DE13A59;
 Thu, 10 Dec 2026 10:22:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id FndhOHV9GmvaagAAD6G6ig:T3
 (envelope-from <pvorel@suse.cz>); Thu, 10 Dec 2026 10:22:46 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Thu, 10 Dec 2026 11:22:38 +0100
Message-ID: <20261210102239.194330-3-pvorel@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210102239.194330-1-pvorel@suse.cz>
References: <20261210102239.194330-1-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Result: default: False [-10.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; SUSPICIOUS_RECIPS(1.50)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; MID_CONTAINS_FROM(1.00)[];
 R_MISSING_CHARSET(0.50)[]; NEURAL_HAM_SHORT(-0.20)[-1.000];
 MIME_GOOD(-0.10)[text/plain]; TO_DN_SOME(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 URIBL_BLOCKED(0.00)[configure.ac:url,imap1.dmz-prg2.suse.org:helo,suse.cz:email];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RCPT_COUNT_FIVE(0.00)[6]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[suse.cz,open-hieco.net,gmail.com];
 RCVD_COUNT_TWO(0.00)[2]; TAGGED_RCPT(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[configure.ac:url,imap1.dmz-prg2.suse.org:helo,suse.cz:email];
 RCVD_VIA_SMTP_AUTH(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.30
X-Spam-Level: 
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2 2/3] lapi: Remove {name_to,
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

Acked-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Petr Vorel <petr.vorel@gmail.com>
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
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
