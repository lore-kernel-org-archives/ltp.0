Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F702606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 11:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuTJ6MMv
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 373433E8DDB
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 12:21:41 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 104A33E6133
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 09:40:33 +0100 (CET)
Received: from mail-pg1-x52c.google.com (mail-pg1-x52c.google.com
 [IPv6:2607:f8b0:4864:20::52c])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id DB653140099A
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 09:40:32 +0100 (CET)
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-ce170fb9dd4so312899a12.1
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 00:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797496831; x=1798101631; darn=lists.linux.it;
 h=message-id:date:content-transfer-encoding:content-type:mime-version
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LDN/G7yBbxf0vF3GYxPl7dD5V8x4tDguIH/UwpPuSCc=;
 b=wuTJ6MMvsbCr5LtfNP8UZ9OZFzfOw3YT0TdS8CfL5b5Ch5rluNDkyI9laWYZXrx4M2
 7VM8fFRGOalSkk4rOFNNcJNjRy+wptSpngI/P1dc1AtJnOzSs/ITm6y7HnvtevSG5O12
 +yGeF3xTP0mpTjaTvpDx1Kb8wgFLWMOMvbecpxZz5gY9EHbZdv2O7Ccrg2Ond7fUas56
 MuCtj0wzdYZed5k/qZDjwyQtHzwqwPXS3UDSQlGyh0jGk6mu5nWsgi00yg5jFMr8FSKJ
 GE1RL+pQCTEN2nBME4BE0Y0tyIrMS2wH3kS2JC4y/TEAf+DEkpimaarit2plHBcpUfPC
 BA7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797496831; x=1798101631;
 h=message-id:date:content-transfer-encoding:content-type:mime-version
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LDN/G7yBbxf0vF3GYxPl7dD5V8x4tDguIH/UwpPuSCc=;
 b=DmtoDO9h/sHgX3/AL/yrRqmvP1+BUN0U1EYrPXmtj39/abzTUSP4FJeRlADrzQjRC2
 HJrjlr11nqrASNkqp30RhgqvZ9dkxxH9t6funvzTb6dAYbYNQFqtj5UuDCQi9ov+jy4U
 aNn7pWQ1SYEV0PPHdu3CY+iUdlpM83CFP1QSwX8r+kOgoK2A6N9XLeDz5+4rLVm0Y5Ed
 /rGtlnw0hjCZNmB4EmxQatGz/ZC4mLu89naAd4NReEPqRaUkStVA6y37BTNc22l41uCN
 l8S+h/jPGyikjBbqTqB4jVeQsSejiKzDWGcSeFMtm2yozfNGNPsfh4TkYPptjfBCFZNE
 yQAg==
X-Gm-Message-State: AB4q+uF1ETvFq4dg+XRtFIkVTeh9JJlTAMVCOj2WD3pC8ufbVNVvtMBu
 8LTpxoeQz3wB605B5UoFw215s1vdDwJrQpSQA7/Xwwm5Ij6c5W8TIhZVypCuMb0=
X-Gm-Gg: AZFdTZcTzU+VDjaPeyOAcGoydsxHu+ui6LjFGM/MltqP6o7IiTboI2EnaY0j2YUbb8R
 eUVRqgKZqsoTx3oTHhCononwms73Ggsd0jBfNgWxXwnq5iy6FLuq+5W/3GRRkmKzv7g5WTtsJRu
 7zFto6ln3DzTAi2tB5Qbti2RabXn1aUTOwjGtBDbnQPwS7fnSodWYIcj9UAwkgvWmZJG7aJUtFu
 C8T5OxfYJDQR8G3pm/7eyURXl3QXhQEUnNLjxPXBpj99cigfgpaY6Sj4hOhx0GBO+HeJpaG8COM
 oS4IQKTDtKA0uM/RQ7dwdGqbfDO6NyMD9jC/cMiHqT43Bl3FPX1TZ9hn6wPvoZQgnoIFwHCCc8D
 Qa1k8MkGWnI0L/7EAI7RQBJ+CqdWi30cowCWWPJdXncuLY8woyFJUhgRCDaY4SzNTKUWji4KCjg
 Ixk5QzKmiHpM+G4tPhoH+kMQ0EUBuUMv+WHKbonBm46RZL5fq4DFs42p88ucCdIa9CJoviRCqPV
 FqnP/czMFz2ib2fBuEW6eO+po33EGsRspDP9Q4X0DvhhmmT0ivxovn0WMrBw79pF+F62Hb9aI22
 7ZA4sp2E0pJVwJtvWdZoKni5gUOLGxDsjJm5XzKN557a+jdS
X-Received: by 2002:a17:90b:17cc:b0:3b4:a90:7f3a with SMTP id
 98e67ed59e1d1-3b97001046amr889611a91.55.1797496831025; 
 Thu, 17 Dec 2026 00:40:31 -0800 (PST)
