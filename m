Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029D0606A31A
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 11:11:52 +0000 (UTC)
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id A0C733E9CC4
	for <ltp@archiver.kernel.org>; Fri, 11 Dec 2026 12:11:50 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 25F543E5DD6
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 12:11:35 +0100 (CET)
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com
 [115.124.28.49])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 832446008CE
 for <ltp@lists.linux.it>; Fri, 11 Dec 2026 12:11:31 +0100 (CET)
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.07463804|-1; CH=green;
 DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.0311176-0.000326259-0.968556;
 FP=5566915921354659959|0|0|0|0|-1|-1|-1; HT=maildocker-contentspam033037071049;
 MF=yehuaisheng@open-hieco.net; NM=1; PH=DS; RN=4; RT=4; SR=0;
 TI=SMTPD_---.kLjvjH8_1796987486; 
Received: from 172.18.25.140(mailfrom:yehuaisheng@open-hieco.net
 fp:SMTPD_---.kLjvjH8_1796987486 cluster:ay29) by smtp.aliyun-inc.com;
 Fri, 11 Dec 2026 19:11:27 +0800
Message-ID: <34493a7b-5146-4f55-8cb3-dbf519858545@open-hieco.net>
Date: Fri, 11 Dec 2026 19:11:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Martin Doucha <mdoucha@suse.cz>, Avinesh Kumar <avinesh.kumar@suse.com>,
 ltp@lists.linux.it, li.wang@linux.dev
References: <20261209084053.376873-1-avinesh.kumar@suse.com>
 <axpw7c4wbEnOLQ7t@linux.dev> <f6e50ea8-990e-46fb-8e93-7b9babf60ac5@suse.cz>
 <axvS6ZJy0ONpUwbS@linux.dev>
Content-Language: en-US
From: Huaisheng Ye <yehuaisheng@open-hieco.net>
In-Reply-To: <axvS6ZJy0ONpUwbS@linux.dev>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

