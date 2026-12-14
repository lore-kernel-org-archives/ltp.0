Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB755606A32F
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BlHmV3j7
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 2D2FC3EAD18
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 03:10:36 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 9E5F23E9B42
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 03:10:21 +0100 (CET)
Received: from mta0.migadu.com (out-179.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::b3])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 3F5931A00354
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 03:10:18 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=3zhrzYVhrsFfXAJ5fDW+4m9Gx0l8wQSxGIwakmkdFlU=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797214217; v=1; x=1797819017;
 b=BlHmV3j7RZQPzkEPEDMY/DZ+B+deuzM4RhzFRypGFi5uVpzbETW5Bucpaca2sbofkhhxzdYP
 ORJPQD3QgZ8I5pQ22A3BMt7VI5S5JQkkR3AqOA6AwhKCeAfGMsUKp4YgxsIKwhZ1sF8t5AMYZfe
 Z0OKJ0eqOh4ZGXoe+eaedCJg=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id df7a7c83ec6a03ff;
 Mon, 14 Dec 2026 02:10:16 +0000
X-Mizu-Trace-ID: df7a7c83ec6a03ff
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 10:10:10 +0800
From: Li Wang <li.wang@linux.dev>
To: Huaisheng Ye <yehuaisheng@open-hieco.net>, kasong@tencent.com
Message-ID: <ax9QAo9GQYSYxgGK@linux.dev>
Mail-Followup-To: Huaisheng Ye <yehuaisheng@open-hieco.net>,
 kasong@tencent.com, Martin Doucha <mdoucha@suse.cz>,
 Avinesh Kumar <avinesh.kumar@suse.com>, ltp@lists.linux.it
References: <20261209084053.376873-1-avinesh.kumar@suse.com>
 <axpw7c4wbEnOLQ7t@linux.dev>
 <f6e50ea8-990e-46fb-8e93-7b9babf60ac5@suse.cz>
 <axvS6ZJy0ONpUwbS@linux.dev>
 <34493a7b-5146-4f55-8cb3-dbf519858545@open-hieco.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <34493a7b-5146-4f55-8cb3-dbf519858545@open-hieco.net>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] process_madvise01: Flush child's CPU before
 reclaiming its memory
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

