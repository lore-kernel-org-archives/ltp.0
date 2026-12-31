Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38604606A31F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 13:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=d1dLncOh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=einfochips.com header.i=@einfochips.com header.a=rsa-sha256 header.s=NAESA-Selector1 header.b=WkD0Xy4d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798722609; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=Tx2wxH8upbWUv6ToylCvoEKupKenxRjlMK/5leYj2TQ=;
 b=d1dLncOhuYQQnagDilvX8F+c2YRHGpRQVooj5r27NTo5EL5JAN8MxJDzdRwi7M9BkEOLE
 hi+zElc6wH5gMpKItmeoub8161lCx5UxvwZr1w2ENTP2lPsDZRebCkTHH54FggiB3V8vwlS
 0j9ubRG8/miZQdReJpAFOAqtqvPPK1k=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id B94CC3ED88F
	for <ltp@archiver.kernel.org>; Thu, 31 Dec 2026 14:10:09 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 1B8543EDB16
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 11:58:22 +0100 (CET)
Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 2A97160046E
 for <ltp@lists.linux.it>; Thu, 31 Dec 2026 11:58:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=einfochips.com; i=@einfochips.com; l=1579; q=dns/txt;
 s=NAESA-Selector1; t=1798714701; x=1830250701;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=S0Rs1yR0HwsqDUskEWf+Oau0N+KkFL3n5HkkT5e4MC8=;
 b=WkD0Xy4db7g9k3fyRfO9apVRNIGmSeJSX0RVvpNNgsMYbGHixtq16F7l
 QkA1j9GX+xJs5pjPgd+RaiLbNFYkT2M/dtOAZVv/pzZIWUvUz4rdjvOIH
 fHpcuIMHT/A4yjI4m6mC50/f1w6bbLsxJZvKUiMCnzksJiQUV7Ad3rpjE
 htFdIpi4FSuPbjtjkUmNeiKbw0A8x9q0kojBPfH9FM8VtAn1qinUVGqRs
 7uqrKKyoN67o7Q/loeWmjgJfcjz8ED4ek39e0V3pjPADmwdEzqVFDcrur
 zasQYhoEDWX6RE41CHLrqQk9iUdf/pt6J61Mxahmys+0B/yiY1EYOE1qt g==;
X-CSE-ConnectionGUID: 8qEyKXszShiXw0KYvBZyDw==
X-CSE-MsgGUID: yFUDdu5HSHqgB3DrbOW1wQ==
X-IronPort-AV: E=Sophos;i="6.29,138,1794898800"; d="scan'208";a="72788378"
Received: from unknown (HELO eicahmirelay01.einfochips.com) ([10.100.49.50])
 by naesa06out.arrow.com with ESMTP; 31 Dec 2026 03:58:19 -0700
Received: from AHMCPU1888.localdomain ([172.25.5.100]) by
 eicahmirelay01.einfochips.com with Microsoft SMTPSVC(10.0.20348.1); 
 Thu, 31 Dec 2026 16:28:15 +0530
To: ltp@lists.linux.it
Date: Thu, 31 Dec 2026 16:28:15 +0530
Message-Id: <20261231105815.2949013-3-pinkesh.vaghela@einfochips.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231105815.2949013-1-pinkesh.vaghela@einfochips.com>
References: <20261231105815.2949013-1-pinkesh.vaghela@einfochips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginalArrivalTime: 31 Dec 2026 10:58:15.0870 (UTC)
 FILETIME=[D63D7DE0:01DD9915]
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Thu, 31 Dec 2026 14:08:57 +0100
Subject: [LTP] [PATCH 2/2] zram01.sh: Use mkfs.ntfs for ntfs3
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Pinkesh Vaghela via ltp <ltp@lists.linux.it>
Reply-To: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
Cc: Pritesh Patel <pritesh.patel@einfochips.com>,
 Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

zram01.sh gets the list of filesystems from tst_supported_fs, which
since commit 7dc8e9a515ce ("lib: Treat kernel ntfs3 as a separate FS")
includes ntfs3 when the kernel supports it and mkfs.ntfs exists.
zram_makefs() then runs mkfs.$fs, i.e. mkfs.ntfs3, which does not exist:

zram01 5 TINFO: make ntfs3 filesystem on /dev/zram8
/opt/ltp/testcases/bin/zram01.sh: 82: mkfs.ntfs3: not found
zram01 5 TFAIL: Failed to make ntfs3 on /dev/zram8
zram01 5 TBROK: Can't continue with mounting the FS

Map ntfs3 to mkfs.ntfs, as the C library does. The mount step keeps
using "-t ntfs3", so the kernel ntfs3 driver is still tested.

Fixes: 7dc8e9a515ce ("lib: Treat kernel ntfs3 as a separate FS")
Signed-off-by: Pinkesh Vaghela <pinkesh.vaghela@einfochips.com>
---
 testcases/kernel/device-drivers/zram/zram01.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/testcases/kernel/device-drivers/zram/zram01.sh b/testcases/kernel/device-drivers/zram/zram01.sh
index f6dfb6f8a..eaada15e1 100755
--- a/testcases/kernel/device-drivers/zram/zram01.sh
+++ b/testcases/kernel/device-drivers/zram/zram01.sh
@@ -75,11 +75,14 @@ setup()
 zram_makefs()
 {
 	local i=$dev_start
-	local fs
+	local fs mkfs_type
 
 	for fs in $zram_filesystems; do
+		mkfs_type=$fs
+		[ "$fs" = ntfs3 ] && mkfs_type=ntfs
+
 		tst_res TINFO "make $fs filesystem on /dev/zram$i"
-		mkfs.$fs /dev/zram$i > err.log 2>&1
+		mkfs.$mkfs_type /dev/zram$i > err.log 2>&1
 		if [ $? -ne 0 ]; then
 			cat err.log
 			tst_res TFAIL "Failed to make $fs on /dev/zram$i"
-- 
2.34.1


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
