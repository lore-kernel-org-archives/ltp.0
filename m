Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED9B606A336
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 14:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=rAwY+9Pr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=X6pUZ/KH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796740197; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=YUWpiL6PNfnSbHKfqL+6XvELVduu0bWUEpqDQ1ufMjc=;
 b=rAwY+9PrjZOCnPhP8lzzTLDGWemgQbR8CrKLWxAxuThj2MbaXaBlvn9t0WviBsEk+D3Z/
 Ce1TLeVamYqgjcglGG7jJUjNFdTHDX04/dCZG1tfNy+kuQ6CICfUCIHMQPqfPOHQ6GTVxJK
 jtF/M4IL3Bh2xxqF9qCvNwPIvFm8by0=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 4A90C3EA53B
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 15:29:57 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id C9FCE3EA577
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 15:28:45 +0100 (CET)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id BE2D910001DA
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 15:28:41 +0100 (CET)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso8499555e9.0
 for <ltp@lists.linux.it>; Tue, 08 Dec 2026 06:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796740121; x=1797344921; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=slo83xJyQi7HiUuwAp6JbU8tEPThX9At6cMCL5W7H9M=;
 b=X6pUZ/KHDybiVAI23BWFYxBL6dUIJpQe/OoLzfWX/KRwE9UxUcMVElwFmWEooT7WpP
 UgujSVLor6AzKaSOflqNHLw/ZYF4CMO4bi5GnqAg2bsXApxGDD73JQtyb50PYGXCEVs4
 EveEFRmDLjbJd0sI3ZHeEHCgBxvwU7K3qKWvh2IUVy6oCYVLJAdOJweUFpCvFT7stQtt
 EpgOVCWxroC0jUiO0i6NQy3jwRzdsyFl6ol6us6EXt0XNlqs81oZ12D3V61Ux+AMLqFS
 Ei/1AHEtnIbdhoAe4ISHtJ8Fmg90X0NN94yXCVAM8tc6uy62GntlbAp7AVd9Kk4ErrbL
 IBGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796740121; x=1797344921;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=slo83xJyQi7HiUuwAp6JbU8tEPThX9At6cMCL5W7H9M=;
 b=SY+jBy5ATy2jXa03N7MbO+staTlDQsmAiEGhKE+tdMC0JfoBIVEFaXvhRz8Nj2hr3Z
 J+UkZjrFd6RBxRmdmUhal/DP6M4dLlDyqZroXRG4ugpGePzPqSNTI3+3jjLtlsypmxMw
 dzk94S20YGkV6WCBbrefyiu8BHHoAeBQ3HE/XFIkDuW0H2RrwZ2PPtqv2Z3N2HtM2bmy
 +74E2QVUvnAqJPOvAsu1XN/SQERPaNGJa26qtqHuxUKUGfXDLp35f2Qqllecdzkprma7
 nVuAjtHHlogDC4chM+VXxtDiLQ4U80eWDWp9SQ63ils4iC78dOcpWBlZnHpdxNl73tG+
 cj7g==
X-Gm-Message-State: APuU4Z/Mxi5K9W472MDTO02ZAmaxV9DA5Eb0/eXfLrZtWT6GAuOyi0Lz
 ywCS5ysk5eZMnDO/D6eVwEvH325TsfmgMmlwEqHHSAlJRtDpsDvKOK9G4rYtMHHX4b3gb3mejkO
 WelcCV1Bvdi4=
