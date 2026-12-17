Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F00606A31D
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 14:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=kYH1l+k+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V/5H78Ny
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797518423; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=2C6688+4y+yAQd+/CNaKVq+R+JrwZIDY4wX0D6IGVmc=;
 b=kYH1l+k+hCIVSwUpkYCumkk1ihMGqIFl4Ohzkzl0w/DNFLd8dRFc/Lj0L6CLRNZ43LbTD
 tmq/7CWK+kaWcFDaWMk0hUFQt2OeUiXkpPUZXpy/z1bF7ea5l0nau+tuD64iNKHVqLsz88O
 a4KaLHoJGx2fiO7SMI8Ebsk+yWRezbE=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 996493EA326
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 15:40:23 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 537E43E8E26
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:40:04 +0100 (CET)
Received: from mail-dy1-x1348.google.com (mail-dy1-x1348.google.com
 [IPv6:2607:f8b0:4864:20::1348])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id A144A60080A
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:40:03 +0100 (CET)
Received: by mail-dy1-x1348.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso934049eec.0
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 06:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797518402; x=1798123202; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gnd/gBKUS4vGzS+FrEu2DozuKUtCXFtDIPCmuoYrJLA=;
 b=V/5H78Nyjp8IuKBKIXGa+rQQbWvu0nuOk9wC59SoDRuMGDRcUAn5hQgifrcJiQgC/D
 cKQAq0mgVa0SgyH1M5yK86vjADhgj69Aqoba6z5wymf4owKWnAxME1/5Svx0Pmid58q3
 yrw2/Sc7VDlBGdQhpdWWOnwMDsFzjcUmOs/e1vWCsAc57PMCUs/cuEotDyIUe/SIWpoe
 lw+BqaWoosjfYl63FHKlM2tjFM4XuGwPb/3cBbalikzcRKZZdImuUt0BwYPJjnn32PKU
 z1T/h0nqyqln9+xUZ9pWrK7W6gmqVY6703aRO71WRbWSEsBdihNdoOfaKE3Wyf8u4AVk
 55HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518402; x=1798123202;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gnd/gBKUS4vGzS+FrEu2DozuKUtCXFtDIPCmuoYrJLA=;
 b=v2hOcSg/Bf3XPj2QAkxQUe8zA0HV6I+BXHnWj6KZQuSGivGJkLbsVmTN8AUVvN8PLa
 GEjoMcqV/pdVXgFD/krPuzlmGKZn2WnGNKtRT4d2Fgsl5kXSi6Nhcki5//TyIxuH0cJQ
 34f+LxfXZ9rc4usMD1u9JCFoMiCLJotrxHzJP62n4Fa9EY2Y7QQ1Uf0tlvUOuMbCo1Qk
 KO0i9hu2pDh9/MFKzw2F8eMLXQBaMSiH2waL/ffd8wH+RXOIZ1C6hy2oE2ut2i1oRDhX
 xSlM3W3QvPVOQpayjIhDo/9OH2VW9RgcL6yRlD5BH0b/m/BBJpidcjj9bkqzrfyi5a7x
 VQxQ==
X-Gm-Message-State: AB4q+uHG0g8zoJINaQeyD0rOkeU2ixLyx4L2SXHz1Vr3F5CcarDDIO0c
 PmUO5eP/jO6bZYwfBe7MmpdNls1lcPEAeQ73IGFMP6xQ5lNplzoSXjQPEzW8tr7luzDi7q1vkJU
 wBnwfNrAcK81jRKXJti5gLQyxWEjrUo08lQT5Zgc+DYvgCEKcDn7VtHBRk03WiGPtBMbt2BRFpy
 ln31XAlUOitnIJiFVqjjUbSgE5Ww==
X-Received: from dycoi10.prod.google.com
 ([2002:a05:7301:da8a:b0:386:ad03:ac2c])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:fd16:b0:38a:41c3:a969
 with SMTP id 5a478bee46e88-38a72613cc5mr2130138eec.19.1797518401200; Thu, 17
 Dec 2026 06:40:01 -0800 (PST)
Date: Thu, 17 Dec 2026 14:39:58 +0000
In-Reply-To: <20261116063153.2343830-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261116063153.2343830-1-wakel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217143958.1750508-1-wakel@google.com>
To: ltp@lists.linux.it
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2] clock_gettime04: Use SCHED_FIFO for clock reading
 loop
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wake Liu via ltp <ltp@lists.linux.it>
Reply-To: Wake Liu <wakel@google.com>
Cc: Li Wang <liwang@redhat.com>, Wake Liu <wakel@google.com>,
 Viresh Kumar <viresh.kumar@linaro.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

clock_gettime04 performs 10,000 iterations of back-to-back clock
readings across multiple syscall and vDSO variants, requiring every
consecutive pair of readings to be within delta (5 ms for precise
clocks). On preemptible kernels, if the test process is preempted by
other SCHED_OTHER tasks between two readings, the off-CPU gap can
exceed 5 ms and cause a false failure even when all clock interfaces
are accurate.

Switch to SCHED_FIFO (priority 1) around each clock's measurement loop
and restore SCHED_OTHER afterward, following the pattern used in
perf_event_open02. Probe SCHED_FIFO best-effort in setup() so
unprivileged runs, containers without CAP_SYS_NICE, and cgroup v2
environments with CONFIG_RT_GROUP_SCHED continue running with
SCHED_OTHER instead of failing or skipping with TCONF. Use raw
tst_syscall() wrappers to avoid musl's ENOSYS sched_setscheduler()
stub, and leave non-SCHED_OTHER caller policies untouched.

