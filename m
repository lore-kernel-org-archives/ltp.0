Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2F6606A31F
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 02:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=ldcdonzQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pvmt5tMJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798425330; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=6Z8a+s+4C649VWOZYgfMXU5Ex39eJeVwacxfrlap+aA=;
 b=ldcdonzQeBo7nN0LS9D5vL1Sy7YW5bjya9WTz0u1hHBuBffDusCMwz8neILc50EQaSqp2
 4RCZxorac6f6RLRsbxB29L0Wk4g3DxTsAvlc1I4+sjqOeReQ0yeXDUlP/IpWBfmokF2jeCG
 a5AA8h55rCkPxit9nYJH7T6XFeUgLoo=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 27A773CF26F
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 03:35:30 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id D39853C21B5
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 03:35:10 +0100 (CET)
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 0515F1400113
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 03:35:09 +0100 (CET)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso34767555e9.3
 for <ltp@lists.linux.it>; Sun, 27 Dec 2026 18:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798425309; x=1799030109; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cDO5ag+/lEzQB8V1iyhlZ0Jyz4dwZivCU/TaFdkfnpA=;
 b=Pvmt5tMJ7H+YmAv3263WaYXPpMOg6nGmeIZ1jcr3gtJ8Mr1jCoVM/tR7Y2Ef0C3fr+
 BO0plhtL7i0At/1aOs4zc6BNWxWzRyigvLwZJH7GZjRd2SCGwOh4VOP5wUfyW5exjRn8
 oPqKSlUibA9js5QZhDaUqpwlbB74CSo36okQxdk3KdT8A1HOMX1E04YQ4MOcsJhaJPJK
 dqhWaRoxpPDHMw4C4quF9zsBBSL3QW5AGp+Yy9yeISQatyqXv41rP0TcrATTgjXZYjPV
 DOw3QwqXYDW9Mn+IKmuaaZTp9/q4m30HrZylg+YHtikbJEbx3jV/bCnbzjP7Y0ovBpw7
 1s3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798425309; x=1799030109;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cDO5ag+/lEzQB8V1iyhlZ0Jyz4dwZivCU/TaFdkfnpA=;
 b=QB6DaS6ZXh9XJrUKPC/iV80ELTY3XhkFTr0Z0YaNS/2iKshDPtOscpWk1IwFwpsgfv
 uOPTHyO6pxHDey783fPVHcNY5APZ1nOrPTdWVvwx/8tXPODI+gbdKc6J2kgL/lUJ9L7M
 basJ1+O8hi8uAIRp7o94BqDzNbmTFRk8cvwfIZZ9n4BZCytgPvifuyNu2Ewofmwc1Jvc
 a6v3iEw2kDUdOvd/SvWag3Dv7aRSv5AY4R8ktQYZE+8jWSt5Jt6jX+z0zFXpJvo2l+mV
 Uc0gNwoy46oPe1lXTTA5zkS+FmEoDBgo4PszqCiLXw4lBjrstTHD2Aczqv6GkCiclLhJ
 L4Eg==
X-Gm-Message-State: AB4q+uHAO+0KL2+IMeozPBjaLIwQmvp8bKqmk7sF/aD3v1+hP+Vjp7LF
 6kE9nW5r4VyqLB9zfUhlaWAdXLsRjl1VKupv2jRzHnBqnHhCxEwC9kcCxyXmJHqu1Xo9jDnmY70
 ouVUoew==
X-Gm-Gg: AZFdTZd5vH3Vzp1WlqvfZv77UP1VntJ0UovPkCmxktGHWt5yfWjXjj3QodumPi8Dhi4
 quWdexruyUjh/TaGiiLkj2I4axvPsHncw82iOiu73T2Q+85dm04zFhLwon0Jwg/4T4HMRgSNekF
 I25xNwy2suRoZKIrgHjDEC+K/BC9Qq1uxZ9ssTAr4/daRYXm03RkjV5xlZUklO1yEyKUkhqSZt+
 Hr2YvdpjhxvENNJfQHZn4VzLkzlgbdKcWop4hMX1snFMZZqQ4VqlQr/qWCKrENfpYG4qwNLDPQH
 NtUJjtt9FTgx+3Z/CxrxJZQZlnQXwfnuBxC+R+/deeLLcUwbFP83Ew6koTZJR/r5d/4eQ2g8TNX
 vmRczohlfGsVzpMVIu553zqN967d8I6mWxF9G9rPAoy0FH0tUq3vsWdrIhmePpL6Sej0E47UTSO
 VEBaT/8iCPsu/x4ZTvSZuqkMz1Q1tTO9ClGtiXlDIH0/cKcofeBrUW8SURf3lcyUkit396z9w5z
 GGYBcE0J9E1xrSB9+xam8+oP6qvHOkr8nAdEkc1+eNHYmqgsj2ReKyZfiwXvctwA/cbTDskMY4Q
 bO9/lVN5HitQK0eXmtrUfuQ5Z3r+Kh1DUjTR4n36VZr/Ot5t7RAh50C+LufZiWK4u/rNyYZWeG5
 2C4P48JrGo3WSeDhpSGXK8tdRgGAdRb4N3ZIyMBn2iBOzjCl1PVPKQW8=
X-Received: by 2002:a05:600c:3b92:b0:4bd:d10f:feee with SMTP id
 5b1f17b1804b1-4bdd10fffd6mr336288855e9.31.1798425309350; 
 Sun, 27 Dec 2026 18:35:09 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 5b1f17b1804b1-4bda3635415sm347402215e9.0.2026.12.27.18.35.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 18:35:09 -0800 (PST)
To: ltp@lists.linux.it
Date: Mon, 28 Dec 2026 02:34:01 +0000
Message-ID: <20261228023502.14437-1-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224022759.2726-1-wegao@suse.com>
References: <20261224022759.2726-1-wegao@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2] tst_mkfs: Retry mkfs when device is busy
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
using exponential backoff starting at 10ms with an upper limit of ~1.5s
total across 8 attempts.

Suggested-by: Li Wang <li.wang@linux.dev>
Signed-off-by: Wei Gao <wegao@suse.com>
---
v1->v2:
- Using exponential backoff starting at 10ms with an upper limit of ~1.5s

 lib/tst_mkfs.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/lib/tst_mkfs.c b/lib/tst_mkfs.c
index 961ffc091..ca56b5ce6 100644
--- a/lib/tst_mkfs.c
+++ b/lib/tst_mkfs.c
@@ -99,8 +99,24 @@ void tst_mkfs_(const char *file, const int lineno, void (cleanup_fn)(void),
 	tst_resm_(file, lineno, TINFO,
 		"Formatting %s with %s opts='%s' extra opts='%s'",
 		dev, fs_type, fs_opts_str, extra_opts_str);
-	ret = tst_cmd(cleanup_fn, argv, "/dev/null", NULL, TST_CMD_PASS_RETVAL |
-				  TST_CMD_TCONF_ON_MISSING);
+
+	useconds_t delay = 10000;
+
+	for (i = 0; i < 8; i++) {
+		ret = tst_cmd(cleanup_fn, argv, "/dev/null", NULL,
+			      TST_CMD_PASS_RETVAL | TST_CMD_TCONF_ON_MISSING);
+		if (!ret || ret == 255)
+			break;
+
+		if (i == 0) {
+			tst_resm_(file, lineno, TINFO,
+				  "mkfs failed with %d, device may be busy, retrying...",
+				  ret);
+		}
+
+		usleep(delay);
+		delay = MIN(delay * 2, (useconds_t)500000);
+	}
 
 	switch (ret) {
 	case 0:
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
