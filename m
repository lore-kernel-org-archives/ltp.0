Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E728C606A31D
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 06:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VLRMGksU
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 467A73E8E73
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 07:35:08 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 1BE2D3E8E68
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 07:34:51 +0100 (CET)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 6C7E31400247
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 07:34:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Id
 ZOrEbPAnACxkmhbsJp5r/StiPXdt0o84IwQWcKHec=; b=VLRMGksUlAYBZCetzk
 iQ1BituBzrzooU5VGpCQ8Yb52gJmVA39Leabkuhigr6nMRaKsgFoirYvn+nabxKu
 iRL7bwRgjiiBVwjKwhP1tmSxHbdIh7z89KKkIzb3r8A6RPfHflTGXK03DefE6t59
 TRoz/Berscurwf1hTf0N3KySE=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wD3PwZi3yBrlu9FPw--.22781S2; 
 Tue, 15 Dec 2026 14:34:11 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: ltp@lists.linux.it
Date: Tue, 15 Dec 2026 14:34:07 +0800
Message-Id: <20261215063407.765814-1-wangxuewen_ky@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3PwZi3yBrlu9FPw--.22781S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfCFykArW3KFy7Xr1Utw4rAFb_yoW8ZFWDAo
 WftFsIkw1kGw1agFn3C3W8tF4fWFWq9r15Jw1rWF47Ka92v3ZxW348K3y3Jas5JrnYk34x
 JFyFqry3Wr18tFyfn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
 AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUOkuxUUUUU
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbCzQPy22sg32MhFgAA3n
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2] syscalls/madvise14: Add test for MADV_COLLAPSE
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Xuewen Wang <wangxuewen@kylinos.cn>, vbabka@kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

From: Xuewen Wang <wangxuewen@kylinos.cn>

Verify that MADV_COLLAPSE synchronously collapses populated anonymous
PMD windows and preserves data. Cover partially populated windows,
repeated collapse, invalid and unmapped ranges, and clamping a
page-aligned request to complete PMD windows.

Use PR_THP_DISABLE_EXCEPT_ADVISED when available to prevent automatic
THP allocation and background collapse without changing system-wide
settings. If the kernel rejects the flag with EINVAL, disable automatic
THP through the top-level and per-size sysfs controls. Extend the LTP
parent's save_restore mechanism to match per-size paths and restore the
active option even if the test child times out or is killed.

Handle resource errors separately from unexpected failures and check
data integrity even after an unsuccessful collapse.

Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
Changes in v2 (addressing review feedback by Vlastimil Babka):
- Probe PR_THP_DISABLE_EXCEPT_ADVISED at runtime. On older kernels,
  disable automatic THP through the top-level and all available per-size
  sysfs controls instead of increasing khugepaged's scan interval.
- Let the LTP parent save and restore the active sysfs options on the
  fallback path, including after a child timeout or SIGKILL.
- Keep positive-test VMAs eligible for explicit collapse without
  MADV_HUGEPAGE. Use guard pages and MADV_DONTDUMP to isolate the VMAs
  while keeping the three clamp windows adjacent.
- Retry EAGAIN up to three attempts for real collapse requests. Report
  ENOMEM, EBUSY and persistent EAGAIN as TCONF for the affected check.
  Also handle ENOMEM on nonempty no-op requests, and verify the original
  data independently of collapse success.
- Check setup madvise() return values, update the clamp comment, and
  create and release a fresh mapping for the unmapped-address check on
  each iteration. Renumber the test to madvise14.

Tested on x86_64:
- Linux 7.3.0-rc3 (prctl path): 100 iterations, 2100 passed, no failures
  or skips. strace confirmed PR_SET_THP_DISABLE with EXCEPT_ADVISED
  returned 0 and found no write-mode opens of THP sysfs files. All 30
  sampled THP settings matched before, during and after the run.
