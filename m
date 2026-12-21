Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8326D606A31A
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 09:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j8+Ri7KQ
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id AC5393E6A39
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 10:44:02 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 0DF3D3E53D3
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 10:43:46 +0100 (CET)
Received: from mta0.migadu.com (out-209.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::d1])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 725361A00358
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 10:43:42 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=bBjkYYdqDsiCeOkhacveyHllzwCph/QzZvyKUibuM/4=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797846221; v=1; x=1798451021;
 b=j8+Ri7KQmW+6zGjWmJaDlP8lWi+Eil9eiC0pljMTbTZnaqDqf1wGg1Ekge4p0mCZykcsIvtf
 uOH5P4WUwwEPCDSEmEiOZii7+bA5zDSfWiKZU+Ay3XAKHyxuMs+UCYGx+S26oR/R1PLbDYkdAHL
 vD/4AguUaDjwrOSybApEBJeI=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 9aba88c789e11333;
 Mon, 21 Dec 2026 09:43:41 +0000
X-Mizu-Trace-ID: 9aba88c789e11333
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 17:43:38 +0800
From: Li Wang <li.wang@linux.dev>
To: Petr Vorel <pvorel@suse.cz>
Message-ID: <ayj0yhDStvCTH8qR@linux.dev>
Mail-Followup-To: Petr Vorel <pvorel@suse.cz>, Wake Liu <wakel@google.com>,
 ltp@lists.linux.it, Cyril Hrubis <chrubis@suse.cz>,
 Avinesh Kumar <avinesh.kumar@suse.com>
References: <20261216124254.76970-1-pvorel@suse.cz>
 <20261217145941.1774701-1-wakel@google.com>
 <ayTmrpQSaN0ZJgwM@linux.dev> <20261218130434.GB26548@pevik>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218130434.GB26548@pevik>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH 1/2] lib: Allow mnt_data to override default tmpfs
 size
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Wake Liu <wakel@google.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Petr,

I see that Wake has sent out a new patch to follow up on the
issue discussed, so feel free to merge your patchset:

Reviewed-by: Li Wang (Hieco) <li.wang@linux.dev>

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
