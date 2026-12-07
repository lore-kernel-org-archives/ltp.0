Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234B5606A31F
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 09:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=V9HKVMo+;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fsnQ4YG5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ztGGgePD;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dSK75MT3
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 367EA3EA5BE
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 10:36:24 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 154B03E5255
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 10:36:07 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id A4F2A1A006B2
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 10:36:06 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 0B5AE76A0F;
 Mon,  7 Dec 2026 09:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796635215;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=LL4Md/HVr8yZyBcVVZrGxn2AXmo+bUPL6dXNbblvUwU=;
 b=V9HKVMo+wcA1Ku16+u3Tl8C85oBHOwZT8EQ0QoPckNbu6ibYmFJosqDeDMLFYYpvvXfjZB
 GSig3+vm/QcRisz/iPSKWn2tQZcwRE/Y08+EoYcI56dAkhnJm4qpVgOpH+BUFEn1WfkxjI
 42K6rXYdI+dES0ujsBbkoLGoFL3iV64=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796635215;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=LL4Md/HVr8yZyBcVVZrGxn2AXmo+bUPL6dXNbblvUwU=;
 b=fsnQ4YG5noHMrx9WfXFyk/KhHLTY8GkmtKlG5iiXkpKFsIDpHqEEKEEl9jf2vhiDH8OjrW
 4N/mwOg/UFF8znDw==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=ztGGgePD;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=dSK75MT3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796635214;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=LL4Md/HVr8yZyBcVVZrGxn2AXmo+bUPL6dXNbblvUwU=;
 b=ztGGgePDxVGeyE120XmmCx8XzQmiTCjsF25axSucZ3SRpYri5SPMiZ0aZ6pQdNgkm3+F0W
 VcVYNNTbNjGZtM1p48tB62l5EH20G+jRDV+owalniKmitIjEPhO+fMrHN+H0vRnXj3MIE6
 8fq3SDTctl68N7Ela6UI03jyEaNUeXQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796635214;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=LL4Md/HVr8yZyBcVVZrGxn2AXmo+bUPL6dXNbblvUwU=;
 b=dSK75MT3+GYNxhEQn9HEXMGTt5hKnJqN1jk3mtQrH1pvn0iLsTpwdrly7tjU9FDJY45Kla
 KPeKNZ+sIMuhkIDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C69A11352B;
 Mon,  7 Dec 2026 09:20:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id WcDTIU16FmtkKAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 07 Dec 2026 09:20:13 +0000
Date: Mon, 7 Dec 2026 10:20:08 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Ramesh Chhetri <rameshch@linux.ibm.com>
Message-ID: <20261207092008.GA338274@pevik>
References: <20261027163542.13514-1-rameshch@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261027163542.13514-1-rameshch@linux.ibm.com>
X-Rspamd-Queue-Id: 0B5AE76A0F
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
 TO_DN_SOME(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 MIME_TRACE(0.00)[0:+];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 ARC_NA(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim,suse.cz:replyto];
 DKIM_TRACE(0.00)[suse.cz:+]; RCPT_COUNT_THREE(0.00)[3];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCVD_TLS_ALL(0.00)[];
 DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MISSING_XM_UA(0.00)[]; REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.71
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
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

> Upstream kernel commit 31c5ea8a3296 ("ipv6: Remove IPV6_ADDRFORM.") completely
> removed IPV6_ADDRFORM socket option support from the Linux kernel, causing
> setsockopt(SOL_IPV6, IPV6_ADDRFORM, ...) to return -ENOPROTOOPT.

> In addition, commit 8cc3aef0cb19 ("tcp: Do not allow buggy transitions between
> ehash and lhash2.") intentionally disallows converting an unhashed established
> socket into a listening socket by returning -EINVAL from listen().

> Update connect02 to:
> 1. Probe getsockopt(IPV6_ADDRFORM) on ENOPROTOOPT failure to distinguish true
>    kernel removal from the known regression fixed by 82c9ae440857, reporting
>    TCONF only if the option is truly absent.
> 2. Report TCONF when listen() returns EINVAL due to the unhashed socket
>    transition restriction.

> Signed-off-by: Ramesh Chhetri <rameshch@linux.ibm.com>
> ---
> V1 -> V2:
> - Distinguish IPV6_ADDRFORM removal from CVE-2018-9568 regression (commit
>   b6f6118901d1) via getsockopt() probe to retain TFAIL on buggy kernels.
> - Report TCONF instead of TPASS when listen() returns EINVAL.
> - Initialize 'family' to 0 and ensure sockets are closed on exit paths.

>  testcases/kernel/syscalls/connect/connect02.c | 27 ++++++++++++++++++-
>  1 file changed, 26 insertions(+), 1 deletion(-)

> diff --git a/testcases/kernel/syscalls/connect/connect02.c b/testcases/kernel/syscalls/connect/connect02.c
> index 079bc5bca..74e2022bb 100644
> --- a/testcases/kernel/syscalls/connect/connect02.c
> +++ b/testcases/kernel/syscalls/connect/connect02.c
> @@ -91,6 +91,21 @@ static void run(void)
>  			sizeof(optval)));

>  		if (TST_RET == -1) {
> +			if (TST_ERR == ENOPROTOOPT || TST_ERR == EOPNOTSUPP) {
> +				int family = 0;
> +				socklen_t optlen = sizeof(family);
> +
> +				if (getsockopt(fd, SOL_IPV6, IPV6_ADDRFORM,
> +					&family, &optlen) == -1 && errno == ENOPROTOOPT) {
> +					SAFE_CLOSE(confd1);
> +					SAFE_CLOSE(fd);
> +					tst_brk(TCONF | TTERRNO,
> +						"IPV6_ADDRFORM is removed/unsupported by this kernel");
> +				}
> +			}
> +
> +			SAFE_CLOSE(confd1);
> +			SAFE_CLOSE(fd);

This is the needed fix, caused by 31c5ea8a3296.

>  			tst_res(TFAIL | TTERRNO,
>  				"setsockopt(IPV6_ADDRFORM) failed");
>  			return;
> @@ -104,7 +119,17 @@ static void run(void)
>  			sizeof(reset_addr));
>  		SAFE_BIND(fd, (struct sockaddr *)&bind_addr4,
>  			sizeof(bind_addr4));
> -		SAFE_LISTEN(fd, 5);
> +		TEST(listen(fd, 5));
> +		if (TST_RET == -1) {
> +			SAFE_CLOSE(confd1);
> +			SAFE_CLOSE(fd);
> +
> +			if (TST_ERR == EINVAL) {
> +				tst_brk(TCONF,
> +					"Transition from unhashed established socket to listening is disallowed");
> +			}
> +			tst_brk(TBROK | TTERRNO, "listen(fd,5) failed unexpectedly");
> +		}

IMHO this part, caused by 8cc3aef0cb19, is not needed. It would be needed only
if one was testing exactly 8cc3aef0cb19 build, because 31c5ea8a3296 is the
following commit. I vote for v2 without this part.

Or am I missing something?

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
