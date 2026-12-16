Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17CF606A31D
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 15:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tT5Z4btg;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=K2NIsemE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tT5Z4btg;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=K2NIsemE
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id F00333EA382
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 16:21:55 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id C06283E62D0
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 16:21:41 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 6882020096E
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 16:21:41 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 63A7C22012;
 Wed, 16 Dec 2026 15:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797434500;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=2XCIUS8DGRvtn7DD+MX7CaT7cRV5WV+uCsMQVG0aJA4=;
 b=tT5Z4btgmYmZpUmeI0CUyiaWP/dsOq2MBy2Vaj29nZ8aAZUT978MTGWS//KhfopNkBXmzN
 7YCjzk28jb/cxEu2hXVgG+E22CraVcOr3jfkLoBbLa1rUGHBol1JFeFiR9iQowS6SFP+lE
 1NmnFvRgSROBHbhdkPEHCoGuSesHXzk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797434500;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=2XCIUS8DGRvtn7DD+MX7CaT7cRV5WV+uCsMQVG0aJA4=;
 b=K2NIsemEMeUOp+4fNr9p/pPOKEP6Hh6zTEZ9h5FcI2lCymtmRtE8ep2gDZ3DGXhjQ5kFcD
 yr7j+RpReAQWHCCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797434500;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=2XCIUS8DGRvtn7DD+MX7CaT7cRV5WV+uCsMQVG0aJA4=;
 b=tT5Z4btgmYmZpUmeI0CUyiaWP/dsOq2MBy2Vaj29nZ8aAZUT978MTGWS//KhfopNkBXmzN
 7YCjzk28jb/cxEu2hXVgG+E22CraVcOr3jfkLoBbLa1rUGHBol1JFeFiR9iQowS6SFP+lE
 1NmnFvRgSROBHbhdkPEHCoGuSesHXzk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797434500;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=2XCIUS8DGRvtn7DD+MX7CaT7cRV5WV+uCsMQVG0aJA4=;
 b=K2NIsemEMeUOp+4fNr9p/pPOKEP6Hh6zTEZ9h5FcI2lCymtmRtE8ep2gDZ3DGXhjQ5kFcD
 yr7j+RpReAQWHCCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2A72613408;
 Wed, 16 Dec 2026 15:21:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id RGJoB4SsImvVWgAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Wed, 16 Dec 2026 15:21:40 +0000
Date: Wed, 16 Dec 2026 16:21:38 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Avinesh Kumar <avinesh.kumar@suse.com>
Message-ID: <20261216152138.GA86727@pevik>
References: <20261112193501.420658-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261112193501.420658-1-avinesh.kumar@suse.com>
X-Spam-Score: -12.50
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-0.985]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_THREE(0.00)[4];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.cz:email,suse.cz:replyto,imap1.dmz-prg2.suse.org:helo];
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] cve/ghostlock: Skip the test in 32-bit compat mode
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

Hi all,

> struct prctl_mm_map has a pointer member (auxv) and PR_SET_MM_MAP has no
> compat handling, so a 64-bit kernel rejects the 32-bit layout with EINVAL:

>   ghostlock.c:202: TBROK: PR_SET_MM_MAP failed for all auxv sizes: EINVAL (22)

> native 64-bit run covers the generic rtmutex/futex PI code, hence skip on
> compat mode.

I'm ok with it.
Acked-by: Petr Vorel <pvorel@suse.cz>

@Cyril @Li: any objection?

Kind regards,
Petr

> Signed-off-by: Avinesh Kumar <avinesh.kumar@suse.com>
> ---
>  testcases/cve/ghostlock.c | 1 +
>  1 file changed, 1 insertion(+)

> diff --git a/testcases/cve/ghostlock.c b/testcases/cve/ghostlock.c
> index b37d6e9ca4e1..f0f84c8fbd90 100644
> --- a/testcases/cve/ghostlock.c
> +++ b/testcases/cve/ghostlock.c
> @@ -265,6 +265,7 @@ static struct tst_test test = {
>  	.test_all = run,
>  	.runtime = 180,
>  	.needs_checkpoints = 1,
> +	.skip_in_compat = 1,
>  	.needs_kconfigs = (const char *[]) {
>  		"CONFIG_CHECKPOINT_RESTORE=y",
>  		"CONFIG_FUTEX_PI=y",

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
