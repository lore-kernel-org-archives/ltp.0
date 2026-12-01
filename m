Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B462B606A31A
	for <ltp@archiver.kernel.org>; Tue,  1 Dec 2026 15:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wBMXkkuO;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JoYicHoa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uRU45arY;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pjX0gLYZ
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id E49623E22C2
	for <ltp@archiver.kernel.org>; Tue,  1 Dec 2026 16:49:44 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 81CC13E789D
 for <ltp@lists.linux.it>; Tue,  1 Dec 2026 16:49:28 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 2C2FC60094C
 for <ltp@lists.linux.it>; Tue,  1 Dec 2026 16:49:27 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id A1F3D1F766;
 Tue,  1 Dec 2026 15:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796140166;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gXZk1qlScOvaHiRQn1n84aQlU26GwaGfsPq+4QgvQ3s=;
 b=wBMXkkuO2aVJB5IauUCV2O6sjHlZMVtRzLCKXXiZ8igv7LLaeuxZjKCJt4zyS1hCSLB2/1
 A8rV5KiaaFeBUsxAxcfl2hRvmYBo6Rj3MgaJk1HNdbq4kX8xycUADn+VzRinCKmRpfW8Tb
 6IG5MKBDPYJWbhcMWNHksbLHBUAEQe8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796140166;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gXZk1qlScOvaHiRQn1n84aQlU26GwaGfsPq+4QgvQ3s=;
 b=JoYicHoa6Gsw3lX57B2/7MFXi7OyODjlerc4IvfjmcSRjIrUXf/rFvaeW/dTdq6xXyxa0L
 qTGt9d4m/5z90sDw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796140165;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gXZk1qlScOvaHiRQn1n84aQlU26GwaGfsPq+4QgvQ3s=;
 b=uRU45arYhRGGGx/DGfdpV9OXUoxyHaZpDVu5zYNzS855DZuEJeFfvw1wF/e1oHbPUB6Ll5
 LQzh3Pih/wD6cCKLme9Gu1P/gXNUfH0GvchedU1urwYW8RrLPZ9GqSkxLM0txVFm5ha3ww
 noYhPLKg4atScRWhrZBSWTtHunqrQ/E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796140165;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gXZk1qlScOvaHiRQn1n84aQlU26GwaGfsPq+4QgvQ3s=;
 b=pjX0gLYZey9+q8c7ciZaMG2dVRADP8gkXV/A2zQFw1hQb8QDeKbDHg0r2LGHbC8BbOq8uh
 a+cL48EArp1jScCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 437A8133F6;
 Tue,  1 Dec 2026 15:49:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id WMnzBYXsDmvxUgAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Tue, 01 Dec 2026 15:49:25 +0000
Date: Tue, 1 Dec 2026 16:49:23 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Harrisoonn@proton.me
Message-ID: <20261201154923.GA80452@pevik>
References: <2Z_DdJA7Z-lEtZYh3a8WvCgJjvjO5ZHivMPAu0cMmospfpUBZtkVtxJ7uovx9F46F2WS-t1FxvjzjMOYnep1CrOvvGL__1YLyLhKa6NTk_4=@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <2Z_DdJA7Z-lEtZYh3a8WvCgJjvjO5ZHivMPAu0cMmospfpUBZtkVtxJ7uovx9F46F2WS-t1FxvjzjMOYnep1CrOvvGL__1YLyLhKa6NTk_4=@proton.me>
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; TO_DN_SOME(0.00)[];
 MISSING_XM_UA(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 ARC_NA(0.00)[]; TO_DN_EQ_ADDR_SOME(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[proton.me:email,suse.cz:replyto,imap1.dmz-prg2.suse.org:helo];
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Level: 
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] lib: tst_cgroup: Fix NULL pointer dereference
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
Cc: "ltp@lists.linux.it" <ltp@lists.linux.it>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Yorrison,

> tst_cg_require() dereferences ctrl->ctrl_name before checking whether
> ctrl is NULL.

> Move the initialization of base and the cgroup v2 validation after the
> NULL check to prevent a NULL pointer dereference when the controller is
> unknown.

Thank you, I should have caught that when doing review for 973da9fbd3.
Merged.

Kind regards,
Petr

> Signed-off-by: Yorrison <Harrisoonn@proton.me>
> ---
>  lib/tst_cgroup.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)

> diff --git a/lib/tst_cgroup.c b/lib/tst_cgroup.c
> index 3ee9d32a4..9e185f734 100644
> --- a/lib/tst_cgroup.c
> +++ b/lib/tst_cgroup.c
> @@ -853,10 +853,7 @@ void tst_cg_require(const char *const ctrl_name,
>  	const char *const cgsc = "cgroup.subtree_control";
>  	struct cgroup_ctrl *const ctrl = cgroup_find_ctrl(ctrl_name, 1);
>  	struct cgroup_root *root;
> -	int base = !strcmp(ctrl->ctrl_name, "base");
> -
> -	if (base && options->needs_ver != TST_CG_V2)
> -		tst_brk(TCONF, "Base control only support needs_ver TST_CG_V2!");
> +	int base;

>  	if (!ctrl) {
>  		tst_brk(TBROK, "'%s' controller is unknown to LTP", ctrl_name);
> @@ -864,6 +861,11 @@ void tst_cg_require(const char *const ctrl_name,
>  		return;
>  	}

> +	base = !strcmp(ctrl->ctrl_name, "base");
> +
> +	if (base && options->needs_ver != TST_CG_V2)
> +		tst_brk(TCONF, "Base control only support needs_ver TST_CG_V2!");
> +
>  	if (ctrl->we_require_it)
>  		tst_res(TWARN, "Duplicate %s(%s, )", __func__, ctrl->ctrl_name);

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
