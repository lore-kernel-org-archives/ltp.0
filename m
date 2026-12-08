Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9CA606A31D
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 14:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=f32pUXks;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Rsg75N5V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796740138; h=to : date :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : content-type : content-transfer-encoding : sender : from;
 bh=SP9FcrT61skWwEoLUi+5OpYASnR//bOV+bLdVrAbkdQ=;
 b=f32pUXksPjyz3UBOdvQQ1b8LEOqw6CzbBFtigOoOZCCcaXO2yL3L67qyMNMIVkpzfuNA5
 njYGNPcCYy8zBSmQjywCrl4z+aSZTzXsb3vgrp7b1fYt0+XXJnOD7VZ0SlLN/fwkmJAAtqw
 3Tgqr4gqsX9jan4adXOS1D2VMSh1hX0=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 1C1973EA53C
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 15:28:58 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id F13343C9EA3
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 15:28:37 +0100 (CET)
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id A4D8910001DA
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 15:28:36 +0100 (CET)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so40293505e9.2
 for <ltp@lists.linux.it>; Tue, 08 Dec 2026 06:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796740116; x=1797344916; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ItzQMWmR/Emh8dIltIUkL4fF74B+z6VuqjM2l8SyZ+A=;
 b=Rsg75N5VGHfyOCJzrflWMJ/XGgbOeKmnqAuhrG9ncZJarrdS/1KfrYqLwzafK1wre0
 OLkTmETAN1Dwwoq7pMkCTN8nVRJ0UIgoV3LZXijEAc69GpttSBTkP/Em3aT1D4z6ufl7
 EeTBBIiGBT7NYHGdB6QC6ff3RVs2d04T+opeuL/s5FHNpmWW0x29GlV1lWhQS+Tsqtqf
 fUpWM1/u8m3zDoWk4rxKfz2IRaVfdE+VhORHIgo4s9lW7cQoVRyxWFA6GEfpH//Yo71I
 rmxeUbnc0/tCeSHvVKDDS2gxhLVkV9kgSn+p0TNqjKONl/ajA0jSBofkGiHjZnT5Qrsj
 bj/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796740116; x=1797344916;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ItzQMWmR/Emh8dIltIUkL4fF74B+z6VuqjM2l8SyZ+A=;
 b=f6dyaR5tCb9WgJxpV+NdnnTggUrRYKRLUh8Sc7xvvxdzbJJ7zxDnCkPeSv7zKigigG
 QUEjEwTcZtOAOaurKLAVYEV/mdRBH6TC38i+2Lt6Q9IERdKozJQhY/FUVb2FGsmpMwAb
 qRCAeRYrAJyar5iprviOUQe6GeA4ApNJ2Tex/1bDFkTmwWPkZwOhTdRyb6Yh3FqUQ6BZ
 pS3Si8DvzMSxg+r8LAxirrh9qYE8dFiu0uWEWgynRogHIE0vQ2A2Iyom7vuPabop7KKB
 AUXAYHdEOSp9pf/Rc7sLM64Dl/SAqaiAMnvRTxi5M9F05HsCI8bgiO0AWZG9PFzw8X9c
 oIww==
X-Gm-Message-State: APuU4Z9n7gPVGwpCSiJoBPnaiRNZDnmlUxW6eUsO9vh2R5bhEuGNmiWp
 /Vk7RMewZQ3ajMi3LEHDpPi9n412TOs92pM6S26pjmmcO3opPr8oDvnV/K2nEGFMqnz7ayI/nXq
 +yk/Gy+3B/Eg=
X-Gm-Gg: AZFdTZdayuxaBds6OOmkcaCUMQ1P8Aqn1ylIQqgSYrx+aKHxlyp9IqXSz3M6QmNisTt
 jnCH0QVNoSNfJzT6QHdhzhvjTNWshcpAAmb+VsIlqKiWdB0QaOzwsGg60PZtVvImpsMMhn9pYeR
 5c32gGG40Ow3x0pqUH/F6ngE4gQKVs0zPXHCtEXvrm+w/AoS4Mkc05LuxA3zG0IPp+ewfDyETH9
 EXE10UkEWo5ZxoqvWvvcRkD1mWUIbEun8UYmBtyC1Vi34KVr5QB7Bve9VLDaqKQc0lGhcbpR0Oj
 Zz3yH940S7c1CpgUScmxPwZqwJCa5DVFqCuhnZ8OUDOToJFbu9u3MUEh8GyAGfeQ48SpHarXak/
 WUS2K5kgGi0e/DW5pLTJ2fhBobuwqCPiRDn7Hr2oo7vP1aaEaIJaO20GV5X8R19fmBKIJDA3lvh
 F2nmSsa/iU6xCYujcqDi5XOGFFqYDeAfMKC4gSsj2L5tX+5TDJc9wStX1k4A2ROA9DIC7FBTWVb
 Lj0UL3P3FIXxBAOTYvnjj6Sq8a/kG5AOV9Q+0A8D/80Q8EvcqFsJ8IJIgskOAFXnPW/EfqUEuGT
 e6o/ccqLcUG1dvYbdrPMWiJB6JVN7YX5dww68MqMWircyA8raBmgMH0fD2uGlIKKL4unhR3LYOM
 5gj/W5aNqdxefopuvU+zk/U5w/FHfpJNIcQ==
X-Received: by 2002:a05:600c:1384:b0:4a3:5d64:df91 with SMTP id
 5b1f17b1804b1-4bbeb8b930emr296726495e9.18.1796740116051; 
 Tue, 08 Dec 2026 06:28:36 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4d17302b0f6sm26206861f8f.31.2026.12.08.06.28.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:28:35 -0800 (PST)
To: ltp@lists.linux.it
Date: Tue,  8 Dec 2026 14:27:51 +0000
Message-ID: <20261208142832.7670-1-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v20 0/3] fsconfig04: Check FSCONFIG_SET_PATH
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wei Gao via ltp <ltp@lists.linux.it>
Reply-To: Wei Gao <wegao@suse.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

v19 -> v20: 
- attach_device(): preserve and restore errno before returning to prevent
  tst_resm() from clobbering errno on error paths.
- tst_attach_loopdev(): call tst_brkm(TBROK | TERRNO) if strdup() fails to
  prevent leaking the attached loop device in the kernel.
- tst_acquire_loop_device(): drop the static dev_path buffer and return
  the allocated device path directly from tst_attach_loopdev().

Wei Gao (3):
  lib: Add tst_attach_loopdev()
  newlib_tests: Add tst_attach_loopdev test
  fsconfig04: Check FSCONFIG_SET_PATH

 include/old/tso_device.h                      |   4 +-
 include/tst_device.h                          |  26 +++
 lib/newlib_tests/.gitignore                   |   1 +
 lib/newlib_tests/runtest.sh                   |   1 +
 lib/newlib_tests/tst_attach_loopdev.c         | 145 +++++++++++++++
 lib/tst_device.c                              |  92 ++++++++--
 runtest/syscalls                              |   1 +
 testcases/kernel/syscalls/fsconfig/.gitignore |   1 +
 .../kernel/syscalls/fsconfig/fsconfig04.c     | 167 ++++++++++++++++++
 9 files changed, 424 insertions(+), 14 deletions(-)
 create mode 100644 lib/newlib_tests/tst_attach_loopdev.c
 create mode 100644 testcases/kernel/syscalls/fsconfig/fsconfig04.c

-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
