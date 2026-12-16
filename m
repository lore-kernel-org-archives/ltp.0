Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD41606A31D
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 12:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=niCcM3k0;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=v+ezWQ+h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=niCcM3k0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=v+ezWQ+h
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 51B7F3E9CD9
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 13:43:31 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id B24AC3E6269
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 13:43:17 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 975321400325
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 13:43:15 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id B7C621FB19;
 Wed, 16 Dec 2026 12:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797424994; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QOpwgAZy3rLTyiw+6SRqGkdaC9qXb/MBLGntBqdxFOY=;
 b=niCcM3k0JyvQy5fUw6jSjrAH89zodFX//B2t2KXqJnKxw2X51hvjHAW7KFcYng/iKHuFao
 sqRIKGOpbUGfGyq9M1MQYc4W1PjixPF4enG5YZxnHJf3+cO1AaNNaZZSIIXIL+8kkkHD1M
 K3SJLzxt3dig/7ohAxy0UtILcBmeP4w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797424994;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QOpwgAZy3rLTyiw+6SRqGkdaC9qXb/MBLGntBqdxFOY=;
 b=v+ezWQ+hP5zi0vc2SunFWNqhlAuLOlqxlwtcxDDEUu7dGaQM8iYB+2xmZxIz7cLZOjlTMy
 kgVCmqykU6L/JCAQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797424994; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QOpwgAZy3rLTyiw+6SRqGkdaC9qXb/MBLGntBqdxFOY=;
 b=niCcM3k0JyvQy5fUw6jSjrAH89zodFX//B2t2KXqJnKxw2X51hvjHAW7KFcYng/iKHuFao
 sqRIKGOpbUGfGyq9M1MQYc4W1PjixPF4enG5YZxnHJf3+cO1AaNNaZZSIIXIL+8kkkHD1M
 K3SJLzxt3dig/7ohAxy0UtILcBmeP4w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797424994;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QOpwgAZy3rLTyiw+6SRqGkdaC9qXb/MBLGntBqdxFOY=;
 b=v+ezWQ+hP5zi0vc2SunFWNqhlAuLOlqxlwtcxDDEUu7dGaQM8iYB+2xmZxIz7cLZOjlTMy
 kgVCmqykU6L/JCAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9A23F1350B;
 Wed, 16 Dec 2026 12:43:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id +gdJHGKHImtlOAAAD6G6ig:T2
 (envelope-from <pvorel@suse.cz>); Wed, 16 Dec 2026 12:43:14 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Wed, 16 Dec 2026 13:42:54 +0100
Message-ID: <20261216124254.76970-2-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216124254.76970-1-pvorel@suse.cz>
References: <20261216124254.76970-1-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; R_MISSING_CHARSET(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email];
 FROM_HAS_DN(0.00)[]; ARC_NA(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_DN_SOME(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 FROM_EQ_ENVFROM(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCPT_COUNT_FIVE(0.00)[5]; RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH 2/2] inode01: Use nr_blocks=8192 for tmpfs
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Wake Liu <wakel@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

After commit 3c212bef5d11 ("inode01: Drop redundant 512MB dev_min_size
requirement") inode01 runs on tmpfs with the library default size=32M.

tmpfs allocates a whole page per non-empty file, the parallel scenario
(5 workers, 5460 non-empty files) therefore needs 5460 pages. 32MB is
8192 pages on 4KB, but only 2048 on 16KB and 512 on 64KB page size
kernels, where the test fails with ENOSPC.

Request nr_blocks=8192 in a tmpfs entry of .filesystems, i.e. the same
number of pages the default gives on 4KB, regardless of the page size.
This relies on the previous commit, which lets mnt_data override the
library default tmpfs size.

Fixes: 3c212bef5d11 ("inode01: Drop redundant 512MB dev_min_size requirement")
Reported-by: Wake Liu <wakel@google.com>
Signed-off-by: Petr Vorel <pvorel@suse.cz>
---
Alternative solution for problem on tmpfs reported by Wake Liu:
https://patchwork.kernel.org/project/ltp/patch/20261215143238.2954725-1-wakel@google.com/

 testcases/kernel/fs/inode/inode01.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/testcases/kernel/fs/inode/inode01.c b/testcases/kernel/fs/inode/inode01.c
index 09e0e9da0c..4462ed889d 100644
--- a/testcases/kernel/fs/inode/inode01.c
+++ b/testcases/kernel/fs/inode/inode01.c
@@ -257,6 +257,11 @@ static struct tst_test test = {
 	.all_filesystems = 1,
 	.filesystems = (struct tst_fs[]) {
 		{.type = "exfat", .mkfs_opts = (const char *const[]) {"-c", "4K", NULL}},
+		/*
+		 * tmpfs uses a whole page per non-empty file, the parallel
+		 * scenario needs 5460 pages, give it 8192 on any page size.
+		 */
+		{.type = "tmpfs", .mnt_data = "nr_blocks=8192"},
 		{}
 	},
 	.needs_root = 1,
-- 
2.56.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
