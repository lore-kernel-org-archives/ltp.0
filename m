Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411B3606A320
	for <ltp@archiver.kernel.org>; Tue,  1 Dec 2026 15:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxK8a1KW
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id DF3643EB781
	for <ltp@archiver.kernel.org>; Tue,  1 Dec 2026 16:28:24 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 166643E971E
 for <ltp@lists.linux.it>; Tue,  1 Dec 2026 16:28:09 +0100 (CET)
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id EC5FD1000750
 for <ltp@lists.linux.it>; Tue,  1 Dec 2026 16:28:08 +0100 (CET)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so11424989a12.1
 for <ltp@lists.linux.it>; Tue, 01 Dec 2026 07:28:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138888; cv=none;
 d=google.com; s=arc-20260327;
 b=AxNLwb97Yj9ROrHh8ChaE8V8ibm6/f0PSoZt58WwXC532sPYR4CUd5eakKDpYAudBy
 nLFUKXIFSYENNEDxby5Hqi94k9bH0h0vAuX9MInGqg137ABPUJxrYp8LZfyyeBJCkd0s
 nu3G2s/JccAt2EnlxQfg/CScFXeptHpj0jocL59NVVsa0dCTIKKWwzY7fOCxGWGjxx5C
 ucAlNQPE9tAxHphvTcEF4iEgJkzxAXlG3MncCcBV2cOk7D+8YJgJfsXwe868+hOG4P4C
 9aSAfSmTkxY1JxpAbPdE16Mx+z5QjPv8RqyJ/0/TdBnBXqw2aPErOTmblmt89UnHCjvX
 2eaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Z1ZDp/qy35Mh4xY8PhgedwUiQW6HVeeG2jjtoE41Rc0=;
 fh=8m6Ytknog5xBacniVsXKNiOxXAByZSwfXaDJVot8kgA=;
 b=nrgebjDelsmTjUKOau06Sl7U8JR/y6xNYCfunTUo36pRJ7dxmj0MJltyEYsK1lT9Yu
 K/6tCXR7i1Z76ladxvfEwUG9IpWPqgIUdgbjWfeqFZc98EVw/j7V8uYJFbv8/a7z5ARc
 9aviQN44yQMRomT5rriMc40NA+X4YuqvxPLgOLDFzJoL2XHClVp4voUD85LGnfbNpcMd
 ZRyy6kSNsjNsiFMKmVStcJ0vIquC4hnfC0gaXb8GHJBnI68qKSgOqI/V0Mk7AazFyYGu
 uZXDsUOubdnIvF2hR9E5/5RASVmtSjRytCsgKexPLQkCh14D/7+wT3f8SmTrmpckscVs
 VG2g==; darn=lists.linux.it
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138888; x=1796743688; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Z1ZDp/qy35Mh4xY8PhgedwUiQW6HVeeG2jjtoE41Rc0=;
 b=JxK8a1KWq4ohRkwdhAw2AuMXyMJmNHdkUfZMHz/c+GvoPP0Jc+Bvkvk39DjOYwGLd5
 uar0GWTTLHWstefAqYBSNnzlOhTXMQeHtuZv99JD+jAOdIk8D8j8aU2eOqYgB/Hujzh0
 vQN6FfluuSguiFGKzeWAqQAnEJ60fUCo8P6hwiwDL1mGD9jNgu916dfSA3M944WMTM1I
 jdUyvyw+aHc0V5EiRBPEbKZRns7V+/yu9QpbDcZ1k7BKOw1xZZsui4WgGo/1zgRLHE1z
 WkHu58+IE/Kl460dJUS9Nac58z6h3vcjbpA2huiSanys8zcanfEWrS44UpwAHZuu4wpK
 zrbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138888; x=1796743688;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Z1ZDp/qy35Mh4xY8PhgedwUiQW6HVeeG2jjtoE41Rc0=;
 b=Ysl7fQp4y7963XftRwa1O0vKersih4F1g0s7P5jeHPusQAXclpIF1bKZDFsReJT/rx
 OwTvyPFYOveBDmBIdgxxS4nOtpPhd8E4RkqE/YnevS3aFmccGsMgNv3L6O+Ggs3eCAtf
 z842tqGaHZYo4BH6iniZEOPLw0QN4MUuYNTyJJ5hm2h1D94YkMr9+1cj83QrN2/xF4T3
 rJxs4QRafPhW+y1k/FA39z4yoSpti6dKuKg8UZ7jYrwxcrVeNWZtQSoLsoHvy5mNRN71
 /WJw6wUfF2X5Yv7QHGvtenwU092nhhfGsoKMqQbXxoBQuJ1fbUhbbVNmI9Gy2jhWEJGT
 pt0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFlGafzMf2N4z8IhfP6pAbCNvjZyZWBtFMqIrJUhytK+UV04DQuk1FyvU7YXbl5zBhg/Y4=@lists.linux.it
