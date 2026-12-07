Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33728606A31D
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 05:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PfLeoG7k
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 8F23B3E6B5B
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 06:46:22 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 3D1FE3C2A72
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 06:46:06 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 6871760062F
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 06:46:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796622366; x=1828158366;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+VU3yKhE43Rr0/gYSTkTRLzuwxSUPNL/GI8KmXpDlNA=;
 b=PfLeoG7kjfWmAkvbpLyUb9QC81YpuCbCz5+Xqfris63qaUs5E8AvOE11
 QUKOo2N3joJCdCWkReBGX+c7I+sIT2d4xeMM7xW5CJ7ZvfxhY+VahlGFM
 VLQUTKVa29VVpradElsmq9ViyT7SwKT1u6MWAxFJbK0SXJ8Ex/8mfA/22
 qWOd9HN/oTEhC9HE6AjNifqjRGMCZkGHtJMiLdDYgxxw8zFRr75WRQtDR
 xL58Slzo0KXMsQ+xbO3MDiEmrir0DUk0/FA9HUmm98XIgkqTHjenxJ5Xf
 B7IJGSOSOc+cq9FU78Sv05EjK3ilo9tVABaqm69FUGGaGxofyg328W06O g==;
X-CSE-ConnectionGUID: 2MmF7U/aTBSeKfhnkmVEMw==
X-CSE-MsgGUID: 2k6NyHZFRraeRKnxEHF7wQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5540298"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5540298"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 21:46:00 -0800
X-CSE-ConnectionGUID: +6pQY0K4SJ6PKteOj4n0yA==
X-CSE-MsgGUID: ZwWnvTUdSmiVIJ1AQ9SOcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14399664"
Received: from hongli-dev.bj.intel.com ([10.238.152.31])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 21:45:59 -0800
From: Hongli Li <hongli.li@intel.com>
To: ltp@lists.linux.it
Date: Mon,  7 Dec 2026 13:46:18 +0800
Message-Id: <20261207054618.1311803-1-hongli.li@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204093927.673808-1-hongli.li@intel.com>
References: <20261204093927.673808-1-hongli.li@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: [LTP] [PATCH v2] statx08: Skip FS_COMPR_FL if it can't be set
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 Hongli Li <hongli.li@intel.com>, Zhenghao Niu <zhenghaox.niu@intel.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

stx_attributes_mask only tells that an attribute can be reported, not
that it can be set with FS_IOC_SETFLAGS.

Since commit 33f29fc7c67e ("fs/ntfs3: add fileattr support") in v7.2,
ntfs3 reports STATX_ATTR_COMPRESSED in stx_attributes_mask, but its
fileattr_set() rejects FS_COMPR_FL with EOPNOTSUPP:

  statx08.c:115: TBROK: ioctl(3, FS_IOC_SETFLAGS, 52): EOPNOTSUPP (95)

This also stops the .all_filesystems loop before tmpfs is tested.

On EOPNOTSUPP, drop FS_COMPR_FL and retry.

Tested-by: Zhenghao Niu <zhenghaox.niu@intel.com>
Signed-off-by: Hongli Li <hongli.li@intel.com>
---
Changes in v2:
- Move the "no attr to test" TCONF into setup() so there is a single
  tst_brk(TCONF) place (suggested by Petr)

v1: https://lore.kernel.org/ltp/20261204093927.673808-1-hongli.li@intel.com/

 testcases/kernel/syscalls/statx/statx08.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/testcases/kernel/syscalls/statx/statx08.c b/testcases/kernel/syscalls/statx/statx08.c
index caced5d3d7..3aba109885 100644
--- a/testcases/kernel/syscalls/statx/statx08.c
+++ b/testcases/kernel/syscalls/statx/statx08.c
@@ -111,6 +111,16 @@ static void caid_flags_setup(void)
 		attr |= FS_NODUMP_FL;
 
 	ret = ioctl(fd, FS_IOC_SETFLAGS, &attr);
+
+	/* e.g. ntfs3 reports STATX_ATTR_COMPRESSED but can't set FS_COMPR_FL */
+	if (ret < 0 && errno == EOPNOTSUPP && supp_compr) {
+		tst_res(TCONF, "filesystem can't set FS_COMPR_FL");
+		supp_compr = 0;
+		attr &= ~FS_COMPR_FL;
+
+		ret = ioctl(fd, FS_IOC_SETFLAGS, &attr);
+	}
+
 	if (ret < 0)
 		tst_brk(TBROK | TERRNO, "ioctl(%i, FS_IOC_SETFLAGS, %i)", fd, attr);
 
@@ -145,11 +155,12 @@ static void setup(void)
 		supp_nodump = 0;
 		tst_res(TCONF, "filesystem doesn't support FS_NODUMP_FL");
 	}
+	if (supp_compr || supp_append || supp_immutable || supp_nodump)
+		caid_flags_setup();
+
 	if (!(supp_compr || supp_append || supp_immutable || supp_nodump))
 		tst_brk(TCONF,
 			"filesystem doesn't support the above any attr, skip it");
-
-	caid_flags_setup();
 }
 
 static void cleanup(void)
-- 
2.34.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
