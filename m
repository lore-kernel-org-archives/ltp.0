Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAF0606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 19:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gbMaLzx3
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 3954F3E949F
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 20:39:15 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id DB5F03E9351
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:08 +0100 (CET)
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 617D9200A1F
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 20:38:08 +0100 (CET)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6b88aab58fdso271052a12.3
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 11:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797622688; x=1798227488; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hHrqm1q008Si3lZScMWAfsfxR5Udl9iy3RAVu5gjSSk=;
 b=gbMaLzx3YLz9yzrb5jsFnTbCXHoW7ayi5oq5Yy/ckfCsTqcWqJiolc3lP1ornQBvEX
 v05laMo+hfFYxTvCY3V2wZ4r1mW01WUEYQprSQ6rKW9BAGVNEWQXxTVwZwawGRnOPfqs
 xZtZplBpE0K0LXRYVeLXUQ7dCNFAfZaE2rewf98IKO7nSEtc+OIiBry/KJVIMLQ5HUCN
 No1C7dcPgbtSjga3DQS4LGaE0RbtASwCp3Hi5a3l7I9ZYkdzwfQudaYMD5BFBQtDA3O5
 /WOr0RajjJt6MiwKW2/yefuHI5/lWUF/ShkRnl1hYuipMI/G27D8Zpq0FANnBiNFEVQ/
 LL2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797622688; x=1798227488;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hHrqm1q008Si3lZScMWAfsfxR5Udl9iy3RAVu5gjSSk=;
 b=l0LgBTpGrjrIRqqx86n0/b0Xvd9MkFG/btnNjE1JkZhBBRhXav0vunbj6WOlBtYwlf
 W+OpGNxP4/sKl9+9VoDxoLD+pn4Lg3sBgiFLuXDMnfL+4fsYqXFGVS3vCnibU//0zb+s
 BFAOyldrV/Npl+rVOpcA+qFU92zz6YQekL8YCch2kZw9pL9n1wZ0kZEVgfD1nHR+w3Gk
 F9EHnVPxNVmTOThnfmTFN/rtnqwSMjINf376kWCYPhEgA80d9n1AstcdD54AQuhuxvtd
 OIgDVDAGv5SJCk3VyfLpCvCgGMVpcfhENz3o8xqdZqBmTSpVW161mJFmg6pZIpDt40zr
 Mptw==
X-Gm-Message-State: AB4q+uHOnF/MLXA/qd8XqQ3TaeE+UFoxSu7D700AiPpfJsqn+5rYpsoO
 g+Dxjig/aUhuWrsBLDv7u5/CRB+k3PcMXmmjl+v88UF9QLV4/IS58ejpi5+hEMLRkp/ZHCZXDQ4
 D/tyt
X-Gm-Gg: AZFdTZeedyNQKq6tXfyzf3Obk/bMVzVBCfLeIYk4jMbSwdY3TEh5Jh2aNMVqlhLX/7p
 e1act8QctS7NEj3pNsbbgeFQO1XOJIfo9LvJLfd3drg2DR3m2wrvnuWAZRAzvUAhuFFo4z1Ze3N
 1s2riJ4QjfHyD1aynDCDoIiw/Yv796eXI3Eh8W8quPOW5Wr2eG7CbHaS7NR5uiz+SQd/cOmq1eV
 GTvUkJj8Ca4vEQPgab1pJLoOAON8bFIbeTZlI49r/+Ahuv2vGGmBaXNNJFARH3hdmkybqHZlNHp
 jrUad6Iny71jo/NmiyMszqia9grWOeJm2a4BlkonRo5UHugTAcwm8fekqBZXAgn5tWH4oCLUQ2n
 XFNTtLD6NZGXaW2kmBT59XDLFIgW1w3tTO0lVgWIwdRS7/KwDAjYwnRo90dlvxSE9HCKl+79s5f
 9qp0PGjiK7lcBVLGIPvaZX/s9EEc2BTfBKM0AEhPV7z1Y7atzSD2yNtHkXKm1sfZSOjjLkSEo3h
 l4fNbHgIIvCi512GNbr67BKbgGMCQDJnVNi/iutc9lkdBTYNHkxLjafj2cDMdEPgLr8EDOrW9nP
 qXIIV1ZyB0XF9QCksU73Vo1wjB7BMTRYw0vsK61RcD0KtseJ9evNAnQPnv8OMAsqdz7652EoYkQ
 yn7gZgs15pA==