CgpPbiAxMi8xMS8yMDI2IDY6MzkgUE0sIExpIFdhbmcgd3JvdGU6Cj4+Pj4gLS0tIGEvdGVzdGNh
c2VzL2tlcm5lbC9zeXNjYWxscy9wcm9jZXNzX21hZHZpc2UvcHJvY2Vzc19tYWR2aXNlMDEuYwo+
Pj4+ICsrKyBiL3Rlc3RjYXNlcy9rZXJuZWwvc3lzY2FsbHMvcHJvY2Vzc19tYWR2aXNlL3Byb2Nl
c3NfbWFkdmlzZTAxLmMKPj4+PiBAQCAtNDMsNiArNDMsMTQgQEAgc3RhdGljIHZvaWQgY2hpbGRf
YWxsb2Modm9pZCkKPj4+PiAgICAJbWVtc2V0KCpkYXRhX3B0ciwgJ2EnLCBNRU1fQ0hJTEQpOwo+
Pj4+ICsJLyoKPj4+PiArCSAqIEZyZXNobHkgdG91Y2hlZCBmb2xpb3Mgd2FpdCBpbiB0aGlzIENQ
VSdzIGxydV9hZGQgYmF0Y2ggYW5kIGFyZSBub3QKPj4+PiArCSAqIG9uIHRoZSBMUlUgeWV0LCBz
byBwcm9jZXNzX21hZHZpc2UoKSBza2lwcyB0aGVtLiBJdHMgb3duCj4+Pj4gKwkgKiBscnVfYWRk
X2RyYWluKCkgb25seSBmbHVzaGVzIHRoZSBjYWxsZXIncyBDUFUsIGhlbmNlIGRyYWluIG91cnMu
Cj4+Pj4gKwkgKi8KPj4+PiArCWlmIChtYWR2aXNlKCpkYXRhX3B0ciwgTUVNX0NISUxELCBNQURW
X0NPTEQpKQo+Pj4+ICsJCXRzdF9icmsoVEJST0sgfCBURVJSTk8sICJtYWR2aXNlKE1BRFZfQ09M
RCkgZmFpbGVkIik7Cj4+Pj4gKwo+Pj4gTUFEVl9DT0xEIHdhcyBpbnRyb2R1Y2VkIGluIExpbnV4
IDUuNC4gU2luY2UgTFRQIHN1cHBvcnRzIG9sZGVyIGtlcm5lbHMsCj4+PiBJIGluaXRpYWxseSB3
b25kZXJlZCB3aGV0aGVyIHRoaXMgbmVlZGVkIGFuIHVuc3VwcG9ydGVkLWFkdmljZSBjaGVjay4K
Pj4+Cj4+PiBPdGhlcndpc2UsIHRoaXMgaW1wcm92ZW1lbnQgYXBwcm9hY2ggbG9va3Mgc2Vuc2li
bGUuCj4+Pgo+Pj4gQ2MnaW5nIEh1YWlzaGVuZyAobW0gZXhwZXJ0KSB0byBzZWUgaWYgaGUgaGFz
IGFueSBmdXJ0aGVyIGNvbW1lbnRzLgo+PiBUaGUgdGVzdCBhbHJlYWR5IHJlcXVpcmVzIGtlcm5l
bCB2NS4xMCsgc28gdGhlIG1hZHZpc2UoKSBmbGFnIHN1cHBvcnQgaXMKPj4gY292ZXJlZCB0aGVy
ZS4gSSd2ZSBhbHNvIHRlc3RlZCBob3cgeDg2XzY0IGJlaGF2ZXMgd2l0aCBzbWFsbCBidWZmZXIg
d2l0aAo+PiBhbmQgd2l0aG91dCB0aGUgbWFkdmlzZSgpIGNhbGwuIFRoZSBjYWxsIGRvZXMgcHJl
dmVudCB0aGUgaXNzdWUgd2l0aG91dAo+PiBjYXVzaW5nIHN3YXAtb3V0IGJ5IGl0c2VsZi4KPiBH
b29kIHBvaW50LCBwYXRjaCBtZXJnZWQsIHRoYW5rcyEKPgoKVGhpcyBwYXRjaCBsb29rcyBnb29k
IHRvIG1lLgpSZXZpZXdlZC1ieTogSHVhaXNoZW5nIFllIDx5ZWh1YWlzaGVuZ0BvcGVuLWhpZWNv
Lm5ldD4KCkJ1dCBjb3VsZCB0aGUgY2hpbGQgcHJvY2VzcyBtaWdyYXRlIHRvIGFub3RoZXIgQ1BV
IGJldHdlZW4gbWVtc2V0KCkgYW5kIAptYWR2aXNlKCk/CklmIHRoYXQncyBwb3NzaWJsZSwgbWF5
YmUgdGhlIGNoaWxkIHNob3VsZCBiZSBwaW5uZWQgdG8gYSBzaW5nbGUgQ1BVLgoKQ2hpbGQ6CiDC
oCDCoCBzY2hlZF9zZXRhZmZpbml0eSgpwqAgwqAvLyBQaW4gY2hpbGQgdG8gYSBzaW5nbGUgQ1BV
CiDCoCDCoCDCoCDCoCDCoCB8CiDCoCDCoCDCoCDCoCDCoCB2CiDCoCDCoCBtZW1zZXQoKcKgIMKg
IMKgIMKgIMKgIMKgIMKgIC8vIFRvdWNoIG1lbW9yeSwgdGhlbiBmb2xpb3MgZW50ZXIgdGhpcyBD
UFUncyAKTFJVIGJhdGNoCiDCoCDCoCDCoCDCoCDCoCB8CiDCoCDCoCDCoCDCoCDCoCB2CiDCoCDC
oCBtYWR2aXNlKE1BRFZfQ09MRCnCoCDCoCAvLyBLZXJuZWwgY2FsbHMgbHJ1X2FkZF9kcmFpbigp
IHRvIGRyYWluIHRoZSAKY3VycmVudCBDUFUncyBMUlUgYmF0Y2gKIMKgIMKgIMKgIMKgIMKgIHwK
IMKgIMKgIMKgIMKgIMKgIHYKIMKgIMKgIFZlcmlmeSBtZW1vcnkgY29udGVudHMgYW5kIHN3YXBf
YWZ0ZXIKClRoYW5rcywKSHVhaXNoZW5nIFllCgoKCi0tIApNYWlsaW5nIGxpc3QgaW5mbzogaHR0
cHM6Ly9saXN0cy5saW51eC5pdC9saXN0aW5mby9sdHAK
