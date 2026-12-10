Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAB6606A327
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 09:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tcRk4cpN
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6AAD03E9DB7
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 10:29:40 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id D7AAB3C7192
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 10:29:23 +0100 (CET)
Received: from mta1.migadu.com (out-145.mta1.migadu.com
 [IPv6:2001:41d0:203:375::91])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 290921000924
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 10:29:22 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=mYYINnet+Zz+OHvxF7mTNYFmKY+horW1L/toaun6Zrk=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796894962; v=1; x=1797499762;
 b=tcRk4cpNfm+QX6FXRd/5FeApaEtcl0o1Byc+3RdVuQCsfBRw2jDm8kS7fbN7akkwyU43VMAF
 Zy0pL5C7cthG2VIgUWjC8809dwUkRU0jlQ/IJa24dEXtPo0IZnbSBKPR7pNZfEK1s09xDEUewVm
 V7RK4LoscLL504TFeicxh8gU=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 91a2f41d5be15742;
 Thu, 10 Dec 2026 09:29:22 +0000
X-Mizu-Trace-ID: 91a2f41d5be15742
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 17:29:17 +0800
From: Li Wang <li.wang@linux.dev>
To: Avinesh Kumar <avinesh.kumar@suse.com>, yehuaisheng@open-hieco.net
Message-ID: <axpw7c4wbEnOLQ7t@linux.dev>
Mail-Followup-To: Avinesh Kumar <avinesh.kumar@suse.com>,
 yehuaisheng@open-hieco.net, ltp@lists.linux.it
References: <20261209084053.376873-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209084053.376873-1-avinesh.kumar@suse.com>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] process_madvise01: Flush child's CPU before
 reclaiming its memory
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

Cc Ye Huaisheng.

> --- a/testcases/kernel/syscalls/process_madvise/process_madvise01.c
> +++ b/testcases/kernel/syscalls/process_madvise/process_madvise01.c
> @@ -43,6 +43,14 @@ static void child_alloc(void)
>  
>  	memset(*data_ptr, 'a', MEM_CHILD);
>  
> +	/*
> +	 * Freshly touched folios wait in this CPU's lru_add batch and are not
> +	 * on the LRU yet, so process_madvise() skips them. Its own
> +	 * lru_add_drain() only flushes the caller's CPU, hence drain ours.
> +	 */
> +	if (madvise(*data_ptr, MEM_CHILD, MADV_COLD))
> +		tst_brk(TBROK | TERRNO, "madvise(MADV_COLD) failed");
> +

MADV_COLD was introduced in Linux 5.4. Since LTP supports older kernels,
I initially wondered whether this needed an unsupported-advice check.

Otherwise, this improvement approach looks sensible.

Cc'ing Huaisheng (mm expert) to see if he has any further comments.

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
