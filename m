Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07284606A333
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WUEacDOh
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 442973EAB41
	for <ltp@archiver.kernel.org>; Wed, 23 Dec 2026 04:40:50 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 5C9E03E626E
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 04:40:35 +0100 (CET)
Received: from mta1.migadu.com (out-233.mta1.migadu.com
 [IPv6:2001:41d0:203:375::e9])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 02D18140004C
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 04:40:32 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=6fVU9xcNOGKWHLqG5nGeCC1e2CeqKkT2D29U0j6AWCE=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797997230; v=1; x=1798602030;
 b=WUEacDOh7aRPzF6mR2o6+CZK/UPsA/OXF0I8K2wMHdigpXjRcoCTde1luBwp6/X/Zvhsb0KG
 NITXSM9tXc+JrFTUSD5qbI75EEV498Fkjv8Aj47SydZQwchN63/txKFKTD8hDivzYxa3gXuWMr5
 Dc2IJFzUafF3MWF8kvP3LZak=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id b48287e823eeb6e0;
 Wed, 23 Dec 2026 03:40:30 +0000
X-Mizu-Trace-ID: b48287e823eeb6e0
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 11:40:26 +0800
From: Li Wang <li.wang@linux.dev>
To: Avinesh Kumar <avinesh.kumar@suse.com>
Message-ID: <aytCqlcnN-lgDh1A@linux.dev>
Mail-Followup-To: Avinesh Kumar <avinesh.kumar@suse.com>,
	ltp@lists.linux.it
References: <ayo607FJC9L2KCPi@linux.dev>
 <20261222193901.336600-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222193901.336600-1-avinesh.kumar@suse.com>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v3] cve: Add Dirty Wrap kTLS page-cache corruption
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

Reviewed-by: Li Wang (Hieco) <li.wang@linux.dev>

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
