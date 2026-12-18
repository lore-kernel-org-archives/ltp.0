Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B8E606A337
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 13:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b7TB55Cn;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MpyD6uvV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=b7TB55Cn;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MpyD6uvV
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 82D433E8DF9
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 14:04:56 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id B73CA3E8DD7
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 14:04:41 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 2E87A20034F
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 14:04:40 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 2B28F21DCE;
 Fri, 18 Dec 2026 13:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797599080;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=zuC0Gc+CLFpbvgMBxxqfqorfpEx0fEeKH8aXYf1Qns8=;
 b=b7TB55CnAuE512lbtxhM0YJnV1BW9+V5O9ycy8VwM/rfa5ZoxxZjyzBF8HqU4i4/8xB/Qj
 faufZ0hbzvRDv7V3BlkgQEa56xVLECXewC9bqM1QlBbkxKt3whVmhRmuOntEKB0lRBpohl
 YQOqtFIvqysGqn83+YXbNVL4z6YfeJU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797599080;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=zuC0Gc+CLFpbvgMBxxqfqorfpEx0fEeKH8aXYf1Qns8=;
 b=MpyD6uvVsCR8hv2Oz3WtBcjlsOAnfnMZmYCnax3r1PSh5/RYqEJx3cWGE4dJIGxiS/QEl1
 Fi6QYcCY8FameICw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797599080;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=zuC0Gc+CLFpbvgMBxxqfqorfpEx0fEeKH8aXYf1Qns8=;
 b=b7TB55CnAuE512lbtxhM0YJnV1BW9+V5O9ycy8VwM/rfa5ZoxxZjyzBF8HqU4i4/8xB/Qj
 faufZ0hbzvRDv7V3BlkgQEa56xVLECXewC9bqM1QlBbkxKt3whVmhRmuOntEKB0lRBpohl
 YQOqtFIvqysGqn83+YXbNVL4z6YfeJU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797599080;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=zuC0Gc+CLFpbvgMBxxqfqorfpEx0fEeKH8aXYf1Qns8=;
 b=MpyD6uvVsCR8hv2Oz3WtBcjlsOAnfnMZmYCnax3r1PSh5/RYqEJx3cWGE4dJIGxiS/QEl1
 Fi6QYcCY8FameICw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D4CDE134F4;
 Fri, 18 Dec 2026 13:04:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id kfobMGcvJWs9KAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Fri, 18 Dec 2026 13:04:39 +0000
Date: Fri, 18 Dec 2026 14:04:34 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Wake Liu <wakel@google.com>, ltp@lists.linux.it,
 Cyril Hrubis <chrubis@suse.cz>, Avinesh Kumar <avinesh.kumar@suse.com>
Message-ID: <20261218130434.GB26548@pevik>
References: <20261216124254.76970-1-pvorel@suse.cz>
 <20261217145941.1774701-1-wakel@google.com>
 <ayTmrpQSaN0ZJgwM@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayTmrpQSaN0ZJgwM@linux.dev>
X-Spam-Score: -12.50
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-0.999]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; TO_DN_SOME(0.00)[];
 ARC_NA(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:replyto]; 
 RCPT_COUNT_THREE(0.00)[4]; MISSING_XM_UA(0.00)[];
 FROM_HAS_DN(0.00)[]; RCVD_TLS_ALL(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH 1/2] lib: Allow mnt_data to override default tmpfs
 size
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

...
> One minor suggestion: since we're moving the memory check anyway,
> could we also make the TCONF message more informative by reporting
> both the available memory and the tmpfs size?

> Something like:

>         available_kb = tst_available_mem();

>         if (size_kb > available_kb / 2)
>                 tst_brk(TCONF,
>                         "Not enough memory: %llu KiB available for "
>                         "a %llu KiB tmpfs (2x required)",
>                         available_kb, size_kb);

+1 (ideally do not split string)

Kind regards,
Petr

> This would make it easier to diagnose why a test was skipped.
> Using available_kb / 2 would also avoid a potential overflow in
> size_kb * 2.

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