Received: from [127.0.1.1] ([185.220.238.41]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4ccbsm14803491a91.8.2026.12.17.00.40.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 00:40:30 -0800 (PST)
From: Wang Yibo <szwyb123@gmail.com>
X-Google-Original-From: Wang Yibo <wangyibo@kylinos.cn>
To: ltp@lists.linux.it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:40:26 +0800
Message-ID: <179749682626.4176526.10136628527541234956@wyb-QiTianM425-N000>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Fri, 18 Dec 2026 12:21:13 +0100
Subject: [LTP] tst_fd.c: MS_RDONLY conflict between linux/fs.h and glibc
 sys/mount.h on old glibc (residual of #1121)
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

SGksCgpXaGlsZSBidWlsZGluZyB0aGUgTFRQIDIwMjYwOTMwIHJlbGVhc2Ugb24gS3lsaW4gVjEw
IHNlcnZlciAoYWFyY2g2NCwKZ2xpYmMgMi4yOCkgd2UgaGl0IGEgYnVpbGQgZmFpbHVyZSB0aGF0
IGxvb2tzIGxpa2UgYSByZXNpZHVhbCB2YXJpYW50Cm9mIGlzc3VlICMxMTIxIFsxXSwgd2hpY2gg
d2FzIGZpeGVkIGJhY2sgaW4gMjAyNC4gVGhlIHNhbWUgZXJyb3Igd2FzCnJlcG9ydGVkIG9uIHRo
ZSBsaXN0IGF0IHRoYXQgdGltZSBbMl0uCgpUaGUgZmFpbHVyZSAoZ2NjIG1lc3NhZ2VzIGFyZSBs
b2NhbGl6ZWQgdG8gemhfQ04sICLplJnor68iIG1lYW5zICJlcnJvciIpOgoKICAgIEluIGZpbGUg
aW5jbHVkZWQgZnJvbSAvdXNyL2luY2x1ZGUvbGludXgvaW9fdXJpbmcuaDoxMTowLAogICAgICAg
ICAgICAgICAgICAgICBmcm9tIC4uL2luY2x1ZGUvbGFwaS9pb191cmluZy5oOjIxLAogICAgICAg
ICAgICAgICAgICAgICBmcm9tIHRzdF9mZC5jOjIxOgogICAgL3Vzci9pbmNsdWRlL3N5cy9tb3Vu
dC5oOjM1OjM6IOmUmeivr++8mmV4cGVjdGVkIGlkZW50aWZpZXIgYmVmb3JlIG51bWVyaWMgY29u
c3RhbnQKICAgICAgIE1TX1JET05MWSA9IDEsICAvKiBNb3VudCByZWFkLW9ubHkuICAqLwogICAg
ICAgXgogICAgbWFrZVsxXTogKioqIFsuLi9pbmNsdWRlL21rL3J1bGVzLm1rOjE477yadHN0X2Zk
Lm9dIOmUmeivryAxCgpUaGUgcmVsZXZhbnQgY29uZmlndXJlIHJlc3VsdHMgb24gdGhpcyBtYWNo
aW5lOgoKICAgIGNoZWNraW5nIGZvciBsaW51eC9pb191cmluZy5oLi4uIHllcwogICAgY2hlY2tp
bmcgZm9yIGxpbnV4L21vdW50LmguLi4gbm8KICAgIGNoZWNraW5nIGZvciBmc29wZW4uLi4gbm8K
ClRoZSBpbmNsdWRlIGNoYWluIGlzOiB0c3RfZmQuYyAtPiBsYXBpL2lvX3VyaW5nLmggLT4gKGJl
Y2F1c2UKSEFWRV9MSU5VWF9JT19VUklOR19IIGlzIHNldCkgdGhlIHN5c3RlbSA8bGludXgvaW9f
dXJpbmcuaD4sIHdoaWNoCmluY2x1ZGVzIDxsaW51eC9mcy5oPiBhbmQgYnJpbmdzIGluIHRoZSBN
U18qIG1hY3Jvcy4gTWVhbndoaWxlLCB3aXRoCkhBVkVfRlNPUEVOIGFuZCBIQVZFX0xJTlVYX01P
VU5UX0ggYm90aCB1bnNldCwgdGhlICNlbHNlIGJyYW5jaCBvZgpsYXBpL2ZzbW91bnQuaCBpbmNs
dWRlcyBnbGliYydzIDxzeXMvbW91bnQuaD4sIHdob3NlICJNU19SRE9OTFkgPSAxIgplbnVtIG1l
bWJlciBpcyB0aGVuIGJyb2tlbiBieSB0aGUgbWFjcm8uCgpUaGlzIGlzIHRoZSBzYW1lIGNvbmZs
aWN0IGFzICMxMTIxIGFuZCB0aGUgMjAyNCByZXBvcnQgWzJdLCB3aGljaCB3ZXJlCmFkZHJlc3Nl
ZCBieToKCiAgLSAxMjg2N2MwZDY0MjggKCJsYXBpL2lvX3VyaW5nOiBGaXggb24gb2xkZXIgZGlz
dHJvcyIpOiByZW1vdmVkIHRoZQogICAgZGlyZWN0IDxsaW51eC9mcy5oPiBpbmNsdWRlIGZyb20g
bGFwaS9pb191cmluZy5oCiAgLSA5NzkzYzg5MmQ0ZDIgKCJsYXBpL2ZzbW91bnQ6IEZ1cnRoZXIg
Zml4IGhlYWRlciBjb25mbGljdCBvbiBvbGQKICAgIGRpc3Ryb3MiLCBGaXhlczogIzExMjEpOiBn
dWFyZGVkIHRoZSBmc21vdW50LmggaW5jbHVkZXMKCkhvd2V2ZXIsIG5laXRoZXIgY292ZXJzIHRo
ZSBwYXRoIHdoZXJlIHRoZSBzeXN0ZW0gPGxpbnV4L2lvX3VyaW5nLmg+Cml0c2VsZiBwdWxscyBp
biA8bGludXgvZnMuaD4uIEN1cnJlbnQgbWFzdGVyJ3MgaW5jbHVkZS9sYXBpL2lvX3VyaW5nLmgK
c3RpbGwgaGFzOgoKICAgICNpZmRlZiBIQVZFX0xJTlVYX0lPX1VSSU5HX0gKICAgICNpbmNsdWRl
IDxsaW51eC9pb191cmluZy5oPgogICAgI2VuZGlmCgpTbyBvbiBhIHN5c3RlbSB3aXRoIGFuIG9s
ZCBnbGliYyAoYmVmb3JlIHRoZSBoZWFkZXIgY29vcmRpbmF0aW9uIGZpeDoKZ2xpYmMgMi4zNyBj
b21taXQgNzc0MDU4ZDcyOSAibGludXg6IEZpeCBzeXMvbW91bnQuaCB1c2FnZSB3aXRoIGtlcm5l
bApoZWFkZXJzIiwgYmFja3BvcnRlZCB0byAyLjM2IGFuZCBzb21lIGRpc3Ryb3MpIGFuZCBrZXJu
ZWwtaGVhZGVycyB3aG9zZQo8bGludXgvaW9fdXJpbmcuaD4gaW5jbHVkZXMgPGxpbnV4L2ZzLmg+
IHdpdGggdGhlIE1TXyogbWFjcm9zLCB0aGUKY29uZmxpY3Qgc3RpbGwgdHJpZ2dlcnMuIERpc3Ry
b3Mgd2hvc2UgZ2xpYmMgY2FycmllcyB0aGUgY29vcmRpbmF0aW9uCmZpeCAoZXZlbiBvbiAyLjMx
KSBhcmUgbm90IGFmZmVjdGVkLgoKV291bGQgaXQgbWFrZSBzZW5zZSB0byBndWFyZCB0aGlzIHBh
dGggYWxvbmcgdGhlIGxpbmVzIG9mIHdoYXQKOTc5M2M4OTJkNGQyIGRpZCBmb3IgZnNtb3VudC5o
LCBvciB0byBhZGp1c3QgdGhlIGluY2x1ZGUgb3JkZXIgc28gdGhhdApnbGliYydzIDxzeXMvbW91
bnQuaD4gaXMgcGFyc2VkIGJlZm9yZSB0aGUga2VybmVsIGhlYWRlcnMgZGVmaW5lIHRoZQpNU18q
IG1hY3Jvcz8gQXMgYSB3b3JrYXJvdW5kIHdlIGN1cnJlbnRseSBidWlsZCB3aXRoCmFjX2N2X2hl
YWRlcl9saW51eF9pb191cmluZ19oPW5vLCB3aGljaCBmb3JjZXMgdGhlIHZlbmRvcmVkIGZhbGxi
YWNrCmluIGxhcGkvaW9fdXJpbmcuaC4KCldlIGNhbiB0cnkgYSBwYXRjaCBpZiB0aGVyZSBpcyBp
bnRlcmVzdC4KClsxXSBodHRwczovL2dpdGh1Yi5jb20vbGludXgtdGVzdC1wcm9qZWN0L2x0cC9p
c3N1ZXMvMTEyMQpbMl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbHRwL1phYWVabWc4bWkyZFdW
UG5AeXVraS8KClRoYW5rcywKV2FuZyBZaWJvIDx3YW5neWlib0BreWxpbm9zLmNuPgoKCi0tIApN
YWlsaW5nIGxpc3QgaW5mbzogaHR0cHM6Ly9saXN0cy5saW51eC5pdC9saXN0aW5mby9sdHAK
