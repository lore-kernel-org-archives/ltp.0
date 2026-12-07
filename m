Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770A6606A321
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 13:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=eYVUd5bW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XimOOvNT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796650083; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=VqEXH1i8GAtyF8OxQmK6BDt3clBK0i9EtAtFHf5qNEI=;
 b=eYVUd5bWnWvTJ6KLQ7752vpxYfyigpQM1scsqc5DFNkvlfVRuCV9bWsXqW86rVaL8avcH
 pmnyd7RqHnIp2sKDKjajQKXZAlVDWVtwZQNeltwy/HagHjn4Jw34KyreieU/AIUqmTKMrxu
 5xD4NGI4Iuoy1DRl6oEq221vw/BxGyc=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 11CC83C285A
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 14:28:03 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 4F6733C285A
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 14:27:44 +0100 (CET)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id CB5F660034C
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 14:27:43 +0100 (CET)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so2825392f8f.0
 for <ltp@lists.linux.it>; Mon, 07 Dec 2026 05:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796650063; x=1797254863; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U+ZB6Y2kyrwJrtACabk9k2HPndWGNwqu0xk/786fD4Y=;
 b=XimOOvNT80h/P1nWxS90hXYuCvE9k1xhq7VT+cXumL6ja7aF54SlIWDH806ssAmOn2
 lGA3rGZ23j7sLZSwLnlFccwXzCaHSBumwqP6DsgyVmt3PAE0ag9IDr8jgfWq+p8l+Enx
 KIa7jJxtIiksIv2dUZoj/rcTumeps/k/4l0DWHX1EWWRvGdpMjKqLjBtin4KaXgDsLmS
 UvHmSSDL3EcVt6J7a7Fj/fiFHAfrHS6Qld9234jz/bQLctvQkfRr+0uBMIz+JT4UWURM
 84da7WXbNpWgiQqfx3HkBcuNH5VWFNjhvzF06TY2GtltOD1PP6oRqK/sFrIl8HTyFkxt
 1RDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650063; x=1797254863;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U+ZB6Y2kyrwJrtACabk9k2HPndWGNwqu0xk/786fD4Y=;
 b=j8a8U7Rq+8Grmk7hx03YsKTXYxTZseBgzw5+2sDpJxXtbwcGBTCwKlZsDfGS4rTpnX
 y62iylcxgZpvxDJn67p9yackRD5ooRpLMoWtAnTytI5HQzABFDrkhTYYVx1F0zYY+ktJ
 bj2NWakw6Khp2uf8AnmjHQbAHZkunmADczuHuC0G5DIxfba42WW3Im2gmNp/VwB/l/Mz
 TpATDRh5Z5AbVMYg5q1Vz0tvI92ZNtvkRbQKLpRMb4D0uX0ck0Yomxt3wwYtsFSEEHr4
 G8/FfJ6RRHbEmIypIor5jt2GZ4VUHxooPXJeUCALRc1vZ9GOmW6o59nHZM1UoJ5xFhx+
 AdAg==
X-Gm-Message-State: AB4q+uE+ZkBqDMZXIne6m9AZqCIgzq9LOT52zrlbg/FswY45Oq9y3XIS
 DgEIAPUgWPGWQi5M1hJYbbtFTT6/ryBjhLhDv0pn8jpPbdah3eIQA/vplYMc2KyJVu8=
X-Gm-Gg: AZFdTZenv8z1EbiMrMuertbFJFOaRAAnIeM7q3O5yCqAbzj23gNKNSn59ZT8XzxwduA
 lJ1jrLF/2/VK1XrLyEfNSEew8wVVX7Gm3yrIOPBh9EZjTtgy1Wx54TIfUB2NKFsf+WD4j+n7Oru
 LTg08nHYAGH96CVrZ8MMQiy8L5k3uAVM/YmdwJruVqg1fHtlwRSyMhXI8fDL0EhsU2yozozzw0P
 rQsLMlBS0nArm5RcLp1H/9d2y+2etU6KQM34SN2zXrEj3R4B0n32AE4kHM2CLvWt2ho5Gse7oFS
 yazJDj6I2V8rD3tgZSE005MUqK0le0SH9ZS3XNbwcFmXpLIXmE4pwdS/094X9c2NCecgYsdSGKl
 cgy+lUsU45KJSsIOT4x00XUM5SJtWuxBo42uWXrapoQfsE3mSpgXTeEzPb41Ac7VjPuUehHHvHZ
 MH2Hy10Pc2vpHDniYjnBKFlPgZx/4DmlOHVHLPcotoJWPSGDrli8ZrHt8B4qhCxN0wnGFc8IC1p
 N0xZG6NqLYIyHJX0tCC2CPO+6mHwz2RzWsaTMvR7H5MGQYy5UErd+ks07RkBWfYScydqIaJGivf
 2YRcjXyKNYQ9pXB8ALwtgcfgw1ko
X-Received: by 2002:a05:6000:298d:10b0:4ce:5dd8:589b with SMTP id
 ffacd0b85a97d-4d1e2b07873mr15121944f8f.2.1796650063120; 
 Mon, 07 Dec 2026 05:27:43 -0800 (PST)
Received: from localhost ([176.114.240.8]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm25161715f8f.36.2026.12.07.05.27.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:27:42 -0800 (PST)
To: chrubis@suse.cz
Date: Mon,  7 Dec 2026 14:27:42 +0100
Message-ID: <179665005300.340485.16267658549207173387.ltpq@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123162357.256048-1-chrubis@suse.cz>
References: <20261123162357.256048-1-chrubis@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v1 0/2] Remove two unused apicmds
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
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Cyril,

Reviewed-by: Avinesh Kumar <avinesh.kumar@suse.com>
for both patches in series.

--
Avinesh

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
