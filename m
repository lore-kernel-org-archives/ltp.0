Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB2B606A691
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 15:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=s0iDm0Yi;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xl6/r54d;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=L9yedutr;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=p1GtwXFF
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 038903EA644
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 16:23:31 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 77E603EA5D2
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 16:22:39 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id ED109200212
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 16:22:37 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id DCFF6375D9;
 Mon,  7 Dec 2026 15:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796656957; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=xIxcvqnZr3/oorfS9Rb2nEF03pnpRzwE2smfzmbBtxE=;
 b=s0iDm0YiU/kKGMZmhcUtqQ0XzNnStU/tDe3JyNeiOAf8n6myxZcr5G1NvcF+cJiaQDCBI9
 LNbOUagy6CoWeN/z0bbHmsi6ASmyChfCtdftve0Z6vg6MkqQK/tFGHFQu1yb2oku3ukqYV
 7JtAxDnzmXz7DFUOrKjwQE6PFnTE43M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796656957;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=xIxcvqnZr3/oorfS9Rb2nEF03pnpRzwE2smfzmbBtxE=;
 b=Xl6/r54dU1h6EbApeM4pvX1VQxXMSj5f9yPfLfIZhL5RG5Y7z9DwfBaXadkVQqXgQkTVXq
 t/XEYOs/HdcYtQCg==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=L9yedutr;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=p1GtwXFF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796656956; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=xIxcvqnZr3/oorfS9Rb2nEF03pnpRzwE2smfzmbBtxE=;
 b=L9yedutrEII/W/lDvnyPGYPvF7XpdKst0Bl03vAo9aakJRDJEN1GsPIZlBTOVmzT6OhdyJ
 vIEH98+sNpTVAFUInhjGPzZCHQmgwPtjDYL1p2n9r+1+UX5IGORQV4RSfoHVxX1zT5NGNt
 KgbfezD2HezXmPby2zdpdteqwwWM2KY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796656956;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=xIxcvqnZr3/oorfS9Rb2nEF03pnpRzwE2smfzmbBtxE=;
 b=p1GtwXFFB5FoCwt+t0BjGjJtYG9qtispTMFjp50ddeU1dQICrB5zIlIYlEryoVx14gZCTS
 bXeL+SvKvVCbr/Cg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B03DA137EB;
 Mon,  7 Dec 2026 15:22:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Ff3YFTzPFmulIAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 07 Dec 2026 15:22:36 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Mon,  7 Dec 2026 16:22:07 +0100
Message-ID: <20261207152210.417149-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
 FROM_EQ_ENVFROM(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[suse.cz,gmail.com,linux.dev];
 DBL_BLOCKED_OPENRESOLVER(0.00)[configure.ac:url,suse.cz:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 DKIM_TRACE(0.00)[suse.cz:+]; FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: DCFF6375D9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH 0/3]  Remove {name_to,open_by}_handle_at() fallbacks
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

Hi,

first function align fanotify tests with the rest of LTP (using lapi/
functions). Then these fallbacks are removed due being old enough.
Keeping first commit separate in case of removal being reverted.

Kind regards,
Petr

Petr Vorel (3):
  fanotify: Use name_to_handle_at() fallback
  lapi: Remove {name_to,open_by}_handle_at() fallbacks
  Rename lapi/name_to_handle_at.h -> tst_allocate_file_handle.h

 configure.ac                                  |  1 -
 ...handle_at.h => tst_allocate_file_handle.h} | 22 +++----------------
 testcases/kernel/syscalls/fanotify/fanotify.h |  4 +---
 .../kernel/syscalls/fanotify/fanotify13.c     |  5 +----
 .../kernel/syscalls/fanotify/fanotify15.c     |  5 +----
 .../kernel/syscalls/fanotify/fanotify16.c     |  5 +----
 .../kernel/syscalls/fanotify/fanotify22.c     |  6 +----
 .../kernel/syscalls/fanotify/fanotify27.c     |  5 +----
 .../name_to_handle_at/name_to_handle_at01.c   |  2 +-
 .../name_to_handle_at/name_to_handle_at02.c   |  2 +-
 .../name_to_handle_at/name_to_handle_at03.c   |  2 +-
 .../open_by_handle_at/open_by_handle_at01.c   |  2 +-
 .../open_by_handle_at/open_by_handle_at02.c   |  2 +-
 13 files changed, 14 insertions(+), 49 deletions(-)
 rename include/{lapi/name_to_handle_at.h => tst_allocate_file_handle.h} (59%)

-- 
2.56.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
