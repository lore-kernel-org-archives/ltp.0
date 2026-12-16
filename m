Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B225606A31F
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 10:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=nzXoiBtB;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ih9Y71jj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=nzXoiBtB;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ih9Y71jj
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id C13453E8E4E
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 11:07:03 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 11AB03E8E50
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 11:06:05 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 6A80A1400552
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 11:06:03 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 9F5AD1F449;
 Wed, 16 Dec 2026 10:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797415557; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=xIxcvqnZr3/oorfS9Rb2nEF03pnpRzwE2smfzmbBtxE=;
 b=nzXoiBtBA1psxo9XxGQdgCCTemBfMo1w1khJNdKp5l8JRFxxn7QqopXf+vQ4292tYLCV05
 Xx6Ia3Q62cXVu52GM5JIJP8kKPYToHpgxzTb3KN1oGOH0mKv7rt7qsyytvahZGPxBcdDxr
 Hlc32nO59aB/0q0rUQMLGcu3DfhHjJw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797415557;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=xIxcvqnZr3/oorfS9Rb2nEF03pnpRzwE2smfzmbBtxE=;
 b=Ih9Y71jjxQTVec+q+MTNsNYE2VWqbsQUDD8PdfSTYg1iuRCT4X9puuev0ZI2Ice15C/WUc
 lIh/Dkthq+Z5w7BQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797415557; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=xIxcvqnZr3/oorfS9Rb2nEF03pnpRzwE2smfzmbBtxE=;
 b=nzXoiBtBA1psxo9XxGQdgCCTemBfMo1w1khJNdKp5l8JRFxxn7QqopXf+vQ4292tYLCV05
 Xx6Ia3Q62cXVu52GM5JIJP8kKPYToHpgxzTb3KN1oGOH0mKv7rt7qsyytvahZGPxBcdDxr
 Hlc32nO59aB/0q0rUQMLGcu3DfhHjJw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797415557;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=xIxcvqnZr3/oorfS9Rb2nEF03pnpRzwE2smfzmbBtxE=;
 b=Ih9Y71jjxQTVec+q+MTNsNYE2VWqbsQUDD8PdfSTYg1iuRCT4X9puuev0ZI2Ice15C/WUc
 lIh/Dkthq+Z5w7BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 83EB213505;
 Wed, 16 Dec 2026 10:05:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Qj5BHIViImsxFAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Wed, 16 Dec 2026 10:05:57 +0000
From: Petr Vorel <pvorel@suse.cz>
To: ltp@lists.linux.it
Date: Wed, 16 Dec 2026 11:05:44 +0100
Message-ID: <20261216100547.27577-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_CONTAINS_FROM(1.00)[]; R_MISSING_CHARSET(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
 ARC_NA(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 FREEMAIL_CC(0.00)[suse.cz,gmail.com,linux.dev];
 TO_DN_SOME(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; FROM_HAS_DN(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCPT_COUNT_FIVE(0.00)[5]; FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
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
