Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AB7606A31F
	for <ltp@archiver.kernel.org>; Wed, 30 Dec 2026 18:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=bkB5sEsm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f1g/qcKX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798654420; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=7Xq2kA/rDxerCYtd2IRq+l3aWumwyIaPV00Okd+QRRk=;
 b=bkB5sEsm06werEDsGJzyub8W++UXzkYFYCHVZPrVmtGaSGmsw1SnZulXF/gFPYI2Oq415
 dMCj7UkeCIABQ/xUfs3FLLgxfwTXCJmLpqfwNB2G40pefjoqXPjP/s8GBNEFwsyIDFOBVXe
 i9HpggRIGDd3L8LloKfIwLJrf9ymgLQ=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 1271E3EDC5B
	for <ltp@archiver.kernel.org>; Wed, 30 Dec 2026 19:13:40 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id AF5853EDC58
 for <ltp@lists.linux.it>; Wed, 30 Dec 2026 19:13:00 +0100 (CET)
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id A00361A0021B
 for <ltp@lists.linux.it>; Wed, 30 Dec 2026 19:12:59 +0100 (CET)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4efce145bdbso4402230f8f.0
 for <ltp@lists.linux.it>; Wed, 30 Dec 2026 10:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798654379; x=1799259179; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DI8xBG2nuIwA/eOzIuBwHmo5oRdM8kXbdLBTrnd/xbA=;
 b=f1g/qcKX/YV4Ih4rUU2XPCSoH5Z7J7KE6t6RxpeSHZl7rI09BgedDCeUcxkgjL0y8w
 KqCKYoI3zabpCX9mwYkfD0rMZIw/y27ihu2Uit4BzLms8vRoPh96g/mXWpYExq7K3KZU
 zTdClJd0X/jq/q4IEx7XPvF8k1RhBy7dxryOnXo87JFyPc0vRoSIg5TAqXwpdt36dWC9
 6ZwTSsyFMbEpVD+aPOL1WowPt7NcHWijs85exh1OcuKSrpaCsRrF9XsnSsuslHC05cyJ
 ykzo/YZINaU07yXc8r4Tesp5woHnqHN4vO0K0VmLVqxV2zG5z9ggzP4nKFYHCPHxZSaz
 /wVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798654379; x=1799259179;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=DI8xBG2nuIwA/eOzIuBwHmo5oRdM8kXbdLBTrnd/xbA=;
 b=eWTiwY5m/3+pOnM2IP5zAYKfPuam4+iiXIJmTq92hz7TVzAGhte82UtMk9BVDv9DjJ
 kkuUHx0k1fP8uyrni+07cIgiJMNMwfaATahAv6wq8Kf4nsIblZZq+G8UlA7XR5X9xXLD
 GsTzimbKKVf6GxT3oJV8ggFuK9SsCRY4jjRkjAIEqVRbAZiwby0gaNolW3OaeOSpkche
 ViDGE2EM3Fl3CCRhHeqp8teUfsSxgcSWKIBhM+GYPPvOxb9iIdTkIIg6iSTCha1fiZ95
 PuxpBSzM0QvnyfP5PUF1SJbKskS9qBsn3Na5796jvPIuOajvzukaAvHg3sD9ASMTtnhC
 36ig==
X-Gm-Message-State: AB4q+uHwBhINp/33mDnutQdMWM2p7nj4OqE9bM4LZmdHKVI41PI2+yiu
 tcS6kGvFb95h7aErpY+iXxSfz9x06yB3uQoCBg2gEnMebIHpBV8FQJ3QB0fvW6JQS+qqwqanWlK
 7TO4Jy0w=
