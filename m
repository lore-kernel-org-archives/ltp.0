Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E82606A32E
	for <ltp@archiver.kernel.org>; Sat, 19 Dec 2026 00:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=ODaAaYLZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CHaTXji5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797641908; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=l5QsRzpH9lpOy9/FpxxUWx9s8aNTxaQpRfJNs/1Pl88=;
 b=ODaAaYLZHbqgn016VwkmYC2oA2RbweiY9al3ZFtshTVEpGxUXWLY+Fro98/419a6LlOjy
 VKVrS0PZn7e4lE0Ev7dl1mNzzRhBdHrk1A6JbJOUbQW/n0FgFmgn5GbVuy/p43BP9X239Lu
 jwhAj2lex6KXqlTzy9oSjbUOPMLeovg=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 582493E990E
	for <ltp@archiver.kernel.org>; Sat, 19 Dec 2026 01:58:28 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 730573CDB0D
 for <ltp@lists.linux.it>; Sat, 19 Dec 2026 01:58:08 +0100 (CET)
Received: from mail-dl1-x1248.google.com (mail-dl1-x1248.google.com
 [IPv6:2607:f8b0:4864:20::1248])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id D26AD200069
 for <ltp@lists.linux.it>; Sat, 19 Dec 2026 01:58:05 +0100 (CET)
Received: by mail-dl1-x1248.google.com with SMTP id
 a92af1059eb24-1383723dfddso3137421c88.0
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 16:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797641884; x=1798246684; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=a9czZWkfQzBTTykm7NqfInXbG9R8mNH0dkqXBzcmlDw=;
 b=CHaTXji5Vls59xI7CwvKzsCAaQJ46ARphsZgbPJ89r0H70SEuJar1zH9eJUn3oeW7T
 yy3Oc4KyC4JqvIa9IKn3KwOwexxARRdpXj/TGMeLzBudh4WSfhZEJzBMN36G6Sh5VtTe
 otEIdjHl3FRdTdSA5tUttZ4ebc3SulPk9lI17ogZydiN+uG6R8+L+UIzeZmREh3RVH+u
 8yKvqzBngBZyUFi24BCASbeuRx17AflIVQWd6gzt/6NZsF5MNita2IC+HRcK9AQ9qV1f
 ws9kFj2TXAD4ioYRMMrzzqqsa/84naPYzPGRmtGuWot8W8EeIPyuVApghqSa9vmQ5ixz
 x7kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797641884; x=1798246684;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a9czZWkfQzBTTykm7NqfInXbG9R8mNH0dkqXBzcmlDw=;
 b=2G3mp5biB6/Ty1PteDU8OIu+MEQbmT7PVoQtYjLbTld5LM7bE3bQjxAckbPbOlQR3r
 aotW/xk/09TToXYm54f8qWm5u8uJABXRDHjFzFEyz6WgCZp3FVZP0Qir91f2U+BhES2E
 OFndHv4UytGaS2iOVumAkveL1aDP3hc+Op/K/MgkMZQPCsMDKn489jTjsqvR8PPLkJIF
 WaOMh49jSjHz9exmMbh8ELpv7BEGjqGCYDo5MSWIXFg/yti0rq7KxeqoXja3uYvub5jZ
 HW4Nr9oGj1PW66Bh7sEpnyZoJtKj9aI3arfk6YL/4ymzj3Oys/u1X+l42GvYMFQvrKAk
 V91A==
X-Gm-Message-State: AB4q+uGo3DwuGTJfC7VmiRLMq/6VfowG9DY45v9SSI+o2V2VMkn7GQ81
 wnNlQbpvhf3ZiEhTr0FwHXI5kKXgGh/XTRihoMm+nnTw0aNnPRSBXa5P0Bs9TR+JSpIjGR0AULY
 4kWPqw13jnekx2JMxScIkJtlULO8Zxd2ePLkskafOTsGGVvb/XLMD3VjlabYfpXdR0IRucErkFE
 IWsBrLr7KvHAoK3qO/NWH9smLoXzc/b6E=
