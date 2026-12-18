Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667E8606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 19:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=i/Nklpuc
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 016E33E8DFC
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 20:38:35 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 510003C2ABE
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:06 +0100 (CET)
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id A105A1400779
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:05 +0100 (CET)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c55f18343afso27052266b.0
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 11:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797622685; x=1798227485; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8+riONtLfHohHaIXG6Cr6bVL8aQVUIqwEelQOpY/bOc=;
 b=i/NklpucQFG23WOObeCl1Nx0plVeMG+LqZGTBdUh7JqP5SEY1wqdvD6lfK1QFapsOn
 L0Ob3ua32ZyW4cSKmP2P4RN+fj79JQungeIzO6MM0Mwk2HuvYInUy2jskf3NkZC6SaXY
 9L3XseyJKswsE4Vx82QlI+oJbHyPY61Lpgye3NP/4+IqDCicQjoorcogVFpTFMEeOT+1
 qWl/UQpkMgNUtB0KAXAv1j1Hb4x2vb7vL/pvzlVFwzNOQldkJgLuvb7q41I0YVlsQI4O
 NrWlKQEOtiQXISo0jGpykEsWug314HLjiE+xfHdLwEKLBNsceVBqnvoSt8c9ZUjyifgu
 ulwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797622685; x=1798227485;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8+riONtLfHohHaIXG6Cr6bVL8aQVUIqwEelQOpY/bOc=;
 b=F8Fc4GBO2KieMHm1T/idmr5wkqJ5SQGN5MG++WK1CFXaNrgKmjzQ+/fGpm5gRlMW1C
 sJoDGE6fkzJEGlmp99vlDMS1B99SHn1rs+yjZ8pdZN80rtH6RrC3j4ZCQf4sl2lRzUOV
 4yhjkpMAUwHEJzE/Ag1QNBtmvBgAb8I80a8TLzmZ0LNaxPJKwlahBOkzIdeMcIfkgsXi
 4LL6d/4ImTXhqoywI9S7otO2el2ey3CkGtQIaqvd7xf5Aneub9+H9I+CXAJG9mmftxf6
 2huY9XDPOUpphbohWuef1XZnRgvgFkLP2hPUMPr/LrabDjLliJzaNusiOkaBRtEZO6d0
 E2PA==
X-Gm-Message-State: AB4q+uGi6SQw8IFppew+iCKHsf7ihyhBKAozhACwhyvX0lTRpGB7CL2k
 SR3Ke7A+z2jyK7wnn7Rd1OlmI248t+qIoQDIKjOKowMdK/jW0Cdaur0K5WoDVRUZms5IEYV3QV6
 Qdnw5
X-Gm-Gg: AZFdTZf8mwOCBUphNE3t3uetYLDREc9qFmm0UW8cCuVXRF7HR6gKdzHCGLpnue1FIz9
 t+2cp8biTvtCRvBEDKZc56MaOoMS1yMxie4LzAGdYKVUMEpk6JLaGSG5bRX18E/l9yGKNsKyj8G
 yXdLEnrPehepsM1k+PQssKLDXuIGWObXgXrift1svsbG7x1q4tEOCc3W9DTXjc5+/RyRrlRdM2f
 8Q+C7uEh3FCqR3jPsnmQ/t7BeCGcOodHu0t+GJ3t5O3WcsJ3uBcqn5M1H7zRKEE1LC4jZs1qwe+
 XT7ug9LqzDc468IZ7CLobpleKxSmFhajd6526HnvOrcEQ4LZ3EaKik83L/IBbZa4Kalm4iLtuco
 ZWe5NCWfr7e71dIsYhP7nStgzbJAK30RKdxZ9/ugfJeOVhyK90UEfYrjJF0y7UrS1jvkH8zEEsp
 M1nhsMt1hk9TY1YCLH5q6wAm5PiIyWKNGygaqGBsxovQl/li7aAKqCfvGLF2Px39/FLcBCwgLim
 BGpbOfOmWjB7UpYUoLJw/9FXgXKykRdZxT2tUeGNg22EewfRBMnRLeZ9OegSd93YMRL2oCCxrX1
 5wZs5gZvER4MojGdnui5FtUvbSAzZyAlZHh4a10cQczZGW+QMumm9js/CeHfXVCmGOQvzkcqOHN
 15ywewqfI+w==