X-Gm-Gg: AZFdTZdDdDXLuUSHpyiP2r+9XtmNEKT0z4nfWPbXvyK9zxD+ERV61yKZOAyEC1RMB4u
 XS4/YAbrZtYEKvJZDeyNXYUrNVdqvLdnRo3g2038o0Gmm53EmWE/rWD2uuRK3pLpDCeN+aS0hnz
 23TDB7ujFupMnBRmA0yON13uZ96zdp1Ptj4Q+VA5Cwknj8XKAx6UBvUzJwCsq+zcbCsRuvhW1ck
 ZEaE2dDYFJ5a+MqYi2zGfxKewEM2xv+bnFp+enJ/trdXG4mHcOD6LBqUPrWi+U9pbDCneTtcTHA
 gU1iblyV0OqpE1xdBY/na3+aerFoFvYZgIR9laX1u8szlTwR97zNmITXhC0TeyJM4V0VeXbKu7C
 6/U1YSDL9x/jjgsa0rRcqtKj/DFPuq1snyxUAJphYfYZPWV45b8M9HgkrXhWY4JLxdeJ8XHCZ6T
 QV09wxlQiWU0+VzOx5jkXyKe5T0sq8LpnMbhnRdcUco0DXAxV7ivrEICyrPsP7M8vlXb+49g+/T
 8j0l22gLHpbEm9yDGeu72t2Fw8lV51WBLhJ4p4kSs/K8n9IXd60Xb/+EO1ZT1jXKMjBimZApzCz
 WL+IxUTSGtc80QZawCuHg7HK3hPPwcQyINaVLEEmZFlVGivDSg==
X-Received: by 2002:a05:6000:40e0:b0:4ef:f30f:28dc with SMTP id
 ffacd0b85a97d-4f005ffb7c2mr42244416f8f.26.1798654378766; 
 Wed, 30 Dec 2026 10:12:58 -0800 (PST)
Received: from localhost ([176.114.240.8]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1718a4862sm11641176f8f.46.2026.12.30.10.12.58
 for <ltp@lists.linux.it>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:12:58 -0800 (PST)
To: ltp@lists.linux.it
Date: Wed, 30 Dec 2026 19:12:56 +0100
Message-ID: <20261230181256.151690-2-avinesh.kumar@suse.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230181256.151690-1-avinesh.kumar@suse.com>
References: <20261230181256.151690-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH 2/2] openposix: Remove tests which use thread IDs
 after their lifetime
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Avinesh Kumar via ltp <ltp@lists.linux.it>
Reply-To: Avinesh Kumar <avinesh.kumar@suse.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

From: Avinesh Kumar <avinesh.kumar@suse.com>

The lifetime of a thread ID ends once the thread has been joined. The
POSIX standard issue 8 says that the behavior is undefined if an
application attempts to use a thread ID whose lifetime has ended. The
[ESRCH] error condition has been removed in issue 7.

https://pubs.opengroup.org/onlinepubs/9799919799/functions/V2_chap02.html

The following tests join a thread and then use its ID again. As stated
above, the behavior is undefined. Remove them.

 - pthread_cancel_5-1
 - pthread_detach_4-2
 - pthread_getcpuclockid_3-1
 - pthread_join_6-2

pthread_getcpuclockid_3-1 was the only test in
pthread_getcpuclockid/speculative, remove the now unused LDLIBS file as
well.

Update coverage.txt and assertions.xml to match.

Signed-off-by: Avinesh Kumar <avinesh.kumar@suse.com>
---
 .../interfaces/pthread_cancel/5-1.c           | 65 ----------------
 .../interfaces/pthread_cancel/assertions.xml  |  4 -
 .../interfaces/pthread_cancel/coverage.txt    |  4 +-
 .../interfaces/pthread_detach/4-2.c           | 77 ------------------
 .../interfaces/pthread_detach/assertions.xml  |  3 -
 .../pthread_getcpuclockid/assertions.xml      |  3 -
 .../pthread_getcpuclockid/coverage.txt        |  2 +-
 .../pthread_getcpuclockid/speculative/3-1.c   | 64 ---------------
 .../pthread_getcpuclockid/speculative/LDLIBS  |  1 -
 .../conformance/interfaces/pthread_join/6-2.c | 78 -------------------
 .../interfaces/pthread_join/assertions.xml    |  4 -
 11 files changed, 2 insertions(+), 303 deletions(-)
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/5-1.c
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/4-2.c
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/speculative/3-1.c
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/speculative/LDLIBS
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_join/6-2.c

diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/5-1.c b/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/5-1.c
deleted file mode 100644
index 9a23d645768c..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/5-1.c
+++ /dev/null
@@ -1,65 +0,0 @@
-/*
- * Copyright (c) 2002, Intel Corporation. All rights reserved.
- * Created by:  rolla.n.selbak REMOVE-THIS AT intel DOT com
- * This file is licensed under the GPL license.  For the full content
- * of this license, see the COPYING file at the top level of this
- * source tree.
-
- * Test pthread_cancel
- * It may return an error number of:
- * -[ESRCH] No thread could be found corresponding to that thread ID
-
- * It shall not return an error code of [EINTR]
-*
- * STEPS:
- * 1. Create a thread
- * 2. Wait 'till the thread has ended execution
- * 3. Send a cancel request to the thread (which isn't existing anymore)
- * 3. It should return an error code of [ESRCH], else test fails.
- *
- */
-
-#include <pthread.h>
-#include <stdio.h>
-#include <errno.h>
-#include "posixtest.h"
-
-static void *a_thread_func()
-{
-	pthread_exit(0);
-	return NULL;
-}
-
-int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
-{
-	pthread_t new_th;
-	int ret;
-
-	/* Create a new thread. */
-	if (pthread_create(&new_th, NULL, a_thread_func, NULL) != 0) {
-		perror("Error creating thread\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Wait for thread to finish execution. */
-	pthread_join(new_th, NULL);
-
-	/* Try and cancel thread.  It should return an error because it
-	 * already is canceled and doesn't exist anymore.  */
-	ret = pthread_cancel(new_th);
-
-	if (ret != 0) {
-		if (ret == ESRCH) {
-			printf("Test PASSED\n");
-			return PTS_PASS;
-		}
-
-		printf("Test FAILED: Returned error code other than [ESRCH]\n");
-		return PTS_FAIL;
-	}
-
-	printf
-	    ("Test PASSED: *NOTE: Returned 0 on error, though standard states 'may' fail.\n");
-	return PTS_PASS;
-
-}
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/assertions.xml b/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/assertions.xml
index 61048ae1900e..3710f9e705ed 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/assertions.xml
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/assertions.xml
@@ -27,10 +27,6 @@
   If success, it returns a 0;
   </assertion>
   <assertion id="5" tag="ref:XSH6:32001:32004">
-  It may return an error number if:
-
-  -[ESRCH] No thread could be found corresponding to that thread ID
-
   It will not return [EINTR]
   </assertion>
 </assertions>
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/coverage.txt b/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/coverage.txt
index 65b83db74fbe..385c293adb55 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/coverage.txt
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_cancel/coverage.txt
@@ -6,9 +6,7 @@ Assertion	Tested?
 		       have been called (read assertions.xml file for more).
 3		YES
 4		YES
-5		YES ** Keeping in mind it 'may' fail and not 'shall' fail,
-		       so it will always return PASS, but will return a
-		       PASS and print out a warning if it fails.
+5		NO
 
 NOTE: In a lot of these test, I didn't make use of semaphores or mutexes, but
 rather manually created my own.  This is because I was taking into account
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/4-2.c b/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/4-2.c
deleted file mode 100644
index 4e5d80c96594..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/4-2.c
+++ /dev/null
@@ -1,77 +0,0 @@
-/*
- * Copyright (c) 2002, Intel Corporation. All rights reserved.
- * Created by:  rolla.n.selbak REMOVE-THIS AT intel DOT com
- * This file is licensed under the GPL license.  For the full content
- * of this license, see the COPYING file at the top level of this
- * source tree.
-
- * Test that pthread_detach()
- *
- * Upon failure, it shall return an error number:
- * -[EINVAL] The implemenation has detected that the value specified by
- * 'thread' does not refer to a joinable thread.
- * -[ESRCH] No thread could be found corresponding to that thread
-
- * It shall not return an error code of [EINTR]
- *
- * STEPS:
- * 1. Create a thread.
- * 2.Wait 'till the thread exits.
- * 3.Try and detach this thread.
- * 4.Check the return value and make sure it is ESRCH
- *
- */
-
-#include <pthread.h>
-#include <stdio.h>
-#include <errno.h>
-#include <unistd.h>
-#include "posixtest.h"
-
-/* Thread function */
-static void *a_thread_func()
-{
-	pthread_exit(0);
-	return NULL;
-}
-
-int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
-{
-	pthread_t new_th;
-	int ret;
-
-	/* Create the thread */
-	if (pthread_create(&new_th, NULL, a_thread_func, NULL) != 0) {
-		perror("Error creating thread\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Wait 'till the thread returns.
-	 * The thread could have ended by the time we try to join, so
-	 * don't worry about it, just so long as other errors don't
-	 * occur. The point is to make sure the thread has ended execution. */
-	if (pthread_join(new_th, NULL) == EDEADLK) {
-		perror("Error joining thread\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Detach the non-existant thread. */
-	ret = pthread_detach(new_th);
-
-	if (ret == 0) {
-		printf("Test UNTESTED: Implementation does not return ESRCH\n");
-		return PTS_UNTESTED;
-	}
-
-	/* Check return value of pthread_detach() */
-	if (ret != ESRCH) {
-		printf
-		    ("Test FAILED: Incorrect return code: %d instead of ESRCH\n",
-		     ret);
-		return PTS_FAIL;
-
-	}
-
-	printf("Test PASSED\n");
-	return PTS_PASS;
-}
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/assertions.xml b/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/assertions.xml
index 0326d896806c..1544f4da81db 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/assertions.xml
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/assertions.xml
@@ -16,9 +16,6 @@
   If success, it returns 0;
   </assertion>
   <assertion id="4" tag="ref:XSH6:32951:32956">
-  Upon failure, it returns an error number:
-  -[ESRCH] No thread could be found corresponding to that thread ID
-
   It shall not return [EINTR]
   </assertion>
 </assertions>
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/assertions.xml b/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/assertions.xml
index 28f733a593a9..24157b42f4a6 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/assertions.xml
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/assertions.xml
@@ -11,8 +11,5 @@
 
   <assertion id="3" tag="ref:XSH6:33144:33145">
   If fails, an error number shall be returned to indicate the error.
-  The pthread_getcpuclockid() may fail if:
-  [ESRCH] The value specified by thread_id does not refer to an existing
-  thread.
   </assertion>
 </assertions>
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/coverage.txt b/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/coverage.txt
index a23f14e56d9d..9a0a52d2e63c 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/coverage.txt
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/coverage.txt
@@ -3,6 +3,6 @@ This document defines the coverage for the pthread_getcpuclockid function:
 Assertion	Tested?
 1		YES
 2		YES
-3		YES
+3		NO
 
 Note:
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/speculative/3-1.c b/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/speculative/3-1.c
deleted file mode 100644
index 8d2bd102df34..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/speculative/3-1.c
+++ /dev/null
@@ -1,64 +0,0 @@
-/*
- * Copyright (c) 2004, Intel Corporation. All rights reserved.
- * Created by:  crystal.xiong REMOVE-THIS AT intel DOT com
- * This file is licensed under the GPL license.  For the full content
- * of this license, see the COPYING file at the top level of this
- * source tree.
-
- * Test pthread_getcpuclockid()
- *
- * Steps:
- * 	1. Create a thread
- *	2. pthread_join the created thread
- *	3. Call the API to get the clockid of this thread, it may fail.
- */
-
-#include <pthread.h>
-#include <time.h>
-#include <limits.h>
-#include <stdio.h>
-#include <string.h>
-#include <stdlib.h>
-#include <sys/param.h>
-#include <errno.h>
-#include <unistd.h>
-#include "posixtest.h"
-
-#define TEST "3-1"
-#define FUNCTION "pthread_getcpuclockid"
-#define ERROR_PREFIX "unexpected error: " FUNCTION " " TEST ": "
-
-static void *thread_func()
-{
-	pthread_exit(0);
-	return NULL;
-}
-
-int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
-{
-	int rc;
-	clockid_t cid;
-	pthread_t new_th;
-
-	rc = pthread_create(&new_th, NULL, thread_func, NULL);
-	if (rc != 0) {
-		perror(ERROR_PREFIX "failed to create a thread");
-		exit(PTS_UNRESOLVED);
-	}
-
-	rc = pthread_join(new_th, NULL);
-	if (rc != 0) {
-		perror(ERROR_PREFIX "pthread_join");
-		exit(PTS_UNRESOLVED);
-	}
-
-	rc = pthread_getcpuclockid(new_th, &cid);
-	if (rc == ESRCH) {
-		printf("pthread_getcpuclockid returns ESRCH "
-		       "when thread_id doesn't exist\n");
-	} else {
-		printf("pthread_getcpuclockid doesn't return "
-		       "ESRCH when thread_id doesn't exist\n");
-	}
-	return PTS_PASS;
-}
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/speculative/LDLIBS b/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/speculative/LDLIBS
deleted file mode 100644
index 1d2c98f43251..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_getcpuclockid/speculative/LDLIBS
+++ /dev/null
@@ -1 +0,0 @@
--lpthread
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/6-2.c b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/6-2.c
deleted file mode 100644
index c924578a2f38..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/6-2.c
+++ /dev/null
@@ -1,78 +0,0 @@
-/*
- * Copyright (c) 2002, Intel Corporation. All rights reserved.
- * Created by:  rolla.n.selbak REMOVE-THIS AT intel DOT com
- * This file is licensed under the GPL license.  For the full content
- * of this license, see the COPYING file at the top level of this
- * source tree.
- *
- * Test that pthread_join()
- *
- * pthread_join() SHALL fail if:
- *
- * -[ESRCH] No thread could be found corresponding to that thread ID
- *
- * pthread_join() MAY fail if:
- *
- * -[EINVAL] The implementation has detected that the value specified by
- *  'thread' does not refer to a joinable thread.
- * -[EDEADLK] A deadlock was detected or the value of 'thread' specifies the
- *  calling thread.
- *
- * It shall not return an error code of [EINTR]
- *
- * Testing ESRCH
- *
- * Steps:
- * 1.  Create a new thread.
- * 2.  Call pthread_join() in main. This means that the thread should
- *     have ended execution.
- * 3.  Call pthread_join() again, it should give the error code ESRCH.
- *
- */
-
-#include <pthread.h>
-#include <stdio.h>
-#include <unistd.h>
-#include <errno.h>
-#include "posixtest.h"
-
-static void *a_thread_func()
-{
-	pthread_exit(0);
-	return NULL;
-}
-
-int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
-{
-	pthread_t new_th;
-	int ret;
-
-	if (pthread_create(&new_th, NULL, a_thread_func, NULL) != 0) {
-		perror("Error creating thread\n");
-		return PTS_UNRESOLVED;
-	}
-
-	ret = pthread_join(new_th, NULL);
-
-	if (ret != 0) {
-		perror("Error in pthread_join()\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/*
-	 * Now that the thread has returned, try to join it again.
-	 * It should give the error code of ESRCH.
-	 */
-	ret = pthread_join(new_th, NULL);
-	if (ret == 0) {
-		printf("Test UNTESTED: Implementation does not return ESRCH\n");
-		return PTS_UNTESTED;
-	}
-	if (ret != ESRCH) {
-		printf("Test FAILED: Return code should be ESRCH, but is: "
-		       "%d instead.\n", ret);
-		return PTS_FAIL;
-	}
-	printf("Test PASSED\n");
-	return PTS_PASS;
-}
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml
index 33a5e6d1dcd2..3033955a0438 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml
@@ -24,10 +24,6 @@
   Upon successful completion, it returns 0;
   </assertion>
   <assertion id="6" tag="ref:XSH6:33322:33329">
-  pthread_join() SHALL fail if:
-
-  -[ESRCH] No thread could be found corresponding to that thread ID
-
   It shall not return an error code of [EINTR]
   </assertion>
 </assertions>
-- 
2.98.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
