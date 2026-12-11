Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F49606A33F
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 06:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=aZc2LBKe;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BRKHc4Io
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796972357; h=date :
 mime-version : message-id : to : subject : list-id : list-unsubscribe
 : list-archive : list-post : list-help : list-subscribe : from :
 reply-to : cc : content-type : content-transfer-encoding : sender :
 from; bh=8wXEgxcqiAPNabjaMNHwnMKeWEHtPNbs3XBuqUZbdyM=;
 b=aZc2LBKe3GxNgB9zebCBp5wvExQ9Jeld7ezJT4e9X1vl0Mx5LrXgkWT+Pt+3Iay6Mxi9t
 zCtydnPh2p2q0EO6fDxSTG6MrNGCwEfvo2dU9PtCr/62ppXob7kysltz3FU8oLWLCA7h6UR
 skF8EhBlQu39XvK27wdG6SdXeS/alU8=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id DF0033E5EC6
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 07:59:17 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 04A103C025A
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 07:58:57 +0100 (CET)
Received: from mail-oo1-xc48.google.com (mail-oo1-xc48.google.com
 [IPv6:2607:f8b0:4864:20::c48])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 6AE2C200742
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 07:58:57 +0100 (CET)
Received: by mail-oo1-xc48.google.com with SMTP id
 006d021491bc7-71ad76c01c1so808294eaf.3
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 22:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796972336; x=1797577136; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nma9lngq8MItEHxEebKdjHlVo1M9k453DBY+GWwqNEw=;
 b=BRKHc4IoEybRY3uns6jQFBsHZO7seZxwFoM/PhCc0W3E0xI1QcQ6I4NBk6pFKDdaA0
 VdCIuRmeWaIgrnIktJuTYMFAABsHOkBbSiQjgWxzttKFnuDRE8MpqP07yrwyTdyzPNMv
 g71q42xyWElkVzQh06etGSE0lGCcIYDWS7lyPbJUncpXHbY0TbYS9rRi9olaCHSAR//B
 0UfjNj+LdGOnHDc0rNb9tplCCOgLOzGWVEOOVvx5mr0qBLq4stEbSCLBMi4DGmZgYwWg
 AgNC7sZuGEDib3rcRgOxv1FhxW/PZUVK7E/Po1fTjW3VVn4w+RxC4ViXbNUFC99XsLy7
 1u/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796972336; x=1797577136;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nma9lngq8MItEHxEebKdjHlVo1M9k453DBY+GWwqNEw=;
 b=SMDPlUIiJ+CoDUU0wqJ68ENS9ZJAXXjW1w19jwI9O/4JoVB15ZdYUbe5mH6UJMddFY
 8uvIwv1UjAM5Q4doi8R/63wURWWQxDsU9bpadV8doVkc+Cd6RYPp3Qmo4vliO4Bh5uOj
 iK4Bf8yR/sgcSra9wRtFjbb9zljCDatoUou8J1Nels1A0gQmr5/eZFfVM4yBUSdD39SF
 cjfk9ptQHOieJGJ9YQVAS8QaNLT+89iN/ao0PHDjwAFFNcOXaAtHlALgxUkCLxWg2gWo
 arxKxlX9DalyzjL9pADO9tTHHygP1AD5YHpX/icDJF4j2lRAJaLqRvtm3rsqAcCuFE/F
 3nvg==
X-Gm-Message-State: APuU4Z+YeHtwY+lJnAxJLoWL8Yks6J/k3muE04PnHQR915u/Y206Ryik
 vn56SgbDdgFCJBQr1krHBuL1s5VJp38k1ATk8Z/UvfksIodnrTPdKOUuc8ePT2n34T/7oShmuTt
 BQPz2/lYvWOSMr8bz8sv9SjZ7qo7jAYDTp/qRaNhsNooGKQQ/U3IgWtr15pCwl0ucpMcIYrgR/k
 1MxstscRx66l8thADO9h5kNCxSrA==
X-Received: from ioid20.prod.google.com ([2002:a05:6602:1854:b0:9c7:a54b:cec3])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3104:b0:71a:f498:303f
 with SMTP id 006d021491bc7-71c4cf7d549mr1366165eaf.64.1796972335700; Thu, 10
 Dec 2026 22:58:55 -0800 (PST)
Date: Fri, 11 Dec 2026 06:58:50 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211065850.736362-1-wakel@google.com>
To: ltp@lists.linux.it
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH] connect02: Report TCONF when IPV6_ADDRFORM or
 re-listen is rejected
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wake Liu via ltp <ltp@lists.linux.it>
Reply-To: Wake Liu <wakel@google.com>
Cc: Wake Liu <wakel@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

connect02 reproduces CVE-2018-9568 by converting an accepted IPv6 TCP
socket to IPv4 with IPV6_ADDRFORM, disconnecting it with
connect(AF_UNSPEC) and then calling listen() on it again. Two kernel
commits merged in v7.4-rc1, which have also been backported to stable
kernels and to the Android Common Kernel, make this path unreachable.

Commit 31c5ea8a3296 ("ipv6: Remove IPV6_ADDRFORM.") removes the socket
option, so setsockopt(IPV6_ADDRFORM) fails with ENOPROTOOPT and the
test reports TFAIL.

