Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5E7606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 21:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KooxKpxe
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id EE8753EDEB3
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 22:35:48 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id CF2823EDE9F
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 22:35:33 +0100 (CET)
Received: from mail-oo2-x09.google.com (mail-oo2-x09.google.com
 [IPv6:2607:f8b0:4864:31::9])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 5F9621A001D5
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 22:35:33 +0100 (CET)
Received: by mail-oo2-x09.google.com with SMTP id
 46e09a7af769-866c38f15cbso941370a34.1
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 13:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798752932; x=1799357732; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=achwZr59Dykt2PAgvioPDPW2UXuBsOUpUxuYUCr06Ro=;
 b=KooxKpxe5e0eSOyxGlPlWxUPNH7LRETrwuARcdom1YnEZldIjRhwaHibct5ajb6IQS
 UmQv3fEqf6OV1R3pkX3Z9zVQV1+H+mCygfT2OEV9dNV3A3nbfKFiTtmGoUO3I1PFTyVb
 YD5VuXO6mBhK/+mCDv4c4Svg6aQR4p/Yccb3+FYayZ/EZKYkJs/LPcwwLUZCVeaNUOon
 s+YWzuRDOPXTHrJn2fX8XpGqEWXy2sDrr5czEknkXJsawVIFn2TGaWVAhI82afvHiMIL
 fngmvHhIbE6Ox23jYDLA4zyws5k7Ys2giPDetNsGzKo0Xg6YknBvwPRA3BXLjj9B9KbT
 r2pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798752932; x=1799357732;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=achwZr59Dykt2PAgvioPDPW2UXuBsOUpUxuYUCr06Ro=;
 b=swG/VKz9AP4hPYKiIYcpP/j6wKTejJG/DmHzoPz6gGD+FF/SXTAbhhwylgkopn1gaw
 XU7cB0LfjmiAdw6d663287up0t2V/gYNQ6u/HzVwajTgbGf9J8/jSK/yUfTqIdEa3klt
 kPjky1xAojv/NuL2VKYVc/EBqEvt5gXE6UuOu/Hx2f/6PoEcmDunTbWfouwGrIQrl4YD
 LVXRzULpMzfeLtBbhrNVhqL9oEnc4p3rKVRiIRqYTKGjShIbOAozopLnsj3Vt0Fni0SJ
 vGDkmBgkqIemwqwrkRbegCjWMqimCBeyEnvOEAv4Ft2otszQxh9IHimy8yLHcq7J7L1g
 st+Q==
X-Gm-Message-State: AB4q+uEEhLphZgwlonSP6SV9J3eOsM78ed2oKACIXZrN0qP0+XFXuGig
 diDTlI3ihkqV2eDuU/KqyAJnihtCwJeRYCNfYXfjrzPJK55r5IWsaAML
X-Gm-Gg: AZFdTZchGLuQ+MYdMvsaa6iRrG5N//Vg9+mShVisHLJ6i54ctwvCJCH1PAgHQu0LX4B
 wDzfletlyR7MyHYDXiAvxyIOHinYtkPBTxKwUvJu0RvxUXPof4wnYTITGWOO/lkjEvHPcaiEJOn
 jdQrKtQwDkjfwCNvInVoSiT7LqcUSPokbB9XlIF7RrpCXy1Aysq2XMUbJU9CA5OhaAD38Bad8fH
 QPr3HWG/2CDIjGtfMsy6rpI8dQJQ8gV0wdvWF0rOKYl2xYhlXfwGG0LGeRt7llAAM5tmhBR5Ydf
 8SGQ4EGmz+0+MPUamj8Np19TP5ZjIc8VukNTfs2lDxa2N1jCrZ4MCuaSVl37/QnYpRXvY34snDG
 rYEBPloeJ9y4bpnAJYt9/0995kXjMkcUs8Ts3sofqxtcdfEWVAucu6v02Kp6CxRYqkrOb1noVHz
 ImGBzC3YmbbLbhe49cV4wi1wjoxTmO6TQMydpMsurZCZH9CVlpyxIhkqfRXCxekpDsG9juqGt60
 pkmnPnmtgAHIQwfa4zyMm4NpUYBg03YKMEufkLDJ6J2PKWv/Lsj+7K5qklhsBCSEbcemOEGoq7+
 UDJbbkH/lQFCL9y63NKjY6VsSrjwgVes5KtGvcD9Jx92p8waohlT8ZX9h20tr3BxsXWL5YDBd+2
 0U6kJxSCe8koU6NPZvA52Tn8csysMkcM5jqjmSVW2yAGntN0uvZrvjm3Q/yxSG/iKNA==
X-Received: by 2002:a05:6808:2204:b0:573:8f51:6f1 with SMTP id
 5614622812f47-589a3343cc3mr20984299b6e.23.1798752931795; 
 Thu, 31 Dec 2026 13:35:31 -0800 (PST)
Received: from
 runnervmtxfie.dgehf33nwgzu3h0izwsgvvwh4h.gx.internal.cloudapp.net
 ([135.233.118.196]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664aad72sm28156087b6e.8.2026.12.31.13.35.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:35:31 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Avinesh Kumar <avinesh.kumar@suse.com>
Date: Thu, 31 Dec 2026 21:35:30 +0000
Message-ID: <20261231213530.4255-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231163533.317703-1-avinesh.kumar@suse.com>
References: <20261231163533.317703-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] openposix: Remove tests which join or detach detached
 threads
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

On Thu, 31 Dec 2026, Avinesh Kumar <avinesh.kumar@suse.com> wrote:
> openposix: Remove tests which join or detach detached threads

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
