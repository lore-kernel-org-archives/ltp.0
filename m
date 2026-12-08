Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78348606A31D
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 14:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=BDZvjOey;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JdsRr7SA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796740180; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=oVz1aN2aYCpbzRp2wzlnf8M0jAmnr0SHH340rBTSXtw=;
 b=BDZvjOeydvaCi4f7n74R5ojl+vNgqHCC/UrjURxzxf7QbP1J+7kloiw6c+CBKE96GKoYO
 fJkq1PzX7AjT3L9g0ATXprzDyq10jRVS1pITrZy4K04jD/30GAh+0FoUG1eZnV1rQ7CLJnW
 oNAkM9qKjH8Ct64UOHyA7aPol6pi3eo=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 0094B3EA542
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 15:29:40 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 6D6C13EA538
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 15:28:44 +0100 (CET)
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id B7AD860035A
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 15:28:43 +0100 (CET)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso29608275e9.2
 for <ltp@lists.linux.it>; Tue, 08 Dec 2026 06:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796740123; x=1797344923; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IBmco0P8hTS5pOjM6VXfyNkWE+qOIUX3b9eezjpV0y0=;
 b=JdsRr7SAugkHjp0FE8M+c8MHljs00uhrqkkcanWt18XZGqzrrj9kyEWxAEWo9JP3fa
 dGdr8WLFEKHGmuLjvrom7vkdGWPscP1jzKPV0gGkfDPqkI4QDyGCg9VcceFIYpkYeMLP
 0Pz6kpBwbuGSO0cvyJyU2sEbjO4fQo5LVd6RmL5bRDpbA5mSCCT/W8XdY4R1HpO5aSG0
 iSQru4p+TPkpn11TTqFIRD4H9JUJVZ5FUxMoXtcNE9NZN+66P2fIbjYAlL1wY5MIZ394
 5Wa4Tbv4YnGu8EDJGlsITaBYEwNq4e0C3K/EKbJBmT+7uij5kLa8QGE3wcUtuC8/v1zd
 Kdjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796740123; x=1797344923;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IBmco0P8hTS5pOjM6VXfyNkWE+qOIUX3b9eezjpV0y0=;
 b=jwtCR+w5tWkrVEoTAW27/Ma7VpHXiIR/17G4b3biaRvQWb52dZj7WcYt/nTQ0BIkUM
 cGpi43/daQV7R+wl3ympWPSNkYyARQvGDkJAfytf2/RCxt41fLhcqnuOVt6KjNCWqhFr
 MdqFrwCJ7TylNvaJpO5hVIizYy90lPBeygSUxdTdrFkUUdJQ+AToB7cLGen4jUqJ2MsK
 2ktih1RMKiECtfVhHpnH3d3rwLmGlsx+dks/Bcc25xXC57ZoEjq/HK0ShSEIiG8/GW8P
 SPrr03gsBLCmNro+Olx7ALMY3jM+9KcsGVrw7afKhjatdmKrlFiYr3halPADZS0HfTCD
 fz/w==
X-Gm-Message-State: APuU4Z82X1hSR7Xr32yebc2g1K8LiXutVphm55ZNsC74R7wrSiLSO8LW
 NOepFUut5h/pj+OkIFGVqYTnzaB/MzfGCJws+ovxu4qeaYlLkKhbG4sxLXzZbWE70C2Hl/iwEWJ
 0v3lvr9XY1xY=
X-Gm-Gg: AZFdTZfND2+ladKrfjfazIzIsKbbiojyFBXcMmkWWbckFFCs7pi3dnk/HQlk+6LCXMq
 PVc9Mu66GcqcUHLuosVVlVDMG7BTmqwm4p7qkzKw8F0qgu1oTbMajnriA6xBxoFCWXutKk4efKD
 np8IYoIR1ngoisPKAnHZlSuQtjKSprNEfbFWvpMH2wXp/Rl35PjXk9sShBIc7ePPNIoCS5vYFwg
 Yuv9We2fLez97LdwFX8zIPpxZo/qK43ALrF3f11wPMOdponvKHO0i/YCQHpHZuv5a0BskJpebCL
 pk2Zz6BxM2Msr/guuNsGb6pQi7aonCgQDRU1/7hYG6Mvnu66ZUwjVxAm8kxtlvVtirWpPW0sLvu
 XNQPhJcceADSQbU+sYncyb351xj3DApcjQc9cOOsvi+kpfQEBsngS5xZ8DrzfiWvTW6OOvCJTb8
 C3RCt7NowWBND2NxEOCuRSol7w0HEiCW26dw+KRIB8p19iC7dgGikmWiOR45RTSwDDMSKwSvWAV
 YGsX9XRGuFkgsEIQ08DuwoSE7iMqzFX+jidmmCoFtois1A84h5VdYBuUGO+DhKYiNNCfKfN2vQr
 yNBf0krYzBg+11T/pG49KGJHPwyDuiFlWNY/hNOf4MOFsPHu4/2P0Y2m8SUtgg2vcjflnUauBTj
 hgjz2AJfCHJOgA1/wQZoYzJt9L6B7S/XKgg==