Commit 8cc3aef0cb19 ("tcp: Do not allow buggy transitions between ehash
and lhash2.") makes listen() fail with EINVAL on a socket that was
previously connected. On kernels that have this commit but still
support IPV6_ADDRFORM, SAFE_LISTEN() makes the test report TBROK.

Neither commit fixes CVE-2018-9568 itself. They only make the
reproducer path unreachable, so report TCONF rather than TPASS.

Probe IPV6_ADDRFORM in setup() with a value other than AF_INET. Such a
value is rejected with EINVAL if the option is supported and with
ENOPROTOOPT if it has been removed, regardless of the socket state.
A failure of setsockopt(IPV6_ADDRFORM, AF_INET) in run() is still
reported as TFAIL, so the regression introduced by commit b6f6118901d1
("ipv6: restrict IPV6_ADDRFORM operation"), which made that call fail
with ENOPROTOOPT, is still detected.

Replace SAFE_LISTEN() on the converted socket with TEST(listen()) and
report TCONF when it fails with EINVAL.

Signed-off-by: Wake Liu <wakel@google.com>
---
Failures without this patch:
- Android Common Kernel 6.18 (has both commits):
  connect02.c:95: TFAIL: setsockopt(IPV6_ADDRFORM) failed: ENOPROTOOPT (92)
- Android Common Kernel 6.1 (has only 8cc3aef0cb19 so far):
  connect02.c:107: TBROK: listen(5, 5) failed: EINVAL (22)

Tested on x86_64 with 7.1.6 (neither commit): TPASS, and strace shows
the setup() probe failing with EINVAL. The TCONF paths, and the TFAIL
for the b6f6118901d1 regression, were exercised by injecting
ENOPROTOOPT from setsockopt(IPV6_ADDRFORM) and EINVAL from listen()
with an LD_PRELOAD shim.

 testcases/kernel/syscalls/connect/connect02.c | 30 ++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/testcases/kernel/syscalls/connect/connect02.c b/testcases/kernel/syscalls/connect/connect02.c
index 079bc5bca..7e06b53cc 100644
--- a/testcases/kernel/syscalls/connect/connect02.c
+++ b/testcases/kernel/syscalls/connect/connect02.c
@@ -25,6 +25,12 @@
  *  Date:   Sat Apr 18 16:30:49 2020 +0100
  *
  *  ipv6: fix restrict IPV6_ADDRFORM operation
+ *
+ * The test reports TCONF where the reproducer cannot run: IPV6_ADDRFORM
+ * was removed in Linux v7.4-rc1 by commit 31c5ea8a3296 ("ipv6: Remove
+ * IPV6_ADDRFORM.") and listen() on a previously connected TCP socket
+ * fails with EINVAL since commit 8cc3aef0cb19 ("tcp: Do not allow buggy
+ * transitions between ehash and lhash2.").
  */
 
 #include <sys/types.h>
@@ -44,6 +50,7 @@ static struct sockaddr reset_addr;
 static void setup(void)
 {
 	socklen_t size = sizeof(bind_addr);
+	int optval = AF_INET6;
 
 	tst_init_sockaddr_inet6_bin(&bind_addr, &in6addr_any, 0);
 	tst_init_sockaddr_inet_bin(&bind_addr4, INADDR_ANY, 0);
@@ -51,6 +58,16 @@ static void setup(void)
 	reset_addr.sa_family = AF_UNSPEC;
 
 	listenfd = SAFE_SOCKET(AF_INET6, SOCK_STREAM, IPPROTO_TCP);
+
+	/*
+	 * Values other than AF_INET are rejected with EINVAL if IPV6_ADDRFORM
+	 * is supported and with ENOPROTOOPT if it has been removed.
+	 */
+	TEST(setsockopt(listenfd, SOL_IPV6, IPV6_ADDRFORM, &optval,
+			sizeof(optval)));
+	if (TST_RET == -1 && TST_ERR == ENOPROTOOPT)
+		tst_brk(TCONF | TTERRNO, "IPV6_ADDRFORM is not supported");
+
 	SAFE_BIND(listenfd, (struct sockaddr *)&bind_addr, sizeof(bind_addr));
 	SAFE_LISTEN(listenfd, 5);
 	SAFE_GETSOCKNAME(listenfd, (struct sockaddr *)&bind_addr, &size);
@@ -104,7 +121,18 @@ static void run(void)
 			sizeof(reset_addr));
 		SAFE_BIND(fd, (struct sockaddr *)&bind_addr4,
 			sizeof(bind_addr4));
-		SAFE_LISTEN(fd, 5);
+
+		TEST(listen(fd, 5));
+		if (TST_RET == -1 && TST_ERR == EINVAL)
+			tst_brk(TCONF | TTERRNO,
+				"listen() on a previously connected socket is not allowed");
+
+		if (TST_RET == -1)
+			tst_brk(TBROK | TTERRNO, "listen() failed");
+
+		if (TST_RET != 0)
+			tst_brk(TBROK | TTERRNO,
+				"listen() returned invalid value %ld", TST_RET);
 
 		addrlen = tst_get_connect_address(fd, &client_addr2);
 		confd2 = SAFE_SOCKET(AF_INET, SOCK_STREAM, IPPROTO_TCP);
-- 
2.56.1.987.g2ec0ab4260-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
