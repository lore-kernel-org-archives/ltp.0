Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0697B606A31F
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 22:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ot/nD6n8
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 878AF3EA6F4
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 23:13:26 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 0614C3E6DDA
 for <ltp@lists.linux.it>; Sun,  6 Dec 2026 23:13:11 +0100 (CET)
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 4328D200056
 for <ltp@lists.linux.it>; Sun,  6 Dec 2026 23:13:11 +0100 (CET)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4b8587b395aso1662430fac.3
 for <ltp@lists.linux.it>; Sun, 06 Dec 2026 14:13:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796595190; cv=none;
 d=google.com; s=arc-20260327;
 b=QS2o4A3QlNuPE8k2Cop4RErdvchmvOz89v7/s2wO7lmIsKrSK2dxWCt7Qv+W892rWO
 pfFRCa30PQ0cmCLPF3nbYYMROcJU+iDVgRu1BY4WmGZ/NORm5bNnfNrUHN1jyJICMtF4
 OuNE5qH6sZf0tikDGgM7bgpcirOe03XV1+/gxeeOLp66lThabryqrgWfxVEkT81LwASW
 lUmKWrc0AcGZuR9615MUX5LWFsZfdf22nR4ZTZ59ak34uMRJOZFF9YQwpoCHYfLkx9x8
 Y9kvIakF2ahtWp5i2OjzNoNcrk0LYn83+SK1x2jM6PPkBfFGtK6fAUv2KCVzd+Q0Ubku
 pXxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=l3WA2c2kXemuiWLkRP4Pr1TsJOlHIbOZon4FZ7qM6Xg=;
 fh=jIKo1hFdWeW/af9jjkck5IdFVfFTrJOsbDYcSlwHmzw=;
 b=jOXjBRtg2CqCkNffAvVON86nwL+7HoZkRe1aj2W9KAwb8HNYoU3+AqtTJ2ZjXsu4LC
 TXBqXNkHnQ/uQT/krUjyZIqfXh7FIC5ufzvKDamS4EEDRW427lC5Ubw04qvXivNpfFsL
 RyElbzg/tGuLjGYxjBWo2tUBpFGGVjDDonuhOihN4EPEopnY7qQWD5r0rgL5751r1tDS
 3XTt7Ao1LaXcY9N0j2UVwXP+mWzuPjkWQqZIIgd4koULBMsJ5LHy4pg/NanDt7xvnwMy
 MBRHwYHfAA+x8ZQ7VxVFNvZUIOhnYGQV/sKqC+lG2wdNNppCIGk8MYzU7NZgOKJsVeCA
 em+w==; darn=lists.linux.it
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796595190; x=1797199990; darn=lists.linux.it;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=l3WA2c2kXemuiWLkRP4Pr1TsJOlHIbOZon4FZ7qM6Xg=;
 b=Ot/nD6n84YisjOr8LBalveinM2F85PpzHHC+/+nahZRRyajCulsBb5OpV39pBksFS8
 AFpzTz68Aax38DGmX01XQCjquUELWVLvQZLUtIIjsmyKJ49RxY5IdiMY7aphlkFbY23A
 QV+sRGaIzjlBwb27RFZwQWpz8hP7yKPF786kY8JUxxzrILFwQod2H0V5oBUPsBGtSs2E
 0kHQuY2y9V9HAYEvZdo32fJq1KM28ZONblCdJUd6ZhHUqO0xnUzpTSYIgZGtEueaXqxL
 uE6OLJ4hBI9zVB+I8jyiv7Cv5N44k7ttqByHkpIp/iWikN+uPVmhA3sibr29DGsLje9m
 Ao5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796595190; x=1797199990;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l3WA2c2kXemuiWLkRP4Pr1TsJOlHIbOZon4FZ7qM6Xg=;
 b=IzzajKFDwRpERfhOCCkXhmSmIFKHG9DLj/+iPmwU25Nw5PDEGGZTseIP2h9+ixb7Wq
 OnanZ9egPXEwlpmDVDzIqJ/LH7sqQmW+xZqS59fJkdSwPnFxynERutw9oDTvjbW4UgaY
 FhPyhq2tfPVuZUQ6jB3qX5RxVBLsC9LdemlIx4YdPPKnoPDccPr9HRvGi+uptB/PdJw7
 VT3NEfuT0GrQ4CkHKhoapLWcyABwq/g+QvNMDOs6FcwBotbmtQSYwRb/4KLct8SeZnja
 R/OugK2p008F7ylodRYr6QLb+ijWDwBZF550vt1ttJMoMSm7MeTi7p6c4H06kw4yTjVQ
 nItA==
