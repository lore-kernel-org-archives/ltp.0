Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B7C606A31D
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 12:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=hWrNe3i6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i1wl6ikC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796732193; h=in-reply-to :
 references : mime-version : date : message-id : to : subject : list-id
 : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=yWIDliQ+JA6kdGZB0hKNYqBMKSIYOz1sTzrxr0+W4iE=;
 b=hWrNe3i6NWnDbNGFsbYmJgEBo1NCMKLCBM0tbgklzUAYDSkMz+UL2eillvwDiDqIlFKJ2
 zZMleIgKKGdpoZWgFUeHOrAdrgvx3EUOJ3FnJ1gVpmDpdWjSxsTkWuFzb0hP0Cc6iugcqNl
 f47y5Rqp3KfNyMTibaa4tgWBQfEvhWg=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 683743EA529
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 13:16:33 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 1A8C53C9EA3
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 13:16:13 +0100 (CET)
Received: from mail-yx1-xb12c.google.com (mail-yx1-xb12c.google.com
 [IPv6:2607:f8b0:4864:20::b12c])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 7B957140004F
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 13:16:13 +0100 (CET)
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-67c0bd676eeso3115333d50.3
 for <ltp@lists.linux.it>; Tue, 08 Dec 2026 04:16:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796732172; cv=none;
 d=google.com; s=arc-20260327;
 b=k+O4XqWhr0JFvfTCWnlVK2jCALMv03GPcFHf8OrCSHI4fiq8YvFi8QrgdHKvLvW6RV
 Rjl/XADXM0/9WgneGA+BXjhO9LXX+Ff5AP3OLhxGK/5GGTysyxY3Ys8Z8ej6ImxUiOEG
 1w3umLt/5NZuSy73X+vEQoTy9ptsT3EO9i2WJx10XGKwGpPmljBXdEwCrTgHaOESHOrM
 LN4WX771cDK+LbPQUE49P49IuSR7pCG4vFqECiik84Mqs9weCZg5zhHuAkStezqTwTGp
 kySlcjWsM/qiBXsf4mMgQT8O69Cfugvw2sFuMgpRI2jhxWjpIT1KvgxB6GdFbmpsu22r
 rTDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=tBCFp8a8ZAIgV1XsXROTk5FnGrGC2Ivb+uORCZOEIew=;
 fh=wCSS+dB5qnfT3g1i0oXv8OIgRdE4JTfPif6bnVKdqQg=;
 b=esglhDs2y/4748AzLf9A2XANwbAoaZJ3i9Y2UOpVOaHxpTrRhfp7E0BQt87FdPCuSU
 C3vNHSW+VmxEt2vZBrhc5d7kZAM3DHVSDTs25ftU09y5LcSERUudYh0j5XYxkRLzAnah
 v+jq+D4fJg9El5apu40K6syEDsW7NIT6EvQuyMWMa9BRl5TCE6yvhJZ1chNYTDxfuryq
 iCsib8UEVrX+SBMxjKmBKp0Dvw28wlSLE8AJ/59fPjygnNNIlC8UR6EEXYWNusR0DDfz
 5PFy+H9WLh+l/aeldPGRWE0xXYlXpT/+51I41KQ1l2eMPSRIY/rD+lp3jXCZ2hW2h5AI
 +gIQ==; darn=lists.linux.it
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796732172; x=1797336972; darn=lists.linux.it;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tBCFp8a8ZAIgV1XsXROTk5FnGrGC2Ivb+uORCZOEIew=;
 b=i1wl6ikCqbrFxsVJkF9vcnZS+Ha4BsFSrTgZdytKbvuehqjyencxWr2mc+st19pdB/
 NivaQ7poMmN6EnafDL/qMwHrlsKrwoU1KuryecYZkXhHFIZSPc8uhyWMCtMjWY/Xferg
 lm8PSfE77PmarTpLXygCLO0f5m+XgADk1MRui8x7UAAzXKar/Q/W2+2HXvzXkhkQrRUV
 fUpVW1yFdPf37t84OdO4Egm0kE5AatcfJ8PBboZLorPaamax8Ia3mni+LuYI2rLm/1oC
 daD/5FPPzbFZ6WQfe6VFzoeCPH3PN+NR8TCinosy2x/bTo+4kcjnTiQqlwo2UQexz9ho
 1aqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796732172; x=1797336972;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tBCFp8a8ZAIgV1XsXROTk5FnGrGC2Ivb+uORCZOEIew=;
 b=u7VGNgNgNpSBxmIwqefHnR/qN7X5+qrDsTEPC6Cg0hp/Gapz/tWJ3RymF2X14kVe5Q
 FDgNZ1GpKlT9CeDrSB5AWy0Uh/At3SCtz+DT9si1Ddb69jC6WGsRbfnLG8sbJ7mfLacU
 iuC7nK6ydl6IK8q6klZ65nR2MIeGbqsXTnkQimcHhy9n0LnqlHCs84MeAu5GrxjGWjdZ
 gy6O86jukoZRbzJgwTZ7jsRawoKxVc0M+IavJAefnHS1JvirYguCfcLEzUp1/xWJZrYN
 XdHiW6GP3GmSilttyBmcKtphpqars2EfiRWjY8fHHoF2aV0oPu0vAX83Xr0pIxQY+XZX
 77tw==
