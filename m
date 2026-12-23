Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE1D606A31A
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 00:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QHvlU4Sf
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6466E3EC736
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 01:33:02 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 03DDE3E5E30
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 01:32:46 +0100 (CET)
Received: from mta1.migadu.com (out-250.mta1.migadu.com
 [IPv6:2001:41d0:203:375::fa])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 11D15200276
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 01:32:45 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=eOX+NNPrLzeg7Ht1TNllrw+b0fanrArZsnitILalJ+M=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797985964; v=1; x=1798590764;
 b=QHvlU4Sf2KTtovfSKb6ZoeAjeaLofzceXwHWtM266LbkobAQk1JR1alSh0oRCgDrgQQz12+h
 afImc0nQolcZCtQPp5gF4HOY9A9CTbDbCg0q+RW1ZA3tazPH16MjEJPfd9Z31MJVBgH//bGOYha
 jep4Zl2BY/N4mIfUOeO1Dqvk=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 209cbd753befe164;
 Wed, 23 Dec 2026 00:32:44 +0000
X-Mizu-Trace-ID: 209cbd753befe164
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 08:32:42 +0800
From: Li Wang <li.wang@linux.dev>
To: Petr Vorel <pvorel@suse.cz>
Message-ID: <aysWqsCVNSRn0T8_@linux.dev>
Mail-Followup-To: Petr Vorel <pvorel@suse.cz>,
 Avinesh Kumar <avinesh.kumar@suse.com>, ltp@lists.linux.it
References: <20261218165004.GA242343@pevik>
 <20261218172216.820407-1-avinesh.kumar@suse.com>
 <ayo607FJC9L2KCPi@linux.dev> <20261222164829.GB103694@pevik>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222164829.GB103694@pevik>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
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
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

> Hi Li, Avinesh,
> 
> > Hi Avinesh,
> 
> > First, I think this test code is timely. But to be honest,
> > this test is over-engineered and has a strong AI flavor :),
> > especially because test framework management, thread lifecycle
> > management, runtime policy selection, and test logic are
> > all mixed together, which increases the cost of reviewing
> > and subsequent maintenance.
> 
> > Also, considering this is only one CVE-2026-145930, I'm
> > not sure whether we need to split this test into two:
> > one race-version and one deterministic-trigger version.
> 
> I'm not sure if I understand. Do you suggest to have 2 tests
> dirtywrap_race.c and dirtywrap_deterministic.c?

Right, I had thought of splitting it into two parts for different
kernels, that would make maintenance simpler and each code slice
more readable. But it depends on whether you guys are in a rush
to merge this CVE test.

Like:

  cve-2026-145930_01 dirtywrap_race
  cve-2026-145930_02 dirtywrap_deterministic

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
