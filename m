Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A3D606A31D
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 10:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rK1mVSFP;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WSCGuTNg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=gbKnX4pu;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2lgiPcI2
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 922CF3EA5C3
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 11:19:31 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id A26C03C017F
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 11:19:15 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 4CD55600768
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 11:19:15 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 34AA066ECE;
 Mon,  7 Dec 2026 09:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796637463;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=GSh7D7YYjfzN0A5dToYcSAczh7cIE+ufNH0wG27S9Es=;
 b=rK1mVSFPcHUmFt2BmkKjiPC+3ljyiZ/437XpOsoC2U77MLa3ME96t5X6mLJcvjdrBfWMM2
 OZxoaDnyodKWapHnuA2ryB4+LZuW1T1S2qsj38cIa8gYPXwAD9wr8d6BsB2yi+NqA2hLyv
 4iarkGbjz/mHifUE/Mr4aaXxsvOt78o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796637463;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=GSh7D7YYjfzN0A5dToYcSAczh7cIE+ufNH0wG27S9Es=;
 b=WSCGuTNgauDAGpVNCbx8XmNyR0q9f3O4D4glrn3vzn+qxgWY218rSosDkQHIpXOYAbUPSz
 jwqUWKabLSyt9dAA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=gbKnX4pu;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=2lgiPcI2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796637462;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=GSh7D7YYjfzN0A5dToYcSAczh7cIE+ufNH0wG27S9Es=;
 b=gbKnX4puiGAaEsS5Qi4FfhhjVdx7a01PDW2h1YkX35rBUZWgl69qTkcVOXgveth2nJWkRA
 Zi5z3pjf3tptUjjGl0dgsrwN1896RUqMkneR0HPVuYE3TzHJupMgW2eQXontQkk0PWk/ts
 vJAHYJc89cmBhx3gaiBJEvBuaTF/gTA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796637462;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=GSh7D7YYjfzN0A5dToYcSAczh7cIE+ufNH0wG27S9Es=;
 b=2lgiPcI2Tm9fG9OCbbF5n/XaMx2l0by65B7TY1HwUgcqXRRKXIFW72V1LwZ+K45s0w3pvO
 cKxBzlAxwXFR/tAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 09534134C6;
 Mon,  7 Dec 2026 09:57:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id +MM8NBWDFmsqTwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 07 Dec 2026 09:57:42 +0000
Date: Mon, 7 Dec 2026 10:57:40 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Ramesh Chhetri <rameshch@linux.ibm.com>
Message-ID: <20261207095740.GC338274@pevik>
References: <20261027163542.13514-1-rameshch@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261027163542.13514-1-rameshch@linux.ibm.com>
X-Rspamd-Queue-Id: 34AA066ECE
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-12.71 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:replyto,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
 ARC_NA(0.00)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 TO_DN_SOME(0.00)[]; MIME_TRACE(0.00)[0:+];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; DKIM_TRACE(0.00)[suse.cz:+];
 RCPT_COUNT_THREE(0.00)[3]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MISSING_XM_UA(0.00)[]; REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.71
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] syscalls/connect02: Handle IPV6_ADDRFORM
 removal and listen() EINVAL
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

Hi Ramesh,

I see there are more issues.

...
> +++ b/testcases/kernel/syscalls/connect/connect02.c
> @@ -91,6 +91,21 @@ static void run(void)
>  			sizeof(optval)));

>  		if (TST_RET == -1) {
> +			if (TST_ERR == ENOPROTOOPT || TST_ERR == EOPNOTSUPP) {

IMHO it's enough to test just for TST_ERR == ENOPROTOOPT.

> +				int family = 0;
> +				socklen_t optlen = sizeof(family);
> +
> +				if (getsockopt(fd, SOL_IPV6, IPV6_ADDRFORM,
> +					&family, &optlen) == -1 && errno == ENOPROTOOPT) {

> +					SAFE_CLOSE(confd1);
> +					SAFE_CLOSE(fd);

These 2x SAFE_CLOSE() are not needed, it's redundant. tst_brk() calls cleanup(),
it's handled there.

Kind regards,
Petr

> +					tst_brk(TCONF | TTERRNO,
> +						"IPV6_ADDRFORM is removed/unsupported by this kernel");
> +				}
> +			}
> +
> +			SAFE_CLOSE(confd1);
> +			SAFE_CLOSE(fd);
>  			tst_res(TFAIL | TTERRNO,
>  				"setsockopt(IPV6_ADDRFORM) failed");
>  			return;
...

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
