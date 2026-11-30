Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DC8606A338
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 14:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6C5qxII
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id DFC093E91B6
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 15:33:26 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 724A13CE1E7
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 15:33:10 +0100 (CET)
Received: from mail-dy2-x08.google.com (mail-dy2-x08.google.com
 [IPv6:2607:f8b0:4864:36::8])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 59F3C600070
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 15:33:10 +0100 (CET)
Received: by mail-dy2-x08.google.com with SMTP id
 5a478bee46e88-3678f64d078so12299080eec.1
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 06:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796049189; x=1796653989; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8cYL+2pnTO9e5knrDdQTIOrM7bK/Do5svMjTrfSs1lY=;
 b=W6C5qxIIi1+qAo/N9fVmC8taa1boYrYJJg8qfzcFBiztH4XmnxpBsdZ3FLdH+sKdbU
 Z7fO0rsmuO8E1HTgzF0MVVff1SJkhA97H83GwVfWyBvmmww3RwVUV4eCTbGOklQO11TM
 C6mUh2fIS3ZJRIQwkbUhfDJ5t5GGY0IJEfx/0h7OeLdm6QwPUZAgZmn5WN+zBIPVNKhZ
 +tpqHOnN1bSjfgGzXywgC5UVG/9Hhi3MW9UiSY+H8NluUItfRQnvINYjivXWvTjaIjoV
 VO+iAkFdACEWTCSliCMH0XvWftFVmMlkIjBYYiiYjpN6k2FR9aMS29TRT1deGEH8gpb3
 PvWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049189; x=1796653989;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8cYL+2pnTO9e5knrDdQTIOrM7bK/Do5svMjTrfSs1lY=;
 b=juHuQhvkoPYYXFSIWZPXA+c/AQG+sMUKK03mE8oSWuKFmibl32Z2lPPaV5Xo3fVcV6
 nVVPSNGGkFnCATocQGIyutOuixbrAWJ1UDSIgvgIxbX9WwhF8pvFwZBbsw+p7gEyAeT7
 WutpHR4/3QTMzpwPjD2VPjA34SIhlXagKMO9m3id1xyUw9RXUCIO1jIyorKdGSQmEyW4
 rk3y4wLvYSBTC/uwK6Gkzsvx5EAxhFlAszCUhjVIk6SGYFbBaNXffOzG2RJNLGfl0WM1
 7rSkVytCWpAuPH0gzPhgb5gD40ScyG81y9wRlam7H+vbUhP1Tx33tUDyV8SilUGFCfKE
 XZaA==
X-Gm-Message-State: APuU4Z/WLnbks6tMUrobevTbVWU+s6FhKqY+cqghxLxFQ3zdxTxScKv3
 3N9dd/QmS0nN9jZ68TCI+pjg+Kez4b6D+KV9sJiqw4pV5vRKWGhp4QfZW8L1Uiif
X-Gm-Gg: AZFdTZcuCb/OgXyW4OeXF8993CrD6d9HGOuZb6zIFjp71P1uKKmBJ026pn8Q7mdsFR7
 5fg3AqLAq1Trsji+hb53xOdYS1tHZN+XyfHQHHmUZ5BMngobacx7MdDgKiuPBirFWpR4FIohaz7
 yPoXAjxfFrJU0/43t7NXS2urxoMujidLBmPz+/yEvP5Z4nvEhzBzwxczoSDK3cfBV8PTSMHtRpX
 gZRmTaU6APkX7k+Rdk8CkEjDb/HLhLNGzKisUihrYW3hcuF2eYd0O++iFkBK+ewE3EO7MTN8EVI
 oAWZmB5ybKevqOuUmctk0/M8CB8V3KnPbjDTYbqlS377UALHSIXYNNZ64dZGO0cELOvsoNURVOE
 2cxEuaFoolEPcTb5b7h+exPpNvGjC6QchSoUm7XT1KRMkNR3idjUmpiLaNbgNjDfBaaqfJAAlUT
 DlvZxAhNbeHvgZvc4ikSYz0Hcbie4nc5cv1ap1wOElbXGTrLHSm+P8PzpwJGErbUdabTTNB6LEW
 2UkAO0GLijRJ95W8LvYEwcyGgpr7VFGnd7tjFxDkMORpQ31P3D+Mqeir95gO/TiUBDv7M3qyU30
 XMNKRj9sp4ZlMJoyZELXVDWmsyWaP5tydIQNQq1+v8JFEgTP3Hs4YJHAMN2gvvs9lhkp98a0JZB
 9Lt9RiwSc9YOLGlpZdargf6BeofiEwAy2X+9Vi7G0ozc=
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id
 5a478bee46e88-386b5a82496mr23537754eec.18.1796049188490; 
 Mon, 30 Nov 2026 06:33:08 -0800 (PST)
Received: from
 runnervm3lb7s.g0lp0ga3lkeehlp3xuzls5z01c.dx.internal.cloudapp.net
 ([52.160.160.253]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386aaae4960sm67525193eec.18.2026.11.30.06.33.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:33:08 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Piotr Kubaj <piotr.kubaj@intel.com>
Date: Mon, 30 Nov 2026 14:33:06 +0000
Message-ID: <20261130143306.4016-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130115901.32486-2-piotr.kubaj@intel.com>
References: <20261130115901.32486-2-piotr.kubaj@intel.com>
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
Subject: Re: [LTP] pmc_core: add test for pkgc_ltr_blocker_show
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

Hi Piotr,

On Mon Nov 30 12:58:59 2026 +0100, Piotr Kubaj <piotr.kubaj@intel.com> wrote:
> pmc_core: add test for pkgc_ltr_blocker_show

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