- Linux 6.6.163 (sysfs fallback): 100 iterations, 2100 passed, no failures
  or skips. A 64 KiB THP control set explicitly to always changed to
  never during the test and was restored after normal exit, a test
  timeout and an injected test-child SIGKILL. The machine's original
  THP settings were restored after the verification.

 include/lapi/mmap.h                           |   4 +
 include/lapi/prctl.h                          |   4 +
 include/tst_sys_conf.h                        |   6 +
 lib/tst_sys_conf.c                            |  40 +-
 runtest/syscalls                              |   1 +
 testcases/kernel/syscalls/madvise/.gitignore  |   1 +
 testcases/kernel/syscalls/madvise/madvise14.c | 437 ++++++++++++++++++
 7 files changed, 492 insertions(+), 1 deletion(-)
 create mode 100644 testcases/kernel/syscalls/madvise/madvise14.c

diff --git a/include/lapi/mmap.h b/include/lapi/mmap.h
index 12085ae27..3436511f5 100644
--- a/include/lapi/mmap.h
+++ b/include/lapi/mmap.h
@@ -91,6 +91,10 @@
 # define MADV_PAGEOUT	21
 #endif
 
+#ifndef MADV_COLLAPSE
+# define MADV_COLLAPSE 25
+#endif
+
 #ifndef MAP_DROPPABLE
 # define MAP_DROPPABLE 0x08
 #endif
diff --git a/include/lapi/prctl.h b/include/lapi/prctl.h
index 3394a8581..3aaa46a75 100644
--- a/include/lapi/prctl.h
+++ b/include/lapi/prctl.h
@@ -48,6 +48,10 @@
 # define PR_GET_THP_DISABLE 42
 #endif
 
+#ifndef PR_THP_DISABLE_EXCEPT_ADVISED
+# define PR_THP_DISABLE_EXCEPT_ADVISED (1UL << 1)
+#endif
+
 #ifndef PR_CAP_AMBIENT
 # define PR_CAP_AMBIENT             47
 # define PR_CAP_AMBIENT_IS_SET      1
diff --git a/include/tst_sys_conf.h b/include/tst_sys_conf.h
index e459361d0..5fcf31d70 100644
--- a/include/tst_sys_conf.h
+++ b/include/tst_sys_conf.h
@@ -62,6 +62,12 @@
  */
 #define TST_SR_SKIP (TST_SR_SKIP_MISSING | TST_SR_SKIP_RO)
 
+/** TST_SR_GLOB - Expand shell wildcards in the configuration path. */
+#define TST_SR_GLOB 0x20
+
+/** TST_SR_SYSFS_OPTIONS - Restore only the bracketed active sysfs option. */
+#define TST_SR_SYSFS_OPTIONS 0x40
+
 /**
  * struct tst_path_val - Saving and restoring /proc|sys values.
  *
diff --git a/lib/tst_sys_conf.c b/lib/tst_sys_conf.c
index f69eb3c7f..aa78c50a9 100644
--- a/lib/tst_sys_conf.c
+++ b/lib/tst_sys_conf.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2018 Jan Stancek <jstancek@redhat.com>
  */
 
+#include <glob.h>
 #include <limits.h>
 #include <stdio.h>
 #include <unistd.h>
@@ -62,6 +63,33 @@ int tst_sys_conf_save(const struct tst_path_val *conf)
 	if (!conf || !conf->path)
 		tst_brk(TBROK, "path is empty");
 
