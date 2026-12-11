Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABE0606A325
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 10:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JsmP6Z96
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 210233E9C9F
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 11:39:59 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id DF2FE3E96E8
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 11:39:43 +0100 (CET)
Received: from mta0.migadu.com (out-123.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::7b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 646E61000975
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 11:39:41 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=CYRz5C04i9571rQhzI3rA2aB7YRlmsqgswaNhjmDxms=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796985581; v=1; x=1797590381;
 b=JsmP6Z96bNVHD2lh72UDmgjFkO5kWUW1IqSj7aKS15Mm0ciOYAEt/e9egQNLlYLfWuxaEM+t
 kUDwZixOyOzFhnXHQMeENF0ECx5i8dN1tM4ju+dQ126zEd5omRVVre1ar6XQni7HU2IneDagBLt
 5lyFrxkwbcRJg5edrvpYwke4=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id d417a4cec8e877f7;
 Fri, 11 Dec 2026 10:39:41 +0000
X-Mizu-Trace-ID: d417a4cec8e877f7
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 18:39:37 +0800
From: Li Wang <li.wang@linux.dev>
To: Martin Doucha <mdoucha@suse.cz>
Message-ID: <axvS6ZJy0ONpUwbS@linux.dev>
Mail-Followup-To: Martin Doucha <mdoucha@suse.cz>,
 Avinesh Kumar <avinesh.kumar@suse.com>, yehuaisheng@open-hieco.net,
 ltp@lists.linux.it
References: <20261209084053.376873-1-avinesh.kumar@suse.com>
 <axpw7c4wbEnOLQ7t@linux.dev>
 <f6e50ea8-990e-46fb-8e93-7b9babf60ac5@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f6e50ea8-990e-46fb-8e93-7b9babf60ac5@suse.cz>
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

> > > --- a/testcases/kernel/syscalls/process_madvise/process_madvise01.c
> > > +++ b/testcases/kernel/syscalls/process_madvise/process_madvise01.c
> > > @@ -43,6 +43,14 @@ static void child_alloc(void)
> > >   	memset(*data_ptr, 'a', MEM_CHILD);
> > > +	/*
> > > +	 * Freshly touched folios wait in this CPU's lru_add batch and are not
> > > +	 * on the LRU yet, so process_madvise() skips them. Its own
> > > +	 * lru_add_drain() only flushes the caller's CPU, hence drain ours.
> > > +	 */
> > > +	if (madvise(*data_ptr, MEM_CHILD, MADV_COLD))
> > > +		tst_brk(TBROK | TERRNO, "madvise(MADV_COLD) failed");
> > > +
> > 
> > MADV_COLD was introduced in Linux 5.4. Since LTP supports older kernels,
> > I initially wondered whether this needed an unsupported-advice check.
> > 
> > Otherwise, this improvement approach looks sensible.
> > 
> > Cc'ing Huaisheng (mm expert) to see if he has any further comments.
> 
> The test already requires kernel v5.10+ so the madvise() flag support is
> covered there. I've also tested how x86_64 behaves with small buffer with
> and without the madvise() call. The call does prevent the issue without
> causing swap-out by itself.

Good point, patch merged, thanks!

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
