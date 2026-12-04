Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41492606A335
	for <ltp@archiver.kernel.org>; Fri,  4 Dec 2026 09:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tp5drd6p
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 310563EA718
	for <ltp@archiver.kernel.org>; Fri,  4 Dec 2026 10:38:25 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id CBCCE3E7011
 for <ltp@lists.linux.it>; Fri,  4 Dec 2026 10:38:09 +0100 (CET)
Received: from mta0.migadu.com (out-51.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::33])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 8D3F01A00672
 for <ltp@lists.linux.it>; Fri,  4 Dec 2026 10:38:06 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=GQpslFuYligKXZ+/bwLLRBFm4yYAoFqmwVwzf/4XqLY=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796377084; v=1; x=1796981884;
 b=Tp5drd6ppyKER31l0mMi5PJ1Bwz8RfIhFgM5c6cuq8YTimcck0z3My/XdhPOZkoJQ667Ucwj
 chwygA6TMN2Z7zE+1JXd6E6yuKAdFSzHK4uCEgUw5LNQPbh1GcUs1pi46GGojes02P6DEy07F4a
 3RUaN/SF9aIstU2wyr649CBc=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 6d8bd7d3ae79996d;
 Fri, 04 Dec 2026 09:38:04 +0000
X-Mizu-Trace-ID: 6d8bd7d3ae79996d
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 09:38:04 +0000
From: andrea.cervesato@linux.dev
Message-ID: <b564f786dcdbe8277e74703f61c523075710b2a1@linux.dev>
TLS-Required: No
To: ltp@lists.linux.it
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] Call for support: keeping LTP maintained in 2027
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi all,

I am leaving SUSE at the end of 2026, and over the last months I have
had less time for LTP than I used to. LTP is co-maintained and the other
maintainers are doing great work, but review capacity has dropped and
patches now wait longer on the list. At the same time, the number of
AI-generated submissions keeps growing, and each of them needs careful
human review before it can be merged.

This is not something that will fix itself. If review capacity stays
where it is, the backlog will keep growing, contributors will wait
longer, and the quality of what gets merged will suffer. LTP is used by
many distributions, vendors and CI systems to catch kernel regressions,
so this affects everyone who depends on it.

I would like to keep working on LTP. In 2026 alone I authored almost a
quarter of all LTP commits and reviewed or acked over 250 patches, and I
created kirk, the current LTP test runner. To continue, I need a company
willing to hire me to do it. I am looking for a permanent position,
starting in 2027, where a part of my time goes to LTP, mainly:

- timely review of patches on the list
- triage of AI-generated contributions and guidelines for submitters
- keeping the test suite and the runners (including kirk) healthy
- new tests for recent kernel features

If your company relies on LTP, please consider this now rather than
later, and talk to your managers about it. Replies here or off-list are
both welcome, and so are other ideas on how to keep LTP well maintained.

Here you can find more information about me:

https://www.linkedin.com/in/andrea-cervesato-62baba92/
https://github.com/acerv/

Thanks,
Andrea Cervesato

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
