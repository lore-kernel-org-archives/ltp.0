Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E0A606A327
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 16:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qpkoX1Yj;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jvxaoUHp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1eJZIiyT;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d/M7IEXK
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id E4BCE3E8E9E
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 17:52:00 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id F35413E61CB
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 17:51:45 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 5853B600802
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 17:51:45 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 3EC8022625;
 Wed, 16 Dec 2026 16:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797439904;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=DU00GoqBxpS3LanyhCApsGvZT++I8dGW5n95+u/YxmE=;
 b=qpkoX1YjA0KZRVxW0GLFWVZtEibFEOK7gWYFodUw5FSqiQpvF8TijlSLP9AsR6ls1DpdEH
 75WJenAuOkVDA+ISLRaCG512B3jIjAxgRKNC9eB/rV6q2xmz7kMBQNNpNVNajpkfNSjyzm
 2CW+8U6K1a6K5754zx5gDAk0tlgDtcA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797439904;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=DU00GoqBxpS3LanyhCApsGvZT++I8dGW5n95+u/YxmE=;
 b=jvxaoUHpKIfsnYMoB8E7DpCcapQozq5oEI1TSRH8VJJ46vU80dfNYJEW9t5+M/vcs941eV
 69iiYYXpOCkoDxCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797439903;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=DU00GoqBxpS3LanyhCApsGvZT++I8dGW5n95+u/YxmE=;
 b=1eJZIiyT4ViWdTWOWFXnXze/nbdaXk3Vathe6lZdCIzIBRVBCoa2UztnTak/w6d3kFOyR8
 wSYg8PVfYYl5U5Z4PhgplLBdYXV6+sn0iUHOpZfbiWYitgvG+p5PKmDUH+M2kQLutsCqr9
 FFDS0f4K9RHwLJ6M3fuv8HaE9RTjphE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797439903;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=DU00GoqBxpS3LanyhCApsGvZT++I8dGW5n95+u/YxmE=;
 b=d/M7IEXK+96noNtSq1K00GSzhhL5MZCEd8/u0kGMTON8J0k5R63XhoY1qcQpBWRJnM4/7l
 WVmaBpsyu1I4iqBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C4DC613505;
 Wed, 16 Dec 2026 16:51:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id ZVqhLp7BImv9NwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Wed, 16 Dec 2026 16:51:42 +0000
Date: Wed, 16 Dec 2026 17:51:41 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Wang Yibo <wangyibo@kylinos.cn>
Message-ID: <20261216165141.GA84503@pevik>
References: <20261215094148.1069245-1-wangyibo@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215094148.1069245-1-wangyibo@kylinos.cn>
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_FIVE(0.00)[5];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[kylinos.cn:email,imap1.dmz-prg2.suse.org:helo,suse.cz:replyto];
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Level: 
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [RFC PATCH] refluxfs: require a minimum number of race
 iterations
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

Hi Wang Yibo,

my 2 cents bellow, Martin and Cyril are better experts for CVE.
FYI I'm not sure how much time has Andrea for LTP nowadays.

> Hi Andrea, all,

> While running the refluxfs reproducer in downstream regression testing,
> we noticed that the test can report TPASS on a vulnerable kernel when
> the machine is slow or the fuzzy-sync alignment does not converge: the
> verdict only depends on the source file surviving the runtime budget,
> not on how many race iterations actually ran.

> Some numbers from our testing (180 s budget):

>   - vulnerable 5.4-based kernel: corruption triggered around iteration
>     8200
>   - fixed kernel: about 600000 iterations completed within the budget

> The attached patch adds a MIN_LOOPS floor (20000, comfortably above the
> observed hit point and far below the fixed-kernel throughput). If the
> budget expires before the floor is reached, the test reports TBROK
> instead of passing, and the TPASS message now includes the executed
> loop count so borderline runs are visible in the log.

> We verified this with an A/B comparison on a vulnerable 4.19-based
> aarch64 kernel: same machine, same LTP build, runtime reduced to 2 s,
> four runs per version. The unpatched test reported TPASS in 3 of 4 runs
> (the race hit only once, at loop 627); the patched version never passed
> falsely, stopping short runs with TBROK instead (e.g. 10747 loops against
> the 20000 floor). One such 10747-loop run is below iteration 11345, where
> the same kernel corrupted the source file in a default 180 s run, so the
> old code would have passed a kernel whose race window had barely been
> exercised.

> Before sending this as a formal patch, a few questions:

> 1. Is TBROK the right result for "not enough iterations", or would you
>    prefer TCONF / TFAIL?

MHO it should be at least TCONF (I'd consider TFAIL a false positive, and TBROK
more or less the same).

