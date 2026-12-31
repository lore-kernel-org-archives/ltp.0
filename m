Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DB5606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 16:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=RExKQ5s4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GH5k2eyR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798734955; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=I95POpFXcBD6DtQALNvZhnEQPLBTYi74rAfIY1mvbHk=;
 b=RExKQ5s4f9ojS+ioCwOqkYwHO8I8J3QHdqU0mvqsVoxeg+X8lrpRPxiSwYAc0JLxHjT1W
 QG0qCYORJ1Av5BT/e7it9TAqlb9mXf2VPsnOMyXPH8SrC6FXvT/s2vhm5jcHJ4wl2coxhiR
 VAkkVhXXEnlddI270F+T22ZfP7NRisw=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id D4E673EE14A
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 17:35:55 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 830D03EE11A
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 17:35:35 +0100 (CET)
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id BB17C10000E7
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 17:35:34 +0100 (CET)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bf3a271d7aso31100945e9.3
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 08:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798734934; x=1799339734; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=seEd6/+ET2yhEaEoTriKJIKGJxP/JpBe0KSOPzgXyrk=;
 b=GH5k2eyRBK+nfXRqTRkQb/bAsAx1pv7mha7zl4dz0CIG95aCTnEub0mLrZWEtYZQVG
 WVILDV+dFk/XAGZdULAkfynuN8CmBUyWF5X8iPPemdRZqptTqsHNBGNviQETWEUufeGP
 hXhI1WMysbobuT1AHUK6Dvc7Ch8A+uEfVsnyD/O3fNsAcb4dF6escVg2gBaZLsm5WtAu
 QTo4EVrQLHDB4nQ0piAG0lxvNbKw/y0RiYgrL/+swclYlXoKLRXoYzjV0bMftKc8Gp96
 ZOEQNucZ+DyIeHFNOWhnUkaRprDwj2BYHCk+g3ZL6mYsauIUseamo7K4K4wP98KY+p80
 GeMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798734934; x=1799339734;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=seEd6/+ET2yhEaEoTriKJIKGJxP/JpBe0KSOPzgXyrk=;
 b=ykX8IRxJXhKgI18AAm35B/YSTEKHI50ucefkdWsE0TylBoaziTM86hZSCGAsU+SjwL
 UZqmQojL7YwCLagMSAqum3AhUIdF+MstbLzCp8FXEL2PqHLoSwRw1FLT7GAq8kuOXM0B
 03TCF/gEh6ZGuU3FJdxvvmA0MvGTlYQvQOwaP2IA6IM1Q93VgWTtRKxRvvghM087nR2t
 DTEuUi2NZ+V6gLXd3tT7j6zJifWOq0/BQHIsybEZlraHrjjVaxfsgV1yhRE8y5YpX6h1
 8dBT9kJ4IahcHlVoO2uUOsxFNm8ulpK5xWbaCkiO/o1Gkoyw3b9j+Dy7JwI/ei/Fa2wH
 g3DQ==
X-Gm-Message-State: AB4q+uE3fBpJ6CupLtnsMoARR3aBA3zrBvJY75u8DVIEG658690RbdTY
 m658xdey0pj367qL1OoaDhzh491lQ8TS8yHFr9lKA440suML4OQHyrj0wIX4iUqaGEcTwnaHVw7
 ia78NAlQ=
X-Gm-Gg: AZFdTZc36bJ8nIoTOWfOdsDIStZV4wunXvlCoGYrvBsN1n9VBsI+7043NhSLZX9dUTd
 wUy0bauqDZ29Qlv8+fvwVSXevHoW4lfO1cAb/DraEVDYCqgLHzJ7yUV6CcBejZIHoQq6X8fcckZ
 exibXgdblJL7Dn2NNMyip2baC9/G8oT9NhKu4MhkVE3OGmmrvEg7rYiRUGvVvEjEq7W0MiSKCUS
 9QOQMQMy+Xb3ngXxHT7CyX5Zs2k4ZPF/QieJsOXt3veoN5Sb4oe/9sy2lfr1Tgx+jICx2gXxbbJ
 xJF9whflJDRdj9+vCwLwvfbuJpYGZWM52EGycEO4c6r/Bvg6GpQSMh6aLZrMqJev2hXLUco4rv2
 zdqoejbBpB/yi9ukrGI6PxK/IuTYrI9HoJLmR5ATxQmySPZWrdPwuyuyZoJk+IiwBPcPSuSG3wY
 pQt8FWNFIk3p18lebtzG90QnegI/ZnlL6PuBF1bUR6uIRBF4QNOOr1uGP1xwZoEiJOwR/P9gD8p
 s8xop/0EgehS9rPy8fPjBxglQdNrtOcrfPcnS8XNTuSaSjRf8KpBgIkze7Sj3ZMEP2mOBPNxQYx
 hHNGBtjvoo98W78JuQLljtbcr5rKVfTzoC6rWS5o21s/eWWeJe+Iu/mCPlLOHzMezZ0hYCM=
