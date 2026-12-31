Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2B5606A683
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 14:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uDA6yTuy;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Eb2hJyfH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rhk2tVXZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1UJfOk9m
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 0A2563EE553
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 15:28:53 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 715BB3EE534
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 15:28:36 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 54D4F140015E
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 15:28:35 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id E6D6A1F451;
 Thu, 31 Dec 2026 14:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798727315;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=7LyOq+olKIbKspkQyemNKFdmpU8AQQRKVh7ps0Kqu+M=;
 b=uDA6yTuy7/j0T4O/UPGpu6vutjKtd4X16cB7PWgchveQkSnxC2IIsQISHxLoDeB0HJP6Np
 n5h8TEJWZd7LW1nKfqw3KleQ7EldbTcI4ImKDdwddzMBimOsBPA5z1VToHAXDiOKEpUnPn
 40/ZJYOjwkqHpeFM1BpZTdsdKcUzLGw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798727315;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=7LyOq+olKIbKspkQyemNKFdmpU8AQQRKVh7ps0Kqu+M=;
 b=Eb2hJyfHNEoeUsbQE44d0JefaNohwdrQDO/5cgaYYqH7Hitq2K+guQgTnMCz1PtD2BnG/5
 QwCLesJiP8fHKtCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798727314;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=7LyOq+olKIbKspkQyemNKFdmpU8AQQRKVh7ps0Kqu+M=;
 b=rhk2tVXZkwHMm+EMYOGiS9DI6eJRdzPHXT5ceF/7MTg2fn9l5a+Q4Qzztirw8luxyfU81D
 1HlcwhJnVrlYguD7RKeab11QZAqWUaMslmTF0R1Bhuony37NXRy8u5yxgg75OT675EavS5
 RUeQvQzgCIvMw50+EufSD58jPLmvsP4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798727314;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=7LyOq+olKIbKspkQyemNKFdmpU8AQQRKVh7ps0Kqu+M=;
 b=1UJfOk9m5y9t3sPFR4btGOnQLwjNRSixPl17DAVKLNsvU37fieZObbxwj4zROIYlrWfqI6
 aKVeHjPdidQ1/sDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B9971134A7;
 Thu, 31 Dec 2026 14:28:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id jwXoJpJmNmuSVAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Thu, 31 Dec 2026 14:28:34 +0000
Date: Thu, 31 Dec 2026 15:28:24 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Hao Liu <superdudu1120@gmail.com>
Message-ID: <20261231142824.GD29211@pevik>
References: <20261231092423.3372735-1-superdudu1120@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231092423.3372735-1-superdudu1120@gmail.com>
X-Spam-Score: -12.50
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 FREEMAIL_TO(0.00)[gmail.com]; MIME_TRACE(0.00)[0:+];
 RCPT_COUNT_TWO(0.00)[2];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; RCVD_TLS_ALL(0.00)[];
 MISSING_XM_UA(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; RCVD_VIA_SMTP_AUTH(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,imap1.dmz-prg2.suse.org:helo]; 
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] memcg_subgroup_charge: Fix MIN_CHARGED calculation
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

Hi Hao Liu,

> PAGESIZES is in bytes, not pages, so 2 * (PAGESIZES - 1) only
> subtracts 2 bytes instead of 2 pages.

> On 6.1.76 (4K page, batch 64), this occasionally times out when usage
> jumps by 128 pages (524288) while MIN_CHARGED expects 532478:

>   TBROK: timed out on memory.usage_in_bytes 1048576 524288 532478

> Fix it by subtracting PAGESIZE instead of 1.

LGTM, patch merged.

Kind regards,
Petr

> Fixes: 882e78380cab ("memcg: Account for pages in the per-cpu cache")
> Signed-off-by: Hao Liu <superdudu1120@gmail.com>
> ---
>  .../controllers/memcg/functional/memcg_subgroup_charge.sh       | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

> diff --git a/testcases/kernel/controllers/memcg/functional/memcg_subgroup_charge.sh b/testcases/kernel/controllers/memcg/functional/memcg_subgroup_charge.sh
> index 3b7311422..f11a66724 100755
> --- a/testcases/kernel/controllers/memcg/functional/memcg_subgroup_charge.sh
> +++ b/testcases/kernel/controllers/memcg/functional/memcg_subgroup_charge.sh
> @@ -66,6 +66,6 @@ test3()

>  # Allocate memory bigger than per-cpu kernel memory
>  MEM_TO_ALLOC=$((PAGESIZES * 2))
> -MIN_CHARGED=$((2 * (PAGESIZES - 1)))
> +MIN_CHARGED=$((2 * (PAGESIZES - PAGESIZE)))

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
