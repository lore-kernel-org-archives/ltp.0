Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB9F606A31D
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 14:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=ZHu6Fj62;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l7ehNWQY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797345183; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=XhYkyu8Ulx/hURQAW92PpZWP5Mw1S83Up6vz4fuHq/c=;
 b=ZHu6Fj62j8Hb04ODjUzWQfuBMlEALgysvkuksvMXO20dLAxwsAYgTGYIS+9RHgUFMdpOW
 X9+LczhFoceN21d6t4B2o+1Rj9dVYP5TIb6ZTfMfYVdCH9EGOKSXmfzKVgOTcNvNGPNnXVh
 8JrXnSSuwr0S/c2SxftCniSKS/+h4kE=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id AF6903E8EAA
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 15:33:03 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 8FD3C3D3A86
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 15:32:43 +0100 (CET)
Received: from mail-oi1-x248.google.com (mail-oi1-x248.google.com
 [IPv6:2607:f8b0:4864:20::248])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 1846C6001A9
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 15:32:43 +0100 (CET)
Received: by mail-oi1-x248.google.com with SMTP id
 5614622812f47-5727b04b81eso466123b6e.3
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 06:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797345162; x=1797949962; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eI80FP0CKLhDjFl6BDa/6iXGH/9jKLfcQf1SW6mkfPs=;
 b=l7ehNWQY1m87wjpfZM0WhUUkTJkWI5P8/lG7eW1OBN9MiOoDlEvSDkwHZzBSA1x9MB
 Jk3EMhhQwfmynmh1UPvsT53Vdz5t3ttS0hDLoxe3ti56z3YeljVL9LL8FPIc9XPxaqE5
 Kcnx2SSDRqAwPiBXkqacYWYMwh9DtnCHwpWv253nIgqr8nKyI76EnipG2HsI9uiQkD8e
 EQR9rOJwz1vV6/gis2M7KRY6omB9iP/cUEuJYr8g44k5D0OnYlBUomiCj3uinjYGONNp
 MaKYwLX60qpf4R5ThcPnVPDT7d5B3g7R732eREg2APD5S1Q9leyTphTqHbYydEdu0Axh
 LmPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797345162; x=1797949962;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eI80FP0CKLhDjFl6BDa/6iXGH/9jKLfcQf1SW6mkfPs=;
 b=nBgwqoxsioma+CtPN6fkmghP7yumkXGpqcAcednv5eQ5L4twETnotCETibpjbvnkQG
 /EULGfgM5Cbsu7zXQM3gbIYbvzcxUruroPmGGWWtu4cHSVdYkDoPDYgkbYUlP3szM06+
 Jvw9eRChi24kdtBpPjpYZmCQ0Fpo8Fdtp+Tuv/ycXcUemMKPq3M2Xh9zGlqW8balIzHp
 +DS5RpOnyVWvOH2l92TNs/ZoaeHwN3oTUIfZTLwGitqN4IKcZOBH4xaCS63jpojRF4L6
 YXSWI9TDb155ExYwuHT0+ykzbBo2rbqXSZ5kWEBkq1xmVewGbNDVfgwXK6V0AfdlgQ96
 eDXw==
X-Gm-Message-State: APuU4Z/5MCwERxGHfUfiZ4M/Zq48IfP9Ba7dPTVPq+reVs5gZsikzQzO
 OvTpkB7cZVvw1UiU3aTAnlk51pUsvgjvTeI5FRTWRwrpllbnFPmArz1RhimI/J0d7liN5cYQMIl
 HmWo3Ekn+5Q+6BzHPn4oFk6qCBg99h0AJ7FpFFqvAtQWQbU4lYV1J8Kf/yYHaXGHA6eyoD9G4jp
 1in07mf3r3S3MW0Okuxnv7vzgcTA==
X-Received: from ileb10.prod.google.com ([2002:a05:6e02:c8a:b0:54f:e2c8:e431])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1693:b0:6fd:3c3e:3c66
 with SMTP id 006d021491bc7-71c621cb447mr9318367eaf.3.1797345161375; Tue, 15
 Dec 2026 06:32:41 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:38 +0000
In-Reply-To: <20261123123351.1496233-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261123123351.1496233-1-wakel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215143238.2954725-1-wakel@google.com>
To: ltp@lists.linux.it
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2] inode01: Resize tmpfs mount when block limit is
 too small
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
Cc: kaleshsingh@google.com, Wake Liu <wakel@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

