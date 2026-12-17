Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD4F606A323
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 14:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=URjVBlXJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jldbo4Cs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797518457; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=MC0u3cC9QrKpLVICeBRKWtznfWlVmVtJDpe1A92LQWg=;
 b=URjVBlXJK+/2E8gmBpRua942JeXf8y3QXmOfy/Cu3SDF7FNBvO7Oh5/k2+83b2NlgWJhk
 LK7V5NuMQ53sWMuVA6cHsyAdJqhSbouUCNulrzrNmhPKL8tMyX6POBME3HDyyRwm1NklHoo
 K2JliMwDKMQZoJrDj5Dbj9cs73m7Z9g=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id CAD703EA142
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 15:40:57 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 167A43E8E26
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:40:36 +0100 (CET)
Received: from mail-pf1-x447.google.com (mail-pf1-x447.google.com
 [IPv6:2607:f8b0:4864:20::447])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 855EB1000289
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:40:36 +0100 (CET)
Received: by mail-pf1-x447.google.com with SMTP id
 d2e1a72fcca58-8e1b177df04so687865b3a.0
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 06:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797518435; x=1798123235; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=F0OTfFiziz2Pfhz00oW2P+lHz1M1rdojzCk6rB9KrNY=;
 b=Jldbo4CsTU15mXxKVyILlvO5MJAB2Wuk7lq+3VpM3ESEgK+4aYkV3WZETdRR46+ocd
 WNOKDwW/XAHiQyTv6F2J9cIumhtJHaRR1HVuf1PxVDrBLv8W/Ld4Ai/qMCEGSyimE6D9
 mmr+ISCOTfIvf/oJ0SlZQQs1DP+BkpY2qB0vyI6KTr2DlOwaN1CYGmWIjeOQ2ZhPTniy
 Q6Ryr0zCiS4yZAfrQznfvp4AxJc3sLJm3Mr07T6+jNwzrzanHScp1kNQpUZQwqgrWfJZ
 Val+o7JxyvohtDb4cnlSJyfd7q4TZPsPmMFp7akxUfrwQduVAhG71z+LEnct+uWAOnju
 SlUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518435; x=1798123235;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F0OTfFiziz2Pfhz00oW2P+lHz1M1rdojzCk6rB9KrNY=;
 b=SI7H8snte+z6nVrGRnNPa21dXDsekdn46qBKkqJMmWHZ/owyDQz/R/zYCj5OYhnmSK
 3pEfyw+zEFPNHuhcpu4bpcHLCOlr8r5IK2fa6U+8JzTaWz20dwe86nsV0JW1cDM0JvJF
 R9umPkZmIzYiFFqUrW0dmA/Y3n8wSUGlBFQyvzbfAFtowCSTxExEwzZLSNiaotALyKiR
 QKizQbFW0EPpsMRzMu2gOAiOkHCjoIVQJyk/K9sB5GaHnyMIYIBycr6Cglcu5vj/lFWD
 /MK+TYdpY91gfaJewbQKN1LeDjVBaUveXyJzl0nhL1zzZsLNyUeZ9snW2g33O1npHkMr
 y4oA==
X-Gm-Message-State: AB4q+uFMOyXOhwPINu1whQfUMMH6T5UBAuLR9D6FHFfsr3ClbZQlBYhf
 DXIJGwQCG/iXofF0mM499NIvvOdKH7/oUXagibV95Og2w4HkenSYSOJvpWAYL9kSnH6mDD594aH
 0Uw==
X-Received: from pfbig2.prod.google.com ([2002:a05:6a00:8b82:b0:8e0:a61:6ec7])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4c15:b0:8e0:8606:43cf
 with SMTP id d2e1a72fcca58-8f20e2cfaeamr1338837b3a.5.1797518434659; Thu, 17
 Dec 2026 06:40:34 -0800 (PST)
Date: Thu, 17 Dec 2026 14:40:31 +0000
In-Reply-To: <ayPJgaAeQI8oU3Qk@yuki.lan>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <ayPJgaAeQI8oU3Qk@yuki.lan>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217144031.1751112-1-wakel@google.com>
To: Cyril Hrubis <chrubis@suse.cz>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] clock_gettime04: Retry on transient preemption
 delays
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
Cc: Li Wang <liwang@redhat.com>, Wake Liu <wakel@google.com>,
 ltp@lists.linux.it, Viresh Kumar <viresh.kumar@linaro.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Cyril,

On Thu, Dec 17, 2026 at 11:37:37AM +0000, Cyril Hrubis wrote:
> Wouldn't it make more sense to change the test to run with a realtime
> priority then? If we run it with SCHED_FIFO it shoudn't be pre-empted
> by scheduller anymore.

Thanks for the suggestion! Agreed that running the measurement loop
under SCHED_FIFO (following perf_event_open02) addresses the root cause
more cleanly than retrying on outliers.

I just sent v2 implementing best-effort SCHED_FIFO (priority 1) around
each clock's reading loop, restoring SCHED_OTHER right afterward. A few
design notes:

- Probe SCHED_FIFO in setup() and fall back to SCHED_OTHER with TINFO on
  failure (rather than requiring .needs_root or TCONF), so unprivileged
  runs, containers without CAP_SYS_NICE, and cgroup v2 systems with
  CONFIG_RT_GROUP_SCHED continue running as before and mandatory CI runs
  are not broken.
- Use tst_syscall(__NR_sched_{get,set}scheduler) directly to avoid
  musl's ENOSYS libc stub, and leave non-SCHED_OTHER caller policies
  untouched.
- Drop the retry loop in v2; if unprivileged/container or VM steal
  flakes are still seen later (e.g. tst_is_virt() currently misses
  arm64/crosvm KVM guests without systemd-detect-virt), we can handle
  that separately.

Best regards,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
