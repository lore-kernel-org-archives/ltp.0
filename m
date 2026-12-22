Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00245606A334
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=OKCe3zTy
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 8A92F3EC707
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:29:38 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 3C56E3EAB33
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:31 +0100 (CET)
Received: from SY8PR01CU002.outbound.protection.outlook.com
 (mail-australiaeastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (2048 bits)
 server-digest SHA256) (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 85A641400B73
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:30 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RmVXgAOJ3idpw/v81/uQXlYgZoYlrBdxlI+WyY1AQI+4mvoMDT8O3tbzPUJHbBaVciW+bTQ8aCTSogJrKgpMEeOmBPffVE9OMduia1lRf6KyskG8zqb2hRNL+BoPkef+x62vzZ2B1t3G306MxBD5bl803d48JBJtE2x4A1gLf0tek8RVNsP834vpockaGyvmEuQ9j2nryJ4S5fORF8cA+TnHAQyUbT7SGakbBBi5cfYvUokQ6jktsi6nmHgZ2K28/SLFEy0C1gYDDRBpJZOdtkpmkGsY8ok1TWODC2GZNLcgpj/5evou8MQWKA1eIy+I1WiT/e9v6VqgFgQk+gVcWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lszsRXQGZb13tpYeo3N++RM/Qq8mmy96wqDcLiuB6OU=;
 b=M7je9aepswBXr/dT2DkIosArgFE81sTezvB0F18ReQH+qML69NsshWQj7qnsgxm+HI0JCd4DStI+grrVuvXAV36SWj9hZpYgJiTn0EPtw2lNjzI4JEHDqWg8WOfGFRbnEY6NgrJMi04jFb1MntGL0JViXIuuJFp44e5WibL6/YA+ghX0eSY5PPD733q0KZXWnu/1d/i6TOiD6J9PITzmB/fwJ4rhGf4ivP8mpgx6GYbYlF+VFeZKoAp0oaf3bh71jHiIekwGNX6oOiaQezS32sK8sposoSKzUc6uGT0P5EE3GjYJK4eHE8gBwSghTeRzBytJeaMPA046721b/yvU7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lszsRXQGZb13tpYeo3N++RM/Qq8mmy96wqDcLiuB6OU=;
 b=OKCe3zTyHUrlHg3xNLwND7yc1IEgGPCjaRkd46lxO40cPeE8mdS7N4EWPb0hnEwEKj6yixzvVAnX3F8JNPCZNY93/WOcBRsjPYp/NsoYTHtf+gCVrqm0yIbssxHMEERnAGDdfQ99bd1V+J/6losmhsIU4vImwFLKSxFTbsMl8ghqhsxYzjGgo7bqi4fZNJ7Gt5nK2qxOrPSiEyWJcH5kEFzlcG+oZOXZMZKCXQ7ew4o7tu9fbFqtMUVwUfkuh9plR02fHYhQCsoqy2Xfn00Q8qQ2AXUqHu/RuvF/bc7lWlWJVz0wGJHzRpia4RnWRN2XA5/yMbhVagSNINJOza1LGw==
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:296::20)
 by SY8P300MB0134.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:263::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:48:25 +0000
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008]) by SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:48:25 +0000
From: yang lei <yanglei_fage@hotmail.com>
To: "ltp@lists.linux.it" <ltp@lists.linux.it>
Thread-Topic: [PATCH 1/4] openposix: Ignore stale errno after successful
 memory locking calls