X-Gm-Message-State: AB4q+uHoz+agB8ZnxDbvvJFI2aTDSkYopigwAeePA5q8VCqiyLR7/E2w
 mzuu21W0YDB3eIEul2/+9sQ8ERhNbgk/vyF/+aZzPp0OhPMmL5D1TOMdrIwkqKh01FWL8tj08P3
 bFxquVSlzM+qTC8A8uXD5QGzADGlG9oUixsFvoOMd
X-Gm-Gg: AZFdTZfNrx3bVgWSv+TCyT91tC1salqIH/Zple+MzU4PWDWNtUpYBeKETl1bccoAFZC
 IsAJIYSFaEqh4WC3lTY2DFgy9RGdrSXjcg61RprZGzL13QoLfQa7gXzT98D7q5PAQf1TxEfSDHI
 yIcsxjGj7n2S/8y50GRL2pldHWvUjyubOIVH/5Xo0zL66kzJkCau2j/b7JKdE8C+CUZ6TAaofNz
 d/FS8jyASSJWnWjjv8zyl4C2F6VuJvI9I/IRygBSFmA3it9SMGbR/pZ2yLT9CLC1qOAArINQqv1
 METXUst4akUy5RYPHQn/fLTLGeT97OBb5heF3GuKvN3SDVtoLQ01H7kfbqmVkjAGVVtK1MPAbs1
 esUXN5w28FmhtklXsGOxjyWNc+DR7m1TLSROk8ctlctu1o0V+AXMOjhitzhBk2S9Q6oCWwTdG/b
 TN+ohSGTOzx+JVCNzW61E7GPH26m8SvrwuZQtCEB/97GCZwmU2H0MVl3bPGe69BbStCEFyOEMFl
 vT7MRBTTccxl7HvAeg=
X-Received: by 2002:a05:690e:a49:b0:67b:9a55:3382 with SMTP id
 956f58d0204a3-67f72409d31mr6606898d50.56.1796732171774; Tue, 08 Dec 2026
 04:16:11 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 04:16:11 -0800
In-Reply-To: <axarlTnsk3Ru-qIL@yuki.lan>
References: <20261014093618.1475191-1-wakel@google.com>
 <axarlTnsk3Ru-qIL@yuki.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 04:16:11 -0800
X-Gm-Features: Aa3M54ofqBVM4SdWpoMwbBUmUd9g8qniHaTewqE-vxInmagP9j-_RgTUbzCcz9Q
Message-ID: <CAOcRiAGRbT_JzU3_v-oUZ+zZF6otDMtJMDugL2bNR8SwE1LJRw@mail.gmail.com>
To: Cyril Hrubis <chrubis@suse.cz>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] swapon04: Report TCONF when SELinux denies loop
 device I/O
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wake Liu via ltp <ltp@lists.linux.it>
Reply-To: Wake Liu <wakel@google.com>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Cyril,

On Mon, Dec 07, 2026 at 01:50:29PM +0100, Cyril Hrubis wrote:
> Can we skip the test for newer kernels in order not to skip the test
> on regressions?
>
> Otherwise:
>
> Reviewed-by: Cyril Hrubis <chrubis@suse.cz>

I think you replied to v1 by mistake. I already addressed this in v2
with an early return on kernels >= 6.15 (and when SELinux is not
enforcing), which also received Reviewed-by tags from Avinesh and Petr:

  https://lore.kernel.org/ltp/20261019132621.3943362-1-wakel@google.com/

I also checked that v2 still applies cleanly on current master. Let me
know if it looks good to you or if you'd like me to resend with the
Reviewed-by tags collected.

Thanks,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
