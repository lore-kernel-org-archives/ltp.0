Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63781606A31A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=I77JgqtX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BGAC8h1n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797960510; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=dBUpUscxaqW8StqQOmDZnE5O3Nvl49hWjl3WYLq9V58=;
 b=I77JgqtXYuDzvxuMc3e9fWID5Hex1S1I4E0lfGYoQarTAXx7bjp1d4OQabr5mSpdaTUJJ
 QM/ey6vCTXVS1K6G4F07839TUaH/SFUhQWCKNtUUgahq7QBr9xbTTAkQFQb/B3GTkOkyoYT
 41bdeqgFBczf2W5vLwa3bABVH2MKs60=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 003B53E7169
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:28:29 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 73CDB3EAB20
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:41 +0100 (CET)
Received: from mail-dy1-x1348.google.com (mail-dy1-x1348.google.com
 [IPv6:2607:f8b0:4864:20::1348])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 49BC0600716
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:40:41 +0100 (CET)
Received: by mail-dy1-x1348.google.com with SMTP id
 5a478bee46e88-38aae88a7b5so2302398eec.1
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 04:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797943240; x=1798548040; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Bup0iIeC8j82Ye52LXii4F/6MCcC2/7hg0FApEZw3iQ=;
 b=BGAC8h1njHzBNj9IGuHL1WspLA1PSk7uUa/b6nMpji2kdQWFnf+GMyi8ni0cCK6UcT
 q1g0HQOooFJ1dSt660Hh95TiWkZ2yNm6eqJnq48z3Upji0PKoBUOqGv6cDiHGJzHiiG+
 f0ovuplPWDxYMca61IEnbXbEZyUAxg/2yxL3S999lctUixdyhUVLR+T6iiygeFNxKw//
 uazrbtDWGIpqe/1zw7fVZYGfoZOKT6NVuprm/xtmVEevOd77K4PKq+uwNgD/MAmnXvOj
 CeSkzxc0HzQu8TrWxuWfqULc7D1T9m+82vWMCxwnH/cR1hXNhxOtePnLVnwaxfLQQOGD
 dobg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797943240; x=1798548040;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Bup0iIeC8j82Ye52LXii4F/6MCcC2/7hg0FApEZw3iQ=;
 b=I2TZdeaP1kQJldelGqYKFUnOvyKD6S7PZGJeRdEAe2GXxLx4PEDIOVhaAroVOpOaJY
 31znonHSIIoADQjMoq8tJtMLEbskyQIWntfsfimPqCKLmyu6z8Q+1A4MbM4I+vyzkdnK
 BZZUV8GK1n8OdtBkXz34x9fNvLMbW4NCB6Fs2KrzJ0GxVWMFfTVGkbtAFY9UFUDunQI2
 4ifCL6OYA1K8BdWMAmnsLN9tZZmILruUXeTCPtD0jGqTOEbKtMDxSRkEsZmHvEjfGO2H
 MnXmFtxBZBIqjTHU9+VdI0dIZemteHObrpht9ke3Ee1ZWwPoJNPAyOlm7Wt04l/rOVl3
 vQfQ==
X-Gm-Message-State: AB4q+uHqjMfw7EpDAnUtoNegcwttK4ddYKxl45fBQd4W/JtnTYBzsjKp
 oMzCbaP90piowi7in0YfnF37TSVwQidkPzI8b321zPLCFIWFRzNR48BmgrdgoH4XM15i55UwUN3
 K8gb7fBoutD+Snh9Id/5L2xGrrOmhr5AGThaxBiPfMDDOmmXdpMTMYfdhfUPJqcFZeF0eOgoLlX
 1tNKnDMtdPLM+1oHYftxkguhewUwY4Gzf2acxAQXuffPbxQRR0AE1ZX5labw==
X-Received: from dycpw7.prod.google.com ([2002:a05:7300:de47:b0:38a:b636:f79f])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id
 5a478bee46e88-38b2790a7efmr2527380eec.12.1797943239139; 
 Tue, 22 Dec 2026 04:40:39 -0800 (PST)
Date: Tue, 22 Dec 2026 12:40:31 +0000
In-Reply-To: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261222124034.2611080-1-kaleshsingh@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222124034.2611080-6-kaleshsingh@google.com>
To: Linux Test Project <ltp@lists.linux.it>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:17 +0100
Subject: [LTP] [PATCH 5/8] file_attr01: Use tst_kernel_page_size() for E2BIG
 boundary
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Kalesh Singh via ltp <ltp@lists.linux.it>
Reply-To: Kalesh Singh <kaleshsingh@google.com>
Cc: Kelvin Zhang <zhangkelvin@google.com>, Wake Liu <wakel@google.com>,
 Kalesh Singh <kaleshsingh@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

file_getattr() and file_setattr() reject buffer sizes above kernel
PAGE_SIZE with E2BIG, while file_attr01 sets big_usize to
sysconf(_SC_PAGESIZE) + 100. When kernel PAGE_SIZE exceeds
_SC_PAGESIZE, that length passes the E2BIG check and fails with EFAULT
at the guarded file_attr buffer boundary instead.

Compute big_usize as tst_kernel_page_size() + 100 so the oversized
test case always triggers E2BIG.

Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
 testcases/kernel/syscalls/file_attr/file_attr01.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/testcases/kernel/syscalls/file_attr/file_attr01.c b/testcases/kernel/syscalls/file_attr/file_attr01.c
index 2e6c07d07..4f302f275 100644
--- a/testcases/kernel/syscalls/file_attr/file_attr01.c
+++ b/testcases/kernel/syscalls/file_attr/file_attr01.c
@@ -149,7 +149,7 @@ static void setup(void)
 
 	valid_usize = FILE_ATTR_SIZE_LATEST;
 	small_usize = FILE_ATTR_SIZE_VER0 - 1;
-	big_usize = SAFE_SYSCONF(_SC_PAGESIZE) + 100;
+	big_usize = tst_kernel_page_size() + 100;
 
 	if (!strcmp(tst_device->fs_type, "tmpfs")) {
 		const char *const kconfig[] = {"CONFIG_TMPFS_XATTR=y", NULL};
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
