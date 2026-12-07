Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F31606A31D
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 10:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VK3cbTEw;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HDczCaWa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2769UaR/;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BH3nkpBd
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 12CFB3EA5BE
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 11:07:35 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id D4E763E5255
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 11:07:19 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 66B7E600637
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 11:07:19 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id D97D040032;
 Mon,  7 Dec 2026 10:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796637658;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=c2fPaKeSkl5rHVFvygokzvhoOoKLG/TyeV8d4CCxJgQ=;
 b=VK3cbTEwgn+r6OUdkFGGa2515Q879TMIyyFJYQ+TtZkP4P4tsS0/9pIY0+YRYIf6tmhmr3
 NAfs/8BPy5yI2bugYPnuAZAbTLenKc/K5xTseUrYw1ZE2IgDBlsR3GjzMke4tDIJUMukfi
 grZck5zIBKsiy74/vPKHo4MxmLxFEiA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796637658;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=c2fPaKeSkl5rHVFvygokzvhoOoKLG/TyeV8d4CCxJgQ=;
 b=HDczCaWaOH1NEpIxH5b8symkl7PrhOx0ehX/cxdyrL2/VgZqKPtw6ckS7rnZUBWTFPzQnm
 w3TJyYgyZ27pFPDQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796637657;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=c2fPaKeSkl5rHVFvygokzvhoOoKLG/TyeV8d4CCxJgQ=;
 b=2769UaR/kHxvPbKlQRUA+eYPp5wrPKLoxzix8+YUaLpsMtEpL9Pwa7/KFbIvrzwqvFnTkm
 U7YVRZHOV6rIn/JI5MmDubIy9TmszwAnsZtnr27utegA7bvbBDMEv4Fv65SQOf7p2E2EMc
 eSe+RO+z9dpNWLi5pvjaS6hepcf2Ei8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796637657;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=c2fPaKeSkl5rHVFvygokzvhoOoKLG/TyeV8d4CCxJgQ=;
 b=BH3nkpBd+A+pnncpu0g1rXXiaubxEvgSly2d9/1QqNHNkG6kEAfeuZEgf8l5ebC84IW5es
 YCS95lrRJDbaZoDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AFB1F134C6;
 Mon,  7 Dec 2026 10:00:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id LCuXINmDFmtDUwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 07 Dec 2026 10:00:57 +0000
Date: Mon, 7 Dec 2026 11:00:56 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Ramesh Chhetri <rameshch@linux.ibm.com>, ltp@lists.linux.it,
 Avinesh Kumar <akumar@suse.de>
Message-ID: <20261207100056.GA349083@pevik>
References: <20261027163542.13514-1-rameshch@linux.ibm.com>
 <20261207092008.GA338274@pevik>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207092008.GA338274@pevik>
X-Spam-Level: 
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:replyto];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:replyto]; 
 RCPT_COUNT_THREE(0.00)[3]; REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Ramesh,

> Hi Ramesh,

> >  			tst_res(TFAIL | TTERRNO,
> >  				"setsockopt(IPV6_ADDRFORM) failed");
> >  			return;
> > @@ -104,7 +119,17 @@ static void run(void)
> >  			sizeof(reset_addr));
> >  		SAFE_BIND(fd, (struct sockaddr *)&bind_addr4,
> >  			sizeof(bind_addr4));
> > -		SAFE_LISTEN(fd, 5);
> > +		TEST(listen(fd, 5));
> > +		if (TST_RET == -1) {
> > +			SAFE_CLOSE(confd1);
> > +			SAFE_CLOSE(fd);

Again, 2x SAFE_CLOSE() is redundant.
> > +
> > +			if (TST_ERR == EINVAL) {
> > +				tst_brk(TCONF,
> > +					"Transition from unhashed established socket to listening is disallowed");
> > +			}
> > +			tst_brk(TBROK | TTERRNO, "listen(fd,5) failed unexpectedly");
> > +		}

> IMHO this part, caused by 8cc3aef0cb19, is not needed. It would be needed only
> if one was testing exactly 8cc3aef0cb19 build, because 31c5ea8a3296 is the
> following commit. I vote for v2 without this part.

> Or am I missing something?

I'm sorry, I was wrong here. 8cc3aef0cb19 is 7.3.7 without 31c5ea8a3296 => it is
needed (without that 2x SAFE_CLOSE()).

Kind regards,
Petr

> Kind regards,
> Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