X-Received: from dlgn4-n1.prod.google.com
 ([2002:a05:7022:b184:10b0:1b6:1a01:22a6])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b189:10b0:1b7:86d3:3c0d
 with SMTP id a92af1059eb24-1c14f465079mr412885c88.9.1797641883501; Fri, 18
 Dec 2026 16:58:03 -0800 (PST)
Date: Sat, 19 Dec 2026 00:58:00 +0000
In-Reply-To: <20261113190202.1446153-1-weihsu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261113190202.1446153-1-weihsu@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219005800.4165805-1-weihsu@google.com>
To: ltp@lists.linux.it
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2] lapi/syscalls: Add tst_syscall_nobrk() and use it
 in tst_fd
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wei-chung Hsu via ltp <ltp@lists.linux.it>
Reply-To: Wei-chung Hsu <weihsu@google.com>
Cc: Wake Liu <wakel@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Several open_*() helpers in lib/tst_fd.c invoke raw syscall(__NR_*, ...)
instead of tst_syscall(), because tst_syscall() calls tst_brk(TCONF) on
ENOSYS and would abort the entire TST_FD_FOREACH() iteration instead of
skipping only the unsupported descriptor type.

When a syscall is not supported on a given architecture, its __NR_*
macro in lapi/syscalls.h falls back to __LTP__NR_INVALID_SYSCALL (-1).
For example, __NR_memfd_secret is not defined on 32-bit ARM, so
open_memfd_secret() executes syscall(-1, 0). On native 32-bit ARM EABI
kernels, arch/arm/kernel/entry-common.S compares the syscall number
unsigned against __ARM_NR_BASE (0x0f0000) and dispatches 0xffffffff to
arm_syscall() -> bad_syscall() in arch/arm/kernel/traps.c, which kills
the calling process with SIGILL (ILL_ILLTRP) under PER_LINUX (or SIGSEGV
under non-PER_LINUX personalities) rather than returning -ENOSYS. This
causes tests using TST_FD_FOREACH() (such as readahead01) to terminate
with a fatal signal instead of skipping the unsupported fd with TCONF.

Split tst_syscall() in include/lapi/syscalls/generate_syscalls.sh into a
lower-level tst_syscall_nobrk() macro that checks
(NR) == __LTP__NR_INVALID_SYSCALL and returns -1 with errno = ENOSYS
without calling tst_brk(), using a distinct inner variable name
(tst_ret_nobrk) to avoid -Wshadow warnings when reused by tst_syscall().
Update all 11 raw syscall() calls in lib/tst_fd.c to use
tst_syscall_nobrk() and include "lapi/syscalls.h" directly.

Suggested-by: Li Wang <li.wang@linux.dev>
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Move the helper out of lib/tst_fd.c (was local tst_fd_syscall()) into
  include/lapi/syscalls/generate_syscalls.sh as tst_syscall_nobrk(), and
  reuse it from tst_syscall() (per Li Wang and Petr Vorel).
- Use tst_ret_nobrk inside tst_syscall_nobrk() instead of reusing
  tst_ret to avoid -Wshadow warnings inside tst_syscall() (per Wake Liu).
- Clarify that native 32-bit ARM EABI bad_syscall() delivers SIGILL
  under PER_LINUX (and SIGSEGV under non-PER_LINUX personalities).
- Link to v1: https://lore.kernel.org/ltp/20261113190202.1446153-1-weihsu@google.com/