X-Gm-Message-State: AB4q+uG1ZW9f3YMhmDn7G3bQ0stBcmGWCLKHNzrujivVGF/MN5OrIIQv
 4ca0jZw4e4b9WBif/A43+CQTZw/3CTbMu6G0Gw5VApPxPFQWHmNOpzDRdYyasdfa4tbB6pS05bS
 a9THgeb+CXF0vNRWng2Vw53+7RE4+MGbfpA==
X-Gm-Gg: AZFdTZdMeT+8WNC8MKB1OfyniHBbtO/zUl82jTjdbKW8r0i+cUzLhlTm/aPmLRxD0Ef
 2tUG635r4dOIww+mvwEnCXAXHypAsPkHxBxsnm5VDO/nNsnnYOzJMP8IdLmY/KzXKK326Sz5crs
 hvGmFttNhMEYhAqfaqBJMPxcn79zUcIQAVfv2hFmUgC0t9pL5Yxa7Am8po2WwLfC3JIA8Lr++dC
 65QFYnTmYgTpUhYtsXBb0WXDhBeFyvt+DDSSOY7v4INPSaYDU9kncOF9qEAnQ1htNTcUTeeW5uT
 NR0FoPHMPPbYDR8G71EKK+KOgMBpWNsI0UpSnPl8uH82exXFqB9VyI01T/nh9a0001M/SeDg3e8
 KfdXwMmZ/NTUmdWfVK8BRZxZBoXQNL0A/qucYtFv8F1WYxqQxrQ/l0/3+Emy3DqmiiDga
X-Received: by 2002:a05:6870:1794:b0:48f:e3d4:d45e with SMTP id
 586e51a60fabf-4e3d85a32bdmr6928825fac.61.1796595189962; Sun, 06 Dec 2026
 14:13:09 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Sun, 6 Dec 2026 14:13:08 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Sun, 6 Dec 2026 14:13:08 -0800
X-Gm-Features: Aa3M54rMQzfNXyxrhXCf-tGrDVh5aE00Ou7XQj4oYWW1Rnvybf_YXY5NV-cvasw
Message-ID: <CAFsHQ-bP9+2XUucBwREyK8siJqAc=6yVNO_0hxj2C=58gPBeCQ@mail.gmail.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v3] mmap04: Account for implied read permission on
 RISC-V
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Since Linux 7.0, ordinary writable mappings on RISC-V include VM_READ.
This changes the read bit in /proc/self/maps for PROT_WRITE and
PROT_WRITE | PROT_EXEC, for both private and shared mappings.

Set the expected read bit for writable mappings on RISC-V kernels from
7.0 onward. Keep the requested mmap protections and compare all four
permission characters, including on kernels with the older behavior.

On riscv64 under QEMU, all 14 cases pass on Linux 6.12.117 and
7.0.13. Before this change, four failed on 7.0.13. All 14 also pass
on x86_64 Linux 7.0.0.

Codex assisted with the change and its verification.

Fixes: #1320
Link: https://git.kernel.org/linus/6c7559f22b6f
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
v3: Resend as a plain-text unified diff. The v2 list archive omitted
the patch, and v1 had a wrapped diff header. The code is unchanged.

 testcases/kernel/syscalls/mmap/mmap04.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/testcases/kernel/syscalls/mmap/mmap04.c
+++ b/testcases/kernel/syscalls/mmap/mmap04.c
@@ -21,7 +21,7 @@ static char *addr2;
 static struct tcase {
 	int prot;
 	int flags;
-	char *exp_perms;
+	char exp_perms[5];
 } tcases[] = {
 	{PROT_NONE, MAP_ANONYMOUS | MAP_PRIVATE, "---p"},
 	{PROT_NONE, MAP_ANONYMOUS | MAP_SHARED, "---s"},
@@ -47,6 +47,12 @@ static void run(unsigned int i)
 	unsigned int pagesize;
 	int flag;

+#ifdef __riscv
+	/* Since Linux 7.0, RISC-V sets VM_READ for writable mappings. */
+	if ((tc->prot & PROT_WRITE) && tst_kvercmp(7, 0, 0) >= 0)
+		tc->exp_perms[0] = 'r';
+#endif
+
 	pagesize = SAFE_SYSCONF(_SC_PAGESIZE);

 	/* To avoid new mapping getting merged with existing mappings, we first

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
