Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A80606A6AF
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 09:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BeJltj7Q
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id C2C353E71BC
	for <ltp@archiver.kernel.org>; Sun,  6 Dec 2026 10:59:17 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id C56CE3E7011
 for <ltp@lists.linux.it>; Fri,  4 Dec 2026 10:39:24 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 79CC21401134
 for <ltp@lists.linux.it>; Fri,  4 Dec 2026 10:39:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796377164; x=1827913164;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=FTXnfmhHtESFt42USrtJmmfruf/KmRmnB6JPGnMNCgw=;
 b=BeJltj7QwHe4fe74LI1y+0yEDbew0E9r88StBx+oY1n7SVlJ6UeUrHBe
 WuaPcFToi0L/XwMFD/xQ9VWGUnShct7dr2OyAYOnaqEnw9tIbAeXaSuk8
 d3uw+/3oou3ZmaOKqF37OsCR41qkta2ticeVLPII6eyIIsaXcIqgEp0zD
 CBca9GK+wIKVXyDLEgMJL2g/vel2dsP7R7/4RjnA0veFTM0vuWx0OJt6a
 lXVnxC1hI37GpBMg2Dnowz/qd7GLBsp4j2GSMfyAabHNWQByHnBKj93Oj
 8nN1WatYYWOzhGlCU6wkgxpQ+fISXaz7qvimwcPdkHe5gwXSsDj/3p/jK w==;
X-CSE-ConnectionGUID: R3eiMugcQSatscLIdIMSCg==
X-CSE-MsgGUID: 0YAk7fwHTkGDdFQ3vgvYxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5291247"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5291247"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:39:20 -0800
X-CSE-ConnectionGUID: zvLHdiXlR7i8rgahBqwTEw==
X-CSE-MsgGUID: MORUg6zHSWOo/wTEMwrpjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14075745"
Received: from hongli-dev.bj.intel.com ([10.238.152.31])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:39:18 -0800
From: Hongli Li <hongli.li@intel.com>
To: ltp@lists.linux.it
Date: Fri,  4 Dec 2026 17:39:27 +0800
Message-Id: <20261204093927.673808-1-hongli.li@intel.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Sun, 06 Dec 2026 10:59:03 +0100
Subject: [LTP] [PATCH] statx08: Skip FS_COMPR_FL if it can't be set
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
 testcases/kernel/syscalls/statx/statx08.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/testcases/kernel/syscalls/statx/statx08.c b/testcases/kernel/syscalls/statx/statx08.c
index caced5d3d7..28fc2be148 100644
--- a/testcases/kernel/syscalls/statx/statx08.c
+++ b/testcases/kernel/syscalls/statx/statx08.c
@@ -111,6 +111,19 @@ static void caid_flags_setup(void)
 		attr |= FS_NODUMP_FL;
 
 	ret = ioctl(fd, FS_IOC_SETFLAGS, &attr);
+
+	/* e.g. ntfs3 reports FS_COMPR_FL but can't set it */
+	if (ret < 0 && errno == EOPNOTSUPP && supp_compr) {
+		tst_res(TCONF, "filesystem can't set FS_COMPR_FL");
+		supp_compr = 0;
+		attr &= ~FS_COMPR_FL;
+
+		if (!(supp_append || supp_immutable || supp_nodump))
+			tst_brk(TCONF, "no other attr to test, skip it");
+
+		ret = ioctl(fd, FS_IOC_SETFLAGS, &attr);
+	}
+
 	if (ret < 0)
 		tst_brk(TBROK | TERRNO, "ioctl(%i, FS_IOC_SETFLAGS, %i)", fd, attr);
 
-- 
2.34.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
