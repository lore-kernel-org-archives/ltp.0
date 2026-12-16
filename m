Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5246606A31D
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 12:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wjRji3uw;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ND01ariK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wjRji3uw;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ND01ariK
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6A67F3EA38A
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 13:43:44 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id E93A93E9CD9
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 13:43:17 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 608CD60005A
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 13:43:17 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 1FC9722A4C;
 Wed, 16 Dec 2026 12:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797424995; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=gWHSr76OqEV4KdXzY2Sr4KyNagBblTodhlCVTspJ+VA=;
 b=wjRji3uwJMKYqMpEcpBWn9tWe+3ktJhcPFmB2sMfRFXgmxn1E9fJFQ5J/wLouRO04p9I9G
 RNBYRDu5V7F57B8L+mnfTBB2blgprGfv4CGXDHH3vZinn5J75+dKU/JC6yPZFCb6tJxoUK
 lRnSDrUCpNVrJQsjUyP+z7nzqoB7bmE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797424995;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=gWHSr76OqEV4KdXzY2Sr4KyNagBblTodhlCVTspJ+VA=;
 b=ND01ariK1+XMG8j+6fAgjz/ncga2Ok0lWPXNiVkEFArPcIo5NJ/orNXWtZK/DXEQPyxTNu
 l5sRDUhmmvQz6/BQ==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=wjRji3uw;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=ND01ariK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797424995; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=gWHSr76OqEV4KdXzY2Sr4KyNagBblTodhlCVTspJ+VA=;
 b=wjRji3uwJMKYqMpEcpBWn9tWe+3ktJhcPFmB2sMfRFXgmxn1E9fJFQ5J/wLouRO04p9I9G
 RNBYRDu5V7F57B8L+mnfTBB2blgprGfv4CGXDHH3vZinn5J75+dKU/JC6yPZFCb6tJxoUK
 lRnSDrUCpNVrJQsjUyP+z7nzqoB7bmE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797424995;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=gWHSr76OqEV4KdXzY2Sr4KyNagBblTodhlCVTspJ+VA=;
 b=ND01ariK1+XMG8j+6fAgjz/ncga2Ok0lWPXNiVkEFArPcIo5NJ/orNXWtZK/DXEQPyxTNu
 l5sRDUhmmvQz6/BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8071A13505;
 Wed, 16 Dec 2026 12:43:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id +gdJHGKHImtlOAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Wed, 16 Dec 2026 12:43:14 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Wed, 16 Dec 2026 13:42:53 +0100
Message-ID: <20261216124254.76970-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 1FC9722A4C
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; R_MISSING_CHARSET(0.50)[];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; ARC_NA(0.00)[];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 MIME_TRACE(0.00)[0:+]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 RCPT_COUNT_THREE(0.00)[4]; RCVD_TLS_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:email,suse.cz:dkim];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -12.01
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH 1/2] lib: Allow mnt_data to override default tmpfs size
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

limit_tmpfs_mount_size() appends size=<N>M after the test supplied
mnt_data. tmpfs parses mount options in order, so the library default
silently overrides any size= or nr_blocks= requested by the test.

Put the default size first so that tests can override it in mnt_data.
No test currently passes mnt_data for tmpfs, so there is no change in
behaviour for existing tests.

Signed-off-by: Petr Vorel <pvorel@suse.cz>
---
 include/tst_test.h | 2 ++
 lib/tst_test.c     | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/tst_test.h b/include/tst_test.h
index 80b46f9b1e..04ef73ea14 100644
--- a/include/tst_test.h
+++ b/include/tst_test.h
@@ -277,6 +277,8 @@ struct tst_ulimit_val {
  *
  * @mnt_data: The data passed to :manpage:`mount(2)` when the test library
  *            mounts a device in the case of 'tst_test.mount_device'.
+ *            For tmpfs the library prepends a default ``size=`` option,
+ *            which can be overridden here (e.g. ``size=`` or ``nr_blocks=``).
  *
  * @min_kver: A minimum kernel version supporting the filesystem which has been
  *            created with mkfs.
diff --git a/lib/tst_test.c b/lib/tst_test.c
index a9e679beee..eb8003436f 100644
--- a/lib/tst_test.c
+++ b/lib/tst_test.c
@@ -1273,8 +1273,9 @@ static const char *limit_tmpfs_mount_size(const char *mnt_data,
 	if ((tst_available_mem() / 1024) < (tmpfs_size * 2))
 		tst_brk(TCONF, "No enough memory for tmpfs use");
 
+	/* Put the default first so that test supplied mnt_data can override it */
 	if (mnt_data)
-		snprintf(buf, buf_size, "%s,size=%uM", mnt_data, tmpfs_size);
+		snprintf(buf, buf_size, "size=%uM,%s", tmpfs_size, mnt_data);
 	else
 		snprintf(buf, buf_size, "size=%uM", tmpfs_size);
 
-- 
2.56.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
