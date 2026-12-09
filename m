Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3439606A32D
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 12:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szJDaKQM
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id F32673E6B56
	for <ltp@archiver.kernel.org>; Wed,  9 Dec 2026 13:12:54 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 493463CBC58
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 13:12:40 +0100 (CET)
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 85F701400B74
 for <ltp@lists.linux.it>; Wed,  9 Dec 2026 13:12:39 +0100 (CET)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6bab377105dso1108324a12.1
 for <ltp@lists.linux.it>; Wed, 09 Dec 2026 04:12:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818359; cv=none;
 d=google.com; s=arc-20260327;
 b=pcKSpwbeRZylAqbV470AmLikF1vkbNBc8unMyPol1co+7cSGdegKdc15qLxyWshKJb
 H1YB2G6zT339X6M9SdVLmy5lNtvJwrkRHa1nHzv7f9Cn/P2Xb95LVFvKttiTWkzPJY/B
 9m4rdEk9VmoRgrze7WkBIVv01PZYDymoUN51pRum/U7V4NHmoiUfbQQZa8p1a9vJQSl2
 FSFMUnAFcqffbXf3yqGEdTFYDYfHrDvfoQryMOEoKsMC4Tw24wDnvcssk89OODqWoF5b
 0MQME1P4H0XlpZUa2XSE2ttaJczCEJXkDESBf+IzGPMhMGtOuDFNM7hRBTGWtUcmK8Dk
 qUYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=YG38n0m7xH1eSSklDsLL9LoNatpKp5/L1/4NczSVsOQ=;
 fh=FIDLEXbfpVy4nxN9lj93h+saM8TAlD13h+RECZuiROw=;
 b=cIaWaNRjTZffDcAP5V8fK2QxvHwgqWfFANolxHJJ6n/+OeFPUO3+iVX2eni8tFHyQy
 pzZ4dxv30iWYZjvDXPFqqD+jDtRIgyt6q/m1BYJs+EVok+LVN4ROpBIAuJuRwIHNiuST
 Kslq0MZHwhy9/FQFDacJ979QWgM9iLDfiYn4erjBPS7Uu+ZWNdgQHADeinFmD+8AkVju
 P13gGXkl+U1AuJ/1rw/8qO7RqVRlHZdV86WXqetEwfNCa6Tzcqjz+dcyK/2KQwz+g21L
 yDN4IORNiYdnAS/LHTn+YtFxJA8UezIYHtmJ/vTzpD7+WGB08qysI+3NfvoSbh/aK8F0
 aAPA==; darn=lists.linux.it
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796818359; x=1797423159; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YG38n0m7xH1eSSklDsLL9LoNatpKp5/L1/4NczSVsOQ=;
 b=szJDaKQMo1Anaie/6eUe0vxPCtcozcI9cdHK5+VOifnAQvukSQi7h6rei+Dc2fmMxT
 BLRZqEEQyAmugkQD//TiQZc+HUV5YPoMEN5KkZPPRNG6vhtDp7f8vw4P7pDerIfuJrAA
 9FW4JPC6917p5qTxHwILU6uWuTOQwYqkRJAbE8ojQwBa7V2tb5RuP11RWM2EYLEeb+Vj
 1Th64ioWyW49i7JDyNu0ZxbfVE01xfSphhS2yzUfwWOg9sH2xy4xUyKyK7ilCXHerkPQ
 PFatbgcWScRnBG5Y1lz6y7Fqjw8yyoxK19ZwItRhWuMr81N8OqijEK2oKl73VKOLBANy
 xzpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818359; x=1797423159;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YG38n0m7xH1eSSklDsLL9LoNatpKp5/L1/4NczSVsOQ=;
 b=FJjYSsZ97vGX3D1zQpcLjmsPj47R4/iNaLIBX8R8eez4C+LmTR109rmRAREl6FNLUh
 dyyt/dzVYk8oVuf/nC9fjtIE9YLzyjcmljK8gbD1WPmykg9g5l610mDDELGXEAp62ATy
 SR6xlqx3MwAVmRKN9UPfNqphYi3YwiAzHZWdyM/aOlOFuJAyb8OCPJIaFHdtlQ3Xf2Y1
 IrPd+qOlYIF7R7JvD7v4JqY620AD5hgVL4pD5JlQeC2w7BNjsvo1cKZH/V9iklxZuRuF
 T/2owVb5eTX0JZpbOaoJsPk2yT0t08KDzDskrypPd1EDN8vMdW8H1g/KZFmxkqkcbIcK
 8m5g==
