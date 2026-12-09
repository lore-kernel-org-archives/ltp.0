Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE8D606A336
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 08:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=lijP0txd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PndZA7vW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796805681; h=to : date :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : content-type : content-transfer-encoding : sender : from;
 bh=FypezniECHEMCiQsirNZMWVdJFtckHwNuOcjy1+Lfco=;
 b=lijP0txd0ns0DLBoUJypPUecG6mhDdh3HUAvubmKiJAidIGmHGULTbCp3sDOU2hu0l+Ll
 Yft7H55XqgrEyhCxETZEoB0lha0aNLm/ZPg8ZwbYQbkLh0cGwgnGg6UbYs6jrtOQ+LEWjym
 HZ8wixsOcY/5zBG2FFo86+Fvfu3KD5k=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6E2723CFCF0
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 09:41:21 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 0E6A23C025A
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 09:40:56 +0100 (CET)
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 7378260077C
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 09:40:55 +0100 (CET)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so592516f8f.2
 for <ltp@lists.linux.it>; Wed, 09 Dec 2026 00:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796805655; x=1797410455; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uAiY8HL4NMY0AbXNwZjHF9J513JrXPUcCaKxdExaps0=;
 b=PndZA7vWQQrv4xEcPLL2a5yR8en+vnyllIqCWQLXJLzGtterxOFUHunA3I4pN0hJOt
 uLhYMqHV0t/5bP1ruW0IWNtIZJ9+NTmLwS6GNF3TKFS7FfRVnf9OW+FTNwwkNJk2730M
 g/GbPv0rtBUqckgsf/VfiaRB1mv1RCTDkV94gJG4FNeN/9tUv+PrhzQ2CkHJzUVFZIZQ
 NcB6olKiYTAAYdUehg3pLOIBRs+WURGfNetLjBdFVhojBLReQABHQD3DnOCWyM25OwF3
 PMtpk5zfuTPYUxPhDwBM2T56jJCFTWKYAvqaxdB4rxasbhycdkxp/rP9/1cgR1UgZscj
 V3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796805655; x=1797410455;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uAiY8HL4NMY0AbXNwZjHF9J513JrXPUcCaKxdExaps0=;
 b=iMlp6ZtN5wafnPHkvDzx+EffrRFWty/xTbMb9rmbg6YQFX6YtGNMKp1M2tTMbP+Pi3
 XWIV+DjyKoxlujK9EIpEyHsXsnk1nQMLUFIFN9fcnTpRg98dK9NchUIdlb/lf+RRA937
 nXv4XvyhXZC2iDM6YAAJ2AURHx4jkgwaEU+/NFGQ63emi6nDZiIJAF7wPuOlWaUFmZ21
 hLZmdaXGGjoczLWbWZO42sRgvH58jlc0coO17aVFtjPcB7QveZ5ybDgG6upoPTSCtOxW
 ITnE4LdkJc96OCI/lJgdyA6+TGoGvQQZj8r6CkSmtamk7r7VivLM4knN73+DesXclyUS
 V9uQ==
X-Gm-Message-State: AB4q+uHDLHdDdw8YE/UyTUxCso77v/50jXsp0kEHq84/Q+8126FT+R9f
 TEHqKpDgDWXDNvy22mvf0hMWciWcKPaye6tlJiybJ5ApXPjiYejYZ09p0AI2DEW1mA5WAlya3HY
 EJH0R+SM=
X-Gm-Gg: AZFdTZdLiGMaS5wmNZe15yExdcLrmpLy2onDYXZbGEmc4wZ8Q2GRItk3qsnZzLptuQ0
 +cv9VhBTwrec3eguZ1DZDgDVZXHsyCFrhwHZrrc/3IOoZSQmILbgtkZmaRuaKS0XhL9C0gHRe5+
 euXf7yf62Y66kzdOAH2xIuDt7XHzqezvQGXel3nRkXIt/aJVYpiF3HdjLj9OJm0X1qljEQwEo4t
 pge6M7HPQEBHKDTp8JP/LuePP/7IhypV/avIrFEQ4UZ+vHi2TOuLAHhmV5wVUTDpT4Rn1K6aDq1
 kcj7jSl6fV46KGvnnat1Hp147zU+Kd5mr5nChnxSOJjDAeeqnb13pUYwp1XvlLhF1E8eG7X/NBK
 MTQhQ3cKxlCeH2VdvqYJI34jlCjieUEJCESYu861nJT+JruOFLK+2gU/WZOaRQv29+Ajti1qD0J
 URFIQ/vbyFOWkxA9XlOpANA0byDenKIf0pdu/xpa312CV2e+/BMVoFFVSNxpN1M61ExTwo8iclE
 SWF6d8H/utRc/LIBvz9bTfKrPwIXkSZbxrAwOQVrAxD19USt7So1CCQhpM2dSW9aRRezIK6JpNz
 vnjqG9pkCyMkXnAJ+1tMb3qcN2/r
