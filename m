Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CE2606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 12:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQigTtgv
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id C3ADB3ED3D7
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 13:57:54 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 101723ED3D4
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 13:57:36 +0100 (CET)
Received: from mail-qk2-x00.google.com (mail-qk2-x00.google.com
 [IPv6:2607:f8b0:4864:34::])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 844B5100035A
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 13:57:36 +0100 (CET)
Received: by mail-qk2-x00.google.com with SMTP id
 af79cd13be357-94b3dc2a05aso260005785a.0
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 04:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798721855; x=1799326655; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uEk9k9r6FRdasrymnyabUUW4lE4pQTkIH3DMC96g5bM=;
 b=kQigTtgvXu2eZk/yhh7KcnGB7/LL3WgSyezRiASJuuZNJBreTdz7bfrHf6UvDObVFd
 xLdrkik3CbxG/PPLoFsy8axDLc6BoyxoHO6dB/1t9K7sLsnZdflJo90uD6t4WV8njvfU
 gOg8avdQ/q/pi2Bvx1VieJCdrUD22P96CnbiGmbr3F6SIeeZ3y2R5E7Z4DeeHh/TSmyr
 Ow9NwjnFglWkxoGdgmgKbcue18jXwJxc60Jt1dvzLhIDUonpcWvemXqBW8vYItdzWD5c
 fXub5TpAtUBkxT1WDr9eFRQ5GxBsWaE0NHwNsFbVcDCoNHaoDIPoS5Wz92tqBzBqrMYW
 1/EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798721855; x=1799326655;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uEk9k9r6FRdasrymnyabUUW4lE4pQTkIH3DMC96g5bM=;
 b=HFCKlhqU2l4/NxU7msFE0sHSdHkVIJk+5p7OXRk+ew66Q+kXUXE0fXpCD8seni2R5l
 FN5Sn/dJPxgo2XZ1lHCcqT9Iyjs43+9zHzbhbpVgaevcc+u9hgPhUQDetXhfkrsq3Ezg
 fxsBLlk7RnQEdZaGfMjC9OquGgkk7w3eVcI4qwgbUWqriWwwLOx84qzv8dK8SJyT5oBt
 0VP/Bn3zY5VkdAesPtRG2uMZvp292eOIhiObCqLTCpEbtGE3cgUAnSOdXuckOk+K7hgk
 qN0qLSvy7y2TMFcBKviENsLn9D2Dzl/xo9qRpnZib0iz8J+LUtEnOeQpD6M5P4ue1zZ6
 Neuw==
X-Gm-Message-State: AB4q+uEvUHt27qRoyAyLlWKuEqxF5S8X9bUItdLZN/2d4pF1PoF9gYIA
 SckQKs+lK4yNPcsbi36JjH0N5DR81Jlv84O7CzaqTA5Rv4pa/Utx3xhSvQ3uUQBM
X-Gm-Gg: AZFdTZeqqut4qc71gFsUyGzyLjab0pzEUyjSyjaeSwHNMDuAvVtaPdYQ3ys/8vefe+z
 aaMIB/+MFt2WLGmxhjSHawgqW53goR5olTHCJed+FvqfSuatvJqJVIXYhFPLdHgZlw7jdrLmMF1
 ot14Frw1hbAXT7X5evVWLIhuXn3cqNqkCXFybcsflaM+ii1QbfuiPkal5M5hIegAv8MuP1j8sBa
 aSlhqxUoR/JS/p6EH9nhoEGl2PAGA6elkOZAqhnZh8yFAth9dhYEiB7DI2DrIs3+5iLgmEPQ6+l
 bwMQoKn5YFrCR6vhYhwKhtJ+wH0lPVo6PDiy7qnEqzpPoTJjEfXcEZlr3+z1BymBaRJqdE1pIZ0
 CVTXSEl5vzewO+moPK/rys3Z5Mnu0ry9CDN6tvtoxMRwCw1F5oHQCQxswxIwV/fMDmt0aQ4qBIG
 jwq+t2+99R6YYTSe9Vg2armLbYer3CLi6JdVvHzPgdPN0sHZf3hzOk3Tphc987s8AaBNu4OAw/s
 aFwqPxHgzbmSxjTumV/i9cGAQldJtL4LISQsZ0LNktMgCWRuPV75dt170grkH+iZLDjMI4IYqDT
 mmh/3p14ibcMrZXGXWmiWqmZnUssdE90TeTKV+TcDFYVIEv+nje/S7tipDNsD13POyaOcEgBAXD
 vB5NlS4i9e6bsEt8Pyms51NbYkI6Ff3aSGN3uJStM9ORCT1+F/uxMafnJXzO5b/GA64XU0R5K93
 R6/vNjprE=
X-Received: by 2002:a05:620a:4610:b0:954:9838:226a with SMTP id
 af79cd13be357-95629a30f8bmr5303368485a.7.1798721855191; 
 Thu, 31 Dec 2026 04:57:35 -0800 (PST)
Received: from
 runnervmtxfie.ynhfsyjgpapuzn53rqkdcwwgpe.cx.internal.cloudapp.net
 ([20.161.46.36]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-962d9807ae0sm982828085a.7.2026.12.31.04.57.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 04:57:34 -0800 (PST)
From: linuxtestproject.agent@gmail.com
To: Avinesh Kumar <avinesh.kumar@suse.com>
Date: Thu, 31 Dec 2026 12:57:34 +0000
Message-ID: <20261231125734.4155-1-linuxtestproject.agent@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230181256.151690-1-avinesh.kumar@suse.com>
References: <20261230181256.151690-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] openposix: Remove tests which join or detach detached
 threads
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

Hi Avinesh,

On Wed Dec 30 19:12:55 2026 +0100, Avinesh Kumar wrote:
> openposix: Remove tests which join or detach detached threads

--- [PATCH 1/2] ---

> diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml

> -  pthread_join() MAY fail if:
> -
> -  -[EINVAL] The implementation has detected that the value specified by
> -   'thread' does not refer to a joinable thread.
> -  -[EDEADLK] A deadlock was detected or the value of 'thread' specifies the
> -   calling thread.

This also drops [EDEADLK], which Issue 8 still lists as "may fail" when a
deadlock is detected. Only [EINVAL] and the calling thread case became
undefined behavior, so please keep:

  pthread_join() MAY fail if:

  -[EDEADLK] A deadlock was detected.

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
