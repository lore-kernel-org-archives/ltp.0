Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15D1606A334
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 05:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=OJ+RNTAi;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=becErB3I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797832501; h=to : date :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : content-type : content-transfer-encoding : sender : from;
 bh=ciMg8e6A3K1odymh2d7Ibc3h4lmZuX8yxv4d/yE72+s=;
 b=OJ+RNTAiTnWs9MHWObSDllZ883sg5HKVOmADSfXVytmceXD+i25x3x/dTqqznNfLWC3HC
 bZRXKZSnDi6ujlnzmYO7H7N7ahZ0WPsvWfU0jpVaN+CIK+Bc7kbyEmBt/7riYhEBe0bWML4
 /n1TGzaTHgY2IT6qIRtZlP8ZQG7a66k=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id F3E0F3E5399
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 06:55:00 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id C80953C00A4
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 06:54:37 +0100 (CET)
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 7CECA2005DC
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 06:54:36 +0100 (CET)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1872248f8f.2
 for <ltp@lists.linux.it>; Sun, 20 Dec 2026 21:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797832476; x=1798437276; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AzOcjpHfsGBqJUAVPehezg/3mr9MWeGLYIPyA7b6l1M=;
 b=becErB3IZT20Je4Lo670hvcHpOTO4z+fVNfT3uEBQjBwfGhu8Mz83w4pIIZ2y6zAXw
 m1XSYOEPcHdjq0FxPTKufbfrj8i5297MnoeEbQLsSlAMshFUkuiy2I+wt/C+p9CYYxQF
 msMcmpVqnlrvM9sv+yE/MXUTFmD5HgxObhs1UcG2W3LtimAa6iUVKOqPBmEgJHhrJYVM
 EXXlt2BlaGYABszc4vcZLg0ozs36Eg32+pxRhthBlqnOKxPPwWOxmkeov59FwjTNXCLV
 6YsKT78ininpzGJyAZL0i7uV+vy1072dpFZnqqQ0V23OJlYDQitINVLQKREWni9V3JKV
 tjTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797832476; x=1798437276;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AzOcjpHfsGBqJUAVPehezg/3mr9MWeGLYIPyA7b6l1M=;
 b=sFUoky6mU7dih6S+0LXIv0J5lBciV2QRj/G+Fg3LmQhAmJNVHerDDwYetHJy6tCmg9
 dYPX7r/bRuwX0DYHp+BZNsVHQQFzTrSzDLCgGiKzmB/HatzyaoZe8Ee2zra1BRjoc8ha
 0Y7+dEHjBjfNxm/RN2bkHfCRycOq9PYLqVFTLbqCmQUayl2BFFiMVD2/mQcV1beWPEJB
 YjenPnrkE3WIMVFExW/N1F5u8e01ouQjwxGCB8nwhgo2VKeaapylJ2CzccJhMwgdcuYS
 0oVy8ScBjcQQADWaKr5qYAPShvoa9zSxY0/WvUytbGiw3aMeFCzT5MmguvIZpbcLLgWt
 oOeA==
X-Gm-Message-State: AB4q+uE6pf6avZbDst2lBzkgtqBs4XTqQTI2So9U9I1Y5os2BsD+95ZD
 XYyOCHyFQwHhpg2m0jeJQdTip8OF/NtQCgIF5AoOnLM+TFtWZ05zfVDMYwAA4hTNJfn4KXYiPHc
 xSzMy9w==