X-Received: by 2002:a05:600c:1f94:b0:4bb:5d39:95fa with SMTP id
 5b1f17b1804b1-4bbeb8c9d32mr285223395e9.12.1796740123065; 
 Tue, 08 Dec 2026 06:28:43 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 5b1f17b1804b1-4bc06c51f77sm133199705e9.12.2026.12.08.06.28.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:28:42 -0800 (PST)
To: ltp@lists.linux.it
Date: Tue,  8 Dec 2026 14:27:54 +0000
Message-ID: <20261208142832.7670-4-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208142832.7670-1-wegao@suse.com>
References: <20261208142832.7670-1-wegao@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v20 3/3] fsconfig04: Check FSCONFIG_SET_PATH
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

The fsconfig01.c does not test if FSCONFIG_SET_PATH has any effect;
most of the calls there just set a dummy "sync" parameter. This test
case aims to verify if the FSCONFIG_SET_PATH operation can be used
to dynamically change the external journal device of an ext3 or ext4
filesystem.

Closes: https://github.com/linux-test-project/ltp/issues/1169
Signed-off-by: Wei Gao <wegao@suse.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
---
 runtest/syscalls                              |   1 +
 testcases/kernel/syscalls/fsconfig/.gitignore |   1 +
 .../kernel/syscalls/fsconfig/fsconfig04.c     | 167 ++++++++++++++++++
 3 files changed, 169 insertions(+)
 create mode 100644 testcases/kernel/syscalls/fsconfig/fsconfig04.c

diff --git a/runtest/syscalls b/runtest/syscalls
index 7b6a7d376..58d26571d 100644
--- a/runtest/syscalls
+++ b/runtest/syscalls
@@ -452,6 +452,7 @@ fremovexattr02 fremovexattr02
 fsconfig01 fsconfig01
 fsconfig02 fsconfig02
 fsconfig03 fsconfig03
+fsconfig04 fsconfig04
 
 fsmount01 fsmount01
 fsmount02 fsmount02
diff --git a/testcases/kernel/syscalls/fsconfig/.gitignore b/testcases/kernel/syscalls/fsconfig/.gitignore
index cfedae5f7..bd3754c34 100644
--- a/testcases/kernel/syscalls/fsconfig/.gitignore
+++ b/testcases/kernel/syscalls/fsconfig/.gitignore
@@ -1,3 +1,4 @@
 /fsconfig01
 /fsconfig02
 /fsconfig03
