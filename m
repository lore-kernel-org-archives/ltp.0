Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8967606A32D
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 12:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=UMCwgBCa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE9FYAFR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796906080; h=message-id :
 date : mime-version : to : references : in-reply-to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=kxwIahd+vPhT/BHSoq+pH0GotDVnpsI0BG+7zKpJ3OQ=;
 b=UMCwgBCa32f9akYY1/zp00uHnJGOp3dcrFz4nu6EXrk0NICDQsH5QehCpg9zvdoGtEDbX
 MX63l+TrtTWasnJuva5FH7SBGdywPW3smpkGx3Z/L+itqMW/A4gkb+kn7bnvVCXN7+HrKfj
 WpKHIAt+VSZOpWCss65BVbfJy7eq8j0=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 706D63E9DF8
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 13:34:40 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 914043C9A21
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 12:01:31 +0100 (CET)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 0E3291400335
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 12:01:29 +0100 (CET)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D513B60A66;
 Thu, 10 Dec 2026 11:01:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EF661F0092B;
 Thu, 10 Dec 2026 11:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796900487;
 bh=ZBNn6XAWfdo7lXGcZ1W2CO2Ppl3v/hc4UXtRW3Mrr88=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=VE9FYAFR7FjfGVQDkPNEk3NACo9HsXzDv3XdKORn9/A7+N0C+A062/ZGtphfN60sM
 O4Nvk9xDxs/XfWJ3tiJRkqOWzcVe3kz5QSKQtuubiC6aIjIahZdAZCFXZPKZhFmdb3
 amKGEG2U6qHp5up85r/+4GsZD/iCO5jrFHDmEFA545hQCGoz9JLHC6zZcRRr9NX3i4
 kgtoVnH+LIAeuT3UZs4Sf2RlktIG2k9Y/4O8r2MFEJXzbEVqiT3+jN2yOVfWmeD8QS
 c9MGAq6Is6SU3z8BDRYeJ1k3Sasi82QWPklIxbyaCs+cnQ42i2bWYSBRajTWtg/4Rc
 Fjzguax7ZyI4g==
Message-ID: <44998399-12f5-4063-aec1-92272badd8a0@kernel.org>
Date: Thu, 10 Dec 2026 12:01:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Xuewen Wang <wangxuewen@kylinos.cn>, chrubis@suse.cz, pvorel@suse.cz,
 andrea.cervesato@suse.com, li.wang@linux.dev
References: <20261030031919.3383729-1-wangxuewen@kylinos.cn>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261030031919.3383729-1-wangxuewen@kylinos.cn>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:34:22 +0100
Subject: Re: [LTP] [PATCH v1] madvise13: Add test for MADV_COLLAPSE
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: "Vlastimil Babka \(SUSE\) via ltp" <ltp@lists.linux.it>
Reply-To: "Vlastimil Babka \(SUSE\)" <vbabka@kernel.org>
Cc: wangxuewen_ky@163.com, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

On 10/30/26 04:19, Xuewen Wang wrote:
> Add a test verifying that MADV_COLLAPSE synchronously collapses
> PMD-sized windows of base pages into PMD-mapped anonymous THPs,
> covering the error paths (EINVAL, ENOMEM), the no-op ranges and the
> clamping of a page-aligned but not PMD-aligned range.
> 
> khugepaged is quiesced for the duration of the run, as it can
> legally collapse the THP-eligible windows before the test does.
> 
> Tested on x86_64 and arm64, THP sysfs mode always/madvise/never: 28/28 TPASS
> on 6.6.160 and 7.3.0-rc3, including 12x -i 100 with khugepaged
> scan_sleep_millisecs=1 and mTHP enabled.
> 
> Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>

I was asked to check this and since I'm unfortunately too busy with AI
hotfixes, I will do the unspeakable this time and paste unfiltered claude
review, with the hope that it's still better than nothing. From my limited
experience with LTP it's best to avoid false positive failures, and it found
some possible.

Sorry in advance.

<slop>

1) khugepaged is not really quiesced, only delayed. scan_sleep_millisecs
   of 30000 just spaces the scans 30 seconds apart, and the write to the
   file itself wakes khugepaged up for an immediate pass. A run that
   takes longer than 30 seconds (large -i, slow machine) can still get
   a scan in the middle of an iteration. With THP enabled as always or
   madvise, two checks can then fail spuriously:

   - "range clamped to an empty set" expects 0 for the second clamp
     window, which is fully populated and VM_HUGEPAGE at that point

   - "partial window skipped by clamping" expects 0 for the first clamp
     window, which khugepaged may collapse with the default
     max_ptes_none of 511

   The race window is narrow, but the commit message and the comment
   promise more than the knob delivers.

   On v6.18 and later there is a per-process way to keep khugepaged out
   without affecting MADV_COLLAPSE:

	prctl(PR_SET_THP_DISABLE, 1, PR_THP_DISABLE_EXCEPT_ADVISED, 0, 0);

   In this mode khugepaged and page faults leave alone every VMA that
   is not VM_HUGEPAGE, while a forced collapse is treated as an explicit
   advice and still works. The plain PR_SET_THP_DISABLE (flags 0) is not
   usable, as it blocks MADV_COLLAPSE too. khugepaged keeps working for
   the rest of the system, so no sysfs tuning is needed.

   For the test it would mean:

   - No MADV_HUGEPAGE on the windows. It would make them eligible for
     khugepaged again and MADV_COLLAPSE does not need it.

   - No MADV_NOHUGEPAGE for populating with base pages either. Page
     faults install base pages in this mode already (mTHP sizes
     included). Note that madvise cannot bring a VMA back to the neutral
     state: only MADV_HUGEPAGE clears VM_NOHUGEPAGE, and it sets
     VM_HUGEPAGE. MADV_NOHUGEPAGE would stay only in the subtest that
     checks for EINVAL.

   - The windows are no longer split into their own VMAs by those
     madvise calls, so the per-VMA AnonHugePages check needs another
     way to isolate them, e.g. PROT_NONE gaps between the windows.

   - The flag was added by commit 9dc21bbd62ed ("prctl: extend
     PR_SET_THP_DISABLE to optionally exclude VM_HUGEPAGE"), and older
     kernels reject a non-zero arg3 with EINVAL. For 6.1 - 6.17 the test
     would need a fallback, either the current scan_sleep_millisecs
     approach or setting "enabled" to never via .save_restore. The
     latter is reliable, as it makes the anonymous VMAs ineligible for
     khugepaged regardless of timing, but it is system-wide for the
     duration of the test. Since v6.8 the per-size
     hugepages-<size>kB/enabled files also have to be taken care of, as
     a size set to always or madvise there (and not inherit) stays
     enabled even with the top-level never.

2) MADV_COLLAPSE can legitimately fail with ENOMEM (huge page allocation
   failed), EBUSY (memcg charge failed) or EAGAIN (a page was locked,
   pinned or not on the LRU). The test reports all of these as TFAIL.
   .min_mem_avail = 16 does not guarantee that a free PMD-sized page can
   be found on a fragmented machine, so at least ENOMEM should probably
   not be a failure.

3) Minor things:

   - The comment mentions hugepage_vma_check(), which is called
     thp_vma_allowable_orders() these days. The described behavior is
     unchanged.

   - Several madvise() calls in the clamp part are not checked.

   - The one page hole punched after the WIN_EMPTY window stays there
     for the following iterations. If anything gets mapped into it, the
     ENOMEM check would get EINVAL instead.

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
