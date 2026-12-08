Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33B2606A31D
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 21:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=linYy42L
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id ED8B13EA58B
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 22:01:47 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 38C9A3E287A
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 22:01:31 +0100 (CET)
Received: from mail-dy2-x09.google.com (mail-dy2-x09.google.com
 [IPv6:2607:f8b0:4864:36::9])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 1CAC0600269
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 22:01:31 +0100 (CET)
Received: by mail-dy2-x09.google.com with SMTP id
 5a478bee46e88-38752b8f3c5so46266eec.0
 for <ltp@lists.linux.it>; Tue, 08 Dec 2026 13:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796763689; x=1797368489; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FMRClPJid0yem+MnCnFFnk/6jEFLC461GTQuSbujExk=;
 b=linYy42LtO7Iqi5o9xL/aKjP3m7nSEueD2rMR8fDCdDnsbKwnaDLqW+nShXVZf0L2C
 DfW+yvpkqPrDTuLyDCo1B2umIOvHc7V+DQqpX8/NYwOIyNyRY3GSYcrmEHjbH9dA0uz7
 hA03DinPL0sYpSBI6q/eM0lpf8oCfApl+7fQxbp9ykioMNth51HsZysxqWp8V5ntA3SO
 7NIk4HMbeCpKCg5RJT4D+BbtSpTT1T9NzDF41xEoQsQ8LzElJE6u4WTPXl7n50hvbCLU
 6sc9xWwhDucXCSM2w+JB1jAOWu0xqm6hDZ5632+nTP4Zbo8j/WTPRJT5jlxUGG8ID3fu
 dMzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763689; x=1797368489;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FMRClPJid0yem+MnCnFFnk/6jEFLC461GTQuSbujExk=;
 b=e6+o3cFQH2RKvgTDkGhf7BOcOb9w+illGS/RePx3BKgbQq87f1M2lg5pHAa8ww0nMw
 AAvyQdZQMQXcR6Sg781760aBuoShZlMHkAKpIcW/6OpfsrF/24Z/bmP3sbNGs1HKWgz8
 7pHym/NKpBSH7DoElujA05iRC8DZTJeVejpQF0g+w01jk+CtApxzQQQdIophylerK7b8
 jI4hm8Ci6h3EeJUyXeBam1qgxMthjv+PtJR9zWCXB2goiIF/hD+VuVl4jH1o04vuRHFi
 W1dbgc/00OQuPNDD3JjhjdIfGrz+F3AgvBI9AgAgLs/jO9VyFOs3dh0idh1+ArmKW7f7
 8P0A==
X-Gm-Message-State: AB4q+uFAffvtQ/dV5z9p/l/gTmxL8I55bsIvZK2r7m/S0CdRy0vY7vO3
 AVG2Bg9tbI+7xmCnB+StJbJQhTzjO7lQIglxfs0eu0ffFUaYCm0LAF/J
X-Gm-Gg: AZFdTZdk52sBDsgboEI4ECgoP4lJbRABRcjzEurKigYvKj80fxe4QL0LwxqwK4JLVAT
 E0QVMzdROQNBplzk1duO351WPrAeJG0/oyGN9Lq1YTLW/Bv2/w1GFkY7mek5qBbN8HtmPMJXHuJ
 aHdTozvzOqpvZBgOOnxnRcae5kSOHoI5YjB4vbJgtaK0L6y0FWF/t9p3FJGcFA8ZWkxB3qK72lZ
 SO7snf5LRKP9JuWbsuHywyHk+MuXJAYL9jd+taoHlMQkCcZwkQGZiFfAXfRkxMJW7nxfmHiyHOJ
 nAdKCvB2VVQ3RBfCXNkdomqQJ2TPhX/bjG9cPUX3nfDruixiYVRo43rLR+ci3cvT8Y4IbEOFPnJ
 pOFwl8ouSlFkQF/Eu1z4jlf9h2kcDXvpxIXeqoqbkrplh2gHJoDBAGqVU2yMV3SZSl7ujDNhdBm
 36bqu/xqPb7CW0uLFuxzJy4xbgkGOR65CNEdVYmzzRGLbt4dlY36Fg/6LJ2t9jS+j2bqUGz4hhk
 4s+Nz33kCQd8+eCiikfQ2sKZh0MSzRXeQ42chL7rfjiyrY93Ftotrwjdlx3O6ryiVcxz1tH8XvA
 eOeBGPJzgBtUwBdT3FEpPEGHvn8REWMfiW5gi0ZHlVO+d/RPUBNU7xPkdTZHA8jPdlcpcbYDlMu
 8MEMuhQuD8ba1DnlF/G76V1gTDzXf26+auLjW7I98sl4=
X-Received: by 2002:a05:7300:ff44:b0:386:abe8:32b0 with SMTP id
 5a478bee46e88-389bc548492mr548052eec.8.1796763689279; 
 Tue, 08 Dec 2026 13:01:29 -0800 (PST)
Received: from
 runnervm5g69j.3egthvm4pswexd2yon1wkpvdha.dx.internal.cloudapp.net
 ([172.185.33.116]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef6b06bsm456370eec.12.2026.12.08.13.01.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:01:28 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Wei Gao <wegao@suse.com>
Date: Tue,  8 Dec 2026 21:01:27 +0000
Message-ID: <20261208210127.4825-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208142832.7670-2-wegao@suse.com>
References: <20261208142832.7670-2-wegao@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] lib: Add tst_attach_loopdev()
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

On Tue Dec 8 14:27:52 2026 +0000, Wei Gao <wegao@suse.com> wrote:
> lib: Add tst_attach_loopdev()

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
