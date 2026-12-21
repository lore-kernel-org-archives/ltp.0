Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD370606A31A
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 22:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=bBI+q4t9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ciMmFh9o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797890945; h=mime-version :
 references : in-reply-to : date : message-id : to : subject : list-id
 : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=yYjByLIP4vYiG66S/BM1WiFurpfMg+r49+DY9qOUYVw=;
 b=bBI+q4t9kkVJaUqD90tHipG2yinZ44exF5wA7tFuIbImxyVPQLfT2M5+Xyes6fgioItLh
 +mfEGGc7mW6bfJSZJ2CPVRUXk9gWYSb+fjU2CisfQoyO2hjx5hA+ytHWB/tUbzp/2jzjdVr
 Umd9yZUGGtyjeHb7JFdRa13MVHr82+E=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id EDB1A3E8E25
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 23:09:04 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 3DE773CFC97
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 23:08:43 +0100 (CET)
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 11699660DFD
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 23:08:43 +0100 (CET)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so2109955e9.2
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 14:08:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797890922; cv=none;
 d=google.com; s=arc-20260327;
 b=Uni+x7KE/2CAZbAfcuxwRm7uNp7A97XsLqDpOe8+sCt/1l9jM45IcK8SRW42l/aTh8
 FcO0eYFzZkM78xynj9TWCaDLyL5Ca2a3h0HfbnH6oQPd2oRzNHMPM2EIJkMk+nyAhZ2z
 lP0yBJ21Z6sj2G5GJL7Xj0JVrAEa8IxHJ1dOVtWimFVsQpjHKtdkvWBtqC6goNye4S5B
 AWlCoauRYmTYZqTAzxlNFjvCoBRWQbuHglkhifomIoLMbOvBRHpwG+rbuV/dDC/WOYrS
 EWAdwbHs/LIwafMCZM1r85m9KVnSd5iMKuqdvjYkSerJ1QDMqmYxW2PYUXvF2Hy6bq/Z
 ekDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Mafz+a5r6Iq7n5qblrZVzFAuwTOYa6tkx1JP22jKSGw=;
 fh=6qGc0ss6tvJiW/q8/D72ndZRo9VvDSNf7t6VLtz6swo=;
 b=GSs5g//sbxZjcqB9qUR1LoY559r+uxOLFQR4rNCXX6XOm+mWMxgw4S0moMpUGMLXgy
 ENrhGsdhpqkBFhJ9ogQWmBH3JAUubVZAwuGQei0fi3wi+jpniB++LKxh6c/xcpHX/ebL
 v5zQi+nGRaDanYtpN3E5OA5ra586FhIn9g0BgZgTc9/yITUjg8EcvpQk88uSJSaiCro+
 HYgbypMBbSF3pof2OkT7i5zc0hG60+mON0Kov0nbfT5AGWxVur31xyLNgJBSzyVxFQac
 ICgB5f9L1q1oSmnesSmykQrbXnFD/xxlLkT8cnObSdEJ7T5yXFhK2Y64Q7VvxoUcy0Gv
 dXpQ==; darn=lists.linux.it
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797890922; x=1798495722; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Mafz+a5r6Iq7n5qblrZVzFAuwTOYa6tkx1JP22jKSGw=;
 b=ciMmFh9ojvAPb+bGkm+n7UXwIJ6GIqzmUYlNpauuGeQNjJqS28W0G1EenVEGFVbdBe
 jR8aevAYgiwAbFMYfNnZvqXxJ/Vvjpu4MPBCLkLxEVTdpNIyODSYYsCO+iQegj1v2Uay
 vNE4/v7ZLoB53PWR4Krdiwyae07LyI6jMFkZ8VxY2Ki2Yg02iGX/ceW9ij0C1ShXQWSp
 289LZJTgVL+xh6rd7aFPz2LYeLfNOBvSzklghjYAqWQx+x6G8ROZlXqS6TbWd3/aMOvo
 maHVuuMjkO5powZ1rwd3Eu4hWLfODi85ROFKk+eNk8w/IVLplP5a3nQ3Sv4CcqhWJeQf
 V5kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797890922; x=1798495722;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Mafz+a5r6Iq7n5qblrZVzFAuwTOYa6tkx1JP22jKSGw=;
 b=Yy5fBF/dpXAs0t+I4+zKQQShUmIEU8awYjpFamtpVzicxgenE+yUQgFOdXFEEZjVdw
 mNgBi/5PS/gRVPC6thEMqJG3CMJfa/oBIzPGKJY8OKttLaqRTc65X3J5tIhdt/voJ86D
 aHlqxijhy0fbSYf+15HPxaqnDYWt+3eHY2W+pqTZgpKku1wEQ/1l7IPVIO75aFYyb+hP
 SHbqglwi5XGM4ilcnnurSZ018LjWw6zYA+dhJn6UYVnRBxTOa4PEoJZZKzL3aI7g9fYx
 RtHE2DIrjYWfeSulYQnBpjwQjk3G+62MCoJQCRveQuZ7vHLhrQZ0+rmY3KUrPGIEMoEZ
 /T+g==
