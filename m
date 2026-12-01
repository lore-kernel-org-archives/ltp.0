Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56016606A320
	for <ltp@archiver.kernel.org>; Tue,  1 Dec 2026 15:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=XkI1Ga8Y;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dZp4k0R1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=YRURpHz7;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=orwLCiK8
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 815C13EA785
	for <ltp@archiver.kernel.org>; Tue,  1 Dec 2026 16:38:10 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it [217.194.8.6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id C26F13EA6D0
 for <ltp@lists.linux.it>; Tue,  1 Dec 2026 16:37:55 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 2C4661400041
 for <ltp@lists.linux.it>; Tue,  1 Dec 2026 16:37:54 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id DFCB22228D;
 Tue,  1 Dec 2026 15:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796139474;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Nk+g1cGgCgTZ0Q8frXtnSKgbakVxMo1w8s6czX2O0FM=;
 b=XkI1Ga8YJb25EvpAsRlyC0Mn3DpGI/5ULmDoFuQ/UXHTxg/Ijltu12BBcd8B5SxVJEcibB
 kph780cs09hrG6aajrsP3Tl92y3IhWBxXWYXtCT5Dm7f9U/Vp0JoYGA2hztQOKsMT1eEc2
 fmjLY3vBfwO9DnPl1QgAkZUNYAf5RWU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796139474;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Nk+g1cGgCgTZ0Q8frXtnSKgbakVxMo1w8s6czX2O0FM=;
 b=dZp4k0R12RIUq8q9bOIOdHf9ySNSPywX2LHsIf3k6tRWwTIVstmL+OnSRPDpYUWB6nmUOP
 G1AUUd+lRGO6aVDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796139473;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Nk+g1cGgCgTZ0Q8frXtnSKgbakVxMo1w8s6czX2O0FM=;
 b=YRURpHz7NrO0nByS7ivi151z2B3CCFS+qp35TeITIeT1GtJwrHVQXbWK0vmcM+AUNaXGqp
 neyQ32LA9vVtokdNibQMdo9BwSir3xGMIefm+S2Nx1jNgSPp907ql6AuQcZE0IWq2EBX3L
 zYguuFAZgrogBEhu1g5pLSgd9Sj7z3o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796139473;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Nk+g1cGgCgTZ0Q8frXtnSKgbakVxMo1w8s6czX2O0FM=;
 b=orwLCiK8Lq4d6SlwkrqDqwmqg5mf15tF7vpNbP6REJLGwZWZM4bft7reUMqGNsD/+vaBPT
 MgYu28SkdccrpYAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3B8B2133F6;
 Tue,  1 Dec 2026 15:37:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id OwsyONDpDmu3RgAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Tue, 01 Dec 2026 15:37:53 +0000
Date: Tue, 1 Dec 2026 16:37:42 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Amir Goldstein <amir73il@gmail.com>
Message-ID: <20261201153742.GA77661@pevik>
References: <20261113175119.455908-1-amir73il@gmail.com>
 <20261201144405.GB70456@pevik>
 <CAOQ4uxiGMqBtwF+gDHbO2LSTVbYB4w2DVOa1Z+G7E_gOLLSf6w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOQ4uxiGMqBtwF+gDHbO2LSTVbYB4w2DVOa1Z+G7E_gOLLSf6w@mail.gmail.com>
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_TLS_ALL(0.00)[]; ARC_NA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 TO_DN_SOME(0.00)[]; MIME_TRACE(0.00)[0:+];
 FREEMAIL_TO(0.00)[gmail.com];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; RCPT_COUNT_FIVE(0.00)[5];
 FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[suse.cz,lists.linux.it,gmail.com];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 FROM_EQ_ENVFROM(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.cz:replyto];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Level: 
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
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
Reply-To: Petr Vorel <pvorel@suse.cz>
Cc: Daehyeon Ko <4ncienth@gmail.com>, Jan Kara <jack@suse.cz>,
 ltp@lists.linux.it
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

PiBPbiBUdWUsIERlYyAxLCAyMDI2IGF0IDM6NDTigK9QTSBQZXRyIFZvcmVsIDxwdm9yZWxAc3Vz
ZS5jej4gd3JvdGU6Cgo+ID4gSGkgQW1pciwKCj4gPiB0aGFua3MgZm9yIHRoZSB0ZXN0LiBMR1RN
LCBJJ2xsIGhhdmUgYSBkZWVwZXIgbG9vayBuZXh0IHdlZWsgKHdlIGhhdmUgaGFja3dlZWsKPiA+
IGluIFNVU0UpLgoKPiA+IC4uLgo+ID4gPiArI2lmIGRlZmluZWQoSEFWRV9OQU1FX1RPX0hBTkRM
RV9BVCkKPiA+IHZlcnkgbml0OiAjaWZkZWYgSEFWRV9OQU1FX1RPX0hBTkRMRV9BVAoKPiA+ID4g
Kwo+ID4gPiArI2Vsc2UKPiA+ID4gKyAgICAgVFNUX1RFU1RfVENPTkYoIlN5c3RlbSBkb2VzIG5v
dCBoYXZlIHJlcXVpcmVkIG5hbWVfdG9faGFuZGxlX2F0KCkgc3VwcG9ydCIpOwoKPiA+IENhbid0
IHdlIHVzZSBuYW1lX3RvX2hhbmRsZV9hdCgpIGZhbGxiYWNrIGZyb20gaW5jbHVkZS9sYXBpL25h
bWVfdG9faGFuZGxlX2F0LmgKPiA+IHRvIHJ1biB0aGUgc3lzY2FsbCBkaXJlY3RseT8gSXQgd2ls
bCBxdWl0IHdpdGggVENPTkYgb24gb2xkIGtlcm5lbHMgd2l0aG91dCB0aGF0Cj4gPiBzeXNjYWxs
LgoKPiBmaW5lIGJ5IG1lLCBidXQgSSBkaWRuJ3QgdGVzdCB0aGlzLgoKKzEsIEknbGwgc2VuZCBh
IGRpZmYgb3IgdjIgbmV4dCB3ZWVrLgoKS2luZCByZWdhcmRzLApQZXRyCgo+IFRoYW5rcywKPiBB
bWlyLgoKLS0gCk1haWxpbmcgbGlzdCBpbmZvOiBodHRwczovL2xpc3RzLmxpbnV4Lml0L2xpc3Rp
bmZvL2x0cAo=
