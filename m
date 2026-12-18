Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C981606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 14:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=IidJWNwf;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IJLDIi/G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797604288; h=date :
 mime-version : message-id : to : subject : list-id : list-unsubscribe
 : list-archive : list-post : list-help : list-subscribe : from :
 reply-to : cc : content-type : content-transfer-encoding : sender :
 from; bh=N0UxnMfH79chh30R1YKriEjd09CZOEbd/Irj6lwa1wk=;
 b=IidJWNwfGpH/JcJnNJyqnsVtpBPUgSiRJDzlpCjvJjjWTF5bKgilJuOXkYkQakIvMtjY+
 a4steAGANFUiIWMGWKyV0Ah9bGEj9WfM+rwqSLsi0934L+iJf+1yhHg8Xyw2HwSzL0yekdL
 /I/yuCOv3G3tVZN+CwXYlGqQRXNBBnk=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 47BB73C2AF4
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 15:31:28 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 6420A3C2AF4
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 15:31:08 +0100 (CET)
Received: from mail-oo1-xc48.google.com (mail-oo1-xc48.google.com
 [IPv6:2607:f8b0:4864:20::c48])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id B308B1A00EE8
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 15:31:07 +0100 (CET)
Received: by mail-oo1-xc48.google.com with SMTP id
 006d021491bc7-72052d56fbbso2395082eaf.2
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 06:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797604266; x=1798209066; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9/L6rGovNZlHS+6wiPnRbZrzzP85NUvsX6Oqr8fbgtE=;
 b=IJLDIi/GVpq4gEbmQ/gAr5LvLZ4BFi/9Dwf65HUekx9ySshxHug052lG19Ho8zjAQI
 iRJMwrE55B7/M3wenmEF4ArNQ1CxId3hcxQbpbTV4qAAZBPg+JkFv7X9qBFRIW3QUUnE
 4bm08Bc/9uzrXa8V5T7YiycV0suMLAF3A50B2Z36o0Iy5YCzDCA/DV/udBGtjo+aF+qN
 TTotpcd1n47VKQthqr77/dSQF0k3bE2PIgb0nKxJVto4LgbiwNxxzUHBIaGodnEhe72v
 AYcfSV1kTP3Wb+ZZ57nq/g24dJFeWrnX8DkP+RZvPqzlCcSCsd15PkVp+xlOaaXVM+8Q
 I6pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797604266; x=1798209066;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9/L6rGovNZlHS+6wiPnRbZrzzP85NUvsX6Oqr8fbgtE=;
 b=AxnvJTeQrQMx8XdgMOsItqwEf5ii9s80Qz3XnSgKqLfCbYCmBkgS1UVeLg2OfxzTEg
 GiXQ2DwJc5Jt5Q/TarlbQ3dtG8ZF5DmWIDHHSupU4+5dZOUj+QioSmARQix84tzBsGqR
 JcjeQey2cHglmG0dTsQRbUSsYzNGTdc/Y00QDq6djWLCLdlXdV6HKJ4VtIeRMt+6aKo2
 uhgBoOEdlx/UamrsNoph54sHzAS7TDlqC5DrCrYplCpS1lenVSB6tGkvsw72VLCFSjKd
 T38DS7tNclOc3tY4cGKlUewxnuckVK1jjfvdPmaQVmt4inubh7skAxCZqL3NOFHfraux
 sFKQ==
X-Gm-Message-State: AB4q+uHzvAdIaLK+Uz3jyANd6/bO4nEkjq6M31Nmdd9Zj88FitP+QZKz
 wNu4ieavg3o/lluNvGgy7wsEYBCrKmIQrUaNW3bZRySumvyJTE4q5h627xyf7jQi9uZ87MwcIkv
 qnqgAxUdLVFgTAsnc57fjEYsXa8aSx/lrUO/om+bUHCbTrY337JB5xnrRJNPhIXzzJ2nnhw7lRT
 ov7Y3Dl8MQ7Y0GSzEyWtHgQU4CxQ==
X-Received: from oablo18.prod.google.com
 ([2002:a05:6870:d372:b0:4a9:9e93:8ee0])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3385:20b0:71d:804:2aa9
 with SMTP id 006d021491bc7-72a2c17cb6dmr978837eaf.65.1797604265846; Fri, 18
 Dec 2026 06:31:05 -0800 (PST)
Date: Fri, 18 Dec 2026 14:31:02 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218143102.938600-1-wakel@google.com>
To: ltp@lists.linux.it
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH] lib: Check tmpfs memory requirements after mounting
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
Cc: Wake Liu <wakel@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Now that mnt_data can override the default tmpfs size (e.g. with size=
or nr_blocks=), the MemAvailable check and the "Limiting tmpfs size"
message in limit_tmpfs_mount_size() still use the library default
(32MB when .dev_min_size is unset) rather than the size that actually
gets mounted.

