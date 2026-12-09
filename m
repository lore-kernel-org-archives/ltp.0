Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B34E606A31D
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 08:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iXHh5ufW;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4lyVAEHq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=iXHh5ufW;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4lyVAEHq
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 45F173CFDA7
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 09:55:07 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id B53403C025A
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 09:54:50 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 9D8D01A0090C
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 09:54:49 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id DCAF922926;
 Wed,  9 Dec 2026 08:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796806488;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9N+wl+/HbLbXUMnE9tTFd764sQLLq/FOLhMOge/hKts=;
 b=iXHh5ufW0UyZ9tW7FkcVqEQjP0nPjO+peumPgSkYQ6KlZp5zB1FY8mPuw2XcSyvbtgAeT9
 FAARfAN7s3M9j9hN+7B6l64ZvzKfrURd6nxzcHyH/omXgJpm3YPpf848T/aUOSl97Ifgh1
 mz1EKWzX70gHURHXiz+B38mK0wmRhxw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796806488;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9N+wl+/HbLbXUMnE9tTFd764sQLLq/FOLhMOge/hKts=;
 b=4lyVAEHqqT6uxta1dL15elXGedQPBlHLRNdAiYpkfMm5Nj4grxF6tOxVV1XoyBuixbleie
 hJD58AmmO0USTXDQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796806488;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9N+wl+/HbLbXUMnE9tTFd764sQLLq/FOLhMOge/hKts=;
 b=iXHh5ufW0UyZ9tW7FkcVqEQjP0nPjO+peumPgSkYQ6KlZp5zB1FY8mPuw2XcSyvbtgAeT9
 FAARfAN7s3M9j9hN+7B6l64ZvzKfrURd6nxzcHyH/omXgJpm3YPpf848T/aUOSl97Ifgh1
 mz1EKWzX70gHURHXiz+B38mK0wmRhxw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796806488;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9N+wl+/HbLbXUMnE9tTFd764sQLLq/FOLhMOge/hKts=;
 b=4lyVAEHqqT6uxta1dL15elXGedQPBlHLRNdAiYpkfMm5Nj4grxF6tOxVV1XoyBuixbleie
 hJD58AmmO0USTXDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9E614134C6;
 Wed,  9 Dec 2026 08:54:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id q7p1HVgXGWv3KwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Wed, 09 Dec 2026 08:54:48 +0000
Date: Wed, 9 Dec 2026 09:54:47 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Wei Gao <wegao@suse.com>
Message-ID: <20261209085447.GA517697@pevik>
References: <20261123021848.24966-1-wegao@suse.com>
 <20261208154155.GA513294@pevik>
 <axjzJDTDQCHCoigD@autotest-wegao.qe.prg2.suse.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axjzJDTDQCHCoigD@autotest-wegao.qe.prg2.suse.org>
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
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v1] mem/mtest07: Convert shm_test to new LTP API
 and fix race conditions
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

Hi Wei, all,

> > > -shm_test01	shm_test -l 10 -t 2
> > > +shm_test01	shm_test -i 10 -t 20

> > The original test runs 10 sec. Changing it to just 10 iterations probably makes
> > sense (it should be good enough unless the tet was meant to be a stress test),
> > although following the original approach it would be -I 10 (10 sec).
> > I wonder if we even need to run test more times.

> > You changed number of the threads, why? It'd be nice to document the reason even
> > if it's just a better coverage.

> > Also, could you remove -t 20 and use the default (30)?

> Thanks for the detailed review!

> Regarding runtest/mm (-i 10 vs -I 10 and -t 20):
> In the legacy test, -l 10 was actually the internal repetition count (num_reps)
> within the 2 worker threads, not a 10-second duration (the old test created 2
> threads once, and each thread ran a loop of 10 shm attach/detach cycles).
> In v1, removing that internal loop and adding -i 10 caused the framework to
> create and destroy threads on every iteration (20 threads * 10 iterations = 200
> thread creations).

> My understand in v2, I will drop both -i 10 and -t 20 from runtest/mm simply use:
>     shm_test01 shm_test

> Means Running 1 iteration with the default 30 threads (15 concurrent reader/writer
> pairs) already provides much stronger concurrency stress on the IPC subsystem
> than the old test's 2 threads, without repeated thread re-creation, are you agree?

+1

> For the remaining points, I will align the code with the legacy test such as :
>  1. Restore writing and verifying every byte of the segment.
>  2. Restore using 4096 instead of page_size for segment size calculations.

> I will wait one more day for other feedback, after that i will send patchv2.

Sounds good to me.

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
