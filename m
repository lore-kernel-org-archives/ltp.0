Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCB7606A33A
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=i1aIvpsE
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 434103EAB48
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:30:23 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 57CA13EAB33
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:41 +0100 (CET)
Received: from SY8PR01CU002.outbound.protection.outlook.com
 (mail-australiaeastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (2048 bits)
 server-digest SHA256) (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 49285600818
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:40 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=prnbawvboEurHT0I1RTZE8O/+/VGH2dSM3EO1F6Pw7utEb9XwMSS3HyQIC+1nn7QpvBVblyk51lH2554FXE7+Ray+8HUeLtjdp3H36upwcBQnv9JXBduRLZEE7afGTVI9ltCh/R4E1kqzptpdVVgHpvnDH5O7y9m9a4CzozFh/6BJbZxGeOdi95093mFiQF+MhNJKnHuTIyFdTd6FzP6qJDRLb/rw6VC5Lae5zAnHmKJ1FqdNp3rcIYZ9pQE2OR96jSaua8eKhhjKksK0n0SHT5UC+I9E/yFpzphkfM+4AlgP71qXGj7Qr+Ej+jCjHIYoFaCA8vY8vMPogLAHxgX/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6BuCsoFkdZ9MYExjUoOWiWMANU8UGpfj/WsT5Rnfwdw=;
 b=AfUqqbWeiN1963VuPTIweAi81ropBlkRXFLlqHgx66lmpOmgksTnwQEIchwXGWu9hm76JIe47Ot9i6+WWKYRUEnGomp73ELW6XUxbqSJcH/CBV8wgrhHZp0mdXIvQboA43rIg6WubyxY5EaNC4zKBBh4WMqwI3wuwYemS0jaGQwUynh3A/+HVSdXuG4K2nvL3z9AX8tF6JFBqwNbYKwCTOISb0+2Vo3eLF21Xgz2oHf0X9cyn0s+wGjw0ztAdpjzg92ZjZjhHwEORy2ztU6IxxeEExDdVH7V5eeIh5Jfo8p5O8MTwzyvBNt/hLVs0rEfWhQgg84SVemD/qTDOluvcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6BuCsoFkdZ9MYExjUoOWiWMANU8UGpfj/WsT5Rnfwdw=;
 b=i1aIvpsEz05m6v/FqUDT1ZMZWhddtk6OWQUIGV04o6mdXo/4gBSsLWpq1XnRJn4wkCIZvRTFw18zxT10AiVo1vY4G0jLnel2kdIMgrxv2SeyKyafi5j9ejrSzZxUhLskNonSMYLTPxkYdAKdHLqxPxSl/YXNWDkSp9A/X9NevwPqUHocC/GgMKoqmz/Tn+fS0Tf01QuqOUB8NaTEPa2dRaXD8LIb9RbWM/TOq4ZXl1KoPMmzAmNQS8HCiA8BkEwi96Z6CorDnZ1P144hwwZFPrAKP1sEOS0i6zSbLMgR3p4VAoFAG6FwGcBT9LuW8L8QdX5QKFsZmofpiopKAGFPoA==
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:296::20)
 by SY8P300MB0134.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:263::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:48:36 +0000
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008]) by SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:48:36 +0000
From: yang lei <yanglei_fage@hotmail.com>
To: "ltp@lists.linux.it" <ltp@lists.linux.it>
Thread-Topic: [PATCH 4/4] openposix: Check scheduler query results before
 comparing values