Notes:
- Based on LTP master commit 49b93e956e3a ("name_to_handle_at03.c:
  Include lapi/fcntl.h to fix build").
- Verified on x86_64: regenerated include/lapi/syscalls.h, built lib/
  and readahead01, compiled lib/tst_fd.c with -Wall -Wextra -Wshadow
  -Werror under GCC 15.2.0 and Clang 24.0.1, ran a standalone test
  covering 0-arg, multi-arg, __LTP__NR_INVALID_SYSCALL, and ENOSYS paths
  with and without TST_TEST_H__, and ran readahead01 (16 passed, 6
  skipped including ENOSYS skips, 0 failed).
- Verified on native 32-bit ARM (armv7l, Linux 7.3, 6x QEMU TCG): built
  the full Android VTS vts_ltp_test_arm suite (Clang/Bionic, generating
  lapi/syscalls.h via generate_syscalls.sh) and ran all 1,658 tests:
  1,395 passed, 259 skipped, 4 timed out under QEMU TCG (cve-2011-0999,
  starvation, fork09, fs_fill; none use tst_syscall or tst_fd, and all 4
  are timeout kills). All 7 TST_FD_FOREACH() tests in the suite passed
  (accept03, cachestat04, epoll_ctl06, epoll_pwait06, file_attr04,
  ioctl_pidfd01, readahead01).

 include/lapi/syscalls/generate_syscalls.sh | 15 +++++++++-----
 lib/tst_fd.c                               | 23 +++++++++++-----------
 2 files changed, 22 insertions(+), 16 deletions(-)

diff --git a/include/lapi/syscalls/generate_syscalls.sh b/include/lapi/syscalls/generate_syscalls.sh
index 1601696..3fcb072 100755
--- a/include/lapi/syscalls/generate_syscalls.sh
+++ b/include/lapi/syscalls/generate_syscalls.sh
@@ -48,14 +48,19 @@ tst_brkm(TCONF, dummy_cleanup, \
 })
 #endif
 
-#define tst_syscall(NR, ...) ({ \
-intptr_t tst_ret; \
-if (NR == __LTP__NR_INVALID_SYSCALL) { \
+#define tst_syscall_nobrk(NR, ...) ({ \
+intptr_t tst_ret_nobrk; \
+if ((NR) == __LTP__NR_INVALID_SYSCALL) { \
 	errno = ENOSYS; \
-	tst_ret = -1; \
+	tst_ret_nobrk = -1; \
 } else { \
-	tst_ret = syscall(NR, ##__VA_ARGS__); \
+	tst_ret_nobrk = syscall(NR, ##__VA_ARGS__); \
 } \
+tst_ret_nobrk; \
+})
+
+#define tst_syscall(NR, ...) ({ \
+intptr_t tst_ret = tst_syscall_nobrk(NR, ##__VA_ARGS__); \
 if (tst_ret == -1 && errno == ENOSYS) { \
 	TST_SYSCALL_BRK__(NR, #NR); \
 } \
diff --git a/lib/tst_fd.c b/lib/tst_fd.c
index 7cc5501..a05968d 100644
--- a/lib/tst_fd.c
+++ b/lib/tst_fd.c
@@ -21,6 +21,7 @@
 #include "lapi/io_uring.h"
 #include "lapi/bpf.h"
 #include "lapi/fsmount.h"
+#include "lapi/syscalls.h"
 
 #include "tso_tmpdir.h"
 
@@ -153,14 +154,14 @@ static void open_timerfd(struct tst_fd *fd)
 
 static void open_pidfd(struct tst_fd *fd)
 {
-	fd->fd = syscall(__NR_pidfd_open, getpid(), 0);
+	fd->fd = tst_syscall_nobrk(__NR_pidfd_open, getpid(), 0);
 	if (fd->fd < 0)
 		tst_res(TCONF | TERRNO, "pidfd_open()");
 }
 
 static void open_fanotify(struct tst_fd *fd)
 {
-	fd->fd = syscall(__NR_fanotify_init, FAN_CLASS_NOTIF, O_RDONLY);
+	fd->fd = tst_syscall_nobrk(__NR_fanotify_init, FAN_CLASS_NOTIF, O_RDONLY);
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
 			"Skipping %s", tst_fd_desc(fd));
@@ -178,7 +179,7 @@ static void open_inotify(struct tst_fd *fd)
 
 static void open_userfaultfd(struct tst_fd *fd)
 {
-	fd->fd = syscall(__NR_userfaultfd, 0);
+	fd->fd = tst_syscall_nobrk(__NR_userfaultfd, 0);
 
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
@@ -197,7 +198,7 @@ static void open_perf_event(struct tst_fd *fd)
 		.exclude_hv = 1,
 	};
 
-	fd->fd = syscall(__NR_perf_event_open, &pe_attr, 0, -1, -1, 0);
+	fd->fd = tst_syscall_nobrk(__NR_perf_event_open, &pe_attr, 0, -1, -1, 0);
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
 			"Skipping %s", tst_fd_desc(fd));
@@ -208,7 +209,7 @@ static void open_io_uring(struct tst_fd *fd)
 {
 	struct io_uring_params uring_params = {};
 
-	fd->fd = syscall(__NR_io_uring_setup, 1, &uring_params);
+	fd->fd = tst_syscall_nobrk(__NR_io_uring_setup, 1, &uring_params);
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
 			"Skipping %s", tst_fd_desc(fd));
@@ -224,7 +225,7 @@ static void open_bpf_map(struct tst_fd *fd)
 		.max_entries = 1,
 	};
 
-	fd->fd = syscall(__NR_bpf, BPF_MAP_CREATE, &array_attr, sizeof(array_attr));
+	fd->fd = tst_syscall_nobrk(__NR_bpf, BPF_MAP_CREATE, &array_attr, sizeof(array_attr));
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
 			"Skipping %s", tst_fd_desc(fd));
