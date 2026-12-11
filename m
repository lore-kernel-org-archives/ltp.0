Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E4E606A331
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 12:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=TpcaKW4n;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/suaW6sI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=sLJ6WhtW;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kLmDrOvT
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6D0223E9CA4
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 13:15:05 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 59C353CC895
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 13:14:50 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id DD35320099B
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 13:14:49 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 7545F21E94;
 Fri, 11 Dec 2026 12:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796991288;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=SQMO2us7DfEKFm5dIPSANWIkMMHnQfYHQQv9jPqxXmI=;
 b=TpcaKW4nWHySDX5GUhObdcuI+dpiaUByewHvn8USsmqtOTHYA9coIlltRGZqyTPzCmufFW
 3D6VWYuukHDJRFoDp13b8+VGy265CjFpdawnft9wq5+BKkfQ1Z5Y8EiXzk1jq1vcIlkrMO
 cLitxiGFADaMuMqToCVYPTylfU0vkws=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796991288;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=SQMO2us7DfEKFm5dIPSANWIkMMHnQfYHQQv9jPqxXmI=;
 b=/suaW6sIltmx8yjnTiHTJ8P9VhSb1XFlMxWGabMuct+okHxvxStLyYDWuGmKLufM2hatKZ
 I0nR9gACsUlksfAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796991287;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=SQMO2us7DfEKFm5dIPSANWIkMMHnQfYHQQv9jPqxXmI=;
 b=sLJ6WhtWhgYFSP+6+RcUoCfbKMKovlbDTQqb+JiRp2Myy9r9feUt+6tpb688m0OMVep/x0
 3l21VLOA1BgXTDJcjDg/B5XBtdYLFxeaIhzq2lyFoJ0bSRBXoaWTfV5QNyjJeauQKjwj5v
 ql0idyzsX7woguL7kGIHBZ9pQgkihDc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796991287;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=SQMO2us7DfEKFm5dIPSANWIkMMHnQfYHQQv9jPqxXmI=;
 b=kLmDrOvTBWyabltEu9LVNujwtYsI/DpDg6o+ymua9eEMb/wtbDvqdbsqtedbCLavCZUEth
 YKRd9voUKduIwtAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 05EE3134D6;
 Fri, 11 Dec 2026 12:14:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id H2A5MzbpG2ssdwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Fri, 11 Dec 2026 12:14:47 +0000
Date: Fri, 11 Dec 2026 13:14:10 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Ramesh Chhetri <rameshch@linux.ibm.com>, ltp@lists.linux.it,
 Avinesh Kumar <akumar@suse.de>
Message-ID: <20261211121410.GB582810@pevik>
References: <20261027163542.13514-1-rameshch@linux.ibm.com>
 <20261207092008.GA338274@pevik> <20261207100056.GA349083@pevik>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207100056.GA349083@pevik>
X-Spamd-Result: default: False [-12.49 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-2.99)[99.97%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-0.997]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_THREE(0.00)[4];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,imap1.dmz-prg2.suse.org:helo]; 
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.49
X-Spam-Level: 
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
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
Cc: Wake Liu <wakel@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Ramesh,

FYI in the end I decided to merge Wake Liu's commit.
https://github.com/linux-test-project/ltp/commit/cad6177fa4557c2eefbc9c2bb554ded4d3fb8c02

Using AF_INET6 looked to me more elegant. Handling setsockopt() in setup() and
handling listen() returned invalid value are also better.

But thanks a lot for your effort!

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