Thread-Index: AQHdkhLCo8d/lvmLFEaY1SN1Ezs+sw==
Date: Tue, 22 Dec 2026 12:48:36 +0000
Message-ID: <cbbbb7394cc38f16352325c5ff338dfb267dfcae.1797942494.git.yanglei_fage@hotmail.com>
References: <cover.1797942494.git.yanglei_fage@hotmail.com>
In-Reply-To: <cover.1797942494.git.yanglei_fage@hotmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY8P300MB0966:EE_|SY8P300MB0134:EE_
x-ms-office365-filtering-correlation-id: 687b75bd-f2c4-48a6-b124-08df6029e501
x-microsoft-antispam: BCL:0;
 ARA:14566002|19110799012|25031999004|12121999013|15080799012|41001999006|31061999003|8062599012|38102599003|24021099003|51005399006|8060799015|25010399006|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info: =?us-ascii?Q?HaCoXbgfbyZiVpYEwSM1XIgWJ/CpJBCmYS8jEbjR/VeuAlkJaeBhfJxxD4yj?=
 =?us-ascii?Q?iokBkxVD9IRELAQNNRF3W1Jfvz6hydi3J8Qy1u5CWLj06Gz0y5nVl+OGhoFH?=
 =?us-ascii?Q?P6+ERsVKdl7/dsjf8xvSTHlKBt+0A4phZzDeGjs5nqCUnnm8aXX12YcjUuVi?=
 =?us-ascii?Q?/DeO4CNK8AdlAFzxwBWGg81pRt/aNvnkfA+fkxOaqN0yrzxaptVLLvo6ZW+R?=
 =?us-ascii?Q?Q8WYtc0hRuUE40x5ezP/APNZnBx/rP4fcSqDaO13pFBX5KqF1fjA9zYXlNQA?=
 =?us-ascii?Q?niZNNoFZ2srIpj/z4PAPX5zOQAK7UHRt+snegQAOmUBTl/Hynny+BZC7HQvV?=
 =?us-ascii?Q?LcyvlVyP85NzEHVyzyUBy8141iBPtKO1ixzZPliaPAsBoy2jihMDCtVrOOmt?=
 =?us-ascii?Q?OIAE7F6sIPIW7geldCevXpIo62l/lPgAbm27w90UJ6lKMGdOmHd8Lzb8tG1o?=
 =?us-ascii?Q?xydGrDubtrlHQdDDQWI7FbFN0QFKuHkTT1AwX7FogbHL+qHICymzovYgwCkA?=
 =?us-ascii?Q?Pe0UFyR4gK3nFNOFh+82/kXQwueepRFiM8s45ug0sXjYPGKobcKdDw5OdDdF?=
 =?us-ascii?Q?VbKcvyk895wItF4nyE2KUgUUvGcf2mKTtbPYnO2HwOREcB2MI9tsfBArbwEK?=
 =?us-ascii?Q?asoux6KW8EkAFhUYB+jsc7mv8I8utIFrgJ1O+qcLNMr9n+7E4YH68lyeXu11?=
 =?us-ascii?Q?hHClF78fTegPfBVFEeq6vP3JWuIHbfuyAv8Es2Hqx58UbytIethghEQV7FjN?=
 =?us-ascii?Q?+1uC6MyBDGGDrJN1qOyjjDqozUAZSTdUOQFGT7BFCOgp+Cl2gJexuPQf3VyI?=
 =?us-ascii?Q?oVz6WrPgx2yC/UXdpcxrRrUNYzAyr6kuHFa+VJyHMo/hpXNtjok9W5J9nw7s?=
 =?us-ascii?Q?A0c5qDFdh9A27Ich50SMArjbM7I6HujwjiGTdTozec9MBUN97lXseoZxzr9t?=
 =?us-ascii?Q?8J9MK6w0AGbcfKXB3UInGUngK9C6vkQgna7I99ZW3J7+gNj9LjYjoQAtpcF6?=
 =?us-ascii?Q?qRyairEUzOyhttAl5aBVYZHK73r6Ygb3hCRjRwl98Q4doPmhykWQKv3pC2F2?=
 =?us-ascii?Q?71fWRDhk?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?rQjiQ0Dk9uP5lGrck7c7e0I0zTBqCK0calXYCJyv5YfbGqOoPvI8lzXZYLII?=
 =?us-ascii?Q?u1O9iD6scMhaljiRyvHycwwOLYVn8Zq/wKL3x7RMqNhnUzmdhCPKMdYbIOuU?=
 =?us-ascii?Q?1/c+q1C8HC7/E6T7SinKJtd0WLvV5wJ+eYQavmS/4TJnuSfpCdYCoyAIbPSB?=
 =?us-ascii?Q?X7WrIOTrPncDe6unDPAtX08TcU+ZDy0er8K7FbyOeHACRHgUUxeGACuIdUFY?=
 =?us-ascii?Q?ZXg41kUcMRCC6kxv4ud2B/idE6fwQcDFx1PO0VLuXGdLLDJqzXT3NAiLuejJ?=
 =?us-ascii?Q?LFzAzeVYdYjNGSt81ouCjux0uQgSSWSECop7WmM3HUb/FOCn+nBMOXvIsRf+?=
 =?us-ascii?Q?ah2gjXIsuEE2fuqtEnyCUAmZVHvLnLoj+2jAol2hev260obx2TZeyrY1U6Wf?=
 =?us-ascii?Q?7bwRw9E8IgWkb8sIQa06RHvJjySaZiMiiDEBr//zhl+2jAnhE9+0XrMou1WD?=
 =?us-ascii?Q?mPhqSMNjbvuJ1GNmp3vswA9xAf/x7/liMOrkwpNuQwYugIMkdwnr4a7JrHeW?=
 =?us-ascii?Q?NSyf7MvitZXpDA+T2U3CTnaOQvYGaFylQHE0VcOhDgLe1q4ALIos3c2q8ycA?=
 =?us-ascii?Q?fd9ag8z8gqdPZjKvX4NNA2pdJ7JpmlsH7dJLMhEakDBT5syZhCJso4iOakyZ?=
 =?us-ascii?Q?h7SOi1vI+qexd04ZggIume9LBDjfl1NZXpSN/N7a9O5e9UXDwMJSgw/jd6tk?=
 =?us-ascii?Q?zsVktQrqXXh76vhygK8hrPNay46X9wcKDcb1dvrLwb7zUfQel2eeHN1AB3wh?=
 =?us-ascii?Q?tfuG4h/gFg18XW7oivq0B88cah3vpf2nybEB4Vl47DSR5vTnZHQjzeynpIIX?=
 =?us-ascii?Q?c5y84qhI9xUaYhANZRjXT2WEmWnj8oo1SAU2tohjYFs9DywvPAOuzqFeWOeV?=
 =?us-ascii?Q?SVemDeAiyXNyHrVvuN4W2GKDgaOH21SHHRYUfbRj+vmmrnHxgrQoMeABn+a2?=
 =?us-ascii?Q?tzb5DFMW66b8oY+S/pXDBuNglpjmIHZSDfY4EM42Xga+Br/NCZJhKDfhzoJy?=
 =?us-ascii?Q?2N7/Gf6brLqtTYhH100HBFZHhtGZsA3aZfA0CRguBbk+KJEccG7MobaqB2uo?=
 =?us-ascii?Q?DrmafDyfRPn2am/mKMz7uwXTXGq2RZ3vj1d8Pdw+zdRE+cDlqUcX3rBK7gEt?=
 =?us-ascii?Q?sonqFihfIzvSKWA4gU7zlw+9RCDUuRfdN8xOQ3haFtT+HKU4ntk410NY7ta+?=
 =?us-ascii?Q?l9hQ7hWyvEVmurRj61BRvi9waVUSGS4CvJC7e2Fb1oW/IV9zWNKZv8ksiPZ1?=
 =?us-ascii?Q?MI0pCmqa9t2y5FDmvbEzAraj/nd495++MPVvN3bCBVGuayAWe1pJNRA4ivNw?=
 =?us-ascii?Q?ZBaZ97hDDJNVPYqH4ag8auFC8+m/1Tl3z98xZohtkbJaF6pnQD+61bdtVw/k?=
 =?us-ascii?Q?ceUKDLprSWF1qSeDotxlx9S6BSi6?=
