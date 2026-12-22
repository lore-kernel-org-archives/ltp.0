Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8A2606A339
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=hqR2QuzW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fXl98I+W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797960529; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=UYlbxRS/Abfjo4Sp1UU0qdIjHN3nKQN3jvSCb0O1Cdo=;
 b=hqR2QuzWVweEtewsfMX81VQOQcELcG8Zvz79WVLnVpaGEhPmhgWOY380VUkcYD30nveKy
 7GPs3s2pVRdKss0cMyv/BGWC277OgDKa0tcB4KIN0jTqaquZ4Piob8sXKKJicFajePrqYYt
 7haVmrLgKad7MF/UQwxZIuVRFADG3V0=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 4BA5D3EC6FD
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:28:49 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 05CC03E6081
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:43 +0100 (CET)
Received: from mail-dy1-x1347.google.com (mail-dy1-x1347.google.com
 [IPv6:2607:f8b0:4864:20::1347])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 8D434600282
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:43 +0100 (CET)
Received: by mail-dy1-x1347.google.com with SMTP id
 5a478bee46e88-38abcd4209eso1194369eec.0
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 04:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797943242; x=1798548042; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=H06RvIc+E/QI0sltvJ3gnwnXMFY8hC0Mn4p2BQS8Ck4=;
 b=fXl98I+W5Q+Jm6NhgnU1lr3UvzXXjo5S3HPPf7+edWbLHPWlBmFt0BfcyKnio8fDPx
 CZ/AE+PK4WWq8HREs8IUPhHRNMxzDT3AWvsiNdXW6vQuNmuW4D58/dVuOHWAYJlKhsHq
 Ayy5GoLRC5rYDVkmRPh1LqODtwRG3M8zfSkwxjbPWiQE5kPR7dZv9Y/6iXW6KfwjaOcg
 TlBtejJg0yQsaazq8+PtPbBx8E48zABM3Kf31CdojzF9ooJg4r0xJjJVJa94pXrJMGaO
 /UEClIjbeAl8pNS6S2wU4ubvI0aVT1191PHPJyRqS0v/j+8d6xkXg4Nlt1qJnETzAtTt
 SxIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943242; x=1798548042;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H06RvIc+E/QI0sltvJ3gnwnXMFY8hC0Mn4p2BQS8Ck4=;
 b=Hk7Shi9cgiq0x+ON8d1+Qk0dILDSYWuPh6+Uh4Vr+gvP+XZfULW6CKq4AX8Oh8lTca
 jLr3A2pkqBanKOsU0m29DG2yyWF7LTMbLK6Y1L8B7/nrrssxTjfTtXsifV8JSSCG+Pdp
 PsNKYeX4ETgUkX7mRZ5sHn1UqmF4bK2x8FlGLz0mxWHMz01dqcEf+XLO/aYU657/a5W5
 99ysG5wrePqKmNVSQdR4Fg1Tt5hW0lD6/dBPf9+veXXT3hi5/0fA2kxX3ZuzzRJanF0r
 LfCX4VGqf92fLnetCZiMZ1cOwpOsmZoZjDWW24P+bz1Yu75J8iCVuVgx+WExC46nkMED
 Mc4Q==
X-Gm-Message-State: AB4q+uFClKKK6RVnlR9GFt4dP8CONDazVnRv5a0gZXZQKXPsXsJXpx/V
 TOmIYyuJo7Fh81+iWFBUJbm+z7ItlrbA1zYVOrvkm2iixPLrAHllwNxaq4Bw5PG6NWILzuT2CCH
 BwtHZ7FmSKBE8ynOPm19fzKDDFkr/B1/Wz+o76nbmU/3GPL803pgjNJnIOdlKW3FnItslpg9073
 FWK5ZPINjrCpsl8+AMH8/bMzM6/+iYRspY26sho1crqsAoF8eH/z2d+tK6kQ==
X-Received: from dyei13.prod.google.com ([2002:a05:7300:320d:b0:383:7f56:6996])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6ca8:b0:38a:5954:46c0 with SMTP id
 5a478bee46e88-38b2787c109mr2461163eec.8.1797943241418; 
 Tue, 22 Dec 2026 04:40:41 -0800 (PST)
Date: Tue, 22 Dec 2026 12:40:34 +0000
In-Reply-To: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222124034.2611080-9-kaleshsingh@google.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:17 +0100
Subject: [LTP] [PATCH 8/8] swapon04: Account for tst_kernel_page_size() in
 swap header limit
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

swapon() with SWAP_FLAG_DISCARD skips swap slot 0 (one kernel
PAGE_SIZE) to preserve the swap header, but swapon04 computes
alloc_units and min_discard_blocks from max(getpagesize(), st_blksize).
When kernel PAGE_SIZE exceeds both getpagesize() and st_blksize, the
preserved swap header leaves fewer discarded blocks than
min_discard_blocks expects.

Take the maximum of getpagesize(), tst_kernel_page_size(), and
st_blksize when computing alloc_units so the expected discard floor
accounts for both a larger kernel swap header and a larger userspace
page size.

Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
 testcases/kernel/syscalls/swapon/swapon04.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/testcases/kernel/syscalls/swapon/swapon04.c b/testcases/kernel/syscalls/swapon/swapon04.c
index e0b81b89d..a5c1e8034 100644
--- a/testcases/kernel/syscalls/swapon/swapon04.c
+++ b/testcases/kernel/syscalls/swapon/swapon04.c
@@ -121,7 +121,7 @@ static void setup(void)
 {
 	char discard_path[PATH_MAX];
 	unsigned long discard_max_bytes = 0;
-	size_t page_size, blk_size, alloc_units;
+	size_t page_size, kpage_size, blk_size, alloc_units;
 	struct stat st;
 	int fd;
 
@@ -159,6 +159,9 @@ static void setup(void)
 	SAFE_STAT(BACKING_FILE, &st);
 
 	page_size = getpagesize();
+	kpage_size = tst_kernel_page_size();
+	if (kpage_size > page_size)
+		page_size = kpage_size;
 	blk_size = st.st_blksize;
 	alloc_units = page_size > blk_size ? page_size : blk_size;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
