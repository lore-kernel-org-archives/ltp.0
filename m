Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C76C606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=lUVOc+Nw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gnftvFij
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798726514; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=/2rdFAjvfxzdSuG/DOuLD4fykHYMHTP3sab7V6BTydg=;
 b=lUVOc+Nwc4vb5Pa4oddDjV5nuXBFm10DJ3IUKtg4MzYpa1PPVz5TckhOMy7p0CE7l0qpy
 uC+1extyxU7HyEaQSwOrTgeKioEV9So7YFaNN5iK0FMDzOC/kaYuv63liWo54/GvgzjF+7b
 6JamSLSL8+I9QsRSivve/UiePN5wdZc=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 4AB4B3EDF15
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 15:15:14 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id CB22D3ED8AD
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 15:14:31 +0100 (CET)
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id B2A371400181
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 15:14:29 +0100 (CET)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso49960735e9.2
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 06:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798726469; x=1799331269; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eyqPOEDVs9G83BrHG2+itcOsoL7c8rg5Px/WYJ/myJQ=;
 b=gnftvFijUJ5/O8WwQCJRqHqPVMbgz8w9Uu3JaQidxgfeSy4mHIMTdMm6suO1tpDcKP
 6bufMpIrjK+PPLZoxZVUTnEbYf6WW8PvxKrkB1BevMko6pL1vHADaUq6BPX2+LAlN/LN
 br5PSU41CSU5sqcy4UBpS3o6MSCyGW5oF9gfcQDNL/+wOeab+Q/j8c7x8Lv8e8WFbbyP
 eJp3BecKzdww4v78zuNIX1YCRTS693C/jFB/HAhMSNORuh1e1Zno1rZ3tG8MfWA+BXFw
 vWqqKtsC0Ge882ChuXpAY5bVf3YYax5Ubfblbg2k68mZRYN54pkXwjAaDHSx2I0STTOo
 OOgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798726469; x=1799331269;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eyqPOEDVs9G83BrHG2+itcOsoL7c8rg5Px/WYJ/myJQ=;
 b=f9NuQxnunvjKWmlJ07/5toh7ZiNO9lhzwonNjJrQcCZUOVqPB9d0eMzfTOqYmLgCw0
 xU+E+RJLybQYxw8zFyppv6GD2YGqqK4mah7FmwpQGh/aLyvQH/ztJ5dDbJS2LDuk6Jv6
 VPKEA//xRBpGy24Jtrwe3C+hr1AjHYwEjlExR8qrZK6FtY9ybXSmAChiMU+zMDnFCWRc
 zdQ4kJkHoWEDvpztPn/p57he9FzcuGCWvOp2/YwG5swUDRTSnsxyupudLpTzG9zGUwsx
 T3+AWoWkmNBXM3SQ4DE7v6Sc7P4BzVznmro027b36tIdv8Rv77Hh7RpzTnQ2iVc9d3Nm
 dkoA==
X-Gm-Message-State: AB4q+uGH9VbsDi4keGLlXthOLp39WrcEF9AEStd0gAcTqWJdmFb57Kto
 gWbRemBlBXULBSZgPokFU1yzCh0TSdbPYCGcLaCDyQ4XhQwQuz9+32oLtSkvJqFjC2UpJ35w8+o
 N46+9xjg=
X-Gm-Gg: AZFdTZeeKLxbCDaXsE8IOvtH43nleoqb10B7q2bLwSVyYTRHk09XNiZuuBUei4pcWoO
 2qsq5H5Y7UJ7SrlXPq21AcmKI7c2vod1rVNwCDsomlyHZZRCHjTdH+ulNb+JFLCEu0FUV2LV8ff
 kjZAwu+ol21ot4vgsxoEUmPMrsDlhyiHn/HB8qiCmrUbbRRvlTZJLIMl6OWAguViblk77QmnjAB
 +4HbDCEBVkiGbRVpklpHRgOhfQaRgqBH04hNOJzM2hZX6lJYCu827ZrYDXvJJvAqaTUTTs3KAwF
 F+xU7UwVe78lJAMieg8or3+Xwia6K1ulBrj9Mjzb75kyJLhVX6M+/KIAGl/2jf0berF7TA8qGNW
 caBkM+3yidua/aexiH63hgbFahgrOzoStRi09vTrzVmKYtOn/8TkpFYrqLutVgaV6TAjt8ix/us
 IT52s2LYZp02qdsEbTonIxowv3swUYqJiA5vlFRzGR8gy/jNW3vhxrpq0Tt7rwT44Hqidqytro9
 xa67Irkhw8BQZBobC4mJUaqu/GAiFVaWDKKvCdD67TOyuhdJstjT2ssFLXyrB/tT4OI5NVfkPAZ
 T52yg4ypeJiDsQ0a1Oem5b9efeI3GIZkxBLrqMXJcxrH51UgNQ==
X-Received: by 2002:a05:600c:e552:b0:4bd:d2be:c881 with SMTP id
 5b1f17b1804b1-4bdd2becdc3mr372411585e9.0.1798726468745; 
 Thu, 31 Dec 2026 06:14:28 -0800 (PST)
Received: from localhost ([176.114.240.8]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32b42sm604587885e9.1.2026.12.31.06.14.28
 for <ltp@lists.linux.it>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 06:14:28 -0800 (PST)
To: ltp@lists.linux.it
Date: Thu, 31 Dec 2026 15:13:57 +0100
Message-ID: <20261231141426.300448-2-avinesh.kumar@suse.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231141426.300448-1-avinesh.kumar@suse.com>
References: <20261231125734.4155-1-linuxtestproject.agent@gmail.com>
 <20261231141426.300448-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2 2/2] openposix: Remove tests which use thread IDs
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
index 216c274bb935..343f962c17cf 100644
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
   pthread_join() MAY fail if:
 
   -[EDEADLK] A deadlock was detected.
-- 
2.98.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