X-Gm-Message-State: APuU4Z+dwlZAHLViSnyFwWQihd+P2GcwEE8xZbd2K8YMx93TX6XI4l4W
 S6pIfiqGbyDXtCypPKTYXiB0nP+xR8tRs9JVgRFn9ws88wBMm1yjxuMMqhmQOihOeVJMHfbIEvn
 P6fvyGneZg9emDxT4Fo85gdCDFsPaaKo=
X-Gm-Gg: AZFdTZdQevyGQz7naXLziBJGw1px44cS+nkpdzm+BHURbAF5H3cDWZWBMXK/M1NCSoD
 CgUZnazqeHN/kYSp5kRL+aonCiU++r5+Du4GDyCTuPjREt4PVf7czzLtCggqfv0nRdGjH3N33UG
 Dmn0TsAEAR7538kzpRKvLVyc7vZJkGW9ztd2a+R7lPJcH5Y2bfOK1zl8/jnMA4g1MN2rGbXEa6/
 0PwYA8CsmkSfybsgE5X4rgjtKsI4YA0+saJtJ0CjOnPab2pAAYvcTjI5T0qtb2szL3kC48YgfBl
 +LbdOg+iZVLirDqtReUqygdBu/nXEUVO1xoDRmJIqruRfS7e8J2HNR0XHCP1vZjdj6FCDaKXU2K
 z9H1QryNdRba66g6pIDcCvRVCghSZTEeutkimB4XXr3OuTwbfZpJsd5DJUJYXHsNm0byEtQ==
X-Received: by 2002:a05:6402:2745:b0:6b5:6531:71a4 with SMTP id
 4fb4d7f45d1cf-6ba37ec4c84mr25944350a12.27.1796138888014; Tue, 01 Dec 2026
 07:28:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113175119.455908-1-amir73il@gmail.com>
 <20261201144405.GB70456@pevik>
In-Reply-To: <20261201144405.GB70456@pevik>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 16:27:56 +0100
X-Gm-Features: Aa3M54qqab06jlVFshhyFpSAdWzc3cdzRcSxnIvk9iQ_P4mssRduwCukmoZodV8
Message-ID: <CAOQ4uxiGMqBtwF+gDHbO2LSTVbYB4w2DVOa1Z+G7E_gOLLSf6w@mail.gmail.com>
To: Petr Vorel <pvorel@suse.cz>
X-Spam-Status: No, score=-0.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-4.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] fanotify27: Test FAN_DELETE_SELF on unlinked
 hardlinked open file
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: Daehyeon Ko <4ncienth@gmail.com>, Jan Kara <jack@suse.cz>,
 ltp@lists.linux.it
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAzOjQ04oCvUE0gUGV0ciBWb3JlbCA8cHZvcmVsQHN1c2Uu
Y3o+IHdyb3RlOgo+Cj4gSGkgQW1pciwKPgo+IHRoYW5rcyBmb3IgdGhlIHRlc3QuIExHVE0sIEkn
bGwgaGF2ZSBhIGRlZXBlciBsb29rIG5leHQgd2VlayAod2UgaGF2ZSBoYWNrd2Vlawo+IGluIFNV
U0UpLgo+Cj4gLi4uCj4gPiArI2lmIGRlZmluZWQoSEFWRV9OQU1FX1RPX0hBTkRMRV9BVCkKPiB2
ZXJ5IG5pdDogI2lmZGVmIEhBVkVfTkFNRV9UT19IQU5ETEVfQVQKPgo+ID4gKwo+ID4gKyNlbHNl
Cj4gPiArICAgICBUU1RfVEVTVF9UQ09ORigiU3lzdGVtIGRvZXMgbm90IGhhdmUgcmVxdWlyZWQg
bmFtZV90b19oYW5kbGVfYXQoKSBzdXBwb3J0Iik7Cj4KPiBDYW4ndCB3ZSB1c2UgbmFtZV90b19o
YW5kbGVfYXQoKSBmYWxsYmFjayBmcm9tIGluY2x1ZGUvbGFwaS9uYW1lX3RvX2hhbmRsZV9hdC5o
Cj4gdG8gcnVuIHRoZSBzeXNjYWxsIGRpcmVjdGx5PyBJdCB3aWxsIHF1aXQgd2l0aCBUQ09ORiBv
biBvbGQga2VybmVscyB3aXRob3V0IHRoYXQKPiBzeXNjYWxsLgoKZmluZSBieSBtZSwgYnV0IEkg
ZGlkbid0IHRlc3QgdGhpcy4KClRoYW5rcywKQW1pci4KCi0tIApNYWlsaW5nIGxpc3QgaW5mbzog
aHR0cHM6Ly9saXN0cy5saW51eC5pdC9saXN0aW5mby9sdHAK