X-Gm-Message-State: AB4q+uF6Rtf+q7EcC0Y6qQfUZwq/MhNdWDptrK1M097Xp7ymLpadRHSV
 tD7YvX2lQhe1nmK+eC5rXqxaLR+AiA5K3Iy8ganRn7cJ2daQKfPBtSL3j27SR38lx33X71McO41
 d5Bx1SMIf2a5XedeviwNPxLlDaMVY7Bk=
X-Gm-Gg: AZFdTZeVVie7n752kLSMn8EfeY9IOVDDqbvdmwApNKYVVq1s6+HB4OVaMNuERWiDcPk
 sUIZ9TimOgvQ0nKchaHtA42ngwhcqGdb2RIATMtu/CXcC/tuH2zNlA+e2EpA9EDg36dF54qdB5s
 tHQqs37kS1crrrzi6/PWTj5ycySj1FNmYugR9jchf94oyBDPJVH4dQ9Rn8oaie0ZOIXCNzb9rFv
 wJI07YXqtKEhgwQDYeeb5p1EDWpXi6pH72QdTxHJ+RwcWMd94Xd00qY3L3OgJVCWpZcORuj6mpu
 +a+0NdWlTqLZAJsCOhrmNi/eFJQHpkt6QWBv9rO9rYAr1fpPCCDabcDF9rnMnfHXPCCjJGNF0Pk
 7spsspqmoRHClOtlmzdt2eJQu4tTk2MC8PAdUGN2YPyaldEBNT5LSakxNm+xwaEPer+lF/A==
X-Received: by 2002:a05:6402:2350:b0:6ba:85c8:9fd3 with SMTP id
 4fb4d7f45d1cf-6be65fd7fa8mr1672759a12.31.1796818358271; Wed, 09 Dec 2026
 04:12:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207152210.417149-1-pvorel@suse.cz>
