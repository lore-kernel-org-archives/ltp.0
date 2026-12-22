Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A313606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 06:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=ogqQ7S5g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NwwGnUsh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797922579; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=PvMNKsHnUYjPbznQhRTc6RfAqpzCb+S61DZHpElYwp4=;
 b=ogqQ7S5gEOg04+NcPPZRMnZfCc8DhY2A9sAorl8dKJ45sxpEq8RQrOR3ZuGgKyhs0wfbS
 qoYoWmWqihPwDIxZ13CEOaKItvALhDLuhB/D0xJYvFPwJuTLXH7oq1CdXSwBqB7lokm9KAK
 4vdieo/sGz03vwdlYf+FQ9r6d/8eI8Y=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 225633E6051
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 07:56:19 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id E55BC3E6048
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 07:55:15 +0100 (CET)
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id E88A460054E
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 07:55:14 +0100 (CET)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bdd16d737bso1812535e9.3
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 22:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797922514; x=1798527314; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XEhdjzVwR5SMf69ybOYMwJU1o5k1oFAt0LZiBQWqy7M=;
 b=NwwGnUsh6J1IEdCuZ+FhYEj3V83Ax1sIozHVhr6ZnMNXfTwCAfJeSZjnUt95xhj6qj
 IaC7MPt/qneLmesrXZF5Suu2y55/bjM7xz9NWS9rvOi4LW3ryo3ooEsqkzhP8bzfhxVu
 WYl6jDnQsMOPEd2lX0DFtah+WUwFImJ3kKK3VEvYkAGUU7eJzfDALQfaS1ariWha64+d
 WBg0E6SBUvbnb6fJhDek8DQrfFiSLNyHTM2bImwG/Z21dvSFJvppEasbxXP1XjLD3bpo
 urdjiOPbWySW4KK5/L21gJXBl1f1RTjUHH33Yy+/tya7l5JOalWgc2yAKDofJfUOcdIS
 Qa5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797922514; x=1798527314;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XEhdjzVwR5SMf69ybOYMwJU1o5k1oFAt0LZiBQWqy7M=;
 b=lMBzrqUjae2Ru4Q6FBnb+E3FG2H6iH7CnBA46fb/o+EUifQmIygELNNvqz1VEMKxu5
 z5Ano83lxyqbZAaQzYG98uUJ0G29RStLzNsp562taaPsHCzYDNqbCLx8z7Oudl/3ob46
 PnW5WVwnc6MzWZNVPM2uaupScv2boVen/VxYyVcfY+oTwx1Q1s2NmzqjRPLkInhHlDoo
 ioOCTuvaf/SiQQmSe8LrRA27tpzOAM/LbbQ3GQ4xLfITt5BNUYtZW7Vul1dCuz/s02a5
 3rmbcReBdvA3KCGDuLcGxMnuCvu4kmJKkiN0kT/FCOqJQ5I2i4V5ZoMeXWUDjKT70ePO
 j02Q==
X-Gm-Message-State: AB4q+uFRyWdI/V6X2l/gtaY6YN3YUULG+gSEzbzebrQ6nRR1derMpnNJ
 J6QQ7zSr4J3ZPtOWNQykO+40VL7tRKUtrxONwDaF4t+Lh4AYNvyJmM+pAz2svIed2ETJALa/cLj
 Mqd12aA==
X-Gm-Gg: AZFdTZcfNhkDiRAVfFgZ9wxlO9MTzsNKytiFwrYs8MpW+yWMT5Yh1fc1DY9YWbZRBR1
 I9mJt6cqH21ZwEwtmh7JNZca130Z/+QR+5gA7jZ8m8Qi8kEn1oHsBKq6UtH2pRoL2Dz7tvUgiOx
 lBQZzNk0yBaTmUd1LbpAsB4MRhrBwaaIlIyH8UscXdMUqyKUcbUat/x9Aa5LpJsrAiW6CL2cyNJ
 YMQuWirA2vlQeOUjjUvHt79ttPu3dbjCr5LX6NUc/Y9EqYY93v37C5sNp51uPJZKzfFf8t12Zrv
 8uwlb9r1MT3KkdRYdGdG14epQA296l0uT5Pr6yQJd4oa0on1gPNjSbEXiuYIhjmoVt9wieJ5BVT
 qTfr1WkxNa99EompL8w1rR8uSXiypUFJhrYSxblCcN7lOuUZLY1pMoUeYwuct2T1Z2LXkGWDdY7
 L4TOp1AydvOQOnvS9C4puxKeWAp3jL08hcaMoQkgqAAoNKYQ5c03vSpFQ3t9AJdi7CrVWMRdNRR
 lNLjEHElLu4VkCQCcYUYpPTP7dyi31qHg/WQAVBaoj5CPBUYjOOSxblm6LaFE3mVpqZNiVLD0hl
 vQnhFDOFidCYvo2LqhnauERvym7suQluOHENKrFa+o0t6qv0q4NtanVz8QZrd8tvf7wwJJ5wFDj
 as2PjF9U5WqTiqvXlSWWK1SnS92xLPbyyR+pBLzb3tg1lvfg2ZVj/ehln3BWaHRO+DrT2VwrnCF
 EW
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id
 5b1f17b1804b1-4bdcf8b9125mr16978955e9.28.1797922514358; 
 Mon, 21 Dec 2026 22:55:14 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4eff9fd21dasm3974737f8f.47.2026.12.21.22.55.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 22:55:14 -0800 (PST)
To: ltp@lists.linux.it
Date: Tue, 22 Dec 2026 06:55:03 +0000
Message-ID: <20261222065509.22429-3-wegao@suse.com>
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
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v3 2/2] landlock08: Fix port endianness on addr_port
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

The test suffers from an endianness mismatch on addr_port:

TST_GET_UNUSED_PORT() returns the probed port in network byte order,
whereas create_socket() (via tst_init_sockaddr_inet*()) and Landlock
rules expect host byte order. On little-endian architectures,
test_bind() binds to a byte-swapped port instead of the probed
unused port, which can collide with an in-use port. Furthermore,
evaluating addr_port + 0x80 adds to the wrong byte, causing the
unauthorized test to jump across the port space instead of testing
an adjacent port (+128).

Fix this issue by:
- Converting addr_port with ntohs() so it is stored in host byte order,
  matching create_socket(), Landlock rules, and addr_port + 0x80 math.

Signed-off-by: Wei Gao <wegao@suse.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
---
 testcases/kernel/syscalls/landlock/landlock08.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/testcases/kernel/syscalls/landlock/landlock08.c b/testcases/kernel/syscalls/landlock/landlock08.c
index bfaa4f0c7..cf6134650 100644
--- a/testcases/kernel/syscalls/landlock/landlock08.c
+++ b/testcases/kernel/syscalls/landlock/landlock08.c
@@ -143,7 +143,7 @@ static void run(void)
 
 	tst_res(TINFO, "Using %s protocol", tc->desc);
 
-	addr_port = TST_GET_UNUSED_PORT(tc->family, tc->type);
+	addr_port = ntohs(TST_GET_UNUSED_PORT(tc->family, tc->type));
 
 	if (landlock_abi < tc->min_abi) {
 		tst_res(TCONF, "%s rules require Landlock ABI v%d",
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