After commit 3c212bef5d11 ("inode01: Drop redundant 512MB dev_min_size
requirement"), inode01 leaves dev_min_size unset so loop-backed
filesystems use the default 300MB device size. However,
limit_tmpfs_mount_size() caps tmpfs at 32MB whenever dev_min_size is 0.

Because tmpfs allocates whole kernel pages per non-empty file, the
parallel scenario (5 workers, 5460 non-empty files) needs 21.33 MiB on
4KB pages, 85.31 MiB on 16KB pages, and 341.25 MiB on 64KB pages. It
therefore fails with ENOSPC on 16KB and 64KB tmpfs mounts (8192 blocks
on 4KB, but only 2048 on 16KB and 512 on 64KB). Raising dev_min_size
instead would still fail on 64KB at 300MB (4800 blocks), or re-inflate
the loop backing file at 384MB or 512MB.

Keep the 32MB library default untouched for other tests and handle this
in inode01's setup() callback. When the mounted filesystem is tmpfs,
inspect the live mount's block size and block count with SAFE_STATVFS(),
which reflects the actual kernel PAGE_SIZE even if userspace
getpagesize() differs. Compute the peak block count from tcases[] plus
1/8 headroom (6142 blocks: 24MB on 4KB, 96MB on 16KB, 384MB on 64KB). If
the existing limit is smaller, enforce the same 2x MemAvailable check as
limit_tmpfs_mount_size() (calling tst_brk(TCONF) if low on memory) and
remount with MS_REMOUNT and size=<MB>M. On 4KB kernels, the default 32MB
(8192 blocks) already suffices and no remount occurs.

Fixes: 3c212bef5d11 ("inode01: Drop redundant 512MB dev_min_size requirement")
Suggested-by: Avinesh Kumar <avinesh.kumar@suse.com>
Signed-off-by: Wake Liu <wakel@google.com>
---
Changes in v2:
- Limit the fix to inode01's setup() instead of scaling the global 32MB
  default in limit_tmpfs_mount_size(), leaving other tests unchanged.
- Drop the memfd_create() probe and inspect the mounted tmpfs directly
  with SAFE_STATVFS(), remounting with MS_REMOUNT only when f_blocks is
  below the required count (computed from tcases[] plus 1/8 headroom).
- Keep the 2x MemAvailable check before remounting and report TCONF if
  memory is insufficient.
- Drop the Fixes tag for 21c8759f445f since lib/tst_test.c is untouched.

Link to v1: https://lore.kernel.org/ltp/20261123123351.1496233-1-wakel@google.com/

 testcases/kernel/fs/inode/inode01.c | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/testcases/kernel/fs/inode/inode01.c b/testcases/kernel/fs/inode/inode01.c
index 09e0e9da0..85edfdb47 100644
--- a/testcases/kernel/fs/inode/inode01.c
+++ b/testcases/kernel/fs/inode/inode01.c
@@ -19,6 +19,8 @@
  * The test runs against every supported/mountable filesystem.
  */
 
+#include <sys/mount.h>
+#include <sys/statvfs.h>
 #include "tst_test.h"
 
 #define MAX_REPORTED_DUPS 10
@@ -249,7 +251,67 @@ static void run(unsigned int n)
 	TST_CHECKPOINT_WAKE2(0, tc->workers);
 }
 
+static unsigned long long max_tmpfs_blocks(unsigned long long bsize)
+{
+	unsigned int i;
+	unsigned long long max_blocks = 0;
+
+	for (i = 0; i < ARRAY_SIZE(tcases); i++) {
+		const struct tcase *tc = &tcases[i];
+		unsigned long long dirs = 1, files = 0;
+		unsigned long long max_path, max_file_size, blks;
+		unsigned int level;
+
+		for (level = 0; level < tc->depth; level++) {
+			unsigned int f = (tc->fanout + (level & 1)) / 2;
+
+			files += dirs * f;
+			dirs *= tc->fanout - f;
+		}
+
+		/* MNTPOINT "/inode.<pid>" plus depth segments of "/%08u". */
+		max_path = sizeof(MNTPOINT "/inode.4294967295") - 1 +
+			   tc->depth * (sizeof("/00000000") - 1);
+		max_file_size = max_path * tc->repetitions;
+		blks = files * tc->workers *
+		       ((max_file_size + bsize - 1) / bsize);
+		max_blocks = MAX(max_blocks, blks);
+	}
+
+	return max_blocks + max_blocks / 8;
+}
+
+static void setup(void)
+{
+	struct statvfs st;
+	unsigned long long bsize, needed_blocks, needed_mb;
+	long long avail_kb;
+	char opts[64];
+
+	if (tst_fs_type(MNTPOINT) != TST_TMPFS_MAGIC)
+		return;
+
+	SAFE_STATVFS(MNTPOINT, &st);
+	bsize = st.f_frsize ? st.f_frsize : st.f_bsize;
+	if (!st.f_blocks || !bsize)
+		return;
+
+	needed_blocks = max_tmpfs_blocks(bsize);
+	if (st.f_blocks >= needed_blocks)
+		return;
+
+	needed_mb = LTP_ALIGN(needed_blocks * bsize, TST_MB) / TST_MB;
+	avail_kb = tst_available_mem();
+	if (avail_kb < 0 || (unsigned long long)(avail_kb / 1024) < needed_mb * 2)
+		tst_brk(TCONF, "Not enough memory for %lluMB tmpfs", needed_mb);
+
+	snprintf(opts, sizeof(opts), "size=%lluM", needed_mb);
+	tst_res(TINFO, "Remounting tmpfs with size=%lluMB", needed_mb);
+	SAFE_MOUNT("tmpfs", MNTPOINT, "tmpfs", MS_REMOUNT, opts);
+}
+
 static struct tst_test test = {
+	.setup = setup,
 	.test = run,
 	.tcnt = ARRAY_SIZE(tcases),
 	.mntpoint = MNTPOINT,
-- 
2.56.1.987.g2ec0ab4260-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