Content-ID: <E56EAC06C9A541408522FBB9B82F6434@AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 687b75bd-f2c4-48a6-b124-08df6029e501
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:48:36.1557 (UTC)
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
Subject: [LTP] [PATCH 4/4] openposix: Check scheduler query results before
 comparing values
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

Successful scheduler queries can leave errno unchanged. Check each
return value directly and report unexpected values without using
errno. Reject unchanged priority outputs before comparing them so
two missing results cannot pass.

Signed-off-by: Lei Yang <yanglei_fage@hotmail.com>
---
 .../interfaces/sched_getparam/1-1.c           | 20 +++++----------
 .../interfaces/sched_getparam/2-1.c           | 25 +++++++++++++------
 .../interfaces/sched_getparam/3-1.c           | 23 ++++++++---------
 .../interfaces/sched_getscheduler/1-1.c       | 20 ++++++++-------
 .../interfaces/sched_getscheduler/3-1.c       |  7 +-----
 .../interfaces/sched_getscheduler/4-1.c       | 15 +++--------
 6 files changed, 50 insertions(+), 60 deletions(-)

diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/1-1.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/1-1.c
index c343b9361..8be441193 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/1-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/1-1.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include <unistd.h>
 #include "posixtest.h"
@@ -27,16 +26,9 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_getparam(getpid(), &param);
 
-	if (result == 0 && param.sched_priority != -1 && errno == 0) {
-		printf("Test PASSED\n");
-		return PTS_PASS;
-	}
-
 	if (result != 0) {
-		printf("Return code is not zero.\n");
-		return PTS_FAIL;
-	}
-
-	if (errno != 0) {
-		perror("Unexpected error");
+		if (result == -1)
+			perror("sched_getparam");
+		else
+			printf("sched_getparam returned %d instead of 0.\n", result);
 		return PTS_FAIL;
 	}
@@ -47,5 +39,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	}
 
