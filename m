Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97904606A333
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 17:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=sWwOFGJ9
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 34B7B3EAB48
	for <ltp@archiver.kernel.org>; Tue, 22 Dec 2026 18:29:23 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 5A28F3EAB33
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:28 +0100 (CET)
Received: from SY2PR01CU004.outbound.protection.outlook.com
 (mail-australiaeastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d40d::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (2048 bits)
 server-digest SHA256) (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 74AFC1A0090B
 for <ltp@lists.linux.it>; Tue, 22 Dec 2026 13:48:27 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VniFLPfc6rE3AGN1qB83mmBki8PzI45ExTpZ/DY+RIseu6HYjcxtCFuLKR4ErrjkNffB7lYSmPBO0x8BIhdaJ/jaqCHpZ5qY5EQIg3D0k5EGnmTMt4/st46UsSUPTwbpQligmqkV7ibi3976wOaKZFxSOZ1ynY9F8i3wWB5WBW2qTr95dQ2ge3OGfkiGFvDDxarL3MB6IMWQocsy3b0H72Hs/tV/iuV94LtHLoRZpw1qzq+1FMDknlg85CNeECea1OIPiHeqrTinVHoGeyLfpUUSTuzLRmTqNzTwFzqLMxJKWqwVolR9KQu2aGjK44oTb8ZrXiKoBwGRx8jfuiUI9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ElBL27QPV4Yg7ETqjQKJyxta2kK9ngtxT3N6JqdRrmU=;
 b=q5VARSo0Nz8ePcnR6YEC9TzLZDJRHwiZepN4hOfVza1q390i7duKwqv7YdILPVoxH9rsGUwr2SEQAcUUrQaVjB+d+09dVGmlvYAjKp930Z/OBybDb1jhqMhaOyJgAYkclORrOkdRp0Agxn54qSZYBIVryt/B7bLw6+epdwKlUazenODjUZWQbEkXcblVo+EHl/YxEZ/V671yJ0QZ0GNtGhz4KMxv7L09IIoPtKZCXPTPgrXBhhYWOo2ldsvhquI3+V4lfa+tFb2WiG0CH10sMsSVsIHnrX9EXiqS3rncp2PfXNsJf/MP7saigT8wKzvc8YELZdZ6pWIrOLMb1KmaFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ElBL27QPV4Yg7ETqjQKJyxta2kK9ngtxT3N6JqdRrmU=;
 b=sWwOFGJ9fg+P6UEZfDdJCNens/xoCbuSoY78FWzofSneX1R9lIKc5LdDogVI71yVuhFYQ9mkJNBlpFD3c6EpMgXzI7arfWZMxEdkPhqKgcXZQglF6UOjE719Dv5/1VnSOQJ+s5a8Ku5z+0AYY8Zt16WZJ+LEecOnKCJQjc0efdCKw+AXVschX0ZNVCC3wIZSeJgxk0n6y336IP5MlMJnR+7cfZv+nyrE1IhE4c3Bpll1ZHnDbo/r+bZBHBbTs0bq54g5jpZw7fz6BcbfaMSnWBTBMHBvSOYPBegxvvb8jkjKULZ31JA5pldDx/7DG/UV1l5Cb+tSoconydnUN7tHwA==
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:296::20)
 by SY0P300MB0310.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:252::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:48:22 +0000
