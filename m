Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FD4606A31D
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 16:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=MnMHxq9e;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Oh3009rS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=MnMHxq9e;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Oh3009rS
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 46F0A3EA5A1
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 17:47:50 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id EEC503E4A04
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 17:47:32 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 2225A6002C7
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 17:47:31 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 8E7C8200B0;
 Tue,  8 Dec 2026 16:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796748451; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=XwQCqdc2EU16aF3JNmJBINgis02UT5itsHTUThA8Zcw=;
 b=MnMHxq9els6zhFHoFwNVlKh/PkL9KMQH8GuEz02OW0fPNKq2dSTrvk2XA+vPPeEQRTR3q2
 tWHuSsX5zLuFXJPXbux0uJFbSmvFCz5W8N/Tc0ySxHPV2gs1okjgKMvHIgy07A+SvQhzgL
 uQaxEnJEbibSKmPBsTc2zvQ8pFMxgEE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796748451;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=XwQCqdc2EU16aF3JNmJBINgis02UT5itsHTUThA8Zcw=;
 b=Oh3009rSwsPJixs6SBhu/gZ2TZzabPt99N5wfVm6jcPPhAAl0dcTWpvaksY4D07I66qamW
 VTUnmOwaI///UiDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796748451; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=XwQCqdc2EU16aF3JNmJBINgis02UT5itsHTUThA8Zcw=;
 b=MnMHxq9els6zhFHoFwNVlKh/PkL9KMQH8GuEz02OW0fPNKq2dSTrvk2XA+vPPeEQRTR3q2
 tWHuSsX5zLuFXJPXbux0uJFbSmvFCz5W8N/Tc0ySxHPV2gs1okjgKMvHIgy07A+SvQhzgL
 uQaxEnJEbibSKmPBsTc2zvQ8pFMxgEE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796748451;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=XwQCqdc2EU16aF3JNmJBINgis02UT5itsHTUThA8Zcw=;
 b=Oh3009rSwsPJixs6SBhu/gZ2TZzabPt99N5wfVm6jcPPhAAl0dcTWpvaksY4D07I66qamW
 VTUnmOwaI///UiDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5D22B134C6;
 Tue,  8 Dec 2026 16:47:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 5bUeDqM0GGtPNgAAD6G6ig
 (envelope-from <chrubis@suse.cz>); Tue, 08 Dec 2026 16:47:31 +0000
Date: Tue, 8 Dec 2026 17:48:07 +0100
From: Cyril Hrubis <chrubis@suse.cz>
To: Wake Liu <wakel@google.com>
Message-ID: <axg0x7T0E9PYEEY-@yuki.lan>
References: <20261014093618.1475191-1-wakel@google.com>
 <axarlTnsk3Ru-qIL@yuki.lan>
 <CAOcRiAGRbT_JzU3_v-oUZ+zZF6otDMtJMDugL2bNR8SwE1LJRw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOcRiAGRbT_JzU3_v-oUZ+zZF6otDMtJMDugL2bNR8SwE1LJRw@mail.gmail.com>
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 ARC_NA(0.00)[]; MIME_TRACE(0.00)[0:+]; MISSING_XM_UA(0.00)[];
 TO_DN_SOME(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_FIVE(0.00)[6];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.30
X-Spam-Level: 
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] swapon04: Report TCONF when SELinux denies loop
 device I/O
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
> I think you replied to v1 by mistake. I already addressed this in v2
> with an early return on kernels >= 6.15 (and when SELinux is not
> enforcing), which also received Reviewed-by tags from Avinesh and Petr:
> 
>   https://lore.kernel.org/ltp/20261019132621.3943362-1-wakel@google.com/

Indeed, sorry.

> I also checked that v2 still applies cleanly on current master. Let me
> know if it looks good to you or if you'd like me to resend with the
> Reviewed-by tags collected.

I've collected them and applied the patch, thanks.

-- 
Cyril Hrubis
chrubis@suse.cz

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