X-Received: by 2002:a05:6402:795:b0:6ba:382a:57ba with SMTP id
 4fb4d7f45d1cf-6cb346cdf87mr3858336a12.2.1797622687673; 
 Fri, 18 Dec 2026 11:38:07 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c90202cf7bsm3544094a12.10.2026.12.18.11.38.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:38:07 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: ltp@lists.linux.it,
	pvorel@suse.cz,
	chrubis@suse.cz
Date: Fri, 18 Dec 2026 20:38:00 +0100
Message-ID: <20261218193800.277497-5-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218193800.277497-1-anders.roxell@linaro.org>
References: <20261218193800.277497-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v4 4/4] openposix: Add runtest files for kirk
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Kirk can not run the Open POSIX tests, because they have no runtest
files.

Let generate-makefiles.sh write one runtest file for each suite when it
writes the Makefiles, and copy them to runtest/ at install. Leave out
the speculative tests and stress/threads, since run.sh and make skip
them too.

Each line calls openposix_run.sh. It runs the test from its own
directory and maps PTS_UNSUPPORTED and PTS_UNTESTED to TCONF.

A test that failed to build is listed too, and shows as broken in kirk.

Suggested-by: Cyril Hrubis <chrubis@suse.cz>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 testcases/open_posix_testsuite/.gitignore     |  1 +
 testcases/open_posix_testsuite/Makefile       |  8 ++++-
 testcases/open_posix_testsuite/bin/Makefile   |  7 ++++-
 .../open_posix_testsuite/bin/openposix_run.sh | 30 +++++++++++++++++++
 .../include/mk/config.mk.in                   |  3 ++
 .../scripts/generate-makefiles.sh             |  9 ++++++
 6 files changed, 56 insertions(+), 2 deletions(-)
 create mode 100755 testcases/open_posix_testsuite/bin/openposix_run.sh

diff --git a/testcases/open_posix_testsuite/.gitignore b/testcases/open_posix_testsuite/.gitignore
index c9164df3a3c7..39fb0fc92002 100644
--- a/testcases/open_posix_testsuite/.gitignore
+++ b/testcases/open_posix_testsuite/.gitignore
@@ -20,3 +20,4 @@ logfile
 /config.log
 /config.status
 include/mk/config.mk
+/runtest/
diff --git a/testcases/open_posix_testsuite/Makefile b/testcases/open_posix_testsuite/Makefile
index 4bead182170d..a59e3edb9b1e 100644
--- a/testcases/open_posix_testsuite/Makefile
+++ b/testcases/open_posix_testsuite/Makefile
@@ -55,6 +55,7 @@ distclean-makefiles:
 	@for dir in $(SUBDIRS); do \
 		$(MAKE) -C $$dir $@; \
 	done
+	@rm -rf runtest
 
 .PHONY: maintainer-clean
 maintainer-clean: distclean-makefiles ac-maintainer-clean
@@ -74,7 +75,7 @@ generate-makefiles: distclean-makefiles
 		$(top_srcdir)/scripts/generate-makefiles.sh
 
 .PHONY: install
-install: bin-install conformance-install functional-install stress-install
+install: bin-install conformance-install functional-install stress-install runtest-install
 
 .PHONY: test
 test: conformance-test functional-test stress-test
@@ -119,6 +120,11 @@ stress-test:
 	@rm -f `if echo "$(LOGFILE)" | grep -q '^/'; then echo "$(LOGFILE)"; else echo "\`pwd\`/$(LOGFILE)"; fi`.$@
 	@$(TEST_MAKE) -C stress test
 
+.PHONY: runtest-install
+runtest-install: $(CRITICAL_MAKEFILE)
+	@mkdir -p $(DESTDIR)/$(runtestdir)
+	install -m 00644 runtest/openposix-* $(DESTDIR)/$(runtestdir)/
+
 # Tools build and install targets.
 .PHONY: bin-install
 bin-install:
diff --git a/testcases/open_posix_testsuite/bin/Makefile b/testcases/open_posix_testsuite/bin/Makefile
index 262a6567c5b6..e3768c38d946 100644
--- a/testcases/open_posix_testsuite/bin/Makefile
+++ b/testcases/open_posix_testsuite/bin/Makefile
@@ -16,7 +16,7 @@ clean:
 	@rm -f t0.val
 
 .PHONY: install