In-Reply-To: <20261207152210.417149-1-pvorel@suse.cz>
From: Amir Goldstein <amir73il@gmail.com>
Date: Wed, 9 Dec 2026 13:12:27 +0100
X-Gm-Features: Aa3M54oUHH6-iDxS3MQqtbWvZdbVz6M-q9lqvDESAAF_-idd6Q7RkjbII8dEA7M
Message-ID: <CAOQ4uxinC5y0huyCtmhtvkRueN5MVb9pSRVU_2M=cTx58x-biA@mail.gmail.com>
To: Petr Vorel <pvorel@suse.cz>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH 0/3] Remove {name_to,
 open_by}_handle_at() fallbacks
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCA4OjM34oCvUE0gUGV0ciBWb3JlbCA8cHZvcmVsQHN1c2Uu
Y3o+IHdyb3RlOgo+Cj4gSGksCj4KPiBmaXJzdCBmdW5jdGlvbiBhbGlnbiBmYW5vdGlmeSB0ZXN0
cyB3aXRoIHRoZSByZXN0IG9mIExUUCAodXNpbmcgbGFwaS8KPiBmdW5jdGlvbnMpLiBUaGVuIHRo
ZXNlIGZhbGxiYWNrcyBhcmUgcmVtb3ZlZCBkdWUgYmVpbmcgb2xkIGVub3VnaC4KPiBLZWVwaW5n
IGZpcnN0IGNvbW1pdCBzZXBhcmF0ZSBpbiBjYXNlIG9mIHJlbW92YWwgYmVpbmcgcmV2ZXJ0ZWQu
Cj4KCk5vdCB0aGF0IHlvdSBuZWVkIG15IEFDSyBmb3IgdGhlc2Ugc29ydCBvZiBjaGFuZ2VzLCBi
dXQgRldJVwpmb3IgdGhlIGZhbm90aWZ5IHRlc3QgY2hhbmdlcywgeW91IG1heSBhZGQKCkFja2Vk
LWJ5OiBBbWlyIEdvbGRzdGVpbiA8YW1pcjczaWxAZ21haWwuY29tPgoKClRoYW5rcywKQW1pci4K
Cj4gS2luZCByZWdhcmRzLAo+IFBldHIKPgo+IFBldHIgVm9yZWwgKDMpOgo+ICAgZmFub3RpZnk6
IFVzZSBuYW1lX3RvX2hhbmRsZV9hdCgpIGZhbGxiYWNrCj4gICBsYXBpOiBSZW1vdmUge25hbWVf
dG8sb3Blbl9ieX1faGFuZGxlX2F0KCkgZmFsbGJhY2tzCj4gICBSZW5hbWUgbGFwaS9uYW1lX3Rv
X2hhbmRsZV9hdC5oIC0+IHRzdF9hbGxvY2F0ZV9maWxlX2hhbmRsZS5oCj4KPiAgY29uZmlndXJl
LmFjICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDEgLQo+ICAuLi5oYW5kbGVf
YXQuaCA9PiB0c3RfYWxsb2NhdGVfZmlsZV9oYW5kbGUuaH0gfCAyMiArKystLS0tLS0tLS0tLS0t
LS0tCj4gIHRlc3RjYXNlcy9rZXJuZWwvc3lzY2FsbHMvZmFub3RpZnkvZmFub3RpZnkuaCB8ICA0
ICstLS0KPiAgLi4uL2tlcm5lbC9zeXNjYWxscy9mYW5vdGlmeS9mYW5vdGlmeTEzLmMgICAgIHwg
IDUgKy0tLS0KPiAgLi4uL2tlcm5lbC9zeXNjYWxscy9mYW5vdGlmeS9mYW5vdGlmeTE1LmMgICAg
IHwgIDUgKy0tLS0KPiAgLi4uL2tlcm5lbC9zeXNjYWxscy9mYW5vdGlmeS9mYW5vdGlmeTE2LmMg
ICAgIHwgIDUgKy0tLS0KPiAgLi4uL2tlcm5lbC9zeXNjYWxscy9mYW5vdGlmeS9mYW5vdGlmeTIy
LmMgICAgIHwgIDYgKy0tLS0KPiAgLi4uL2tlcm5lbC9zeXNjYWxscy9mYW5vdGlmeS9mYW5vdGlm
eTI3LmMgICAgIHwgIDUgKy0tLS0KPiAgLi4uL25hbWVfdG9faGFuZGxlX2F0L25hbWVfdG9faGFu
ZGxlX2F0MDEuYyAgIHwgIDIgKy0KPiAgLi4uL25hbWVfdG9faGFuZGxlX2F0L25hbWVfdG9faGFu
ZGxlX2F0MDIuYyAgIHwgIDIgKy0KPiAgLi4uL25hbWVfdG9faGFuZGxlX2F0L25hbWVfdG9faGFu
ZGxlX2F0MDMuYyAgIHwgIDIgKy0KPiAgLi4uL29wZW5fYnlfaGFuZGxlX2F0L29wZW5fYnlfaGFu
ZGxlX2F0MDEuYyAgIHwgIDIgKy0KPiAgLi4uL29wZW5fYnlfaGFuZGxlX2F0L29wZW5fYnlfaGFu
ZGxlX2F0MDIuYyAgIHwgIDIgKy0KPiAgMTMgZmlsZXMgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygr
KSwgNDkgZGVsZXRpb25zKC0pCj4gIHJlbmFtZSBpbmNsdWRlL3tsYXBpL25hbWVfdG9faGFuZGxl
X2F0LmggPT4gdHN0X2FsbG9jYXRlX2ZpbGVfaGFuZGxlLmh9ICg1OSUpCj4KPiAtLQo+IDIuNTYu
MQo+CgotLSAKTWFpbGluZyBsaXN0IGluZm86IGh0dHBzOi8vbGlzdHMubGludXguaXQvbGlzdGlu
Zm8vbHRwCg==