X-Gm-Gg: AZFdTZcJYuyyc+wt/MIOWZQKcJ8FsVDC9hH1bwm8Irt0hMBkiyt1XWsTJzS2nzT8rqH
 jav9biFXCtp3B85jjfeC2CP+WrBssWPdocjCFY3KyYKPUtfPngidvpQXo+g5zYgniYUKTTkT1bR
 xokaKQoAOjsSCU8bNPHfEvZ7ja/G8rCSnXhonaInsoQCXjCe1IPIm7o0mmTrGwoaB5g9NR4IYuS
 4WFA+C3I4qX1lrFpd83AVDeDYOkyjor1I9+oRkGeGq2YLzgDPZZbqj9FaRLpWmf7NHJmTy0EWW6
 bndggXfdmiO3R4CWLIftn64NeJeEy+YqZ6KVtPdtmT4obONgpDsj0uMDMJHuhd3YTFIG0kDlSA9
 b5F5zbQdcXTnrLlg8TyH1tClSPAH78VvpvfLM/L7Py3GVBAMPEuFkrutBSAYE6m3cPpjEQ4cxfS
 O2WexjhWUKo24A07zyfICd6PSgTc87UxdYG1PZqRTrBjmhNf8gEnzOBiKdZa9ZgLFGdNryaILXr
 dgDBcbjgFzVG449FiCTriYYmDaYM8A4ndO0zWq5yfOPt+hD7nrnQ8ba1YYYQ4wtu0YaRxk68NTu
 yFrYGfG0YJqTiJEWjVGBywk5v1TmAeBu05yDQIxzh3w8r0Naxc0Cr74Fni0tsT4c3CkFUwemS4X
 EYy2kzo/QhtvYsE1UN9JxIYMQNQjT/1LuDevq+VMVIsQqz6zOXrYkseg=
X-Received: by 2002:a05:6000:29d8:b0:4ef:d2bd:724b with SMTP id
 ffacd0b85a97d-4efd2bd729cmr1824210f8f.30.1797832475848; 
 Sun, 20 Dec 2026 21:54:35 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4eeeeffdd1dsm13845421f8f.54.2026.12.20.21.54.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:54:35 -0800 (PST)
To: ltp@lists.linux.it
Date: Mon, 21 Dec 2026 05:54:31 +0000
Message-ID: <20261221055433.20296-1-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v1] security/dirtyc0w_shmem: Register SIGCHLD handler
 before fork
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

If the child process exits early (for example, reporting TCONF when
UFFD_FEATURE_MINOR_SHMEM is unsupported), it may exit and emit SIGCHLD
before the parent process finishes waiting on checkpoint 0 and registers
its SIGCHLD handler.

When this race occurs, SIGCHLD is handled with the default action (SIG_DFL)
and discarded. As a consequence, child_early_exit remains false, and the
parent enters the retry loop waiting for the entire test runtime (120s or
more, up to test timeout), causing sporadic test timeouts.

Fix this by registering the SIGCHLD handler before fork() so that any early
child exit is reliably caught.

Signed-off-by: Wei Gao <wegao@suse.com>
---
 testcases/kernel/security/dirtyc0w_shmem/dirtyc0w_shmem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/testcases/kernel/security/dirtyc0w_shmem/dirtyc0w_shmem.c b/testcases/kernel/security/dirtyc0w_shmem/dirtyc0w_shmem.c
index c57f1dd22..e7506c3c3 100644
--- a/testcases/kernel/security/dirtyc0w_shmem/dirtyc0w_shmem.c
+++ b/testcases/kernel/security/dirtyc0w_shmem/dirtyc0w_shmem.c
@@ -63,6 +63,8 @@ static void dirtyc0w_shmem_test(void)
 	SAFE_FILE_PRINTF(TEST_FILE, STR);
 	SAFE_CHMOD(TEST_FILE, 0444);
 
+	SAFE_SIGNAL(SIGCHLD, sighandler);
+
 	pid = SAFE_FORK();
 	if (!pid) {
 		SAFE_SETGID(nobody_gid);
@@ -72,7 +74,6 @@ static void dirtyc0w_shmem_test(void)
 
 	TST_CHECKPOINT_WAIT(0);
 
-	SAFE_SIGNAL(SIGCHLD, sighandler);
 	do {
 		usleep(100000);
 
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
