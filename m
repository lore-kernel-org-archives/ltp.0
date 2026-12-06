Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8F1606A31F
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 18:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ5cyXSf
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 75E363EB3AE
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 19:19:48 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 2F4553E560A
 for <ltp@lists.linux.it>; Sun,  6 Dec 2026 19:19:33 +0100 (CET)
Received: from mail-dl2-x01.google.com (mail-dl2-x01.google.com
 [IPv6:2607:f8b0:4864:38::1])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 972C5600709
 for <ltp@lists.linux.it>; Sun,  6 Dec 2026 19:19:33 +0100 (CET)
Received: by mail-dl2-x01.google.com with SMTP id
 a92af1059eb24-1b56273f6d0so334766c88.1
 for <ltp@lists.linux.it>; Sun, 06 Dec 2026 10:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796581172; x=1797185972; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6gox8QHJXp+gZc+QRNe/iZgCXt/CyN5n/0HxtgEutaI=;
 b=tJ5cyXSf9GmW1NXy70vPQNrl5dFaVw0NFuhOtj/SQn9tN+k3x8Ryaut6SN8V6tO916
 oXeo/5MziF9HuWk6QXRHQJE5pY79ZMsgfK5i7fsX3g2wTjXfxAyHVLV4ZSh//PZTz3Vt
 88FldKKpFNq6vYeGRw1L4gdHrXCO/YaaBsc8LJP80emuwrRqsTnPSm3xJY5fVasqVwJQ
 NVh6rBWs7zmZcd+ahUdC3pQUZ4qCT12DtfgvIjtb8JJ2y7J/twyx3J7UorDozwc7UtNX
 56GS6Sy2KN+PcmT2vxd8/CmO4l2Fp5uyrFSOsBIgvj0ExW9i6tsb/GWeYZxIHPUuYRo4
 Z7OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796581172; x=1797185972;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6gox8QHJXp+gZc+QRNe/iZgCXt/CyN5n/0HxtgEutaI=;
 b=mDpXwhXwzE0IJuv7BNP/ohzEo6J4As00SyIkxbsJ1x4bJnx03cAQ8fv+sDVW5Pv2uB
 Ej15O7BPWcVj7tSGdyhVWuFKdtC8l2Hd1fe5VyvX8vbFJwnd9thlBZPN+ItVY0s56HlQ
 YuFzX9wdoTHHTqExeIu8sbIBBkBS/f9Bzl8zLFeNmaH4cqKhjm2OaMciqeLOtZ5LgcdQ
 Bx9s2Nx6+ETzSjCAm6EGIxcI3VtUsmjuoPKWwY3dlc85VU7YgJiOghXvgzlzLfOb+s8o
 63q3OwbQfqvVYbYqGZrTHDKj4iCMaxLgJTn8kCsvw/XWkKhXUkQBWcoQTuhyrmRGHr3t
 KAkg==
X-Gm-Message-State: APuU4Z96jiXyZyjpEWwzVS3fhjEVdgujgoT2NSjQzVbA+UBmwVBsXEip
 wbBv9BPXUoqJP6LjuIM/Qrat5rFCDPRCBR6qJp6lyV2C+WDM93FdX2tG
X-Gm-Gg: AZFdTZfAuaSlzrnfITliPwUSatVmsst7mj41KItvoQokQrBfSOCrixuvxvbMr7T4h3U
 pwuboot9Rhm1JFI9Z1yoFrlyZzh0riJ1HyEPe/K3YybqpjkIgRZFF0cx477iucupoJBu3sgOuKt
 FV6kog6VHxgj91IfKOC+8+/yVrh9nc7qjNDG8Qrh0HQFI6Ks6boFjqbngGNd6+s/C7jO1Kisyd/
 kq9eorm7Whp//mlZ9HkPov4AvV2mnLAYwh/pt5ycw+m8JVGY3sLYphZ2svhCjdgoEpRovQ6sgZF
 Jf0PpD4mK5p1TLtdo7QrjpkdQv0ElLjmpUS46aoQjB4uV/HM0dxOFiDygblpkAG4ihYSNKEYpO9
 EInB23XrIaQDKDTlM80GK2XRrZeTU2nHKqQNARNmdf4QF1h5hb5VauppjfImJBKCz4Yaq5CnIZK
 A5TefQfLbKb64nIpVhUJirLLCcsWj9lpzFg1/ZeyLfjnOgk4tWhBQLSPsilgSVFw3S8rHkYzbjX
 hMwgCk+sjm/QY2EBaORO5WuUDOOWhn5HCdpToP6Hkb9YSpGw94GMMcojQITI4cK66KLEwVpT/tQ
 aklNxPSzmTl6njk5ANuHdlv37Y1nxvEvnwUtVqci+WI98HYz3CWRqBoj60tBldQ8mvarujVefHq
 G06KkAPcc4gtTjp/JbdXQN6bcp+qmQ6pnWJJMjQA=
X-Received: by 2002:a05:7022:f50c:b0:1b2:42db:8a1d with SMTP id
 a92af1059eb24-1b5e09740d4mr4556160c88.29.1796581171678; 
 Sun, 06 Dec 2026 10:19:31 -0800 (PST)
Received: from
 runnervm5g69j.ccoohvw3l0aeljd43f5ntog2kd.phxx.internal.cloudapp.net
 ([57.154.6.3]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646ce0fsm25637927c88.12.2026.12.06.10.19.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:19:31 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Hongli Li <hongli.li@intel.com>
Date: Sun,  6 Dec 2026 18:19:30 +0000
Message-ID: <20261206181930.3895-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204093927.673808-1-hongli.li@intel.com>
References: <20261204093927.673808-1-hongli.li@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] statx08: Skip FS_COMPR_FL if it can't be set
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

Hi Hongli,

On Fri Dec 4 17:39:27 2026 +0800, Hongli Li <hongli.li@intel.com> wrote:
> statx08: Skip FS_COMPR_FL if it can't be set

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
