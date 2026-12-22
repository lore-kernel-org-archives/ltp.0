Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F422606A334
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=e+sdwPn1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dZU9S/AR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797960434; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=wn26mfR4QkZ1Csdd/MGepCVedf/e3SEZ7nVg/Lzmi9Y=;
 b=e+sdwPn1/kg8TPD37FYbxoojW0AoeF1ckLuAKqtIxk8bXk8mDuk4xObVl60WaWp8fwaRQ
 P1q5dqT/eb9PXlhoqt9T6sToWums47YcGdv/XCfRPbJuVg2+M6Mf+mLQTIOIbpJzHx6GqsX
 dadbleyD8goGh+PscE24xnawQmrjD78=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id DDDC03EC6F1
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:27:14 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 5FE243E6081
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:39 +0100 (CET)
Received: from mail-oa1-x48.google.com (mail-oa1-x48.google.com
 [IPv6:2001:4860:4864:20::48])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 8FA5C600847
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:38 +0100 (CET)
Received: by mail-oa1-x48.google.com with SMTP id
 586e51a60fabf-47d75bcf3ebso603982fac.0
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 04:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797943237; x=1798548037; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=T1cXxRMDFQ4UE9XOIMGrPYcyrbQb/1SyWFj24vEzMdo=;
 b=dZU9S/ARVNPSMrJDAsu84n6H4Hd+cWMSk3ArSpGueUy5PO1STwB9fqTUg59u8gmowe
 CXcqcmTbHzGutRSSrdvATMYbiSbECfJ14hV8mtbdZjSOSm2O1ODzGJovIb/x7do/X+/z
 ejkQPC4YvQJue/aw8NLpjJ+Tjw0sfZ2deGDXLV3tprEAzGV4N6bDKnrVkXgLCAJGoEK5
 c9guv1ut+6Kl592EqObRTmrb+StEqsw6XXOybmuWhnUG8WdOm6a/TPn3+MeX9FxpBecN
 BZYgrz/iLkThTawrlDBjFhqF/f67sJsSYnfYhuQ0ATS73nrH4lIWfu6L64/LEO0mwAjW
 lqCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943237; x=1798548037;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T1cXxRMDFQ4UE9XOIMGrPYcyrbQb/1SyWFj24vEzMdo=;
 b=xw9bwzpgvp+Xpnmp9PgsKccCRwf1gxbTYe6tkonfgkYvaudLr4hVrKtveZ8Vkiatx3
 GCP+4XOiyV/w0+ZPhqqCgThseFxsRw3XXDJzOOwyvW0wSuLQjdSQuZNyg3sdEoLTAP43
 BOz4S1o4sIPqYpp7Lg//zQirBNHTJlXPd19t9SNgNf/MVPlY/XlFecGCKBHNcR90eOOP
 FSFgn6rR7R3Jx2vW9IKj0JhrW0CDKtHJBTWEJScq/BdJh4aSUM/s7OftRLiI9EKAVWkj
 jSSGp45xps7KhvdkLIMKPslwou9Aawgf9u7BccQNqIu1L8Xk4MinGDKv0B8uN9wekSfQ
 d5cA==
X-Gm-Message-State: AB4q+uHtMvYne3u2Fzwz207i6vmZLnpqs0GYsdMFxvbNpTrcAnUPdnZb
 TqOJViWhhAvmPKSW9Md0OO4ewJKtZCuGeJWEgLKZmdDNdRWzVWnqwNmlmv7Dgf8ECfRvU7BFCQU
 L8QMp7Y2UGMNuiDS1TagOkmMJn7yDp6aq9LMGREEyFbwa99IPlkGAj0DHxMEfkgMDNg8Vg+PgYK
 j7TvDVZ5q61PVQrxf0lKQ6IQdR77wu7SdUfaN5tp4Nu0pbLjJrFEWoBPraHg==
X-Received: from oaqa40.prod.google.com ([2002:a05:6870:d628:b0:494:a76c:527a])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:c6a7:b0:516:7ec7:93ae with SMTP id
 586e51a60fabf-51a779069f6mr1665213fac.29.1797943236911; 
 Tue, 22 Dec 2026 04:40:36 -0800 (PST)
Date: Tue, 22 Dec 2026 12:40:28 +0000
In-Reply-To: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222124034.2611080-3-kaleshsingh@google.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:17 +0100
Subject: [LTP] [PATCH 2/8] lib: Add tst_kernel_page_size()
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

