Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45609606A31A
	for <ltp@archiver.kernel.org>; Thu, 24 Dec 2026 02:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=MC2X5TTm;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f11fE6s4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798079303; h=to : date :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : content-type : content-transfer-encoding : sender : from;
 bh=qOPXE/IABys5WNZdigFKDwVG5iuQvhdbjzkHyLF/x7U=;
 b=MC2X5TTmTVYA3P5CWS0PzFY+PVw9zUmQwDoKBEmebP6qqOUWHSU6rr4q6cCSFWBs3nMYg
 DQsScLpwvT3poZTqgt8YU5r2jjwAzDPqy9hUXuSFMLmXNB74HDY0pfAoMWtwoY1i/u7Pr87
 Edy2jQqJlMu/lFw5wbrKcqmiVFGGen8=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 6C2463EC68C
	for <ltp@archiver.kernel.org>; Thu, 24 Dec 2026 03:28:23 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 007E33E8E36
 for <ltp@lists.linux.it>; Thu, 24 Dec 2026 03:28:03 +0100 (CET)
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id C3A45200345
 for <ltp@lists.linux.it>; Thu, 24 Dec 2026 03:28:02 +0100 (CET)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso17911115e9.3
 for <ltp@lists.linux.it>; Wed, 23 Dec 2026 18:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798079282; x=1798684082; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BfFAqzbgxsFwVNh8af/XHV495UdIstHcpncOSSDC4ic=;
 b=f11fE6s4l+dimG3CXz20o+bJdOOiW96XIUKfUDWfpHqu+7aA5sdbVOzt28OKDQeOrJ
 6/frlw/jnsKfK2hzvGNjdTfP9kiDa53CXOnrxjHIQ1IwwA6nj1Hirr5aBqlV1fcOi5Ci
 vww+UtK9oIMGhqCZsuqvxZoufoOsVT4HD8CrGtMGQdacCcuKlqluA9QCSc8rl1fWHrOv
 RIoGC3LFizV+lUbGTh92mbRdC2su3hEUPipqpoccwAeEWEbvod3qd8TDH3UKSQcySSp0
 t52Hy/WvW8gsXMUkIIDty3JVtcQxjuQBrAYrb+LqmYlzEvhITIWNhaA6ug4DbzV8WxTN
 0vEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798079282; x=1798684082;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BfFAqzbgxsFwVNh8af/XHV495UdIstHcpncOSSDC4ic=;
 b=DglFQxw8v3oM+0GRsJbGs4bGOnI1Ngm6axa471mHFno3UMLdcOogYMK2D8PAzrFSCL
 WGNKzYaqit138DwoxHml4vdqhf7q53BAcsMwUSR+Vs14bLgLOCttSpYowL7Y0kkt8j8l
 ylYiIjzj2Fr2/fBDvd10Q8ssLdgOVgDMCf6GLNUZWkKtFF/n5nF5teF0PVkD/jUfYIcO
 VUJWUWeDvgEVWsjOLL3Mr/Dr82o0X+dplCV1R3jFcxD+lFwn8Ve98v5wHhljrWhVnMXY
 911xkN2FU4q3ZJ8sAj7Fmm56SDwAbAwWu0j/1MO0MH7h1vbPgRjTbW5mQCcj8EFyo+AR
 fvKQ==
X-Gm-Message-State: AB4q+uEGBuAu5LqflwYLP2osN3Xp3c+rScYuWrj0vYM56JCPxSPkMuM0
 Ed54rsPhnszTcZg7Q7t8YWjrFbQlPFpHSjncs9aYWDQzBnzttB8lugRbKukjBgLQ885wfVCOGHx
 Yg6HRJQ==
