Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B11F606A31A
	for <ltp@archiver.kernel.org>; Tue,  1 Dec 2026 05:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIsF+IOU
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 8BE563EBE6F
	for <ltp@archiver.kernel.org>; Tue,  1 Dec 2026 06:12:53 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id CDCC03C00EF
 for <ltp@lists.linux.it>; Tue,  1 Dec 2026 06:12:36 +0100 (CET)
Received: from mail-oo2-x0a.google.com (mail-oo2-x0a.google.com
 [IPv6:2607:f8b0:4864:31::a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 21FD21400044
 for <ltp@lists.linux.it>; Tue,  1 Dec 2026 06:12:36 +0100 (CET)
Received: by mail-oo2-x0a.google.com with SMTP id
 006d021491bc7-6f9b24c99b6so3400268eaf.1
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 21:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796101954; x=1796706754; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g2mlBhbEdDJ75bkagZDRR9P8UqrhiO+OEKq0Daxhhfo=;
 b=HIsF+IOUl2yO7smU5gx+ukdcaiGYn7BjcjCFf/qsrGaR8Y7DdrF8cYmprg1C+ISINJ
 XcouEuUBVlbNoxB0iQSTvCFBMg9MwxYbRldXvmOoUYeoUOChX7+QoCozYzenczcd17YX
 TvQC1IdnWHaPohTkcChPOk+XUzBCdbpCumWdpfx1sRzhgGLilqOwLb2eUxdpATYMckcT
 wFWbPrk8+g4uZL7N63qcax0oflWFqr1Iug9YP9JoqXdBhXWiiET4zfWNpOBGc/PI3blS
 3OtP9GCdFbch4dnUB2z44hEN7KyUMsmZdsVIrkyrj2hbiB6pT5YoWZW0wWHlLCYUFlfc
 BeTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796101954; x=1796706754;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g2mlBhbEdDJ75bkagZDRR9P8UqrhiO+OEKq0Daxhhfo=;
 b=xiF7bXFlAQUhaVhGQTWjEq6XNQCeXic0VNdOVwaKTfz8iwGjGaCqAeB07cQJY/Wf9V
 v7tBQu3CdpwGoAH/ge/Y3Gn+93gqPh7G1W1YDT4G1yJHDe9x5iPLsGukW1JCFH/zw7d5
 WHyuKnD342pYlI076N/7/i2maeN1SDHilR21s1yEvhu/fsfMN6R4TD1eLMCg/K/Uwmp7
 5xjjn9nrbLKASu2wCy60n43wj3fE7IOulOBL9hqi2v8TUclM1qkWUvZjwqtAUqVP6fmH
 IY464fi1aRzt6VjRlgNz1MtX2NmUPCthprrQNZe7v9jTwt19+sYw8wUnSg55gz5Hbd+Q
 imOg==
X-Gm-Message-State: APuU4Z9PBH0QulhCrMGAHSVJ48o8KQ0ziviZUT+qn6IgNrJ5dpUwrmD9
 2+ndguH2rcai31J9Kwf93XyvdTGG8G70SKddxiQIiqbR5bfCXvP7CPaD
X-Gm-Gg: AZFdTZfMwUN1PGNR/e23nz6QxfnwjR8q0zT4CDgPdXJNGl1g5B9qgyxIM/7HkQ2H3Kt
 jfk8oAUGMMAX26pHmZSramExxDVEYBMbiWgQALxVXTvz48HzvOVBTYeoKbfPhYZ3YIoNgDjsdSf
 bgy2wu2lTP14pm0qAo//hTfbZdwF99h96Rb5fBpchH+l5AAFSpqmMeRdJjC9kg76HxrIFZIaWGn
 AUBd/fXDeZjuRlyasP6278pthTR+Z4nKpXIfjdqp/gkAmeRlFkDDPsGVzBB0QtakHIhLZey7ygZ
 Hg56ouwBzCE4i2p7VaiAFPfxQbYb+Oh9c3o7eSyx8xX/Ix5cSt4A9eGek7zfwDuG9x9wFP0a2WO
 0NfViGMbjk0vdc11iptm2xyQko82Nk3xLM5LgS7y95vjvpTwZHUCwGvd/1ROmKfPw5K3FP0SNwl
 S6ZVw4o+MAaSxzKpaOvcv5x5M8U0AfL2UYnMs2adIQx5Bjjkf/LO5PCWABUSW6xsJCFxojS0C8s
 OoUboHwby7YZz6ASGEq+N/WD1xIWJNkZSbnKFhAaYQg2OVSXr0O4zf2QVpixbGCfZcF0i3W2QOX
 /uLPssw2C4wG433Ufw3iFv/eVxkoa6u8O6CAxn7xMM9Jq0lLPvafFWPXKg188bur2cWIWE6EbOC
 rvbdb8sa9Ys2oAFv5jQgqa025r2GGJvGI9OsKL0M=
X-Received: by 2002:a05:6820:1c86:b0:71b:790a:9eb0 with SMTP id
 006d021491bc7-71b790aa358mr20299683eaf.82.1796101954545; 
 Mon, 30 Nov 2026 21:12:34 -0800 (PST)
Received: from
 runnervm3lb7s.lswfeasyekmutct5cxuvijimua.jx.internal.cloudapp.net
 ([4.150.62.86]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8631670c44dsm24644295a34.0.2026.11.30.21.12.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 21:12:34 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Stephen Bertram <sbertram@redhat.com>
Date: Tue,  1 Dec 2026 05:12:32 +0000
Message-ID: <20261201051232.3999-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130160027.2552943-1-sbertram@redhat.com>
References: <20261130160027.2552943-1-sbertram@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] crypto/af_alg09: Test CVE-2026-52972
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

Hi Stephen,

On Mon Nov 30 11:00:26 2026 -0500, Stephen Bertram <sbertram@redhat.com> wrote:
> crypto/af_alg09: Test CVE-2026-52972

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