Several syscall tests assume getpagesize() equals the kernel PAGE_SIZE
when checking limits such as pipe-max-size, E2BIG bounds, and swap
headers. That breaks whenever userspace and kernel page sizes differ,
such as 4K userspace compatibility mode on a 16K kernel or 16K userspace
emulation on a 4K kernel.

Add tst_kernel_page_size() to return the kernel PAGE_SIZE in bytes,
cached atomically after the first call while preserving errno. It
probes a temporary private anonymous mapping with PROCMAP_QUERY on
/proc/self/maps (Linux 6.11+), falls back to KernelPageSize for that
VMA in /proc/self/smaps on older kernels, and falls back to
getpagesize() if neither procfs interface is available.

Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
 include/tst_kernel.h                     |  13 +++
 lib/newlib_tests/.gitignore              |   1 +
 lib/newlib_tests/test_kernel_page_size.c |  78 ++++++++++++++++
 lib/tst_kernel.c                         | 111 ++++++++++++++++++++++-
 4 files changed, 201 insertions(+), 2 deletions(-)
 create mode 100644 lib/newlib_tests/test_kernel_page_size.c

diff --git a/include/tst_kernel.h b/include/tst_kernel.h
index d5a4a9625..a7f00a588 100644
--- a/include/tst_kernel.h
+++ b/include/tst_kernel.h
@@ -7,6 +7,7 @@
 #define TST_KERNEL_H__
 
 #include <stdbool.h>
+#include <stddef.h>
 
 /**
  * tst_kernel_bits() - Detect if running on 32bit or 64bit kernel.
@@ -77,4 +78,16 @@ int tst_check_driver(const char *driver);
  */
 int tst_check_preempt_rt(void);
 
+/**
+ * tst_kernel_page_size() - Return the kernel's base page size in bytes.
+ *
+ * Probe a temporary private anonymous mapping via PROCMAP_QUERY (Linux 6.11+)
+ * or KernelPageSize in /proc/self/smaps, falling back to getpagesize(). This
+ * may differ from getpagesize() when the kernel reports a different page size
+ * to userspace.
+ *
+ * Return: Kernel base page size in bytes.
+ */
+size_t tst_kernel_page_size(void);
+
 #endif	/* TST_KERNEL_H__ */
diff --git a/lib/newlib_tests/.gitignore b/lib/newlib_tests/.gitignore
index 3a6e1643c..02ee835db 100644
--- a/lib/newlib_tests/.gitignore
+++ b/lib/newlib_tests/.gitignore
@@ -71,3 +71,4 @@ test_brk_pass
 test_brk_variant
 test_fail_variant
 test_cpu_vendor
