Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB83606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=Gl8q9Gy9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XEmvZ7SU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797960397; h=date :
 mime-version : message-id : to : subject : list-id : list-unsubscribe
 : list-archive : list-post : list-help : list-subscribe : from :
 reply-to : cc : content-type : content-transfer-encoding : sender :
 from; bh=Jj9/WTVjoPJEIUgaIqHtoBeDVhOy12ip4IuN7TKbiVM=;
 b=Gl8q9Gy962FvnqY586mujonI879llCMPCrEX35otu+Ymykf8SY6RmmkxJ2acTNU2WOk9d
 ExlzNwqmVEXxifR65HmBimmchrL3eEfYeqPIt4TmGv3Hh3hIr7nXkyXSYrNFrABE79YsqLF
 5oQJrKPK1q/IPO9uKGef9JCI/+MduPY=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 639903EC6FD
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:26:37 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id BD1233E6081
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:37 +0100 (CET)
Received: from mail-oi1-x246.google.com (mail-oi1-x246.google.com
 [IPv6:2607:f8b0:4864:20::246])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 373281400B73
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:37 +0100 (CET)
Received: by mail-oi1-x246.google.com with SMTP id
 5614622812f47-5848dfa446eso510768b6e.1
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 04:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797943236; x=1798548036; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TAwOeOw1V4solZwYmbzt+dXPqNOg4LQjEZ7D6n/ePv4=;
 b=XEmvZ7SU0Ur74fpxPhNGidP664UaThGL2YQ/zo6FsFO6+HaYK7ziqysgOGpwLZ8v2N
 WHeijuqM4vWThxh6OjVF1jTa3OU1KmqsChooAPuSIJFAxjlmudyuhRzZtTLZ1m0d6MP/
 l8oelhKreGhWVpMxCWIdm070OlEZluzmcRGoZ96dd2rWDZnswmXV8kmc0CAuMWdVPgFI
 YL18bX6YnHVE63h0SATlE+4sMuRIOiKFUHxLqjGhUNcerTBL+8kmfYQnB/Uo/gUQwohO
 Gv+oLtfRvHwpyEyoGxXzCTvdKrOAeJOHeJAHrXRg/nFD0veCJo3CxMzC06+4BudHnCxK
 FlDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943236; x=1798548036;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TAwOeOw1V4solZwYmbzt+dXPqNOg4LQjEZ7D6n/ePv4=;
 b=cAqLPSV7FlEFPWH+H2fLeBOqkxwPH7IoDXhW9gItq/qHhZHWxwLfvs3rqQAUqiuzvr
 2BaER1aXWW3RkVklKG3RwmxGP8+ucEOjXqavRjT3d8GrVut0AJbRVTC5Zuv36YT4TcJH
 ZNgOCo06sipXTq2C8cfGrT+pGf1AzLcNOjAri8oERtJkeB4PPKDkVNW5tc3AxCI0xNJ4
 wFnLJJjm2a0Tx8pqRrtbVM15cJGzloxFd7/USeuRPf90XLuhPyguHpTNXPEpOBIZ/qfx
 sJL6LCu6U5NOqUWdP2zAEY2WLOklhKp4yNSXsq6Ejx3Yuo2f9aki+IH2Oh0GDzq2CIWr
 Gl/g==
X-Gm-Message-State: AB4q+uEN7uEC4MDbui6PGh3Jz+VykhUkXHpeiMwFqrv6biUSdsMpMjjF
 Qe6dVO87b5boiWc4URt1BChFCQCbbiDu2TdlWwMYyL0WGWLdoJchKdqI45+eBA6561cJ9Gu3kJB
 pLtnBLqZZnStqCQN2ICGzidkBs9Izubd3aGU2a3mWC2VTSbOOaVlZT71WWrw4K+X2iqXdrN5eNX
 Zb42ugCw1GHEsyShAuoYQi0fbDc9BAtMLnrdY1nikonJUoKtphYynSBJDzAQ==
