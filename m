Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1C6606A31D
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 09:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uus24YOg;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GOaIRv8p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uus24YOg;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GOaIRv8p
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id DE75A3EA5B7
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:49 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 05D863E5255
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 10:47:34 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id A4FA9600202
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 10:47:33 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 327EB3F35D;
 Mon,  7 Dec 2026 09:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796635802;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cR00Jlu2Q73qDyXb6WMje/3+diNFDOiVK9PUekTHPCk=;
 b=uus24YOgwHXRBDVEr6XxGTHcZ+/spV90683v1iEf9ZX9Ys9y6gv5+KNr7Jj1GA3UAYQ9dN
 kpCDOUkqTUbV7JiGftBelKK4lfYm1vRoqMYWzF8bUOA2bigtvKQgPAbmONy3XHzwm8wAWl
 P7yQ/bX1l9cc3zqL02mq80jdP0CQOnI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796635802;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cR00Jlu2Q73qDyXb6WMje/3+diNFDOiVK9PUekTHPCk=;
 b=GOaIRv8pcWpVNHOuUg+avL8go12h31DJxRfa2OU8lINiGCx6inqhibfolX6olXIhTSRbCK
 Pf5QapvMTM013XAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796635802;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cR00Jlu2Q73qDyXb6WMje/3+diNFDOiVK9PUekTHPCk=;
 b=uus24YOgwHXRBDVEr6XxGTHcZ+/spV90683v1iEf9ZX9Ys9y6gv5+KNr7Jj1GA3UAYQ9dN
 kpCDOUkqTUbV7JiGftBelKK4lfYm1vRoqMYWzF8bUOA2bigtvKQgPAbmONy3XHzwm8wAWl
 P7yQ/bX1l9cc3zqL02mq80jdP0CQOnI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796635802;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cR00Jlu2Q73qDyXb6WMje/3+diNFDOiVK9PUekTHPCk=;
 b=GOaIRv8pcWpVNHOuUg+avL8go12h31DJxRfa2OU8lINiGCx6inqhibfolX6olXIhTSRbCK
 Pf5QapvMTM013XAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 00F1B1352B;
 Mon,  7 Dec 2026 09:30:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id L1e9KJl8FmvxMgAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 07 Dec 2026 09:30:01 +0000
Date: Mon, 7 Dec 2026 10:30:00 +0100
From: Petr Vorel <pvorel@suse.cz>
To: linuxtestproject.agent@gmail.com
Message-ID: <20261207093000.GB338274@pevik>
References: <20261014075616.5050-1-rameshch@linux.ibm.com>
 <20261014112241.9233-1-linuxtestproject.agent@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261014112241.9233-1-linuxtestproject.agent@gmail.com>
X-Spam-Level: 
X-Spamd-Result: default: False [-11.00 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; SUSPICIOUS_RECIPS(1.50)[];
 NEURAL_HAM_LONG(-1.00)[-1.000]; MID_RHS_NOT_FQDN(0.50)[];
 HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 TAGGED_RCPT(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 MISSING_XM_UA(0.00)[]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 MIME_TRACE(0.00)[0:+]; FREEMAIL_TO(0.00)[gmail.com];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; RCPT_COUNT_THREE(0.00)[4];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_TLS_ALL(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:replyto]; 
 RCVD_COUNT_TWO(0.00)[2]; REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -11.00
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] syscalls/connect02: Handle IPV6_ADDRFORM removal and
 listen() EINVAL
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
Cc: Ramesh Chhetri <rameshch@linux.ibm.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Ramesh,

> On Wed, 14 Oct 2026 09:56:16 +0200, Ramesh Chhetri wrote:
> > syscalls/connect02: Handle IPV6_ADDRFORM removal and listen() EINVAL

> > @@ -91,6 +91,14 @@ static void run(void)
> > +			if (TST_ERR == ENOPROTOOPT || TST_ERR == EOPNOTSUPP) {
> > +				tst_brk(TCONF | TTERRNO,
> > +					"IPV6_ADDRFORM is removed/unsupported by this kernel");

> High: A kernel containing b6f6118901d1 without 82c9ae440857 returns

FY I thought this would never happen, but it does. Although both commits are in
stable queue, 82c9ae440857 comes later...

> ENOPROTOOPT here because its TCP branch leaves retv at -ENOPROTOOPT.
> This turns the existing regression check's TFAIL into TCONF.

... therefore this would be false negative.

> Distinguish removal, for example with getsockopt(IPV6_ADDRFORM) on fd
> before closing it, and retain TFAIL when the option still exists.

=> thanks that you already handled it in v2.

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
