Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B60606A32A
	for <ltp@archiver.kernel.org>; Sun, 29 Nov 2026 20:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrUaxQ0f
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 62F7A3E9EE2
	for <ltp@archiver.kernel.org>; Sun, 29 Nov 2026 21:58:29 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 79C893E2B6D
 for <ltp@lists.linux.it>; Sun, 29 Nov 2026 21:58:13 +0100 (CET)
Received: from mail-qv2-x0a.google.com (mail-qv2-x0a.google.com
 [IPv6:2607:f8b0:4864:33::a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 188E360076B
 for <ltp@lists.linux.it>; Sun, 29 Nov 2026 21:58:13 +0100 (CET)
Received: by mail-qv2-x0a.google.com with SMTP id
 6a1803df08f44-91c32f51b76so61628046d6.1
 for <ltp@lists.linux.it>; Sun, 29 Nov 2026 12:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795985892; x=1796590692; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mLhYQNUFqQqHiJorNnw7YNAQZNEby0sbILW76e0jQlM=;
 b=vrUaxQ0fpIqGU0gofNCSWqDZotwVj34juh8ZcJ+izOoea1hCMJddul++zpm5X+DXcQ
 kDdrlEXyiEd7aNnQn+hl56kEG+YB1BAtEz/cMSvKwzESa4IfmJIe4oPnvATDqQlv6kmq
 kYph1Ai+niOGIc9M1amJmofjJIH2tM5PrzQefQgX+0SmxlNk8uVa7IAHGtnB+fW6eeQW
 noZPWygFm6w/ajMV9XTO9sLJDiq0chEgS/F/639k7td5XlyLPLnEhnTbr8GWi0+KCpdg
 LxUTgCWJUN7PRuiW5kVktK/GQqRH5UZFH8PZvKjLXu8etfSZmQu+6LT5mL8s2w8Gav/N
 YIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985892; x=1796590692;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mLhYQNUFqQqHiJorNnw7YNAQZNEby0sbILW76e0jQlM=;
 b=sH6dVs6nI5p77fXgIVN2D3n/NZBMwvs5kbCLv72XyPCbFQQhyzqMPUkWzsFfxr+bpE
 t65qawBx6Fnj6IagpvbyUftGsQBxsvcvreZiIsGjceCER0ET4txJiO3fME6EGleBTQl+
 zzeNaDlTHP388nVsUBSCZfD6r6RrnIjSn1kjysyfHHs4QCeLbBTqvwDg2+yQbkI1Nd7R
 pt9XefsBh9ujBGSbD7msgKH5YV37OLDWrrjW1xluITS2i+wRNeZiTU6SyovLSCt8QZKq
 FhXYx7sv2soD7q6N/OWmjtW9JpCBAGeGk0n/Pt7hIYoBXkX80OPVZwhuU1fpsDTNA5Kw
 q/tw==
X-Gm-Message-State: APuU4Z/Dc1KvFjo7AJA23vd9AXatuD9qRr2HDiOpHG0n/UTpIvKsYUEB
 aw7BACmTCCz25tCmUuE9JFUVaadz5Oluo3zfHynvTGdj5ohzkKgSg9eMbPIF0fHY
X-Gm-Gg: AZFdTZf0/vhT4PKu2VySFHg8M9WTGLUiyY8yH5pojSQ+YpEPTQEczVPtyf8l1k2EBOA
 +xxxO342vDYxNymLSL/ZMswKiniJdgDTziD98iDdYEUk/ZBeMfCyyryJG4wRuYOgGcqQykPApP1
 y3LpMoWUu58omEmoHmw8XsY1O4x434ChobnWjefsiZGwdEESb2kqi5ljMXt0+fzrik45JuNptM+
 wc2F0KSh4Ojz0l6+HIZcynBZlfnEai/uiYT7jih8DqRfbvqyWAaqS7E0a6YSAo+ksIP6LrFJxR8
 kpQ+ru1bcuWp+XhnmXvRVB6eQ46Z3VYnhjlgBcpS2HKsUGybhrcHWRc7+yEZAkWMq4w92aZlAr1
 94qntZG2e/mCy8eKJuJiZaXb4rTYP0aVUuo75uATXs4AUGJwW0mTncLx+a22TkzsCg7olm7YGiU
 wA/HDhr29P61jxffG6Gt5wS9ivhPuCGOi/XUROjF6mgBy4X3QE2/9O5nYirwW19FB99pMfp1JrC
 uOv/zbnBonMoUpBiVs+2Brx1+c66bZEuKBQ/g7P7Poa4gjFlPEauKWvRnuRv8JPyOZRqRx26/S0
 Iz2lZq4YaOKDyunGWf9W9lP4e/JDFC5JL8SE2CxhmhnGOFx1L4OwEF3bz848mDz9wYjlocu5/1b
 3X3BpFG1ooJpZxV/K83KYlKrDRjOppmw7pc8=
X-Received: by 2002:a05:620a:29c5:b0:93e:9171:b83 with SMTP id
 af79cd13be357-949ba9e3577mr5411934285a.43.1795985891735; 
 Sun, 29 Nov 2026 12:58:11 -0800 (PST)
Received: from ip-10-0-129-54.ec2.internal
 (ec2-3-41-210-122.compute-1.amazonaws.com. [3.41.210.122])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-949bb4481c2sm2349936385a.43.2026.11.29.12.58.11
 for <ltp@lists.linux.it>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:58:11 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Yorrison via ltp <ltp@lists.linux.it>
Date: Sun, 29 Nov 2026 20:58:10 +0000
Message-ID: <20261129205810.4342-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2Z_DdJA7Z-lEtZYh3a8WvCgJjvjO5ZHivMPAu0cMmospfpUBZtkVtxJ7uovx9F46F2WS-t1FxvjzjMOYnep1CrOvvGL__1YLyLhKa6NTk_4=@proton.me>
References: <2Z_DdJA7Z-lEtZYh3a8WvCgJjvjO5ZHivMPAu0cMmospfpUBZtkVtxJ7uovx9F46F2WS-t1FxvjzjMOYnep1CrOvvGL__1YLyLhKa6NTk_4=@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] lib: tst_cgroup: Fix NULL pointer dereference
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

Hi Yorrison,

On Sun Nov 29 20:05:12 2026 +0000, Yorrison wrote:
> lib: tst_cgroup: Fix NULL pointer dereference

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
