Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A61606A334
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=LH3p1PdH
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id AA2113EC6F5
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:29:53 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id ADC243EAB35
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:34 +0100 (CET)
Received: from SY8PR01CU002.outbound.protection.outlook.com
 (mail-australiaeastazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (2048 bits)
 server-digest SHA256) (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 1372F600831
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:34 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r4Yit+EK7ArTLHcZVfgVfKf5z2w+Asc2YKOWpIUiV2xKeglwM9Ceuur/Ou48hH3Zz5K9LiKdd42fkWHi/+Om7hXj3H4CFztKSuLK8K+xQkXoXTpdX80yoY8itNcbkBPkFsnKglsCfWmNCSXD+RB1Lzhvddf6A4AGxI/JSW3MO/OchaSVbnwOCSQQSfklt1jt/fbLPGkBszsvyUJjFvBXzF1WwMg45UdRLWEGr/JtYnQPOi8RXdDxGPlN6opXGhWR8E7FXhSbqJ5lvyN7bWdk0yvdGSH3V2WGmVIy+MORjDf3x/7Aju51H8Hr+5aMp5FWGi3F8vkrSQPrcaU4mGpi5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NtBxp85KVYofNGTHH5spyFTbDOrS+jp4yO12hxZkIWM=;
 b=xXyJKYX7zaM1xeW+mijPU4ltJOaABa2KN0QJOqrUikLUS+QDm3yxOj3ruoLn1rI2YhLoV+npP3zrf0CNz/f1g0qJC4FKAYr5cOwEZx4Z6c6BL5Jrtx5B955R6o862K3c9lohGtos+b4SZ8w7AcWtzuNK1vsWN3f8XGTVUu8yNLwr9rf+FqOXdneYJTgySktYJMcBBhNaGksFKHgtAsV+mY7OgBK1ZdgqRqc/qy8pGpqJyVaLLdVMPP6Hj0kdaEWZul7uOPnBcoefZppHZHiz73EKoQFUqSBNmyEX+PioahHGXn7Z+Y4uWJAWAII/PdsD8tk5DJPM331xSVlxDpg2Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NtBxp85KVYofNGTHH5spyFTbDOrS+jp4yO12hxZkIWM=;
 b=LH3p1PdHESvVmtJ0SWQLioMYppEsJuooAUiEYoKBrPkgXpTxTEEY+Rq+UBEZo5XO4wpGkYKU6oGYM9AfVSkz1JLYO9AayN4JiItS+LAClBBbi2YFFDUJtDPfEr0vek5YAw35oKtjHtZfIuHJDVocyvEvi5agMzWGgny/w8mvgTDBnUI8dWhFAes/EwbyYEj3PQxRjlbK41+wgAyunYm2Gz1hChETvD6A/gDSeHS1DoOGA2pxUTtKkG7djFDazAcyhf/U7nkkqMuADzd3sXdMAkpvj7xARySmWQsqcySPnmI561izdgpbz7HJKRRNJzj3ravVjZ7u7IhaB2HChRZyDw==
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:296::20)
 by SY8P300MB0134.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:263::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:48:29 +0000
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008]) by SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:48:29 +0000
From: yang lei <yanglei_fage@hotmail.com>
To: "ltp@lists.linux.it" <ltp@lists.linux.it>
Thread-Topic: [PATCH 2/4] openposix: Check sched_setscheduler() for failure by
 return value