Received: from SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008]) by SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
 ([fe80::f75f:ee88:7121:b008%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:48:22 +0000
From: yang lei <yanglei_fage@hotmail.com>
To: "ltp@lists.linux.it" <ltp@lists.linux.it>
Thread-Topic: [PATCH 0/4] openposix: Ignore stale errno after successful calls
Thread-Index: AQHdkhK6VOlW3IF5Dk+7IDhmYvCXEQ==
Date: Tue, 22 Dec 2026 12:48:21 +0000
Message-ID: <cover.1797942494.git.yanglei_fage@hotmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY8P300MB0966:EE_|SY0P300MB0310:EE_
x-ms-office365-filtering-correlation-id: 586080b0-f151-4680-644e-08df6029dc86
x-ms-exchange-slblob-mailprops: CLk2x5OX5VamqICzye+315pYcDqahkiGbQrgXOyUITAyQOdLeevNKe/bs8XLDhN8LDvb/RcVy0tK/aE6MapgXlzGi22u9jmhPwl87uv5IswH2Hj5Ju1/HcCgVYLXybbXErNeB2aZFh5rWnge1COPGrAAIyWntf2eRlL40KZQ+Kn4Y3qez1v95tXSbCmuOsQbf8P0dodJU+7fYRpx2kSx0cDQgMWtg8z4RIGbfziTzfvgqniguIBKcVf4ZqV1wMRRDSxmA2PTofzTTAxzN+hrplGNChKeAT9AvCHxWhZHUgdDcmdsYxqPOxwo4fLZT0iNzkYUs4IYP/eXcpXsSRqnjjKQg/iGhQTfMnApc8GCTbaeeeYBxVkvXRnN/HgC0vBDgfAJXAgqgiK5sebN9ptk/cuoDPUgn1lLq4+YrfwKjqxNlxvo8aQU3qvOFIrjassl0456a5a+PWO7th9+d1ziykiFu1U1CijruIDQ83uvzC1OGFpsLoL/KjgDZHoSe3LPXNHhNOoxTDxpZekj6OCG8IItg34RISW5i8aSqNS0ekUEndfL83rE+ZJYnOlzJs1j9L+cibc4E+ELerlHAcLcUgqGT3IuqcIX80bpNrp4gcLM7F2jVk0p6hv0pew9mvog3ZhM4cCB5xq9KPRcpg011CJR9GGuOmlBpN41sjExo4PLEvmOJyDHTuYm2NjmquQtiakhJrA0Gr9f2P1vB0BLDQ==
x-microsoft-antispam: BCL:0;
 ARA:14566002|39105399006|4140399003|25010399006|8060799015|8062599012|19110799012|24071999003|31061999003|20031999006|38102599003|24021099003|41001999006|15080799012|25031999004|12121999013|40105399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info: =?us-ascii?Q?zZXk3HWqUiHnKMxqOon0Bm1LxKiBhFxOssNVfoIEO6f5+KH/HX2aWkBpfK4l?=
 =?us-ascii?Q?KejbtK4nvIEZTy2S/I3osOydvtj4lPfeosl+roQHyfCInkixcSEEPfdOJSEv?=
 =?us-ascii?Q?Yvsm4mqRIaOUZMS6z6xOIk4E5GVDXysEcwoLIpyDAPa0MkcwEi1bHJOMK//z?=
 =?us-ascii?Q?lVTJPh22upOUE+V8CfAuzOuHppRc2+66a4sgha3AunRMiOICcduM75xBp7CG?=
 =?us-ascii?Q?o93IOzv+m09Arz9tjHzDXnRDQEWyvI/GIDUUQVcsMs16tPtkdB6QkAyZjJ/i?=
 =?us-ascii?Q?NUWnqbNvKNbXtcW66OeD4zMFu5URi9U+aA+wYvyTGUqQcOIbmIgSNgehRNYq?=
 =?us-ascii?Q?UfiUXmXwLIJ202tw6neUp1rbXsZt+3EBB9w8ZxXKN3j8blsS+1AGJV/kMXtT?=
 =?us-ascii?Q?Jp4jjLSnh8WVRMqJToXVqG2ploUsgKYesfL45X/ACoZneIWme18rYqMhNAvy?=
 =?us-ascii?Q?QKth/wUF5vD1pIBKCiMjwM2qPCeIxTcIPZ6zHyE3u7OHYEH+kyCC9Odz2lfn?=
 =?us-ascii?Q?UdKbRXU2+I9kpf/OqGltjV6NN3/5LRELD+GY2thw7Hdeysqc1K3Rrs+rzax1?=
 =?us-ascii?Q?EWIrqOR5hoRGXhHwO70FBo8DVs996x9UQErQtjzENVP3TBFNSBWt8ycU+/qS?=
 =?us-ascii?Q?88yiAOE3yxnA4oM9AwGR8XmMdfHDyXOb/flSuyNGvdxI/FhL/v4rFqtW4O1R?=
 =?us-ascii?Q?Ck9w+H73gPPq6MOLew6rbfUnZmKdQq9WltQ2WWNO8N6LxFxKcWkHNWJFA6yH?=
 =?us-ascii?Q?1/rz5BNwcED6yfocT0jGdwRDcgqGnA0TUWF0CCNF74XPaJVlGHuHWurpxRUk?=
 =?us-ascii?Q?R0eNe8OvufmRRmA/bI+dQLVZ6bs8rMThTzmmajO7NW5a80DuoNCVSxZN7XIb?=
 =?us-ascii?Q?i+CmDNPKDtpjztd87MMquNpeax0kmwE6zSthEYiKOXOP6nMmLO6P+sbHNvkN?=
 =?us-ascii?Q?p38eOPQq/D2TJTvOyGYZcbOTQ9I1c3XaZkOzDhA8087p4bDK2vSO29s/IgnL?=
 =?us-ascii?Q?xrIB2NipH+qJIx7m7Ze8HfNikIJR7gDQDUQ/LGpbK5SVu0a0mYFP2VRRpyDa?=
 =?us-ascii?Q?dphSeAs1VOqKvTrOKtChFuo9UMQPHOj51NNZm3sYcliuCv64bJ/2C3uAdHD+?=
 =?us-ascii?Q?d0thKBlBx1vY?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?e1AOaj3NeWu/WNBH1uY2asbASBS5/XLDaVwF13Zh4FZagAkEJawMumvUIAYm?=
 =?us-ascii?Q?VlGdU4FAX1gQNplQ8gaQ+D82ARX9Ynl4bpJsVIUppe4tgQ69vq+KItLRPTex?=
 =?us-ascii?Q?5xHdzAzbYm7u6pxHzNEOdLc+GrC31e6dLzrdsJwQd3SFoaUdagbJTYUFX12w?=
 =?us-ascii?Q?NNMHOS7kNQi1azl5PUcv6VtyDif9KutNg3CJlsCloQPg4Uf+BUwiXczrZ9Mk?=
 =?us-ascii?Q?6vQ227Mc4TChaC+ayllxf8C9xxwnebeTQGvKRA5PoJJ1SciTdvm5plL28HrX?=
 =?us-ascii?Q?kkLIiEJFKg6IUx6jvG1U96Gr6n0xXHjrqfHI61Bd8LEEDvR+D7PSV8YDeHIW?=
 =?us-ascii?Q?X/Ua/DB/AI6Y2wQ1NX8N6lGOtCXXHPVkzJtkgyuODtXk7Wzn7jqNWgZOflcZ?=
 =?us-ascii?Q?HiXIe5seR2juEdmrVzH4apZHz1jvxYgVo11UKsMhOsVdoQCPzeKSDOEuV/GR?=
 =?us-ascii?Q?+OV/rpKva65HU2EjFsBYueA/+UkyBG6zp8/yv3153p3Nmqpg7HHp90uLGGsn?=
 =?us-ascii?Q?ZxueFAZmJg1z45yMSj0zS+lVvPo0DSeSVN2kgu3Hfrj8YTpM0fOl9TnJf7Tq?=
 =?us-ascii?Q?wgfIlSd6qiBwsZVmWxFL9o9HhNunpEEpa7AxfdFcACpr0wjZ98y4hIzq14kW?=
 =?us-ascii?Q?XiS6WarGaE0W/ea03szJkd+9a3FuGSqdtWJ4em9659ySWIhAHFgpyQWMrWlb?=
 =?us-ascii?Q?ns9JDtomLUNyA6VHb1Q+0mPKF2rs0vI9zsOrCtKiMyWSPoZeaFMnATxCrUcC?=
 =?us-ascii?Q?D+iCvNu2TizwGqt22IunXM863UyCeA765lilg9OXRNEWFAVxuJELJ/RdeGee?=
 =?us-ascii?Q?MzLXi9uarP1VcorEOMdHqTV9//M2P5lCIMzm5fCCkwWxiTTHKMzbO6iazhWY?=
 =?us-ascii?Q?2G+P6OJo0JNVMIQwgJ52OpVkBQCgTbz6VFXbFHJvjwJb8GKLiEE8hHfzSBbw?=
 =?us-ascii?Q?aHdcM9vAU4vk9jv6vo3EKMx3XkvUlQaNvKQbdHBgv6OjIs1ajS4j9KP5Fq1n?=
 =?us-ascii?Q?cU2cLYCvJSlOQ1e/aQr6zqsCIYPDv20YZ9I0+laWIrXwKPmhFM4pURNYpfI/?=
 =?us-ascii?Q?4pb7pKuCEuKq2CJy4qgyCQweIlazt360lKWwlr7u1jQ+BDAuhPUvqYvYxy9H?=
 =?us-ascii?Q?it3+AW0DnD7DV6VJ4d37ET1eVBJIl66CEPb0ra6ouHp5/rAOCZwql+aYm0uy?=
 =?us-ascii?Q?mo/0Ag4E6KK8IARm1z2ASSCwaQ5whcONU9Mdi1nwNyZvGo0EYsdEgwnVoFDg?=
 =?us-ascii?Q?nKNeQ3bzOJ67/sHewQWwSdU9/ivmtdCtRbq+p0wPyG2RrzP7m9l5F7wjBWi9?=
 =?us-ascii?Q?cYwPDsbrIcZsIDVI5amMvN1fWOu5c52ZEOmE9Fz5zwz3ZPADEDB7M8kdQZP+?=
 =?us-ascii?Q?IlItx2XZ9VZPgzPZFmRxV/Esrz1r?=
Content-ID: <FDE14961D8D5C84595999F4AED5AC5B3@AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0966.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 586080b0-f151-4680-644e-08df6029dc86
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:48:21.9580 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY0P300MB0310
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 18:26:51 +0100
Subject: [LTP] [PATCH 0/4] openposix: Ignore stale errno after successful
 calls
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

A successful call can leave errno set by an earlier operation. On
AArch64 with glibc 2.43, madvise(MADV_HUGEPAGE) sometimes returned
EINVAL during allocation. In one trace, mlock() and munlock() then
both returned zero, but munlock/7-1 reported an unexpected EINVAL.

Use the return values to decide when to inspect errno. The scheduler
tests also check the results of both queries before comparing them
and reject two untouched priority outputs.

I tested the series on fd018119a and the 20260130 release under
AArch64 QEMU. On Linux 6.6 with glibc 2.39 and 2.43, all 16 supported
cases passed with errno seeded to EINVAL or EPERM. I also exercised
permission failures, injected errors and invalid scheduler outputs.

The other two cases query the priority limits for SCHED_SPORADIC.
On NuttX 12.10.0 with sporadic scheduling enabled, both queries
passed with clean and stale errno. The caller remained on SCHED_RR.

Lei Yang (4):
  openposix: Ignore stale errno after successful memory locking calls
  openposix: Check sched_setscheduler() for failure by return value
  openposix: Ignore stale errno when querying priority limits
  openposix: Check scheduler query results before comparing values

 .../conformance/interfaces/mlock/5-1.c        |  4 +--
 .../conformance/interfaces/mlockall/8-1.c     |  4 +--
 .../conformance/interfaces/munlock/7-1.c      |  6 ++---
 .../interfaces/sched_get_priority_max/1-1.c   |  3 +--
 .../interfaces/sched_get_priority_max/1-2.c   |  3 +--
 .../interfaces/sched_get_priority_max/1-3.c   |  3 +--
 .../interfaces/sched_get_priority_max/1-4.c   |  3 +--
 .../interfaces/sched_get_priority_min/1-1.c   |  3 +--
 .../interfaces/sched_get_priority_min/1-2.c   |  3 +--
 .../interfaces/sched_get_priority_min/1-3.c   |  3 +--
 .../interfaces/sched_get_priority_min/1-4.c   |  3 +--
 .../interfaces/sched_getparam/1-1.c           | 20 +++++----------
 .../interfaces/sched_getparam/2-1.c           | 25 +++++++++++++------
 .../interfaces/sched_getparam/3-1.c           | 23 ++++++++---------
 .../interfaces/sched_getscheduler/1-1.c       | 20 ++++++++-------
 .../interfaces/sched_getscheduler/3-1.c       |  7 +-----
 .../interfaces/sched_getscheduler/4-1.c       | 15 +++--------
 .../interfaces/sched_setscheduler/1-1.c       |  2 +-
 18 files changed, 66 insertions(+), 84 deletions(-)


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