X-Gm-Message-State: AB4q+uHDaQ6zdlHrtOCDp4+S+/59b6P8D3mkXwjII2bQPJrTY9kJayiN
 cyiTxPtE2q9RX9ZnAGgh7gOA76IVjPuwQ9F1e4wQ99K2Ly1CYAuGMrZcGr8VQitpKbMsN0Qbjqi
 AQ/1N4tNFtCfF1YoIt5fOnVHQelD7U8lFlKwbDPjA
X-Gm-Gg: AZFdTZfq4kItarDLqRR2dy5grGRg8RHKIax/dfDMMy5255YPUWXrAUkqDYTFjIk2CdE
 pfUfNfPlwveyxlo/CCdmz8O2MrzOqGixp6mzTBZs0R6fwUd9VIBhB7MYJ3VMEhldy9ZQYJpAn9q
 by9Y47Utbg/MHZyJ7hDAxGYWMF6i5jgrGJzVoOEG0nfmdDE1WC7anai0Z9MvP0WTxF2z4+S7cdT
 fm41DmS+63V7yVJbwCBxecjBadpdjBzeT/Fw22Uhe7f6RCt7DpPQJZiH5gLKS3lq5IPk6ttC/fO
 nrePNAUJ8S0Gp/1BSH4JXAfeN2HTvw2eTcDQ0cdMSkL5DvW1Lp+SlJwYR3aX9VTrTKT9h1Hg/uL
 MOCrtVZWLmVW7EcOJXs8DuvOe/M4pBrL0/kKT/jWjnZCqbMjhfNAWMiZw4rNkm/E2odMDvGfoM0
 R014Te+mrjmCHRmASpXZdZSw5/ZMauyEa2Nf6/zf0ZmgHovv5Ix9IVsZQx/CFWjQXfZ3LTUQ==
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id
 5b1f17b1804b1-4bdcf8aa30bmr2719915e9.15.1797890921886; Mon, 21 Dec 2026
 14:08:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113190202.1446153-1-weihsu@google.com>
 <20261219005800.4165805-1-weihsu@google.com>
 <20261221104639.GA122139@pevik>
In-Reply-To: <20261221104639.GA122139@pevik>
Date: Mon, 21 Dec 2026 14:08:29 -0800
X-Gm-Features: Aa3M54oY24IQNpYi3_x9WHcUb52mu_ZwufMIszxsh-rbRQ7Iq9W0dWsVqSJrRgM
Message-ID: <CAAaw+0VJ2yfdmZ8rEmu_6J5dR7dX_LsrEjbd+fBZeZk=wsA9Mg@mail.gmail.com>
To: Petr Vorel <pvorel@suse.cz>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] lapi/syscalls: Add tst_syscall_nobrk() and use
 it in tst_fd
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wei-chung Hsu via ltp <ltp@lists.linux.it>
Reply-To: Wei-chung Hsu <weihsu@google.com>
Cc: Wake Liu <wakel@google.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