-	printf("This code should not be executed.\n");
-	return PTS_UNRESOLVED;
+	printf("Test PASSED\n");
+	return PTS_PASS;
 }
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/2-1.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/2-1.c
index e4a774329..53461ac99 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/2-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/2-1.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include <unistd.h>
 #include "posixtest.h"
@@ -23,15 +22,27 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	struct sched_param param0;
 	struct sched_param param1;
-	int result0;
-	int result1;
+	int result;
 
 	param0.sched_priority = -1;
 	param1.sched_priority = -1;
 
-	result0 = sched_getparam(0, &param0);
-	result1 = sched_getparam(getpid(), &param1);
+	result = sched_getparam(0, &param0);
+	if (result == 0)
+		result = sched_getparam(getpid(), &param1);
 
-	if (result0 == result1 &&
-	    param0.sched_priority == param1.sched_priority && errno == 0) {
+	if (result != 0) {
+		if (result == -1)
+			perror("sched_getparam");
+		else
+			printf("sched_getparam returned %d instead of 0.\n", result);
+		return PTS_FAIL;
+	}
+
+	if (param0.sched_priority == -1 || param1.sched_priority == -1) {
+		printf("The 'sched_priority' member did not change.\n");
+		return PTS_FAIL;
+	}
+
+	if (param0.sched_priority == param1.sched_priority) {
 		printf("Test PASSED\n");
 		return PTS_PASS;
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/3-1.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/3-1.c
index 15895d141..e8737e1c1 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/3-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_getparam/3-1.c
@@ -13,5 +13,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include "posixtest.h"
 
@@ -25,20 +24,18 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_getparam(0, &param);
 
-	if (result == 0 && param.sched_priority != -1 && errno == 0) {
-		printf("Test PASSED\n");
-		return PTS_PASS;
-	}
-
-	if (errno != 0) {
-		perror("Unexpected error");
+	if (result != 0) {
+		if (result == -1)
+			perror("sched_getparam");
+		else
+			printf("sched_getparam returned %d instead of 0.\n", result);
 		return PTS_FAIL;
 	}
 
-	if (result != 0) {
-		printf("returned code is not zero.\n");
-		return PTS_FAIL;
+	if (param.sched_priority == -1) {
+		printf("The 'sched_priority' member does not change.\n");
+		return PTS_UNRESOLVED;
 	}
 
-	perror("Unresolved test error");
-	return PTS_UNRESOLVED;
+	printf("Test PASSED\n");
+	return PTS_PASS;
 }
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/1-1.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/1-1.c
index 03f940e85..a8c0f93d8 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/1-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/1-1.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include <unistd.h>
 #include "posixtest.h"
@@ -25,18 +24,21 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 
 	result0 = sched_getscheduler(0);
+	if (result0 == -1) {
+		perror("sched_getscheduler");
+		return PTS_FAIL;
+	}
+
 	result1 = sched_getscheduler(getpid());
+	if (result1 == -1) {
+		perror("sched_getscheduler");
+		return PTS_FAIL;
+	}
 
-	if (result0 == result1 && errno == 0) {
+	if (result0 == result1) {
 		printf("Test PASSED\n");
 		return PTS_PASS;
 	}
 
-	if (result0 != result1) {
-		printf("Different results between pid == 0 "
-		       "and pid == getpid().\n");
-		return PTS_FAIL;
-	}
-
-	perror("Unexpected error");
+	printf("Policies differ for pid 0 and getpid().\n");
 	return PTS_FAIL;
 }
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/3-1.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/3-1.c
index b8dda80e3..260eb52d8 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/3-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/3-1.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include "posixtest.h"
 
@@ -50,9 +49,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 
 	if (result == -1) {
-		printf("Returned code is -1.\n");
-		return PTS_FAIL;
-	}
-	if (errno != 0) {
-		perror("Unexpected error");
+		perror("sched_getscheduler");
 		return PTS_FAIL;
 	}
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/4-1.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/4-1.c
index f824bc9ea..0c1a936e5 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/4-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_getscheduler/4-1.c
@@ -14,5 +14,4 @@
 #include <stdio.h>
 #include <sched.h>
-#include <errno.h>
 #include "posixtest.h"
 
@@ -23,16 +22,10 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 	result = sched_getscheduler(0);
 
-	if (result != -1 && errno == 0) {
-		printf("Test PASSED\n");
-		return PTS_PASS;
-	}
-
-	if (errno != 0) {
-		perror("Unexpected error");
+	if (result == -1) {
+		perror("sched_getscheduler");
 		return PTS_FAIL;
-	} else {
-		perror("Unresolved test error");
-		return PTS_UNRESOLVED;
 	}
 
+	printf("Test PASSED\n");
+	return PTS_PASS;
 }

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
