Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A59606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=srAq0RkT;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=AL4h+0VK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rOTroFGR;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eeoGXAsW
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id B7ECE3EC700
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:19:11 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 2A0BF3E6082
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 18:18:55 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 4665560073B
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 18:18:48 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 65AEB1F44F;
 Tue, 22 Dec 2026 17:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797959928;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cnR/8DQTrWHmYL8uWQbqE/8qmrv/H6MXDbw2P/cU7P8=;
 b=srAq0RkTqkd+wpH4FGrIv576jkUKxCfCFeN/sqS+M5izmRg3w1k61l0Y3kK7gHVVxwtk7v
 NcFierkPKTSQ9bpKXieC4fWaGCoV/sfMZzWs9fGPb2Z/12IhrnWJwUSSvi3iMxpprNG/lg
 AgQme8e6VCH3sUI9m6NGXplBGFndDG4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797959928;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cnR/8DQTrWHmYL8uWQbqE/8qmrv/H6MXDbw2P/cU7P8=;
 b=AL4h+0VKzbZpCL8BrhxlkEzk2U3tfUlCXMD9mInwTtz3hIYZDBIbOzw+oqHk+8NFtXPPx4
 zoGZaTmmGU3Bf+BA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=rOTroFGR;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=eeoGXAsW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797959927;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cnR/8DQTrWHmYL8uWQbqE/8qmrv/H6MXDbw2P/cU7P8=;
 b=rOTroFGRb1zKLPVgoxtEfg9NyiWgf6b8OAb9AhDMPOXhyjGNKO+2O3y5UdANbgw7Miw//4
 TpAHDr9pzW5Ih/q1uNLvdyv60xKxNUUGPpdRmq2+yRTTBA4B+Iz6PpahsZK0CbH4m9SsjW
 aEPL3GzRrtaF7pKhKW/rayT95Y85ZtY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797959927;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cnR/8DQTrWHmYL8uWQbqE/8qmrv/H6MXDbw2P/cU7P8=;
 b=eeoGXAsWVO7GpMj7jW/Jh+y9MnfSMvKQKiH3SEp/Jx0u0mWqrVeJ4h+uZw5r+vbxy1d+S+
 kxRgptX/QOOz85BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 289461368B;
 Tue, 22 Dec 2026 17:18:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id J0HbBvewKmseEAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Tue, 22 Dec 2026 17:18:47 +0000
Date: Tue, 22 Dec 2026 18:18:45 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Wake Liu <wakel@google.com>
Message-ID: <20261222171845.GA106179@pevik>
References: <20261116063153.2343830-1-wakel@google.com>
 <20261217143958.1750508-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217143958.1750508-1-wakel@google.com>
X-Rspamd-Queue-Id: 65AEB1F44F
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.71 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; MISSING_XM_UA(0.00)[]; ARC_NA(0.00)[];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_DN_SOME(0.00)[]; REPLYTO_EQ_FROM(0.00)[];
 RCPT_COUNT_FIVE(0.00)[5]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_TLS_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -12.71
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] clock_gettime04: Use SCHED_FIFO for clock
 reading loop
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
Cc: Li Wang <liwang@redhat.com>, Viresh Kumar <viresh.kumar@linaro.org>,
 ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Wake Liu,

...
> Changes in v2:
> - Replace the retry loop with best-effort SCHED_FIFO (priority 1) around
>   each clock's reading loop, restoring SCHED_OTHER immediately afterward,
>   as suggested by Cyril Hrubis.
> - Probe SCHED_FIFO in setup() and fall back to SCHED_OTHER with TINFO on
>   failure so unprivileged runs, containers without CAP_SYS_NICE, and
>   cgroup v2 systems with CONFIG_RT_GROUP_SCHED continue running without
>   failing or TCONF.
> - Use tst_syscall(__NR_sched_{get,set}scheduler) for musl compatibility,
>   and leave non-SCHED_OTHER caller policies untouched.

Interesting, that since v0.9.8 [1]:

1e21e78b ("add support for thread scheduling (POSIX TPS option)")

Kind of musl purism approach.

[1] https://git.musl-libc.org/cgit/musl/commit/?id=1e21e78bf7a5c24c217446d8760be7b7188711c2

> - Link to v1: https://lore.kernel.org/ltp/20261116063153.2343830-1-wakel@google.com/

>  .../syscalls/clock_gettime/clock_gettime04.c  | 43 +++++++++++++++++--
>  1 file changed, 40 insertions(+), 3 deletions(-)

> diff --git a/testcases/kernel/syscalls/clock_gettime/clock_gettime04.c b/testcases/kernel/syscalls/clock_gettime/clock_gettime04.c
> index ca6c42d14..6c0859997 100644
> --- a/testcases/kernel/syscalls/clock_gettime/clock_gettime04.c
> +++ b/testcases/kernel/syscalls/clock_gettime/clock_gettime04.c
> @@ -13,10 +13,12 @@
>   */

>  #include "config.h"
> +#include <sched.h>
>  #include "tse_parse_vdso.h"
>  #include "time64_variants.h"
>  #include "tst_timer.h"
>  #include "tst_safe_clocks.h"
> +#include "lapi/syscalls.h"

>  clockid_t clks[] = {
>  	CLOCK_REALTIME,
> @@ -29,6 +31,17 @@ clockid_t clks[] = {

>  static gettime_t ptr_vdso_gettime, ptr_vdso_gettime64;
>  static long long delta, precise_delta, coarse_delta;
> +static int use_fifo;
> +
> +static void set_sched_policy(int policy, int priority)

IMHO it'd be better to add this into include/tst_sched.h, there are other sched
functions calling raw syscalls.

> +{
> +	struct sched_param sparam = { .sched_priority = priority };
> +
> +	if (tst_syscall(__NR_sched_setscheduler, 0, policy, &sparam))
> +		tst_brk(TBROK | TERRNO, "sched_setscheduler(%s, %d) failed",
> +			policy == SCHED_FIFO ? "SCHED_FIFO" : "SCHED_OTHER",
> +			priority);
> +}

>  static inline int do_vdso_gettime(gettime_t vdso, clockid_t clk_id, void *ts)
>  {
> @@ -100,6 +113,18 @@ static void setup(void)
>  	}

>  	find_clock_gettime_vdso(&ptr_vdso_gettime, &ptr_vdso_gettime64);
> +
> +	if (tst_syscall(__NR_sched_getscheduler, 0) == SCHED_OTHER) {
We already have sys_sched_getscheduler() in include/tst_sched.h.

> +		struct sched_param sparam = { .sched_priority = 1 };
> +
> +		if (tst_syscall(__NR_sched_setscheduler, 0, SCHED_FIFO, &sparam) == 0) {
> +			set_sched_policy(SCHED_OTHER, 0);
> +			use_fifo = 1;
> +		} else {
> +			tst_res(TINFO | TERRNO,
> +				"Failed to set SCHED_FIFO, continuing with SCHED_OTHER");
> +		}
> +	}
>  }

The rest LGTM, thank you!

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