X-Gm-Gg: AZFdTZd/H8MyHwWtLpvYEil3iuDVwSyeerUDLCWTDoRPwyudlnsG4SfPh4V1oHAxM2W
 pFHaNwknzpwbwrNbkuP9ZNP+OnmN32rk8NstjGtslMc+UzmAPC6IF8RYfi/BxaPpt1lCL6qXniU
 2RGnGFeI86TH49uNOu3C8JoFPNh+gsqpqsqaGQY3EHrvIxB57W3upcqkQoItwOoPyB/MvotfwHr
 uub5zBgHfOP+p0aFDCG5gpD33Cm6yuz4bqEu485s6qcw3eNn3vqgNibSlIYOXI6t1tLY+XN1Ar7
 gJQGRUkBysAoV3/yvYoDABgKSQumcYeojKM6QvBaYhgl9czDBRWFrgtG6bwKWsmbb3Rhyo/BYw7
 hQX9NWpRnXzP3jM3JUKe9s/v9sTK3DYTZCHLhw9bumW2W6AfgJT9i7Uifk/xOGCHyjBby7jZqfu
 7tl61wL9rz65Uf6QaQwpL7KrQ8Ull7REFVPzJj12BhMlwojF80/odQj42y48qfGqWhGR7h/hZUW
 5rVuNVw7wJJ+ORDkn/OrHlY0+tZB7OqlsCO22qjBSmSnENU2565vQiXKV3Xxv37GiGAh87IuEUT
 qC2OaNxH9ktkPHpZHEQ/zxO56RU4eh67a/xoCXEQeNninStrPP5b6kYQ7gClmWBQpyW2zDr/fyT
 4HNz/G0ey2EIA+b+whOjtzd0/h0Zw0ffGKw==
X-Received: by 2002:a05:600c:4987:b0:4bb:679b:fc6 with SMTP id
 5b1f17b1804b1-4bc06d88ab4mr45049835e9.12.1796740121099; 
 Tue, 08 Dec 2026 06:28:41 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4d173ab8d87sm31006868f8f.40.2026.12.08.06.28.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:28:40 -0800 (PST)
To: ltp@lists.linux.it
Date: Tue,  8 Dec 2026 14:27:53 +0000
Message-ID: <20261208142832.7670-3-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208142832.7670-1-wegao@suse.com>
References: <20261208142832.7670-1-wegao@suse.com>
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
Subject: [LTP] [PATCH v20 2/3] newlib_tests: Add tst_attach_loopdev test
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

Add a unit test in lib/newlib_tests/ to verify the newly added
tst_attach_loopdev() function.

The test covers:
- Concurrent allocation of multiple loop devices without collisions.
- Parallel worker stress testing to exercise the exponential backoff
  retry loop upon transient EBUSY conditions.

Suggested-by: Cyril Hrubis <chrubis@suse.cz>
Signed-off-by: Wei Gao <wegao@suse.com>
---
 lib/newlib_tests/.gitignore           |   1 +
 lib/newlib_tests/runtest.sh           |   1 +
 lib/newlib_tests/tst_attach_loopdev.c | 145 ++++++++++++++++++++++++++
 3 files changed, 147 insertions(+)
 create mode 100644 lib/newlib_tests/tst_attach_loopdev.c

diff --git a/lib/newlib_tests/.gitignore b/lib/newlib_tests/.gitignore
index 3a6e1643c..2d4b3d43f 100644
--- a/lib/newlib_tests/.gitignore
+++ b/lib/newlib_tests/.gitignore
@@ -11,6 +11,7 @@ test11
 test13
 test14
 test15
+tst_attach_loopdev
 tst_capability01
 tst_capability02
 tst_cgroup01
diff --git a/lib/newlib_tests/runtest.sh b/lib/newlib_tests/runtest.sh
index 71808ef8b..18b64c07a 100755
--- a/lib/newlib_tests/runtest.sh
+++ b/lib/newlib_tests/runtest.sh
@@ -16,6 +16,7 @@ test_zero_hugepage.sh
 test0[579]
 test1[59]
 test2[04]
+tst_attach_loopdev
 tst_bool_expr
 tst_capability02
 tst_checkpoint
