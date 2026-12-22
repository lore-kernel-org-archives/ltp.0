Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61F2606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 06:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=S6oMkr2Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Nszg1bGR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797922553; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=7ifHgqEhJ7xcthRDva6LufytzkVKIlw6Vpc2P/pBCyc=;
 b=S6oMkr2Yk7aQe+xJP7oL2gq+p9MKoYq2aszKjDEs2CeKFB1ugJ+IneDMj0igEpZiKNFiN
 OhzomNh8uz+eLgtnHIKJWioA+OuAu6I7HENyYGdzByqhcfEN/QVfRcdn60eiC8R8LfCqLCD
 j8kmKW4rDF4g6jCXFfxp23y4ZAjfktM=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 53F373E6082
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 07:55:53 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 639093E532F
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 07:55:14 +0100 (CET)
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id BAB571A0079B
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 07:55:13 +0100 (CET)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso3010895e9.0
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 22:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797922513; x=1798527313; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Iad2qV6AXcdEKnPUb3LVXoeGey/sew+TdieltIiyfgw=;
 b=Nszg1bGRRNIBKUlHjmLnBVgAdG2KsXqUGk5n/+UTBGs9aNs90HzXoVHejIaVVm/bKD
 R4AW9xZeUvnF0fwZ0i9Ukq6jbXYWIPJePFhe7XzhUU68lP5VEt2+s5yIKea0sa4rNvHZ
 pOVYJ01+73TfopjdW0/5OBH0RRfvYDwunxN34VcN+4/VgAMCHiKOQ+tbxKkqOaMopABe
 DkFARRc63wuQqMKuiD3osNvsl1nBbVG7DPFq5iXyEfhPeadJeurI0tnMrcQxY8jPIfRC
 n0Iao1KTTEJA5TW4pvQ5bhxzcAMhKsbCBvilNu9H1aw0e1JFgywa21K6IQt74Knavc7o
 rB7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797922513; x=1798527313;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Iad2qV6AXcdEKnPUb3LVXoeGey/sew+TdieltIiyfgw=;
 b=brVRB4aHA0snx2kq4UbWt8GMxS7q2Jle9/PhmR6AaGzL/OW14NjGRKa1Vy3RNjNDL5
 el6Qe+avT27+Q/+ghzeTgALeU0nDxChqWfNktA6jTOuq+CwrL9Hq+/6UGxc6s0XTKg/I
 WQ9AcpfbGE1K5KNxh8G6AwDdXji/g9OyN3XHsUMoR6wZre83OLAVvvpraVetcfepBwIh
 AgrMloLSWg3U5wrPVsSh1Z/zXD/Zb8ChKT8/86x9IMPnWSD8xjvOT5982cYqaAlIUE98
 LoqGUFo2oo/9BaTnrtsH4PEMzHxzMj/t9gJTNb9EgwPfFovdSLlUQuDysoqtS5w99e9K
 KYYw==
X-Gm-Message-State: AB4q+uFmV3Q6VpaTkBxFzN/zpbVjBNqjM4YbZ3/N8GMqvUYmnif+Mrf+
 bogjZESns/d7Ag1AGnIjvRJ7Sm+bPaWRB7YMD33xTywfwDxNAA4FtHuXNKReD9HrDR5905HjhSp
 7GpFsTw==
X-Gm-Gg: AZFdTZejuFbsGdPnwiSPPX7M4lSMsqSysPvcs1fx42RG0pA72WgqomibmJ//rfOnObA
 upIlIJZlkOryYC9HIPGXd5p7eh9lCLp1rq0s+JjXj2PHdl6DbgMRVEpwW6r3YkU8VwGScWuGyQG
 dNBWOTTIOQu1SQSDRtUTMO0aaOXzyd1sklo5DbE5GllHKxe2ZGxPzrDZS9QEH2BqetTMh2YFMmQ
 49HlhPuWr2kFUAtqZC7b7/ciCh/g6GrZHiko1QEEDebNBM2sKqKv1Kn1jJ0P6LRggW+ZxUAx4eP
 AcG6YR+qRV8riJAUgd80TYjoUFlnlcng+dxh9AHJi/6EBhgEi7PcUkLc/yNw7gQWrIq4zY93tOc
 zdEGwly4CAUM99gVDbcV+i4bjbZtzr4MvAMmpQkukAlhvDt7c4TgHCP63c3QcpPa5nk7VBi8o0f
 w+/B5suqSnrEsgp3ouqfKQ9I2HuHWqzq8/cxNpcEJe8ActnR/B9h2U+cviPLw+6V1iPENWMVIYW
 si/NPc2yw6LY0aEQLlunWLay4G4yXtImWQoOFdkOX+sawhGA3gkG+GtNdNXexTR+DxNGJMKk3zp
 Dk8oiOOgzEsuwwmgspBqHj/63FHZGyrq7o2XDZu5ld7lG++863Aw5QXddUkoqYK6V77tYN2By1i
 eDsrDl98XP4jnBHEWdbSWLB8GS62S+abiGa1lBzUdxX9vJAhZqTlIstA=
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id
 5b1f17b1804b1-4bdcf891a69mr16288155e9.9.1797922513086; 
 Mon, 21 Dec 2026 22:55:13 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm269497835e9.6.2026.12.21.22.55.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 22:55:12 -0800 (PST)
To: ltp@lists.linux.it
Date: Tue, 22 Dec 2026 06:55:02 +0000
Message-ID: <20261222065509.22429-2-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222065509.22429-1-wegao@suse.com>
References: <20261222065509.22429-1-wegao@suse.com>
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
Subject: [LTP] [PATCH v3 1/2] landlock08: Fix sporadic EADDRINUSE failures
 on bind()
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
distinct issues:

1. Server reallocates addr_port:
   addr_port was unreserved because TST_GET_UNUSED_PORT() closes the
   socket immediately. create_server() subsequently calling bind(0)
   could be reassigned the exact same port by the kernel's ephemeral
   port allocator. When the bind child runs test_bind(addr_port), bind()
   fails with EADDRINUSE because the server is already listening on it.

2. Concurrent connect child steals addr_port:
   The parent forked both the bind testing child and the connect testing
   child concurrently without waiting. In test_bind(), the socket is
   bound to addr_port and closed, then Landlock rules are applied, and
   the socket binds to addr_port a second time. Concurrently, the
   connect testing child calls connect() without binding, causing the
   kernel to assign an ephemeral local source port. If the kernel picks
   addr_port, the bind child's second bind() fails with EADDRINUSE.

Fix these issues by:
- Decoupling the test phases:
  - Run the bind testing child first while no server is running.
  - Call tst_reap_children() to wait for the bind child to completely
    finish all of its bind tests and exit.
  - Only spawn create_server() with connect testing child.

Signed-off-by: Wei Gao <wegao@suse.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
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
