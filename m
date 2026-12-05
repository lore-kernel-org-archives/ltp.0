Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B56F606A31F
	for <ltp@archiver.kernel.org>; Sat,  5 Dec 2026 19:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=No7mOahA
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6FD263EA6EF
	for <ltp@archiver.kernel.org>; Sat,  5 Dec 2026 20:38:08 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 46C983E6EA4
 for <ltp@lists.linux.it>; Sat,  5 Dec 2026 20:37:54 +0100 (CET)
Received: from mail-dy2-x06.google.com (mail-dy2-x06.google.com
 [IPv6:2607:f8b0:4864:36::6])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id AA3BB100040A
 for <ltp@lists.linux.it>; Sat,  5 Dec 2026 20:37:53 +0100 (CET)
Received: by mail-dy2-x06.google.com with SMTP id
 5a478bee46e88-386e226acaaso1050161eec.0
 for <ltp@lists.linux.it>; Sat, 05 Dec 2026 11:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796499472; x=1797104272; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bCkAgCz2KAvALKnNtFd/seXNUuGgHgI0P4HwHyQSHio=;
 b=No7mOahApMIQq8zsK83VGM0SfxiONesiHkDLCSsBCt7+iLN2J69fr1SRSHKArt/sTk
 iz1SHiqfhsAk4OAIQbOdsMNqAosK9M4j13hvN1RVkc+4//tett9YlwysGeiAMUTSRX2W
 odAFVch4CgztBkEz9E6aQ86a2eH+iV/QPPc53VGBUd2LSdfEAsScGc96BUvNgw6rU1wP
 9fKYvI8J6BiSs/WHXdFDSI40hsNRgSlnaiZdnaEAWC1Iw24NomiYjplK+sAMQDjdXve0
 0ggD2q4c63URCjuWoh79R6zi7dZfVwdzjHxB+X7W6yYtX3kbJLseCLyYWHBtYk4UfR4O
 WGJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796499472; x=1797104272;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bCkAgCz2KAvALKnNtFd/seXNUuGgHgI0P4HwHyQSHio=;
 b=FixzEdWxe8BiHqy+Mp4dEK8/xhea0ReWLNaW2J7DXYebxv9xNcGN9QNzRSRnGzuahm
 9NMto+mdtT5RClI/uhGCUYVnUsOOB6wSwgCJm3+YE/lTw3emxtEvmomy3gB0gbKFitQ2
 pRRT2oWq+6w3DyqL8tYwn9kqPOTPJ5iMk/P5nrqB4UqFLA95cwU1q11aF5VFEg6esPl8
 663Zxw/g4lm7B4sZeFDZdNKn4hQLhNUFTJ2tGgc/NUSfe/PiqKsaeBGTWgEukSiP6Mr2
 jPOxdRiB2ZRlSz2zjoMb6wxnwQQgN0RKuZmX/rrc9NtzhY3hEpdu0Ls+8g+00Z5hRrgK
 bUWQ==
X-Gm-Message-State: AB4q+uFxR9J5jCijIMJAyrEk4lkdl0p/bnoPGsdSteI3ZZ5Fj3wTXsCS
 WdKqHthHTsrHhTnu8tSASMJAB6Uj7A28p4+OU+3VrJaU3M5MmTlnPfUB
X-Gm-Gg: AZFdTZecpdLZlAKs+645zFixSvparbPgpoqSj/MYsKrhxgOYS6DF20fN0kqzf/nXDlJ
 BznnDl4KG5BP9+xuwWsY4AK9zDbIC5tfrWmLNoMKM+Tdos5ARO0nUiYm+IUde3jsuc+RKjQCjO5
 dm+jtomIWK5W6S8iz1Z55jsN0XhSoB5350T+jHq4T5nJDj6LLsq4Xu4puun6FZMTBc/5hCzAFep
 ZR+VfB6c/vbp1PMwfRkg3/4qONRvRA6cGEQbALx0KV6UPvTJ86dnm/lUcSpuwM3LU6roGTVzthG
 HIYYmKd/5i+N1OLixwinwaIAGWG7GdtKy0nlv7QKUQc1WOLizn1w9j5O3B+95vx2RU55XcVkHGQ
 w0KUnLCsC3QD7JhL2oh9ueC1/CMvvX2O/HAFk9otpdN2NTFZgDcLqpwm2PBgqfeBwXyFg4Et/Be
 PQM9xZ55LvQgojsMEntWoQ2HYOHR8JQDBtQo3fyLXVN3kmLst+m1OEOfHVR/eCjdFLWoJNGLekQ
 WXP1SKReroUNHxZmh4HtTPqMjEu5Zcr5nnySB/OhMo2pDSAmyztMkE396nweioLxtS4zY69bVrH
 FU5v1m/0IlR9CsMY6XASKvb23AGtiREn2ttUIebKpQ4R1kFmL/wS/ywDqiD/ss66ocgZ57yePLv
 9LEsjKWLCdiO/qiVckPIZnDLSynutNKLbqbK0Rk/lvQ==
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id
 5a478bee46e88-387702af275mr955205eec.18.1796499471917; 
 Sat, 05 Dec 2026 11:37:51 -0800 (PST)
Received: from
 runnervm5g69j.hu1h2pnyz1oe3a3ckbaah4oxeg.phxx.internal.cloudapp.net
 ([4.249.19.202]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224895asm22056031eec.27.2026.12.05.11.37.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 11:37:51 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Wake Liu <wakel@google.com>
Date: Sat,  5 Dec 2026 19:37:50 +0000
Message-ID: <20261205193750.8784-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205133705.1004549-1-wakel@google.com>
References: <20261205133705.1004549-1-wakel@google.com>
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
Subject: Re: [LTP] ioctl_loop05: Account for backing file STATX_DIOALIGN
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

Hi Wake,

On Sat Dec 5 13:37:05 2026 +0000, Wake Liu wrote:
> ioctl_loop05: Account for backing file STATX_DIOALIGN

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
