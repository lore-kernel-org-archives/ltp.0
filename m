Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2222606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 10:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1juJSHg1;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eHfPIItm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=1juJSHg1;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eHfPIItm
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6F2333E8DDD
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:46 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id C88093C2ABE
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 11:04:29 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id F022C1A00A55
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 11:04:24 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id DA931224B4;
 Fri, 18 Dec 2026 10:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797588262;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=8jmBtz2Hi/cwKwLfPrS5J5Vm5xVMGP2N1XT65BWbG+o=;
 b=1juJSHg17GzQGqJbiD7b7i5dqsik1tGSIIaUDMvHW3CFd/phDPSpYHaPBJ0DoXU0WCAwfy
 Azere4vWt1IXl1MmMqDHqtVhwWHwOnbtBURKnriPT46cEDjHYouhABv8GGU53HEjeekm/u
 bKs91ivRhbAdtxk8b3tyLbeN6V2uAt0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797588262;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=8jmBtz2Hi/cwKwLfPrS5J5Vm5xVMGP2N1XT65BWbG+o=;
 b=eHfPIItmjZXgEYy/bwhOFhLjggfv+AuFX4ArbGekAOadNhhv1BNb3saqinubH9YXsVVmo8
 HyWxlPJQo1SGJ+BQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797588262;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=8jmBtz2Hi/cwKwLfPrS5J5Vm5xVMGP2N1XT65BWbG+o=;
 b=1juJSHg17GzQGqJbiD7b7i5dqsik1tGSIIaUDMvHW3CFd/phDPSpYHaPBJ0DoXU0WCAwfy
 Azere4vWt1IXl1MmMqDHqtVhwWHwOnbtBURKnriPT46cEDjHYouhABv8GGU53HEjeekm/u
 bKs91ivRhbAdtxk8b3tyLbeN6V2uAt0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797588262;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=8jmBtz2Hi/cwKwLfPrS5J5Vm5xVMGP2N1XT65BWbG+o=;
 b=eHfPIItmjZXgEYy/bwhOFhLjggfv+AuFX4ArbGekAOadNhhv1BNb3saqinubH9YXsVVmo8
 HyWxlPJQo1SGJ+BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 629CD1348F;
 Fri, 18 Dec 2026 10:04:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id z96DFiYFJWvLcwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Fri, 18 Dec 2026 10:04:22 +0000
Date: Fri, 18 Dec 2026 11:04:21 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Wake Liu <wakel@google.com>
Message-ID: <20261218100421.GA107448@pevik>
References: <20261216124254.76970-1-pvorel@suse.cz>
 <20261217145941.1774701-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217145941.1774701-1-wakel@google.com>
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
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:replyto]; 
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Level: 
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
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
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

> Hi Petr,

> On Wed, Dec 16, 2026 at 01:42:53PM +0100, Petr Vorel wrote:
> >  	if ((tst_available_mem() / 1024) < (tmpfs_size * 2))
> >  		tst_brk(TCONF, "No enough memory for tmpfs use");

> > +	/* Put the default first so that test supplied mnt_data can override it */
> >  	if (mnt_data)
> > -		snprintf(buf, buf_size, "%s,size=%uM", mnt_data, tmpfs_size);
> > +		snprintf(buf, buf_size, "size=%uM,%s", tmpfs_size, mnt_data);

> The reordering itself looks good to me. FWIW I checked it on a 4KB
> kernel: "size=32M,nr_blocks=16384" gives 16384 blocks, while the
> current order "nr_blocks=16384,size=32M" gives 8192.

> One concern: once mnt_data overrides the size, the MemAvailable check
> above (from 21c8759f445f) and the "Limiting tmpfs size to %uMB" TINFO
> right below this hunk still use the 32MB default rather than the size
> that actually gets mounted.

> For inode01 with nr_blocks=8192 on 64KB pages, tmpfs is 512MB and the
> test puts ~341MiB into it, but the check only requires 64MB
> MemAvailable (and the log says 32MB). Before 3c212bef5d11 inode01
> required 1GB MemAvailable on tmpfs (dev_min_size = 512).

> Since an empty tmpfs mount does not allocate data pages, the check
> could be done right after mounting, using the real size (building on
> your f_frsize observation on my v2). Something like (compile-tested
> only):

> static void check_tmpfs_mount_size(const char *fs_type)
> {
> 	struct statvfs st;
> 	unsigned long long size_kb;

> 	if (strcmp(fs_type, "tmpfs"))
> 		return;

> 	SAFE_STATVFS(tst_test->mntpoint, &st);

> 	/* size=0 or nr_blocks=0 means unlimited */
> 	if (!st.f_blocks)
> 		return;

> 	size_kb = (unsigned long long)st.f_blocks * (st.f_frsize / 1024);
> 	tst_res(TINFO, "Limiting tmpfs size to %lluMB", size_kb / 1024);

> 	if ((unsigned long long)tst_available_mem() < size_kb * 2)
> 		tst_brk(TCONF, "No enough memory for tmpfs use");
> }

> called in prepare_device() right after context->mntpoint_mounted = 1
> (so that do_cleanup() unmounts it on TCONF), with the check and the
> TINFO removed from limit_tmpfs_mount_size(). That covers the default
> size=, an explicit size= (including %) and nr_blocks= without parsing
> mnt_data, and inode01 on 64KB pages would again require 1GB.

+1

> If you'd rather keep this series minimal, I'm happy to send this as a
> follow-up patch instead. WDYT?

I could include your work in this patchset with your Co-developed-by: tag, but
hopefully it's ok to have things separated (easier for a review, OTOH my commit
is somehow broken without it).

=> please send your patch on the top of mine.

Kind regards,
Petr

> Regards,
> Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
