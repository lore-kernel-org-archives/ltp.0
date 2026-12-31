Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D695606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 11:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NT1PVDch;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=SflTQVzT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FAioL0V3;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q3eVBgoj
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id E61A93EDD4C
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 12:59:20 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 0860A3ED9EE
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 12:59:00 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 4D4F22005EB
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 12:59:00 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id CEB711F443;
 Thu, 31 Dec 2026 11:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798718338;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=MD6ks7X0ozJM5mPCRiQV2VqP33x3T6tQ8RjdDQEH7I8=;
 b=NT1PVDchqtOahKXhlHifx2hBW+93cSWT5LDB4TXHLJtTtizTDALHy47rYAM/7wIx4YPQP3
 XwzV+qJz6NR7sZjeGdejgjKNU1H/RxEuRWO9CFiu/kkNt9V2I9Cc6p3mCfQCYw8OW9VNiZ
 8AZxHoyKHzbXdPFQ9IdoadaAmbshycY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798718338;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=MD6ks7X0ozJM5mPCRiQV2VqP33x3T6tQ8RjdDQEH7I8=;
 b=SflTQVzT1RSbcNG3NklQty5gPGiYdivMgLcPabHoSPtyNDi0NpLcSyq+LKAtFDv7XuyjgM
 ABP6Vt3M99wSkNAQ==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=FAioL0V3;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=q3eVBgoj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798718337;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=MD6ks7X0ozJM5mPCRiQV2VqP33x3T6tQ8RjdDQEH7I8=;
 b=FAioL0V3DggUWrJDHzL27f9UyfQWH3/LFartwkUPIUxhAEJ/sMpBTLU7yORAjmhz5YZaRE
 eUSPZyKl5MFDAis83ar3cWo4PYkNnw8l2PAxWx170Om5cikWclvpHyniNHQxPPy3tg2l9r
 KgBzO4WKE2RTCwmzymcLg0TkN6prGyw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798718337;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=MD6ks7X0ozJM5mPCRiQV2VqP33x3T6tQ8RjdDQEH7I8=;
 b=q3eVBgojnD0kOaunj9Qxi7/Oi7KRH1OR8ArCOY4TK0Rrt5LpDu8VeV59Myp15op0xeruut
 /d16Azgviji/1QBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9AD52134A7;
 Thu, 31 Dec 2026 11:58:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id ZVEtIoFDNmvbTAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Thu, 31 Dec 2026 11:58:57 +0000
Date: Thu, 31 Dec 2026 12:58:56 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
Message-ID: <20261231115856.GA21846@pevik>
References: <20261231105815.2949013-1-pinkesh.vaghela@einfochips.com>
 <20261231105815.2949013-2-pinkesh.vaghela@einfochips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231105815.2949013-2-pinkesh.vaghela@einfochips.com>
X-Rspamd-Queue-Id: CEB711F443
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.71 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 MIME_TRACE(0.00)[0:+];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_FIVE(0.00)[5];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 MISSING_XM_UA(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 DKIM_TRACE(0.00)[suse.cz:+]; REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Score: -12.71
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH 1/2] tst_test.sh: Use mkfs.ntfs for ntfs3 in
 tst_mkfs()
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
Cc: Pritesh Patel <pritesh.patel@einfochips.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Pinkesh,

> Since commit 7dc8e9a515ce ("lib: Treat kernel ntfs3 as a separate FS")
> tst_supported_fs reports ntfs3 as supported when the kernel has ntfs3
> and mkfs.ntfs exists, because has_mkfs() maps ntfs3 to mkfs.ntfs.
> The C tst_mkfs_() does the same mapping, but the shell tst_mkfs() still
> looks for mkfs.$fs_type, i.e. the non-existent mkfs.ntfs3. As a result
> TST_ALL_FILESYSTEMS=1 shell tests such as df01.sh exit with TCONF when
> they reach ntfs3, skipping ntfs3 as well as any filesystem that follows
> it (tmpfs):

> df01 73 TINFO: === Testing on ntfs3 ===
> df01 73 TCONF: 'mkfs.ntfs3' not found

> Map ntfs3 to mkfs.ntfs in the shell tst_mkfs() too.

Reviewed-by: Petr Vorel <pvorel@suse.cz>

Good catch, thanks!

Kind regards,
Petr

> Fixes: 7dc8e9a515ce ("lib: Treat kernel ntfs3 as a separate FS")
> Signed-off-by: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
> ---
>  testcases/lib/tst_test.sh | 2 ++
>  1 file changed, 2 insertions(+)

> diff --git a/testcases/lib/tst_test.sh b/testcases/lib/tst_test.sh
> index f83b096a2..47458a93b 100644
> --- a/testcases/lib/tst_test.sh
> +++ b/testcases/lib/tst_test.sh
> @@ -382,6 +382,8 @@ tst_mkfs()
>  		opts="$TST_DEVICE"
>  	fi

> +	[ "$fs_type" = ntfs3 ] && fs_type=ntfs
> +
>  	tst_require_cmds mkfs.$fs_type

>  	tst_res TINFO "Formatting $fs_type with opts='$opts'"

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