diff --git a/lib/newlib_tests/tst_attach_loopdev.c b/lib/newlib_tests/tst_attach_loopdev.c
new file mode 100644
index 000000000..37bbcc6b9
--- /dev/null
+++ b/lib/newlib_tests/tst_attach_loopdev.c
@@ -0,0 +1,145 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2026 SUSE LLC <wegao@suse.com>
+ */
+
+/*\
+ * Unit test for tst_attach_loopdev().
+ *
+ * Verifies that:
+ * - Multiple backing files can be attached simultaneously to distinct
+ *   loop devices without collision.
+ * - Concurrent workers attaching and detaching loop devices in parallel
+ *   succeed without unhandled EBUSY race conditions.
+ */
+
+#include <sys/types.h>
+#include <unistd.h>
+#include <string.h>
+#include <stdlib.h>
+
+#include "tst_test.h"
+
+#define BACKING_FILE1  "test_loop1.img"
+#define BACKING_FILE2  "test_loop2.img"
+
+#define DEV_SIZE_MB    1
+#define NUM_WORKERS    4
+#define WORKER_LOOPS   5
+
+static char *dev1;
+static char *dev2;
+
+static void cleanup(void)
+{
+	if (dev1) {
+		tst_detach_device(dev1);
+		free(dev1);
+		dev1 = NULL;
+	}
+
+	if (dev2) {
+		tst_detach_device(dev2);
+		free(dev2);
+		dev2 = NULL;
+	}
+}
+
+static void setup(void)
+{
+	if (tst_prealloc_file(BACKING_FILE1, 1024 * 1024, DEV_SIZE_MB))
+		tst_brk(TBROK, "Failed to create %s", BACKING_FILE1);
+
+	if (tst_prealloc_file(BACKING_FILE2, 1024 * 1024, DEV_SIZE_MB))
+		tst_brk(TBROK, "Failed to create %s", BACKING_FILE2);
+}
+
+static void test_multiple_devices(void)
+{
+	dev1 = tst_attach_loopdev(BACKING_FILE1);
+	if (!dev1) {
+		tst_res(TFAIL, "Failed to attach %s to dev1", BACKING_FILE1);
+		return;
+	}
+
+	dev2 = tst_attach_loopdev(BACKING_FILE2);
+	if (!dev2) {
+		tst_res(TFAIL, "Failed to attach %s to dev2", BACKING_FILE2);
+		goto detach1;
+	}
+
+	if (!strcmp(dev1, dev2))
+		tst_res(TFAIL, "dev1 and dev2 assigned identical device: '%s'", dev1);
+	else
+		tst_res(TPASS, "Assigned distinct loop devices: '%s' and '%s'", dev1, dev2);
+
+	if (tst_detach_device(dev2))
+		tst_res(TFAIL, "Failed to detach dev2 '%s'", dev2);
+	else
+		tst_res(TPASS, "Detached dev2 '%s' successfully", dev2);
+
+	free(dev2);
+	dev2 = NULL;
+
+detach1:
+	if (tst_detach_device(dev1))
+		tst_res(TFAIL, "Failed to detach dev1 '%s'", dev1);
+	else
+		tst_res(TPASS, "Detached dev1 '%s' successfully", dev1);
+
+	free(dev1);
+	dev1 = NULL;
+}
+
+static void test_concurrent_contention(void)
+{
+	pid_t pids[NUM_WORKERS];
+	int i;
+
+	for (i = 0; i < NUM_WORKERS; i++) {
+		pids[i] = SAFE_FORK();
+		if (!pids[i]) {
+			char file[32];
+			char *dev;
+			int j;
+
+			snprintf(file, sizeof(file), "worker_%d.img", i);
+			if (tst_prealloc_file(file, 1024 * 1024, DEV_SIZE_MB))
+				tst_brk(TBROK, "Worker %d failed to prealloc %s", i, file);
+
+			for (j = 0; j < WORKER_LOOPS; j++) {
+				dev = SAFE_ATTACH_LOOPDEV(file);
+
+				if (tst_detach_device(dev)) {
+					free(dev);
+					tst_brk(TBROK, "Worker %d loop %d failed detach", i, j);
+				}
+
+				free(dev);
+			}
+
+			exit(0);
+		}
+	}
+
+	for (i = 0; i < NUM_WORKERS; i++)
+		SAFE_WAITPID(pids[i], NULL, 0);
+
+	tst_res(TPASS, "All %d workers attached and detached loop devices concurrently",
+		NUM_WORKERS);
+}
+
+static void run(void)
+{
+	test_multiple_devices();
+	test_concurrent_contention();
+}
+
+static struct tst_test test = {
+	.needs_root = 1,
+	.needs_tmpdir = 1,
+	.forks_child = 1,
+	.setup = setup,
+	.cleanup = cleanup,
+	.test_all = run,
+};
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
