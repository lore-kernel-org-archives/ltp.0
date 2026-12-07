Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A072606A31F
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 13:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=mp+UMMYI;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oQ+syxxC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=mp+UMMYI;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oQ+syxxC
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id B70A33EA5D8
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:41 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 38C933C008D
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 14:19:27 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 623B21400441
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 14:19:25 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 465E461233;
 Mon,  7 Dec 2026 13:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796649564;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=WzS9Qxl6KldBaYnQwEAX9kxC9aIvQfAnGgpBKEKvsdE=;
 b=mp+UMMYIM0AhR7ZCMceaMGu4Tg9tVMvZzv4lA/DonaztImK0WwYf9WWnv76nIV3fjYZGHB
 y2459WKt8UJjTblFMHZl9uCD2++pImlOdrA9rEnEP67LhUnxdnJIujsQTPdK5kG7QO5UZB
 LEoZEQZjCJSiPNwO3JsRbAs3Yms9hwY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796649564;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=WzS9Qxl6KldBaYnQwEAX9kxC9aIvQfAnGgpBKEKvsdE=;
 b=oQ+syxxCp4udgc71SuKMGioCtx00HfXEUmKFlCQMn6TQhc/gTdeulOgWOrj07oW/UMTgde
 ZQfGCFFnjUfCbQBw==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=mp+UMMYI;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=oQ+syxxC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796649564;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=WzS9Qxl6KldBaYnQwEAX9kxC9aIvQfAnGgpBKEKvsdE=;
 b=mp+UMMYIM0AhR7ZCMceaMGu4Tg9tVMvZzv4lA/DonaztImK0WwYf9WWnv76nIV3fjYZGHB
 y2459WKt8UJjTblFMHZl9uCD2++pImlOdrA9rEnEP67LhUnxdnJIujsQTPdK5kG7QO5UZB
 LEoZEQZjCJSiPNwO3JsRbAs3Yms9hwY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796649564;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=WzS9Qxl6KldBaYnQwEAX9kxC9aIvQfAnGgpBKEKvsdE=;
 b=oQ+syxxCp4udgc71SuKMGioCtx00HfXEUmKFlCQMn6TQhc/gTdeulOgWOrj07oW/UMTgde
 ZQfGCFFnjUfCbQBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1019513996;
 Mon,  7 Dec 2026 13:19:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id G8AUMFuyFmtBJAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 07 Dec 2026 13:19:23 +0000
Date: Mon, 7 Dec 2026 14:19:22 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Anders Roxell <anders.roxell@linaro.org>
Message-ID: <20261207131922.GA380309@pevik>
References: <20261125210933.2913177-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125210933.2913177-1-anders.roxell@linaro.org>
X-Spamd-Result: default: False [-12.71 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 TO_DN_SOME(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 MIME_TRACE(0.00)[0:+];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 ARC_NA(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,suse.cz:replyto,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
 DKIM_TRACE(0.00)[suse.cz:+]; RCPT_COUNT_THREE(0.00)[4];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCVD_TLS_ALL(0.00)[];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MISSING_XM_UA(0.00)[]; REPLYTO_EQ_FROM(0.00)[]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Score: -12.71
X-Spam-Level: 
X-Rspamd-Queue-Id: 465E461233
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v3 0/4] openposix: Run the Open POSIX tests with
 kirk
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Reply-To: Petr Vorel <pvorel@suse.cz>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi anders, all,


> Hi,

> There are no runtest files for the Open POSIX tests, so kirk can not
> run them.

> Patch 1 and 2 make the two mqueues_multi_send_rev tests use one thread
> by default and remove the .args files. Patch 3 rebuilds run.sh when
> the Makefile changes. Patch 4 generates runtest/openposix-* at install
> time. Each line calls a small wrapper that maps the Open POSIX exit
> codes to the LTP ones.

> Changes in v3:
> - Drop "openposix: Install the .args files". Instead use one thread by
>   default in multi_send_rev_1 and multi_send_rev_2, and remove the
>   .args files and the code in run-tests.sh that reads them. (Petr)
> - The runtest files do not read .args files any more.
> - New patch: rebuild run.sh when the Makefile changes.

> Changes in v2:
> - Take the list of tests from the installed run.sh files. v1 used all
>   the files in DESTDIR, so it picked up old tests left from an earlier
>   install, like pthread_detach_1-2. (LTP AI Reviewer)

> This does not cover a removed test directory: its old run.sh stays in
> DESTDIR, so its tests are still listed.

> openposix_run.sh does not use t0 like run-tests.sh does. So a hung test
> is stopped by the kirk timeout and not after 300 seconds. The kirk
> default is 1h for one test and also 1h for the whole suite.

> I ran all three runtest files with kirk on qemu-arm64, with a 6.18.54
> kernel and a Debian forky rootfs. 1735 tests ran in about 17 minutes:
> 1694 pass, 40 TCONF and 1 fail (pthread_rwlock_unlock_3-1). The
> mqueues_multi_send_rev tests pass with the default of one thread.

Whole patchset LGTM, thanks!

Reviewed-by: Petr Vorel <pvorel@suse.cz>

@Li @Cyril I'd prefer to merge sometimes this week, giving you chance to have
look before merge.

Kind regards,
Petr

> v2: https://lore.kernel.org/ltp/20261104225051.402911-1-anders.roxell@linaro.org/
> v1: https://lore.kernel.org/ltp/20261023123436.1274448-1-anders.roxell@linaro.org/

> Cheers,
> Anders

> Anders Roxell (4):
>   openposix: mqueues: Use one thread by default
>   openposix: Remove the .args files
>   openposix: Rebuild run.sh when the Makefile changes
>   openposix: Add runtest files for kirk

>  testcases/open_posix_testsuite/Makefile       | 11 +++++-
>  testcases/open_posix_testsuite/bin/Makefile   |  6 +++-
>  .../open_posix_testsuite/bin/openposix_run.sh | 29 +++++++++++++++
>  .../open_posix_testsuite/bin/run-tests.sh     |  2 +-
>  .../include/mk/config.mk.in                   |  3 ++
>  .../scripts/generate-makefiles.sh             |  2 +-
>  .../scripts/generate-runtest.sh               | 35 +++++++++++++++++++
>  .../mqueues/mqueues_multi_send_rev_1.args     |  1 -
>  .../mqueues/mqueues_multi_send_rev_2.args     |  1 -
>  .../stress/mqueues/multi_send_rev_1.c         |  8 +++--
>  .../stress/mqueues/multi_send_rev_2.c         |  8 +++--
>  11 files changed, 94 insertions(+), 12 deletions(-)
>  create mode 100755 testcases/open_posix_testsuite/bin/openposix_run.sh
>  create mode 100755 testcases/open_posix_testsuite/scripts/generate-runtest.sh
>  delete mode 100644 testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_1.args
>  delete mode 100644 testcases/open_posix_testsuite/stress/mqueues/mqueues_multi_send_rev_2.args

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