X-Received: from oicul15-n1.prod.google.com
 ([2002:a05:6809:68f:10b0:580:4fbe:9b4c])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4705:b0:586:9258:74fa with SMTP id
 5614622812f47-5899d9cee85mr1625584b6e.26.1797943235109; 
 Tue, 22 Dec 2026 04:40:35 -0800 (PST)
Date: Tue, 22 Dec 2026 12:40:26 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222124034.2611080-1-kaleshsingh@google.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:17 +0100
Subject: [LTP] [PATCH 0/8] Add tst_kernel_page_size() and fix page-size
 assumptions
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Kalesh Singh via ltp <ltp@lists.linux.it>
Reply-To: Kalesh Singh <kaleshsingh@google.com>
Cc: Kelvin Zhang <zhangkelvin@google.com>, Wake Liu <wakel@google.com>,
 Kalesh Singh <kaleshsingh@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

When the kernel PAGE_SIZE differs from the page size reported to
userspace (such as 4K userspace compatibility mode on a 16K ARM64 kernel
or 16K userspace emulation on a 4K x86_64 kernel), several syscall tests
fail because they derive kernel-side limits from getpagesize() or
sysconf(_SC_PAGESIZE).

Patch 1 fixes an unrelated setup() typo in splice06 that overwrote
domainname instead of initializing pipe-max-size. Patch 2 adds a shared
tst_kernel_page_size() helper (with a newlib unit test) that probes a
temporary private anonymous mapping via PROCMAP_QUERY, falls back to
/proc/self/smaps, and finally falls back to getpagesize(). Patches 3-8
use tst_kernel_page_size() in splice06, file_attr01, lsm_set_self_attr01
(along with fixing ctx_size and asserting E2BIG), and swapon04, query
FIFO capacity directly via fcntl(..., F_GETPIPE_SZ) in write04, and
switch mlock201 to MAP_PRIVATE | MAP_ANONYMOUS with
madvise(..., MADV_NOHUGEPAGE) for per-page mincore() checks.

Compile-tested across arm64, arm32, and x86_64 (both with and without
HAVE_STRUCT_PROCMAP_QUERY) and verified with a host test of
tst_kernel_page_size() and checkpatch.pl.

Kalesh Singh (8):
  splice06: Initialize pipe-max-size instead of domainname in setup()
  lib: Add tst_kernel_page_size()
  splice06: Use tst_kernel_page_size() for minimum pipe-max-size
  write04: Query actual FIFO capacity with F_GETPIPE_SZ
  file_attr01: Use tst_kernel_page_size() for E2BIG boundary
  lsm_set_self_attr01: Fix E2BIG bound and ctx_size calculation
  mlock201: Use MAP_PRIVATE with MADV_NOHUGEPAGE for per-page mincore()
  swapon04: Account for tst_kernel_page_size() in swap header limit

 include/tst_kernel.h                          |  13 ++
 lib/newlib_tests/.gitignore                   |   1 +
 lib/newlib_tests/test_kernel_page_size.c      |  78 ++++++++++++
 lib/tst_kernel.c                              | 111 +++++++++++++++++-
 .../kernel/syscalls/file_attr/file_attr01.c   |   2 +-
 .../kernel/syscalls/lsm/lsm_set_self_attr01.c |  29 +++--
 testcases/kernel/syscalls/mlock2/mlock201.c   |  12 +-
 testcases/kernel/syscalls/splice/splice06.c   |   5 +-
 testcases/kernel/syscalls/swapon/swapon04.c   |   5 +-
 testcases/kernel/syscalls/write/write04.c     |  20 ++--
 10 files changed, 247 insertions(+), 29 deletions(-)
 create mode 100644 lib/newlib_tests/test_kernel_page_size.c


base-commit: fd018119a490cf86778abdf4c454def9d1e4bdb2
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
