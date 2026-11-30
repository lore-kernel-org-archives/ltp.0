Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFB7606A320
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 10:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=Pg0RwOcL;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W/9KvgqT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796033233; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=XuU8i0K0S7aHsO8gvj4xS/DNbXrArqTru69aodQVfhE=;
 b=Pg0RwOcLwVUfCRJt6It7s3Kt5hTTvw1MLVc6ah+qri2kgXf+GZzTC/hpVAL/eym1+x0jC
 7Zjp3E0pxsjnDQLmVPuUF9Ln8kRaqBrc1Lf0XXzwjjnROxfvha9NkpCjhaGhGJfGfOW3Tki
 PSeEdM/snNajFXyFm+j0BiNSUbzj8LI=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id E1E5D3E8095
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 11:07:13 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 2055C3CE1E7
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 11:06:52 +0100 (CET)
Received: from mail-wm1-x347.google.com (mail-wm1-x347.google.com
 [IPv6:2a00:1450:4864:20::347])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 198F0600677
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 11:06:52 +0100 (CET)
Received: by mail-wm1-x347.google.com with SMTP id
 5b1f17b1804b1-4bb66fc3aa6so84339585e9.2
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 02:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796033211; x=1796638011; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QPmHSWAgAGaN75aCMmC9vZEjb9yRtXMceE4W6LnpZLI=;
 b=W/9KvgqT0d6VazGtlXyhSHKKJyVQ+VmRN2REp/sTcWY6hyb4+jY6/X4Ko4dwPMYuUI
 UgD6Vv0flrHB+zZd3kKjmym21hPwTSLgbDQTFcnUY8Q0+IctOa8HuVrnaO4EGeggQm5B
 Ng8NWsTJxV/93jlAc7+HvuNRAIqWBW5g+EtIOTeT+Q2W7lNCjwz7LSGpzWoINNdgtt4x
 n7xltmK/3ks2kGOMpT1MpdRePYRDrPq++i8j/tOjlxZT7/oZZA//w48U6jCyD/HsVsoC
 mYoveDk20QJYj37GzRC626W+2ttymk8BtEYck+Q+9nz89X4LHr/IINouWfsr8Ih+BVrZ
 ++wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033211; x=1796638011;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QPmHSWAgAGaN75aCMmC9vZEjb9yRtXMceE4W6LnpZLI=;
 b=qswE/Bl9evbCDOaN7PxVOpzzvsi5mu/D3JBj5nVJ3onDG2A2tZKlahUFOkj3YUXj3q
 6XmMeAJQjHyHo9PpuYjl7Z8l+pHpsAvyrMNyEHzhIHx4uH35lJ8g0I0LJ9OWE33Caty5
 /UIKfE4vUDtXoewxC/mnk1zNyyfQiR5qCJ5OgBBeQX1XZzbL8oZh0jUrBTg4YBcMIi7R
 TFBdGSmM1IlmlwlMNR9F2Fx0Wm7g9Fm07d0sGmZcw+FlVX76vp99ISqAt5uQZ/K4DwOy
 wW+zz3BtrEshFjvm2jLkP4h8UrqFwVpToNRiGMbPPjLdtFy6ll9o7MlO1DZOxSc78MCy
 TsRQ==
X-Gm-Message-State: APuU4Z945nV5Y3PO6Xws+SV7HtWyePGWUAOnEApJsthwmuRLa4ETy4jK
 RdLSXksMIIo7/rYP8h6wwl2Q0mpgvjvUf5QY4ebICGZlcj9gVOSL+wmKr+XsbO6WJghNZecIpEE
 IUt20ROjYMnX0gHZC9+gDcanztZrMCjMI3lnCK8Tquly3VXUNiQ727+XtzMHEDKDzpYT6RGJ8KR
 5az/PoLrt7knFeJ0SBUFXmoEGgL0IoYSI=
X-Received: from wruf13.prod.google.com ([2002:a5d:4dcd:0:b0:4a3:f307:7cdd])
 (user=hmazur job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:45d4:b0:4bb:5df4:685b
 with SMTP id 5b1f17b1804b1-4bb88926da4mr669563505e9.23.1796033210870; Mon, 30
 Nov 2026 02:06:50 -0800 (PST)
Date: Mon, 30 Nov 2026 10:06:48 +0000
In-Reply-To: <20261120093444.609481-1-hmazur@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261120093444.609481-1-hmazur@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130100648.815038-1-hmazur@google.com>
To: Linux Test Project <ltp@lists.linux.it>, Cyril Hrubis <chrubis@suse.cz>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] sys_cpu_topology02: Drop upper bound on core_id
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Hubert Mazur via ltp <ltp@lists.linux.it>
Reply-To: Hubert Mazur <hmazur@google.com>
Cc: Hubert Mazur <hmazur@google.com>, Kazuhiro Inaba <kinaba@google.com>,
 Wake Liu <wakel@google.com>, Grzegorz Jaszczyk <jaszczyk@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Cyril, Petr, Li,

Gentle ping on this patch -- all Patchwork CI checks and the AI review
passed, and it is currently waiting for a maintainer review/ack:

  https://patchwork.kernel.org/project/ltp/patch/20261120093444.609481-1-hmazur@google.com/

Please let me know if any changes are needed.

Thanks,
Hubert

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
