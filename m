Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDCB606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=aBpwwUNN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XEcl//N2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797960416; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=SJLmGKTp35sd4k546MjeCCj4MqZJxgDTxHROVz3CF+w=;
 b=aBpwwUNN/EdPwXD2+Nc1SIkcCLV3vlELTKTX9IxvduwJ/GNbWFAmjuItTYLhLg4SmZ2Q3
 f5IlDHDzphHNJ6+txiIKmyJmggIHnBiOMAygHl0IeGYJY6djJSEmXEZR1hJSqJN4PSNjjqS
 wsckQmQ13/65t5nDKYDBClInrH6uaSQ=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 36D923EC704
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:26:56 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id A51043E6081
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:38 +0100 (CET)
Received: from mail-dl1-x1246.google.com (mail-dl1-x1246.google.com
 [IPv6:2607:f8b0:4864:20::1246])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 1FCBA1A0090B
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:38 +0100 (CET)
Received: by mail-dl1-x1246.google.com with SMTP id
 a92af1059eb24-1383723dfddso993913c88.0
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 04:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797943236; x=1798548036; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gQzo0Ll8uu0vg4A2gFrPcg+V/rOpDJkYhp1qkTwL83s=;
 b=XEcl//N2jNSnaF17H4wRyZ6TQLlGSRm1vC3BggkBBRPbC/+R6lNI+/h3FqcJR+M2FP
 JZm6LY5y0ux/+xFKPNMpCAeZCQEKGCxHPP8QCNwBR/HV6oBzJ6XiIc4RSm7vASWfE2oj
 0FvhetOCfmEpG0pwF0hsIeWFj5CSr/7ZuR8mGObh6lV5ywOm5aBnYguM7edhBERHk/PK
 LqnIhpD8kKDUaDNul/V0nsW9oJ0tfsc/+PhvVjO+d6qClXgVVbVbFb1ao4BMi9otRp1G
 nEPSKpvBgiiXFspDxD6FkrN6BZx09B4kafkJTwm34t6IWb0SUDlkVrgxR6Ppb6PWQGqo
 nXmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943236; x=1798548036;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gQzo0Ll8uu0vg4A2gFrPcg+V/rOpDJkYhp1qkTwL83s=;
 b=A9WHgNPlPefEEcM/9qPD4j2Sd/NoFxt7uHkgt/kZhlPYhaPJTOZf3TIjg6qRuMs8Vh
 2ZXRIf7cAwd/UlWpElzKK/liJ8ijrqtysAIGEWVLNOj/yKSFXmY61RtVV5w1VGyWW/ra
 Le7T70mnfVRMM70CBJq7QU3/3CHhk4ZdK/dlrhddviZ2HHLqIGNAnca2MNUHiI1Jn0Lc
 cvsp0E+uwyQHhpcXiPe7RV8X9tTQL6HNfFpWU0jm9V/4kDM6e/Ip6kyj7KM2wvAT6Lct
 qmlyD90fD5BKA0lIsohALwnYJ59OLLGLZYVZknhCOP6XSb4VJr5qMG5zdak7lE8tj8Mt
 9TOw==
X-Gm-Message-State: AB4q+uH1BXs8Slswmdwycs40VbaQAdBs3eVS0vcp1zt7JXA0uFxlNJW4
 //RyZjJNDdmpx8sKX5TvN/8T7nZKBQm9MGnyWwpvryu0PAQ7kSe1Sp/enO0cGIHA9m3BtL59RnM
 ASwboL6YLSmVyrXiYzO7NSG9g+KrN4CDE5bx+l4/39ISwQu73FpdlL7B8Eap71aE6h8syzEzxyy
 ouXi/YABwI3hKQ864dNzl+VSmzrvSfA9bdCfqhyg0nBpYjdwGQRWEAGAdwrw==
X-Received: from dlgp25-n2.prod.google.com
 ([2002:a05:7022:b159:20b0:1ba:a4:a0bb])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b190:10b0:1c4:a969:1539 with SMTP id
 a92af1059eb24-1c9b78e407fmr1747198c88.22.1797943235904; 
 Tue, 22 Dec 2026 04:40:35 -0800 (PST)
Date: Tue, 22 Dec 2026 12:40:27 +0000
In-Reply-To: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222124034.2611080-2-kaleshsingh@google.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:17 +0100
Subject: [LTP] [PATCH 1/8] splice06: Initialize pipe-max-size instead of
 domainname in setup()
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Kalesh Singh via ltp <ltp@lists.linux.it>
Reply-To: Kalesh Singh <kaleshsingh@google.com>
Cc: Kelvin Zhang <zhangkelvin@google.com>, Wake Liu <wakel@google.com>,
 Kalesh Singh <kaleshsingh@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

setup() writes DOMAIN_INIT_NAME to /proc/sys/kernel/domainname and then
immediately overwrites the same sysctl with PIPE_MAX_INIT_SIZE instead
of initializing /proc/sys/fs/pipe-max-size. In addition, the hardcoded
65536 matches pipe_max_test_size on 64K page-size kernels, which leaves
splice_write_num() writing the same value already stored in the sysctl.

Write 2 * pipe_max_test_size to PATH_FS_PIPE_MAX_SIZE in setup() and
drop the unused PIPE_MAX_INIT_SIZE macro so both sysctls start with
distinct initial values across all page sizes.

Fixes: 895edeed2ebe ("splice06.c: Add splice check on proc files")
Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
 testcases/kernel/syscalls/splice/splice06.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/testcases/kernel/syscalls/splice/splice06.c b/testcases/kernel/syscalls/splice/splice06.c
index 35a3741d9..bbf065d84 100644
--- a/testcases/kernel/syscalls/splice/splice06.c
+++ b/testcases/kernel/syscalls/splice/splice06.c
@@ -22,7 +22,6 @@
 #include "lapi/splice.h"
 
 #define BUF_SIZE 100
-#define PIPE_MAX_INIT_SIZE 65536
 #define DOMAIN_INIT_NAME "LTP_INIT"
 #define DOMAIN_TEST_NAME "LTP_TEST"
 static int pipe_max_test_size;
@@ -208,7 +207,7 @@ static void setup(void)
 {
 	pipe_max_test_size = getpagesize();
 	file_write_str(PATH_KERN_DOMAINNAME, DOMAIN_INIT_NAME);
-	file_write_num(PATH_KERN_DOMAINNAME, PIPE_MAX_INIT_SIZE);
+	file_write_num(PATH_FS_PIPE_MAX_SIZE, 2 * pipe_max_test_size);
 }
 
 static struct tst_test test = {
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
