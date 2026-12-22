Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C417606A336
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=bY8bN6Rc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DPCVrtPK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797960453; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=V+cY/QlZHJYWsx5gCiGLFo9/e7gqWwDsPwgVXbwTdbw=;
 b=bY8bN6RcLYMsGHKi1d8OREO8PWGA5y3DQZAp/dn3j7uIm31qc7/Z257hYVP7KjbYpwMGv
 2THFmcP46rrhvCT7RmY9gyKKGC0RWw7mnhwnDe5w/9bxnD+fsc++C///ricNDUYzpbQqeQo
 PWWOfiXM5o7pHVfrWLf6XVuUHFOA1ew=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id C44973EC6FB
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:27:33 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id DF9B63E6081
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:40 +0100 (CET)
Received: from mail-dl1-x1245.google.com (mail-dl1-x1245.google.com
 [IPv6:2607:f8b0:4864:20::1245])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 99F20600728
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:39 +0100 (CET)
Received: by mail-dl1-x1245.google.com with SMTP id
 a92af1059eb24-1b5fdc87a66so1532834c88.1
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 04:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797943238; x=1798548038; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BXMjQxpM/3FAahBDf01wnMU4B4j0nignCNNSmaoV4d8=;
 b=DPCVrtPKpWxV/Sj2lsbv+6goWdUW/4eEmvqxRDZem3l6VY+xYKOu9b7f2/v5qAzsEH
 ibKo5Mf2+ZpbH7FYyEoc/ckzYnBcGoq29oBZaW1mO/MHgN5OK/06KEI4KVxo62AuLwZi
 cN3s1G1A+R8v1KmOseEjZFtpOC6dpDwAysf7BryMGAW1eisMyCiVjQxw8IYUilyYhI/y
 gzXLmk47RuC9Rg9tb1mszAvRhuyjkcN3v2gGT2wgGNoKCst6FkuyRcszXkPP+KRUGEK1
 Yvou66EqoDFcVRepc0ipIXd5wLTUdxMGnBf/IV9SdHn2nYdPx8te065wzLuQty3jTIQb
 yMsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943238; x=1798548038;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BXMjQxpM/3FAahBDf01wnMU4B4j0nignCNNSmaoV4d8=;
 b=Y3PPiD0ruIHgXPnmIDrf8KrTTn2wwUlz+IYRqCu5bPCxFfi+k/Km4VenNULBz45Hga
 vFAAwoO5aWiFvWCRsFezm1AkfYDorjp/ZeC3a+znil7I+EJyhJEKMPu+mfm35GEGw1HR
 1J2CJxaHXZRGOYRZN1Gdvff+DLDU+w7+UoZT0DGj9HjQPlO1TNNO0tbX0anx1s+Ax6gF
 CGqHKZo0r661ugjvGyL3xrRBTa/UwKiFx3nTsPbjvM8JamKrey+8PYC/Y7Qtn71L2OOp
 oRAQzHmJBu6GQzijlcC2eQP+VCb7DMNGEFWDtMQL018DD1UuqB5ZTjQUWsTDQ2SXXTCH
 nS/A==
X-Gm-Message-State: AB4q+uGu27YL2/JhruPpRt2SQ0zyoy9KaCKuquGrCINIv0X3RlIyX1ol
 4O9je3yd24UlV7gtFrXBLZvxh3LUV0aMxeKMC74+j3CZNGQ5viOTzla2Ee63FODlBz/eCmgk/RN
 bMleytQwILJKibiLUXzcmMQkkHcSivqozbXFMrNPb193xYZ/zoJD47iHGRjKS+AcIHadBDOHGEf
 +xKCQ7XpPL6RbArsXAFHLAulFSXv/WqX0Y29UgfqPRRfo70dr4qWfYevjd1Q==
X-Received: from dlgp4-n1.prod.google.com
 ([2002:a05:7022:b144:10b0:1b3:a015:cfb2])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:8147:20b0:1b5:a9e0:7f with SMTP id
 a92af1059eb24-1c9b741404amr1650264c88.6.1797943237551; 
 Tue, 22 Dec 2026 04:40:37 -0800 (PST)
Date: Tue, 22 Dec 2026 12:40:29 +0000
In-Reply-To: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222124034.2611080-4-kaleshsingh@google.com>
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
Subject: [LTP] [PATCH 3/8] splice06: Use tst_kernel_page_size() for minimum
 pipe-max-size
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

Linux pipes allocate buffers of one kernel PAGE_SIZE each, so
/proc/sys/fs/pipe-max-size rounds written values up to at least one
kernel page. Because splice06 sets pipe_max_test_size from
getpagesize(), running 4K userspace on a 16K kernel writes 4096, reads
back 16384, and fails.

Set pipe_max_test_size from tst_kernel_page_size() instead so both the
initial and tested pipe-max-size values match the kernel page size.

Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
 testcases/kernel/syscalls/splice/splice06.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/testcases/kernel/syscalls/splice/splice06.c b/testcases/kernel/syscalls/splice/splice06.c
index bbf065d84..c0072e78c 100644
--- a/testcases/kernel/syscalls/splice/splice06.c
+++ b/testcases/kernel/syscalls/splice/splice06.c
@@ -205,7 +205,7 @@ static void splice_test(void)
 
 static void setup(void)
 {
-	pipe_max_test_size = getpagesize();
+	pipe_max_test_size = tst_kernel_page_size();
 	file_write_str(PATH_KERN_DOMAINNAME, DOMAIN_INIT_NAME);
 	file_write_num(PATH_FS_PIPE_MAX_SIZE, 2 * pipe_max_test_size);
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
