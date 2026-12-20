Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159AB606A31A
	for <ltp@archiver.kernel.org>; Sun, 20 Dec 2026 22:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=FhY32IYK;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jVq4TZI5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797804611; h=date : to :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : content-type : content-transfer-encoding : sender : from;
 bh=8vuWi/YlS8jzDE8TF+UmpHRcGexmiqOB6Dd0HQAx78E=;
 b=FhY32IYKP7yARGzIobDU/tUWv6/2L1YZzI54B/f/tFFlfT96NudZ5xQb7vPZBDQa9npEb
 9HC8pQMVeQqKDEGARrNxWjhuS5NrSDs2HqwKDW+v1zXVvxFf/wyPz58wbHQFNUjiZAYEcW/
 dWrxU2kaHDVu7T4mYfRURmpLzYHgrxM=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 8659F3C9909
	for <ltp@archiver.kernel.org>; Sun, 20 Dec 2026 23:10:11 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id B0CB33C9909
 for <ltp@lists.linux.it>; Sun, 20 Dec 2026 23:09:52 +0100 (CET)
Received: from mail-24431.protonmail.ch (mail-24431.protonmail.ch
 [109.224.244.31])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id C67951400217
 for <ltp@lists.linux.it>; Sun, 20 Dec 2026 23:09:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797804589; x=1798063789;
 bh=ln/sbQ7RwelOrOlFeBQxkYTwH6uvi2rQyovW7q9eep4=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=jVq4TZI5DwbYVtMPEJKfgwVVA+D88qYM6BNYhgOwUANyCs3H2p08YBMG2cvi/f9Mw
 7Te2+uHXpCTqHh542By2L7s6B3T6O02uajAd3fjZ5gos7P7LW+HH1pkiUjFKhv6GVK
 cWVH0JhliQcKA5mV0HLFZFUklTfSWA2SfxMuUbeqPwlrTcAxrYWf7b1TQwWF6Dulou
 r14e4Bhhya4+RVwKSlkNXVcHL8k1veST5fH+4U0N/arWt1W5dt6sBhJSYZBNgw3Mhr
 jRNPlcEblb4AUflfKUTPB1GxNGd+jBgJBRU1JzxutnpjfZxQEvyZW3tb6mPyjC0OHw
 aE1rKQ30LHk6w==
Date: Sun, 20 Dec 2026 22:09:44 +0000
To: "ltp@lists.linux.it" <ltp@lists.linux.it>
Message-ID: <RsPPafmrY6t7nTQSIqhZKjifoniPx9iW6GCznZ9sDrkTjLdRXxtg82v_D8al3ZKrY4b1hfYZPMbBkaw8NixeIc6fblDjY1IQwWAcHJ3_KFI=@proton.me>
Feedback-ID: 215551648:user:proton
X-Pm-Message-ID: c8160b47651bd47991529e1ea6845a025075ca5d
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH] preadv203: fix data race on stop variable
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Yorrison via ltp <ltp@lists.linux.it>
Reply-To: Harrisoonn@proton.me
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

From 0a28c4af9f55ef40a3541f543c17318bfdf68d0e Mon Sep 17 00:00:00 2001
From: Felipe Yorrison <Harrisoonn@proton.me>
Date: Sun, 20 Dec 2026 18:30:32 -0300
Subject: [PATCH] preadv203: fix data race on stop variable

The stop variable is shared between multiple threads and the main
test thread. It is accessed concurrently by nowait_reader(),
writer_thread(), cache_dropper() and verify_preadv2().

Previously, stop was declared as volatile int. However, volatile
does not provide atomicity or synchronization between threads.
Concurrent reads and writes to this variable therefore constitute
a data race and result in undefined behavior under the C memory
model.

While reviewing the thread synchronization in preadv203, the
unsynchronized accesses to stop were identified.

Replace volatile int with tst_atomic_t and use
tst_atomic_load() and tst_atomic_store() for all accesses to
the shared variable.

This ensures that concurrent accesses to stop use the atomic
operations provided by the LTP framework.

Signed-off-by: Felipe Yorrison <Harrisoonn@proton.me>
---
 testcases/kernel/syscalls/preadv2/preadv203.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/testcases/kernel/syscalls/preadv2/preadv203.c b/testcases/kernel/syscalls/preadv2/preadv203.c
index 96f14ff32..cc4ec0432 100644
--- a/testcases/kernel/syscalls/preadv2/preadv203.c
+++ b/testcases/kernel/syscalls/preadv2/preadv203.c
@@ -54,7 +54,7 @@
 
 static int fds[FILES];
 
-static volatile int stop;
+static tst_atomic_t stop;
 
 static void drop_caches(void)
 {
@@ -107,9 +107,9 @@ static void *nowait_reader(void *unused LTP_ATTRIBUTE_UNUSED)
 		{buf2, sizeof(buf2)},
 	};
 
-	while (!stop) {
+	while (!tst_atomic_load(&stop)) {
 		if (eagain_cnt >= 100 && short_read_cnt >= 10)
-			stop = 1;
+			tst_atomic_store(1, &stop);
 
 		/* Ensure short reads doesn't happen because of tripping on EOF */
 		off_t off = random() % ((CHUNKS - 2) * CHUNK_SZ);
@@ -156,10 +156,10 @@ static void *writer_thread(void *unused)
 		{buf, sizeof(buf)},
 	};
 
-	while (!stop) {
+	while (!tst_atomic_load(&stop)) {
 		int fd = fds[random() % FILES];
 
-		for (j = 0; j < CHUNKS && !stop; j++) {
+		for (j = 0; j < CHUNKS && !tst_atomic_load(&stop); j++) {
 			memset(buf, '0' + j, sizeof(buf));
 
 			off_t off = CHUNK_SZ * j;
@@ -186,7 +186,7 @@ static void *cache_dropper(void *unused)
 {
 	unsigned int drop_cnt = 0;
 
-	while (!stop) {
+	while (!tst_atomic_load(&stop)) {
 		drop_caches();
 		drop_cnt++;
 	}
@@ -201,7 +201,7 @@ static void verify_preadv2(void)
 	pthread_t reader, dropper, writer;
 	void *eagains;
 
-	stop = 0;
+	tst_atomic_store(0, &stop);
 
 	drop_caches();
 
@@ -209,10 +209,10 @@ static void verify_preadv2(void)
 	SAFE_PTHREAD_CREATE(&reader, NULL, nowait_reader, NULL);
 	SAFE_PTHREAD_CREATE(&writer, NULL, writer_thread, NULL);
 
-	while (!stop && tst_remaining_runtime())
+	while (!tst_atomic_load(&stop) && tst_remaining_runtime())
 		usleep(100000);
 
-	stop = 1;
+	tst_atomic_store(1, &stop);
 
 	SAFE_PTHREAD_JOIN(reader, &eagains);
 	SAFE_PTHREAD_JOIN(dropper, NULL);
-- 
2.53.0

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
