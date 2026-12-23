Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C328606A339
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 11:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=3Dei3WMn;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5Moc2lK+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fks/yRRv;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2tqwLzV8
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id E35753EA41B
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:48 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 932163E4E73
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 12:52:34 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de
 [IPv6:2a07:de40:b251:101:10:150:64:2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 76622600201
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 12:52:33 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id A2CF81F74D;
 Wed, 23 Dec 2026 11:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798026752;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1WSUS8ZWooFhmlQlEOHLXgJ9UmyAbgIdDpBuAH/X+vk=;
 b=3Dei3WMn7uwkAevWnXoJAPRw/HGZX11mxQe9CRh24MyWs2Xqngk4IJkoOKkd60Hqst+n8v
 SSweFlTuzLg510xWSaEVlR8VSJKVk3QoPnzp1KWv1mLowc5kZkmicgyshjBOHgQmQDQVuB
 P41UCw+S1YJ5VRAWKN3NKRzrl/mbwww=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798026752;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1WSUS8ZWooFhmlQlEOHLXgJ9UmyAbgIdDpBuAH/X+vk=;
 b=5Moc2lK+RyfW6RgP9t0fCFPmNwSt/U8LjEzkRv90KO0UfBsvJ7+0dOmAuSqZkkxKzYIB64
 pboVvrg4y5QsMhCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1798026750;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1WSUS8ZWooFhmlQlEOHLXgJ9UmyAbgIdDpBuAH/X+vk=;
 b=fks/yRRvUMQho0yNI6Q5IhPMmio+Yf2kEzitCTO7zXFlbD80aQZqdEOC7czKUIGpgaN89t
 UcdclxM7NZVqXzJxZ9TTpzGPyCVbcxjrDmwHEXYuuTgyAn/vSUqp261Z0hn4MvZ0eloJZI
 yMth1dHQ0cAS8W5ziq3fOMNRWoZX81U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1798026750;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1WSUS8ZWooFhmlQlEOHLXgJ9UmyAbgIdDpBuAH/X+vk=;
 b=2tqwLzV85RorM697Ewke4deejeIy3kCW3E/C8YI4XPSXthIagm0qZ804kh7g7ewM+K4APQ
 si7LRLxt18bg8KCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7A574134E6;
 Wed, 23 Dec 2026 11:52:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id zCtGGv61K2veHgAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Wed, 23 Dec 2026 11:52:30 +0000
Date: Wed, 23 Dec 2026 12:52:25 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Avinesh Kumar <avinesh.kumar@suse.com>
Message-ID: <20261223115225.GA144541@pevik>
References: <20261218165004.GA242343@pevik>
 <20261218172216.820407-1-avinesh.kumar@suse.com>
 <ayo607FJC9L2KCPi@linux.dev> <20261222164829.GB103694@pevik>
 <aysWqsCVNSRn0T8_@linux.dev>
 <160b1a13-4202-4c1a-ae20-2c9e7d6a8131@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <160b1a13-4202-4c1a-ae20-2c9e7d6a8131@suse.com>
X-Spam-Score: -12.50
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-0.999]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,imap1.dmz-prg2.suse.org:helo]; 
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] cve: Add Dirty Wrap kTLS page-cache corruption
 test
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

> Hi,

> On 12/23/26 1:32 AM, Li Wang wrote:
> > > Hi Li, Avinesh,

> > > > Hi Avinesh,

> > > > First, I think this test code is timely. But to be honest,
> > > > this test is over-engineered and has a strong AI flavor :),
> > > > especially because test framework management, thread lifecycle
> > > > management, runtime policy selection, and test logic are
> > > > all mixed together, which increases the cost of reviewing
> > > > and subsequent maintenance.

> > > > Also, considering this is only one CVE-2026-145930, I'm
> > > > not sure whether we need to split this test into two:
> > > > one race-version and one deterministic-trigger version.

> > > I'm not sure if I understand. Do you suggest to have 2 tests
> > > dirtywrap_race.c and dirtywrap_deterministic.c?

> > Right, I had thought of splitting it into two parts for different
> > kernels, that would make maintenance simpler and each code slice
> > more readable. But it depends on whether you guys are in a rush
> > to merge this CVE test.

> > Like:

> >    cve-2026-145930_01 dirtywrap_race
> >    cve-2026-145930_02 dirtywrap_deterministic

> Currently the trigger is selected by a runtime probe of the record-open
> behaviour of splice(), as we cannot use the kernel v6.5 check due to
> backports in older kernels also. So I think splitting will be slightly
> more complicated than the current single test as both tests will need to
> keep the probe and one of them will have to TCONF always.

At the brief looking I agree to keep it in a single test. Because the detection
would have to be either in some header (to be shared) or duplicated.

Kind regards,
Petr

> Regards,
> Avinesh


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