> 2. Is a fixed 20000 floor acceptable across architectures, or should it
>    scale with the runtime budget?
I have no idea.

> 3. A downstream variant of the reproducer uses multiple racer threads
>    plus a few background threads consuming XFS log space (O_DIRECT
>    writes + fdatasync + ftruncate loops) to widen the ILOCK-drop window;
>    it reproduced the corruption within roughly 1700 rounds. Would such
>    a log-pressure helper be welcome in the upstream test, or do you
>    prefer to keep the current two-thread fzsync design?

I'll try to have look at the downstream code again to have more idea.
IMHO the speedup is always welcome, but I suppose it'd get much more complicated
(LTP fuzzy sync does not supports only 2 threads).

> 4. For impact demonstration we keep a downstream PoC (derived from the
>    Qualys advisory) that reproduces the privilege-escalation effect
>    against a copy of /etc/passwd placed on the scratch XFS; the real
>    /etc/passwd is never touched. Is there any interest in an optional
>    impact-demo phase in LTP, or should the test stay
>    corruption-detection only?

IMHO corruption-detection only is good enough for the LTP purpose (test kernel
vulnerability).

> Thanks,
> Wang Yibo

> From 3f4a5ca824d44a5aec7c2cea28fa6cc12e8b2b71 Mon Sep 17 00:00:00 2001
> From: Wang Yibo <wangyibo@kylinos.cn>
> Date: Tue, 15 Dec 2026 10:12:12 +0800
> Subject: [PATCH] refluxfs: require a minimum number of race iterations

> The test passes as long as the source file survives the runtime budget,
> regardless of how many race iterations actually ran. On a slow or loaded
> machine, or when the fuzzy-sync alignment does not converge, only a few
> iterations may run within the budget, and a vulnerable kernel can pass
> simply because the race window was never exercised enough.

> On a vulnerable 5.4-based kernel the corruption triggered around
> iteration 8200, while a fixed kernel completed about 600000 iterations
> within the same budget. Require at least 20000 iterations before
> reporting a pass, and print the executed loop count in the TPASS
> message. If the budget expires earlier, report TBROK instead.

> Signed-off-by: Wang Yibo <wangyibo@kylinos.cn>
> ---
>  testcases/cve/refluxfs.c | 23 +++++++++++++++++++++--
>  1 file changed, 21 insertions(+), 2 deletions(-)

> diff --git a/testcases/cve/refluxfs.c b/testcases/cve/refluxfs.c
> index bdf5d32..b464fe1 100644
> --- a/testcases/cve/refluxfs.c
> +++ b/testcases/cve/refluxfs.c
> @@ -35,6 +35,9 @@
>   *   page cache (``O_DIRECT``): any byte differing from the original
>   *   pattern means a racing write refluxed into the source file and the
>   *   kernel is vulnerable
> + * - A pass additionally requires at least MIN_LOOPS iterations: a run that
> + *   executes fewer rounds within the runtime budget is reported as broken
> + *   instead of passed, so a slow machine cannot mask the bug
>   */

>  #include <pwd.h>
> @@ -49,6 +52,16 @@
>  #define TARGET		WORKDIR "/target"
>  #define CLONE		WORKDIR "/clone"

> +/*
> + * Minimum number of race iterations for a conclusive pass. On a vulnerable
> + * 5.4-based kernel the corruption triggered around iteration 8200, while a
> + * fixed kernel completed about 600000 iterations within the default runtime
> + * budget. 20000 sits well above the observed hit point and far below the
> + * fixed-kernel throughput, so a slow or misaligned run cannot silently pass
> + * an unfixed kernel.
> + */
> +#define MIN_LOOPS	20000
> +
>  static char *tbuf, *wbuf, *rbuf;

>  static int target_fd = -1;
> @@ -177,8 +190,14 @@ static void run(void)
>  		}
>  	}

> -	if (!corrupted)
> -		tst_res(TPASS, "Source file survived racing O_DIRECT writers");
> +	if (!corrupted) {
> +		if (pair.exec_loop < MIN_LOOPS)
> +			tst_brk(TBROK, "Only %d loops ran (< %d), not enough to prove the fix",
> +				pair.exec_loop, MIN_LOOPS);

Also, it could mention hint about LTP_RUNTIME_MUL?
I suppose we don't want to increase timeout more.

Also, I like using while (tst_fzsync_run_a(&pair)) more than
approach used in  ghostlock.c (using looping with attempts).

Kind regards,
Petr

> +
> +		tst_res(TPASS, "Source file survived racing O_DIRECT writers (%d loops)",
> +			pair.exec_loop);
> +	}
>  }

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
