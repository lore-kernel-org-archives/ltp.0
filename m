Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4208C606A31A
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 19:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=JI3O9J+i;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FhC8TNL7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797017930; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=5qdGygj/Yz3SoyZRB+GLCEQMX3xPQB7UZIgKd8dptzM=;
 b=JI3O9J+iz2bc0kVbzfBWkmhpPtcoqKay3Gym6w0qcagi/ZI9ZaTLGgm3ixObGk5It8E1y
 ashDNtDZsLxk+u7v+REFAagm7KsNrRc/Dq7hEpsuy5J6x6n+jz5tz6RkbDvFwP+TL/iUxHX
 5pnqB0VXiF7uUlDxR3CxqoSxzb/oKOM=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 3C1A73E94FC
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 20:38:50 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id F03673CB29E
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 20:38:28 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 282176008C2
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 20:38:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797017908;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=MZse9H6KOF0KI3MTG4MvytyBNsIgw0Xxg3E5I88iVnk=;
 b=FhC8TNL72/OgEX/0oiBpPLYjDAcy8Q7gU6MC7CxBsjimkqUMtQiUKP2qv6NhO6gVkm1Bby
 6zKCIn6Rbd5JC9MVzR3uYnowTRZ5QIxE962oAqhbG79e/AciKA46m9TTJdG0+EcabXN0CT
 9Ap4laz+qxMHn3vF3/tm0uluaT+fEMQ=
X-MC-Rep: binary re single
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-397-Dt2_38DAP--cOGLRd95H4Q-1; Fri, 11 Dec 2026 19:38:23 +0000
X-MC-Unique: Dt2_38DAP--cOGLRd95H4Q-1
X-Mimecast-MFC-AGG-ID: Dt2_38DAP--cOGLRd95H4Q_1797017903
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-53639e47be2so23995871cf.3
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 11:38:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017903; x=1797622703;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MZse9H6KOF0KI3MTG4MvytyBNsIgw0Xxg3E5I88iVnk=;
 b=XpjM6Yq/H4AN9ppZ/hpN1NqLuhruaURI4lb2jml5vo+UB0WGa8UvE/eGAaS/tzCGPA
 kPdFT9VUgg/XoFLq2zwh6LO4Y2Nv2BUt5+RTrWyLL0YXxIj+QvA0vvD51UqXNoXLM2sL
 8Yx7fxWf2eK4Bbk01kJSD1Wbl/v2Wm6MKz36Gm1vbbDjU3HaJDFliVkkVirroHenO849
 BOUKQ/VQ9WWndRHjFwueJTy9lBuBZTymjs0oOjrOP5fIs7S/k9NlUO4K8vdRqZAgddIB
 JcCZy7HJKKTgUnZmQUaSdcislG1vvIQU9HHhIUakxp2Z82UfqjtEFuzSCLV9LZqLWSRw
 mVGw==
X-Gm-Message-State: APuU4Z+48B/3sbr86Id0gmCLeod4pu/6+4xpaToGhML02ndhUU7GLVCT
 Au2ja/kVQRFvEF9FcmrDrW0L7lOp8tCqUlwCIlLMPkHpY44iBRZbVfEK3XIKqXOUyIbnhAY0mhi
 3+AIyzUZBGcHcy4tgt21EBdHmSpVZroQjZ4iV86DRZ470nbteePa/4f9xrSt4mkQHQPCA6NZWld
 9MWdVov+LJl4Z6/8DwMCquaPlxP0Lak2OAju1g
X-Gm-Gg: AZFdTZdOCDZ/msefqj9hkHUyJowVj6+YqvhFgyyAVYCS7EsAIMmkYkyp6hpm0xeeQZt
 bVShwnUuyVKuOfq+pkIt47e6Ouw3r6wek5oN7K+vPbfdfk3EfSOLzon5m+r4JqWrBBQ3ZQi6wru
 WtzyyMytSMzRsHBhD/A7cEffuigN0vaWJFS6Dk8/IViex9qhjGPoRRKc/y0hL8Qa1c/JAQyw0Cc
 skTgQ2s5gMkTZbt/Q71S5jVcSegRkUWte+g4gC6iN6OZbrTNLIrgMpZ2IeC3FnlCrLrAY6M146W
 kKKfS7iCNZa6LJdsFSrzJCZjF4bZwy2K6NYsfC6Tq9xWnI05kiTDHw1XbjrZ0UfzbhPIFRa1i70
 FmvN9Ymp2alG9aNQz55gkOjXdXzrGO1OmIlGHneTmZuaT1kuqbqHBl4xSzvtGRBIZS9o19GSj3S
 gqjQ4cz+2am8WdOP4=
X-Received: by 2002:a05:622a:5cc:b0:55b:b758:9c4b with SMTP id
 d75a77b69052e-55e9907e188mr63210281cf.13.1797017902921; 
 Fri, 11 Dec 2026 11:38:22 -0800 (PST)
X-Received: by 2002:a05:622a:5cc:b0:55b:b758:9c4b with SMTP id
 d75a77b69052e-55e9907e188mr63209971cf.13.1797017902311; 
 Fri, 11 Dec 2026 11:38:22 -0800 (PST)