For example, inode01 with nr_blocks=8192 mounts a 128MB tmpfs on 16KB
pages and a 512MB one on 64KB pages, yet the check only requires 64MB
MemAvailable and the log says 32MB, which defeats the 2x MemAvailable
guard added in commit 21c8759f445f ("lib: adjust the tmpfs size
according to .dev_min_size and MemAvailable").

Rename limit_tmpfs_mount_size() to prepare_tmpfs_mount_options(), which
now only builds the mount options, and move the message and the check
into a new check_tmpfs_memory_requirements() called right after the
mount, once context->mntpoint_mounted is set, so that do_cleanup()
unmounts tmpfs on TCONF. Mounting an empty tmpfs does not allocate data
pages, and querying the mounted filesystem with SAFE_STATVFS() covers
the default size=, an explicit size= (including percentages) and
nr_blocks= without parsing mnt_data. Unlimited mounts (f_blocks == 0)
are not checked.

Compare size_kb against available_kb / 2 to avoid a potential overflow
and report both the available memory and the tmpfs size in the TCONF
message to ease diagnosis.

Suggested-by: Li Wang <li.wang@linux.dev>
Signed-off-by: Wake Liu <wakel@google.com>
---
Based on Petr Vorel's series ("lib: Allow mnt_data to override default
tmpfs size"):
https://lore.kernel.org/ltp/20261216124254.76970-1-pvorel@suse.cz/T/#t

Tested on x86_64 (4KB pages): inode01 on tmpfs, and the size=,
nr_blocks= and size=N% overrides, including the TCONF path.

 lib/tst_test.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/lib/tst_test.c b/lib/tst_test.c
index eb8003436..2fcdb785d 100644
--- a/lib/tst_test.c
+++ b/lib/tst_test.c
@@ -1257,7 +1257,7 @@ int tst_creat_unlinked(const char *path, int flags, mode_t mode)
 	return fd;
 }
 
-static const char *limit_tmpfs_mount_size(const char *mnt_data,
+static const char *prepare_tmpfs_mount_options(const char *mnt_data,
 		char *buf, size_t buf_size, const char *fs_type)
 {
 	unsigned int tmpfs_size;
@@ -1270,20 +1270,38 @@ static const char *limit_tmpfs_mount_size(const char *mnt_data,
 	else
 		tmpfs_size = tdev.size;
 
-	if ((tst_available_mem() / 1024) < (tmpfs_size * 2))
-		tst_brk(TCONF, "No enough memory for tmpfs use");
-
 	/* Put the default first so that test supplied mnt_data can override it */
 	if (mnt_data)
 		snprintf(buf, buf_size, "size=%uM,%s", tmpfs_size, mnt_data);
 	else
 		snprintf(buf, buf_size, "size=%uM", tmpfs_size);
 
-	tst_res(TINFO, "Limiting tmpfs size to %uMB", tmpfs_size);
-
 	return buf;
 }
 
+static void check_tmpfs_memory_requirements(const char *fs_type)
+{
+	struct statvfs st;
+	unsigned long long size_kb, available_kb;
+
+	if (strcmp(fs_type, "tmpfs"))
+		return;
+
+	SAFE_STATVFS(tst_test->mntpoint, &st);
+
+	/* size=0 or nr_blocks=0 means unlimited */
+	if (!st.f_blocks)
+		return;
+
+	size_kb = (unsigned long long)st.f_blocks * (st.f_frsize / 1024);
+	tst_res(TINFO, "Limiting tmpfs size to %lluMB", size_kb / 1024);
+
+	available_kb = tst_available_mem();
+	if (size_kb > available_kb / 2)
+		tst_brk(TCONF, "Not enough memory: %llu KiB available for a %llu KiB tmpfs (2x required)",
+			available_kb, size_kb);
+}
+
 static const char *get_device_name(const char *fs_type)
 {
 	if (!strcmp(fs_type, "tmpfs"))
@@ -1312,13 +1330,14 @@ static void prepare_device(struct tst_fs *fs)
 	}
 
 	if (tst_test->mount_device) {
-		mnt_data = limit_tmpfs_mount_size(fs->mnt_data,
+		mnt_data = prepare_tmpfs_mount_options(fs->mnt_data,
 				buf, sizeof(buf), tdev.fs_type);
 
 		SAFE_MOUNT2(get_device_name(tdev.fs_type), tst_test->mntpoint,
 				tdev.fs_type, fs->mnt_flags, mnt_data,
 				&tdev.is_fuse, fs->mount_check_support);
 		context->mntpoint_mounted = 1;
+		check_tmpfs_memory_requirements(tdev.fs_type);
 	}
 }
 

base-commit: d90689d4d97080d4094c52f9e0e41c4c0bb85b0e
prerequisite-patch-id: e7551d44650e58dfeca78fa7192e7b86a73d9664
prerequisite-patch-id: 57fae73751263983fb7075e3d0f8db16a3d685de
-- 
2.98.0.rc1.299.g237ac43ce3-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
