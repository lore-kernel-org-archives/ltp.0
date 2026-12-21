Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C49606A336
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 10:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uMe6Ms5s;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nC6BSN6y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uMe6Ms5s;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nC6BSN6y
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 16F0D3E6AC6
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 11:47:13 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 124763E69DD
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 11:46:57 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 962C0140021C
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 11:46:56 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 419B821F8A;
 Mon, 21 Dec 2026 10:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797850009;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=fegmqKNV07vUnMlDILwzPLR+go777MTfTNkGB2YHxmg=;
 b=uMe6Ms5sv476xqg7Dew490Y2J7I/gfFVuLIuRzve5DqNOziRRHDLpAEUP2mhP2phkxfKYd
 Ui9A0qKzt+nRJAN6PZjXicox7QCP1ruPC08nRQyO56Ng7hSK6r8AhQVpoOQgos3UFtJBRQ
 kGYF1md8tYLfaqHDHxMdIperf2VHb3g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797850009;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=fegmqKNV07vUnMlDILwzPLR+go777MTfTNkGB2YHxmg=;
 b=nC6BSN6ySvKn+V/fuOsNvmqPJC3TTgaUgGy3IOLRy3RvikT5X8UsBifS8dVNOF2Mh3kA27
 isHERn4HsN2gNxAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797850009;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=fegmqKNV07vUnMlDILwzPLR+go777MTfTNkGB2YHxmg=;
 b=uMe6Ms5sv476xqg7Dew490Y2J7I/gfFVuLIuRzve5DqNOziRRHDLpAEUP2mhP2phkxfKYd
 Ui9A0qKzt+nRJAN6PZjXicox7QCP1ruPC08nRQyO56Ng7hSK6r8AhQVpoOQgos3UFtJBRQ
 kGYF1md8tYLfaqHDHxMdIperf2VHb3g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797850009;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=fegmqKNV07vUnMlDILwzPLR+go777MTfTNkGB2YHxmg=;
 b=nC6BSN6ySvKn+V/fuOsNvmqPJC3TTgaUgGy3IOLRy3RvikT5X8UsBifS8dVNOF2Mh3kA27
 isHERn4HsN2gNxAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CE4AC134B1;
 Mon, 21 Dec 2026 10:46:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id CBzeLJgDKWtgRQAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 21 Dec 2026 10:46:48 +0000
Date: Mon, 21 Dec 2026 11:46:39 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Wei-chung Hsu <weihsu@google.com>
Message-ID: <20261221104639.GA122139@pevik>
References: <20261113190202.1446153-1-weihsu@google.com>
 <20261219005800.4165805-1-weihsu@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261219005800.4165805-1-weihsu@google.com>
X-Spam-Score: -12.50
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
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:replyto,imap1.dmz-prg2.suse.org:helo];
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
Subject: Re: [LTP] [PATCH v2] lapi/syscalls: Add tst_syscall_nobrk() and use
 it in tst_fd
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
Cc: Wake Liu <wakel@google.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi all,

...
> +++ b/include/lapi/syscalls/generate_syscalls.sh
> @@ -48,14 +48,19 @@ tst_brkm(TCONF, dummy_cleanup, \
>  })
>  #endif

> -#define tst_syscall(NR, ...) ({ \
> -intptr_t tst_ret; \
> -if (NR == __LTP__NR_INVALID_SYSCALL) { \
> +#define tst_syscall_nobrk(NR, ...) ({ \
> +intptr_t tst_ret_nobrk; \
nit: I'd keep tst_ret name.

But I'm ok, if it nobody else complain.
Reviewed-by: Petr Vorel <pvorel@suse.cz>

Kind regards,
Petr
> +if ((NR) == __LTP__NR_INVALID_SYSCALL) { \
>  	errno = ENOSYS; \
> -	tst_ret = -1; \
> +	tst_ret_nobrk = -1; \
>  } else { \
> -	tst_ret = syscall(NR, ##__VA_ARGS__); \
> +	tst_ret_nobrk = syscall(NR, ##__VA_ARGS__); \
>  } \
> +tst_ret_nobrk; \
> +})

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