+test_kernel_page_size
diff --git a/lib/newlib_tests/test_kernel_page_size.c b/lib/newlib_tests/test_kernel_page_size.c
new file mode 100644
index 000000000..1cc1dc706
--- /dev/null
+++ b/lib/newlib_tests/test_kernel_page_size.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (c) 2026 Google LLC
+ */
+
+#include <errno.h>
+#include <limits.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#include "tst_test.h"
+
+static size_t read_smaps_kernel_page_size(void)
+{
+	size_t upage_size = getpagesize();
+	unsigned long start, end, size_kb;
+	char line[1024];
+	uintptr_t addr;
+	int found = 0;
+	FILE *fp;
+	void *map;
+
+	map = SAFE_MMAP(NULL, upage_size, PROT_NONE,
+			MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	addr = (uintptr_t)map;
+
+	fp = fopen("/proc/self/smaps", "r");
+	if (!fp) {
+		SAFE_MUNMAP(map, upage_size);
+		return 0;
+	}
+
+	while (fgets(line, sizeof(line), fp)) {
+		if (sscanf(line, "%lx-%lx ", &start, &end) == 2) {
+			found = start <= addr && addr < end;
+			continue;
+		}
+
+		if (found && sscanf(line, "KernelPageSize: %lu kB", &size_kb) == 1) {
+			fclose(fp);
+			SAFE_MUNMAP(map, upage_size);
+			return (size_t)size_kb * 1024;
+		}
+	}
+
+	fclose(fp);
+	SAFE_MUNMAP(map, upage_size);
+	return 0;
+}
+
+static void do_test(void)
+{
+	size_t first, second, smaps_kpgsz;
+
+	errno = EAGAIN;
+	first = tst_kernel_page_size();
+	TST_EXP_EQ_LI(errno, EAGAIN);
+
+	if (first >= 4096 && (first & (first - 1)) == 0 && first <= INT_MAX)
+		tst_res(TPASS, "tst_kernel_page_size() = %zu", first);
+	else
+		tst_res(TFAIL, "invalid tst_kernel_page_size() = %zu", first);
+
+	errno = EINVAL;
+	second = tst_kernel_page_size();
+	TST_EXP_EQ_LI(errno, EINVAL);
+	TST_EXP_EQ_LU(second, first);
+
+	smaps_kpgsz = read_smaps_kernel_page_size();
+	if (smaps_kpgsz)
+		TST_EXP_EQ_LU(first, smaps_kpgsz);
+}
+
+static struct tst_test test = {
+	.test_all = do_test,
+};
diff --git a/lib/tst_kernel.c b/lib/tst_kernel.c
index 8f7503c02..0bb55d38a 100644
--- a/lib/tst_kernel.c
+++ b/lib/tst_kernel.c
@@ -17,15 +17,29 @@
  * along with this program. If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include "config.h"
+
+#include <errno.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
 #include <sys/personality.h>
 #include <sys/utsname.h>
-#include <stdbool.h>
-#include <limits.h>
+#include <unistd.h>
 
 #include "test.h"
+#include "tst_atomic.h"
 #include "tst_kernel.h"
 #include "tso_safe_stdio.h"
 #include "lapi/abisize.h"
+#include "lapi/fcntl.h"
+#ifdef HAVE_STRUCT_PROCMAP_QUERY
+#include <linux/fs.h>
+#endif
+#include "lapi/ioctl.h"
 
 static int get_kernel_bits_from_uname(struct utsname *buf)
 {
@@ -226,3 +240,96 @@ int tst_check_preempt_rt(void)
 		return 1;
 	return 0;
 }
+
+static int valid_page_size(uint64_t size)
+{
+	return size >= 4096 && (size & (size - 1)) == 0 && size <= INT_MAX;
+}
+
+static size_t procmap_query_page_size(uintptr_t addr)
+{
+	struct procmap_query query = {
+		.size = sizeof(query),
+		.query_addr = addr,
+	};
+	int fd, ret;
+
+	fd = open("/proc/self/maps", O_RDONLY | O_CLOEXEC);
+	if (fd < 0)
+		return 0;
+
+	ret = ioctl(fd, PROCMAP_QUERY, &query);
+	close(fd);
+	if (ret != 0)
+		return 0;
+
+	if (!valid_page_size(query.vma_page_size))
+		return 0;
+
+	return (size_t)query.vma_page_size;
+}
+
+static size_t smaps_kernel_page_size(uintptr_t addr)
+{
+	unsigned long start, end, size_kb;
+	char line[1024];
+	int found = 0;
+	FILE *fp;
+
+	fp = fopen("/proc/self/smaps", "r");
+	if (!fp)
+		return 0;
+
+	while (fgets(line, sizeof(line), fp)) {
+		if (sscanf(line, "%lx-%lx ", &start, &end) == 2) {
+			found = start <= addr && addr < end;
+			continue;
+		}
+
+		if (found && sscanf(line, "KernelPageSize: %lu kB", &size_kb) == 1) {
+			fclose(fp);
+			if (size_kb > INT_MAX / 1024)
+				return 0;
+			if (!valid_page_size((uint64_t)size_kb * 1024))
+				return 0;
+			return (size_t)size_kb * 1024;
+		}
+	}
+
+	fclose(fp);
+	return 0;
+}
+
+size_t tst_kernel_page_size(void)
+{
+	static tst_atomic_t kpage_size;
+	int saved_errno;
+	int32_t cached;
+	size_t size = 0, upage_size;
+	void *map;
+
+	cached = tst_atomic_load(&kpage_size);
+	if (cached > 0)
+		return (size_t)cached;
+
+	saved_errno = errno;
+	upage_size = getpagesize();
+	map = mmap(NULL, upage_size, PROT_NONE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (map != MAP_FAILED) {
+		uintptr_t addr = (uintptr_t)map;
+
+		size = procmap_query_page_size(addr);
+		if (!size)
+			size = smaps_kernel_page_size(addr);
+		munmap(map, upage_size);
+	}
+
+	if (!size)
+		size = upage_size;
+
+	tst_atomic_store((int32_t)size, &kpage_size);
+	errno = saved_errno;
+
+	return size;
+}
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
