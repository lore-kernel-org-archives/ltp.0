Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66D8606A338
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=fROisdW9
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 3410B3EC6F4
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:30:09 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id D904E3EAB39
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:35 +0100 (CET)
Received: from SY8PR01CU002.outbound.protection.outlook.com
 (mail-australiaeastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (2048 bits)
 server-digest SHA256) (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id D197D600832
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:34 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s+JsljiV9rfLllgN5JIzO19rAq6dbEUaIRbR4Bfb3vk70ZSUBx1L1HwmahMRNAJVhX/5948B6FIYFp1mVKJpzn5g2jRu0Tw8EfKzjrLgpJOIafPk3sa9brCwhFucdwpv3Xx0/dm+MKJcUg06/F7IudJInMn6v3F04adyR09escsVp06RIJZ7XTYxeGER7OI5CY6MD3ZU3g30aYwFTfr+NIyMFKWk43gsLVKLCd3uIVbsSTuVGvnSi6YXM163TjskDVGK89X0psawYpRLPXYV+/NDaPJZa3DoIJGpf+SZuNmX1lrnSfRLxgDSnYv+QD/Vd3iYNtaz+o+md8NL7hXCiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMV9dXcZlg2j9COnVr0tQh3QKaBSBwm9nqoKNpUslb8=;
 b=K+QNecLhBzeZzy5s2L5HDAXJHKsq76nfs39xWZxOXKJtyvLfnN3vL99O6mjHarEtcqvHnHK3gvhMrhdFEauWb8t6lzOrHUd1AIedga93UcuUIhZ/WOSJ/gf50nhr4SDmskjwn3xOBDbXRVyEHdAbgO4xSt9Hvaq8u5wr9YqHiNjLn7dlStBgQJrrnMPwK8h4imAACkSK7vdRUSMp64Dv3tTDy1kq+xzm7Qn0LRc6gX/bDaW/sioSyhR0xjW7VyS5C/SvgJFufW1K8pL4A7/bERRARlBclwfDXF2qCLTYVwTOV+NgZNqIkxoiKsrwmeBO7U2Oi99xrfThuJEFPuUkRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QMV9dXcZlg2j9COnVr0tQh3QKaBSBwm9nqoKNpUslb8=;
 b=fROisdW9ackQ0mQJkbp3E2pB9AtTT9WKMODAUkioBUplxUw6RuJgWFLnsyUNcaXW5ZYwM7ZxWkwDuYLtLI6dIpyRue1IsrBsk0SAt/fbcYUyLhUlIUsmDctz/bZvfyACHbvPeA6il0ury0aJWwPcZkBo5AQKeRNKlew76LqNtOu6GLAqaZ2V3vZPnycnOWWxeebFEig8r+yDcf0BQQXiXEii/KYVskXGSvGu4Hez/a5N+mGt/55AIcn8r31HTIE+4QaIFk/MV+fItZlQyyKZH7kgGSv0KqngaUJRIZYHKh0kRJovM/HsNvEh4TnBdgLuX33U7WHfVZSzr0y0mq9isg==
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:296::20)
 by SY8P300MB0134.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:263::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:48:32 +0000
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008]) by SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:48:32 +0000
From: yang lei <yanglei_fage@hotmail.com>
To: "ltp@lists.linux.it" <ltp@lists.linux.it>
Thread-Topic: [PATCH 3/4] openposix: Ignore stale errno when querying priority
 limits
