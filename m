Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2AB606A31A
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 12:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=u3OPJlgL;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9hIeJ7iQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XTO1S55A;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+t8JVt2f
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id AAEA63E6B33
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 13:43:24 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 4D8C03C1A8E
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 13:43:09 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id D82DA100092D
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 13:43:08 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id B26CD223BE;
 Thu, 10 Dec 2026 12:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796906587;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=nF/fiemKPtcWOicwfPYzGNxBBVbf8ATsoEBZxWpI+3M=;
 b=u3OPJlgLcoVt+4Bh4kU4jNAhTk0gxZMnafVBeWI6aFU00E1V73L5aC3T4lYbmID6pP3W9u
 o23HclHjEKqjdEFaVDax4X3a4v3//DeSZ/8566ikbdS2nFUCD50KAy9HEQE7hLhvZvb45V
 Jl3u9usnq3K8vhpIl8dMD47zp+GtLRE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796906587;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=nF/fiemKPtcWOicwfPYzGNxBBVbf8ATsoEBZxWpI+3M=;
 b=9hIeJ7iQhi+7SgNHYaNLWlxHu1+bkYgzmiKt4umlXkP0dsniC+F3rk/e+EfL8sWzRGySdt
 7ux4WQ3AGZgZ0qBg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796906586;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=nF/fiemKPtcWOicwfPYzGNxBBVbf8ATsoEBZxWpI+3M=;
 b=XTO1S55AFUm+Uhu7YFJjxjeQp6cZqgULLMBK44oB9uY8VyFL+Th+4KPMjCJEcKcAOIWDip
 1pFZRHN8B3F90/sQio3BnLR1eR4jVPkwBZ5oVbk0ejWdqq5o3KOSk6tkK08J3XgIVouW04
 CUugCS14KPRkmLb5Guw9V2L868NJAcI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796906586;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=nF/fiemKPtcWOicwfPYzGNxBBVbf8ATsoEBZxWpI+3M=;
 b=+t8JVt2fL57SBdfeGJ9b+lQoS8q2ZNPrznmFiXLKB+Zn2hnE454jWHGZN9eKV7hMGVUusX
 s6W5K26Dgg3ZkdBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BADCB13682;
 Thu, 10 Dec 2026 12:43:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id SPkcI1meGmv+BwAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Thu, 10 Dec 2026 12:43:05 +0000
Date: Thu, 10 Dec 2026 13:43:04 +0100
From: Petr Vorel <pvorel@suse.cz>
To: linuxtestproject.agent@gmail.com
Message-ID: <20261210124304.GB204573@pevik>
References: <20261209162445.40887-2-mdoucha@suse.cz>
 <20261209215252.4219-1-linuxtestproject.agent@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209215252.4219-1-linuxtestproject.agent@gmail.com>
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 TAGGED_RCPT(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 MISSING_XM_UA(0.00)[]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 MIME_TRACE(0.00)[0:+]; FREEMAIL_TO(0.00)[gmail.com];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; RCPT_COUNT_THREE(0.00)[3];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_TLS_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,suse.cz:email,imap1.dmz-prg2.suse.org:helo];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Level: 
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] pids.sh: Fix cleanup race condition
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

Hi Martin,

> Hi Martin,

> On Wed Dec 9 17:24:40 2026 +0100, Martin Doucha <mdoucha@suse.cz> wrote:
> > pids.sh: Fix cleanup race condition

> >  cleanup()
> >  {
> > -	killall -9 pids_task2 >/dev/null 2>&1
> > -	killall -9 pids_task1 >/dev/null 2>&1
> > +	killall -9 -w pids_task2 >/dev/null 2>&1
> > +	killall -9 -w pids_task1 >/dev/null 2>&1

This is for v2, -w is not used in v1.

> >  	cgroup_cleanup
> >  }

> In case9(), pids_task1 "$testpath/child1/$task_list" forks an orphaned child
> that is not a child of the test shell, so "wait $i" in stop_pids_tasks_path()
> returns immediately and "rmdir $testpath/child$i" still races with the
> exiting process before cleanup() runs. If that rmdir fails (or if case7,
> case8, or case9 exits early), "$testpath"/child* is left behind and
> cgroup_cleanup still fails because child cgroups remain. Run
> "killall -9 -w pids_task1 >/dev/null 2>&1" in stop_pids_tasks_path() as
> well, and remove "$testpath"/child* in cleanup() before cgroup_cleanup.

dtto.

> Verdict - Needs revision

v1 is perfectly correct.
And I like it's safer variant.
Unless anybody objects, I'll merge it tomorrow.

Reviewed-by: Petr Vorel <pvorel@suse.cz>

Kind regards,
Petr

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
