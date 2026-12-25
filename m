Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BA2606A31A
	for <ltp@archiver.kernel.org>; Fri, 25 Dec 2026 09:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RxvCA485
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id A59DB3EA415
	for <ltp@archiver.kernel.org>; Fri, 25 Dec 2026 10:11:32 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id ABE1C3E4A81
 for <ltp@lists.linux.it>; Fri, 25 Dec 2026 10:11:15 +0100 (CET)
Received: from out-224.mta0.migadu.com (out-224.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::e0])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (2048 bits)
 server-digest SHA256) (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 1514C1400063
 for <ltp@lists.linux.it>; Fri, 25 Dec 2026 10:11:13 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=PmVS3cAY9Fw1753KbaqFLVbm4AiJH3Jy47dU8wgVQ+0=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798189873; v=1; x=1798794673;
 b=RxvCA485QOzuIvIPqd+xW2uIwMGAvKsiESMTpu+fuAxXZV/7rznMbF17Vnk5tpnrTPWz7Wry
 tXQEfFK4NH8135gQNXPIvSVh7m4bdg/QKQaA4F0rXnkQ+dKOlwSyR92Q5uEI/zpjwTKtkz6HL8o
 z4s+p2oRwkDkH7rdFP+Jx1UE=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id c5761eeac2daf40d;
 Fri, 25 Dec 2026 09:11:12 +0000
X-Mizu-Trace-ID: c5761eeac2daf40d
X-Migadu-Flow: FLOW_OUT
Date: Fri, 25 Dec 2026 17:11:05 +0800
From: Li Wang <li.wang@linux.dev>
To: Wei Gao <wegao@suse.com>
Message-ID: <ay4zKTcEnuHNKadV@linux.dev>
Mail-Followup-To: Wei Gao <wegao@suse.com>, ltp@lists.linux.it
References: <20261224022759.2726-1-wegao@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261224022759.2726-1-wegao@suse.com>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v1] tst_mkfs: Retry mkfs when device is busy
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