T24gTW9uLCBEZWMgMjEsIDIwMjYgYXQgMjo0NuKAr0FNIFBldHIgVm9yZWwgPHB2b3JlbEBzdXNl
LmN6PiB3cm90ZToKPgo+IEhpIGFsbCwKPgo+IC4uLgo+ID4gKysrIGIvaW5jbHVkZS9sYXBpL3N5
c2NhbGxzL2dlbmVyYXRlX3N5c2NhbGxzLnNoCj4gPiBAQCAtNDgsMTQgKzQ4LDE5IEBAIHRzdF9i
cmttKFRDT05GLCBkdW1teV9jbGVhbnVwLCBcCj4gPiAgfSkKPiA+ICAjZW5kaWYKPgo+ID4gLSNk
ZWZpbmUgdHN0X3N5c2NhbGwoTlIsIC4uLikgKHsgXAo+ID4gLWludHB0cl90IHRzdF9yZXQ7IFwK
PiA+IC1pZiAoTlIgPT0gX19MVFBfX05SX0lOVkFMSURfU1lTQ0FMTCkgeyBcCj4gPiArI2RlZmlu
ZSB0c3Rfc3lzY2FsbF9ub2JyayhOUiwgLi4uKSAoeyBcCj4gPiAraW50cHRyX3QgdHN0X3JldF9u
b2JyazsgXAo+IG5pdDogSSdkIGtlZXAgdHN0X3JldCBuYW1lLgo+Cj4gQnV0IEknbSBvaywgaWYg
aXQgbm9ib2R5IGVsc2UgY29tcGxhaW4uCj4gUmV2aWV3ZWQtYnk6IFBldHIgVm9yZWwgPHB2b3Jl
bEBzdXNlLmN6Pgo+Cj4gS2luZCByZWdhcmRzLAo+IFBldHIKPiA+ICtpZiAoKE5SKSA9PSBfX0xU
UF9fTlJfSU5WQUxJRF9TWVNDQUxMKSB7IFwKPiA+ICAgICAgIGVycm5vID0gRU5PU1lTOyBcCj4g
PiAtICAgICB0c3RfcmV0ID0gLTE7IFwKPiA+ICsgICAgIHRzdF9yZXRfbm9icmsgPSAtMTsgXAo+
ID4gIH0gZWxzZSB7IFwKPiA+IC0gICAgIHRzdF9yZXQgPSBzeXNjYWxsKE5SLCAjI19fVkFfQVJH
U19fKTsgXAo+ID4gKyAgICAgdHN0X3JldF9ub2JyayA9IHN5c2NhbGwoTlIsICMjX19WQV9BUkdT
X18pOyBcCj4gPiAgfSBcCj4gPiArdHN0X3JldF9ub2JyazsgXAo+ID4gK30pCgpIaSBQZXRyLCBM
aSwKClRoYW5rcyBib3RoIGZvciB0aGUgcmV2aWV3IQoKVGhlIG9ubHkgcmVhc29uIGZvciB0c3Rf
cmV0X25vYnJrIGlzIHRoYXQgdHN0X3N5c2NhbGwoKSBkZWNsYXJlcwoiaW50cHRyX3QgdHN0X3Jl
dCA9IHRzdF9zeXNjYWxsX25vYnJrKC4uLikiLCBzbyByZXVzaW5nIHRzdF9yZXQgaW5zaWRlCnRz
dF9zeXNjYWxsX25vYnJrKCkgdHJpZ2dlcnMgLVdzaGFkb3cgdW5kZXIgR0NDIGFuZCBDbGFuZy4g
SGFwcHkgdG8KYWRqdXN0IGlmIHlvdSBwcmVmZXIgYSBkaWZmZXJlbnQgbmFtZSAoZS5nLiByZW5h
bWluZyB0aGUgb3V0ZXIgdmFyaWFibGUKaW4gdHN0X3N5c2NhbGwoKSBpbnN0ZWFkKS4KClRoYW5r
cywKV2VpLWNodW5nCgotLSAKTWFpbGluZyBsaXN0IGluZm86IGh0dHBzOi8vbGlzdHMubGludXgu
aXQvbGlzdGluZm8vbHRwCg==