Thread-Index: AQHdkhLA5cbTUf97CUuqiwFQ5Rb6qA==
Date: Tue, 22 Dec 2026 12:48:32 +0000
Message-ID: <78123f0cea55342760c5b9d675d529eca4cb8253.1797942494.git.yanglei_fage@hotmail.com>
References: <cover.1797942494.git.yanglei_fage@hotmail.com>
In-Reply-To: <cover.1797942494.git.yanglei_fage@hotmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY8P300MB0966:EE_|SY8P300MB0134:EE_
x-ms-office365-filtering-correlation-id: 1b49ab2c-a9c8-4a7b-759e-08df6029e2c9
x-microsoft-antispam: BCL:0;
 ARA:14566002|19110799012|25031999004|15080799012|31061999003|8062599012|38102599003|24021099003|51005399006|8060799015|25010399006|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info: =?us-ascii?Q?ZgLOCWejz2TjBxLEB3WsW0JJXfn6UEpRYfTJO56ALgy8eJFqSsKWjqEB3b6l?=
 =?us-ascii?Q?EKDqb3XSYVsjcPT1NzVv4cl4VHxoXXnHiMH9i/B/cSK+dfsiEx8N2AQYfpWl?=
 =?us-ascii?Q?pPlrVYIEeqQ0cMCpIGm1rFLtg+OkALCVXcU/nibbQsS8iTdHX3tUyIfdRRle?=
 =?us-ascii?Q?Xng9TQqBYBsqn8X+/r2xAHS690pbdgk7V22b1HbMIfx9CDP26nNqaVTiyG69?=
 =?us-ascii?Q?AWvJATcBJEEjko2Rl6nLJcNr89tuyIMPPKJKF3m1oGJpD9h/zhHhYKE8gmBt?=
 =?us-ascii?Q?M7PdTwx4ychELw34fuxGppOyo3p9xbpsCSS/oY+pNVh3KkA5bcbTzjNT1xDO?=
 =?us-ascii?Q?FQfP9rT2+kgzsyTXupWbxP2IpEH6iuuZdlbQr01CFFMKucwz79osJdY076qN?=
 =?us-ascii?Q?As87wQFqpra/azeO57quXcqU8Z4UfbWZvPkDZRrD+ezC3g77K4HtF5AU1r/y?=
 =?us-ascii?Q?PDf/RIPF5n8eUzPDwrn3LIRQpqY7LzDfctEcfHjDabU1xSRmyDVXDoIrg5Y1?=
 =?us-ascii?Q?dwBNlzCFyUw2FXhQxdxYm1uoBRrdFNyHRi3rE6+1p+atQ/C/cyjCC6yEuS0Y?=
 =?us-ascii?Q?octqBNuKTl+cczXtiGF1tGnrf8TCrthK+WOPnBFA4Vlk2Y1VoaNMk/aR7F2T?=
 =?us-ascii?Q?UdXhS8Ek063kjpUd2K9XbNxBSY1cc1RteVPTFicVPDHN9OPbcIlBj4yjA0rD?=
 =?us-ascii?Q?qElcgxxGOMxQacUG649zAv/40B125Ahurl5+coVw3FDCUqs7ia8epEBYZhTC?=
 =?us-ascii?Q?2gSPq8xoP/+RZkwsofZ5H1pihJAETctlbb8T7holruawC+TFHrN/TxxC59P6?=
 =?us-ascii?Q?s3TY12qhj/ky9U6QEvtlXTqvzfS8KYkQ2d79Nmah+ktgEjsNHw9QVSgD2uDA?=
 =?us-ascii?Q?V/nuBys3sAhhZY7PBevOlNCGg712jAcapgrQlMtoJIttcgDUBUQbNHsIX/TA?=
 =?us-ascii?Q?ITT5nPJYi0YqLnmX5Ndy6NOpVBbL1YsWWkKXF7XOs9VggpQFe2QHk//V3ae7?=
 =?us-ascii?Q?MdP8?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?l2NZc9fIipdIOq54pjbXteC1WMOiYWdHjgDKwq9cIJej5zPUTHLF9UOtpT1R?=
 =?us-ascii?Q?JO5fkAf0Pm6QDiRyIcpO/1ZojSPVcM62xYlOU271sERrtM3jW7nSs/HuP5nk?=
 =?us-ascii?Q?FHbgqm+9Ol2ym1NSysCVMR+umF/SLzVxnzSjFKR25wjPE0x2270aShHcOhnW?=
 =?us-ascii?Q?cjg+SqCTCKx/DV8oYhedPbY+1SFqgCkw1SqiK0t5s3dPQoBPB9HNv1XzElKI?=
 =?us-ascii?Q?SiNy7zggT7rHt5zuLxLkRJy+nEik7FJHGJZdvSKYotiBtqi6k4lmVHNMjqlw?=
 =?us-ascii?Q?C88S2EAaWJm3veUGLKSq5KItUaiOIy7g3ZZ+SqQCWXcKZiVfkuzhfZ3o5s9j?=
 =?us-ascii?Q?XSsk4/ohGmWkVMe/JsJXbbyD6KiFXkHrDZPKzH07MxdqUHOq/A8mMXa+QmOo?=
 =?us-ascii?Q?zwZJtcsG53VLm1hxcq9xs5tdKeVEz71o9S4jQak2AjKzUh5LHkmuHTllCaop?=
 =?us-ascii?Q?0oRNqnHR4gkYDbQWqMvvcQ+EfNpa0IuZw2wTBRxYfgb9v2EsHHIiKKawOFK4?=
 =?us-ascii?Q?O0itsiexQKliAGQavqzdUfEvHge/oWQbzgTWNGXcow6ZYIk9Enrmpbp/jGs2?=
 =?us-ascii?Q?OZSQ6gh+weWKm2RKYWu+bgxZIbjb1jtYyGIClLLTEbg6sBA48CZdO/E8zaLB?=
 =?us-ascii?Q?1KJIcMj/maiicAawVdMbuT1p6KLj9xobKmuSvbutziKsfD4NldJbu2iBu6F7?=
 =?us-ascii?Q?+Z+5/cZ2yzz63i5TjGf1cBLx86NoR4tPaaIOcKnSeehEqAZVqpel12qWER0u?=
 =?us-ascii?Q?Fpu8FffQxxKuoD/YtpF4iHNMbtHeD7tGkxUuU9qk0TmB/VU0iziqw5XtwEmV?=
 =?us-ascii?Q?GjpOzkpRE8VH0dtRySemxMfTCeAX7zqpOpXfBUzuqY7Q1ECGV70gvTTaq1b0?=
 =?us-ascii?Q?u6YZhoAu59d+MQQXIAkon3DIfgypE+p+SUFBW5s8dZ9yixPxBLrzwzkXE3Jj?=
 =?us-ascii?Q?sTABo3tpmBOb2l8osHa0oc8jd0dK6833QfPy7jDm/oaZSA+DD1LohE8hXRbz?=
 =?us-ascii?Q?ioVBB5jWST4W6jX12xRkjGYQZtBUPobHvP9xep6A4gRBecjuo75ZqCgbnWGi?=
 =?us-ascii?Q?ww3lrfIqbMXO8p8muDOLhvd9v0Wi3+FOKAPDGnBNnA701PtjgkHz+tTPZ8ml?=
 =?us-ascii?Q?518+HN6KcWd3qS3rvIEy+CgLircdxYAS315W83cFV3nfwPpaO4KhAep+hZJs?=
 =?us-ascii?Q?a+xXlv4pCR5okWVSFFhxvfvkgQbuTlOIgaUgpVyrD/A9RVIFI4FKPlwKTQUq?=
 =?us-ascii?Q?miydAglR7HtUzJq5CB6ariP4yeoDmr3ZK1GR+6HzntCvRAtpkeVvexn0dPm8?=
 =?us-ascii?Q?qSwcZMOa4wHH7PcboMIiRBjgVBj/N/A5CsZu/S044eS2Y0KKMPuWfeFR2l8J?=
 =?us-ascii?Q?VmtOVfT/PdiNYWWWsNrtMFsMI6+S?=