X-Received: by 2002:a05:600c:4e8f:b0:4bf:4883:848e with SMTP id
 5b1f17b1804b1-4bf4883874cmr37877125e9.31.1798734933974; 
 Thu, 31 Dec 2026 08:35:33 -0800 (PST)
Received: from localhost ([176.114.240.8]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm953376845e9.12.2026.12.31.08.35.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 08:35:33 -0800 (PST)
To: ltp@lists.linux.it
Date: Thu, 31 Dec 2026 17:35:32 +0100
Message-ID: <20261231163533.317703-1-avinesh.kumar@suse.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231154630.4230-1-linuxtestproject.agent@gmail.com>
References: <20261231154630.4230-1-linuxtestproject.agent@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v3 1/2] openposix: Remove tests which join or detach
 detached threads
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

Since issue 7 the POSIX standard says that the behavior of pthread_join()
and pthread_detach() called on a thread ID which does not refer to a
joinable thread is undefined. The [EINVAL] error condition has been
removed.

https://pubs.opengroup.org/onlinepubs/9799919799/functions/pthread_join.html
https://pubs.opengroup.org/onlinepubs/9799919799/functions/pthread_detach.html

The following tests call one or both of these functions on a detached
thread and expect an error. As stated above, the behavior is undefined.
Remove them.

 - pthread_attr_setdetachstate_2-1
 - pthread_detach_1-1
 - pthread_detach_4-1
 - pthread_join_6-1

pthread_join_6-1 was the only test in pthread_join/speculative, remove
the now unused LDLIBS file as well.

Update coverage.txt and assertions.xml to match.

Suggested-by: Martin Doucha <mdoucha@suse.cz>
Signed-off-by: Avinesh Kumar <avinesh.kumar@suse.com>
---
 .../pthread_attr_setdetachstate/2-1.c         | 78 ----------------
 .../assertions.xml                            |  4 +-
 .../pthread_attr_setdetachstate/coverage.txt  |  2 +-
 .../interfaces/pthread_detach/1-1.c           | 88 ------------------
 .../interfaces/pthread_detach/4-1.c           | 89 -------------------
 .../interfaces/pthread_detach/assertions.xml  |  1 -
 .../interfaces/pthread_detach/coverage.txt    |  2 +-
 .../interfaces/pthread_join/assertions.xml    |  5 +-
 .../interfaces/pthread_join/coverage.txt      |  4 +-
 .../interfaces/pthread_join/speculative/6-1.c | 67 --------------
 .../pthread_join/speculative/LDLIBS           |  1 -
 11 files changed, 6 insertions(+), 335 deletions(-)
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/2-1.c
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/1-1.c
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/4-1.c
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_join/speculative/6-1.c
 delete mode 100644 testcases/open_posix_testsuite/conformance/interfaces/pthread_join/speculative/LDLIBS

diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/2-1.c b/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/2-1.c
deleted file mode 100644
index bff117f542f0..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/2-1.c
+++ /dev/null
@@ -1,78 +0,0 @@
-/*
- * Copyright (c) 2002, Intel Corporation. All rights reserved.
- * Created by:  rolla.n.selbak REMOVE-THIS AT intel DOT com
- * This file is licensed under the GPL license.  For the full content
- * of this license, see the COPYING file at the top level of this
- * source tree.
-
- * Test that pthread_attr_setdetachstate()
- *
- * If the thread is created detached, then use of the ID of the newly created
- * thread by the pthread_detach() or pthread_join() function is an error.
- *
- * Steps:
- * 1.  Initialize a pthread_attr_t object using pthread_attr_init().
- * 2.  Using pthread_attr_setdetachstate(), set the detachstate to
- *     PTHREAD_CREATE_DETACHED.
- * 3.  Create a thread with this attribute.
- * 4.  Call pthread_detach() and pthread_join() on this thread, it should give
- *     an error.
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
-
-	pthread_exit(0);
-	return NULL;
-}
-
-int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
-{
-	pthread_t new_th;
-	pthread_attr_t new_attr;
-	int ret_val;
-
-	/* Initialize attribute */
-	if (pthread_attr_init(&new_attr) != 0) {
-		perror("Cannot initialize attribute object\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Set the attribute object to PTHREAD_CREATE_DETACHED. */
-	if (pthread_attr_setdetachstate(&new_attr, PTHREAD_CREATE_DETACHED) !=
-	    0) {
-		perror("Error in pthread_attr_setdetachstate()\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Create a new thread passing it the new attribute object */
-	if (pthread_create(&new_th, &new_attr, a_thread_func, NULL) != 0) {
-		perror("Error creating thread\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* If pthread_join() or pthread_detach fail, that means that the
-	 * test fails as well. */
-	ret_val = pthread_join(new_th, NULL);
-
-	if (ret_val != EINVAL) {
-		printf("Test FAILED\n");
-		return PTS_FAIL;
-	}
-
-	ret_val = pthread_detach(new_th);
-
-	if (ret_val != EINVAL) {
-		printf("Test FAILED\n");
-		return PTS_FAIL;
-	}
-
-	printf("Test PASSED\n");
-	return PTS_PASS;
-}
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/assertions.xml b/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/assertions.xml
index 894d8f00e6c2..ee64c7405b26 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/assertions.xml
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/assertions.xml
@@ -16,8 +16,8 @@
   </assertion>
   <assertion id="2" tag="ref:XSH6:31219:31220">
   If the thread is created detached, then use of the ID of the newly created
-  thread by the pthread_detach() or pthread_join() function will producer an
-  error.
+  thread by the pthread_detach() or pthread_join() function is an error.
+  The behavior is undefined, so no error code can be expected.
   </assertion>
   <assertion id="3" tag="ref:XSH6:31232:31233">
   If success, it returns 0.
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/coverage.txt b/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/coverage.txt
index 1c8dfa974f03..a0fc6f05c550 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/coverage.txt
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_attr_setdetachstate/coverage.txt
@@ -2,7 +2,7 @@ This document defines the coverage for the pthread_attr_getdetachstate function:
 
 Assertion	Tested?
 1		YES
-2		YES
+2		NO ** Behavior is undefined, cannot be tested.
 3		YES
 4		YES
 
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/1-1.c b/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/1-1.c
deleted file mode 100644
index 38ec4380f7aa..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/1-1.c
+++ /dev/null
@@ -1,88 +0,0 @@
-/*
- * Copyright (c) 2002, Intel Corporation. All rights reserved.
- * Created by:  rolla.n.selbak REMOVE-THIS AT intel DOT com
- * This file is licensed under the GPL license.  For the full content
- * of this license, see the COPYING file at the top level of this
- * source tree.
-
- * Test that pthread_detach()
- *
- * shall detach a thread. It shall indicate to the implementation that storage
- * for 'thread' can be reclaimed when that thread terminates.
- *
- * STEPS:
- * 1. Create a joinable thread
- * 2. Detach that thread with pthread_detach()
- * 3. Try and join the thread to test_main() using pthread_join()
- * 4. An error should return from the pthread_join() function saying that the
- *    thread is detched.  The test passes.
- * 5. Else, if pthread_join is successful, the test fails.
- */
-
-#include <pthread.h>
-#include <stdio.h>
-#include <errno.h>
-#include <unistd.h>
-#include "posixtest.h"
-
-static void *a_thread_func()
-{
-	pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, NULL);
-
-	/* If the thread wasn't canceled in 10 seconds, time out */
-	sleep(10);
-
-	perror("Thread couldn't be canceled (at cleanup time), timing out\n");
-	pthread_exit(0);
-	return NULL;
-}
-
-int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
-{
-	pthread_attr_t new_attr;
-	pthread_t new_th;
-	int ret;
-
-	/* Initialize attribute */
-	if (pthread_attr_init(&new_attr) != 0) {
-		perror("Cannot initialize attribute object\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Set the attribute object to be joinable */
-	if (pthread_attr_setdetachstate(&new_attr, PTHREAD_CREATE_JOINABLE) !=
-	    0) {
-		perror("Error in pthread_attr_setdetachstate()\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Create the thread */
-	if (pthread_create(&new_th, &new_attr, a_thread_func, NULL) != 0) {
-		perror("Error creating thread\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Detach the thread. */
-	if (pthread_detach(new_th) != 0) {
-		printf("Error detaching thread\n");
-		return PTS_FAIL;
-	}
-
-	/* Now try and join it.  This should fail. */
-	ret = pthread_join(new_th, NULL);
-
-	/* Cleanup: Cancel the thread */
-	pthread_cancel(new_th);
-
-	if (ret == 0) {
-		printf("Test FAILED\n");
-		return PTS_FAIL;
-	} else if (ret == EINVAL) {
-		printf("Test PASSED\n");
-		return PTS_PASS;
-	} else {
-		perror("Error in pthread_join\n");
-		return PTS_UNRESOLVED;
-	}
-
-}
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/4-1.c b/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/4-1.c
deleted file mode 100644
index ca12b56d9e0e..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/4-1.c
+++ /dev/null
@@ -1,89 +0,0 @@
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
- * 1.Create a detached state thread
- * 2.Detach that thread
- * 3.Check the return value and make sure it is EINVAL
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
-
-	pthread_setcanceltype(PTHREAD_CANCEL_ASYNCHRONOUS, NULL);
-
-	/* If the thread wasn't canceled in 10 seconds, time out */
-	sleep(10);
-
-	perror("Thread couldn't be canceled (at cleanup time), timing out\n");
-	pthread_exit(0);
-	return NULL;
-}
-
-int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
-{
-	pthread_attr_t new_attr;
-	pthread_t new_th;
-	int ret;
-
-	/* Initialize attribute */
-	if (pthread_attr_init(&new_attr) != 0) {
-		perror("Cannot initialize attribute object\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Set the attribute object to be detached */
-	if (pthread_attr_setdetachstate(&new_attr, PTHREAD_CREATE_DETACHED) !=
-	    0) {
-		perror("Error in pthread_attr_setdetachstate()\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Create the thread */
-	if (pthread_create(&new_th, &new_attr, a_thread_func, NULL) != 0) {
-		perror("Error creating thread\n");
-		return PTS_UNRESOLVED;
-	}
-
-	/* Detach the thread. */
-	ret = pthread_detach(new_th);
-
-	/* Cleanup and cancel the thread */
-	pthread_cancel(new_th);
-
-	/* Check return value of pthread_detach() */
-	if (ret != EINVAL) {
-		if (ret == ESRCH) {
-			perror("Error detaching thread\n");
-			return PTS_UNRESOLVED;
-		}
-
-		printf("Test FAILED: Incorrect return code\n");
-		return PTS_FAIL;
-
-	}
-
-	printf("Test PASSED\n");
-	return PTS_PASS;
-}
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/assertions.xml b/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/assertions.xml
index 36d3c46d41ff..0326d896806c 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/assertions.xml
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/assertions.xml
@@ -17,7 +17,6 @@
   </assertion>
   <assertion id="4" tag="ref:XSH6:32951:32956">
   Upon failure, it returns an error number:
-  -[EINVAL] 'thread' does not refer to a joinable thread.
   -[ESRCH] No thread could be found corresponding to that thread ID
 
   It shall not return [EINTR]
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/coverage.txt b/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/coverage.txt
index f1f14cc31442..2d2720b4793c 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/coverage.txt
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_detach/coverage.txt
@@ -1,7 +1,7 @@
 This document defines the coverage for the pthread_detach function:
 
 Assertion	Tested?
-1		YES
+1		NO
 2		YES
 3		YES
 4		YES
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml
index 696f5f6bc0e0..216c274bb935 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/assertions.xml
@@ -30,10 +30,7 @@
 
   pthread_join() MAY fail if:
 
-  -[EINVAL] The implementation has detected that the value specified by
-   'thread' does not refer to a joinable thread.
-  -[EDEADLK] A deadlock was detected or the value of 'thread' specifies the
-   calling thread.
+  -[EDEADLK] A deadlock was detected.
 
   It shall not return an error code of [EINTR]
   </assertion>
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/coverage.txt b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/coverage.txt
index f0125a9a996b..72afacd3039e 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/coverage.txt
+++ b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/coverage.txt
@@ -6,7 +6,5 @@ Assertion	Tested?
 3		YES
 4		NO ** Skipping for now.
 5		YES
-6		YES ** When it specifies 'may' fail and not 'shall' fail,
-		      it will always return PASS, but will return a
-		      PASS and print out a warning if it fails.
+6		YES
 NOTE:
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/speculative/6-1.c b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/speculative/6-1.c
deleted file mode 100644
index 127b724c69e4..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/speculative/6-1.c
+++ /dev/null
@@ -1,67 +0,0 @@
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
- * Testing EINVAL
- *
- * Steps:
- * 1.  Create a new thread that is non-joinable (i.e. detached state
- *     attribute is PTHREAD_CREATE_DETACHED.
- * 2.  Call pthread_join() in main.  It should return EINVAL.
- *     If not, the test fails.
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
-	pthread_attr_t attr;
-	int ret;
-
-	pthread_attr_init(&attr);
-	pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_DETACHED);
-
-	if (pthread_create(&new_th, &attr, a_thread_func, NULL) != 0) {
-		perror("Error creating thread\n");
-		return PTS_UNRESOLVED;
-	}
-
-	ret = pthread_join(new_th, NULL);
-	if (ret != EINVAL) {
-		printf("Test FAILED: Return code should be EINVAL, "
-		       "but is: %d instead.\n", ret);
-		return PTS_FAIL;
-	}
-
-	printf("Test PASSED\n");
-	return PTS_PASS;
-}
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/speculative/LDLIBS b/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/speculative/LDLIBS
deleted file mode 100644
index 1d2c98f43251..000000000000
--- a/testcases/open_posix_testsuite/conformance/interfaces/pthread_join/speculative/LDLIBS
+++ /dev/null
@@ -1 +0,0 @@
--lpthread
-- 
2.98.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
