Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAEE606A31D
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 01:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=qTJaCtPu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Vd/t/AqS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797213103; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=tV+dFSsi7eLu95V5KMPbREGWTDlam1eJohIFLbdCks4=;
 b=qTJaCtPuqVGo8LttmYKKv2CXtWLTbgFr43DWKGjsy2lPmueJzjV6ZUZopf5e+xmsC67Q9
 9Ga/9nXnlmk7Z8ds/jBwxAx0QJ+pj4pVV/G54DWMoaLN36WQUYXbQ9/NpHev4xcUecBe8Z6
 VF6DVqLHEJOfRk8OfnyhmLUHdErVLdU=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 7878F3EAD01
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 02:51:43 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 6DA0A3E9B42
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 02:51:24 +0100 (CET)
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 9A3471000531
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 02:51:23 +0100 (CET)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so1474684f8f.0
 for <ltp@lists.linux.it>; Sun, 13 Dec 2026 17:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797213083; x=1797817883; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s+VcDukRr/ctAaBPxaN65Anp2K/pYesQtawBmcxYO8I=;
 b=Vd/t/AqSYZzlmJSJejdPcJsGHjXSrJyzTTuYKZlpES0+a2krsZQkn06Wmd3VjljXLN
 ts/28RUsKRal1j62jQx5DV7JH1h16Ony2DXoYsquywAnva2DBHGkESCl079V6nq+CLey
 HNzKKceyuk3SgYLdnj2wXemt5tFtz5XWGjMK6UPXX5y4zhZh+Pk26SKz8bsy55LC6Jvp
 tFTkLemQAdwXQ9jVIiLiKHqP6xF8j/aTOxoWQYt4ODChr0IP1VEwHruzK9iK1FiDr34m
 fdgHY4fhr3KfSndmkUZf3yCLRif1Fy0hfbm/oajVXFmB3mS2uT50KwMsyCVXvPmVO9+h
 mYfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797213083; x=1797817883;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=s+VcDukRr/ctAaBPxaN65Anp2K/pYesQtawBmcxYO8I=;
 b=EW1CS5inxgrs5MfuHC2jMuHnrJGDL7miBfKFWhyGYbRsaYodLa7EhPwbPq5h5NULq0
 5GVcMfy8FgGRbWLcT0XAYkdQNEBxXTIKnh7zSnWkMHdxMV3VFPBp5NHdfbeSjfQrXBmx
 ZtKF0Kk9Yzxjz2U0psVWsmo8H/6065AAjYmeyNRsE5U/urClTvq1QpfUav/maI5S+oph
 LyEizOEaOrjRtWjn9+K7SwHHHlDaBJljnv6ga937LpyEidobIE5cvstOjf0Kt2u+jSuP
 4AMgjdjUeNdn43DHPoQbrcK317NMJ4kXUOtnQB0RL3hyZ9+4nDl81XmaC4gUR62aSJz5
 r0hA==
X-Gm-Message-State: AB4q+uE6DGuwxyxx5R4A4mDTfzWGhOl+pgaQeMyycLWEyraFY8qXpPq7
 Itzs/MF2vEkLKhtqPJDQCqlh2xC3YDEYJ00NYidcEUNo9dFstfSqZvP6F1I62UdirLuXuvVOXFY
 hl0uHf96/
X-Gm-Gg: AZFdTZf8itMunCG651MZd6Po/8oHCl/u1Bbf9UwW2tlja0zlhMwj7TEdX5VzS5zNsTG
 FyVLJoGBXPOKnFOg24BvftEa8EaL4gHd3fE/R+9WiRtiF3RSuRyF+3w25poGcjqTyNFZQFITtc0
 1VM5P9IFZy0XDzAqWult0yU5N0nZYgSHQsYTeXAuiAFlJDLSncxK77iH1OZw2uy5ZQ2Th3UnEQN
 cY42SFTxCyWDDZ8++8kRSt0Rlvt5o5LgKCmsMu0290vs6fz3TOxpRa1ZwjYzavxpnykwb+L3bQi
 r8e314j88etsPg30uE2stBSEopufu8IKHkiD0T3YhOKGlylaffdoEEuz/ZxcK2RwyTY3UZ+IC8N
 qQ6jo87X7NtGOIZTXxNeL0HKmePKoKg5jmpZcKNVqZS5eZ9ckN+OuIgleh0IR+d76DgJxKy4nHk
 uMxNKO44PHsmoKGF5vRtjENgFEsnP+WRSsMHJAjkqAQGWFbsvSpdt8cUxW2KqJxrYY+EKI1HQnP
 vuEHSi2287XJsfxXI8eCNI6IqtPnURW49QyU0wqVtkkC/mPW4th1N/M1RBLX5+Z5br8sncGfmfn
 KYmErsL4E2MAnEnuiCNwwz1g4HMapBQN4ciEqrf1dGM0rizJ8+6lQEcouVMYkfyBSGKejbs+qVW
 lCk/tEPFKPXL2v+LllhUBC2PJYo6lIjbO2A==
