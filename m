Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA5B606A330
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 16:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ga4vcmbI;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4qUyN+RX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ga4vcmbI;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4qUyN+RX
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 64E583E8DD8
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 17:39:41 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 951CC3C2AF4
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 17:39:25 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 30160200757
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 17:39:25 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 953F521DDF;
 Mon, 21 Dec 2026 16:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797871156;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QC9t6nFhQpiyLsEOm9WJ8sYVoZ85uECtzCEE+R8S4LQ=;
 b=ga4vcmbIX/xFMzcVzfd9bHJd9EyV+1o/b3hb/oReRTLpEMT3X609yaQXU/9mKc+fSKarFF
 vZ/teGZbn9CGcDxxpQNyS5qKT21ej2h482EeQnXdx+sPqR9n4ziJToG9T0pLPSr33Npdp0
 q/49cLfHAbrnO5u/7aGTeNvYXzQZZls=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797871156;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QC9t6nFhQpiyLsEOm9WJ8sYVoZ85uECtzCEE+R8S4LQ=;
 b=4qUyN+RXOLhLlnXGUMVkD6R1KXYWeOebeW7/yHBw2NeTcEomWkyqfiBEuS3FS5t2bBzNv8
 Nh+p2KYv4GtxZHDA==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=ga4vcmbI;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=4qUyN+RX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797871156;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QC9t6nFhQpiyLsEOm9WJ8sYVoZ85uECtzCEE+R8S4LQ=;
 b=ga4vcmbIX/xFMzcVzfd9bHJd9EyV+1o/b3hb/oReRTLpEMT3X609yaQXU/9mKc+fSKarFF
 vZ/teGZbn9CGcDxxpQNyS5qKT21ej2h482EeQnXdx+sPqR9n4ziJToG9T0pLPSr33Npdp0
 q/49cLfHAbrnO5u/7aGTeNvYXzQZZls=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797871156;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QC9t6nFhQpiyLsEOm9WJ8sYVoZ85uECtzCEE+R8S4LQ=;
 b=4qUyN+RXOLhLlnXGUMVkD6R1KXYWeOebeW7/yHBw2NeTcEomWkyqfiBEuS3FS5t2bBzNv8
 Nh+p2KYv4GtxZHDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 555531339F;
 Mon, 21 Dec 2026 16:39:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id YN5aEDNWKWvbCwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 21 Dec 2026 16:39:15 +0000
Date: Mon, 21 Dec 2026 17:39:05 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Li Wang <li.wang@linux.dev>, Cyril Hrubis <chrubis@suse.cz>
Message-ID: <20261221163905.GB416877@pevik>
References: <20261210050725.9024-1-wegao@suse.com>
 <20261210100935.4570-1-linuxtestproject.agent@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210100935.4570-1-linuxtestproject.agent@gmail.com>
X-Spamd-Result: default: False [-12.71 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.cz:replyto];
 ARC_NA(0.00)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 TO_DN_SOME(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; DKIM_TRACE(0.00)[suse.cz:+];
 RCPT_COUNT_THREE(0.00)[4]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MISSING_XM_UA(0.00)[]; REPLYTO_EQ_FROM(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.71
X-Spam-Level: 
X-Rspamd-Queue-Id: 953F521DDF
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] mem/mtest07: Convert shm_test to new LTP API and fix race
 conditions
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

> Hi Wei,

> On Thu Dec 10, 2026, Wei Gao wrote:
> > mem/mtest07: Convert shm_test to new LTP API and fix race conditions

> > +	if (args->is_writer) {
> > +		for (j = 0; j < args->map_size; j++) {
> > +			shmat_addr[j] = 'Y';
> > +			sched_yield();
> > +		}
> > +	} else {
> > +		volatile char buff;
> > +
> > +		for (j = 0; j < args->map_size; j++) {
> > +			buff = shmat_addr[j];
> > +			sched_yield();
> > +		}
> > +		(void)buff;
> > +	}

> Calling sched_yield() on every byte across 30 threads executes ~60M-120M
> syscalls per run (~30s), hitting the 30s default timeout and leaking the
> IPC_PRIVATE shared memory segments when killed with SIGKILL. Step once per
> page (j += page_size) to fault in every page without timing out.

> > +	for (i = 0; i < pairs; i++) {
> > +		size_t map_size = (size_t)(1 + rand() % 1000) * 4096;

> Hardcoding 4096 assumes a 4 KB page size, which does not hold on 16 KB or
> 64 KB page systems (such as aarch64 and ppc64le). Initialize a static
> page_size = getpagesize() in setup() and use it here and as the loop stride.

I'd say agent is wrong here, the reason was to limit memory size in v1, which
took page size into account. [1]
Li, Cyril, can you please double check?

Kind regards,
Petr

[1] https://lore.kernel.org/ltp/20261208154155.GA513294@pevik/

> Verdict - Needs revision

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
