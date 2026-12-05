Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85AA606A321
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtDs91bq
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 4933C3EA669
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 10:59:31 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 2564B3E6EA4
 for <ltp@lists.linux.it>; Sat,  5 Dec 2026 13:41:09 +0100 (CET)
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com
 [IPv6:2607:f8b0:4864:20::235])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 5D69A1A000BE
 for <ltp@lists.linux.it>; Sat,  5 Dec 2026 13:41:09 +0100 (CET)
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-57309bd40b1so801999b6e.3
 for <ltp@lists.linux.it>; Sat, 05 Dec 2026 04:41:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796474468; cv=none;
 d=google.com; s=arc-20260327;
 b=hJDxglNBMHLcjW6DtkAE9pviLu57g2LEojnxso8kKrppVXPqCZhdpXycD07I9h+r4m
 dH/61hX6lffaOA4pHZjyiVqVR2aPymy+4zWW9NlfeNQf+POkzmulHKmt1G/z2cuso1aa
 q/mxNWgiCXbGXimoNSRK2J/jU+Fw3serU4215NzNfi1tFxyR4XX18Yu3wB7ME8r95nBu
 WzXPq9FEY4ibN0ijtnBWk92RtB52/zpewO+B3xZXHFZ1Wli4//z+9Tp5NZLEb2qcmb+S
 GFLIHO4stnx6H5fhqgC4VSDWpsMKhHm+EG5rPv9TeOJBNemnA9ddtiQObQokjWU+CeKh
 T02w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=e8PdjfODR/y5YaY2umZjOgx3nFsMqcvzZVot8b9ccMo=;
 fh=jIKo1hFdWeW/af9jjkck5IdFVfFTrJOsbDYcSlwHmzw=;
 b=jqfJr6e3uKwpDL3r7QSYrol2njfQVOtwoHEN9W31A8mFDzrMXoWzt4GvEsu8wAHPg3
 xsUgBptAQj9sTVkIja8YqedxuE/Ixs9M+LkxqGKfaIa3eMmZUEWRzC4p8/gNS1scLDUC
 hvJYbSfT1bKkd4127Q/v2f6bmZlf0c507D5j59bfGVZdo/4MWaQHbNXpFi6KJaDtcMU+
 UqiqRyNMoFKZdaFg46sG+8iZetlsbmbiIvDj/bcPWosmfsGrszaSVF5yaHjicGbysDih
 EnV07a6IVTJ2Zt2twsRSuwHCKtgIUF64r8a+x56HWUlnsra9Nld2blxK5PGzrS21pQXw
 9P5w==; darn=lists.linux.it
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796474468; x=1797079268; darn=lists.linux.it;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=e8PdjfODR/y5YaY2umZjOgx3nFsMqcvzZVot8b9ccMo=;
 b=xtDs91bqndbGDHV4Y59pRp0HdPd/4HK9SXqklPuhD0UXnKhXZSrcVeMq57eG/qNvBu
 e4EyliTfWDNcT296JXciwq5n9cDCfZ92A9g5/Xx+FmAsZj1BsQUWoh0twwAQGuEDYQD9
 ufG9KYDzyC/dJ/F2wxK2QmTKmyCMmCdqGhvKNRJLh8fISOClk95cYR4MXWRv7Y3xIv/i
 upDl4OjDvPqSTUc+QSly7lRT1jZwO9TU68sl33o5ETrvmP1hKl1NsCcQxFeoUhpiAkLB
 SpMCHrznndyro6VON6dPc49H63tIRw8bcIDVA6XS0j/+MCokBq6lyZkMT1ykqiCA3CUT
 DiYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796474468; x=1797079268;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e8PdjfODR/y5YaY2umZjOgx3nFsMqcvzZVot8b9ccMo=;
 b=LpdneFGrkdnNNhw613pN9AYmuoUFUbN0mV1c4SwHrn4Jp7E5/naTb2+J8tc0ICFtFs
 KZm2Jupld3x06c++3FUoNrPeZAJZmQtLOvEF2ug3qZgqWJfFbEsmTkGRNZ6PGDPyUtT7
 y59WAF+ieGMhpoI7PNg6W8u3ikwpCGG96MPm/Aqt6vyhukvjyzDVipter4RKcPEGp7rP
 r1QuekhUglTgBNugIsvClDq7xplCdjBdaLg2F289xFofUcv2FWD6W/55w8C7IlfPVzFE
 oMsOPyRnkH2BIfGw1CH/F3aIn6v2ug+uNPqM5YkAVYj7naKahjfp8AimBEfbtJYvMCNX
 4EVg==
X-Gm-Message-State: APuU4Z/y7jK27FR5BnGiZDvxWd9H8pw0VbQQ6HBOqIXRxCH/bqqmHZ/G
 S8eEYiAWIYRO3jrldIjjTNQKMbU4nnWzL03CLHn4BDZeaily5GbMg7lS0ZKZZlsHBvh8KetZoa1
 OQ//jKyryr5G7cMDXbpDSc+YB/fY/oeARE8VR
X-Gm-Gg: AZFdTZeThtFOQ/PFwsgTPn5GqYUtJObMr83Ptg/81375Rwy6w9MPLMNYK31xdjc7Q71
 oFNJzCGGdo6xZBPJ9vYMR0Prh7BbC9atBr+QpvOUIBtNH9aRsEakmL3axjEvTgfLqxE4e4KuJ92
 Sy4EoabC+EB9h0OVJFG6+kxwhtdq7205PQCwgD096lzLwqohz5kwdh3neELKG0MuXDBgArNgHF8
 l+Mnadxp3WfGRkCKt2vSBfUXBNAU3Izc60AvylG7uhNld3IXws4Xqh0jBZb1InSWCQ+xv0kLkpJ
 M++zNM5tCoDWlKkr+XczRgB5K5jpGI0Q66EhsOaswY6jnb4aGY+o86AcVZzNTPa7MAeuiAnj05M
 HkvX22/YQwNXDqfm6HK8yP6xRH9qYjCIf3L+YjvKvJHMS2ZHGWNb3rbk5IrSjOzYIindo
X-Received: by 2002:a05:6808:67c6:b0:571:dd6a:378f with SMTP id
 5614622812f47-57f208644d2mr4632402b6e.62.1796474467982; Sat, 05 Dec 2026
 04:41:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Sat, 5 Dec 2026 04:41:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Sat, 5 Dec 2026 04:41:07 -0800
X-Gm-Features: Aa3M54raF4yBW5Dpt1ABr8k64y2q_aXqnbisGre0ZJro4CXBNjMhMhTk3YY91hw
Message-ID: <CAFsHQ-YnmhSOfUwoQxydsWcMnP8NmdSFEXXWc_g9VxdS3K48Vw@mail.gmail.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Sun, 06 Dec 2026 10:59:14 +0100
Subject: [LTP] [PATCH] mmap04: Account for implied read permission on RISC-V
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
 testcases/kernel/syscalls/mmap/mmap04.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/testcases/kernel/syscalls/mmap/mmap04.c
b/testcases/kernel/syscalls/mmap/mmap04.c
index 5b28180..c883b15 100644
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
2.53.0

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