@@ -233,7 +234,7 @@ static void open_bpf_map(struct tst_fd *fd)
 
 static void open_fsopen(struct tst_fd *fd)
 {
-	fd->fd = syscall(__NR_fsopen, "ext2", 0);
+	fd->fd = tst_syscall_nobrk(__NR_fsopen, "ext2", 0);
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
 			"Skipping %s", tst_fd_desc(fd));
@@ -242,7 +243,7 @@ static void open_fsopen(struct tst_fd *fd)
 
 static void open_fspick(struct tst_fd *fd)
 {
-	fd->fd = syscall(__NR_fspick, AT_FDCWD, "/", 0);
+	fd->fd = tst_syscall_nobrk(__NR_fspick, AT_FDCWD, "/", 0);
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
 			"Skipping %s", tst_fd_desc(fd));
@@ -251,7 +252,7 @@ static void open_fspick(struct tst_fd *fd)
 
 static void open_open_tree(struct tst_fd *fd)
 {
-	fd->fd = syscall(__NR_open_tree, AT_FDCWD, "/", 0);
+	fd->fd = tst_syscall_nobrk(__NR_open_tree, AT_FDCWD, "/", 0);
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
 			"Skipping %s", tst_fd_desc(fd));
@@ -260,7 +261,7 @@ static void open_open_tree(struct tst_fd *fd)
 
 static void open_memfd(struct tst_fd *fd)
 {
-	fd->fd = syscall(__NR_memfd_create, "ltp_memfd", 0);
+	fd->fd = tst_syscall_nobrk(__NR_memfd_create, "ltp_memfd", 0);
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
 			"Skipping %s", tst_fd_desc(fd));
@@ -269,7 +270,7 @@ static void open_memfd(struct tst_fd *fd)
 
 static void open_memfd_secret(struct tst_fd *fd)
 {
-	fd->fd = syscall(__NR_memfd_secret, 0);
+	fd->fd = tst_syscall_nobrk(__NR_memfd_secret, 0);
 	if (fd->fd < 0) {
 		tst_res(TCONF | TERRNO,
 			"Skipping %s", tst_fd_desc(fd));
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
