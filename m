Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FB0606A31C
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 08:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DxUtmgfk
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id BB9C53E759C
	for <ltp@archiver.kernel.org>; Mon, 30 Nov 2026 09:07:00 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 3092C3CE1E7
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 09:06:44 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id 18B4610008E0
 for <ltp@lists.linux.it>; Mon, 30 Nov 2026 09:06:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796026003; x=1827562003;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:mime-version: content-transfer-encoding;
 bh=/pgq07s6Xqh2t48q99GFMvejN2QgrgTzmjuYMDIF43g=;
 b=DxUtmgfkfl1lHYKiXikrSk/ExfIFyLiOlV62LiHjt+FWFazgqz0AJOFb
 uswkdM2jIkYxpSJoif9tqXriK2Z/i8yMIYC4Xb+jFcEBXx8Jkv2+MIxXj
 3tMNoK3pg8JzqvLeMdh7LGGFEXi1ITFhTaF2ICTx5AbuMAg1r2Nd7NQiZ
 M1M2ctXk4UHd/dqf5CWfTdlZPboPrrc708NGP3s+zp38Q4/mFne3vaJEl
 9XjG16MqqBqwx807ijRQ3qxvqJJ7NOyaGzzR8pTUn4F/fr1rDJtAjPtvR
 KWlSrGzZjy5xw+LtpuLVKH5J4i7HVSgNjILXhfeMg2HyA2hlkApd4ydYt A==;