Received: from sbertram-thinkpadp1gen5.redhat.corp ([67.189.222.97])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3ee27d6sm27791316d6.31.2026.12.11.11.38.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 11:38:21 -0800 (PST)
To: ltp@lists.linux.it
Date: Fri, 11 Dec 2026 14:38:16 -0500
Message-ID: <20261211193817.1350186-1-sbertram@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261105215504.803025-1-sbertram@redhat.com>
References: <20261105215504.803025-1-sbertram@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: qc4TATN4AaFsxS3gesoHHJe2A9FDbnRBQLX9wv8YBok_1797017903
X-Mimecast-Originator: redhat.com
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2] memfd_create01: Reject F_SEAL_EXEC over a writable
 mapping
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Stephen Bertram via ltp <ltp@lists.linux.it>
Reply-To: Stephen Bertram <sbertram@redhat.com>
Cc: Stephen Bertram <sbertram@redhat.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

From: Stephen Bertram <sbertram@redhat.com>

On an executable memfd, F_SEAL_EXEC implies the write and size seals.
Adding it while a writable shared mapping exists must fail with EBUSY.
With no mapping held, the implied seals must be set.

Assisted-by: Cursor <cursoragent@cursor.com>

Signed-off-by: Stephen Bertram <sbertram@redhat.com>

---
v2:
- Probe F_SEAL_EXEC in setup()
- fchmod() the exec subtests, and TCONF when the seal already blocks it
- Move the writable-mapping EBUSY check into its own subtest
- Keep the linux-git tag; this is CVE-2026-63952
- Add the CVE tag and memfd_create01 to runtest/cve
---
 include/lapi/fcntl.h                          |   6 +
 runtest/cve                                   |   1 +
 .../syscalls/memfd_create/memfd_create01.c    | 113 +++++++++++++++++-
 3 files changed, 119 insertions(+), 1 deletion(-)

diff --git a/include/lapi/fcntl.h b/include/lapi/fcntl.h
index d70954ea7..d826acba5 100644
--- a/include/lapi/fcntl.h
+++ b/include/lapi/fcntl.h
@@ -65,6 +65,12 @@
 #ifndef F_SEAL_WRITE
 # define F_SEAL_WRITE    0x0008  /* prevent writes */
 #endif
+#ifndef F_SEAL_FUTURE_WRITE
+# define F_SEAL_FUTURE_WRITE 0x0010  /* prevent future writes while mapped */
+#endif
+#ifndef F_SEAL_EXEC
+# define F_SEAL_EXEC     0x0020  /* prevent chmod modifying exec bits */
+#endif
 
 #ifndef F_OWNER_PGRP
 # define F_OWNER_PGRP 2
diff --git a/runtest/cve b/runtest/cve
index 0fe25cd83..89b0cad1f 100644
--- a/runtest/cve
+++ b/runtest/cve
@@ -90,6 +90,7 @@ cve-2023-31248 nft02
 cve-2023-52879 fanotify25
 cve-2026-43499 ghostlock
 cve-2026-53362 setsockopt11
+cve-2026-63952 memfd_create01
 cve-2026-64600 refluxfs
 cve-2026-99999 pwnescape
 # Tests below may cause kernel memory leak
diff --git a/testcases/kernel/syscalls/memfd_create/memfd_create01.c b/testcases/kernel/syscalls/memfd_create/memfd_create01.c
index 28ad04a86..c5f4a8ad9 100644
--- a/testcases/kernel/syscalls/memfd_create/memfd_create01.c
+++ b/testcases/kernel/syscalls/memfd_create/memfd_create01.c
@@ -1,12 +1,17 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * Copyright (c) Linux Test Project, 2017-2020
+ * Copyright (c) Linux Test Project, 2017-2026
  * Copyright (C) 2017  Red Hat, Inc.
  * Port to LTP <jracek@redhat.com>
  */
 
 /*\
  * Test based on :kselftest:`memfd/memfd_test.c`.
+ *
+ * CVE-2026-63952: on an executable memfd, F_SEAL_EXEC is rejected with
+ * EBUSY while a writable shared mapping exists. With no mapping held,
+ * F_SEAL_EXEC implies F_SEAL_WRITE, F_SEAL_FUTURE_WRITE, F_SEAL_SHRINK
+ * and F_SEAL_GROW.
  */
 
 #define _GNU_SOURCE
@@ -15,6 +20,11 @@
 #include "tst_test.h"
 #include "memfd_create_common.h"
 
+#define SEAL_EXEC_IMPLIED (F_SEAL_EXEC | F_SEAL_SHRINK | F_SEAL_GROW | \
+			   F_SEAL_WRITE | F_SEAL_FUTURE_WRITE)
+
+static int seal_exec_supported;
+
 /*
  * Do few basic sealing tests to see whether setting/retrieving seals works.
  */
@@ -68,6 +78,83 @@ static void test_seal_write(int fd)
 	CHECK_MFD_NON_GROWABLE_BY_WRITE(fd);
 }
 
