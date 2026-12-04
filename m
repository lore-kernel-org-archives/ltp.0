Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A82606A33A
	for <ltp@archiver.kernel.org>; Fri,  4 Dec 2026 11:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=e02+OIVV
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id DEA433EA755
	for <ltp@archiver.kernel.org>; Fri,  4 Dec 2026 12:08:01 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 0BD1B3E7006
 for <ltp@lists.linux.it>; Fri,  4 Dec 2026 12:07:47 +0100 (CET)
Received: from mta1.migadu.com (out-198.mta1.migadu.com
 [IPv6:2001:41d0:203:375::c6])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 2DF7C1000A22
 for <ltp@lists.linux.it>; Fri,  4 Dec 2026 12:07:46 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=0dB92oajtznXL77/LGDehAaJ+agt2BJt1wWKVuxYx1U=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796382466; v=1; x=1796987266;
 b=e02+OIVVAZbCRs1Xf6qMJaFmSuyvwyxZ1DNN4yhjx0WG8ScyaL6mJsLBStigcDBdALiflxy6
 xRN9YyOHskrTijZ6IPyCkH2E+n6W3wISldSroAJCXy4izX/uMxsPnnEguZnzLRHP0iQpiF6rdmx
 lU70Xbl43j/jHoXN/8kXjOlM=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 74c9be7a6cd71d01;
 Fri, 04 Dec 2026 11:07:45 +0000
X-Mizu-Trace-ID: 74c9be7a6cd71d01
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 19:07:34 +0800
From: Li Wang <li.wang@linux.dev>
To: andrea.cervesato@linux.dev
Message-ID: <axKe9hCwoC25Jksp@linux.dev>
Mail-Followup-To: andrea.cervesato@linux.dev, ltp@lists.linux.it
References: <b564f786dcdbe8277e74703f61c523075710b2a1@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b564f786dcdbe8277e74703f61c523075710b2a1@linux.dev>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] Call for support: keeping LTP maintained in 2027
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

Andrea,

First of all, thank you for being so open and honest about this.
It takes a lot to say something like this publicly, and I think
it says a lot about how much you care about the project.

As one of the LTP maintainers, working with you has genuinely been
a pleasure. The quality and volume of your contributions, the care
you put into reviews, and your work creating and maintaining kirk
have made a real difference, LTP is in the shape it's in today in
no small part thanks to you.

I'm not in a position to offer you a role myself, but I won't leave
it at that. I'll talk to some senior kernel colleagues directly and
do my best to bring more of them into the LTP review process, and
I'll follow up here with what I hear back.

Whatever you decide, and wherever you land next, I'm grateful for
everything you've done for LTP and for the standard you've set for
the rest of us. The more of us who treat the review bottleneck as
"our" problem rather than "yours," the better the odds of finding
something that works, for you and for the project.

Thanks again, and looking forward to keeping at this together.

-- 
Regards,
Li Wang

On Fri, Dec 04, 2026 at 09:38:04AM +0000, andrea.cervesato@linux.dev wrote:
> Hi all,
> 
> I am leaving SUSE at the end of 2026, and over the last months I have
> had less time for LTP than I used to. LTP is co-maintained and the other
> maintainers are doing great work, but review capacity has dropped and
> patches now wait longer on the list. At the same time, the number of
> AI-generated submissions keeps growing, and each of them needs careful
> human review before it can be merged.
> 
> This is not something that will fix itself. If review capacity stays
> where it is, the backlog will keep growing, contributors will wait
> longer, and the quality of what gets merged will suffer. LTP is used by
> many distributions, vendors and CI systems to catch kernel regressions,
> so this affects everyone who depends on it.
> 
> I would like to keep working on LTP. In 2026 alone I authored almost a
> quarter of all LTP commits and reviewed or acked over 250 patches, and I
> created kirk, the current LTP test runner. To continue, I need a company
> willing to hire me to do it. I am looking for a permanent position,
> starting in 2027, where a part of my time goes to LTP, mainly:
> 
> - timely review of patches on the list
> - triage of AI-generated contributions and guidelines for submitters
> - keeping the test suite and the runners (including kirk) healthy
> - new tests for recent kernel features
> 
> If your company relies on LTP, please consider this now rather than
> later, and talk to your managers about it. Replies here or off-list are
> both welcome, and so are other ideas on how to keep LTP well maintained.
> 
> Here you can find more information about me:
> 
> https://www.linkedin.com/in/andrea-cervesato-62baba92/
> https://github.com/acerv/
> 
> Thanks,
> Andrea Cervesato
> 
> -- 
> Mailing list info: https://lists.linux.it/listinfo/ltp


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