+	if (conf->flags & TST_SR_GLOB) {
+		glob_t paths = {0};
+		struct tst_path_val entry = *conf;
+		size_t i;
+		int ret = glob(conf->path, GLOB_ERR, NULL, &paths);
+
+		if (ret == GLOB_NOMATCH) {
+			globfree(&paths);
+			if (conf->flags & TST_SR_SKIP_MISSING)
+				return 1;
+			tst_brk((conf->flags & TST_SR_TBROK_MISSING) ? TBROK : TCONF,
+				"No paths match: %s", conf->path);
+		}
+		if (ret) {
+			globfree(&paths);
+			tst_brk(TBROK, "Cannot expand configuration path %s: %d",
+				conf->path, ret);
+		}
+		entry.flags &= ~TST_SR_GLOB;
+		for (i = 0; i < paths.gl_pathc; i++) {
+			entry.path = paths.gl_pathv[i];
+			tst_sys_conf_save(&entry);
+		}
+		globfree(&paths);
+		return 0;
+	}
+
 	if (access(conf->path, F_OK) != 0) {
 		if (conf->flags & TST_SR_SKIP_MISSING) {
 			tst_res(TINFO | TERRNO, "Path not found: %s",
@@ -107,7 +135,17 @@ int tst_sys_conf_save(const struct tst_path_val *conf)
 			conf->path);
 	}
 
-	tst_sys_conf_save_str(conf->path, line);
+	if (conf->flags & TST_SR_SYSFS_OPTIONS) {
+		char *start = strchr(line, '[');
+		char *end = start ? strchr(start, ']') : NULL;
+
+		if (!end || end == start + 1)
+			tst_brk(TBROK, "Missing active sysfs option in %s", conf->path);
+		*end = '\0';
+		tst_sys_conf_save_str(conf->path, start + 1);
+	} else {
+		tst_sys_conf_save_str(conf->path, line);
+	}
 
 	if (!conf->val)
 		return 0;
diff --git a/runtest/syscalls b/runtest/syscalls
index b7f421a27..ac403e52b 100644
--- a/runtest/syscalls
+++ b/runtest/syscalls
@@ -1100,6 +1100,7 @@ madvise10 madvise10
 madvise11 madvise11
 madvise12 madvise12
 madvise13 madvise13
+madvise14 madvise14
 
 newuname01 newuname01
 
diff --git a/testcases/kernel/syscalls/madvise/.gitignore b/testcases/kernel/syscalls/madvise/.gitignore
index 3e7dbe653..a076f7000 100644
--- a/testcases/kernel/syscalls/madvise/.gitignore
+++ b/testcases/kernel/syscalls/madvise/.gitignore
@@ -10,3 +10,4 @@
 /madvise11
 /madvise12
 /madvise13
+/madvise14
diff --git a/testcases/kernel/syscalls/madvise/madvise14.c b/testcases/kernel/syscalls/madvise/madvise14.c
new file mode 100644
index 000000000..2fe3e3e44
--- /dev/null
+++ b/testcases/kernel/syscalls/madvise/madvise14.c
@@ -0,0 +1,437 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2026 Xuewen Wang <wangxuewen@kylinos.cn>
+ */
+
+/*\
+ * Verify that MADV_COLLAPSE synchronously collapses a PMD-sized window of
+ * base pages into a PMD-mapped anonymous transparent hugepage.
+ *
+ * This is a test for feature implemented in
+ * 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
+ *
+ * MADV_COLLAPSE ignores the system-wide THP sysfs mode and, unlike
+ * khugepaged, the max_ptes_none/max_ptes_swap limits.
+ *
+ * Disable automatic THP for the test process while allowing explicit
+ * MADV_COLLAPSE. On older kernels, disable automatic THP via sysfs and
+ * let the LTP parent restore the system settings.
+ *
+ * [Algorithm]
+ *
+ * - carve PMD-aligned windows out of anonymous mappings
+ * - populate a window with base pages, verify that no THP is present,
+ *   then collapse it and verify the AnonHugePages counter in
+ *   /proc/self/smaps and the page contents
+ * - collapse the same window again (idempotency)
+ * - collapse a window with a single populated page and verify the page
+ *   content and the zero-fill of the unpopulated pages
+ * - verify the error paths (MADV_NOHUGEPAGE, untouched window, unmapped
+ *   page) and the no-op ranges (shorter than one PMD window, zero length)
+ * - verify that a page-aligned but not PMD-aligned start is clamped to
+ *   whole PMD windows instead of being rejected
+ * - discard the windows with MADV_DONTNEED at the start of each run, so
+ *   the test is safe to run repeatedly (-i)
+ */
+
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#define TST_NO_DEFAULT_MAIN
+#include "tst_test.h"
+#include "tst_safe_stdio.h"
+#include "tst_sysfs_assert.h"
+#include "tst_path_defs.h"
+#include "tst_memutils.h"
+#include "lapi/mmap.h"
+#include "lapi/prctl.h"
+
+#define HPAGE_PMD_SYSFS PATH_MM_THP "/hpage_pmd_size"
+
+#define WIN_FULL    0
+#define WIN_PARTIAL 1
+#define WIN_NOHUGEP 2
+#define WIN_EMPTY   3
+
+static char *windows[4];
+static char *bases[4];
+static char *clamp_base;
+static char *clamp_first;
+static char *clamp_second;
+static size_t pmd_size;
+static unsigned long pmd_kb;
+static size_t page_size;
+static struct tst_test test;
+
+/*
+ * Returns the AnonHugePages counter [kB] of the VMA which contains addr,
+ * or -1 if no such VMA exists or the smaps entry has no AnonHugePages
+ * field.  The bounds of the VMA are reported through vstart/vend.
+ */
+static long smaps_anon_huge(const void *addr, unsigned long *vstart,
+			    unsigned long *vend)
+{
+	FILE *f = SAFE_FOPEN("/proc/self/smaps", "r");
+	char line[512];
+	unsigned long start, end, val = 0;
+	int in_vma = 0, seen = 0;
+
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, "%lx-%lx", &start, &end) == 2) {
+			if (in_vma)
+				break;
+			in_vma = (unsigned long)addr >= start &&
+				 (unsigned long)addr < end;
+			if (in_vma) {
+				*vstart = start;
+				*vend = end;
+			}
+			continue;
+		}
+
+		if (in_vma && sscanf(line, "AnonHugePages: %lu", &val) == 1) {
+			seen = 1;
+			break;
+		}
+	}
+
+	SAFE_FCLOSE(f);
+
+	if (!in_vma || !seen)
+		return -1;
+
+	return (long)val;
+}
+
+static void check_anon_huge(const char *desc, const void *addr,
+			    unsigned long expected)
+{
+	unsigned long vstart, vend;
+	long ahp = smaps_anon_huge(addr, &vstart, &vend);
+
+	if (ahp < 0) {
+		tst_res(TFAIL, "%s: no VMA/AnonHugePages entry for %p in smaps",
+			desc, addr);
+		return;
+	}
+
+	/*
+	 * The checked window must be an isolated VMA, otherwise the
+	 * AnonHugePages counter covers more than the window itself.
+	 */
+	if (vstart != (unsigned long)addr || vend - vstart != pmd_size)
+		tst_brk(TBROK, "%s: VMA %lx-%lx is not the isolated window %p",
+			desc, vstart, vend, addr);
+
+	if ((unsigned long)ahp == expected)
+		tst_res(TPASS, "%s: AnonHugePages %lu kB as expected", desc, expected);
+	else
+		tst_res(TFAIL, "%s: AnonHugePages %ld kB, expected %lu kB",
+			desc, ahp, expected);
+}
+
+static char *map_windows(char **base, size_t len)
+{
+	char *addr;
+
+	/* Keep at least one guard page on either side of the aligned range. */
+	*base = SAFE_MMAP(NULL, len + pmd_size + page_size, PROT_NONE,
+			  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	addr = (char *)(((unsigned long)*base + page_size + pmd_size - 1) &
+			~((unsigned long)pmd_size - 1));
+	SAFE_MPROTECT(addr, len, PROT_READ | PROT_WRITE);
+	return addr;
+}
+
+static void check_unmapped(void)
+{
+	void *addr = SAFE_MMAP(NULL, page_size, PROT_NONE,
+			      MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+
+	/* Release the page and test its address before doing more setup. */
+	SAFE_MUNMAP(addr, page_size);
+	TST_EXP_FAIL(madvise(addr, page_size, MADV_COLLAPSE), ENOMEM);
+}
+
+/* Real collapse operations may encounter transient or resource failures. */
+static int collapse_window(const char *desc, void *addr, size_t len)
+{
+	unsigned int attempt;
+
+	for (attempt = 1; attempt <= 3; attempt++) {
+		TEST(madvise(addr, len, MADV_COLLAPSE));
+		if (!TST_RET) {
+			tst_res(TPASS, "%s: MADV_COLLAPSE succeeded", desc);
+			return 1;
+		}
+
+		if (attempt < 3 && TST_ERR == EAGAIN) {
+			tst_res(TINFO | TTERRNO,
+				"%s: MADV_COLLAPSE attempt %u failed, retrying",
+				desc, attempt);
+			usleep(10000);
+			continue;
+		}
+
+		if (TST_ERR == ENOMEM || TST_ERR == EBUSY || TST_ERR == EAGAIN)
+			tst_res(TCONF | TTERRNO,
+				"%s: MADV_COLLAPSE unavailable after %u attempt(s)",
+				desc, attempt);
+		else
+			tst_res(TFAIL | TTERRNO,
+				"%s: MADV_COLLAPSE failed unexpectedly", desc);
+		return 0;
+	}
+
+	return 0;
+}
+
+/* Older kernels allocate collapse state even for these no-op requests. */
+static int collapse_noop(const char *desc, void *addr, size_t len)
+{
+	TEST(madvise(addr, len, MADV_COLLAPSE));
+	if (!TST_RET) {
+		tst_res(TPASS, "%s: MADV_COLLAPSE succeeded", desc);
+		return 1;
+	}
+
+	if (TST_ERR == ENOMEM)
+		tst_res(TCONF | TTERRNO, "%s: collapse state allocation failed", desc);
+	else
+		tst_res(TFAIL | TTERRNO, "%s: MADV_COLLAPSE failed unexpectedly", desc);
+	return 0;
+}
+
+static char pattern_byte(size_t i)
+{
+	return (char)(i ^ (i >> 12));
+}
+
+static void fill_pattern(void *addr, size_t len)
+{
+	size_t i;
+
+	for (i = 0; i < len; i++)
+		((char *)addr)[i] = pattern_byte(i);
+}
+
+static void verify_pattern(const char *desc, void *addr, size_t len)
+{
+	size_t i, bad = 0, first = 0;
+
+	for (i = 0; i < len; i++) {
+		if (((char *)addr)[i] != pattern_byte(i)) {
+			if (!bad)
+				first = i;
+			bad++;
+		}
+	}
+
+	if (!bad) {
+		tst_res(TPASS, "%s: page contents preserved (%zu bytes)", desc, len);
+		return;
+	}
+
+	tst_res(TFAIL, "%s: %zu of %zu bytes corrupted, first at offset %zu",
+		desc, bad, len, first);
+}
+
+static void verify_zero(const char *desc, void *addr, size_t from, size_t len)
+{
+	size_t i;
+
+	for (i = from; i < from + len; i++) {
+		if (((char *)addr)[i]) {
+			tst_res(TFAIL, "%s: byte %zu is %d, expected zero fill",
+				desc, i, ((char *)addr)[i]);
+			return;
+		}
+	}
+
+	tst_res(TPASS, "%s: %zu bytes zero-filled as expected", desc, len);
+}
+
+static void setup(void)
+{
+	int i;
+
+	tst_res(TINFO, "Automatic THP disabled via %s",
+		test.save_restore ? "sysfs fallback" : "PR_THP_DISABLE_EXCEPT_ADVISED");
+
+	page_size = SAFE_SYSCONF(_SC_PAGESIZE);
+
+	if (access(HPAGE_PMD_SYSFS, F_OK))
+		tst_brk(TCONF, "transparent hugepages not exposed (%s)",
+			HPAGE_PMD_SYSFS);
+
+	pmd_size = TST_SYSFS_READ_LI(HPAGE_PMD_SYSFS);
+	if (pmd_size < 2 * page_size || pmd_size % page_size)
+		tst_brk(TCONF, "unexpected PMD THP size %zu", pmd_size);
+
+	pmd_kb = pmd_size >> 10;
+	tst_res(TINFO, "PMD THP size: %zu kB", pmd_size >> 10);
+
+	/*
+	 * The static .min_mem_avail covers the usual 2 MB PMD size, this
+	 * runtime check additionally skips machines which could not hold
+	 * the test windows on architectures with larger PMD sizes.
+	 */
+	if (8 * pmd_size > (size_t)tst_available_mem() * 1024)
+		tst_brk(TCONF, "not enough free memory (PMD THP size %zu kB)",
+			pmd_size >> 10);
+
+	for (i = 0; i < 4; i++)
+		windows[i] = map_windows(&bases[i], pmd_size);
+
+	if (madvise(windows[WIN_NOHUGEP], pmd_size, MADV_NOHUGEPAGE))
+		tst_brk(TBROK | TERRNO, "MADV_NOHUGEPAGE failed for negative test window");
+
+	/* Separate the three adjacent VMAs for per-VMA smaps accounting. */
+	clamp_first = map_windows(&clamp_base, 3 * pmd_size);
+	clamp_second = clamp_first + pmd_size;
+	if (madvise(clamp_second, pmd_size, MADV_DONTDUMP))
+		tst_brk(TBROK | TERRNO, "MADV_DONTDUMP failed for middle clamp window");
+}
+
+static void run(void)
+{
+	int i, collapsed;
+	size_t off;
+
+	/* Discard any pages and THPs from the previous iteration. */
+	for (i = 0; i < 4; i++) {
+		if (madvise(windows[i], pmd_size, MADV_DONTNEED))
+			tst_brk(TBROK | TERRNO,
+				"MADV_DONTNEED failed for window %d", i);
+	}
+
+	if (madvise(clamp_first, 3 * pmd_size, MADV_DONTNEED))
+		tst_brk(TBROK | TERRNO, "MADV_DONTNEED failed for clamp mapping");
+
+	/* fully populated window is collapsed into a single THP */
+	fill_pattern(windows[WIN_FULL], pmd_size);
+	check_anon_huge("base-page populated window before collapse",
+			windows[WIN_FULL], 0);
+
+	collapsed = collapse_window("fully populated window", windows[WIN_FULL], pmd_size);
+	if (collapsed)
+		check_anon_huge("window after MADV_COLLAPSE", windows[WIN_FULL], pmd_kb);
+
+	/* A failed collapse must preserve the original data too. */
+	verify_pattern("window after MADV_COLLAPSE", windows[WIN_FULL], pmd_size);
+
+	/* Only test the already-collapsed case after a successful collapse. */
+	if (collapsed && collapse_noop("already collapsed window",
+				       windows[WIN_FULL], pmd_size))
+		check_anon_huge("window after repeated MADV_COLLAPSE",
+				windows[WIN_FULL], pmd_kb);
+
+	/* window with a single resident page is collapsed as well */
+	memset(windows[WIN_PARTIAL], 'b', page_size);
+
+	if (collapse_window("partially populated window",
+			    windows[WIN_PARTIAL], pmd_size))
+		check_anon_huge("partially populated window after MADV_COLLAPSE",
+				windows[WIN_PARTIAL], pmd_kb);
+
+	/* Verify every byte of the resident page even if collapse failed. */
+	for (off = 0; off < page_size; off++) {
+		if (windows[WIN_PARTIAL][off] != 'b')
+			break;
+	}
+	if (off == page_size)
+		tst_res(TPASS, "resident page contents preserved after collapse attempt");
+	else
+		tst_res(TFAIL, "resident page corrupted at byte %zu after collapse attempt", off);
+
+	verify_zero("unpopulated pages zero after collapse attempt",
+		    windows[WIN_PARTIAL], page_size, pmd_size - page_size);
+
+	/* MADV_NOHUGEPAGE blocks the collapse */
+	memset(windows[WIN_NOHUGEP], 'c', pmd_size);
+
+	TST_EXP_FAIL(madvise(windows[WIN_NOHUGEP], pmd_size, MADV_COLLAPSE), EINVAL);
+	check_anon_huge("MADV_NOHUGEPAGE window after MADV_COLLAPSE",
+			windows[WIN_NOHUGEP], 0);
+
+	/* window without any resident page cannot be collapsed */
+	TST_EXP_FAIL(madvise(windows[WIN_EMPTY], pmd_size, MADV_COLLAPSE), EINVAL);
+
+	check_unmapped();
+
+	/* range shorter than one PMD window is clamped into a no-op */
+	collapse_noop("short range", windows[WIN_FULL], page_size);
+
+	/* zero-length range is a no-op */
+	TST_EXP_PASS(madvise(windows[WIN_FULL], 0, MADV_COLLAPSE));
+
+	/* Fault in each VMA to establish the anonymous reverse mapping. */
+	memset(clamp_first, 'e', page_size);
+	memset(clamp_second, 'd', pmd_size);
+	memset(clamp_second + pmd_size, 'f', page_size);
+
+	/* the range clamps to an empty set: nothing is collapsed */
+	if (collapse_noop("range clamped to an empty set",
+			  clamp_first + page_size, pmd_size))
+		check_anon_huge("range clamped to an empty set", clamp_second, 0);
+
+	/*
+	 * Only the fully covered second window is collapsed, the partial
+	 * first window is skipped by the clamp.
+	 */
+	if (collapse_window("clamped window", clamp_first + page_size,
+			    2 * pmd_size)) {
+		check_anon_huge("window collapsed after clamping", clamp_second, pmd_kb);
+		check_anon_huge("partial window skipped by clamping", clamp_first, 0);
+	}
+}
+
+static void cleanup(void)
+{
+	int i;
+
+	for (i = 0; i < 4; i++) {
+		if (bases[i])
+			SAFE_MUNMAP(bases[i], 2 * pmd_size + page_size);
+	}
+
+	if (clamp_base)
+		SAFE_MUNMAP(clamp_base, 4 * pmd_size + page_size);
+}
+
+static struct tst_test test = {
+	.test_all = run,
+	.setup = setup,
+	.cleanup = cleanup,
+	.min_kver = "6.1",
+	.min_mem_avail = 16,
+	.needs_root = 1,
+	.needs_kconfigs = (const char *[]) {
+		"CONFIG_TRANSPARENT_HUGEPAGE=y",
+		NULL
+	},
+	.tags = (const struct tst_tag[]) {
+		{"linux-git", "7d8faaf155454f8798ec56404faca29a82689c77"},
+		{}
+	},
+};
+
+static const struct tst_path_val thp_fallback[] = {
+	{PATH_MM_THP "/enabled", "never", TST_SR_SYSFS_OPTIONS},
+	{PATH_MM_THP "/hugepages-*kB/enabled", "never",
+	 TST_SR_GLOB | TST_SR_SYSFS_OPTIONS | TST_SR_SKIP_MISSING},
+	{}
+};
+
+int main(int argc, char *argv[])
+{
+	/* The child inherits the policy. Choose the fallback before LTP setup. */
+	if (prctl(PR_SET_THP_DISABLE, 1UL, (unsigned long)PR_THP_DISABLE_EXCEPT_ADVISED,
+		  0UL, 0UL)) {
+		if (errno != EINVAL)
+			tst_brk(TBROK | TERRNO, "PR_SET_THP_DISABLE with EXCEPT_ADVISED failed");
+		test.save_restore = thp_fallback;
+	}
+
+	tst_run_tcases(argc, argv, &test);
+}

base-commit: f375798b79c4671b0bc7bc20483f690202890610
-- 
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