+/*
+ * F_SEAL_EXEC implies the write seals only when the inode is executable.
+ * vm.memfd_noexec creates the memfd with that seal already set and the
+ * execute bits cleared, and chmod cannot restore them.
+ * Returns 1 when fd is executable, 0 after reporting TCONF.
+ */
+static int memfd_make_executable(int fd)
+{
+	struct stat st;
+
+	if (!seal_exec_supported) {
+		tst_res(TCONF, "F_SEAL_EXEC is not supported");
+		return 0;
+	}
+
+	SAFE_FSTAT(fd, &st);
+
+	TEST(fchmod(fd, st.st_mode | 0111));
+	if (TST_RET == 0)
+		return 1;
+
+	if (TST_ERR == EPERM) {
+		tst_res(TCONF,
+			"memfd has no execute bit and F_SEAL_EXEC blocks chmod");
+		return 0;
+	}
+
+	tst_brk(TBROK | TTERRNO, "fchmod()");
+	return 0;
+}
+
+/*
+ * Test SEAL_EXEC
+ * On an executable memfd, F_SEAL_EXEC implies the write and size seals.
+ */
+static void test_seal_exec(int fd)
+{
+	if (!memfd_make_executable(fd))
+		return;
+
+	CHECK_MFD_HAS_SEALS(fd, 0);
+	CHECK_MFD_ADD_SEALS(fd, F_SEAL_EXEC);
+	CHECK_MFD_HAS_SEALS(fd, SEAL_EXEC_IMPLIED);
+
+	CHECK_MFD_READABLE(fd);
+	CHECK_MFD_NON_WRITEABLE(fd);
+	CHECK_MFD_NON_SHRINKABLE(fd);
+	CHECK_MFD_NON_GROWABLE(fd);
+	CHECK_MFD_NON_GROWABLE_BY_WRITE(fd);
+}
+
+static void test_seal_exec_mapping(int fd)
+{
+	void *p;
+
+	if (!memfd_make_executable(fd))
+		return;
+
+	CHECK_MFD_HAS_SEALS(fd, 0);
+
+	p = SAFE_MMAP(NULL, MFD_DEF_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED,
+		fd, 0);
+
+	TST_EXP_FAIL(fcntl(fd, F_ADD_SEALS, F_SEAL_EXEC), EBUSY,
+		"F_SEAL_EXEC while a writable mapping exists");
+
+	CHECK_MFD_HAS_SEALS(fd, 0);
+
+	*(volatile char *)p = 'x';
+	if (*(volatile char *)p != 'x')
+		tst_res(TFAIL, "writable mapping did not retain the write");
+	else
+		tst_res(TPASS, "writable mapping remained writable");
+
+	SAFE_MUNMAP(p, MFD_DEF_SIZE);
+}
+
 /*
  * Test SEAL_SHRINK
  * Test whether SEAL_SHRINK actually prevents shrinking
@@ -221,6 +308,9 @@ static const struct tcase {
 	{0,                 &test_no_sealing_without_flag, "Disabled sealing"},
 
 	{MFD_ALLOW_SEALING, &test_seal_write, "Write seal"},
+	{MFD_ALLOW_SEALING, &test_seal_exec, "Exec seal implies write seals"},
+	{MFD_ALLOW_SEALING, &test_seal_exec_mapping,
+		"Exec seal rejected over a writable mapping"},
 	{MFD_ALLOW_SEALING, &test_seal_shrink, "Shrink seal"},
 	{MFD_ALLOW_SEALING, &test_seal_grow, "Grow seal"},
 	{MFD_ALLOW_SEALING, &test_seal_resize, "Resize seal"},
@@ -254,14 +344,35 @@ static void setup(void)
 	 * memfd is created. So don't check anything else and TCONF right away
 	 * is this flag is missing.
 	 */
+	int fd;
+
 	if (!MFD_FLAGS_AVAILABLE(MFD_ALLOW_SEALING)) {
 		tst_brk(TCONF | TERRNO,
 			"memfd_create(%u) not implemented", MFD_ALLOW_SEALING);
 	}
+
+	fd = sys_memfd_create("ltp_memfd_seal_exec", MFD_ALLOW_SEALING);
+	if (fd < 0)
+		tst_brk(TBROK | TERRNO, "memfd_create() for F_SEAL_EXEC probe");
+
+	TEST(fcntl(fd, F_ADD_SEALS, F_SEAL_EXEC));
+	SAFE_CLOSE(fd);
+
+	if (TST_RET == 0)
+		seal_exec_supported = 1;
+	else if (TST_ERR == EINVAL)
+		seal_exec_supported = 0;
+	else
+		tst_brk(TBROK | TTERRNO, "fcntl(F_ADD_SEALS, F_SEAL_EXEC)");
 }
 
 static struct tst_test test = {
 	.test = verify_memfd_create,
 	.tcnt = ARRAY_SIZE(tcases),
 	.setup = setup,
+	.tags = (const struct tst_tag[]) {
+		{"linux-git", "3b041514cb6e"},
+		{"CVE", "2026-63952"},
+		{}
+	},
 };
-- 
2.56.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