SHVhaXNoZW5nIFllIHdyb3RlOgoKPiA+ID4gPiA+IC0tLSBhL3Rlc3RjYXNlcy9rZXJuZWwvc3lz
Y2FsbHMvcHJvY2Vzc19tYWR2aXNlL3Byb2Nlc3NfbWFkdmlzZTAxLmMKPiA+ID4gPiA+ICsrKyBi
L3Rlc3RjYXNlcy9rZXJuZWwvc3lzY2FsbHMvcHJvY2Vzc19tYWR2aXNlL3Byb2Nlc3NfbWFkdmlz
ZTAxLmMKPiA+ID4gPiA+IEBAIC00Myw2ICs0MywxNCBAQCBzdGF0aWMgdm9pZCBjaGlsZF9hbGxv
Yyh2b2lkKQo+ID4gPiA+ID4gICAgCW1lbXNldCgqZGF0YV9wdHIsICdhJywgTUVNX0NISUxEKTsK
PiA+ID4gPiA+ICsJLyoKPiA+ID4gPiA+ICsJICogRnJlc2hseSB0b3VjaGVkIGZvbGlvcyB3YWl0
IGluIHRoaXMgQ1BVJ3MgbHJ1X2FkZCBiYXRjaCBhbmQgYXJlIG5vdAo+ID4gPiA+ID4gKwkgKiBv
biB0aGUgTFJVIHlldCwgc28gcHJvY2Vzc19tYWR2aXNlKCkgc2tpcHMgdGhlbS4gSXRzIG93bgo+
ID4gPiA+ID4gKwkgKiBscnVfYWRkX2RyYWluKCkgb25seSBmbHVzaGVzIHRoZSBjYWxsZXIncyBD
UFUsIGhlbmNlIGRyYWluIG91cnMuCj4gPiA+ID4gPiArCSAqLwo+ID4gPiA+ID4gKwlpZiAobWFk
dmlzZSgqZGF0YV9wdHIsIE1FTV9DSElMRCwgTUFEVl9DT0xEKSkKPiA+ID4gPiA+ICsJCXRzdF9i
cmsoVEJST0sgfCBURVJSTk8sICJtYWR2aXNlKE1BRFZfQ09MRCkgZmFpbGVkIik7Cj4gPiA+ID4g
PiArCj4gPiA+ID4gTUFEVl9DT0xEIHdhcyBpbnRyb2R1Y2VkIGluIExpbnV4IDUuNC4gU2luY2Ug
TFRQIHN1cHBvcnRzIG9sZGVyIGtlcm5lbHMsCj4gPiA+ID4gSSBpbml0aWFsbHkgd29uZGVyZWQg
d2hldGhlciB0aGlzIG5lZWRlZCBhbiB1bnN1cHBvcnRlZC1hZHZpY2UgY2hlY2suCj4gPiA+ID4g
Cj4gPiA+ID4gT3RoZXJ3aXNlLCB0aGlzIGltcHJvdmVtZW50IGFwcHJvYWNoIGxvb2tzIHNlbnNp
YmxlLgo+ID4gPiA+IAo+ID4gPiA+IENjJ2luZyBIdWFpc2hlbmcgKG1tIGV4cGVydCkgdG8gc2Vl
IGlmIGhlIGhhcyBhbnkgZnVydGhlciBjb21tZW50cy4KPiA+ID4gVGhlIHRlc3QgYWxyZWFkeSBy
ZXF1aXJlcyBrZXJuZWwgdjUuMTArIHNvIHRoZSBtYWR2aXNlKCkgZmxhZyBzdXBwb3J0IGlzCj4g
PiA+IGNvdmVyZWQgdGhlcmUuIEkndmUgYWxzbyB0ZXN0ZWQgaG93IHg4Nl82NCBiZWhhdmVzIHdp
dGggc21hbGwgYnVmZmVyIHdpdGgKPiA+ID4gYW5kIHdpdGhvdXQgdGhlIG1hZHZpc2UoKSBjYWxs
LiBUaGUgY2FsbCBkb2VzIHByZXZlbnQgdGhlIGlzc3VlIHdpdGhvdXQKPiA+ID4gY2F1c2luZyBz
d2FwLW91dCBieSBpdHNlbGYuCj4gPiBHb29kIHBvaW50LCBwYXRjaCBtZXJnZWQsIHRoYW5rcyEK
PiA+IAo+IAo+IFRoaXMgcGF0Y2ggbG9va3MgZ29vZCB0byBtZS4KPiBSZXZpZXdlZC1ieTogSHVh
aXNoZW5nIFllIDx5ZWh1YWlzaGVuZ0BvcGVuLWhpZWNvLm5ldD4KPiAKPiBCdXQgY291bGQgdGhl
IGNoaWxkIHByb2Nlc3MgbWlncmF0ZSB0byBhbm90aGVyIENQVSBiZXR3ZWVuIG1lbXNldCgpIGFu
ZAo+IG1hZHZpc2UoKT8KPiBJZiB0aGF0J3MgcG9zc2libGUsIG1heWJlIHRoZSBjaGlsZCBzaG91
bGQgYmUgcGlubmVkIHRvIGEgc2luZ2xlIENQVS4KPiAKPiBDaGlsZDoKPiDCoCDCoCBzY2hlZF9z
ZXRhZmZpbml0eSgpwqAgwqAvLyBQaW4gY2hpbGQgdG8gYSBzaW5nbGUgQ1BVCj4gwqAgwqAgwqAg
wqAgwqAgfAo+IMKgIMKgIMKgIMKgIMKgIHYKPiDCoCDCoCBtZW1zZXQoKcKgIMKgIMKgIMKgIMKg
IMKgIMKgIC8vIFRvdWNoIG1lbW9yeSwgdGhlbiBmb2xpb3MgZW50ZXIgdGhpcyBDUFUncyBMUlUK
PiBiYXRjaAo+IMKgIMKgIMKgIMKgIMKgIHwKPiDCoCDCoCDCoCDCoCDCoCB2Cj4gwqAgwqAgbWFk
dmlzZShNQURWX0NPTEQpwqAgwqAgLy8gS2VybmVsIGNhbGxzIGxydV9hZGRfZHJhaW4oKSB0byBk
cmFpbiB0aGUKPiBjdXJyZW50IENQVSdzIExSVSBiYXRjaAo+IMKgIMKgIMKgIMKgIMKgIHwKPiDC
oCDCoCDCoCDCoCDCoCB2Cj4gwqAgwqAgVmVyaWZ5IG1lbW9yeSBjb250ZW50cyBhbmQgc3dhcF9h
ZnRlcgoKWW91IG1ha2UgYSB2ZXJ5IGdvb2QgcG9pbnQuIElmIHRoZSBzY2hlZHVsZXIgcHJlZW1w
dHMgYW5kIG1pZ3JhdGVzIHRoZQpjaGlsZCBwcm9jZXNzIHRvIGFub3RoZXIgQ1BVIHJpZ2h0IGlu
IHRoYXQgdGlueSB3aW5kb3cgYmV0d2VlbiBtZW1zZXQoKQphbmQgbWFkdmlzZSgpLCBscnVfYWRk
X2RyYWluKCkgd2lsbCBpbmRlZWQgZmx1c2ggdGhlIHdyb25nIENQVSdzIGZvbGlvX2JhdGNoLAph
bmQgdGhlIHRlc3Qgd2lsbCBzdGlsbCBzcG9yYWRpY2FsbHkgZmFpbC4KCkkgYWdyZWUgdGhhdCBw
aW5uaW5nIHRoZSBjaGlsZCB0byBhIHNpbmdsZSBDUFUgdXNpbmcgc2NoZWRfc2V0YWZmaW5pdHko
KQpiZWZvcmUgdG91Y2hpbmcgdGhlIG1lbW9yeSBpcyB0aGUgc2FmZXN0IHdheSB0byBwcmV2ZW50
IHRoaXMgcmFjZSBjb25kaXRpb24uCgpCZWZvcmUgeW91IHNlbmRpbmcgb3V0IGEgbmV3IHBhdGNo
LCBsZXQncyBDQyBLYWlydWkgU29uZyAoTFJVL1NXQVAgbWFpbnRhaW5lcikKZm9yIGFkdmljZS4K
CkBLYWlydWk6IENvdWxkIHlvdSBwbGVhc2UgY29uZmlybSB3aGV0aGVyIHRoaXMgdXNlci1zcGFj
ZSB3b3JrYXJvdW5kCihwaW5uaW5nIHRoZSB0YXNrIHRvIGEgc2luZ2xlIENQVSB0byBlbnN1cmUg
bWFkdmlzZShNQURWX0NPTEQpIGRyYWlucyB0aGUKY29ycmVjdCBwZXItQ1BVIGxydV9hZGQgYmF0
Y2gpIGlzIHRoZSByZWNvbW1lbmRlZCBhcHByb2FjaCBmb3IgdGhpcwpraW5kIG9mIHRlc3Rpbmcg
c2NlbmFyaW8/CgotLSAKUmVnYXJkcywKTGkgV2FuZwoKLS0gCk1haWxpbmcgbGlzdCBpbmZvOiBo
dHRwczovL2xpc3RzLmxpbnV4Lml0L2xpc3RpbmZvL2x0cAo=
