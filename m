Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E4B606A31A
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 15:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ovJ96IDf;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=K0lQ1tWp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=0q3LWQdP;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xt3pII/J
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 3F4813EC674
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 16:08:46 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 298AE3E4E89
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 16:08:31 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id B9E8620097A
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 16:08:30 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id E8331224C5;
 Wed, 23 Dec 2026 15:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798038501;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1ZBRt8MDqp4OPUDToalh6L28cWqeuWEE43TwWAPAMB0=;
 b=ovJ96IDfp19MHRTJK4SUdrF7w1fKtloMV6AjnHF86nGoMHowGHjKmjl73WRgINHSxMTEOA
 iIiPF8n51bhwp3KByvWsjAsxdq7Ebmkaq+JM2Ay0P5f3/fOK9L9i+if1PQgNwqrZiVdfKd
 oIwSKGvx6wkKV6qtowTvt9Rll9auFXo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798038501;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1ZBRt8MDqp4OPUDToalh6L28cWqeuWEE43TwWAPAMB0=;
 b=K0lQ1tWpLGj/QVBUYeo7z9YMofyDqn28pE15RutUASTSY+dnPSGqAVn3Epwp7DaOJFZd8Q
 qyal35M0TVdcNiCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798038500;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1ZBRt8MDqp4OPUDToalh6L28cWqeuWEE43TwWAPAMB0=;
 b=0q3LWQdP/BN5NklUg+wqklh2tgPVPMwWhoVcrcNRVVM+2yjSMxrDq03zoq2AuZOFvUpWdw
 IhPwQjx3YM9M3lIDeUyvbyJVsrkLyegNK6/GOofnEiQ1S4c6aZ/pRw6MhLLmm7HWrdndeN
 s+Oc5KA/wMOsjtDg2jJnar4hPt0I27M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798038500;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1ZBRt8MDqp4OPUDToalh6L28cWqeuWEE43TwWAPAMB0=;
 b=Xt3pII/JUsOfp3Cf2RrkQURhQTGvr1bOANS40spmVlM7UeWuPbZR0Qm6z/WIPAo6+xSDZE
 MAlLVcTCPzZqfjDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A45CC13523;
 Wed, 23 Dec 2026 15:08:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id wj79JeLjK2vlWAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Wed, 23 Dec 2026 15:08:18 +0000
Date: Wed, 23 Dec 2026 16:08:17 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Ricardo =?utf-8?B?Qi4gTWFybGnDqHJlIChTVVNFKQ==?= <ricardo@marliere.net>
Message-ID: <20261223150817.GA166406@pevik>
References: <ayo607FJC9L2KCPi@linux.dev>
 <20261222193901.336600-1-avinesh.kumar@suse.com>
 <DNRJY3H9UMBV.2QG3PV9CRVL0R@marliere.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <DNRJY3H9UMBV.2QG3PV9CRVL0R@marliere.net>
X-Spam-Score: -12.50
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_FIVE(0.00)[6];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:replyto]; 
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v3] cve: Add Dirty Wrap kTLS page-cache corruption
 test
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

Hi Avinesh, all,

TL;DR: merged, thank to all!

> Re-ran the tests,

>    Kernel                         Fix  Trigger        Result
>    mainline 80a141905909          yes  deterministic  TPASS
>    mainline 80a141905909^         no   deterministic  TFAIL
>    SLE15-SP7 631e2a3f6f79 (6.4)   yes  deterministic  TPASS
>    v6.1.195                       yes  race           TPASS
>    v6.1.195 without the fix       no   race           TFAIL (3/3)
>    v5.15.227                      no   race           TFAIL (3/3)
>    SLE12-SP5 (4.12)               yes  -              TBROK (kTLS disabled)

Ricardo, first, thanks for doing testing. Just after merge I noticed you added
your TBT for v2. Normally, I'd probably added it to v3, but too late now.

> The two comments from before still stands (ENOTSUPP and lapi/socket.h)

I also tested on many sles versions, including SLE12-SP5 and got TCONF:

	tst_test.c:1449: TCONF: linux/tls.h is missing

That's why I haven't modified the condition before merge (referring to your
comment in v2: "- In SLE12-SP5, kTLS is disabled and setsockopt(TCP_ULP, "tls")
fails with ENOTSUPP (524). The test reports that as TBROK, but it should be
TCONF.")

While it'd be great to add missing support into lapi/tls.h to avoid depending on
it (it will require more changes) + we have another CVE which depends on
<linux/tls.h>, I decided to merge now as is and improve later.

Your other point "It uses SOL_TLS without including lapi/socket.h. The build
fails with older C library headers.": I suppose this is guarded by HAVE_LINUX_TLS_H
(<linux/tls.h> was added in v4.13-rc1 in (2017-06-14), released in v4.13
(2017-09-03), SOL_TLS added in major libc soon:
* glibc in 2017-09-07, released in glibc-2.27 (2018-02-01)
* musl in 2017-11-26, released in v1.1.20 (2018-09-04)

I don't think we need to bother unless some LTS distro really miss it.
If we implement backporting required parts from <linux/tls.h> to lapi/tls.h
then probably lapi/socket.h will be needed.

...
> > +++ b/testcases/cve/Makefile
> > @@ -9,7 +9,7 @@ CFLAGS			+= -D_GNU_SOURCE

nit: we define _GNU_SOURCE in Makefile

> >  stack_clash:	CFLAGS += -fno-optimize-sibling-calls -Wno-infinite-recursion

> > -cve-2014-0196 cve-2016-7117 cve-2017-2671 cve-2017-17052 cve-2017-17053 ghostlock refluxfs:  CFLAGS += -pthread
> > +cve-2014-0196 cve-2016-7117 cve-2017-2671 cve-2017-17052 cve-2017-17053 ghostlock refluxfs dirtywrap:  CFLAGS += -pthread
> >  cve-2014-0196 cve-2016-7117 cve-2017-2671:  LDLIBS += -lrt

> > --- /dev/null
> > +++ b/testcases/cve/dirtywrap.c
...
> > +#ifndef _GNU_SOURCE
> > +#define _GNU_SOURCE
> > +#endif

That's why I removed this part before merge.

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