Thread-Index: AQHdkhK+iKFRUMmIx0GzKklzVF/ZWg==
Date: Tue, 22 Dec 2026 12:48:28 +0000
Message-ID: <d6ffcecfdc36499a6072cdf01fcef4282140154d.1797942494.git.yanglei_fage@hotmail.com>
References: <cover.1797942494.git.yanglei_fage@hotmail.com>
In-Reply-To: <cover.1797942494.git.yanglei_fage@hotmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY8P300MB0966:EE_|SY8P300MB0134:EE_
x-ms-office365-filtering-correlation-id: 1721cd2d-f9c7-42d8-7e60-08df6029e0be
x-microsoft-antispam: BCL:0;
 ARA:14566002|19110799012|25031999004|12121999013|15080799012|31061999003|8062599012|38102599003|24021099003|51005399006|8060799015|25010399006|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info: =?us-ascii?Q?x9I5l9pleDdObMZSSyiIu2tzFb8cp8szvKpo4koiFt2R4kSMdZ1jW6ym6clJ?=
 =?us-ascii?Q?kq7rIMlCBY2Tbti8WZuNuvA7kvA4BIUQaDViWXZLssxrlFSi9N87cm7g9X4J?=
 =?us-ascii?Q?qkO1PF3QWO5mIfDw8x4qAAVlyrzHdazUpk2RGfXD3Pq+W6qhHPlDVkgSHwhF?=
 =?us-ascii?Q?TItWn+sIMt+8HwD971WjcLMUv2GalDHawak2RI7rzwcVhPE28lmjvNX9ry+k?=
 =?us-ascii?Q?0uDT6ONQG8Zl3ZrldXEXbBM7C9frBGn0iVjUIBBv8JvAAx54ARQHgYC8vy3R?=
 =?us-ascii?Q?7j9G8KHsLx17V1QlviGMzn2oLuBezlOTnlTYZuLQ5ECVxLEzv7xkv5XoGjG7?=
 =?us-ascii?Q?5Oh7ySd4IFxA9NmiV4WQaBjPy2bBkE5YHFYhO/GzzV/ZduWfhB7cZHZd4LkI?=
 =?us-ascii?Q?j4F00ToU3fEg/gr33jnuIBBKbmjq5bfRbwcTykk+V5dvEI0w2fe3kzazPbMQ?=
 =?us-ascii?Q?cM/4YLV8dRf3wI2JqePvyaPmGsxJlagSegCAnvwddlDiVXDTCEEFnnIH0I/k?=
 =?us-ascii?Q?bvt1NCYPLZSre5U2tKyt1wxNRr9k1MFadop3y8rzxy6yKhQgxlCd+QXf7f4F?=
 =?us-ascii?Q?w20PjFylTuPZY337livlMgPPHZLOAhopiVLAbZpC5HcKhHjlWqX/wOVI8T08?=
 =?us-ascii?Q?o+vArqYtvUEDs7EfUpDpYlvspdvyJz+SrSu8u0GR1j0rUc4L3GDzYeTAY0t8?=
 =?us-ascii?Q?k4c2bJ8lME4gYwybFt6ZiwQM2/ILHYhei22xp+zOMcemV36MZ/uW4w0SumGy?=
 =?us-ascii?Q?4Pz5GJe4Xaee01cPvNP0gPmD4X9yj2GA9dv8eq9/m/jyKMWoJR6sq955WEVn?=
 =?us-ascii?Q?c60cLRyccJhhmYDNIvLoc8ssZoONIKxemC/OMfttzxF8+W5Adhm2pwH/Nm6h?=
 =?us-ascii?Q?y0RXT4Wih8eVbhOv1qlYy0hQxLltMNLlw9GcQd0xbQxNY0pu6nkMor0B62Ni?=
 =?us-ascii?Q?fVQd6jqj65/KL6T+WuOeFUdRNa2nQWBf0A0R4iQcNAiENnreqRY9HX1FHYc4?=
 =?us-ascii?Q?0IrLa+Ez0VC3NYbSp60/kUEMdIGlB7a9yrqL/2h1M7Lzazs=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vpsydg/gcttfnPH4O5X94bFRIPb1Ks68P/wfIul9n3ZqnU73Ab6bPnnxfKam?=
 =?us-ascii?Q?Hh5QQYySBkb4XmDAjmVt1jGLqnmi7WSnxxEkfnHShm7WpOeVovOsPY2b5k4k?=
 =?us-ascii?Q?UDlTXpjVl2PjCbARfNumzad3Q20UdsCDApCG30dytxDkALhJ37sHqKPIHSxO?=
 =?us-ascii?Q?iz0Q8VTmhtCJq+1VALjPD/HK7l2/KsexdXoAZSzGCBLcVjSxbsBOybI6dRGw?=
 =?us-ascii?Q?4GtlL5QsKaL8BLTSjorc7v2d7kjeI3OCAD2eYPveFi6VDfvTocH0f4gXC8GE?=
 =?us-ascii?Q?1KhR/KpUysQmehE7Nn84jMUeWtxKtf0xwmuQshib+6AjbcRxA4umesLs2Xy7?=
 =?us-ascii?Q?D6C8wJ6b4INM7Bp/RC1+s05KlSGXIFXrc0mOa4okoBs6wv+f/DO97MoxlXOz?=
 =?us-ascii?Q?M8S7g6772xA9rpzBvvrB79tf55PK7zlhyFrKA//SYv2x1b+6TJ9ZSQWksJYF?=
 =?us-ascii?Q?pj2OoArcu6VFD3tSt32Nd9lgrE8/OyD/SciVo7JwAkd+Vlwzy0h8u9S2Vttt?=
 =?us-ascii?Q?mYzrd+wDElhgq4zuUJMK/HzQsJ0mUmCdFp4nLmzuFejCOByakxLeDugQEMo5?=
 =?us-ascii?Q?IECIv2KHsUBX81N8g43vOui9hOIq4S6TMKjUQ+CD5aluWOIjRnrxvBoloLag?=
 =?us-ascii?Q?79y52RJaQFh5TlyNZA7ZZp4V+Qtipp/j/rYGwX17KhIGq3Lcsl8XR5qZvYdJ?=
 =?us-ascii?Q?s1PWNAgBQaIxC1i3HfWHiq1/pBXYiEzBe3jySOcFHMvno5BjylbpaTf4Y+SS?=
 =?us-ascii?Q?KGR0bEl2kV4EfTj2b8XQsgAh82GXMoSCNOKyuq+DpvPUmMySKr4ggz1wCD3h?=
 =?us-ascii?Q?ckAemuFU3/EHnFy0AqJebw3z1xpPx36CeurwfYwRX3tDvR8FNMmnDBopOJxL?=
 =?us-ascii?Q?hJODwy8smw1yQwLD0cVQdRGrNppeUx7GpztXlOxPMD43aFyBatZtlFDt8Mq5?=
 =?us-ascii?Q?QZaQ53zSGQoIqdcKJqSOp1SrDBUWy0eJNb2qcbHvCyYEz4VYrV7hCb/s5HYk?=
 =?us-ascii?Q?Mo8W9/qbpbLIcA63m6ULikTPQnproZjJqlC5M8arPdTN3FE2N5FC+IDZMY6f?=
 =?us-ascii?Q?hrYzkJLM7eg5Knn73Mz8e/WRvupR7vNNMxyzT+T6ZSL44uLyk2WXDjRgrNJD?=
 =?us-ascii?Q?VX0KcJY6WSNUfGW3GPyzC5YOwQPnAEvg/TNTq5amMnEyenrsGeKZ9ofdOzsV?=
 =?us-ascii?Q?/CDVHrPV8ruQ41tSA2WMXtwr89KmW7lv2I3F0whRDoF+SO1IoGf3GulL6NL+?=
 =?us-ascii?Q?RIssn2ld6aBYIM2umoNlvQPQVj39OffACp7RNHRvPDLG/Nygk7xztnFZPDr6?=
 =?us-ascii?Q?sHTdW3gToiMSgVAGsWv+0hQZ/T6e/8v8AgnW+vosLvwLlk2enDyhro/eKtkr?=
 =?us-ascii?Q?+AsSZkV8VbJXpX13puAssMf2vgDS?=
