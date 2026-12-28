Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96208606A31F
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 09:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZbYh9s3
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id AF1EF3E551C
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 10:37:57 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id DC1C93C0F6D
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 09:34:20 +0100 (CET)
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 9E755200040
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 09:34:19 +0100 (CET)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso45603825e9.3
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 00:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798446859; x=1799051659; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q5F9d9w93KGe+EL4LCTGbyn03JUz96I6TsmEU9be6ts=;
 b=DZbYh9s3Wq96uJx8yTcvF23extzR5Hrlp/KvOd0wTv9Nw6SmI8QgHR7+c/8quMuK8u
 DcPAqF9ZUak466o1U432fnlNSxZbrEdM//hQ0d9zcp9VB4h5bDIy6lZZgOIHk4zuzD/+
 iw1w/FF6x+1cahYpLwTzdYboJLh3xembennCWKiY3qz5gMITt5kjZ7NVMXpawxdttn62
 5wG3qrlkfAB3mHzPe8MCPJly3v9KQ0wsPh1c99AJovlepfyM0NfjjxmCgm07xDzPJcvd
 tE1F/PxLdfZyadJvujSgmLCwySF0KnFbKErZHZEcv5mfZ3ejMhmQ63AKd/epOzX6tKqn
 4+jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798446859; x=1799051659;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q5F9d9w93KGe+EL4LCTGbyn03JUz96I6TsmEU9be6ts=;
 b=f+7gfmpqlUzwOitvN5YNx4Gyp4velmFHGxmAGWRY31iQXUjxN88NyyE6+o2lvdayxd
 rYKvuM22a6fbHrML/vWuWRo0KOIHdtkJ60dIm710H70En4FLUIoP0f/pPUy9ckn/onlp
 BEuT600+A8Rtg3Hnc7aVId5aRiR35u0Va4H9XIbZ07zJKLDoFkOBCbZUO5Vwqz5lH13i
 BjztQnNtFrrWaIAFElVFiLkNzpDWDjj2tLC2zSZQvsa+e9UbgzNRbgObCMq4Lz2MEfMy
 Y3Mra/ZO+ELC4ch5vJjoIdHfhaSVsALdIvBbqWvHV8SO8fdl2JpP1ACcq/7EAPL2fIBf
 pPpg==
X-Gm-Message-State: AB4q+uETnNPJucoYLPCL6RcKbnKa7wzQuh8ZrjmXwNkxsgFaAEg/aSWT
 AdEHFqbROVZmfKj98pz172Y4FK3Hw51yCKq3vEGpQ1TKcPsKYkbyE0DU1fS/Fw==
X-Gm-Gg: AZFdTZf1Y+DuW4i/pcV0NSSGJ8FvPEp5f2yssQvKDfrbcAeFalfzntcFcmirOzBtc7/
 474N3qBwrRwQHne26Di17aja1Btn13F43Lq0biMKciyT5ZdDoeGJ90xEa3cjZwzkQWXG0yPkeUD
 SBdPHlIT9ajDOVj93d24/a0yXmOHCcUT9oNgpD1O0CXalGo1bMsY9gbVBgJelqT/vdkouaeQbVG
 AEMLAJal9ABHISiZG4AEeM924BzRjisRsKE5tvyuMhXE4pM238JgTtcPPEL4CjCI/vYZcEDLFOh
 x9QPnG33YFkQSRXKFsi45Tcn83PtPcbfyZU52odx6UMD51hKanheAu50dVmpjjTCLuVSMCi/bA2
 DbwdsiuZ6dCYxsLewODxMevcC0HVnYADMahTueMiay6cNDEAGJdt3YqyvNTDLwJjWs6ZGrGZ0ML
 CAQriKH1feK3wjYyOkGhHScwJ6++pmFM08dp63FoZ/rXFSZBFB6OBU2IyAxbrm/u6OiOWDBwgh6
 Vg1wdlYxYPQtHlUUB68uW0oCUAjTCaREwz8nF8mvGFHYeqnlIMeJZ6tVQa/jKVybGwC+WFBOGZj
 QyubTFho1p8OSdkXd8MDF43ivHFd00MD6zlxl5JfAI79r8rYKQOhfYpg41rUB2qs7dMzGbc/Eou
 F5lGq9kTw/h5pbQSyXopWbczl/6c7awoyk44=
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bdcf8bd559mr323006305e9.6.1798446858798; 
 Mon, 28 Dec 2026 00:34:18 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm740606085e9.13.2026.12.28.00.34.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 00:34:18 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: ltp@lists.linux.it
Date: Mon, 28 Dec 2026 08:34:15 +0000
Message-ID: <20261228083415.140183-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 28 Dec 2026 10:37:43 +0100
Subject: [LTP] [PATCH] syscalls/pidfd_getfd02: Use an invalid flags value
 that stays invalid
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: brauner@kernel.org, lkp@intel.com, David Carlier <devnexen@gmail.com>,
 yi1.lai@intel.com, oe-lkp@lists.linux.dev
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

The invalid flags case passes 1 and expects EINVAL. Kernel commit
53185181cd59 ("pidfd: add PIDFD_GETFD_NO_SHARED_FILES to pidfd_getfd()")
made that bit a valid flag. As the test targets its own process, the
call now fails with ELOOP instead.

Set all bits, which is rejected with EINVAL on old and new kernels.

Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/20261228092435.5b620084-lkp@intel.com

Signed-off-by: David Carlier <devnexen@gmail.com>
---
 testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c b/testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c
index a1ede7a92..ce8f9660a 100644
--- a/testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c
+++ b/testcases/kernel/syscalls/pidfd_getfd/pidfd_getfd02.c
@@ -10,7 +10,7 @@
  * - EBADF pidfd is not a valid PID file descriptor
  * - EBADF targetfd is not an open file descriptor in the process referred
  *   to by pidfd
- * - EINVAL flags is not 0
+ * - EINVAL flags contains unknown bits
  * - ESRCH the process referred to by pidfd does not exist (it has terminated
  *   and been waited on)
  * - EPERM the calling process doesn't have PTRACE_MODE_ATTACH_REALCREDS permissions
@@ -35,7 +35,7 @@ static struct tcase {
 } tcases[] = {
 	{"invalid pidfd", &invalid_pidfd, 0, 0, EBADF},
 	{"invalid targetfd", &valid_pidfd, -1, 0, EBADF},
-	{"invalid flags", &valid_pidfd, 0, 1, EINVAL},
+	{"invalid flags", &valid_pidfd, 0, -1, EINVAL},
 	{"the process referred to by pidfd doesn't exist", NULL, 0, 0, ESRCH},
 	{"lack of required permission", &valid_pidfd, 0, 0, EPERM},
 };
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