X-Gm-Gg: AZFdTZc03qTYSmZ0mdKFMhVpylxllGc4Tno/dhq5pDwfjdRVtXkqM39YXzBJq+7Ysr7
 eX93hFzkxMDVCkw8VrNdE4hr/+kbMyy25VcLSggQW54I9YLJP5DvvrsGU7emL+0vPblEHvqqU2i
 gH6x447skJ64WS6RTw6voiy/LsM5GKzCRB200tkQRtmY3/OOfxZmXVa9UEA2mB1rQpvXAewAcmw
 uAL2Pr04J0XfZhjWy9X0Cl/C1oq5jRSIagRf3ynbAjaBgyDvu/4tWMS51nYgj/Vwh+zlf40Ifr8
 v9TZ0L/gP8y8U+EcYKcN8s+X1I0l/2SYnIfp+GouYmYdHK/a6bcmfFUbxRHgQw27IK/9pZpEhg3
 OvPyItwjHGZjCRw0npmBIKOsO+HaEW2FOMwfQhYGTIDMMnpzXdPDkRmmneqIah+EGqbqeJ6VSjK
 QbB3aS3DB1AXkeS5Z6SHQhImvYiyF4lVsMh/h8mGPzF4M9gwmsP9rVbnQhOyPQr6A1hwMt4uCxO
 5HcJQ1OZpLNa1p/5Xq2BP6L+x9YyE7Bg79LJTYLyXERXpYOwb7eltwxLVPBt1kv17tbRvxhQGCw
 CoLSIpnP9jYXSd3phDmR5SbPr8LhMcFmsjd2t6mlJBMQVeN3QDRtOID1J5dVJKIqYbvQ/J02LhD
 OX37ErsQAKuP4zWIxdP2jWPTC0LUQFC8tq/WGPXTk/UExdCoa1m4aKXpuFC52SY0pOORqjkn901
 tq
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bdcf8bfb23mr138575195e9.13.1798079282233; 
 Wed, 23 Dec 2026 18:28:02 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 5b1f17b1804b1-4bdccbcc642sm169756605e9.0.2026.12.23.18.28.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 18:28:01 -0800 (PST)
To: ltp@lists.linux.it
Date: Thu, 24 Dec 2026 02:27:57 +0000
Message-ID: <20261224022759.2726-1-wegao@suse.com>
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
Subject: [LTP] [PATCH v1] tst_mkfs: Retry mkfs when device is busy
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

When tests iterate over multiple filesystems on a block device (such as
.all_filesystems = 1 in setxattr01), unmounting a filesystem and
immediately formatting the next one can race with udev and background
probing daemons (e.g. udisks2 or blkid).

Commit d09ba862f5e8 ("tst_mkfs: print short hint when mkfs fails in
device busy") noted this issue and added a warning message.

Mitigate this transient failure by retrying tst_cmd() in tst_mkfs_()
up to 50 times with a 100ms delay, similar to the retry logic in
tst_umount(), giving background probing services time to finish and
release the device.

Signed-off-by: Wei Gao <wegao@suse.com>
---
 lib/tst_mkfs.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/lib/tst_mkfs.c b/lib/tst_mkfs.c
index 961ffc091..5b7906664 100644
--- a/lib/tst_mkfs.c
+++ b/lib/tst_mkfs.c
@@ -99,8 +99,15 @@ void tst_mkfs_(const char *file, const int lineno, void (cleanup_fn)(void),
 	tst_resm_(file, lineno, TINFO,
 		"Formatting %s with %s opts='%s' extra opts='%s'",
 		dev, fs_type, fs_opts_str, extra_opts_str);
-	ret = tst_cmd(cleanup_fn, argv, "/dev/null", NULL, TST_CMD_PASS_RETVAL |
-				  TST_CMD_TCONF_ON_MISSING);
+
+	for (i = 0; i < 50; i++) {
+		ret = tst_cmd(cleanup_fn, argv, "/dev/null", NULL, TST_CMD_PASS_RETVAL |
+					  TST_CMD_TCONF_ON_MISSING);
+		if (!ret || ret == 255)
+			break;
+
+		usleep(100000);
+	}
 
 	switch (ret) {
 	case 0:
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
