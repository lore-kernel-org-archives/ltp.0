Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACC2606A32C
	for <ltp@archiver.kernel.org>; Wed,  2 Dec 2026 22:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMKsaOwT
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 0A25F3EB75C
	for <ltp@archiver.kernel.org>; Wed,  2 Dec 2026 23:05:34 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 388573E90A6
 for <ltp@lists.linux.it>; Wed,  2 Dec 2026 23:05:19 +0100 (CET)
Received: from mail-pj2-x0b.google.com (mail-pj2-x0b.google.com
 [IPv6:2607:f8b0:4864:39::b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id A8732600A42
 for <ltp@lists.linux.it>; Wed,  2 Dec 2026 23:05:18 +0100 (CET)
Received: by mail-pj2-x0b.google.com with SMTP id
 d9443c01a7336-2effa00323fso54131135ad.1
 for <ltp@lists.linux.it>; Wed, 02 Dec 2026 14:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796249117; x=1796853917; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c6ro+LNi6y+VOuN6Sz/kU0jcf77Ha+aUIPhoKU6s2cc=;
 b=WMKsaOwTdBtjsad1dbAu9ewuiT9a0TM+6s5BiJ6EttOdM9rxPgu5134BIGxZswq2Yy
 VXJL8gnmi5PSNo0wpXTM7QxNm6jdyn4u+Uutw5Cam6qDC1l1crIU3/lgGMSDsxcEu+I1
 29WMaNJ7VKBYYxVJuC0r1LQAB4GQ+scy+pVltGY5VWSCHBDcdswbZtK+FKTneKXGdIKs
 GXOG3mrw6UTaLmTBcAJSQIRZNWt5fF2wOE1vMdPqcR5j2V7vUqOqMpur1PdeFE9BKZxS
 9Y5IO5ZRf4e73eeAQvD5k1FDlLthUm1dplHGJPu3lF764EcCVuRcgnaVhirpOqQENYLW
 md8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796249117; x=1796853917;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c6ro+LNi6y+VOuN6Sz/kU0jcf77Ha+aUIPhoKU6s2cc=;
 b=u6bTuP2cOV4VjnrdqSnKQKuorR/wyV03Ustl2xrYYct2cVz0M1FufR06CrM+Y4KOP9
 QI7AK5q6GWy7e6jqE9R4ErRNogmuH2Y/bjkH/Jkg22ZNXUMATXIl1sQdtfz+8ifssOK/
 xy3DBJ3bV9cs57Ror20dNK4Mcbf1v8kF+l04rs9QPUhDOhLP79qnI6IobzS9oca88H9/
 8BQ0vB0ajrS2AAEo2Rxh0jGJ10PUAtjmaZsP0aEp44NbRrZLnpzoj3XKyXENHJEirAma
 pv+wMGPwXMU45tf/qn9jsWGHBni9DH/bRBLl702xey5dqJ7hw1gcTQCaigFPFFfTvYiY
 OVVQ==
X-Gm-Message-State: APuU4Z/BbEyGEx95naox2la3IPWohOyVkKxnyzloozhQIkhCPGobTgWn
 CdwJ0Y3gi4mSYlntN1GBzoY6hSu3P06wjEaxA5dmyEC9eXF0wgwRq1dj
X-Gm-Gg: AZFdTZfiJqdxJAFjKLPpat1hr3Ptwn6BDcnz3gtgdkKNJ27J0SP+8dqV8eu3FhYdoPS
 +6XRs/2IBa4yDb30Ts8B4yraMieIcEoc1q6c/gqHhJDYokEOtoV51ilarXfvHN44S9F+OrJClMU
 5oFtKJ0jdwspEGExiDOicArwCRRBpNc/AL7zIqGLTySGgZl1RINRLa6zXnpWpi7CuHsX9aZ7mtm
 efkm0sgHldxwPyI3H07LyniMpQeS1U6G6wLnncPZQDSKCggK/EcgAmUirm87MVNi9jTefKjhxni
 U0zTy3mzXUZFZdkeUquM6NRw07Os7KmOm5Kk97nBKKGuMMj0u7DCAKYRrS4B0/A6gUTyYmlPY96
 mAXYLRPdLTRxBS2NHL05HhbqMCeUlSsC5i5uWsU8Sm2Tjp32xHgZFD7/9efs9Jat9oZybciYMNX
 jwIyOsbCHhFSxVhbSCSektJ4oyKtc9bZUUziAj+nu607sE0bJCIPrYsqAyyV7N4mmQB+/gPT5M3
 l/K13nX2EwXDeikqt6rD6bNeegp63P4aZG8baQFp+5JZhRy1z2Cjfx/fs0b9Zfxe1T0itYMeOKi
 q6p9vqgpGBAc5UVp9PTpOFDNTwTsZ0p66ada/Xq+4Z//Xw2VxnC1CiR+rGhdKFeZJOEEf0CTZLq
 4mJYznew56EKOGhPscaOJ5nRz+kZETFglSm1Kfo9JhpI=
X-Received: by 2002:a17:902:e552:b0:2ef:fb1d:f6ba with SMTP id
 d9443c01a7336-2f0ea4b339emr241879165ad.14.1796249116886; 
 Wed, 02 Dec 2026 14:05:16 -0800 (PST)
Received: from
 runnervm5g69j.r50tedadd32edku3f1y4ch5pzb.xx.internal.cloudapp.net
 ([20.109.162.176]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f17040cc30sm28553515ad.16.2026.12.02.14.05.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:05:16 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Hubert Mazur <hmazur@google.com>
Date: Wed,  2 Dec 2026 22:05:15 +0000
Message-ID: <20261202220515.4213-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202082138.529331-1-hmazur@google.com>
References: <20261202082138.529331-1-hmazur@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] sys_cpu_topology02: Drop upper bound on core_id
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

Hi Hubert,

On Wed Dec 2 08:21:38 2026 +0000, Hubert Mazur <hmazur@google.com> wrote:
> sys_cpu_topology02: Drop upper bound on core_id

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
