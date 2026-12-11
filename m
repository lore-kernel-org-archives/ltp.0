Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8EB606A31A
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 06:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=D6dqlQyf;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CIpxSGhi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796970968; h=to : date :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : content-type : content-transfer-encoding : sender : from;
 bh=NWEVBwM0r/Cw+b3Y0LFlWQfteu9ssPZ+zFP3h5Exz8s=;
 b=D6dqlQyfdJ3lW4Qjl2QQCR+c6s161cb8kZqL74RLY2mmz/eE58MLMQyA92fNk2X0clFms
 VWjmxibXY8zTK4vmOiY90g3LSpzSKzyY+f9XxkLb7z1/WB/IUzECJe+Cuj+y4pFvotlJSuj
 Ffmk9WbrRix89FVj5PvGjUITVBUdB0E=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id CF3093E607A
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 07:36:08 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it [217.194.8.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id EE1FA3E2CA7
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 07:35:47 +0100 (CET)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 8F8CD1000955
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 07:35:46 +0100 (CET)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so4523215e9.2
 for <ltp@lists.linux.it>; Thu, 10 Dec 2026 22:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796970946; x=1797575746; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7XZgJtZffmLoUDtJlurPupqy4tehGA2N1p3hU33eyk8=;
 b=CIpxSGhiox0wZqWrO8BY8EMiDkIP3Xks2QrFlUVpN33fNfP8YQ/gP0m3Npd2C58GqP
 vmmvBGjkFKDDxZK4mxCMvLLva3shsMJIO64hxY4sT24fI/4Ce2Cb+0gywsJEK1Ya4dnJ
 wcGcePv2mhh+nLe7BbvnP7DTBGIDxZe9crgNAWk4qUl2XlTPcp2zKcnrXAhzgWA51QR1
 dNSYbNEyERDtAdtP/NzVtXJDuOrcvwpg1mQQuL4Mr4709XvMNdULMHPnHEU1/BbN+KIX
 OGj1TXYoBlrJGfzgwg8Q4KuAkD2Cdxuhuyvv8ziCZ41ULOHAL3UFS33x5oRP94EN44Wb
 NPhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796970946; x=1797575746;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7XZgJtZffmLoUDtJlurPupqy4tehGA2N1p3hU33eyk8=;
 b=feTSj4d1tmp4UBUlnsT+Uw3NvQ8BDsIsFqzQChP91/panf+fXUMZTfIPHyCAKyGwf+
 OYNv09Yxy10OpBgy+fBfr9y/ZnkkXaVBIX4lQGpVJBJEq1IGYqDn5PDOtM0YqnqZIicN
 Z44aL+3pXiYQYsUWYIkvyM65X5puiSirorK4WITwM8YM5tEuRH/xkEi7pWo0U2/dJDyx
 KM1lFqUsxo6yBHxYV9BTtAOyHB1jr3m3YMIGL1eI0V5LsSkgYX/eN22mLJIL5aJ296MP
 lX2INu4zjGaI8T9h4BJHZo0mr4ppl4SW/hOpL89U8qIFASAf8U7xdDjo3A/IDBd3FXPt
 +AMw==
X-Gm-Message-State: APuU4Z/83llpX5+EpUAHWDi4mnecDsYR3ypR+cpNOD2IaI/g9MWbKX4T
 NsuA6MlEm+TK/69F3QUJqU+D5mHye8GYuKgh+SfYDEFOwGGV7TVJmz4hJts9zNESCbcDrd1HxMV
 Is/wEU1WmjFw=
X-Gm-Gg: AZFdTZfwdqD4L5bOJlUx+EdOIbWpUHg/5gzpxlYKiArSp1iQdtTphx5o6X/hQU5Y1dH
 jx4mue1yiDVzzw1GbXPTf5ijK52bNeCC8UXG7EqE/dLwjHz9CHh833FZM+sbLAH29ZFIl1Ij5LX
 jIKuaDDVAp6O4LLPIalALPDm5CKmo1XYHrzBJrrYRe+nAG7YEKVeZKEI5/OXQW3XNlCPoN2vvPC
 2pVN1C4B0cpLX+2JtdjTUZQ93jVe1xv7S3VLCq0Hmy7slD0X/PmYTKokCUbDoEjL/Jzrzi9RDTO
 6HEsbM126/eCDJfebUXf9jABScTdeaEVvQsxPUJV8WM8PV/APH9F2O/0lmrjlDg5etf1i5mmlpa
 AiZoWIAZjZ8JERH4Mo7zGVqOnwmo2Emn+PwHCFPHpdMl8woQbMpRyHoFaSBixGkVIB965UCbTTm
 fXJqRHwF0Iyjd6iybJHRRfK9leFBfhDMH82LQBQ1O9CPXJTvoN4eCChSzUhLaPxqioDZ7kCOVRv
 zTguXoLI/DFdz0urF0+1IKanj7yr2BBwIIVsX71yhN9D+rZKzNbotAEkFEjBIPZO4qQWH3tc5S/
 zFGycp/bFhkOu+4p5iLbF4LPlTPiiYM4g0FBwQ6ohkKuGUx8O0/ZgIHaoOmQNA31QF9ySetIGFf
 47YufU4/wicf4B3eS8ZnLw5oGwasytzL5OYbE9AQhciMXiDdGbL6JfKA=
X-Received: by 2002:a05:600c:3b12:b0:4bc:29f5:f2c2 with SMTP id
 5b1f17b1804b1-4bc29f604c7mr15282765e9.8.1796970945855; 
 Thu, 10 Dec 2026 22:35:45 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4e3422538c2sm3154733f8f.32.2026.12.10.22.35.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 22:35:45 -0800 (PST)
To: ltp@lists.linux.it
Date: Fri, 11 Dec 2026 06:35:40 +0000
Message-ID: <20261211063543.12918-1-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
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
Subject: [LTP] [PATCH v1] landlock08: Fix sporadic EADDRINUSE failures on
 bind()
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wei Gao via ltp <ltp@lists.linux.it>
Reply-To: Wei Gao <wegao@suse.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

The test sporadically fails with EADDRINUSE on bind() due to two
different race conditions in how ports and child processes are handled:

1. Server reallocates addr_port:
   addr_port is determined by TST_GET_UNUSED_PORT(), which opens a
   socket, binds to port 0, retrieves the port, and immediately closes
   the socket. This unreserves the port back to the kernel.
   Immediately after, create_server() calls bind(0) to get a listening
   port. The kernel's ephemeral port allocator can assign the exact same
   port to the server that was just released. When the bind child runs
   test_bind(addr_port), bind() fails with EADDRINUSE because the server
   is already listening on it.

2. Concurrent connect child steals addr_port:
   The parent forks both the bind testing child and the connect testing
   child concurrently without waiting. In test_bind(), the socket is
   bound to addr_port and closed, then Landlock rules are applied, and
   the socket binds to addr_port a second time. Concurrently, the
   connect testing child calls connect() without binding, causing the
   kernel to assign an ephemeral local source port. If the kernel picks
   addr_port, the bind child's second bind() fails with EADDRINUSE.

Fix both issues by decoupling the bind and connect test phases:
- Run the bind testing child first while no server is running.
- Call tst_reap_children() to wait for the bind child to completely
  finish all of its bind tests and exit.
- Only then spawn create_server() and the connect testing child.

This guarantees that:
- The server cannot occupy addr_port while test_bind() is running.
- The connect child cannot run concurrently and race for ephemeral
  ports with the bind child.

Signed-off-by: Wei Gao <wegao@suse.com>
---
 testcases/kernel/syscalls/landlock/landlock08.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/testcases/kernel/syscalls/landlock/landlock08.c b/testcases/kernel/syscalls/landlock/landlock08.c
index 052b016be..bfaa4f0c7 100644
--- a/testcases/kernel/syscalls/landlock/landlock08.c
+++ b/testcases/kernel/syscalls/landlock/landlock08.c
@@ -154,13 +154,6 @@ static void run(void)
 	if (!check_family_support(tc))
 		return;
 
-	if (!SAFE_FORK()) {
-		create_server(tc);
-		exit(0);
-	}
-
-	TST_CHECKPOINT_WAIT(0);
-
 	/* verify bind() syscall accessibility */
 	if (!SAFE_FORK()) {
 		ruleset_attr->handled_access_net = tc->bind_access;
@@ -182,6 +175,15 @@ static void run(void)
 		exit(0);
 	}
 
+	tst_reap_children();
+
+	if (!SAFE_FORK()) {
+		create_server(tc);
+		exit(0);
+	}
+
+	TST_CHECKPOINT_WAIT(0);
+
 	/* verify connect() syscall accessibility */
 	if (!SAFE_FORK()) {
 		ruleset_attr->handled_access_net = tc->connect_access;
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
