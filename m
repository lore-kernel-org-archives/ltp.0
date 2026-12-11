Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C38606A31A
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 21:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLq0AyRi
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 5F4093CCB68
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 22:35:16 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 61CE33CCB68
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 22:34:59 +0100 (CET)
Received: from mail-oa2-x0a.google.com (mail-oa2-x0a.google.com
 [IPv6:2607:f8b0:4864:30::a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 336092009FA
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 22:34:59 +0100 (CET)
Received: by mail-oa2-x0a.google.com with SMTP id
 586e51a60fabf-4c0ac0ab3baso227716fac.0
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 13:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797024898; x=1797629698; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d0n054V3Se9RfS/BwiUvj/R9FGnMat4iWtpi+0/WI/c=;
 b=oLq0AyRi6CVm68gGgcKnsFrfMbQPjQBuxjlHiU4Uwxh0BNxw20KhHyh+7rqlwDJUGL
 ecOIxI+S1sUbr9+vq17bozKzA9qDEMcJTdJcbTmIUA81J6OdO6JIpeuhHs9w9NLNyrA+
 rzkY7MzSTIeFEM5Y85JBSMFdi+xXzUWXClDGeo/YPrKvX5gK5ApXCbrArJ77KA0pQFLy
 6GFNNZequgLcaXQ+iUQ6jiZztW4pRXZ/uBah51i6p6NQ4omljECtNDBDwuDkhefcU7+5
 Qx8LEWv5SdrvBpY4N14msWn8OKGyVcWqgnQSmhJJr7YujSLRZvkApujE2FRjv6Owljj6
 JwKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797024898; x=1797629698;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=d0n054V3Se9RfS/BwiUvj/R9FGnMat4iWtpi+0/WI/c=;
 b=cHIGjg7hmU9lMaLPSDcroikg7wa5Qjo7aUQ33IyXd9BI9Q0gsklM/b0zmmK/YWvLRu
 zGDJDTFgi85PKpCCSHtXRF8xGlApXTOOyVT2v/mNHhED7OJfQ2cCvYRMSZ1bYUbOWaOp
 B/3tXum0EUAs8Pk0IFSqyvFS4BMeSSwPP3+A7ZaXm2RiOvS9mDbDxGwbdxUnRRPQN7w4
 IDTnIwbLKTO6B4mrxUwt5r7nq0Rcs830HTdNtGwY4YY6JktJznrNgDol4BeaRf5h5NGb
 NqehCtMIDBiSjulPHnRLXC6TFQmiNAjD5CHRG+mH36lU4kl9TEXsXfeN071ghs6Jn4WY
 XdlQ==
X-Gm-Message-State: AB4q+uEK5bXWQzoNZxQjq41VGX9dJKkuEK303umxX2503n4x2mGB11l5
 4dUKFp6l9olSlbXLbYbi1UGhnU2ewDMY9EvY/s0kz9WrVv/c9jROVPOe
X-Gm-Gg: AZFdTZfluYWj/2NlVDh0bEFn9aUffad0ZSy3HLA99ZlMzt6CYxFUAEBTgijbnMs4TVD
 wnLa4GKan69aDeHoZ1csHIBJu4pl+kTpXDAfl346agnbwWXlPF10reM4W+6DRd0spAjebVkpel9
 wXFGOQ+nx2P8gW5hUjsGmg9G8wh7fs32iEwCYanJ+2fC5dc0OxbShtGIqy/VYowV/dwBxW+WQzX
 7e5WTReSQ3KfvBIfbXlO7vUIfDITWYpkx1pt1WUxeF21bvvx/yuSkoCVB2l261eKjQPSoR9n09g
 SKG+rP98X3FnqHrKZGT21Oy8w34L1RlP4jZNo8odSvInV4xGSvHVOdSfVQokPr1qTtClUqlu0AB
 0tQS9S+AbtQtI+kG97V1HnsuMOWkF9GE7YXP5i2D4p16BFzjbawkkVUAlGXs0WfmROV3b6WxBGE
 SLITDQ8eqJ47VhdlcA5bDSeyLEmiL5nDG28IfKmZWUXpdRnewv4dWlRVpYb4weIjrtqSoHwlsck
 zyoNva/3OjvZMVW9BG3KVdBxu/p2wYfVr0J2mLCVgySs7byGs06lTNh9Mx2zd8X0NLFutjIv9j2
 eKi4Ck4pdtDzMY1mi8BH88WzFN3axVWEMQvUfFaI3Pxo/p7hbfCvxFONouXbXyOUJmoMjwgttrc
 GoPUroleZap6hPb9oZOgVXm+kmVimqOD3SDci9h32+g6deQpO1inM4MAN9tA4eg==
X-Received: by 2002:a05:6870:2183:b0:4bd:f503:b00b with SMTP id
 586e51a60fabf-4fac4d2f674mr3436889fac.53.1797024897816; 
 Fri, 11 Dec 2026 13:34:57 -0800 (PST)
Received: from
 runnervm5g69j.dgehf33nwgzu3h0izwsgvvwh4h.gx.internal.cloudapp.net
 ([9.234.23.130]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4faddbdd9desm2947511fac.8.2026.12.11.13.34.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 13:34:57 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Wei Gao <wegao@suse.com>
Date: Fri, 11 Dec 2026 21:34:56 +0000
Message-ID: <20261211213456.4431-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211063543.12918-1-wegao@suse.com>
References: <20261211063543.12918-1-wegao@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] landlock08: Fix sporadic EADDRINUSE failures on bind()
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

On Fri Dec 11 06:35:40 2026 +0000, Wei Gao <wegao@suse.com> wrote:
> landlock08: Fix sporadic EADDRINUSE failures on bind()

> 1. Server reallocates addr_port:
>    addr_port is determined by TST_GET_UNUSED_PORT(), which opens a
>    socket, binds to port 0, retrieves the port, and immediately closes
>    the socket. This unreserves the port back to the kernel.
...
> 	/* verify bind() syscall accessibility */
> 	if (!SAFE_FORK()) {
> 		ruleset_attr->handled_access_net = tc->bind_access;

TST_GET_UNUSED_PORT() returns the port in network byte order, whereas
create_socket() (via tst_init_sockaddr_inet*()) and
apply_landlock_net_layer() expect host byte order and call htons() again.
On little-endian architectures, test_bind() binds to the byte-swapped port
rather than the unused port probed by TST_GET_UNUSED_PORT(), which can still
collide with an in-use or TIME_WAIT port (EADDRINUSE) or overflow in_port_t
in addr_port + 0x80 when the low byte is 0xff. Convert addr_port with
ntohs(TST_GET_UNUSED_PORT(tc->family, tc->type)).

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
