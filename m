Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057D8606A31F
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 00:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stOX/4ex
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6B3FF3EA716
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 01:43:57 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 3E6093C270D
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 01:43:41 +0100 (CET)
Received: from mail-pl1-x643.google.com (mail-pl1-x643.google.com
 [IPv6:2607:f8b0:4864:20::643])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id CE90B200060
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 01:43:39 +0100 (CET)
Received: by mail-pl1-x643.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso18019485ad.0
 for <ltp@lists.linux.it>; Sun, 06 Dec 2026 16:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796604218; x=1797209018; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T4LLAqgvFKkrh1DiH+gmUNtVsefegEkOH7JPkKi2s6U=;
 b=stOX/4exlns4fW7fp6kCun0UI4mF7IubB2Wz0OAz1SIrha6g7LYgBgFOs2ARxAIRPS
 ubwfPpBIjenlAGplOxBRG/aM+pTcOdWGvgN9uZIiIBeMaUfT5m0o2IQLW4TuNJREeaKv
 L7C90ylGehxyvUD9WCMangpuOa/8TEWr5janx4QwF6g4Cbzs6Fuvp7yVHnFsEYZzda3F
 zejYLVeXgESC6bOGBYOPS5dd+i6RxknLfPqCwyEyYvt5MquJsWw3slasrPDclmSCUvDc
 33WPAtsGKXt9FQ9bIh9iL6cSElZR5Z39xqOsKtxxvbWhIxAmTDH7ThWF90HkZUne52CQ
 y8Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796604218; x=1797209018;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T4LLAqgvFKkrh1DiH+gmUNtVsefegEkOH7JPkKi2s6U=;
 b=D2f/swUuULVqjgt7jr4pefevWn/Z1fdTPYNWm6jTfgZpUeSe6NjyPVLrMgzog9XxGm
 lRM/IGs++RuTd1AXm4f5wvWumDOOWQWegk6t8yZiaBvyMgxMbwf7g7oFCiiaxS6Cm7Da
 H4MqoBGA1lAL4dHQsBqhYeC84tjiuzHMkYFjWDuFVWlhW3lUZnSh3duZOosTAIfIFW1K
 KjpWftC5Ht7rQqBiM8/NDACzoAVQRSiYiJTQtDZUlgVa208NqpNfc3Sog4aH+Z2hLKqA
 DvWemJY/QL/RdxWLryGZ3m0IxX/2zT/J2ldQUXvo7c+bnuUu2ZpESnaCKU5EgYGc5D7f
 Zvmw==
X-Gm-Message-State: AB4q+uGohgxttL1LfSiHsnVrf2MpzDWJsmYJJP/W8rnIl3t23eR3gcmf
 SuIyJinRixXewHNjOQKJbo8HFEqwxkt6miu8HTyPFd7iPNAAZlsov/yp
X-Gm-Gg: AZFdTZclW5s7/9WtY5ARHVLCZh93gpG2+jE2cHZd9lkyIOQ+L9z4aoEOmhM23UOXn97
 MVaLqf2+5JkoJl03Tn1uRSTx6UIO0Gk7kzm2FTluD2hJzZV2UYbezUYvBX5Oiu66X30xebyYq0z
 YpySVzvAfwe4OlQERxlJkZFgBz/Jx8SYcnD2ylrP3wygE+YHOjln5i9rgsX+/8KplCsQ7kkP4to
 E13B3Gn48FNIDQPRbhO4xRDTFG4ewn91rVenCiaZwZDjmS6FtB3ae+R08cxE4BpXPwB4LWFgV/q
 basNuNfv0IdO6/OToVyJMO2t9nklBMIRDZwPmIdnYimkSgPTlAWbskKeke6PI730XRy8wV2iTYC
 Ylw/XSMbSWI0P5d2TrmeS1hYCfqcFSfdNzXS0TWUaT7FpTRG7YR5fgvw2i5PMOSU+63ZpBSl26y
 S12tuH7CkinwfUdrC4/6Lk0zWr09MknqK+/7VHyQBssKXw0t4J0j7S97KjvLiJDbMeibftUhG3A
 11YhxEiodaOYj8pm/Wk82ffXOGbia1BOV32AITW1RWDzDaWQwzt1w3bZ6jlY5HLB0GT9y0nXVRs
 dtFcZZ97tWOGkiFQ7jiRF80+oLxAtFqV4CgdF0J2IKNSNGp2NcsxN18G1dyBO6xv0NYXkpMIgp3
 gtgb9Ub+eVRk4NsMbfDeuDNRTl6xRTJ4zvn5YPQYA1w==
X-Received: by 2002:a17:903:18e:b0:2e5:1069:fc11 with SMTP id
 d9443c01a7336-2f197074e47mr93138215ad.1.1796604217972; 
 Sun, 06 Dec 2026 16:43:37 -0800 (PST)
Received: from
 runnervm5g69j.ldhto5nca1tuletmpm1edrkthe.xx.internal.cloudapp.net
 ([20.125.46.150]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784da61sm39714395ad.1.2026.12.06.16.43.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 16:43:37 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Mon,  7 Dec 2026 00:43:36 +0000
Message-ID: <20261207004336.4546-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAFsHQ-bP9+2XUucBwREyK8siJqAc=6yVNO_0hxj2C=58gPBeCQ@mail.gmail.com>
References: <CAFsHQ-bP9+2XUucBwREyK8siJqAc=6yVNO_0hxj2C=58gPBeCQ@mail.gmail.com>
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
Subject: Re: [LTP] mmap04: Account for implied read permission on RISC-V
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

Hi Christian,

On Sun Dec 6 14:13:08 2026 -0800, Christian Sagstetter <christian.sagstetter@gmail.com> wrote:
> mmap04: Account for implied read permission on RISC-V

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
