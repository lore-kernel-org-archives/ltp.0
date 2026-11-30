Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96641606A320
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 12:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ou4ME8jg
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 345773E909C
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 13:00:17 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id EED863E9098
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 12:59:32 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id C19AA1A009A2
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 12:59:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796039972; x=1827575972;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=S91nc0pDBZltndfauwGrkNH4WMWkG+1tyBZYki7dSDY=;
 b=Ou4ME8jgGMHLlEy8MKGZfvMyrVCgeDk4ShiBaMBLAnFXdjof1tbHERch
 KqhgnQom0MPnfYF9y7LvQSrMLhyR0EJlOgfBXPbdolxY1Ilva7XG/J2hg
 62dY8iRxds0wNkcIT79dgC0i9AzoSGXvNCBngjYnrM4a3A93NacAgvRYe
 QXoLRdo4BhTmxORIXz+uGczG6pRHeugeC5xc7yyCk+mkwq2Ojnxv7xqUH
 pSLm7EbF+pf4T1++xy9nkQBaJUCpWhlX6Izy05q7jiafPfhEAC7H1L4Ur
 Kj4wEBEynY55zcTKZHjlzDxCFbxttDUTJVwHsXE3jzeTp4PlXnI2VY2EJ A==;
X-CSE-ConnectionGUID: UH9RWpLHQcafbhC2l3vvxw==
X-CSE-MsgGUID: 8oV1BQ+zSkK19QttoiIYGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4757549"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4757549"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:59:29 -0800
X-CSE-ConnectionGUID: 3ikp6owYRbydaNO6dkXlWg==
X-CSE-MsgGUID: IRfwbXiqRFi5uGFxSf7jhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12790192"
Received: from pkubaj-mobl.igk.intel.com (HELO intel.com) ([10.237.142.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:59:27 -0800
From: Piotr Kubaj <piotr.kubaj@intel.com>
To: ltp@lists.linux.it
Date: Mon, 30 Nov 2026 12:59:01 +0100
Message-ID: <20261130115901.32486-4-piotr.kubaj@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130115901.32486-1-piotr.kubaj@intel.com>
References: <20261130115901.32486-1-piotr.kubaj@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v6 3/3] pmc_core: add ltr_counter test
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: helena.anna.dubel@intel.com, tomasz.ossowski@intel.com,
 rafael.j.wysocki@intel.com, "Claude Fable 5.2" <noreply@anthropic.com>,
 daniel.niestepski@intel.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Test the invariant behind the pkgc_ltr_blocker_show counters: they only
advance while a package C-state entry can be attempted, which needs every
CPU in the package idle. A counter that keeps advancing with every CPU
busy is not counting blocked entries.

The test idles until it sees a counter advance, so that a stuck counter
cannot pass for free, then pins a busy loop to every CPU and requires the
counters to hold still. How often the counters advance while idle depends
on the system, on Nova Lake they were seen moving continuously and in
bursts roughly six seconds apart, so the load phase waits for two burst
periods of silence rather than sampling after a fixed delay: a counter
that keeps running is silent for one period between two bursts. The idle
phase is bounded by the test runtime.

The test cannot keep the package busy when it is confined to a subset of
the online CPUs or runs in a VM, so it exits with TCONF in both cases.

Tested on Nova Lake-S running 7.4.0-rc1.

Signed-off-by: Piotr Kubaj <piotr.kubaj@intel.com>
Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
---
 runtest/power_management_tests                |   1 +
 testcases/kernel/power_management/.gitignore  |   1 +
 .../kernel/power_management/ltr_counter.c     | 363 ++++++++++++++++++
 3 files changed, 365 insertions(+)
 create mode 100644 testcases/kernel/power_management/ltr_counter.c

diff --git a/runtest/power_management_tests b/runtest/power_management_tests
index 7708d3fd4..c4f661257 100644
--- a/runtest/power_management_tests
+++ b/runtest/power_management_tests
@@ -3,6 +3,7 @@ cpufreq_intel cpufreq_intel
 rfim01 rfim01
 high_freq_hwp_cap_cppc high_freq_hwp_cap_cppc
 pkgc_ltr_blocker_show pkgc_ltr_blocker_show
+ltr_counter ltr_counter
 runpwtests03 runpwtests03.sh
 runpwtests04 runpwtests04.sh
 runpwtests06 runpwtests06.sh
diff --git a/testcases/kernel/power_management/.gitignore b/testcases/kernel/power_management/.gitignore
index b96084eca..f54cec368 100644
--- a/testcases/kernel/power_management/.gitignore
+++ b/testcases/kernel/power_management/.gitignore
@@ -2,3 +2,4 @@ high_freq_hwp_cap_cppc
 cpufreq_intel
 rfim01
 pkgc_ltr_blocker_show
+ltr_counter
diff --git a/testcases/kernel/power_management/ltr_counter.c b/testcases/kernel/power_management/ltr_counter.c
new file mode 100644
index 000000000..3b79851a8
--- /dev/null
+++ b/testcases/kernel/power_management/ltr_counter.c
@@ -0,0 +1,363 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+/*
+ * Copyright (C) 2026 Intel - http://www.intel.com/
+ */
+
+/*\
+ * Verify that the package C-state LTR blocker counters only advance while a
+ * package C-state entry can be attempted.
+ *
+ * The pkgc_ltr_blocker_show debugfs file reports, per source, how many times an
+ * LTR posted by that source blocked a package C-state entry. Such an entry is
+ * only attempted once every CPU in the package has gone idle, so a workload
+ * that keeps every CPU busy has to stop the counters. A counter that keeps
+ * advancing under full load is not counting blocked package C-state entries,
+ * which is what a telemetry region read at the wrong offset looks like.
+ *
+ * The test first lets the system idle until it sees a counter advance, so that
+ * a counter stuck at a constant value cannot pass the load phase for free. It
+ * then pins a busy loop to every CPU and requires the counters to hold still.
+ * That only works if the test can load every CPU of the package, so it is
+ * skipped when its affinity mask does not cover all online CPUs and under a
+ * hypervisor, where the guest only sees the CPUs it was given.
+ *
+ * How often the counters advance while idle depends on the system: on Nova Lake
+ * they were seen moving continuously on one system and in bursts roughly six
+ * seconds apart on another, so the load phase waits for the counters to go
+ * quiet rather than sampling them after a fixed delay. Entries blocked before
+ * the load took hold can still surface in a later burst, while a counter that
+ * is not tracking blocked entries never goes quiet at all and runs the window
+ * out.
+ *
+ * The test needs root because /sys/kernel/debug is mode 0700 and owned by
+ * root, so the counter file cannot be opened otherwise, and because the test
+ * library mounts debugfs if it is not mounted already.
+ */
+
+#define _GNU_SOURCE
+
+#include <time.h>
+#include "tst_cpu.h"
+#include "tst_safe_clocks.h"
+#include "tst_safe_sched.h"
+#include "tst_safe_stdio.h"
+#include "tst_test.h"
+#include "tst_timer.h"
+
+#define PATH TST_DEBUGFS_PATH "/pmc_core/pkgc_ltr_blocker_show"
+
+/* Nova Lake reports 5 counters, leave room for future platforms */
+#define MAX_COUNTERS 64
+#define NAME_LEN 64
+
+#define POLL_MS 500
+
+/*
+ * Seconds to wait for a counter to advance while the system idles, used as the
+ * test runtime. The bursts were up to about six seconds apart on Nova Lake, so
+ * this leaves room for two of them before giving up on the platform blocking a
+ * package C-state entry at all.
+ */
+#define IDLE_WINDOW 15
+
+/*
+ * How long, in seconds, the counters have to hold still under load, and the cap
+ * on how long to wait for that. A counter that keeps running is silent for one
+ * burst period between two bursts, so it takes two periods of silence to
+ * tell a stopped counter from it. The cap has to be long enough on top of that
+ * for a burst counted before the load took hold to arrive and drain.
+ *
+ * Both are sized for the slowest cadence seen on Nova Lake, bursts roughly six
+ * seconds apart. A platform whose counters advance less often than every half
+ * QUIET_WINDOW needs it raised, otherwise a counter that is not tracking
+ * blocked entries at all sits still between two bursts and passes the check.
+ */
+#define QUIET_WINDOW 12
+#define LOAD_WINDOW 30
+
+static char names[MAX_COUNTERS][NAME_LEN];
+static int cnt;
+static cpu_set_t mask;
+static int nr_cpus;
+static pid_t *spinners;
+static int nr_spinners;
+static volatile unsigned long long burn;
+
+/*
+ * Read the counter values, checking that the counter set itself has not changed
+ * since setup(). Only the values are of interest here - the format of the file
+ * is what the pkgc_ltr_blocker_show test covers - so anything unexpected about
+ * the lines makes this test unable to run rather than failing it.
+ */
+static void read_counters(uint32_t *values)
+{
+	char line[256];
+	FILE *fp;
+	int n = 0;
+
+	fp = SAFE_FOPEN(PATH, "r");
+
+	while (fgets(line, sizeof(line), fp)) {
+		char name[NAME_LEN];
+		unsigned int value;
+
+		if (sscanf(line, "%63s %u", name, &value) != 2)
+			tst_brk(TBROK, "unexpected line format: '%s'", line);
+
+		values[n] = value;
+
+		if (cnt && strcmp(name, names[n])) {
+			tst_brk(TBROK, "counter %d renamed during the test: %s -> %s",
+				n, names[n], name);
+		}
+
+		if (!cnt)
+			strcpy(names[n], name);
+
+		if (++n == MAX_COUNTERS)
+			tst_brk(TBROK, "too many counters, increase MAX_COUNTERS");
+	}
+
+	if (ferror(fp))
+		tst_brk(TBROK, "reading " PATH " failed after %d counters", n);
+
+	SAFE_FCLOSE(fp);
+
+	if (cnt && n != cnt)
+		tst_brk(TBROK, "counter count changed during the test: %d -> %d", cnt, n);
+
+	cnt = n;
+}
+
+static void spin(void)
+{
+	for (;;)
+		burn++;
+}
+
+/*
+ * Keep every CPU the test may run on busy, so that the package cannot go idle
+ * and no package C-state entry can be attempted.
+ */
+static void start_load(void)
+{
+	int cpu = 0;
+
+	spinners = SAFE_MALLOC(nr_cpus * sizeof(*spinners));
+
+	for (int i = 0; i < nr_cpus; i++) {
+		pid_t pid;
+
+		while (!CPU_ISSET(cpu, &mask))
+			cpu++;
+
+		pid = SAFE_FORK();
+
+		if (!pid) {
+			cpu_set_t one;
+
+			CPU_ZERO(&one);
+			CPU_SET(cpu, &one);
+
+			SAFE_SCHED_SETAFFINITY(0, sizeof(one), &one);
+			spin();
+		}
+
+		spinners[nr_spinners++] = pid;
+		cpu++;
+	}
+
+	tst_res(TINFO, "keeping %d CPUs busy", nr_spinners);
+}
+
+static void stop_load(void)
+{
+	if (!spinners)
+		return;
+
+	for (int i = 0; i < nr_spinners; i++) {
+		SAFE_KILL(spinners[i], SIGKILL);
+		SAFE_WAITPID(spinners[i], NULL, 0);
+	}
+
+	free(spinners);
+	spinners = NULL;
+	nr_spinners = 0;
+}
+
+/*
+ * Wait for a counter to advance while the system idles, reporting how many did.
+ *
+ * This is what tells a counter that stops under load from one that never moves.
+ * On an idle system most counters read 0 permanently, because nothing posts an
+ * LTR that would block a package C-state entry, so a single counter advancing
+ * is enough.
+ */
+static int wait_for_advance(const uint32_t *baseline)
+{
+	uint32_t values[MAX_COUNTERS];
+	int advanced = 0;
+
+	for (;;) {
+		read_counters(values);
+
+		for (int i = 0; i < cnt; i++) {
+			if (values[i] == baseline[i])
+				continue;
+
+			tst_res(TINFO, "%s advanced by %u while idle", names[i],
+				values[i] - baseline[i]);
+			advanced++;
+		}
+
+		if (advanced)
+			return advanced;
+
+		if (!tst_remaining_runtime())
+			return 0;
+
+		usleep(POLL_MS * 1000);
+	}
+}
+
+/*
+ * Require the counters to hold still for QUIET_WINDOW seconds of full load.
+ */
+static void check_counters_stop(void)
+{
+	uint32_t first[MAX_COUNTERS], prev[MAX_COUNTERS], values[MAX_COUNTERS];
+	struct timespec changed_at[MAX_COUNTERS];
+	struct timespec start, last_change, now;
+
+	read_counters(first);
+	memcpy(prev, first, sizeof(prev));
+
+	SAFE_CLOCK_GETTIME(CLOCK_MONOTONIC, &start);
+	last_change = start;
+
+	for (int i = 0; i < cnt; i++)
+		changed_at[i] = start;
+
+	for (;;) {
+		usleep(POLL_MS * 1000);
+
+		read_counters(values);
+		SAFE_CLOCK_GETTIME(CLOCK_MONOTONIC, &now);
+
+		for (int i = 0; i < cnt; i++) {
+			if (values[i] == prev[i])
+				continue;
+
+			changed_at[i] = now;
+			last_change = now;
+		}
+
+		memcpy(prev, values, sizeof(prev));
+
+		if (tst_timespec_diff_ms(now, last_change) >= QUIET_WINDOW * 1000) {
+			tst_res(TPASS,
+				"%d counters held still over %ds with every CPU busy",
+				cnt, QUIET_WINDOW);
+			return;
+		}
+
+		if (tst_timespec_diff_ms(now, start) < LOAD_WINDOW * 1000)
+			continue;
+
+		/*
+		 * A counter that last changed a quiet window ago or more was
+		 * only draining entries blocked before the load took hold. The
+		 * ones that changed since are the ones that never stopped.
+		 */
+		for (int i = 0; i < cnt; i++) {
+			if (tst_timespec_diff_ms(now, changed_at[i]) >=
+			    QUIET_WINDOW * 1000)
+				continue;
+
+			tst_res(TFAIL,
+				"%s kept advancing over %ds with every CPU busy: %u -> %u",
+				names[i], LOAD_WINDOW, first[i], values[i]);
+		}
+
+		return;
+	}
+}
+
+static void setup(void)
+{
+	uint32_t values[MAX_COUNTERS];
+	long online = tst_ncpus_global();
+
+	if (access(PATH, R_OK))
+		tst_brk(TCONF | TERRNO, "%s not available", PATH);
+
+	/*
+	 * A guest cannot keep the host package busy with the CPUs it was
+	 * given, and the same goes for a test confined to a subset of CPUs.
+	 */
+	if (tst_is_virt(VIRT_ANY))
+		tst_brk(TCONF, "cannot load every CPU of the package in a VM");
+
+	SAFE_SCHED_GETAFFINITY(0, sizeof(mask), &mask);
+	nr_cpus = CPU_COUNT(&mask);
+
+	if (nr_cpus != online) {
+		tst_brk(TCONF, "can only run on %d of %ld online CPUs",
+			nr_cpus, online);
+	}
+
+	/* Learns the counter set the rest of the test compares against */
+	read_counters(values);
+
+	if (!cnt)
+		tst_brk(TBROK, "no LTR blocker counters reported");
+}
+
+static void cleanup(void)
+{
+	stop_load();
+}
+
+static void run(void)
+{
+	uint32_t baseline[MAX_COUNTERS];
+
+	read_counters(baseline);
+
+	/*
+	 * Without a counter that moves while idle there is nothing to stop
+	 * under load, a stuck counter would look exactly the same.
+	 */
+	if (!wait_for_advance(baseline)) {
+		tst_brk(TCONF,
+			"no LTR blocked a package C-state entry while idling");
+	}
+
+	start_load();
+	check_counters_stop();
+	stop_load();
+}
+
+static struct tst_test test = {
+	.min_kver = "7.2",
+	.runtime = IDLE_WINDOW,
+	.min_runtime = IDLE_WINDOW,
+	.timeout = 2 * LOAD_WINDOW,
+	.needs_root = 1,
+	.needs_debugfs = 1,
+	.forks_child = 1,
+	.needs_kconfigs = (const char *const []) {
+		"CONFIG_DEBUG_FS",
+		"CONFIG_INTEL_PMC_CORE",
+		NULL
+	},
+	.supported_archs = (const char *const []) {
+		"x86",
+		"x86_64",
+		NULL
+	},
+	.setup = setup,
+	.cleanup = cleanup,
+	.test_all = run
+};
-- 
2.47.3

---------------------------------------------------------------------
Intel Technology Poland sp. z o.o.
ul. Slowackiego 173 | 80-298 Gdansk | Sad Rejonowy Gdansk Polnoc | VII Wydzial Gospodarczy Krajowego Rejestru Sadowego - KRS 101882 | NIP 957-07-52-316 | Kapital zakladowy 200.000 PLN.
Spolka oswiadcza, ze posiada status duzego przedsiebiorcy w rozumieniu ustawy z dnia 8 marca 2013 r. o przeciwdzialaniu nadmiernym opoznieniom w transakcjach handlowych.

Ta wiadomosc wraz z zalacznikami jest przeznaczona dla okreslonego adresata i moze zawierac informacje poufne. W razie przypadkowego otrzymania tej wiadomosci, prosimy o powiadomienie nadawcy oraz trwale jej usuniecie; jakiekolwiek przegladanie lub rozpowszechnianie jest zabronione.
This e-mail and any attachments may contain confidential material for the sole use of the intended recipient(s). If you are not the intended recipient, please contact the sender and delete all copies; any review or distribution by others is strictly prohibited.


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