Content-ID: <FAAB9CAC9AFE5F43B91212933157B4B7@AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b49ab2c-a9c8-4a7b-759e-08df6029e2c9
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:48:32.4573 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0134
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:51 +0100
Subject: [LTP] [PATCH 3/4] openposix: Ignore stale errno when querying
 priority limits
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

Both priority limit functions report failure by returning -1.
Use that result to avoid rejecting valid minimum and maximum
priorities when an earlier call set errno.

Signed-off-by: Lei Yang <yanglei_fage@hotmail.com>
---
 .../conformance/interfaces/sched_get_priority_max/1-1.c        | 3 +--
 .../conformance/interfaces/sched_get_priority_max/1-2.c        | 3 +--
 .../conformance/interfaces/sched_get_priority_max/1-3.c        | 3 +--
 .../conformance/interfaces/sched_get_priority_max/1-4.c        | 3 +--
 .../conformance/interfaces/sched_get_priority_min/1-1.c        | 3 +--
 .../conformance/interfaces/sched_get_priority_min/1-2.c        | 3 +--
 .../conformance/interfaces/sched_get_priority_min/1-3.c        | 3 +--
 .../conformance/interfaces/sched_get_priority_min/1-4.c        | 3 +--
 8 files changed, 8 insertions(+), 16 deletions(-)

diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-1.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-1.c
index b09ec4e2a..cd9417249 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-1.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include "posixtest.h"
 
@@ -23,5 +22,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_get_priority_max(SCHED_RR);
 
-	if (result != -1 && errno == 0) {
+	if (result != -1) {
 		printf("The maximum priority for policy SCHED_RR is %i.\n",
 		       result);
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-2.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-2.c
index b1a7c6bd9..b1f146403 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-2.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-2.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include "posixtest.h"
 
@@ -23,5 +22,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_get_priority_max(SCHED_FIFO);
 
-	if (result != -1 && errno == 0) {
+	if (result != -1) {
 		printf("The maximum priority for policy SCHED_FIFO is %i.\n",
 		       result);
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-3.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-3.c
index 7acf9b071..f78274f4b 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-3.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-3.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include <unistd.h>
 #include "posixtest.h"
@@ -26,5 +25,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_get_priority_max(SCHED_SPORADIC);
 
-	if (result != -1 && errno == 0) {
+	if (result != -1) {
 		printf
 		    ("The maximum priority for policy SCHED_SPORADIC is %i.\n",
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-4.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-4.c
index 8b94a9215..e41bba155 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-4.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_max/1-4.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include "posixtest.h"
 
@@ -23,5 +22,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_get_priority_max(SCHED_OTHER);
 
-	if (result != -1 && errno == 0) {
+	if (result != -1) {
 		printf("The maximum priority for policy SCHED_OTHER is %i.\n",
 		       result);
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-1.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-1.c
index 43814793d..331145845 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-1.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include "posixtest.h"
 
@@ -23,5 +22,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_get_priority_min(SCHED_RR);
 
-	if (result != -1 && errno == 0) {
+	if (result != -1) {
 		printf("The minimum priority for policy SCHED_RR is %i.\n",
 		       result);
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-2.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-2.c
index bdc95297a..703d65007 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-2.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-2.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include "posixtest.h"
 
@@ -23,5 +22,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_get_priority_min(SCHED_FIFO);
 
-	if (result != -1 && errno == 0) {
+	if (result != -1) {
 		printf("The minimum priority for policy SCHED_FIFO is %i.\n",
 		       result);
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-3.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-3.c
index d33cba9f6..637726f5e 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-3.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-3.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include <unistd.h>
 #include "posixtest.h"
@@ -26,5 +25,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_get_priority_min(SCHED_SPORADIC);
 
-	if (result != -1 && errno == 0) {
+	if (result != -1) {
 		printf
 		    ("The minimum priority for policy SCHED_SPORADIC is %i.\n",
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-4.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-4.c
index 51fa309b1..2524576cd 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-4.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_get_priority_min/1-4.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include "posixtest.h"
 
@@ -23,5 +22,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_get_priority_min(SCHED_OTHER);
 
-	if (result != -1 && errno == 0) {
+	if (result != -1) {
 		printf("The minimum priority for policy SCHED_OTHER is %i.\n",
 		       result);

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