+/fsconfig04
diff --git a/testcases/kernel/syscalls/fsconfig/fsconfig04.c b/testcases/kernel/syscalls/fsconfig/fsconfig04.c
new file mode 100644
index 000000000..fa6466cff
--- /dev/null
+++ b/testcases/kernel/syscalls/fsconfig/fsconfig04.c
@@ -0,0 +1,167 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2026 Wei Gao <wegao@suse.com>
+ */
+
+/*\
+ * This test aims to validate :manpage:`fsconfig(2)` with the
+ * ``FSCONFIG_SET_PATH`` operation in dynamically altering the external
+ * journal device of an ext3 or ext4 filesystem.
+ *
+ * Root privileges are required because the test creates and formats loop
+ * devices, and configures filesystems.
+ *
+ * [Algorithm]
+ *
+ * - Acquire three loop devices (``tst_device->dev`` from framework, ``dev1``, ``dev2``).
+ * - Format ``dev1`` and ``dev2`` as external journal devices with the same UUID
+ *   (``-O journal_dev -U <uuid>``).
+ * - Format ``tst_device->dev`` three times to cycle journal associations:
+ *   ``dev1`` -> ``dev2`` -> ``dev1``, so both journal superblocks are consistent.
+ * - Open ``tst_device->dev`` via :manpage:`fsopen(2)` and set the source and journal_path using
+ *   :manpage:`fsconfig(2)` (``FSCONFIG_SET_STRING``) and
+ *   :manpage:`fsconfig(2)` (``FSCONFIG_SET_PATH``).
+ * - Apply ``FSCONFIG_CMD_CREATE`` and verify with ``tune2fs`` that ``tst_device->dev``'s
+ *   journal device is now ``dev2``.
+ *
+ * Implementation notes:
+ *
+ * - To avoid ``journal UUID does not match`` error when switching external
+ *   journal device, we have to assign the same UUID to ``dev1``/``dev2``.
+ * - Before the :manpage:`fsconfig(2)` test, we have to format ``tst_device->dev`` associating to
+ *   ``dev1`` -> ``dev2`` -> ``dev1``. This ensures that both ``dev1``/``dev2`` superblocks contain
+ *   correct content. Otherwise, you will encounter errors such as
+ *   ``EXT4-fs (loop0): External journal has more than one user (unsupported)``
+ *   when switching the external journal device using :manpage:`fsconfig(2)`.
+ */
+
+#include <stdbool.h>
+#include <sys/stat.h>
+#include <sys/sysmacros.h>
+#include "tst_test.h"
+#include "tst_safe_stdio.h"
+#include "lapi/fsmount.h"
+
+#define LOOP_DEV_SIZE 10
+#define UUID "d73c9e5e-97e4-4a9c-b17e-75a931b02660"
+
+static int fd = -1;
+static char *dev1;
+static char *dev2;
+
+static const char *const mkfs_opts_set_UUID[] = {"-F", "-U", UUID, "-O", "journal_dev", NULL};
+
+static void cleanup(void)
+{
+	if (fd != -1)
+		SAFE_CLOSE(fd);
+
+	if (dev1) {
+		tst_detach_device(dev1);
+		free(dev1);
+	}
+
+	if (dev2) {
+		tst_detach_device(dev2);
+		free(dev2);
+	}
+}
+
+static void format_journal_device(const char *dev, const char *journal)
+{
+	char journal_opt[PATH_MAX + 16];
+	const char *const opts[] = {"-F", "-J", journal_opt, NULL};
+
+	snprintf(journal_opt, sizeof(journal_opt), "device=%s", journal);
+	SAFE_MKFS(dev, tst_device->fs_type, opts, NULL);
+}
+
+static void setup(void)
+{
+	fsopen_supported_by_kernel();
+
+	if (tst_prealloc_file("dev1_file", 1024 * 1024, LOOP_DEV_SIZE))
+		tst_brk(TBROK, "Failed to create dev1_file");
+
+	if (tst_prealloc_file("dev2_file", 1024 * 1024, LOOP_DEV_SIZE))
+		tst_brk(TBROK, "Failed to create dev2_file");
+
+	dev1 = SAFE_ATTACH_LOOPDEV("dev1_file");
+	dev2 = SAFE_ATTACH_LOOPDEV("dev2_file");
+}
+
+static void run(void)
+{
+	/* Reset dev1, dev2 and tst_device->dev superblocks before each test run iteration */
+	SAFE_MKFS(dev1, tst_device->fs_type, mkfs_opts_set_UUID, NULL);
+	SAFE_MKFS(dev2, tst_device->fs_type, mkfs_opts_set_UUID, NULL);
+	format_journal_device(tst_device->dev, dev1);
+	format_journal_device(tst_device->dev, dev2);
+	format_journal_device(tst_device->dev, dev1);
+
+	TEST(fd = fsopen(tst_device->fs_type, 0));
+	if (fd == -1)
+		tst_brk(TBROK | TTERRNO, "fsopen() failed");
+
+	TEST(fsconfig(fd, FSCONFIG_SET_STRING, "source", tst_device->dev, 0));
+	if (TST_RET == -1)
+		tst_brk(TBROK | TTERRNO, "fsconfig(FSCONFIG_SET_STRING) failed");
+
+	TEST(fsconfig(fd, FSCONFIG_SET_PATH, "journal_path", dev2, AT_FDCWD));
+	if (TST_RET == -1) {
+		if (TST_ERR == EOPNOTSUPP)
+			tst_brk(TCONF, "fsconfig(FSCONFIG_SET_PATH) not supported");
+		else
+			tst_brk(TFAIL | TTERRNO, "fsconfig(FSCONFIG_SET_PATH) failed");
+	}
+
+	TEST(fsconfig(fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0));
+	if (TST_RET == -1)
+		tst_brk(TFAIL | TTERRNO, "fsconfig(FSCONFIG_CMD_CREATE) failed");
+
+	SAFE_CLOSE(fd);
+
+	char path[PATH_MAX + 32];
+	char device_str[NAME_MAX];
+	bool found = false;
+	struct stat st;
+
+	SAFE_STAT(dev2, &st);
+	unsigned int device_num = (minor(st.st_rdev) & 0xff) | (major(st.st_rdev) << 8) |
+				  ((minor(st.st_rdev) & ~0xff) << 12);
+	snprintf(device_str, sizeof(device_str), "0x%04x", device_num);
+
+	char line[PATH_MAX];
+	FILE *tune2fs;
+
+	snprintf(path, sizeof(path), "tune2fs -l %s 2>&1", tst_device->dev);
+	tune2fs = SAFE_POPEN(path, "r");
+
+	while (fgets(line, PATH_MAX, tune2fs)) {
+		if (*line && strstr(line, "Journal device:") && strstr(line, device_str)) {
+			found = true;
+			break;
+		}
+	}
+
+	TST_EXP_EXPR(found, "Device found in journal");
+
+	pclose(tune2fs);
+}
+
+static struct tst_test test = {
+	.test_all = run,
+	.setup = setup,
+	.cleanup = cleanup,
+	.needs_root = 1,
+	.needs_device = 1,
+	.needs_cmds = (struct tst_cmd []) {
+		{.cmd = "tune2fs"},
+		{}
+	},
+	.filesystems = (struct tst_fs []) {
+		{.type = "ext3"},
+		{.type = "ext4"},
+		{}
+	},
+};
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
