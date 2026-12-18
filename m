Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62487606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 11:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=j2WxNimQ;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CcHQTKDn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DhcMMN2h;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5mU6nalT
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id E2E963E8DDC
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 12:20:07 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id A94AE3C02B8
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 12:19:52 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id EC4BE100049C
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 12:19:51 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id D4FFF22469;
 Fri, 18 Dec 2026 11:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797592791;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cJgo08X4+h+v87r6PIa3RMfb60zvlaHWfLbEIZmgaZ0=;
 b=j2WxNimQzy1eG1myzwEHnQvuvijbDPafGMRxdGMvvUaeu5ZXa1vsLYHauMY0HKuc3TgUpP
 rYulxPXR8j75jSfDgPGrdjpoL4F13kjsDOaPDjtJMQ5fia/sSL/kuGGxx9T7ljyd4b6YHE
 UOHdb51QwTIWnBwcic+iaNdOKyTbTaE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797592791;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cJgo08X4+h+v87r6PIa3RMfb60zvlaHWfLbEIZmgaZ0=;
 b=CcHQTKDnPCFb2lrK88Jqfdu50aY62AvEzwbRY5ZQmJ3yHpM+3WwnKYX4lCINQ0ChjzMp9E
 V7xL8pzRRKOgYlAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797592789;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cJgo08X4+h+v87r6PIa3RMfb60zvlaHWfLbEIZmgaZ0=;
 b=DhcMMN2hYY1549T11WMCL8ZZXsjX+b4s/bJeLPr0RSHtQY4MoVo9PzdPZB8UHU3k9lYm2G
 ZSl5FHzYMUa1WUz/JLE/x4S30QyTFjnPYi1zuW3FdcjRpiuaBuUkGv4zrnW1fuKcIslGi7
 FCljseihri1UzUda+CruWzIOySyj3rc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797592789;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cJgo08X4+h+v87r6PIa3RMfb60zvlaHWfLbEIZmgaZ0=;
 b=5mU6nalTzqgZWReTjyD61x7H6Y+tBoA6uoCC/gzRk0d/GK/R1RhqTGdOUpgW8tpuY1JCID
 iEwdmVfL8U9asKCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7FE4E1348F;
 Fri, 18 Dec 2026 11:19:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id rGXxGtUWJWt7PwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Fri, 18 Dec 2026 11:19:49 +0000
Date: Fri, 18 Dec 2026 12:19:39 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Wei-Chung Hsu <weihsu@google.com>, ltp@lists.linux.it
Message-ID: <20261218111939.GA14552@pevik>
References: <20261113190202.1446153-1-weihsu@google.com>
 <ayR7ywGdwOcHWFr1@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayR7ywGdwOcHWFr1@linux.dev>
X-Spamd-Result: default: False [-16.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 REPLY(-4.00)[]; BAYES_HAM(-3.00)[100.00%];
 NEURAL_HAM_LONG(-1.00)[-1.000]; MID_RHS_NOT_FQDN(0.50)[];
 HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 MIME_TRACE(0.00)[0:+]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_THREE(0.00)[4];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:replyto]; 
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -16.50
X-Spam-Level: 
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] lib/tst_fd: Check for __LTP__NR_INVALID_SYSCALL
 before raw syscall()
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

> Wei-Chung Hsu via ltp wrote:

> > +#define tst_fd_syscall(NR, ...) ({ \
> > +	intptr_t tst_ret; \
> > +	if ((NR) == __LTP__NR_INVALID_SYSCALL) { \
> > +		errno = ENOSYS; \
> > +		tst_ret = -1; \
> > +	} else { \
> > +		tst_ret = syscall((NR), ##__VA_ARGS__); \
> > +	} \
> > +	tst_ret; \
> > +})

> Rather than redefining a nearly identical macro in lib/tst_fd.c,
> I would recommend splitting the existing tst_syscall() into
> two layers:

+1

>   tst_syscall_nobrk(): handles invalid syscall numbers without
>                        terminating the test.

>   tst_syscall(): reuses tst_syscall_nobrk() and preserves the
>                  original ENOSYS termination logic.

> Something maybe like:

> #define tst_syscall_nobrk(NR, ...) ({ \
>         intptr_t tst_ret; \
>         if ((NR) == __LTP__NR_INVALID_SYSCALL) { \
>                 errno = ENOSYS; \
>                 tst_ret = -1; \
>         } else { \
>                 tst_ret = syscall((NR), ##__VA_ARGS__); \
>         } \
>         tst_ret; \
> })

> #define tst_syscall(NR, ...) ({ \
>         intptr_t tst_ret = tst_syscall_nobrk(NR, ##__VA_ARGS__); \
>         if (tst_ret == -1 && errno == ENOSYS) { \
>                 TST_SYSCALL_BRK__(NR, #NR); \
>         } \
>         tst_ret; \
> })

> then you can:

> -       fd->fd = syscall(__NR_pidfd_open, getpid(), 0);
> +       fd->fd = tst_syscall_nobrk(__NR_pidfd_open, getpid(), 0);

Looks nice, Wei-chung Hsu, please send v2.

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
