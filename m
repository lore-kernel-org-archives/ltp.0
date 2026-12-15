Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D730E606A31D
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 02:11:53 +0000 (UTC)
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 732913EABA7
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 03:11:52 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it [217.194.8.2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id BAC3D3E6B59
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 03:11:35 +0100 (CET)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id BB46560019A
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 03:11:31 +0100 (CET)
X-UUID: d36262e0f82c11f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19, REQID:8be527d5-7b97-4e10-b443-f9d4dcb9a372, IP:0,
 U
 RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
 release,TS:0
X-CID-META: VersionHash:7db8b62, CLOUDID:d325286bad8e85bf8c76c659697d0e25,
 BulkI
 D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:0|15|52|99,
 EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
 A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d36262e0f82c11f19a56ed5b684f684d-20261215
X-User: wangxuewen@kylinos.cn
Received: from [172.30.70.102] [(10.44.16.150)] by mailgw.kylinos.cn
 (envelope-from <wangxuewen@kylinos.cn>)
 (Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
 with ESMTP id 2016374995; Tue, 15 Dec 2026 10:11:23 +0800
Message-ID: <c8b8cad0-6938-4120-aba4-812ee3712fec@kylinos.cn>
Date: Tue, 15 Dec 2026 10:11:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Cyril Hrubis <chrubis@suse.cz>, Xuewen Wang <wangxuewen_ky@163.com>
References: <20261106032929.63222-1-wangxuewen_ky@163.com>
 <ayBBalntASPONuXT@yuki.lan>
From: wangxuewen <wangxuewen@kylinos.cn>
In-Reply-To: <ayBBalntASPONuXT@yuki.lan>
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] syscalls/cachestat05: Add test for permission
 checks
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

CgrlnKggMjAyNi8xMi8xNSAwMzoyMCwgQ3lyaWwgSHJ1YmlzIOWGmemBkzoKPiBIaSEKPj4gK3N0
YXRpYyB2b2lkIHNldHVwKHZvaWQpCj4+ICt7Cj4+ICsJaW50IGZkOwo+PiArCj4+ICsJdWlkID0g
dHN0X2dldF9mcmVlX3VpZCgwKTsKPj4gKwlnaWQgPSB0c3RfZ2V0X2ZyZWVfZ2lkKDApOwo+PiAr
Cj4+ICsJdW1hc2soMCk7Cj4+ICsKPj4gKwkvKiBsZW4gPT0gMCBxdWVyaWVzIHRoZSB3aG9sZSBm
aWxlICovCj4+ICsJY3NfcmFuZ2UtPm9mZiA9IDA7Cj4+ICsJY3NfcmFuZ2UtPmxlbiA9IDA7Cj4+
ICsKPj4gKwlpZiAoY2FjaGVzdGF0KC0xLCBjc19yYW5nZSwgY3MsIDApICE9IC0xKQo+PiArCQl0
c3RfYnJrKFRCUk9LLCAiY2FjaGVzdGF0KC0xKSB1bmV4cGVjdGVkbHkgc3VjY2VlZGVkIik7Cj4g
Cj4gV2hhdCBpcyB0aGUgcHVycG9zZSBvZiB0aGlzIGNoZWNrPyBXZSBhbHJlYWR5IGhhdmUgaW52
YWxpZCBmZCBjaGVja3MgaW4KPiBjaGFjaGVzdGF0MDMuYy4KSGkgQ3lyaWwsCgoKClRoYW5rcyBm
b3IgdGhlIHJldmlldy4gVGhlIGNhbGwgd2FzIGludGVuZGVkIGFzIGFuIGVhcmx5IHN5c2NhbGwK
CmF2YWlsYWJpbGl0eSBwcm9iZSwgYnV0IGl0IGlzIHVubmVjZXNzYXJ5IHNpbmNlIHRoZSBjYWNo
ZXN0YXQoKQoKd3JhcHBlciBhbHJlYWR5IGhhbmRsZXMgRU5PU1lTIHRocm91Z2ggdHN0X3N5c2Nh
bGwoKS4KCgoKVGhlIGludmFsaWQtZmQgY2FzZSBpcyBhbHJlYWR5IGNvdmVyZWQgYnkgY2FjaGVz
dGF0MDMsIHNvIEkgaGF2ZQoKcmVtb3ZlZCB0aGUgY2hlY2sgaW4gdjMuIEkgaGF2ZSBzZW50IHYz
IGZvciB5b3VyIHJldmlldy4KCgoKQmVzdCByZWdhcmRzLAoKWHVld2VuCj4gCj4+ICsJZmQgPSBT
QUZFX09QRU4oRklMRV9SRFdSLCBPX0NSRUFUIHwgT19SRFdSLCAwNjY2KTsKPj4gKwlTQUZFX0NM
T1NFKGZkKTsKPj4gKwo+PiArCWZkID0gU0FGRV9PUEVOKEZJTEVfT1dORUQsIE9fQ1JFQVQgfCBP
X1JEV1IsIDA0MDApOwo+PiArCVNBRkVfQ0xPU0UoZmQpOwo+PiArCVNBRkVfQ0hPV04oRklMRV9P
V05FRCwgdWlkLCAtMSk7Cj4+ICsKPj4gKwlmZCA9IFNBRkVfT1BFTihGSUxFX1JET05MWSwgT19D
UkVBVCB8IE9fUkRPTkxZLCAwNDQ0KTsKPj4gKwlTQUZFX0NMT1NFKGZkKTsKPj4gK30KPiAKPiBU
aGUgcmVzdCBvZiB0aGUgdGVzdCBsb29rcyBmaW5lLgo+IAoKCi0tIApNYWlsaW5nIGxpc3QgaW5m
bzogaHR0cHM6Ly9saXN0cy5saW51eC5pdC9saXN0aW5mby9sdHAK
