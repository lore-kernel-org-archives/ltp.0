Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E8E606A696
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 10:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tdGPzfhY;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ADQ1rzPJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=DWUPCe0V;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2DrEIV2n
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 85A853E9DF3
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:48 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id DABAE3C01F8
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:14:33 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id D6E0F1A005E0
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:14:32 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id D90C62212B;
 Thu, 10 Dec 2026 10:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796897669;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=EiCrgS0omZZDVpDC0IQbgXeCYs8WpCD9E++YI5GXcHw=;
 b=tdGPzfhYFGY6WVoOWCvj4iUZ5KOrCXfMjm0tg4BkfwsUEXT/fegxlfsj6S90lm3D7FHcBE
 YieR1UKqo5dstVqHCKFrLT6l50QWWWHGcGShTR5lKbHdYjMa49P75MnIdRbtmV/h86L8yc
 J8QMj8ijRv4CFF2sVdvX6/z4YOjh4xM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796897669;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=EiCrgS0omZZDVpDC0IQbgXeCYs8WpCD9E++YI5GXcHw=;
 b=ADQ1rzPJ0klwILCFkIWyewN/TXKJWfzk/6mv5b3lOvVAXMl8/Fuq2ODvBc0Qu05EubOQ8G
 k5bQCcWeo57v3OCA==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=DWUPCe0V;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=2DrEIV2n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796897667;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=EiCrgS0omZZDVpDC0IQbgXeCYs8WpCD9E++YI5GXcHw=;
 b=DWUPCe0V2GsnHj8+KkjJ6sEncKUXVhLH3bW+xIUbsgxLucX9hu1lkImhk1+zVC6CQjVRFA
 7ggSA/kAaK8E4ppjPNI0WBLYTjrC3KACRHYZ4lMOQvRlmjTHu8q4TTzILI+PcWKuvXFoJr
 2GifB0BQTfczlIJbLQxAEY/i+YHcEgM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796897667;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=EiCrgS0omZZDVpDC0IQbgXeCYs8WpCD9E++YI5GXcHw=;
 b=2DrEIV2nIdMSf4tghyqAGrnvMOZygMtfCvfgKoKkqBrsb1Awsc45oZamPUyFvTIRyCXb5Q
 J5rB7mmyT1/IP7Dg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E1545132DD;
 Thu, 10 Dec 2026 10:14:26 +0000 (UTC)
Received: from dovecot-director1.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id b88kJIJ7GmtPXwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Thu, 10 Dec 2026 10:14:26 +0000
Date: Thu, 10 Dec 2026 11:14:23 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Huaisheng Ye <yehuaisheng@open-hieco.net>
Message-ID: <20261210101423.GA187088@pevik>
References: <20261207152210.417149-1-pvorel@suse.cz>
 <20261207152210.417149-4-pvorel@suse.cz>
 <8807cc61-5563-414b-b0d5-2b07115e495f@open-hieco.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <8807cc61-5563-414b-b0d5-2b07115e495f@open-hieco.net>
X-Rspamd-Queue-Id: D90C62212B
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.71 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 TO_DN_SOME(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; RCVD_TLS_ALL(0.00)[];
 DKIM_TRACE(0.00)[suse.cz:+]; RCVD_COUNT_TWO(0.00)[2];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[lists.linux.it,gmail.com];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 MISSING_XM_UA(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RCPT_COUNT_THREE(0.00)[3]; REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Score: -12.71
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH 3/3] Rename lapi/name_to_handle_at.h ->
 tst_allocate_file_handle.h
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
Cc: Amir Goldstein <amir73il@gmail.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Huaisheng,

<snip>
> > +++ b/testcases/kernel/syscalls/fanotify/fanotify13.c
> > @@ -38,7 +38,7 @@
> >   #include <errno.h>
> >   #include <unistd.h>
> >   #include "tst_test.h"
> > -#include "lapi/name_to_handle_at.h"
> > +#include "tst_allocate_file_handle.h"

> Hi Petr,

> Could we drop this unconditional include of "tst_allocate_file_handle.h"?
> When HAVE_SYS_FANOTIFY_H is
> defined, fanotify.h already includes it;

Ah, silly error, thank you!

> otherwise, the fanotify-specific
> code that needs it is
> excluded. So this direct include appears redundant.

To be honest, I don't think this is true.  lapi/name_to_handle_at.h in the first
commit has no preprocessor macro #ifndef or #ifdef and there are #ifndef guards,
so the functionality should be preserved. But anyway, the duplication is bad, in
v2 I'll put it only to tst_allocate_file_handle.h.

Kind regards,
Petr

> Thanks,
> Huaisheng Ye

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
