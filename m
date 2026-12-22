Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62836606A333
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 08:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OMAGDEIS
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id B61BA3E8E12
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 09:55:03 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id A8BCB3C2AF4
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 09:54:48 +0100 (CET)
Received: from mta1.migadu.com (out-220.mta1.migadu.com
 [IPv6:2001:41d0:203:375::dc])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 0460B200056
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 09:54:47 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=99Diycg6CSuePOrm51hC34MTRWnmaTi88hrLbL9cZ+Q=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797929686; v=1; x=1798534486;
 b=OMAGDEISMIGneYDe9Dsm1wrWlLm/oKYf11nwNchBYNd+/FrGsfj59W3vJEesPX67diGxLyht
 uhloM8DITwdRV9zAhL7ervv/pvTOY6EYQ7LIlxoef6NhYJw2vq5/T0CvsIeZzP1HaSAcE728aL+
 K2cmge6wjL9ILV5dBTzKZDZ0=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 839997ca81f7e0f1;
 Tue, 22 Dec 2026 08:54:46 +0000
X-Mizu-Trace-ID: 839997ca81f7e0f1
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 16:54:43 +0800
From: Li Wang <li.wang@linux.dev>
To: Avinesh Kumar <avinesh.kumar@suse.com>
Message-ID: <ayo607FJC9L2KCPi@linux.dev>
Mail-Followup-To: Avinesh Kumar <avinesh.kumar@suse.com>,
	ltp@lists.linux.it
References: <20261218165004.GA242343@pevik>
 <20261218172216.820407-1-avinesh.kumar@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218172216.820407-1-avinesh.kumar@suse.com>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] cve: Add Dirty Wrap kTLS page-cache corruption
 test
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

First, I think this test code is timely. But to be honest,
this test is over-engineered and has a strong AI flavor :),
especially because test framework management, thread lifecycle
management, runtime policy selection, and test logic are
all mixed together, which increases the cost of reviewing
and subsequent maintenance.

Also, considering this is only one CVE-2026-145930, I'm
not sure whether we need to split this test into two:
one race-version and one deterministic-trigger version.

However, those lines could be deleted IMO:

--- a/testcases/cve/dirtywrap.c
+++ b/testcases/cve/dirtywrap.c
@@ -120,10 +120,7 @@ static int tls_fd = -1;
 static int pipe_fd[2] = {-1, -1};
 static int pair_fd[2] = {-1, -1};

-/* Set by the record-open probe when the deterministic trigger cannot work. */
 static int race_mode;
-
-/* Shared state of the race trigger, driven by tst_atomic handshakes. */
 static pthread_t helper_thread;
 static int helper_started;
 static tst_atomic_t helper_step;
@@ -153,7 +150,6 @@ static void close_fds(void)
                SAFE_CLOSE(pair_fd[1]);
 }

-/* A loopback TCP socket connected to itself, with kTLS TX enabled. */
 static int create_tls_socket(void)
 {
        struct sockaddr_in addr;
@@ -274,24 +270,6 @@ static void do_attack(size_t len)
        close_fds();
 }

-static void pin_to_cpu(int cpu)
-{
-       cpu_set_t set;
-
-       if (cpu < 0)
-               return;
-
-       CPU_ZERO(&set);
-       CPU_SET(cpu, &set);
-
-       /* Failure only means a worse chance of winning the race. */
-       sched_setaffinity(0, sizeof(set), &set);
-}
-
-/*
- * The send() of the helper must run at the same time as the page feeds of
- * the main thread, so give the two threads a CPU each when possible.
- */
 static int pick_cpus(void)
 {
        cpu_set_t set;
@@ -318,10 +296,6 @@ static int pick_cpus(void)
        return found == 2 ? 0 : -1;
 }

-/*
- * Runs in the helper thread, where tst_brk() must not be used. Record the
- * error and let the main thread report it or treat the attempt as lost.
- */
 static void helper_send(const void *buf, size_t len)
 {
        ssize_t ret;
@@ -340,7 +314,7 @@ static void *race_sender(void *arg)
 {
        (void)arg;

-       pin_to_cpu(helper_cpu);
+       tst_bind_to_cpu(helper_cpu);
        tst_atomic_store(1, &helper_ready);

        for (;;) {
@@ -373,11 +347,6 @@ static void wait_helper(int step)
        while (tst_atomic_load(&helper_step) != step)
                sched_yield();

-       /*
-        * ENOSPC and short sends mean that the helper's message did not fit
-        * in the record ring because the race was lost, not that the test is
-        * broken.
-        */
        if (!helper_send_error)
                return;

@@ -428,7 +397,6 @@ static void race_attempt(size_t len)
        memset(filler, 'C', sizeof(filler));
        helper_payload_len = len + 1;

-       /* The helper opens the record with a single plaintext byte. */
        tst_atomic_store(STEP_OPEN, &helper_step);
        wait_helper(STEP_OPENED);

@@ -507,10 +475,6 @@ static void setup_race(void)
        SAFE_PIPE(pipe_fd);
        SAFE_SOCKETPAIR(AF_UNIX, SOCK_STREAM, 0, pair_fd);

-       /*
-        * The first byte is a dummy, the rest is the payload that lands in
-        * the file page.
-        */
        helper_payload[0] = RACE_DUMMY;
        for (i = 1; i < sizeof(helper_payload); i++)
                helper_payload[i] = PAYLOAD;


-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
