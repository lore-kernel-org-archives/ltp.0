Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA60606A339
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 10:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=nrJDiGgt;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ID7jg6sG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oENA3TQs;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BgFPLamZ
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 724133E9DEE
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 11:23:49 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id D4C9F3E9E07
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:22:58 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 5B33D2003B2
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:22:58 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id B801021E24;
 Thu, 10 Dec 2026 10:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796898170; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=juXV3JlCGCPWsS1LuMNWA9LVKIYhj6+MWb1XNKX60ZM=;
 b=nrJDiGgtaxr6psiTzOJ9kgTyQVeyLCTfFCoPEg/1Xz2yoQbxQEpM5E36bjJTCLk4a8FQYk
 FGu7+IUHTzQODyKF1IFr4Tw7mDD1pjV1VcwtmVHJFGPh6sWQwtos6+KwaD8F8KknZPwfKc
 ++MB83Mulr4X/BUb30aCE4y1TiMvtJQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796898170;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=juXV3JlCGCPWsS1LuMNWA9LVKIYhj6+MWb1XNKX60ZM=;
 b=ID7jg6sGcwiPgiFvRpH9nDN1cCMyVXxutN1LEbM9RVd64CAlpGgEzdih5schvLByVRRqPn
 N/So1INfV4IOtaDw==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=oENA3TQs;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=BgFPLamZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796898165; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=juXV3JlCGCPWsS1LuMNWA9LVKIYhj6+MWb1XNKX60ZM=;
 b=oENA3TQsSiaS52//wK9oi0L/9FyPKPsMZJyR2s+XgEMhW+Ba7tVWvoADx/EfRjtz5rdx7O
 GDDMd0We9Scd8kRNPmzjVWwpq6xB/DDJFwL8591kWIbB0hChVlALblvEZ9Pis+Jyq6I6RO
 Ul4nzMp8rL/SjKdZQGKDviNZO/yaH4s=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796898165;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=juXV3JlCGCPWsS1LuMNWA9LVKIYhj6+MWb1XNKX60ZM=;
 b=BgFPLamZLfYj7UUaogiKHO2lDhLuP4Am3doaEejCIGpqydlmUXNfZuqlivuSvZ+fNko2dd
 KQRQMuGcMgscztCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1EAE7132DD;
 Thu, 10 Dec 2026 10:22:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id FndhOHV9GmvaagAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Thu, 10 Dec 2026 10:22:46 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Thu, 10 Dec 2026 11:22:36 +0100
Message-ID: <20261210102239.194330-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Result: default: False [-10.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; SUSPICIOUS_RECIPS(1.50)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; MID_CONTAINS_FROM(1.00)[];
 R_MISSING_CHARSET(0.50)[];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 MIME_TRACE(0.00)[0:+];
 URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,configure.ac:url];
 ARC_NA(0.00)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 TO_DN_SOME(0.00)[];
 FREEMAIL_CC(0.00)[gmail.com,open-hieco.net,suse.cz];
 RCVD_TLS_ALL(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[configure.ac:url,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 RCPT_COUNT_FIVE(0.00)[5];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 RCVD_VIA_SMTP_AUTH(0.00)[]; TAGGED_RCPT(0.00)[];
 DKIM_TRACE(0.00)[suse.cz:+];
 RBL_NIXSPAM_FAIL(0.00)[2a07:de40:b281:104:10:150:64:97:server fail];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -10.51
X-Spam-Level: 
X-Rspamd-Queue-Id: B801021E24
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2 0/3] fanotify: Use name_to_handle_at() fallback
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

From: Petr Vorel <petr.vorel@gmail.com>

Hi,

changes v1->v2:
* Avoid using lapi/name_to_handle_at.h (1st commit) and
  tst_allocate_file_handle.h (3rd commit) in fanotify*.c
  (include it only in fanotify.h and in other files) (Huaisheng Ye)

Link to v1:
https://lore.kernel.org/ltp/20261207152210.417149-1-pvorel@suse.cz/T/#t

Kind regards,
Petr

Petr Vorel (3):
  fanotify: Use name_to_handle_at() fallback
  lapi: Remove {name_to,open_by}_handle_at() fallbacks
  Rename lapi/name_to_handle_at.h -> tst_allocate_file_handle.h

 configure.ac                                  |  1 -
 ...handle_at.h => tst_allocate_file_handle.h} | 22 +++----------------
 testcases/kernel/syscalls/fanotify/fanotify.h |  4 +---
 .../kernel/syscalls/fanotify/fanotify13.c     |  4 ----
 .../kernel/syscalls/fanotify/fanotify15.c     |  4 ----
 .../kernel/syscalls/fanotify/fanotify16.c     |  4 ----
 .../kernel/syscalls/fanotify/fanotify22.c     |  5 -----
 .../kernel/syscalls/fanotify/fanotify27.c     |  4 ----
 .../name_to_handle_at/name_to_handle_at01.c   |  2 +-
 .../name_to_handle_at/name_to_handle_at02.c   |  2 +-
 .../name_to_handle_at/name_to_handle_at03.c   |  2 +-
 .../open_by_handle_at/open_by_handle_at01.c   |  2 +-
 .../open_by_handle_at/open_by_handle_at02.c   |  2 +-
 13 files changed, 9 insertions(+), 49 deletions(-)
 rename include/{lapi/name_to_handle_at.h => tst_allocate_file_handle.h} (59%)

-- 
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