T24gVGh1LCBEZWMgMjQsIDIwMjYgYXQgMDI6Mjc6NTdBTSArMDAwMCwgV2VpIEdhbyB2aWEgbHRw
IHdyb3RlOgo+IFdoZW4gdGVzdHMgaXRlcmF0ZSBvdmVyIG11bHRpcGxlIGZpbGVzeXN0ZW1zIG9u
IGEgYmxvY2sgZGV2aWNlIChzdWNoIGFzCj4gLmFsbF9maWxlc3lzdGVtcyA9IDEgaW4gc2V0eGF0
dHIwMSksIHVubW91bnRpbmcgYSBmaWxlc3lzdGVtIGFuZAo+IGltbWVkaWF0ZWx5IGZvcm1hdHRp
bmcgdGhlIG5leHQgb25lIGNhbiByYWNlIHdpdGggdWRldiBhbmQgYmFja2dyb3VuZAo+IHByb2Jp
bmcgZGFlbW9ucyAoZS5nLiB1ZGlza3MyIG9yIGJsa2lkKS4KPiAKPiBDb21taXQgZDA5YmE4NjJm
NWU4ICgidHN0X21rZnM6IHByaW50IHNob3J0IGhpbnQgd2hlbiBta2ZzIGZhaWxzIGluCj4gZGV2
aWNlIGJ1c3kiKSBub3RlZCB0aGlzIGlzc3VlIGFuZCBhZGRlZCBhIHdhcm5pbmcgbWVzc2FnZS4K
PiAKPiBNaXRpZ2F0ZSB0aGlzIHRyYW5zaWVudCBmYWlsdXJlIGJ5IHJldHJ5aW5nIHRzdF9jbWQo
KSBpbiB0c3RfbWtmc18oKQo+IHVwIHRvIDUwIHRpbWVzIHdpdGggYSAxMDBtcyBkZWxheSwgc2lt
aWxhciB0byB0aGUgcmV0cnkgbG9naWMgaW4KPiB0c3RfdW1vdW50KCksIGdpdmluZyBiYWNrZ3Jv
dW5kIHByb2Jpbmcgc2VydmljZXMgdGltZSB0byBmaW5pc2ggYW5kCj4gcmVsZWFzZSB0aGUgZGV2
aWNlLgo+IAo+IFNpZ25lZC1vZmYtYnk6IFdlaSBHYW8gPHdlZ2FvQHN1c2UuY29tPgo+IC0tLQo+
ICBsaWIvdHN0X21rZnMuYyB8IDExICsrKysrKysrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA5IGlu
c2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2xpYi90c3RfbWtm
cy5jIGIvbGliL3RzdF9ta2ZzLmMKPiBpbmRleCA5NjFmZmMwOTEuLjViNzkwNjY2NCAxMDA2NDQK
PiAtLS0gYS9saWIvdHN0X21rZnMuYwo+ICsrKyBiL2xpYi90c3RfbWtmcy5jCj4gQEAgLTk5LDgg
Kzk5LDE1IEBAIHZvaWQgdHN0X21rZnNfKGNvbnN0IGNoYXIgKmZpbGUsIGNvbnN0IGludCBsaW5l
bm8sIHZvaWQgKGNsZWFudXBfZm4pKHZvaWQpLAo+ICAJdHN0X3Jlc21fKGZpbGUsIGxpbmVubywg
VElORk8sCj4gIAkJIkZvcm1hdHRpbmcgJXMgd2l0aCAlcyBvcHRzPSclcycgZXh0cmEgb3B0cz0n
JXMnIiwKPiAgCQlkZXYsIGZzX3R5cGUsIGZzX29wdHNfc3RyLCBleHRyYV9vcHRzX3N0cik7Cj4g
LQlyZXQgPSB0c3RfY21kKGNsZWFudXBfZm4sIGFyZ3YsICIvZGV2L251bGwiLCBOVUxMLCBUU1Rf
Q01EX1BBU1NfUkVUVkFMIHwKPiAtCQkJCSAgVFNUX0NNRF9UQ09ORl9PTl9NSVNTSU5HKTsKPiAr
Cj4gKwlmb3IgKGkgPSAwOyBpIDwgNTA7IGkrKykgewo+ICsJCXJldCA9IHRzdF9jbWQoY2xlYW51
cF9mbiwgYXJndiwgIi9kZXYvbnVsbCIsIE5VTEwsIFRTVF9DTURfUEFTU19SRVRWQUwgfAo+ICsJ
CQkJCSAgVFNUX0NNRF9UQ09ORl9PTl9NSVNTSU5HKTsKPiArCQlpZiAoIXJldCB8fCByZXQgPT0g
MjU1KQo+ICsJCQlicmVhazsKPiArCj4gKwkJdXNsZWVwKDEwMDAwMCk7Cj4gKwl9Cgo1MMOXMTAw
bXMgKDVzKSBzdGFsbHMgdG9vIGxvbmcgb24gcGVybWFuZW50IGVycm9ycy4KNTDDlzEwbXMgKDUw
MG1zKSByaXNrcyBhIHRpZ2h0IGV4ZWMgbG9vcCBhbmQgaXMgdG9vIHNob3J0IGZvciBzbG93IENJ
IHJ1bm5lcnMuCgpBbiBleHBvbmVudGlhbCBiYWNrb2ZmIHdvdWxkIGhhbmRsZSBxdWljayByYWNl
cyBmYXN0IHdpdGhvdXQgcGVuYWxpemluZyByZWFsIGZhaWx1cmVzLgoKSG93IGFib3V0IHN0YXJ0
aW5nIGF0IDEwbXMsIH4xLjVzIHRvdGFsOgoKCXVzZWNvbmRzX3QgZGVsYXkgPSAxMDAwMDsgLyog
MTBtcyBpbml0aWFsIGRlbGF5ICovCgoJZm9yIChpID0gMDsgaSA8IDg7IGkrKykgewoJCXJldCA9
IHRzdF9jbWQoY2xlYW51cF9mbiwgYXJndiwgIi9kZXYvbnVsbCIsIE5VTEwsCgkJCSAgICAgIFRT
VF9DTURfUEFTU19SRVRWQUwgfCBUU1RfQ01EX1RDT05GX09OX01JU1NJTkcpOwoJCWlmICghcmV0
IHx8IHJldCA9PSAyNTUpCgkJCWJyZWFrOwoKCQlpZiAoaSA9PSAwKSB7CgkJCXRzdF9yZXNtXyhm
aWxlLCBsaW5lbm8sIFRJTkZPLAoJCQkJICAibWtmcyBmYWlsZWQgd2l0aCAlZCwgZGV2aWNlIG1h
eSBiZSBidXN5LCByZXRyeWluZy4uLiIsCgkJCQkgIHJldCk7CgkJfQoKCQl1c2xlZXAoZGVsYXkp
OwoJCWRlbGF5ID0gTUlOKGRlbGF5ICogMiwgNTAwMDAwKTsKCX0KCldEWVQ/CgotLSAKUmVnYXJk
cywKTGkgV2FuZwoKLS0gCk1haWxpbmcgbGlzdCBpbmZvOiBodHRwczovL2xpc3RzLmxpbnV4Lml0
L2xpc3RpbmZvL2x0cAo=
