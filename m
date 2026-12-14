Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49828606A32E
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 13:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=TqZ7SBIx;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=V1uZGHlJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WHRV+DFD;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ni5cAWiS
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id F38303EAAE8
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 14:25:19 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 523513E9CED
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 14:25:02 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 19E9E60069E
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 14:25:01 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id E22A01F828;
 Mon, 14 Dec 2026 13:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797254701;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=K7M0xMGOhWfsL1/ZufeSFn+nX5aMltngfTVvY87DBcA=;
 b=TqZ7SBIxe0KqUZWGa8d+PiSUeqNLN08s6XmBIIKAWZC+102+50iJYtCm+aDP5aVhKTioWs
 R0nN8LpDxf7i2EO0/zKzTkLlFUNB5DTNcqM6wSQjkQpnLSXd7sWmfB69XOjADJmdPuR4hg
 uj6cg0la5CWI99FRQhWOtJMyiJqN/+8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797254701;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=K7M0xMGOhWfsL1/ZufeSFn+nX5aMltngfTVvY87DBcA=;
 b=V1uZGHlJoFqknrW9DWDvOoFg852V/mxACxCzQCcAk7prLHKp8KqL0H1tAKOhbORnwuWy8z
 HM47lwd8A/Zov6Cg==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=WHRV+DFD;
 dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=ni5cAWiS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797254700;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=K7M0xMGOhWfsL1/ZufeSFn+nX5aMltngfTVvY87DBcA=;
 b=WHRV+DFD5En1HpQqb+Tf8evj8T6gLZ51D0mWPX0S1IDC6l0/KoCVdU+tl86JuEuI5Vn7gL
 Er67gmDlAXwnzVgam/lr4YIIRWUJwr9sZIRM6VdXQL+JqCyy8e77bGYkfW9E4pQQPD2s50
 VdF2M0wDTJw9716kBYqwlwiQkQyoLwY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797254700;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=K7M0xMGOhWfsL1/ZufeSFn+nX5aMltngfTVvY87DBcA=;
 b=ni5cAWiSSigGm38fVcN+Md7MJY1ZtgxNEPH3fs10OG64dKykv1Y1T5wn68v6Cyv0Rsr/Ra
 Yq/0DLwIuz2L8oCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 95D7013353;
 Mon, 14 Dec 2026 13:25:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id Tp50GyzuH2s4dwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 14 Dec 2026 13:25:00 +0000
Date: Mon, 14 Dec 2026 14:24:55 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Hungyu Lin <dennylin0707@gmail.com>
Message-ID: <20261214132455.GA959676@pevik>
References: <20261124061814.271452-1-jingxian.li@shopee.com>
 <CAGEkeHf3EpHHCha=e4kxQu8-E_dc0Mp9CtX-+KHr_6FzajPE4g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAGEkeHf3EpHHCha=e4kxQu8-E_dc0Mp9CtX-+KHr_6FzajPE4g@mail.gmail.com>
X-Spamd-Result: default: False [-12.71 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 TO_DN_SOME(0.00)[]; MIME_TRACE(0.00)[0:+];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 FREEMAIL_TO(0.00)[gmail.com]; ARC_NA(0.00)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; RCVD_TLS_ALL(0.00)[];
 DKIM_TRACE(0.00)[suse.cz:+]; RCVD_COUNT_TWO(0.00)[2];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:replyto,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 RCPT_COUNT_THREE(0.00)[3]; MISSING_XM_UA(0.00)[];
 REPLYTO_EQ_FROM(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.71
X-Spam-Level: 
X-Rspamd-Queue-Id: E22A01F828
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] syscalls/inotify13: Add the linux-git tag for
 rename event fix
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
Cc: "jingxian.li" <jingxian.li@shopee.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi all,

> On Tue, Nov 24, 2026 at 02:18:14PM +0800, jingxian.li wrote:
> > inotify13 fails when adjacent rename events with different cookies are
> > coalesced. This is fixed by kernel commit 581230d2ec3c ("inotify: do not
> > coalesce rename events").

> Right, 581230d2ec3c has been in mainline since v7.4-rc2.

> Petr, this is the hash update you asked for when you merged the test:
> https://lore.kernel.org/ltp/20261104164348.GA396365@pevik/

Thanks for a notification!
Merged, thank you both.

Kind regards,
Petr

> Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>

> Thanks,
> Hungyu

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
