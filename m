Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2985F606A31F
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 22:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YX7VXOI4
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 88C393EB3A6
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 23:09:49 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id AA1A23EA660
 for <ltp@lists.linux.it>; Sun,  6 Dec 2026 23:09:34 +0100 (CET)
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 0718660068B
 for <ltp@lists.linux.it>; Sun,  6 Dec 2026 23:09:34 +0100 (CET)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-862b3a39d0dso1339905a34.3
 for <ltp@lists.linux.it>; Sun, 06 Dec 2026 14:09:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796594972; cv=none;
 d=google.com; s=arc-20260327;
 b=WLbqhXE87AY/9pg32FFPxKI2sXSF24lx18AFhMXrImyTHqEGv9ycIZsi12Z3zW4ZC2
 1ZkbkjPpUI5d/DBjivtzK6bQzmMhP8ygCMRIjyq5tMMiwW203uhCa2bgCCajCGInaH53
 wMMMfeckRb6TstIQtZPHg3qlHihdUMc4As7IJxWSxrRerK8IXUt+ouImZIuaxqbU/GM5
 l+imPFCGMLL8Z7MQZuGSDBo/QFnBnqYLm9pBr+fEQG1A6f3tF+iq0LNDSWKCe5J5S8RL
 60wckHJzoKk6GQaxJ/hAF7jVRNFrVEHEU/fATOk9zAhNKITqpyqpJxHUEgK/BLntm9EI
 Jjaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=t7mcdlZxeuTOG34PZ2wtp5PXJEf9l7PQlUzl1rqD+TA=;
 fh=jIKo1hFdWeW/af9jjkck5IdFVfFTrJOsbDYcSlwHmzw=;
 b=XZMQy2OFlxT7TFN4ZWlV9VBsYSjNChTCgYUKLQk1KMps9Jnm/n39akyMFwjcsk4fQ0
 4nFjl7lubw8iUI9jj7YVPmSrqDru7VdAIR9gBwgs51HUoQZ/IT/skA36dJDgTDIkQl4z
 nPkVJszpIkAWScZxQJGqyfDnsOR/zbvnBSmV2FS5Fa8ZUXy3dnZpd3MfTvZyerBztG5S
 23t+n+WNmCkMVEkGg56hwpaaqx506lo/2dcpVNTR4k9IizeLgo0WjBNFwa+3Yfqm03Aq
 PIv/CCtzucIjURsd4TtIKMiSHfwYd0rtFW+UzfT/JUxHqd1xJSqu4m7rSocNtBkf+Dr5
 qgFg==; darn=lists.linux.it
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796594972; x=1797199772; darn=lists.linux.it;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=t7mcdlZxeuTOG34PZ2wtp5PXJEf9l7PQlUzl1rqD+TA=;
 b=YX7VXOI4aesHrnmHKTWPk951zR+yygPAIPy2sjYcdShAMiXIpTIMHHkc4hTR0Ja5U+
 3h6E7fbY47YqPlKu7jfhqSWWvW+cDYcxqk15GT/sfyKBgC2IFDoqNZREvOO781Vtt5vz
 28rShaGp3NqStjdJ1BaUIn/GixHwrnuSQhYqIfl2HozIIbfdEJWTzPJiSKWbIPM8GlQa
 vPqRzU4SwtM6WWEilVoOgI4yjudV5vrOqAEe70IemuH5LZH73FmP4ldKgJ8sIniuBkkq
 IjNmBdmyNgB6ejsXvJqUBNZJFGToe4AgvJSiEX9G0H2ZRD3jg0/YwgB5t3aSYaNnWKQP
 x+VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796594972; x=1797199772;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t7mcdlZxeuTOG34PZ2wtp5PXJEf9l7PQlUzl1rqD+TA=;
 b=ybZkjw6Tk7TCI15RDDUx/W8uiyGpsCx4wRCF7W3jCuAKbP/1AQAxKparEPTGn75KnX
 X0JhhlWRQSpqemyGee/wWm3TSzuOq5tzI8TOx9r8PTXrUm0e3ZYmsiOaktrl3hi52t16
 GY/rRRwjEbZTqkV/cVgk85cjW8FVSlinU5lXFloCTTCcFSo9AGkJz/oF0EChxpffENVB
 VnnmH8qMVFjAAtkEvOYCWRgTxA3ZmrLa+GKntMnHnC+A/3iHFM2DzbTw7PoP9S5pekLY
 3I1jCGVYCFIDhxYcVuJvt2lGVU5kzRzczHf68DPRetUAHuNAxeIjjDoNImdyasbuW+mn
 jKjg==
X-Gm-Message-State: APuU4Z9YL6J0+gxM+uNEdpkEOP2gacZHxge8+Irj5cFFyxL60cJ8AEYA
 uUrVMcmGuktbK+xf8vDOo3IKOUUt4sGopoLQSoKCCo+1WoXtRXiFTDDbRVvz5uxMMYBGLuMHg4j
 V1RSD5ROMs7amiZzUQjRYqCAll3LYN73z8g==
X-Gm-Gg: AZFdTZeO4o9/tXlSNLd9O5LYv9H+wI5G5UpeUUJjYuD+gWvFWqutPtizGw9usK690Ze
 8qmqkcNN5utMq+LrNWuikyazSLr9980jScVXqHKHSGN7lCv5WqkqRj6RTTAI+F5hc5K0Essikvv
 6U8Wsho/NOu4weegvfb8knGPzl9B8Yc+bZAT0S+Kp+VbqhLB5zWFoFphBuPReI1EO/+g8Hgm+pB
 vDqaMf3zbZe9H0Lc8QT9VYn0O4dcYf5wE9O65m2p/kBCYqrsrEnXd/rJp9Wgf0oS7uwux0xT35k
 v7AbjdBc/eSUJ5ERZvDQsmnnMUhIv0MSOmSWEVARdKCJvBBQik8bgUeJ+bHcyUJXDDiaEuYuUWx
 RETASJLtpn3ey7udVQeE47oxVVcsFY72Ei3kfPCaFaSE7UTUQm699ZOPOvG5YnfE0+9MJ
X-Received: by 2002:a05:6808:178e:b0:4c4:28a5:1885 with SMTP id
 5614622812f47-57f203ed1ddmr7672832b6e.9.1796594972541; Sun, 06 Dec 2026
 14:09:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Sun, 6 Dec 2026 14:09:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Sun, 6 Dec 2026 15:09:05 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Sun, 6 Dec 2026 14:09:31 -0800
X-Gm-Features: Aa3M54pmbmPN3_dzKtWgmqrjMO5mv3a6tHMhhi_hKT3gxNxOjCFpM-oYvZZ4rKc
Message-ID: <CAFsHQ-Y9HriufdPoyGvj4kF7VcrHWP672xomBqzxMXwXcRnPag@mail.gmail.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
X-Content-Filtered-By: Mailman/MimeDel 2.1.29
Subject: [LTP] [PATCH v2] mmap04: Account for implied read permission on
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
v2: Resend the same diff as an inline patch to preserve whitespace.

 testcases/kernel/syscalls/mmap/mmap04.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