Thread-Index: AQHdkhK8JkBBy6UEwU+QfJwxuXFV2A==
Date: Tue, 22 Dec 2026 12:48:25 +0000
Message-ID: <dd5738229e6cab6ea73b0ca694b94cd5f37e12fd.1797942494.git.yanglei_fage@hotmail.com>
References: <cover.1797942494.git.yanglei_fage@hotmail.com>
In-Reply-To: <cover.1797942494.git.yanglei_fage@hotmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY8P300MB0966:EE_|SY8P300MB0134:EE_
x-ms-office365-filtering-correlation-id: 49d362ed-0627-4964-6723-08df6029dea5
x-microsoft-antispam: BCL:0;
 ARA:14566002|19110799012|25031999004|12121999013|15080799012|41001999006|31061999003|8062599012|38102599003|24021099003|51005399006|8060799015|25010399006|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info: =?us-ascii?Q?8LW2urgUzussFh8uQdCEUcjG6MmXDTsL2o7Uk+5sOAyz1ghklYj5Zff9m8kq?=
 =?us-ascii?Q?n4o4Z72+Q5s744bPUcPmkozSqB2vewhzM8tma/9G+9Xgi+6n1egUBDeDASWr?=
 =?us-ascii?Q?gVWbIr7QDsP8QCT1+Ib8M8oShe0XZFBhq7vLG63kpWv2MO0jLEha/auXWg+b?=
 =?us-ascii?Q?Wwti3rhPpP9gfBRXbQfMYD65UL4N+jaTkwszJkyDb14MdcGVjv25ulSrhx+n?=
 =?us-ascii?Q?pIvBfm45yUVd6Jlh9Knrf9NqrfokxpYz2hahA01HGmfaBkFtcxNNzXfXZznv?=
 =?us-ascii?Q?A5YOcmPPKWBHUHKFVhyoiiKS9kSlJ7Ah9O8PAWDyZlu4pgjeMrjeWXmwR2C9?=
 =?us-ascii?Q?G2aVvmas9Nr+8qBbmQz8J5+Fw5haZ/0WWjE3GtO7gB4Cg1phjOmGqATBz2lk?=
 =?us-ascii?Q?8v5KCqv0xugS+jLkI9R7AR4JLf7hbi/ItvpJlUq6QJJAne3mAP6OPA6VoM5g?=
 =?us-ascii?Q?OfYHCGnaN00Z112AHUJYSNce/Kn291Z9q/FYhXJDWypkCEFBTOpalr7HJ8tN?=
 =?us-ascii?Q?wTC/HHWPGQ8VzjTHUGH80p1tHqGA1FV8C5YpoPs1sLessbzPoAJ3go8lbC0t?=
 =?us-ascii?Q?1UAVejhg24UKTqFVxLL/hkKXJKEzbRHPaDIy2iloVuDDVXfilsouozwn6UxI?=
 =?us-ascii?Q?ohHrLqbCF+91KT1Z82c5/UjzRufq52z75HCdABgMYft+9BO/p+DcQsDXTyMF?=
 =?us-ascii?Q?/YZoY1mVIbsKaTweIZSwdJo1k6qwlgMoZHlZSe7qfFTzKiNaP99C9n5DA/iR?=
 =?us-ascii?Q?W0rbbLveH/bC6uLSZxFF/PQoDEBY18iV1JUoRWtGZkbm59D9JuRbby40F0MZ?=
 =?us-ascii?Q?Npi0QXFPe+m7dD+q9VKFFLzPNGDa1YVmOYp5BkQPa48JiyyF23wlJbjKxjRk?=
 =?us-ascii?Q?KKhkyD8KRqAtNkT7zilNN+iLfJBMULVKG41/8ywp72UeHGT1AEHyc3kFKcli?=
 =?us-ascii?Q?fUfPyEsJg4bJAw6IE1cr7pPoSPpTiLaJXuvSa/v4xlcqRISkbwHGTPQ0BZz1?=
 =?us-ascii?Q?qwcse2Q+sZUdNVEA3RmYPystCLcQK0lQ+LoeCIKkxFJ32/7exnWgEKmzD8qg?=
 =?us-ascii?Q?CcR9Vu4P?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?DfgpBMrN/2YgQ0RKjTprHOZuX/CPV4XjMPcCBaBwmzFfgG96QpNuH0SVQnc3?=
 =?us-ascii?Q?ku+YeAHD8uWsQa+JHqCHg+1XZ9NPuMfCJPbocl0yW5FZ3Iv57ciOPlslHAef?=
 =?us-ascii?Q?thfEkUSwdIVxz2LnOzPnXWvvfxvTUECzJJZwAQcC6ZrrVU+v5gf0RRrk0eOz?=
 =?us-ascii?Q?NleBL1WeikC1g7ZUCcTI7sZ0Qpdo5+jV0HA2IgJvZ4/50wDPGT7pYsGfyX8H?=
 =?us-ascii?Q?ro73OFoYUq3oecnPqi3souNxt49dpgSFcULUfbPENZs9sPSXyAnObCMJWA2E?=
 =?us-ascii?Q?oJwhcv7aUiqr5W6rE0kNtMvPd4QBoHHQa44xtuajz13fTWh6VjIm0s9GnN2m?=
 =?us-ascii?Q?m30bIROg9a254LO/O6j7iwAdAAHVzP6EjVZ7U1hkSQFz556tZaZece4Rlznl?=
 =?us-ascii?Q?FLMR+vTBHF2Fl4rUyXyJR+5qZqtDTPNSUjwXQiIVXpuLFyS530DlYAXsvUVd?=
 =?us-ascii?Q?Zw+zr5hQGmAJR6dG7T3vrFy/jOWcCfSKSYA3bTGkCj+dlawUEZOFoj6AhPo6?=
 =?us-ascii?Q?uI1xhSNgc4itahXaMuaUg6rQ8ctDrj9I80U2sAKlHjNO8zUEHICQ+IWsUMjO?=
 =?us-ascii?Q?giudCYmYc4hB6a7q4BVhQ1LcQyQW7FI1RRVnKyGUZBXJIiDJFpITUU7+rWR4?=
 =?us-ascii?Q?XkfnVYX+kLgyWTDbSawlc4184tpXpHO74qZKTTSd9e+7tgBY5S3ylyhm4+L+?=
 =?us-ascii?Q?nMMdyz5GmSI43Kt/HhZiWCC+EqV/yZ5mHWPkOr7+gPetfKcB/bRTkNx10yHZ?=
 =?us-ascii?Q?Idv9y3scArUFHIjAoHwwuhgODQOWmb0VGZix5Pe7KF36MhcJ4SYBldrCEvsL?=
 =?us-ascii?Q?etFfAUu9mE+QKNjgwme0XQW7Q0Ms+xZXuyHfxNBWn96YunJ+tfLqTnAbW2Ze?=
 =?us-ascii?Q?+XLdTPFFXXppOcPg2xPryg/ebPg+Hk8E/v1CnKO902cGsBj2r7KJ561bG9n1?=
 =?us-ascii?Q?HyHUuo9gdNj3FbthhJQADWuDBBcLy1+XFrGTNJ7t6X/qwjkgH6yk83ckQLC2?=
 =?us-ascii?Q?2Vyf9gjaB1MjCJ8smfbbHP2LJUx/CCGuBqkCYbb/vfWVVQtWjQiMhsFPRVTR?=
 =?us-ascii?Q?6nsn9/AcFg/Xvsg5bY3+baXJsCq+Z7j6A3qTOTgAcM259EOzz+0IffGBezAh?=
 =?us-ascii?Q?+6qt5oSxN0c9vQMI87dMNYhW+YhU7Dkj+vkaUWWBVHwyA6KN5pex3ZWY/vIA?=
 =?us-ascii?Q?2g4PNjhlIWsyJFawJYn2L9yF+uw13P9/GX+ehIWg+MUbyyzCpzRUY5LNtjnP?=
 =?us-ascii?Q?+HbOlUwv+pL/PiNe8IJUu1YM3vp6y6QijpFeBZpF17uYMvdPKc9Ln6LJ2IFU?=
 =?us-ascii?Q?8MHJrji6CBkYrySVGcXLMFN1+VPVSNjF51VwdMuzi/9Tt9jxsKLgIr4Hj+dI?=
 =?us-ascii?Q?SdD7b0aZcFEN+yxpOUbBc6GL+Gao?=