X-Received: by 2002:a17:906:c201:b0:c55:791f:fe45 with SMTP id
 a640c23a62f3a-c56a35a778amr515441166b.2.1797622684985; 
 Fri, 18 Dec 2026 11:38:04 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670cada4esm293780566b.4.2026.12.18.11.38.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:38:04 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: ltp@lists.linux.it,
	pvorel@suse.cz,
	chrubis@suse.cz
Date: Fri, 18 Dec 2026 20:37:57 +0100
Message-ID: <20261218193800.277497-2-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218193800.277497-1-anders.roxell@linaro.org>
References: <20261218193800.277497-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v4 1/4] openposix: mqueues: Use one thread by default
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

multi_send_rev_1 and multi_send_rev_2 fail without the number of
threads as an argument. Only run-tests.sh passes it, from a .args file
that make install does not install.

Default to one thread like the .args files, and remove the unused
getopt.h include.

Suggested-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
---
 .../stress/mqueues/multi_send_rev_1.c                     | 8 +++++---
 .../stress/mqueues/multi_send_rev_2.c                     | 8 +++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/testcases/open_posix_testsuite/stress/mqueues/multi_send_rev_1.c b/testcases/open_posix_testsuite/stress/mqueues/multi_send_rev_1.c
index 5003681f7bb4..fed92ae755e6 100644
--- a/testcases/open_posix_testsuite/stress/mqueues/multi_send_rev_1.c
+++ b/testcases/open_posix_testsuite/stress/mqueues/multi_send_rev_1.c
@@ -18,7 +18,6 @@
 #include <sys/wait.h>
 #include <sys/mman.h>
 #include <string.h>
-#include <getopt.h>
 #include <pthread.h>
 #include <limits.h>
 #include <mqueue.h>
@@ -28,6 +27,7 @@
 #define MSG_SIZE	128
 #define MAX_MSG		3
 #define Max_Threads	10
+#define DEFAULT_THREADS	1
 #define Name_Size	20
 
 typedef struct {
@@ -96,8 +96,10 @@ int test_main(int argc, char **argv)
 	printf("_POSIX_MESSAGE_PASSING is not defined \n");
 	return PTS_UNRESOLVED;
 #endif */
-	if ((2 != argc) || ((num = atoi(argv[1])) <= 0)) {
-		fprintf(stderr, "Usage: %s number_of_threads\n", argv[0]);
+	if (argc < 2) {
+		num = DEFAULT_THREADS;
+	} else if ((num = atoi(argv[1])) <= 0) {
+		fprintf(stderr, "Usage: %s [number_of_threads]\n", argv[0]);
 		return PTS_FAIL;
 	}
 	if (num > Max_Threads) {
diff --git a/testcases/open_posix_testsuite/stress/mqueues/multi_send_rev_2.c b/testcases/open_posix_testsuite/stress/mqueues/multi_send_rev_2.c
index 9fe44113f704..989273b2da83 100644
--- a/testcases/open_posix_testsuite/stress/mqueues/multi_send_rev_2.c
+++ b/testcases/open_posix_testsuite/stress/mqueues/multi_send_rev_2.c
@@ -18,7 +18,6 @@
 #include <sys/wait.h>
 #include <sys/mman.h>
 #include <string.h>
-#include <getopt.h>
 #include <pthread.h>
 #include <limits.h>
 #include <mqueue.h>
@@ -29,6 +28,7 @@
 #define MSG_SIZE	128
 #define MAX_MSG		5
 #define Max_Threads	100
+#define DEFAULT_THREADS	1
 
 static const char *s_msg_ptr[] =
     { "send_1 1", "send_1 2", "send_1 3", "send_1 4", "send_1 5" };
@@ -85,8 +85,10 @@ int test_main(int argc, char **argv)
 	printf("_POSIX_MESSAGE_PASSING is not defined \n");
 	return PTS_UNRESOLVED;
 #endif */
-	if ((2 != argc) || ((num = atoi(argv[1])) <= 0)) {
-		fprintf(stderr, "Usage: %s number_of_threads\n", argv[0]);
+	if (argc < 2) {
+		num = DEFAULT_THREADS;
+	} else if ((num = atoi(argv[1])) <= 0) {
+		fprintf(stderr, "Usage: %s [number_of_threads]\n", argv[0]);
 		return PTS_FAIL;
 	}
 	if (num > Max_Threads) {
-- 
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