X-Received: by 2002:a05:6000:298d:10b0:4d0:6857:b96a with SMTP id
 ffacd0b85a97d-4e047fecc57mr2610646f8f.16.1796805654684; 
 Wed, 09 Dec 2026 00:40:54 -0800 (PST)
Received: from localhost ([176.114.240.8]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be63ddsm3817264f8f.19.2026.12.09.00.40.54
 for <ltp@lists.linux.it>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 00:40:54 -0800 (PST)
To: ltp@lists.linux.it
Date: Wed,  9 Dec 2026 09:40:52 +0100
Message-ID: <20261209084053.376873-1-avinesh.kumar@suse.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH] process_madvise01: Flush child's CPU before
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
From: Avinesh Kumar via ltp <ltp@lists.linux.it>
Reply-To: Avinesh Kumar <avinesh.kumar@suse.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

From: Avinesh Kumar <avinesh.kumar@suse.com>

The child allocates memory and the parent reclaims it with
process_madvise(MADV_PAGEOUT). Sometimes nothing is swapped out and the
test fails with:

  TFAIL: Most of the memory has been swapped out: 0kB out of 1024kB

When a process touches new memory, the kernel does not add the pages to
the LRU lists right away. Each CPU first keeps them in a small per-CPU
list and moves them to the LRU later, when that list is full or flushed.
MADV_PAGEOUT only reclaims pages that are on the LRU and silently skips
the others. Before it starts, it flushes this list, but only the one of
the CPU the caller is running on.

So if the parent runs on a different CPU than the one where the child
touched its memory, the child's pages can still be waiting in the other
CPU's list. They are skipped and nothing is swapped. process_madvise()
still returns the full length, because it counts the bytes it looked
at, not the bytes it reclaimed.

The per-CPU list holds 31 entries and is flushed by itself when it gets
full. With 4 KB pages the 1 MB mapping is 256 pages, so the list is
flushed many times and only the last few pages stay in it. With 64 KB
pages it is only 16 pages, so the list is much less likely to get full
and all of them can stay in it.

The test only checks that swap usage went up. It passes if some pages
are reclaimed and fails only if all of them are skipped. This was seen
sporadically on ppc64le with 64 KB pages, and it can be reproduced on
x86_64 by reducing MEM_CHILD to 64 kB.

Call madvise(MADV_COLD) in the child after touching the memory. It
flushes the list of the CPU the child is running on, so the pages are
on the LRU before the parent asks to reclaim them.

Signed-off-by: Avinesh Kumar <avinesh.kumar@suse.com>
---
 .../kernel/syscalls/process_madvise/process_madvise01.c   | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/testcases/kernel/syscalls/process_madvise/process_madvise01.c b/testcases/kernel/syscalls/process_madvise/process_madvise01.c
index 14ab1d8332b7..0e960eb2360f 100644
--- a/testcases/kernel/syscalls/process_madvise/process_madvise01.c
+++ b/testcases/kernel/syscalls/process_madvise/process_madvise01.c
@@ -43,6 +43,14 @@ static void child_alloc(void)
 
 	memset(*data_ptr, 'a', MEM_CHILD);
 
+	/*
+	 * Freshly touched folios wait in this CPU's lru_add batch and are not
+	 * on the LRU yet, so process_madvise() skips them. Its own
+	 * lru_add_drain() only flushes the caller's CPU, hence drain ours.
+	 */
+	if (madvise(*data_ptr, MEM_CHILD, MADV_COLD))
+		tst_brk(TBROK | TERRNO, "madvise(MADV_COLD) failed");
+
 	memset(&map_before, 0, sizeof(struct addr_mapping));
 	read_address_mapping((unsigned long)*data_ptr, &map_before);
 
-- 
2.56.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
