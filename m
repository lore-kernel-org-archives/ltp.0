Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7C4606A683
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=dUAFrugq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fVKu5XJ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797960548; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=/jES/eWtGLQDSFWkfl1YL+FAeRl37awSL3kUtiivOjA=;
 b=dUAFrugq62Oc/nZNa3CoGFlsojcp6djpbixYZq6DfmGfHxM9IXh+OvSNrWiVzg7EHaAg5
 N/4AgNKCaARYO4dW85jUXCUO9UZ8SY7ywQMo7z/fOrclYjlwhWpSZXBRwZTfix0PNjURVRE
 vxAV88z1r0Oehp5MixDIqk7SPB6VaKc=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 05F3C3EC6FA
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:29:08 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 2CBE53EAB24
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:43 +0100 (CET)
Received: from mail-dy1-x1345.google.com (mail-dy1-x1345.google.com
 [IPv6:2607:f8b0:4864:20::1345])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id BF82C600841
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:42 +0100 (CET)
Received: by mail-dy1-x1345.google.com with SMTP id
 5a478bee46e88-383ec96a7deso1365571eec.1
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 04:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797943241; x=1798548041; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VQ+DxOFk4su3zXrHsMCo0tIWZZuEAZf9xAu2G1PdU+I=;
 b=fVKu5XJ6zovpIj+xxZLkas9pR3TriQ0MmBX3hPEirniPwuWzUNRDSE+3cl1n4xugZ6
 5lzO1ayF2yUK7K/g0PwZHU/vgYY6CaSoVfOd8ZS7vK6y1PIULqJJZGWJdwbPKlzCaXer
 3eVw5A/+Oopy7T1LBZInB3/oV2ngCERObeYyzouBMeohjokpQmGVKYHal6nSaOqLWHBS
 ppqF0k2FV3sgzFvySPmjuyz+rWRjsubIZjl6qhiuJDvZlS2qU9w2VPv50hnIIrM4NWi3
 xk+Qae7WThAVv+iCZLji05nMOleq/DyG2uUU6pwqb1+WONXNo65Iz2DD1zfo6bEc+6Du
 0mRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943241; x=1798548041;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VQ+DxOFk4su3zXrHsMCo0tIWZZuEAZf9xAu2G1PdU+I=;
 b=dHjpU0PSNQ5uaLOYEEl0SWTMPquRaXNJrFmBgjLtiDIULp7gZkv5nFmIN2Y9THSnyM
 eOyBgtjYTce3AvFAKl7b3nWQJtSKHs9s3I81pW3SmVX68LJAhnVO3zdZ3FBz65Exj7mr
 FmtJUrpTYwxGzjBc0OpA5Enu7nYZjB6r9TjUbN8tg7FBsrFsn4c25aH203qq05UBbdDq
 TtweHZymy91zHWWc3aKbkFjEvFgaE+de7171QNP8bz/ywmI4KbQyTFOXJT993FHdQNmM
 6VMdcnRwwXmz7VfptW2cpo4GqVeMYbBbHBZnU5ft7UAmdzSTuD5EwO/tR0VnPYuWrbyd
 ALCg==
X-Gm-Message-State: AB4q+uEYIDecDizqvxSoCg2ZF8gJkn+2IHTDHQFPT6Cupo58r/iaBLec
 ZHywnWVCUJLRvpivYXh++VXUeHZ1HGXujssHpmIjM6AWKlwknOyH5iDduPD2Zmnm6KqpI77MHE8
 7vE6duo8MBrxv3+Yt/38JwAsEOjI9JQJyK17V7gNFVZNtLH6VpjC8A8zq+vNSC2b1igV8A3XwtI
 DlADZLQMpITJjBc/15UzRgsj37Hf7A7INsa1Grm3t6Wh/NpDtADikOh5Kd5g==
X-Received: from dlbro5.prod.google.com ([2002:a05:7022:1585:b0:1be:ce81:9dea])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:434b:b0:389:f0ff:7dab with SMTP id
 5a478bee46e88-38b181e9f53mr2672657eec.1.1797943240681; 
 Tue, 22 Dec 2026 04:40:40 -0800 (PST)
Date: Tue, 22 Dec 2026 12:40:33 +0000
In-Reply-To: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222124034.2611080-8-kaleshsingh@google.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:17 +0100
Subject: [LTP] [PATCH 7/8] mlock201: Use MAP_PRIVATE with MADV_NOHUGEPAGE
 for per-page mincore()
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Kalesh Singh via ltp <ltp@lists.linux.it>
Reply-To: Kalesh Singh <kaleshsingh@google.com>
Cc: Kelvin Zhang <zhangkelvin@google.com>, Wake Liu <wakel@google.com>,
 Kalesh Singh <kaleshsingh@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

mlock201 maps a single-process MAP_SHARED | MAP_ANONYMOUS region and
verifies exact per-page residency with mincore(). On systems with shmem
mTHP enabled (shmem_enabled=always or within_size), faulting one page
allocates a multi-page shmem folio that madvise(..., MADV_NOHUGEPAGE)
does not suppress, causing mincore() to report neighboring pages as
resident. The same inflation occurs when shmem allocates backing folios
at a larger kernel PAGE_SIZE than userspace pages.

Switch the mapping to MAP_PRIVATE | MAP_ANONYMOUS and call
madvise(..., MADV_NOHUGEPAGE), ignoring EINVAL and ENOSYS when THP or
madvise() is unavailable, so faults stay at single-page granularity and
exact mincore() expectations hold.

Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
 testcases/kernel/syscalls/mlock2/mlock201.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/testcases/kernel/syscalls/mlock2/mlock201.c b/testcases/kernel/syscalls/mlock2/mlock201.c
index b0e5f12b7..519ba8afc 100644
--- a/testcases/kernel/syscalls/mlock2/mlock201.c
+++ b/testcases/kernel/syscalls/mlock2/mlock201.c
@@ -25,6 +25,7 @@
 #include "tst_test.h"
 #include "lapi/syscalls.h"
 #include "lapi/mlock2.h"
+#include "lapi/mmap.h"
 
 #define PAGES	8
 #define HPAGES	(PAGES / 2)
@@ -93,7 +94,16 @@ static void verify_mlock2(unsigned int n)
 	char *addr;
 
 	addr = SAFE_MMAP(NULL, PAGES * pgsz, PROT_WRITE,
-			 MAP_SHARED | MAP_ANONYMOUS, 0, 0);
+			 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+
+	/*
+	 * Prevent multi-page anonymous THP/mTHP faults from populating
+	 * neighboring pages and inflating mincore() resident counts.
+	 * Ignore EINVAL/ENOSYS when THP or madvise() is unavailable.
+	 */
+	if (madvise(addr, PAGES * pgsz, MADV_NOHUGEPAGE) &&
+	    errno != EINVAL && errno != ENOSYS)
+		tst_brk(TBROK | TERRNO, "madvise(MADV_NOHUGEPAGE) failed");
 
 	if (tc->populate_pages)
 		memset(addr, 0, tc->populate_pages * pgsz);
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
