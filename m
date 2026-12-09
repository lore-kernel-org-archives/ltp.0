Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841CD606A31A
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 21:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbmGFhLn
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 87FEE3E52E8
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 22:46:52 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 0B0B33CBDC4
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 22:46:37 +0100 (CET)
Received: from mail-qk2-x02.google.com (mail-qk2-x02.google.com
 [IPv6:2607:f8b0:4864:34::2])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id BDDB5200322
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 22:46:36 +0100 (CET)
Received: by mail-qk2-x02.google.com with SMTP id
 d75a77b69052e-55b9d2bdd88so6070961cf.0
 for <ltp@lists.linux.it>; Wed, 09 Dec 2026 13:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796852795; x=1797457595; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h3N5xAwHj8dImrSwNwDndfRkHlnwjn9dWgaigIS228Q=;
 b=TbmGFhLnD4UunF3B39DLgtB+VYcZjBTKP8vUXgTX4IMG7ve8tRZR/yseGVsjv/KLVw
 Y8qtKYqkGp2PRlpUWnz7fwHi22+9vUt0QtXCwN+eyEK8unvwT0a6ImbM+yNe7Y2AQ+o8
 krBfZL+34OqVikyVUoyZlFZxFxrFNz2GcTuS0/DLV7X/Tj8xls3sJn1qQ+wimPCAJ9ys
 82Ut1zvRerwETB5s0WTKf8zXz/J733wG30EfZh3p7yjoWAcOsU91ogyhM6q4nSU4lIbg
 HI5fdeSfIIre+1zQ07NVzBWKkwTXqUk/ETUPdtEKTytIjz7nxuteNIpDqiZI+OjtaY1I
 bMvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796852795; x=1797457595;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h3N5xAwHj8dImrSwNwDndfRkHlnwjn9dWgaigIS228Q=;
 b=nb1tFbSteIRU+JJ+HuYeEcrTACUR6mNVj3hMYjOJsVNttw8Te94gqCJfLIwTrG7RAg
 3JzoYkNKTgbysohOZEk5r51RzpsTMbgc3PRFqovXt41BB/mfTeaNQLuwzibZmWOPbJZP
 3dk9wG4iS479DsTSD17u/+JeNAbR2m1v41wxSOOGtVvmq0UGXyksZMnw7yRt4HPqRfog
 RhsPNL9BRauwOGUVDsnO+5vQOYy8ggRTGa4+orjIEdvNb/1ZiCPiK8ykMSpvHyKAtLBv
 G13ItzpPiifLZqMbKOfuGpGMVOhjjkj0ymnfGYgQwUHmvYIs5ZIbYwqkiS8gmcyi66zp
 1lvQ==
X-Gm-Message-State: APuU4Z+k6oYoGfnbO3+aaFtLiGwJgpVkS1hcC1GUE5vZ8qtOL+GDyNPG
 q5daLvVO5AC3BwCvV/wCjeSJwMOFf4ZWFRutAPiiuWHwPYuRT7sXhje4
X-Gm-Gg: AZFdTZfVW2hU7iend84apocAYg4a4xpBDHUt/1l5g5IxH76lact9zb8Tc5VPRjeb8VJ
 /fBck8Y/pyz1k+LYL6rLjy2/EAClRIpIxPmrtx+WQOrtPs82+wJgfWgwV7JUMFD/APAeqrUfIKA
 iNC1qEBhJap3JWEoTQWaW+HxseA7lbhNyuIwzHEivntSZWvzpD3tKV+uP4boPjoKzNng2Htlv5E
 +TBl4GP/QaEjFSHWvzNlftg5n3NTCQqojCxzjAskx36lFU2RWusdvOfgRIjH4ao4zpMSLCvMPJh
 DBao2rjZ+jHunVK446DJK28RgIX//vj4x9j2MAKjo3ttdkgGUBFQ6mgeCm3cPtls05Fdw9lvylv
 4KnM7PXQUpiHXIxDFpF+2OBbgHffkWhiJhtqxMPvndE0DcTS01i+8lM/62lG2QOhujtA0a1TDeK
 6fIHR3X9VpLF6SpQyKiv99IiKB93B6/jXjbkVrBVc73fghorZUFxO7NYTlEsFd1c0EysXavO777
 zghM2XM8XLVOtxMALo2ZlXRVnKXIoaspgj7EHT7nMMC8oA1POsyIJjjYoyaXRdcnYS2Rk5Hiu7b
 ox98LuIyqZJzBrikwDYnHqTTHIBnWZSx3KuZDWFcHnHRX86CTUf0kS5ZGcPPJw9Y/8KibNgXedl
 KYfEgYR81W090SxcStW2JLiLSIH+IVP9l+lo2XOBFTAkYqPInuzoR6LP+FLxI5w==
X-Received: by 2002:a05:622a:1148:b0:55d:330f:e2d6 with SMTP id
 d75a77b69052e-55e7da09466mr54736621cf.26.1796852795270; 
 Wed, 09 Dec 2026 13:46:35 -0800 (PST)
Received: from
 runnervm5g69j.mxlvfcbye4pe3n2imytr5efqfg.cx.internal.cloudapp.net
 ([172.193.11.4]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e7c4b571asm31702761cf.25.2026.12.09.13.46.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 13:46:35 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Avinesh Kumar <avinesh.kumar@suse.com>
Date: Wed,  9 Dec 2026 21:46:34 +0000
Message-ID: <20261209214634.4296-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209084053.376873-1-avinesh.kumar@suse.com>
References: <20261209084053.376873-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] process_madvise01: Flush child's CPU before reclaiming
 its memory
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

Hi Avinesh,

On Wed, 9 Dec 2026 09:40:52 +0100, Avinesh Kumar <avinesh.kumar@suse.com> wrote:
> process_madvise01: Flush child's CPU before reclaiming its memory

Verdict - Reviewed

---
Note:

The agent can sometimes produce false positives although often its
findings are genuine. If you find issues with the review, please
comment this email or ignore the suggestions.

Regards,
LTP AI Reviewer

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
