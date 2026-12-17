Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C67606A329
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 15:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=a7It2Zn2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i5pRLn6B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797519653; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=akzuCkvkBkvOqN3VXBRVL59iZqRpCOG/k3DDdMKPvNI=;
 b=a7It2Zn2T6EcRNKOgGyQI9POpKXIITFoXQrGxWaBtsvDl3omVqyGepXZpd3kHYAdzPUaE
 T109zXUj1hSuDuvlxz3PWGBZniru3KFLuapmUzCdpTauOllvx3mYyaK+ovb1iCFXBn/rgC1
 FQLgcPygjsez1pwoVmoCHOM1TDEEyg4=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 4CD183E9DB3
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 16:00:53 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 041A63EA018
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:59:58 +0100 (CET)
Received: from mail-oi1-x245.google.com (mail-oi1-x245.google.com
 [IPv6:2607:f8b0:4864:20::245])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 7EC531A0020F
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:59:58 +0100 (CET)
Received: by mail-oi1-x245.google.com with SMTP id
 5614622812f47-5804343488cso1458575b6e.1
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 06:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797519597; x=1798124397; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wtA7Bo9BZEmTSHqLIXgeQGhs6iCfR+mt512CUl4wSbM=;
 b=i5pRLn6BqhIxoH9K4iXfSHXLq3t3beW4aRjv9jabpN5Ka3ntZ7iHGPSiFtG+/d1AaE
 +2n7G6ubZSo/t80dapPWJ/sZ6a7TegdNW8JXUjWbsWn7ufilTXhjw3XcSzS0yxwIpPJg
 ecXMh+sAMtsMXB/0xGTM3fHPTyTiM5JihPST4EKD2mWADHzxPuh+4NAUnYAW2xU8SN/L
 AwwR4hYRUq8p5R4EaWNt/DUSWs92nS90lxO+6Sp3i1/HrG5cLwFZx5t6FKjbB6EGa8ZM
 nrvJzCF+kZ2acb3YdHg8DCpiE1MZbKXYsPe0wHQQd1hUzk5Fw4itDk5zkqMTHcp9J1st
 vjFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519597; x=1798124397;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wtA7Bo9BZEmTSHqLIXgeQGhs6iCfR+mt512CUl4wSbM=;
 b=JXgcC/85DephmZqS78w3OjVzgQ5OQY6xsK6oHrq5DXBSbm2UulAObR+n6EFrCI2K7R
 VlW5qZNrf1sV1uhibQJT8tcvUzESFw9a92lLKTcX2csq9VSFyBB/xkfUOgEcXWzJV6iK
 KDsSZzA98Iq6ANShkRbkSTneqrwn/syQ4VjvInr/Us5HZz7knUzAkBkP2dXPER5D/HW/
 RY3+YklKwYwd8bSYVBrzz1fKciIganU8m33KBF7V2bhlgaYY8gpdxGWsWuDpLpVR8d8s
 TEHC0TO5nXEf8WXpaJpa7adV288iG9B+qrCLS8Z9lKBD4GqIJJbhrQBtboXV02b/erRi
 z/3w==
X-Forwarded-Encrypted: i=1;
 AL+hErFT4jEh7e0YqgP/6v6LH0DAf3DCuk48FTLXH5p0oHRMHelE3qK/o3BFB9mFzIG2OEkH5Ok=@lists.linux.it
X-Gm-Message-State: AB4q+uFse2Hw9Wg6vEuRnnwOpIn9BkwEBj6RcA2uMpT8shhIA/rzhtDC
 XXZk8ICgPj5djRmbpQiaTL4UNLXQAEAk2cYOMuVNJGgHFUwkG+Ei0Kn84Q8pRV5HepHL6cRyXNu
 KRA==
X-Received: from jaav7-n1.prod.google.com
 ([2002:a05:6639:1c7:10b0:624:d509:d110])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c122:b0:4b8:4703:db8b
 with SMTP id 5614622812f47-582536db3famr2093362b6e.20.1797519596683; Thu, 17
 Dec 2026 06:59:56 -0800 (PST)
Date: Thu, 17 Dec 2026 14:59:52 +0000
In-Reply-To: <20261216124657.GB75812@pevik>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261123123351.1496233-1-wakel@google.com>
 <20261215143238.2954725-1-wakel@google.com>
 <20261216124657.GB75812@pevik>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217145952.1775112-1-wakel@google.com>
To: Petr Vorel <pvorel@suse.cz>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] inode01: Resize tmpfs mount when block limit
 is too small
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
Cc: Wake Liu <wakel@google.com>, ltp@lists.linux.it, kaleshsingh@google.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Petr,

On Wed, Dec 16, 2026 at 01:46:57PM +0100, Petr Vorel wrote:
> It looks to me still quite complicated. Therefore I posted a patch which allows
> mnt_data to override default tmpfs size. I'm sorry I have forgotten to Cc you.
> WDYT?

No problem, and thanks for checking the f_frsize details. Agreed, your
series is much simpler, so let's drop this v2 in favor of it (feel free
to mark it as superseded in patchwork).

I've replied on your series: patch 2/2 looks good to me, and I have one
comment on patch 1/2 regarding the MemAvailable check.

Regards,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