X-Received: by 2002:a05:6000:27dc:b0:48c:585b:8825 with SMTP id
 ffacd0b85a97d-4e4b861d40amr7020558f8f.18.1797213083035; 
 Sun, 13 Dec 2026 17:51:23 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4e64cc9cab3sm6740803f8f.36.2026.12.13.17.51.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 17:51:22 -0800 (PST)
To: ltp@lists.linux.it
Date: Mon, 14 Dec 2026 01:51:00 +0000
Message-ID: <20261214015120.14848-1-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211063543.12918-1-wegao@suse.com>
References: <20261211063543.12918-1-wegao@suse.com>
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
Subject: [LTP] [PATCH v2] landlock08: Fix sporadic EADDRINUSE failures and
 port endianness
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

The test sporadically fails with EADDRINUSE on bind() and suffers from
an endianness mismatch on addr_port due to three distinct issues:

1. Endianness mismatch on addr_port:
   TST_GET_UNUSED_PORT() returns the probed port in network byte order,
   whereas create_socket() (via tst_init_sockaddr_inet*()) and Landlock
   rules expect host byte order. On little-endian architectures,
   test_bind() binds to a byte-swapped port instead of the probed
   unused port, which can collide with an in-use port. Furthermore,
   evaluating addr_port + 0x80 adds to the wrong byte, causing the
   unauthorized test to jump across the port space instead of testing
   an adjacent port (+128).

2. Server reallocates addr_port:
   addr_port was unreserved because TST_GET_UNUSED_PORT() closes the
   socket immediately. create_server() subsequently calling bind(0)
   could be reassigned the exact same port by the kernel's ephemeral
   port allocator. When the bind child runs test_bind(addr_port), bind()
   fails with EADDRINUSE because the server is already listening on it.

3. Concurrent connect child steals addr_port:
   The parent forked both the bind testing child and the connect testing
   child concurrently without waiting. In test_bind(), the socket is
   bound to addr_port and closed, then Landlock rules are applied, and
   the socket binds to addr_port a second time. Concurrently, the
   connect testing child calls connect() without binding, causing the
   kernel to assign an ephemeral local source port. If the kernel picks
   addr_port, the bind child's second bind() fails with EADDRINUSE.

Fix these issues by:
- Converting addr_port with ntohs() so it is stored in host byte order,
  matching create_socket(), Landlock rules, and addr_port + 0x80 math.
- Decoupling the test phases:
  - Run the bind testing child first while no server is running.
  - Call tst_reap_children() to wait for the bind child to completely
    finish all of its bind tests and exit.
  - Only spawn create_server() with connect testing child.

Signed-off-by: Wei Gao <wegao@suse.com>
---
v1->v2:
 - Converting addr_port with ntohs()

 .../kernel/syscalls/landlock/landlock08.c      | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/testcases/kernel/syscalls/landlock/landlock08.c b/testcases/kernel/syscalls/landlock/landlock08.c
index 052b016be..cf6134650 100644
--- a/testcases/kernel/syscalls/landlock/landlock08.c
+++ b/testcases/kernel/syscalls/landlock/landlock08.c
@@ -143,7 +143,7 @@ static void run(void)
 
 	tst_res(TINFO, "Using %s protocol", tc->desc);
 
-	addr_port = TST_GET_UNUSED_PORT(tc->family, tc->type);
+	addr_port = ntohs(TST_GET_UNUSED_PORT(tc->family, tc->type));
 
 	if (landlock_abi < tc->min_abi) {
 		tst_res(TCONF, "%s rules require Landlock ABI v%d",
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
