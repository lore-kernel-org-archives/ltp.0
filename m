Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C321606A320
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 10:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y5rJJfz7;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uxF6UaKG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y5rJJfz7;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uxF6UaKG
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id D6F9B3E8E54
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 11:43:19 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 510873E1F40
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 11:43:02 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 0579860079B
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 11:43:01 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id F39E42219F;
 Wed, 16 Dec 2026 10:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797417781; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=HMsd/BpYAY3qsjI+PBgbSCfR8Sm7Ue9RRuS0Qn2RtxI=;
 b=Y5rJJfz7UErWgkiSWRtXpLPlHpLAazros7AOQXAs4cXPokdbnol5kxGaE3LKp1QLLqXsek
 7RCw0Iv7w/PhpCaQi5Qe3awSmrZ1gQ4O9op4sJJvKYLPeHtgrUhmFDt4MNwy/L8tIKB6QE
 RxMnSmgJu6X/ya0sDM7iDPKII7fp4Ag=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797417781;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=HMsd/BpYAY3qsjI+PBgbSCfR8Sm7Ue9RRuS0Qn2RtxI=;
 b=uxF6UaKGEUpUkvXk5Px7dSWSoceDuANTRGAtX7+m/G1BtRo5ZfUPbkBHCrHsO14X/bdDd5
 b+dT0NsatfaW0VAQ==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Y5rJJfz7;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=uxF6UaKG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797417781; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=HMsd/BpYAY3qsjI+PBgbSCfR8Sm7Ue9RRuS0Qn2RtxI=;
 b=Y5rJJfz7UErWgkiSWRtXpLPlHpLAazros7AOQXAs4cXPokdbnol5kxGaE3LKp1QLLqXsek
 7RCw0Iv7w/PhpCaQi5Qe3awSmrZ1gQ4O9op4sJJvKYLPeHtgrUhmFDt4MNwy/L8tIKB6QE
 RxMnSmgJu6X/ya0sDM7iDPKII7fp4Ag=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797417781;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=HMsd/BpYAY3qsjI+PBgbSCfR8Sm7Ue9RRuS0Qn2RtxI=;
 b=uxF6UaKGEUpUkvXk5Px7dSWSoceDuANTRGAtX7+m/G1BtRo5ZfUPbkBHCrHsO14X/bdDd5
 b+dT0NsatfaW0VAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 87FF213505;
 Wed, 16 Dec 2026 10:43:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id IKEgHjRrImu5OgAAD6G6ig
 (envelope-from <chrubis@suse.cz>); Wed, 16 Dec 2026 10:43:00 +0000
Date: Wed, 16 Dec 2026 11:43:38 +0100
From: Cyril Hrubis <chrubis@suse.cz>
To: Wang Yibo <wangyibo@kylinos.cn>
Message-ID: <ayJrWpiPKv5oYS9Y@yuki.lan>
References: <20261215094148.1069245-1-wangyibo@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215094148.1069245-1-wangyibo@kylinos.cn>
X-Rspamd-Queue-Id: F39E42219F
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 MIME_TRACE(0.00)[0:+]; MISSING_XM_UA(0.00)[];
 TO_DN_SOME(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RCPT_COUNT_TWO(0.00)[2];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim]; RCVD_COUNT_TWO(0.00)[2];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.51
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi!
> While running the refluxfs reproducer in downstream regression testing,
> we noticed that the test can report TPASS on a vulnerable kernel when
> the machine is slow or the fuzzy-sync alignment does not converge: the
> verdict only depends on the source file surviving the runtime budget,
> not on how many race iterations actually ran.
> 
> Some numbers from our testing (180 s budget):
> 
>   - vulnerable 5.4-based kernel: corruption triggered around iteration
>     8200
>   - fixed kernel: about 600000 iterations completed within the budget
> 
> The attached patch adds a MIN_LOOPS floor (20000, comfortably above the
> observed hit point and far below the fixed-kernel throughput). If the
> budget expires before the floor is reached, the test reports TBROK
> instead of passing, and the TPASS message now includes the executed
> loop count so borderline runs are visible in the log.

Did you forget to attach the file?

> We verified this with an A/B comparison on a vulnerable 4.19-based
> aarch64 kernel: same machine, same LTP build, runtime reduced to 2 s,
> four runs per version. The unpatched test reported TPASS in 3 of 4 runs
> (the race hit only once, at loop 627); the patched version never passed
> falsely, stopping short runs with TBROK instead (e.g. 10747 loops against
> the 20000 floor). One such 10747-loop run is below iteration 11345, where
> the same kernel corrupted the source file in a default 180 s run, so the
> old code would have passed a kernel whose race window had barely been
> exercised.
> 
> Before sending this as a formal patch, a few questions:
> 
> 1. Is TBROK the right result for "not enough iterations", or would you
>    prefer TCONF / TFAIL?

I guess that TWARN is the best fit for a problem that is recoverable
(TBROK is usually used when something that is not supposed to fail has
failed.)

> 2. Is a fixed 20000 floor acceptable across architectures, or should it
>    scale with the runtime budget?

What we usually do is to set runtime to a reasonable number, then loop
the test until 1) runtime is exhausted 2) we have reached the number of
iterations set for the test.

> 3. A downstream variant of the reproducer uses multiple racer threads
>    plus a few background threads consuming XFS log space (O_DIRECT
>    writes + fdatasync + ftruncate loops) to widen the ILOCK-drop window;
>    it reproduced the corruption within roughly 1700 rounds. Would such
>    a log-pressure helper be welcome in the upstream test, or do you
>    prefer to keep the current two-thread fzsync design?

I would be afraid that getting this right for the wide variety of
systems out there would be harder than fzsync. Having multiple racer
threads would likely need to scale with number of CPUs or storate speed
to get the right contention. So as long as we can get things working
with fzsync with some tuning I would go for that.

> 4. For impact demonstration we keep a downstream PoC (derived from the
>    Qualys advisory) that reproduces the privilege-escalation effect
>    against a copy of /etc/passwd placed on the scratch XFS; the real
>    /etc/passwd is never touched. Is there any interest in an optional
>    impact-demo phase in LTP, or should the test stay
>    corruption-detection only?

We decided only to keep minimal reproduces, the less we have in LTP the
better, so only corruption detection please.

-- 
Cyril Hrubis
chrubis@suse.cz

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
