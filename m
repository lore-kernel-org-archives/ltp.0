Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF15B606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 13:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpb9nqsj
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 672F03EDAD4
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 14:09:15 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 0FE3D3ED43E
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 10:24:49 +0100 (CET)
Received: from mail-pj2-x03.google.com (mail-pj2-x03.google.com
 [IPv6:2607:f8b0:4864:39::3])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 88E491A006B2
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 10:24:49 +0100 (CET)
Received: by mail-pj2-x03.google.com with SMTP id
 98e67ed59e1d1-3bc331f5776so1619940a91.0
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 01:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798709088; x=1799313888; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LdlmFe2Tploeq8+9m0CxZwnK4ixP/vSpbtPRKC1fpd0=;
 b=bpb9nqsjS+LhyhZHX8R9EJH9Z0PCk5Vl/5sLZI+veFD4JwR5uEB0WJhMjGDxVV7pS6
 mpO9E52heaBGQjFapsSJyciCWh4yH5yqnFbqJkWQY4yp1+dHxPb4djTh82SIogdj5hyd
 mOg8/g1ut1E9/8XW2J0OC49nZAQAHGoatLJkb/PtWXVxf8yeV1tVZDBwXOVWXlo+FJ09
 QI5kIzv2KSTxIcehwy29a/RR1jIfEixOeSy4sGIa1jeI8RQsrodjcnJRZQUILGBDvO5d
 02eeuRrbqWqxQMv6tHnKHbkNeIFDpmVwB9oyIkqKaAEYfAha58tTGfxXIE9Nggfh0qSU
 qZHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798709088; x=1799313888;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LdlmFe2Tploeq8+9m0CxZwnK4ixP/vSpbtPRKC1fpd0=;
 b=oBuT5Nnu0kZA503xW0DsaaAgsBbYSMztkfFQS8kJREFFtYVEfdJ/MJ52PYpxErzzBb
 drTM1qgDqLGjekpoCY1n7ne0flwARNO24qTrHkwf+8RxJIo8eqRD+bCIc4LT4rOwj13S
 MT58XKyK6yPTLTMgdBLe6PROQPAa/ZvHc6hzAEDZvbdQ99Sj7fuBeMzg3YLfgJpuThnX
 bPDipmrcIpLjnF+cLYuqvM59VZVlc32NUzuEcs8tab/v2z0RpVSnoMwPRbhugZ6fey5Q
 FskhaxnAxsQd56Gsmv5IHlWCY13JyuIfBM4JsvqnMm5THXzybm/vPgVs6Gwc/8CdeaiE
 tZpA==
X-Gm-Message-State: AB4q+uGGMGpD6hDnK4vdnU0KgLnvTlxTHETuuvXH5TZ03lC1A3iHb5Ba
 XPbC42vUJq2VPdFT8gOCPTguKVm4Mkh4NhRiL81q3eF9pIRxj+u1XI+IbyrR8LGUdVHaJg==
X-Gm-Gg: AZFdTZfoXWBZugMDGHMTuB2rWyMyyRFlNVcvT0iEwbwlYSaJ3bvzzwb3FpQ4jKUJ3s8
 r4KAsHaG0qfGEUR67SaJx6EQVBv1DdXXk3lmMjJA4n5gO7xy+Pfqq/xiyY09HbwG/SPlx4BFQ5S
 QH5BusF8x0Mndjd7t5lm1OFjfWTaTmdwukzFRfTuqfFcXJDtlJV+TK0n/kKvQC8nW2W3g66Na/H
 l0fDpCN6rddfV/EFAyciPGrcAF/ngDUahVVEIFfCKV0s1lu5FxxVtSsFkCDYVwz+xSoTKy+tipD
 SbScjlmkYZZa3iic+p0UVyVf4PdyjJjLGpd9kYJM5/rGMR6h8wPY8aFzBk5sFRUbw2oKWX7ly0X
 x4lbPP43APjYdkwwQyUJr5hrik7JPicMjDIdl7j/TYufClazN9JO++bAgaV/73u/bnIcohhM1MP
 7ZV4qTW3jY2p2DdSbk03xbIgpoCgGeQ9Gb3BK9VyELVKmQodSnEjMdfs+SiHZk2AVXJHMKp5RxW
 CO1KCy8Go6t/Q6p6g0t2bT8TlcyCSsuM5QnLduZ9ZZfPXdltDWgbGSEOZTtcncLF3zp84+EPh01
 mIzBJeWVPgsUTvjInpIjuoEaCWfLljsK6pwThNaOa/Cov5nZ/6JGrnnYLoI+9RFEbXFmznaXNi/
 Wfd48wWT4a4A=
X-Received: by 2002:a17:90b:440d:b0:3bb:f479:e261 with SMTP id
 98e67ed59e1d1-3bbf479e396mr18120432a91.3.1798709087834; 
 Thu, 31 Dec 2026 01:24:47 -0800 (PST)
Received: from dudu-Yaoshi16Pro.. ([2409:8900:24f:8bfd:d818:c579:a622:70e])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bcb190f8c1sm15813943a91.1.2026.12.31.01.24.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:24:47 -0800 (PST)
From: Hao Liu <superdudu1120@gmail.com>
To: ltp@lists.linux.it
Date: Thu, 31 Dec 2026 17:24:23 +0800
Message-ID: <20261231092423.3372735-1-superdudu1120@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Thu, 31 Dec 2026 14:08:57 +0100
Subject: [LTP] [PATCH] memcg_subgroup_charge: Fix MIN_CHARGED calculation
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Hao Liu <superdudu1120@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

PAGESIZES is in bytes, not pages, so 2 * (PAGESIZES - 1) only
subtracts 2 bytes instead of 2 pages.

On 6.1.76 (4K page, batch 64), this occasionally times out when usage
jumps by 128 pages (524288) while MIN_CHARGED expects 532478:

  TBROK: timed out on memory.usage_in_bytes 1048576 524288 532478

Fix it by subtracting PAGESIZE instead of 1.

Fixes: 882e78380cab ("memcg: Account for pages in the per-cpu cache")
Signed-off-by: Hao Liu <superdudu1120@gmail.com>
---
 .../controllers/memcg/functional/memcg_subgroup_charge.sh       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/testcases/kernel/controllers/memcg/functional/memcg_subgroup_charge.sh b/testcases/kernel/controllers/memcg/functional/memcg_subgroup_charge.sh
index 3b7311422..f11a66724 100755
--- a/testcases/kernel/controllers/memcg/functional/memcg_subgroup_charge.sh
+++ b/testcases/kernel/controllers/memcg/functional/memcg_subgroup_charge.sh
@@ -66,6 +66,6 @@ test3()
 
 # Allocate memory bigger than per-cpu kernel memory
 MEM_TO_ALLOC=$((PAGESIZES * 2))
-MIN_CHARGED=$((2 * (PAGESIZES - 1)))
+MIN_CHARGED=$((2 * (PAGESIZES - PAGESIZE)))
 
 tst_run
-- 
2.43.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