Suggested-by: Cyril Hrubis <chrubis@suse.cz>
Signed-off-by: Wake Liu <wakel@google.com>
---
Changes in v2:
- Replace the retry loop with best-effort SCHED_FIFO (priority 1) around
  each clock's reading loop, restoring SCHED_OTHER immediately afterward,
  as suggested by Cyril Hrubis.
- Probe SCHED_FIFO in setup() and fall back to SCHED_OTHER with TINFO on
  failure so unprivileged runs, containers without CAP_SYS_NICE, and
  cgroup v2 systems with CONFIG_RT_GROUP_SCHED continue running without
  failing or TCONF.
- Use tst_syscall(__NR_sched_{get,set}scheduler) for musl compatibility,
  and leave non-SCHED_OTHER caller policies untouched.
- Link to v1: https://lore.kernel.org/ltp/20261116063153.2343830-1-wakel@google.com/

 .../syscalls/clock_gettime/clock_gettime04.c  | 43 +++++++++++++++++--
 1 file changed, 40 insertions(+), 3 deletions(-)

diff --git a/testcases/kernel/syscalls/clock_gettime/clock_gettime04.c b/testcases/kernel/syscalls/clock_gettime/clock_gettime04.c
index ca6c42d14..6c0859997 100644
--- a/testcases/kernel/syscalls/clock_gettime/clock_gettime04.c
+++ b/testcases/kernel/syscalls/clock_gettime/clock_gettime04.c
@@ -13,10 +13,12 @@
  */
 
 #include "config.h"
+#include <sched.h>
 #include "tse_parse_vdso.h"
 #include "time64_variants.h"
 #include "tst_timer.h"
 #include "tst_safe_clocks.h"
+#include "lapi/syscalls.h"
 
 clockid_t clks[] = {
 	CLOCK_REALTIME,
@@ -29,6 +31,17 @@ clockid_t clks[] = {
 
 static gettime_t ptr_vdso_gettime, ptr_vdso_gettime64;
 static long long delta, precise_delta, coarse_delta;
+static int use_fifo;
+
+static void set_sched_policy(int policy, int priority)
+{
+	struct sched_param sparam = { .sched_priority = priority };
+
+	if (tst_syscall(__NR_sched_setscheduler, 0, policy, &sparam))
+		tst_brk(TBROK | TERRNO, "sched_setscheduler(%s, %d) failed",
+			policy == SCHED_FIFO ? "SCHED_FIFO" : "SCHED_OTHER",
+			priority);
+}
 
 static inline int do_vdso_gettime(gettime_t vdso, clockid_t clk_id, void *ts)
 {
@@ -100,6 +113,18 @@ static void setup(void)
 	}
 
 	find_clock_gettime_vdso(&ptr_vdso_gettime, &ptr_vdso_gettime64);
+
+	if (tst_syscall(__NR_sched_getscheduler, 0) == SCHED_OTHER) {
+		struct sched_param sparam = { .sched_priority = 1 };
+
+		if (tst_syscall(__NR_sched_setscheduler, 0, SCHED_FIFO, &sparam) == 0) {
+			set_sched_policy(SCHED_OTHER, 0);
+			use_fifo = 1;
+		} else {
+			tst_res(TINFO | TERRNO,
+				"Failed to set SCHED_FIFO, continuing with SCHED_OTHER");
+		}
+	}
 }
 
 static void run(unsigned int i)
@@ -115,6 +140,9 @@ static void run(unsigned int i)
 	else
 		delta = precise_delta;
 
+	if (use_fifo)
+		set_sched_policy(SCHED_FIFO, 1);
+
 	do {
 		for (j = 0; j < ARRAY_SIZE(variants); j++) {
 			/* Refresh time in start */
@@ -138,7 +166,7 @@ static void run(unsigned int i)
 
 				tst_res(TFAIL | TERRNO, "%s: clock_gettime() failed (%d)",
 					tst_clock_name(clks[i]), j);
-				return;
+				goto out;
 			}
 
 			end = tst_ts_to_ns(ts);
@@ -160,7 +188,7 @@ static void run(unsigned int i)
 			if (diff < 0) {
 				tst_res(TFAIL, "%s: Time travelled backwards (%d): %lld ns",
 					tst_clock_name(clks[i]), j, diff);
-				return;
+				goto out;
 			}
 
 			diff /= 1000000;
@@ -168,11 +196,14 @@ static void run(unsigned int i)
 			if (diff >= delta) {
 				tst_res(TFAIL, "%s(%s): Difference between successive readings greater than %lld ms (%d): %lld",
 					tst_clock_name(clks[i]), tv->desc, delta, j, diff);
-				return;
+				goto out;
 			}
 		}
 	} while (--count);
 
+	if (use_fifo)
+		set_sched_policy(SCHED_OTHER, 0);
+
 	tst_res(TPASS, "%s: Difference between successive readings is reasonable for following variants:",
 			tst_clock_name(clks[i]));
 	for (j = 0; j < ARRAY_SIZE(variants); j++) {
@@ -180,6 +211,12 @@ static void run(unsigned int i)
 			continue;
 		tst_res(TINFO, "\t- %s", variants[j].desc);
 	}
+
+	return;
+
+out:
+	if (use_fifo)
+		set_sched_policy(SCHED_OTHER, 0);
 }
 
 static struct tst_test test = {
-- 
2.98.0.rc1.299.g237ac43ce3-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