X-CSE-ConnectionGUID: GvXlkmr6QBSPO3ZdMfaevg==
X-CSE-MsgGUID: WALr58YfQT6Ra0MxJFUO6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4851058"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4851058"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 00:06:40 -0800
X-CSE-ConnectionGUID: xRQ3BK93T76K4w9S115KAw==
X-CSE-MsgGUID: YWOK2RyxSMmx9DuWjlZBTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13276070"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 00:06:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 00:06:38 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 00:06:38 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.62) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 00:06:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lKnE346ZRlJ9hiThZJaOOiNzX9Yjg3Y5E8GdDFddoBkXKanj5MfhYej/dEgVA2ZjTTp2J+GMuVB0/nG9LHLVI42hlPDzzUh36FwAN0aNUKDQWbxKaeqj448xTVbUnbWuV9uUfWVp5BypO1sfEpPBM8TTCfADx54LgGqpSbxGC6kJtDI8NW6U4gtJxR0ta0rkKw/N9PUeTbMVE49RuwXsr/hrc0PyOqvUL23ZhKj7mI61NXzF6pwfjxRpU4ndx1+x4/Fiazlnziu9Y84kTf+0c/4Y0Ykm8dIjwz7Qs7w3ULtsyF5I/eST+TlKhmhFNxLC13flxXODokl6Z2xwL3LBRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1msMa01y+HsKioDsIWdGVMSLcyGYHc226yXINr2mrt8=;
 b=raJkXIv4fzifaIuNOYKGwRlviTLyKrAl1KJvhoaaUqMOzGzrW2TKY3Bp3xTgvlz/ExYzQY+NYa8Lix25+Ugy2ICeS2YGjunMi/ohh/fpJdxAT87d7pQmk0FLCNCC2emaNLZcBpIudJTQ1Rs5eBjYUTkhf+OR8TFnvWyc/dZ1g+YofDkIM564l8N5/Cn4DUN5IpT5/kepAE1kTKIm+hZCkVlZMsJe4KZ0kjtcTgeLYsmfV8wgyhcy57omfs4iA+7v/P/6Y6Pipht52et+i6Mf5Kts9haciUwRc+S/1eaq9J9mMG2LmGg8jg0DBK5LS94A/JfdrZQvLdsEVy5VwZNUmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH8PR11MB7024.namprd11.prod.outlook.com (2603:10b6:510:220::19)
 by CH3PR11MB8496.namprd11.prod.outlook.com (2603:10b6:610:1ba::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:06:36 +0000
Received: from PH8PR11MB7024.namprd11.prod.outlook.com
 ([fe80::be73:dcff:d32:6d13]) by PH8PR11MB7024.namprd11.prod.outlook.com
 ([fe80::be73:dcff:d32:6d13%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:06:36 +0000
From: "Kubaj, Piotr" <piotr.kubaj@intel.com>
To: "chrubis@suse.cz" <chrubis@suse.cz>
Thread-Topic: [LTP] [PATCH v5 1/3] lib: add tst_test.needs_debugfs flag
Thread-Index: AQHdYTqJCpCM7Avjc0a8mC+YXyO/vrdB6wwAgASV7QA=
Date: Mon, 30 Nov 2026 08:06:36 +0000
Message-ID: <48a8ff7e0d943461d04b17cbd7032194ed988e1c.camel@intel.com>
References: <20261021085932.20557-1-piotr.kubaj@intel.com>
 <20261021085932.20557-2-piotr.kubaj@intel.com> <awlVyAOspIKF6Mi9@yuki.lan>
In-Reply-To: <awlVyAOspIKF6Mi9@yuki.lan>
Accept-Language: ja-JP, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH8PR11MB7024:EE_|CH3PR11MB8496:EE_
x-ms-office365-filtering-correlation-id: b7ecaaa5-a99c-4a77-5704-08df4eb8dac9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261026121527099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info: eTreJPiCRjAzS3ddXQU1naJetxrAg1HUzi56yVTpzG/ezP9iWRSJpCeiwE9HC5gCOGO84sFd5Myg1LNovztlQqbZUtJvUP63m3t2Xn306ZaHjD38oB1DoJj8S1VNM2oS3hw8mAA85SyNIOHRhLM3EXKWeFo7xdYqn1GK96msB4lOps7jCTS9cjvNWIrOdovhF1XhSQvndyNZUx41pxlvfkiy1YbFKxplCWPu+W/dgQDpZAVrQPErA8k9VoJCWAtPrLg5ut13tbK87SqA+b8jqHrVbsvx7aVnai8HQZUEQRt7/2fjhUGV/Jz1ky4MNY+rzwt+W1KmZXhrzHsH2X64IC60MQkUCJxzEP0Ir5W5kP9uCQVB6H8rmfUJs5SNqr8Io1sbGcBwDXTfrRYjuoSe6FM6xlFDgVgLQICcv0JWbOgFtAFA9ZlC801895LnWjZzbVxupJP1DRYYUg+twpGhCFxIj9ZYWRp/QPkurDOWJwL8QodveDKe19jLmMuwQgIn+7+eJeFoQtJrokAEu9Z6NAlwWklCsuDQhj9exR5Yt2MA78E8bXH9YRuWkRZOKEQumhEtupF43l1va1u/7euMrSdF8jeGKng83bL9C7kQZIf0GNTCPrKNowUGxqgoGbeD8VdU/p/iaBpfA0VlF36i11hVDpUTnOpcu2wVo65hBcTvH5jlHf1bB7kXSxYrXRojIzmWfYHwZ+4kFgzP659LHpmrl+p/j+k87J4NV2DyVfE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB7024.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261026121527099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WFV2NnZ6M1NQN3ZtU2R1ZU5DelhGRkZRd0JGZ2Fsb0xRbk9LWGZZMEJ3SUw5?=
 =?utf-8?B?OVZlQmR6QkFheVh3V08xSWNJY1ZLOUtuL29KNERYSTZiaGNIMCtnS0lDZ01q?=
 =?utf-8?B?bVJUa3cwQm1uVFE5T2lUK1p5dUpTVTd1S0o5OHhGR0s3L1B3c3VBQThCaGJi?=
 =?utf-8?B?YTJmdXora2VEaXJRR01WdHAyNHFOUUpHNUJscEdIa2JKb1d1dFB1NHV2ekV5?=
 =?utf-8?B?MHA2bmNwWHVtQlhsVHBrNS9UdFNJMFNOTWhKYlZjS0FyVHhCbkhFQzFNVDk5?=
 =?utf-8?B?S3R2WW5lbjZQM1FqWjdJWUhCR3MwWmdXb1Y1V0xlUHJJT3Q1Q2Z4TFlkRFFn?=
 =?utf-8?B?cWtFdDF0cnV3ZkdDK05MbnBXNGkxVVAyQjl1QlZLM2hIcEZYT0tRRGNWMDhj?=
 =?utf-8?B?SE5QazZYakxKc3V6c3F0am1BeHhjQVpYaHdwTlBGNlBVakIrOStXY0gzcTli?=
 =?utf-8?B?RzVUbEo3SENtejVhZGxKVmNJcG1kcUZ0SllGZWlRU1lPazFPUXRGU1VxanEz?=
 =?utf-8?B?L0g4MmRmUG1VTEZJbUxVMzlJVHdRRlJGd29iMUFiVVYxdGtwOHhpNTJlbnFy?=
 =?utf-8?B?VXVPZEhoczE0WXJlRWY3T1FNMTBXSkxyZVBIUEJCLzA2RVZlLzhKZzFRS29V?=
 =?utf-8?B?NThhNDR2Ukp0TWhBWWdURzYyK0pwNzdyUFNaOHNsck5Ed2xMZERnWW91RkRK?=
 =?utf-8?B?K0JVdkdZbW5NbXZaTDBFTEQrSE9XcGZwcEF3TVYxd1BVV2lYL0pLTlVON2p5?=
 =?utf-8?B?dkU4T1poMDBLRy9oaVpQYllDL0dlaVljdFQxRm91R1JEZ2taZnZ0eHZBK3BT?=
 =?utf-8?B?VEZlNEdpOHRQNExWVUVhMER3VXBmVjFMK0NnUFd4S1pZbEVid3FUdXY0bU8v?=
 =?utf-8?B?ZUlkN3pITjdzRXhQaDAzdElXNmVVOG41MmJ6RS9RN0xxMmd3WHRRWlpESXRr?=
 =?utf-8?B?ZHRmYXhaM1RQbDc3WWkzR3JVT3lEOER4UFlrYXI3YTBnM3Z0K1lYYTBTbGtq?=
 =?utf-8?B?QXV3RjdSRU5Rby9LdHNRdXJmS3IwUzIvamNTb1pWd2g4cG1pc2pxWFQ5U1lC?=
 =?utf-8?B?OVFadWdncVl6NEhNZ0dxTzVGUXNXT3QwUTdCeWRsWU1xMWFOZmo4WU1DMGY3?=
 =?utf-8?B?LytqczBkTzl0TWYzWjlGWVlBaXQ3YXE5dkFwVWk0NGFnUms0enNWOXM1Sk0r?=
 =?utf-8?B?aFJiOGZocGdCT1hyM0x4Ry9yTE5XQXFWK0RLR0duOXJlZ2dwN2NVekFVM01C?=
 =?utf-8?B?REwvTEd4MWJqVnNJTGJxNzBkSXpGaDhiKzBFRVdTS2FaUFcwcVRoZGh6bExY?=
 =?utf-8?B?dHVFeCt6SkFEWlo5L3R3d21pbFJaS0wrakJKWjVhWENDV1RwQ1VXM2dQWjFX?=
 =?utf-8?B?M1V1Y1hjSGlEL1hlOU1OTnZYUFpOd3U3SmVJTWp5Zko3dHlJY0NvMmFHbm9S?=
 =?utf-8?B?WEQ1TC85alFrQjdEV3JEeUU3MjZZQklsdWpLWkpiSi9TSnBZdW8yVDQzL002?=
 =?utf-8?B?SGhMOWdGUktpbGpHeG1TV3Q2Ny9Cbk1XRzc1WWVGemgrdnJBNVdPQ3Q2eHNv?=
 =?utf-8?B?V3VtS1FRS2lKdkl0bDBnTklpN0Y0eE5Dd3FOMjk5RWkwb1JrVzhhWm1HU3Nl?=
 =?utf-8?B?U2djQ2NqMWxiRXAxM1VTbGluSmFRcysweEIydnFnRnhDTTMwM1pTSHpOV0Rr?=
 =?utf-8?B?aU9VRkE5Nm1SRk9PM1MyKys4K2V6T1o4MkpyNkwzeXg5VTN5bitXVWhmR3or?=
 =?utf-8?B?dEQwUnlSL0I3dHNOa1l5Tk1pc1p0THkzKy9mNjdrQktDbXNGYStRUjlnaXhh?=
 =?utf-8?B?UExGUUZQeGZEbGVUa3FOK0NVSEsxRU1pVzYrM1MrTkxlTE9GTlU3YW1McnAz?=
 =?utf-8?B?TVIwVXJENDJqYk1uQ3AwL2pHZ3VpK2hveVNxbFcwQU5TRUtGMXlsVmg5Qnc2?=
 =?utf-8?B?eTFxRmVpc2VRaFBkZXphdVQ1ckdObFR5clVXcFlGYngzOHZVMENKY1AzTVlJ?=
 =?utf-8?B?WG9tQ0RBUkxUTnNQSXhZbHNJbUx2blEreWdwRmVlenBCRE4zK2ptZ1AzaXhL?=
 =?utf-8?B?Zm0wdURLZHRZV0JsYmFrejEraEl4bGE1K3BPV3grZFhWU3JldCtzZkJEY28x?=
 =?utf-8?B?dDlSczFoZ3psRW5qQm9URnE3M1lhKzZWNnpSQi9WbW1hYStxb1ErTk1vaXlx?=
 =?utf-8?B?WG9YaDlscXM3aWMzK1FMWnhTNFFzemhlb0U0WnU1OVFGNzVGVEs0QmQzLzl0?=
 =?utf-8?B?MU5SK2Fia1ZTaXF5OHNTVGpRejBCTWdHWXpSZEJxK0E5K3o4M01PUTNKVEdl?=
 =?utf-8?B?ekVCOEJkNC9VVWI3SVhrU25IQ0xiK3VJQnRkSUxzc3ppSFlMWkplTkJ1NDFo?=
 =?utf-8?Q?L5b0dsCNNFFslKTY=3D?=
Content-ID: <D059BFFDE74EB941BF11386CA55EB7F8@namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: mAphyVQPHm1mA7ouqy/S+yd0Myi76wKz62YA1fJLeCaP2pt908WVSY8Um/8okTC6Wl/iZ1OzqTain93g/RKefLmH+Pcj2f2e93BtfVLUTIY6qOYh3nCKc89kaLfNNJ/lRgBEAoBksnImv5rrdmCKWHkyZLUCJxFIlHkChaGZ4f7tvjkBM4942GY8sfqsbak8s8oMRkJ1ayc3REP0NW65ydutn8U/milR44WrwzsC0eaGU6kMMmz94VV3CBtzZKPnfMXaVKNXey1XOsfeChL60bOWTJPy/VWIOWDDUUgI2Ruy3hBqt+eKmdqItT/Uks85tp/XOSmcbSjGxYH7b5iVNw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB7024.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7ecaaa5-a99c-4a77-5704-08df4eb8dac9
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 08:06:36.1235 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Crj2mnSkKbavwTCqCUboitAULMgBtX4sXmTz4wVpDbdnIkHU41MCWXs5RxcGnr300IDelGWvEnJVnBLUDqOmQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8496
X-OriginatorOrg: intel.com
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v5 1/3] lib: add tst_test.needs_debugfs flag
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: "Wysocki, Rafael J" <rafael.j.wysocki@intel.com>, "Ossowski,
 Tomasz" <tomasz.ossowski@intel.com>, "Dubel,
 Helena Anna" <helena.anna.dubel@intel.com>, "Niestepski,
 Daniel" <daniel.niestepski@intel.com>,
 "ltp@lists.linux.it" <ltp@lists.linux.it>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

MjAyNi0xMS0yNyAo6YeRKSDjga4gMTE6MDQgKzAxMDAg44GrIEN5cmlsIEhydWJpcyDjgZXjgpPj
ga/mm7jjgY3jgb7jgZfjgZ86DQo+IEhpIQ0KPiA+ICsJaWYgKHRzdF90ZXN0LT5uZWVkc19kZWJ1
Z2ZzKQ0KPiA+ICsJCXRzdF90ZXN0LT5uZWVkc19yb290ID0gMTsNCj4gDQo+IFdlIGRvIG5vdCBz
ZXQgdGhlIG5lZWRzX3Jvb3QgaW4gdGhlIHRlc3QgbGlicmFyeSwgdGhhdCBoYXMgdG8gYmUNCj4g
ZXhwbGljaXRseSBzZXQgaW4gdGhlIHRlc3RzLg0KPiANCj4gVGhlIHJlc3Qgb2YgdGhlIHBhdGNo
IGxvb2tzIGdvb2QgdG8gbWUuIEkgY2FuIG1lcmdlIGl0IHdpdGggdGhpcw0KPiBjaGFuZ2UNCj4g
cmVtb3ZlZC4NCk9LLCBwbGVhc2UgbWVyZ2UsIHRoYXQgd2lsbCBiZSBvbmUgcGF0Y2ggbGVzcyBp
biB0aGlzIHNlcmllcy4NCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQpJbnRlbCBUZWNobm9sb2d5IFBvbGFuZCBzcC4g
eiBvLm8uCnVsLiBTbG93YWNraWVnbyAxNzMgfCA4MC0yOTggR2RhbnNrIHwgU2FkIFJlam9ub3d5
IEdkYW5zayBQb2xub2MgfCBWSUkgV3lkemlhbCBHb3Nwb2RhcmN6eSBLcmFqb3dlZ28gUmVqZXN0
cnUgU2Fkb3dlZ28gLSBLUlMgMTAxODgyIHwgTklQIDk1Ny0wNy01Mi0zMTYgfCBLYXBpdGFsIHph
a2xhZG93eSAyMDAuMDAwIFBMTi4KU3BvbGthIG9zd2lhZGN6YSwgemUgcG9zaWFkYSBzdGF0dXMg
ZHV6ZWdvIHByemVkc2llYmlvcmN5IHcgcm96dW1pZW5pdSB1c3Rhd3kgeiBkbmlhIDggbWFyY2Eg
MjAxMyByLiBvIHByemVjaXdkemlhbGFuaXUgbmFkbWllcm55bSBvcG96bmllbmlvbSB3IHRyYW5z
YWtjamFjaCBoYW5kbG93eWNoLgoKVGEgd2lhZG9tb3NjIHdyYXogeiB6YWxhY3puaWthbWkgamVz
dCBwcnplem5hY3pvbmEgZGxhIG9rcmVzbG9uZWdvIGFkcmVzYXRhIGkgbW96ZSB6YXdpZXJhYyBp
bmZvcm1hY2plIHBvdWZuZS4gVyByYXppZSBwcnp5cGFka293ZWdvIG90cnp5bWFuaWEgdGVqIHdp
YWRvbW9zY2ksIHByb3NpbXkgbyBwb3dpYWRvbWllbmllIG5hZGF3Y3kgb3JheiB0cndhbGUgamVq
IHVzdW5pZWNpZTsgamFraWVrb2x3aWVrIHByemVnbGFkYW5pZSBsdWIgcm96cG93c3plY2huaWFu
aWUgamVzdCB6YWJyb25pb25lLgpUaGlzIGUtbWFpbCBhbmQgYW55IGF0dGFjaG1lbnRzIG1heSBj
b250YWluIGNvbmZpZGVudGlhbCBtYXRlcmlhbCBmb3IgdGhlIHNvbGUgdXNlIG9mIHRoZSBpbnRl
bmRlZCByZWNpcGllbnQocykuIElmIHlvdSBhcmUgbm90IHRoZSBpbnRlbmRlZCByZWNpcGllbnQs
IHBsZWFzZSBjb250YWN0IHRoZSBzZW5kZXIgYW5kIGRlbGV0ZSBhbGwgY29waWVzOyBhbnkgcmV2
aWV3IG9yIGRpc3RyaWJ1dGlvbiBieSBvdGhlcnMgaXMgc3RyaWN0bHkgcHJvaGliaXRlZC4KCi0t
IApNYWlsaW5nIGxpc3QgaW5mbzogaHR0cHM6Ly9saXN0cy5saW51eC5pdC9saXN0aW5mby9sdHAK
