Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870B1606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 06:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=qIiJHibg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Awx2dtRY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797922534; h=to : date :
 message-id : mime-version : subject : list-id : list-unsubscribe :
 list-archive : list-post : list-help : list-subscribe : from :
 reply-to : content-type : content-transfer-encoding : sender : from;
 bh=gTOmolyx7//I8q4JPEVsgPV/gDsKFIfBCBsheQbEhDY=;
 b=qIiJHibgWaWWn1u/5NSzxkjLJ4eUSSOHtdG3bLwZHoImX7MIMCGIopJeEmmNv+eaUJb0v
 r0Z5LbJ8FfDGLC9eLq40kFYra/soJs/GWUUIRY5aqgIuvZ3pKMIu9969Znvu7UPmxvvK9+e
 nvIaO53eg9vo0vUSz+OSBb1vrJpAr1Q=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 82D023E6080
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 07:55:34 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id DAF263E5231
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 07:55:12 +0100 (CET)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 4900F60029F
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 07:55:12 +0100 (CET)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso3219595e9.1
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 22:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797922512; x=1798527312; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=doDrvwUvTFxGz8Dq/wnhiTiTH4f1nDfxAioVrJ5+1K4=;
 b=Awx2dtRYE+1LwwUFY/p63JxJBDSmLF7VMfv75FpX1QeCe6gN1SDcFScs8K2EbwYkBe
 Vn30uXXRMqWijuzifJNRsXCtIiy7jDakfmx9Ixaf6fYyEn/58mcsfkdqHjXHI2ikE7pD
 jN8ndLrdDNpTbPHQr9dL2ENDgC/8s7PrKTdpkxEsi4EYChmRpVUSWOHUnMEZ2E0Jfnz/
 QBcJpeqMLYBk83tGsNKj+MFAFj9WF/V+0fFWNf6y9w94gjvkixvtC3w1/SKQtGcAaAL9
 xq9YRSefT/52yrvi8T3ClI5qMUjwTkzSL+JZca+XzJWRlTT5605BFRcxeSIKSwErsUtF
 MlHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797922512; x=1798527312;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=doDrvwUvTFxGz8Dq/wnhiTiTH4f1nDfxAioVrJ5+1K4=;
 b=Y9rwb0d1ANTKIuoL+Z/R9oYV4GvyOkigM3UBMwePWpEUrmgFXEGcCASeb2YSsAXs5l
 KuMYgNpsk4EN18ozlngztxosWBjVHtL0uD/scnqN/J7+8PaaWHcnyhqIDwrlDZ12gVuj
 Xhe3haf7WPJ++dOYd1Qzq3dE9fyqR9lZwH96BqusQWoXJlYRv4DWwuf+5xMHNBa/m0Yk
 X0RNOyfSC7maAelATvi+xXE0nkbcd1O0m6CpePjKRGsOCJiV+yVe+Ub2BipxBlQtXkK6
 FyPpXBAXvjHhWYosQ6LKFGGCJ1q6KhfTsL7LLAfZ12JoxJp0/05kZ2hlQ55PiBIa7h8Q
 YOMQ==
X-Gm-Message-State: AB4q+uFTCgLvdX33rqPfGgXK12H4d5AuHUHZAMx+6DjQFQ1eha68FW+h
 dezSK/YbbiA8YGMyBcSReaCNn6LTGHQ92EncPNbFRYihpzPgvjGDSjQQZ49brbJ8GV7u3/bXyny
 5BH22YA==
X-Gm-Gg: AZFdTZch//tpsobGSlMcSjQqsTgHFU8lgRIXX0IHOogfZxV1idmJWWCG7RrU+UsEQ6E
 XSYzkGSescl3VkbmKkEJ7NoMXEEkojvQwV5q+GN0AMaK4r73Sm/EkkW0yJUdOBGc65bb33WPmFk
 XQmo2rlV48XQuSKTgFjYJlKocLFA9aIPBXE4uHAUOxR2qYBV31cWiRXE49qHyPPWPpJEVvkw5N8
 KodpQvDeYOwe+zJqizNS+MVToxmB9ELQ7K8mR/UG0tvPLWUy1Ij6DF8DO3tVL4mJ4Ns/heGrcd8
 z8qqjIojy0P5vrVOVRBki/BNFwIT0WPj1bygjyAIh1XZrqv/3+lRvXFhekRmgDfMm/ectjxJVjv
 MCNQPeCWpA/78Qk3PAdUmg1fyZbbugvZfpjHJZ8kfk1TN8FkQJTCnrMAnHy/0Kya1lLOMp2XN3g
 XTmjy/PQdsBRdRKk9p8Upg/CLNemDkgEaIQoP3XGu6Z3fPZt1iAeKX8WrCju2KjTji2x9QRC7M6
 GswltuAIgtaZuc7Js3YfQGAY1dZx9mC5sd+U3tVvQ6smS8uIQSEEMbFYDh/uBxaKQ9iD1L1/Ih3
 GxECzkUrv8WAJ3EOtqzpJK+FIkuXEsDu10aRBr/CbztcyENYSZfjQeshIQ/6pbYkVEe2vBnnOWU
 Ra++JD5eJBh9f4vMH+YE7bkgU1y7VkCG/iSrqMZTqWXwxnC/Av2aF/CFP
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id
 5b1f17b1804b1-4bdcf8f8c55mr17414375e9.35.1797922511673; 
 Mon, 21 Dec 2026 22:55:11 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4ef09175d3asm22828893f8f.40.2026.12.21.22.55.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 22:55:11 -0800 (PST)
To: ltp@lists.linux.it
Date: Tue, 22 Dec 2026 06:55:01 +0000
Message-ID: <20261222065509.22429-1-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v3 0/2] landlock08: Fix sporadic EADDRINUSE failures
 and port endianness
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

v2->v3:
 -separate commit for ntohs() fix

Wei Gao (2):
  landlock08: Fix sporadic EADDRINUSE failures on bind()
  landlock08: Fix port endianness on addr_port

 .../kernel/syscalls/landlock/landlock08.c      | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