Content-ID: <CAD6C4511D1A2A4B95D35625E95E75E6@AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 49d362ed-0627-4964-6723-08df6029dea5
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:48:25.4791 (UTC)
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
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:51 +0100
Subject: [LTP] [PATCH 1/4] openposix: Ignore stale errno after successful
 memory locking calls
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

A successful call can leave errno set by an earlier operation,
such as madvise() during allocation. Check the return value first
so successful memory locking calls do not appear unresolved.

Signed-off-by: Lei Yang <yanglei_fage@hotmail.com>
---
 .../open_posix_testsuite/conformance/interfaces/mlock/5-1.c | 4 ++--
 .../conformance/interfaces/mlockall/8-1.c                   | 4 ++--
 .../conformance/interfaces/munlock/7-1.c                    | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/testcases/open_posix_testsuite/conformance/interfaces/mlock/5-1.c b/testcases/open_posix_testsuite/conformance/interfaces/mlock/5-1.c
index 47f4d25da..6e1cfec06 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/mlock/5-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/mlock/5-1.c
@@ -31,8 +31,8 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 
 	result = mlock(ptr, BUFSIZE);
-	if (result == 0 && errno == 0) {
+	if (result == 0) {
 		printf("Test PASSED\n");
 		return PTS_PASS;
-	} else if (errno == 0) {
+	} else if (result != -1) {
 		printf("mlock did not return a value of zero\n");
 		return PTS_FAIL;
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/mlockall/8-1.c b/testcases/open_posix_testsuite/conformance/interfaces/mlockall/8-1.c
index 539759ccd..77b4bf378 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/mlockall/8-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/mlockall/8-1.c
@@ -21,8 +21,8 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 
 	result = mlockall(MCL_CURRENT);
-	if (result == 0 && errno == 0) {
+	if (result == 0) {
 		printf("Test PASSED\n");
 		return PTS_PASS;
-	} else if (errno == 0) {
+	} else if (result != -1) {
 		printf("mlockall did not return a value of zero\n");
 		return PTS_FAIL;
diff --git a/testcases/open_posix_testsuite/conformance/interfaces/munlock/7-1.c b/testcases/open_posix_testsuite/conformance/interfaces/munlock/7-1.c
index aac8315d9..63f5f96d2 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/munlock/7-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/munlock/7-1.c
@@ -41,9 +41,9 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 
 	result = munlock(ptr, BUFSIZE);
-	if (result == 0 && errno == 0) {
+	if (result == 0) {
 		printf("Test PASSED\n");
 		return PTS_PASS;
-	} else if (errno == 0) {
-		printf("mlock did not return a value of zero\n");
+	} else if (result != -1) {
+		printf("munlock did not return a value of zero\n");
 		return PTS_FAIL;
 	}

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
