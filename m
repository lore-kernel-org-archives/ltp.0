Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1689A606A332
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 14:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orbjWqKi
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 2E8383E92AA
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 15:30:33 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id CED9B3CE1E7
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 15:30:17 +0100 (CET)
Received: from mail-qk2-x09.google.com (mail-qk2-x09.google.com
 [IPv6:2607:f8b0:4864:34::9])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 69A74600841
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 15:30:17 +0100 (CET)
Received: by mail-qk2-x09.google.com with SMTP id
 d75a77b69052e-55bb709fc85so16358541cf.1
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 06:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796049016; x=1796653816; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V+oLlxJmqi3ZUZ7F5luXsk197Tascz9osuOdq8M+xcE=;
 b=orbjWqKiZxFGHYM7uya/Smsq6+JiJZyhW/THljkcAf6DM9fCaHoG0bZwXqhJ5XB3aS
 RKaDJFwwC3oHG9QIsep8GWeSlIPp+3Ka/jDPzjQFjBhuudaic8tE5VxflHY9I3hhWbha
 Blu85IfFilGINiCICwIm1BHmNxYXPIlHMxTt+YnUZ00x15Ri99KsVf5RGdSLa1MQhZbt
 WJIo8hxEOEgcyU0Ictu978hWh+0s1ohe4ei1k9GpDAhmfMje+FVpqCBsR6rAsRMz3wwE
 yDSB313ugLRnsP7c36TWFF/tCa0UiuD/wrkanJq6nzU3PuIzaMHqCPykwLIRyhixptRv
 7Nug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049016; x=1796653816;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V+oLlxJmqi3ZUZ7F5luXsk197Tascz9osuOdq8M+xcE=;
 b=YKHpv760aGz3YUlcHARqgB1y66RlSawxnoRcw4350WGPfl/5R4PogQhQqoX1Io1bov
 wZTJ937WCytAScGv1Onpp4d3i3DyoqC2YwcgGiGMVMpWR8jRnK+85ysmcDD2lHF4RP/P
 eDVlrr+K4XDl7PEZJB3TvbAQ6zuEvJOZsgj9VpPFUmpOin7ZhGXMCWIkJwBnbVRNycR9
 2LkG48MWhSQhTRKfV6oDr68LzkADRen+mPYg0ys2VNMBtOF2ubAECIhozGMCelR0O1xV
 aaFXObcuMuykGotv1Ud0eR+xP/gUUO7a569LXocO29irBhPKT4Gc8boJqFYrQ6/LUN22
 qD1g==
X-Gm-Message-State: APuU4Z/eJVPAP/DCmF9Tw6mYWAkFW8ucILw4dWmH6NHOe1vyR5IBF8/b
 9qP82ecJ50/EWj7m6dHjYFhhkmkryf3rJ8uFLrV6vgrLyYEG+Wo7ZvwQ
X-Gm-Gg: AZFdTZcoMLPbuj8/J0nXTSgnLaoNK8iqDB/w3z4u9S1myywr81ecm1T3ALA/MMJWDae
 7HO9JZB53SAZGH/FWGLitv2+1UzrUnGMCLd3zSOJ1qgqqcN/ok4QfWf32nOc43zP/ioFArDd/90
 zemvYOpzfWaF/n0X3/eCXJVtohJmSc3vnoUhASo3fg1C7ez/MSut2NidBPBndHaqesznCfmf1e3
 ZpqyMWJlE0WmATGPcdSs+SXG7qLScWR24k43aca3ZdQqiNeV8/HS9uGP4JhsefYr0bD6JUJNxsK
 Lj0GhCI73ujYa3iqTVndDkFnjiQ7GP5yS6t96vxkz+zFr0ZqTHjiV5wTQ2+Lnigv0Oa22fdeA4S
 OzI7UUPL+jUGhlJMFhDChbYMvb1nwlDdbgC90Pt9mMOqHnwpTj+D4/D+NgEZ/3soegFAIkYplqR
 OVoMn8GfaZ/iniY3qHERlF3xCDLSt9Gbbjm+kE2tR5TcghWWzG2O5Y08JEmz3wLV0JxY8sNdF4J
 vchXIGzBGrkKjB3Up9NF4D7SGmRrIjcIIMvjADQ/zOlI5nWKvuC6M8NwMUz/DNmdxd8bOiI03Kn
 A2+KzLJuAJAEmjqn9qlIeNG0U5siFoqj7WwBlIT9+FG8pBOMjbsFUSiX0Qqyy8HtH59SAw26zLx
 QAeHgiaxUYXYgCzfJgldodMc/VhsFXS8Nb6uZ8KoFOPw=
X-Received: by 2002:a05:622a:181a:b0:535:70b3:fa08 with SMTP id
 d75a77b69052e-55d76a7cb43mr594778951cf.36.1796049015653; 
 Mon, 30 Nov 2026 06:30:15 -0800 (PST)
Received: from
 runnervm3lb7s.neigvbfxkfruzgcb3lv5o3r2sa.cx.internal.cloudapp.net
 ([128.85.153.196]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d7882e32dsm286771471cf.13.2026.11.30.06.30.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:30:15 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Wei Gao <wegao@suse.com>
Date: Mon, 30 Nov 2026 14:30:13 +0000
Message-ID: <20261130143013.4383-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130073943.1827-1-wegao@suse.com>
References: <20261130073943.1827-1-wegao@suse.com>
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
Subject: Re: [LTP] swapon04: Verify discarded block delta instead of
 absolute block count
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

On Mon Nov 30 07:39:40 2026 +0000, Wei Gao via ltp wrote:
> swapon04: Verify discarded block delta instead of absolute block count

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
