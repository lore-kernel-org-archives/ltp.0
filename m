Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52D4606A6A2
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 10:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cq4YZUuN
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id B4C673E9DF2
	for <ltp@archiver.kernel.org>; Thu, 10 Dec 2026 11:09:53 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 8FA723E9DE4
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:09:38 +0100 (CET)
Received: from mail-oo2-x06.google.com (mail-oo2-x06.google.com
 [IPv6:2607:f8b0:4864:31::6])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 3084510006C2
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 11:09:38 +0100 (CET)
Received: by mail-oo2-x06.google.com with SMTP id
 006d021491bc7-6ddeba3e85dso438826eaf.0
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796897377; x=1797502177; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C0RhwkpUvV5s6QqPXd5cJuykMlQdr/krwRucZOQOy6I=;
 b=Cq4YZUuNORFeU3fNU2rY6uy8OsBTyapVY7BL/5w9+JTTNoLT7OAffWNHBBBh7r94QP
 JA8ue7uwlXCG2pDCf9/1s8BwqiAcqMZezuGi67gX4+yRLudBgoDIYB781o8dTu4rBn7A
 mW6oK2AfBJj9Eafhixj8fQOz8FfhwZpYv8EKdLBugQR7GyFa6j7mD5R160m56SEnYipc
 YrVg1Zaxw3ICbr3NRVGmnfHieX5AMo/JrfDHunCZWsWmArJuUPnvzSGkBVEDyIC6f22x
 up7OQXQ0XUmiJkMWZXsOw8BUHBXUGufkJw5Vpe9YSPDsWqq1vUD5XvLyJ3ipvHD7fiPe
 ZBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897377; x=1797502177;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C0RhwkpUvV5s6QqPXd5cJuykMlQdr/krwRucZOQOy6I=;
 b=LEvTD4fLWQOdp9gsBiyg+5JqWSF8oHklId4UHXDsPeRu9EyA3XCwBpJhH3/XAc030S
 WEBIZbqZDgILVuC5e4amywm2xtDARxpKu7XOnQmwrnvzLNpf7/tdcFfQ2mqi1Ijcdhx+
 OQ1Y8Naq7jLwAqzW5LAsN0329SJD/kigz8xqQ8I2GnChQuHg7vsQ60N8ZGDkWVfsZDY9
 /ilL0Fr55hbEPhf04DSN83WiZZQTXFbgiQQKQjIiS0cEtey87WJnczAZn2Xh/a6HGrR+
 1DP52Cik8mrjjRq/kqbNvAvEBN4ZGFPNBIIS58jjSfi8sGMwzmtlBpTCyR+7cG/AN4Wj
 Zhrw==
X-Gm-Message-State: APuU4Z9eYtJ2jDGLoV9IMbRwOTcTLrHe92AaPNl0djDXBHAb/bIfsblI
 Uk07qDmwcUDD/R6k7jx2AVC2Gxoev6Ti/Ga+FCYSU5HXjN5+QDqJqzuE
X-Gm-Gg: AZFdTZdfTQynI9GSW/WD1Ml4P4wJSk08l7DzXb+IyIKaJcguGj5q+tRDXTXWZnrYlJr
 oYu4rZ2ZB6bJpsrxUhtTiHhmrC7P+lBR0AbpGSKaekIVJk5U2ULGvkOMGgEHOYmWCLoU+V9fCL8
 YKC9aC/d9di88efX4lnEgghgCViEP5nz1n02fEvgH4guo8cIBr13kQDNqXFUIFS3l1ZxTz6DQlB
 2D1bEScFx9fzdOMWBJ53hXQezZ3O7fGQqN0vX5QgFebYxVj18t3ZQJtCAiZzcbq2IEGAnsmpWV1
 OIZPSxryJJR8UsdJZvxQeSfcRj06wNVVA6Ycl76+Uh/EhzbCLdJEWIbFV+H0XJg989i+bgU50A4
 PmEDuagpVdm8yI28VmAycglWxHOhVWF74e8bZDcVbF8FXO9c2TG5DdjsJPIjMUpcaYIJwNC9wqm
 khE6o9TydVqyR78XbC5ViWfuPXwRtqgHGCIVXj7flFgyttkbfVPfndbFYLRhWHD81LYXy3o/8TX
 3NRIxp6tcr6Ml1GFiUpfp/gYIvMXjKi3xVnaTiBP1FL61NkvAbiOARxuPpT8DmQPKBlarelRxcM
 dmv1igbVB19gE7c9OHEfn9K14rEL8Gv6z/Zn20GTLeECMLtZ2CArfm5FJLdm38QhpWpFHR0ZseP
 XgX7KhvisEotpN5CcB03TX8ojd9QToR89dENGS2C8XMc=
X-Received: by 2002:a05:6820:1692:b0:702:a3b3:810a with SMTP id
 006d021491bc7-71c299b6281mr4324304eaf.22.1796897376793; 
 Thu, 10 Dec 2026 02:09:36 -0800 (PST)
Received: from
 runnervm5g69j.a5r33mzfoyaebko03orqkwokte.jx.internal.cloudapp.net
 ([23.102.134.89]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ac96965sm4974764eaf.6.2026.12.10.02.09.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:09:36 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Wei Gao <wegao@suse.com>
Date: Thu, 10 Dec 2026 10:09:35 +0000
Message-ID: <20261210100935.4570-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210050725.9024-1-wegao@suse.com>
References: <20261210050725.9024-1-wegao@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] mem/mtest07: Convert shm_test to new LTP API and fix race
 conditions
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

Hi Wei,

On Thu Dec 10, 2026, Wei Gao wrote:
> mem/mtest07: Convert shm_test to new LTP API and fix race conditions

> +	if (args->is_writer) {
> +		for (j = 0; j < args->map_size; j++) {
> +			shmat_addr[j] = 'Y';
> +			sched_yield();
> +		}
> +	} else {
> +		volatile char buff;
> +
> +		for (j = 0; j < args->map_size; j++) {
> +			buff = shmat_addr[j];
> +			sched_yield();
> +		}
> +		(void)buff;
> +	}

Calling sched_yield() on every byte across 30 threads executes ~60M-120M
syscalls per run (~30s), hitting the 30s default timeout and leaking the
IPC_PRIVATE shared memory segments when killed with SIGKILL. Step once per
page (j += page_size) to fault in every page without timing out.

> +	for (i = 0; i < pairs; i++) {
> +		size_t map_size = (size_t)(1 + rand() % 1000) * 4096;

Hardcoding 4096 assumes a 4 KB page size, which does not hold on 16 KB or
64 KB page systems (such as aarch64 and ppc64le). Initialize a static
page_size = getpagesize() in setup() and use it here and as the loop stride.

Verdict - Needs revision

---
Note:

The agent can sometimes produce false positives although often its
findings are genuine. If you find issues with the review, please
comment this email or ignore the suggestions.

Regards,
LTP AI Reviewer

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
