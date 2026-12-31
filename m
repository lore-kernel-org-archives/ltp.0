Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694E9606A686
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 15:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZ0P0YD7
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 16F1E3EE468
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 16:45:40 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 810663EE405
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 16:45:24 +0100 (CET)
Received: from mail-pj2-x0a.google.com (mail-pj2-x0a.google.com
 [IPv6:2607:f8b0:4864:39::a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 0BF91100035A
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 16:45:24 +0100 (CET)
Received: by mail-pj2-x0a.google.com with SMTP id
 d9443c01a7336-2f0f18feff0so42460475ad.1
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 07:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798731922; x=1799336722; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d8m7I34EQBa3uA9rKmdC1DqwCJFfPv+CGwX1jXhuwAo=;
 b=RZ0P0YD7f0UhNcJwntcovMse1h/uFD82c2haH3AVziMf2smUBTKYutBscFElAo5TN0
 cqt9uEM1rPAH72Z8VZxgDj2CvorYAuZBKrpB3VwDNcbobfz6q9HsAM1Bp3AxAfmISa0J
 l1dfj0wGZC2Y4yEVpKnKvqN/08amk59IvMlYYkjebShcvcOM8e1M2uSiY1omTQlpcQpT
 aqILfr4gWYxG7eYbCQeE1rH1PoHqZvLC3dcKaDJih8HqTr1X7OSz0RJ5Bo5SXZ+57HLq
 aGC7NuV4vghKfoQVmw9I1tJe6vx8VPwlpBk8dNTMequTEa7dF+Q4NiiPJzcX3aB8/e6g
 aJig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798731922; x=1799336722;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=d8m7I34EQBa3uA9rKmdC1DqwCJFfPv+CGwX1jXhuwAo=;
 b=jPqhkciJKWcXlT0iIJeh6kj3bJkh6jXuNf7m8qkbhaYSsG5u0iQDEWy4Jj+c5GzSbx
 0eqjJPsq0+aiXLOCDNjbUnHRcmGUFvSpWRzWNRUvPNGArqZG62Mi4mE1awStAQ2i6AWX
 dXCB561kEk87gKvnZE4NcdXHdN+tOWpHURgtNP7arqOb8THpA98F5uNFPvZae1gv1Rq/
 99b0VxAigxW9Y7S03lSZAkjYSIfgP6S2anr+1exqhe8X8X4R/YjQmw6hkbbGi6Yn+7ix
 U9z8XJ7OS0CrsqzSUfc2zvILNrFX0oSlv3NGuAkPM7wGkEveOLDZqV8px/JINbsZ/zjk
 iaKQ==
X-Gm-Message-State: AB4q+uE33R0c4bCigDSEKfF0McogEAc9+u5RIvopItozN7W2DDsW9jVl
 3u7XuPwQmQEEJMWvZLx1dfjHwJHBFUsj89gmni/jpu+V2H38wXcOZpiP
X-Gm-Gg: AZFdTZdxs7Z1zRM1BW7TeGWPEQZrzrCZrDoLIdPriY3Dme2HR7+52yFqAlBX6U4S2UU
 iceNuF1VpKfQQ3oqFcOPYw5jFyLuR2stI5TyiezJfEb824LoUVfQn+bfDN95oUQpGAmX4ooO/NL
 FkhZ5Sy2uKD8cW8n6QAxOSKsxjKaCjZX8gEIYVAcUfuDy1lVEV+8FeDrSP2KmxNjRGxqOhcm+MB
 F9/KTrdiRAPPT2JZ2SIpBzOdULv9ZnMH93KAYO6GCKysvvd1TNX5QxsypFCKnxQvwuZxxgH50PS
 mWBsrxBqcxAaZerpT0tuSHM8DcAWxnhA/LZyGLXOkT0amQMMviZRdxwMBbIyW4mfyzdtqBSa0Tg
 Q5Diq0KpUf/qNF3XvvvFIvAyrotK5fgNyS/MVJvY6tYASaICrFq/R3WcttHTB79/8oK/mDYL426
 wQ3AKf9tFMKHa/n7kuQOsVsgf84VaF2fen/Gtwk20+EnLDl+zesGpdT5nWcMiGwRqUS3B7vOVCq
 eL8iRH+z8A4E9/iLOpOsQoGzKZwVAaf7Fm0C3PRzQ98fPU3xIeVwrCnR59XPD2pD/p64MF/Qx8U
 kC9WyptsfnCNw59twvsNT6R6iith53iWThd8L7BgfSDh7RzuSAdOJs911VTGB7VrGFEx/D228OP
 RPbhNhXr/rO3Tov18augWi9kBR9D09fEeSw/ZHNlkRZapyktMnSuZJ6hnzMcRuig=
X-Received: by 2002:a17:903:1b65:b0:2f0:20cc:32fd with SMTP id
 d9443c01a7336-2f7723a5290mr232483705ad.51.1798731922279; 
 Thu, 31 Dec 2026 07:45:22 -0800 (PST)
Received: from
 runnervmtxfie.rt2rc5rsmgbu3gmsdqbmy0jged.xx.internal.cloudapp.net
 ([52.156.141.15]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462a0f5csm25771181b3a.57.2026.12.31.07.45.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 07:45:22 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Hao Liu <superdudu1120@gmail.com>
Date: Thu, 31 Dec 2026 15:45:20 +0000
Message-ID: <20261231154521.4152-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231092423.3372735-1-superdudu1120@gmail.com>
References: <20261231092423.3372735-1-superdudu1120@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] memcg_subgroup_charge: Fix MIN_CHARGED calculation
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

Hi Hao,

On Thu, 31 Dec 2026, Hao Liu wrote:
> memcg_subgroup_charge: Fix MIN_CHARGED calculation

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