-install: clean $(DESTDIR)/$(bindir) $(DESTDIR)/$(testdir_bin)
+install: clean $(DESTDIR)/$(bindir) $(DESTDIR)/$(testdir_bin) $(DESTDIR)/$(ltp_bindir)
 	set -e; for file in $(INSTALL_BIN_TARGETS); do           \
 		install -m 00755 $$file $(DESTDIR)/$(bindir)/$$file; \
 	done
@@ -27,9 +27,14 @@ install: clean $(DESTDIR)/$(bindir) $(DESTDIR)/$(testdir_bin)
 		install -m 00755 $$file $(DESTDIR)/$(testdir_bin)/$$file; \
 	done
 
+	install -m 00755 openposix_run.sh $(DESTDIR)/$(ltp_bindir)/
+	sed -i 's~TESTPATH=""~TESTPATH="$(testdir_rel)"~' $(DESTDIR)/$(ltp_bindir)/openposix_run.sh
 
 $(DESTDIR)/$(bindir):
 	mkdir -p $@
 
 $(DESTDIR)/$(testdir_bin):
 	mkdir -p $@
+
+$(DESTDIR)/$(ltp_bindir):
+	mkdir -p $@
diff --git a/testcases/open_posix_testsuite/bin/openposix_run.sh b/testcases/open_posix_testsuite/bin/openposix_run.sh
new file mode 100755
index 000000000000..42d7c85de70c
--- /dev/null
+++ b/testcases/open_posix_testsuite/bin/openposix_run.sh
@@ -0,0 +1,30 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0-or-later
+# Copyright (c) 2026 Linaro Limited
+
+LTPROOT=${LTPROOT:-$(cd "$(dirname "$0")/../.." && pwd)}
+TESTPATH=""
+
+if [ $# -lt 1 ]; then
+	echo "Usage: $(basename "$0") <test path relative to the Open POSIX testdir> [args]" >&2
+	exit 2
+fi
+
+test_path=$LTPROOT/$TESTPATH/$1
+test_file=${test_path##*/}
+shift
+
+if [ ! -x "$test_path" ]; then
+	echo "$test_path is missing or not executable" >&2
+	exit 2
+fi
+
+cd "${test_path%/*}" || exit 2
+
+./"$test_file" "$@"
+ret=$?
+
+case $ret in
+4|5) exit 32 ;;
+*) exit $ret ;;
+esac
diff --git a/testcases/open_posix_testsuite/include/mk/config.mk.in b/testcases/open_posix_testsuite/include/mk/config.mk.in
index 20422e0f1047..fae80116bbf7 100644
--- a/testcases/open_posix_testsuite/include/mk/config.mk.in
+++ b/testcases/open_posix_testsuite/include/mk/config.mk.in
@@ -14,4 +14,7 @@ testdir_rel := @testdir@
 testdir     := ${prefix}/${testdir_rel}
 testdir_bin := ${testdir}/bin
 
+ltp_bindir  := ${prefix}/testcases/bin
+runtestdir  := ${prefix}/runtest
+
 CFLAGS  += -std=c99 -D_POSIX_C_SOURCE=200809L -D_XOPEN_SOURCE=700 -Wall -Wextra
diff --git a/testcases/open_posix_testsuite/scripts/generate-makefiles.sh b/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
index b9df91e14b62..7b4c2d66f21d 100755
--- a/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
+++ b/testcases/open_posix_testsuite/scripts/generate-makefiles.sh
@@ -94,6 +94,12 @@ generate_makefile() {
 		esac
 	done
 
+	if [ "${prereq_dir##*/}" != speculative ] && [ -f "${prereq_dir%/*}/Makefile" ]; then
+		for t in $tests; do
+			echo "${t%.*} openposix_run.sh $prereq_dir/$t"
+		done >> "runtest/openposix-${prereq_dir%%/*}"
+	fi
+
 	if [ ! -f "$makefile.1" ]; then
 
 		cat > "$makefile.1" <<EOF
@@ -315,6 +321,9 @@ export PATH="$PATH:`dirname "$0"`"
 AUTHORDATE=`grep "Ngie Cooper" "$0" | head -n 1 | sed 's,# *,,'`
 TOP_SRCDIR=${TOP_SRCDIR:=`dirname "$0"`/..}
 
+rm -rf runtest
+mkdir runtest
+
 # For the generic cases.
 generate_locate_test_makefile buildonly '.test' "$buildonly_compiler_args"
 generate_locate_test_makefile runnable '.run-test'
-- 
2.53.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