Content-ID: <E02E94B65D01E24FA89DAEFBAEBB1C78@AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 1721cd2d-f9c7-42d8-7e60-08df6029e0be
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:48:28.9606 (UTC)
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
Subject: [LTP] [PATCH 2/4] openposix: Check sched_setscheduler() for failure
 by return value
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

A previous call can leave errno set even when sched_setscheduler()
succeeds. Check for -1 before reading errno so the test still
verifies the resulting policy and priority.

Signed-off-by: Lei Yang <yanglei_fage@hotmail.com>
---
 .../conformance/interfaces/sched_setscheduler/1-1.c             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/testcases/open_posix_testsuite/conformance/interfaces/sched_setscheduler/1-1.c b/testcases/open_posix_testsuite/conformance/interfaces/sched_setscheduler/1-1.c
index 5c5400da5..18bbbbe4a 100644
--- a/testcases/open_posix_testsuite/conformance/interfaces/sched_setscheduler/1-1.c
+++ b/testcases/open_posix_testsuite/conformance/interfaces/sched_setscheduler/1-1.c
@@ -59,5 +59,5 @@ int test_main(int argc PTS_ATTRIBUTE_UNUSED, char **argv PTS_ATTRIBUTE_UNUSED)
 		tmp = sched_setscheduler(getpid(), policy, &param);
 
-		if (tmp == -1 || errno != 0) {
+		if (tmp == -1) {
 			if (errno == EPERM) {
 				printf

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
