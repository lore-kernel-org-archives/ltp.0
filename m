Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B7B606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=G7OgOK1C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a8cczQnV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797960472; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=MLrRBDYdKF6NdteFFpe/t37Lkn7xTZThwtAYTxpt0yE=;
 b=G7OgOK1CAcnTuseHxXFnZ5CtVt63B3oik1OmZ5lWXFROpbiL/fZpMrYGgOpcNMbJ1mgDQ
 CZ7g+xu3VZdCZrZwgf+nmjI4ghnt+8PO7ubd1dkZEstkKxzEGf3XDlf2LJODIswNs52xxX2
 0zl6ccFKp/oU0sQOzSKsDJwnvVe4uHI=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 9B8783EC6FA
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:27:52 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 00F843EAB1E
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:41 +0100 (CET)
Received: from mail-dy1-x1345.google.com (mail-dy1-x1345.google.com
 [IPv6:2607:f8b0:4864:20::1345])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id B242910007C2
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:40 +0100 (CET)
Received: by mail-dy1-x1345.google.com with SMTP id
 5a478bee46e88-38abcd4209eso1194329eec.0
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 04:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797943239; x=1798548039; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0x/OPtMiWDxHK0I8LTPE3idPC6Hmea1cHV4KeZ5oI6c=;
 b=a8cczQnVwl5n+R1yBFImEMLpwWvPIclLrKNAf17ILemdgWTddDXTmRy/1qbO6SBelc
 zBA/N2GGjSNgEMsMnzVvEwv8uRqa2Qjw/cq9Z0UiClUhVspsRxEp8z976c4uGlsg2YtM
 nsz9ejIaXD0kPSJvIgnMCQS/vjmoHfoq2DNbi6LRjJVOYFA2dX7m8XKqlQxTm6QWh6Si
 DqfnngJBDu26l8mtOhhp1pv7VlEpziKOIM5mzykfSo2mu5zUsveLzS/xVogpBs7yLm0j
 f5PmrvlsZLvr4qI+3j/gvr98VNRytdlizN6xxZQjYfswRPjyTpKX21t8kp1tGN9DsBWP
 OPrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943239; x=1798548039;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0x/OPtMiWDxHK0I8LTPE3idPC6Hmea1cHV4KeZ5oI6c=;
 b=r1uVAvSKJmDQDCH9ylJtYW/ZHAnZxA0+r3LWJKT+YCiQLeNjqTANaT0j8EllIp70uS
 03faEY7ldE0FNlpVfIwpNVKBuIU4H/1QLyZIncKtaGYI/IUWLQTQL1h+Ejy/arGfSWvg
 wRXt3CuEn9/qeSB1xh4TIU2ceErSWBSVF+rRWwu8Vaaw/vYoSPL5ggF6Vp5LNkRJHFV4
 hBUOFm7zSb6Gql6hCY1ueqvr4SOBPCPGIf38ac/CtR40HrxdjalUfCc1PVS2BOxw2+vG
 Cth/yC4PGc8uGJ9R0E+fI/pqXZ6JRUx0ioN3w0qAKISct05IlrkNx4glaDcmD1t6i/X6
 CsOg==
X-Gm-Message-State: AB4q+uHpnF6ys3kLZeYehMhBEcYpTH3AnVRHg4FpeYwcS+GYPA/93kgw
 mBx7DsEEwxRybhbmCQLeUwnkgBFw8mzCB1PFnY5gPWoA/XDCEF53TYEjlW+s3gzX0iztSqsP8LM
 WlerW2jRHt2WIdjkvGVf0IJTiKvOBr0LKgPpCYqgQwqJMONR0L9AjFgHZjdxCFmIrBSb14s59vl
 gtwlv8/hSzGkFNcMC2MkDDXBlnvUpJIUAOnY60778elQQG+3kqe/4SZ5GHog==
X-Received: from dybdb27.prod.google.com
 ([2002:a05:7300:b09b:b0:38a:9e1c:8b2c])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id
 5a478bee46e88-38b2787ec1bmr2520296eec.10.1797943238359; 
 Tue, 22 Dec 2026 04:40:38 -0800 (PST)
Date: Tue, 22 Dec 2026 12:40:30 +0000
In-Reply-To: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222124034.2611080-5-kaleshsingh@google.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:17 +0100
Subject: [LTP] [PATCH 4/8] write04: Query actual FIFO capacity with
 F_GETPIPE_SZ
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

write04 tries to fill a non-blocking FIFO by writing 17 * getpagesize()
bytes, assuming the default capacity is 16 * getpagesize(). A default
Linux pipe holds 16 kernel pages, so when kernel PAGE_SIZE is larger
than getpagesize() the initial write() leaves room in the FIFO and the
follow-up write() succeeds instead of returning EAGAIN.

Query the FIFO capacity with fcntl(..., F_GETPIPE_SZ) and size the
buffer to match so the initial write() reliably fills the FIFO before
checking for EAGAIN.

Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
 testcases/kernel/syscalls/write/write04.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/testcases/kernel/syscalls/write/write04.c b/testcases/kernel/syscalls/write/write04.c
index 41bd35a10..1e6e2ddc6 100644
--- a/testcases/kernel/syscalls/write/write04.c
+++ b/testcases/kernel/syscalls/write/write04.c
@@ -16,25 +16,22 @@
 #include <errno.h>
 #include <string.h>
 #include <stdio.h>
+#include <stdlib.h>
 #include "tst_test.h"
+#include "lapi/fcntl.h"
 
 static char fifo[100];
 static int rfd, wfd;
-static long page_size;
+static int pipe_size;
+static char *wbuf;
 
 static void verify_write(void)
 {
-	char wbuf[8 * page_size];
-
-	TST_EXP_FAIL2(write(wfd, wbuf, sizeof(wbuf)), EAGAIN);
+	TST_EXP_FAIL2(write(wfd, wbuf, pipe_size), EAGAIN);
 }
 
 static void setup(void)
 {
-	page_size = getpagesize();
-
-	char wbuf[17 * page_size];
-
 	sprintf(fifo, "%s.%d", fifo, getpid());
 
 	SAFE_MKNOD(fifo, S_IFIFO | 0777, 0);
@@ -42,11 +39,16 @@ static void setup(void)
 	rfd = SAFE_OPEN(fifo, O_RDONLY | O_NONBLOCK);
 	wfd = SAFE_OPEN(fifo, O_WRONLY | O_NONBLOCK);
 
-	SAFE_WRITE(SAFE_WRITE_ANY, wfd, wbuf, sizeof(wbuf));
+	pipe_size = SAFE_FCNTL(wfd, F_GETPIPE_SZ);
+	wbuf = SAFE_MALLOC(pipe_size);
+	memset(wbuf, 'x', pipe_size);
+	SAFE_WRITE(SAFE_WRITE_ALL, wfd, wbuf, pipe_size);
 }
 
 static void cleanup(void)
 {
+	free(wbuf);
+
 	if (rfd > 0)
 		SAFE_CLOSE(rfd);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
