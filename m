Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060C8606A322
	for <ltp@archiver.kernel.org>; Fri,  4 Dec 2026 08:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAOUxD7u
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 2870C3E700A
	for <ltp@archiver.kernel.org>; Fri,  4 Dec 2026 09:55:04 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id E0F903E6FC6
 for <ltp@lists.linux.it>; Fri,  4 Dec 2026 09:54:48 +0100 (CET)
Received: from mail-oo2-x0a.google.com (mail-oo2-x0a.google.com
 [IPv6:2607:f8b0:4864:31::a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 3B2E41401134
 for <ltp@lists.linux.it>; Fri,  4 Dec 2026 09:54:48 +0100 (CET)
Received: by mail-oo2-x0a.google.com with SMTP id
 006d021491bc7-6f9b24c99b6so200682eaf.1
 for <ltp@lists.linux.it>; Fri, 04 Dec 2026 00:54:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796374487; cv=none;
 d=google.com; s=arc-20260327;
 b=Ixizw42w+TBSfiA8fuOPSEgSyJnf62vBxyd01xCZcVcuC91przKHVzJkquWS5IYeuw
 c5pDtfCqacQqzoqhcTf9pO/KVPeHQ88gof3vU76y/xjA/Si5t5JcBl7Q6uv4S3FJ9GOf
 yE57jAUsZ4/qnw4jD4ssxNHywsvNAkBwlYvKHFSQxFYb6ESYBJAAz9E+UV25s6r2daE5
 OJBvUvOUhnXHRU7uB2B85/mK5TPr9xwaeImXN//pKgJfeqtC97X9h3Ga/i7mP6/rYtDt
 dcBxvMr8TMsJUUNvZuLS9MXqNbaKcS6RJz4Z4hOxMoxyloABxgYUaumVlkAvurH6S24t
 hcVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=BNgd/3j9R0WSFvRHjNXgWY9oapEvNZM+owwHhMM+DIU=;
 fh=2e9q7n+ft6ngx5PedSq7tP/lyzvF/oRsjf+05UQWDMU=;
 b=O/BSJR45X9fDscMktdw4QoeszW6TrFSmAU3E/4zzL6EeCTXd3ofcpVCdoXR2iWkNaM
 gK1b9xCAJesH+Ll5ns8KCi75FlwF7cPaOfe/pq9CrE3Id40ZDHIQQZkmz5TGudzObBCF
 BXX21Mblrlw6LoqJVX4HfPij3B1Vn1DnUsWd+vdg2lCs1Egi0OJJPaMo/UzG5U7Sn5SG
 S9niLobEm5Wzh/6heTQOjE61Z7ElnDoantcgoe6JTHwEGSnTqDKuXztqrLIZUeea+hQp
 QDIVGbEi4DLVWQAuL/K89a5z0WNEjLVzbC7ZAkct8Up/8O+P9jNYeQYZv8kgqB9GIKWy
 SnqA==; darn=lists.linux.it
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796374487; x=1796979287; darn=lists.linux.it;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BNgd/3j9R0WSFvRHjNXgWY9oapEvNZM+owwHhMM+DIU=;
 b=dAOUxD7uZkA3fn1tSnA7986shMg62pcYxoZBJQ9cNIy2TgFVjF9f7zjiq1IGo4dXtv
 cnggMWvSSpZZ079Pmpz+Y3tMxsvP6WOkpwt8plALKMA/AtolEYtAlK+8Ks8vID8eOwMD
 52PxHLOQK54XHLi5smC4Rf1DDav5TccVAsT93cjeTO4LazF/13Mtyp8lawEMNmB6M8r3
 kNjQSLHjKe7Ha33s//hjCdp410g+/GKXSE69m6bASv4k94GwYkesdpA8J/RZ9LbQ2Lee
 SBG7MR3DJwWB48hcc+IgmZqjwRWRS3+i8q+AYNS9S1sY+FtQNArFgCPO4O8FaFB3g8ko
 J6nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796374487; x=1796979287;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BNgd/3j9R0WSFvRHjNXgWY9oapEvNZM+owwHhMM+DIU=;
 b=rEijDqziS1bU6u9CaKonp66Dtp7yOPxj+bWZb+NzFKmrIoNwVYQHSXOst4qXVb2tUD
 dJHLqWIWx3chWG3MYSaguWEX49WmTPEkF1emP8WNaQm9OezrK0XKYS/cmQUgvuuHHhTv
 JFmCqkJW23so/dtDgBw2uHcjBttZbzyF3IoHXqLOvQ532UiXqMKD4vSEQ81V2SGOdYcb
 5Cc67F7zOyszIFAVrDygMpDqC7x3L8NvuAvrJrQyBKw5lmG3crAMg9sbRx+ccHWOMJIC
 +kcF57T3FvomrHQoWBD8l22UcqXhPbgbk/S21vjFcMJim2hu58Emgr0nmgXUEBlD0NbV
 Jlvw==
X-Gm-Message-State: APuU4Z+uwoKRkqLDvLsIEks30kaQ3XHecQX4TgH1CV5wBu2jF4YWI0Vs
 e+LF0hPChqzsETFRcvljXLkrZ8h/RiXMytLmDYtOW8ufp1yBT9i2cJTII0LJOVJOJtwJz5pwxco
 /dbjDeBfgybI6MQzjvNEPVutZIppjWNo=
X-Gm-Gg: AZFdTZemoPwEfaZEDJfnxuyBlIDQ9zTFPRw1+yI8YhicIsAZmQWDpGgSWyEkN+Tx8Mp
 Q+591e3cDTkS4qkUtjXTWe7ciKE9xFzle8nBJq/N3sy1tDxLFRNx6UHL/kn5hcZswAqmPNgJV0x
 /50Hh+XqG7+jnrdZX8SRVZJmQxuGV7k3j2FIuUnrgXv28N813ABROEBIa2EyaW6QRxH7B/563za
 RrAZtgvSung90WDmvLOt0s1jidbb1D83N03JADyM7/dYHx/EMqQvvyqknmzWa3SFvgrefQbj6bA
 NwaiKvYxKr0+a5mqwQCSpesSVebP/KE7AOTnN8mFoB8uvatYpeu3Nmm2jO4EiSzCH/GE+2Jbvxt
 lIrs9YLJy6C2uzd5J9+nNo6OUYIWNVVg1coyv2ZCerpRcbiPUeuMzw3EepIWUCYL/6OUOb9Lt3l
 NtUa0AIagF79qLIyzf1R9pfWnJnvABUa8cm8YmpXYrxMOUlwq6BwivHxlQo8bpOJr9T4XcJYu7C
 A==
X-Received: by 2002:a05:6820:1608:b0:71a:ee31:7b6e with SMTP id
 006d021491bc7-71bf208178cmr995341eaf.60.1796374486795; Fri, 04 Dec 2026
 00:54:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124061814.271452-1-jingxian.li@shopee.com>
In-Reply-To: <20261124061814.271452-1-jingxian.li@shopee.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 00:54:34 -0800
X-Gm-Features: Aa3M54qB_xYBAkvHET5SRoyrnfjxaDFTA_8Th4JLuRheuGVQ1dw7ux-udBWZo18
Message-ID: <CAGEkeHf3EpHHCha=e4kxQu8-E_dc0Mp9CtX-+KHr_6FzajPE4g@mail.gmail.com>
To: "jingxian.li" <jingxian.li@shopee.com>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] syscalls/inotify13: Add the linux-git tag for
 rename event fix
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

On Tue, Nov 24, 2026 at 02:18:14PM +0800, jingxian.li wrote:
> inotify13 fails when adjacent rename events with different cookies are
> coalesced. This is fixed by kernel commit 581230d2ec3c ("inotify: do not
> coalesce rename events").

Right, 581230d2ec3c has been in mainline since v7.4-rc2.

Petr, this is the hash update you asked for when you merged the test:
https://lore.kernel.org/ltp/20261104164348.GA396365@pevik/

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>

Thanks,
Hungyu

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
