Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65DB606A33F
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 14:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WCsSSAf4;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UCNLkn8K;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=WCsSSAf4;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UCNLkn8K
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 528333E7359
	for <ltp@archiver.kernel.org>; Mon,  7 Dec 2026 15:33:36 +0100 (CET)
Received: from in-4.smtp.seeweb.it (in-4.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 735C53E6B74
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 15:33:18 +0100 (CET)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-4.smtp.seeweb.it (Postfix) with ESMTPS id E642E1000459
 for <ltp@lists.linux.it>; Mon,  7 Dec 2026 15:33:17 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 4DAA8343AC;
 Mon,  7 Dec 2026 14:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796653997;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tvyU2QG7h3LJ36BOjSjeZzaHRvMJvgf1tFZRUyIj5jI=;
 b=WCsSSAf49+lVjsmfobCsIxXnGE4Fsco7qa9oUre/gdQHaBtQ3VGAvA/7Aq9jAmhZ2luqTz
 fjzbzuNkumPk6YKEL/FFKcyS4UoWte7tyq/2flfO1ZYqiBpL7p1gIUEGAeviY7K39CtPcs
 C89nfRgQQICaHOfREA6qAjHLU2Sn1kM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796653997;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tvyU2QG7h3LJ36BOjSjeZzaHRvMJvgf1tFZRUyIj5jI=;
 b=UCNLkn8K+mAF2vWAsLnwf5NtmmG3CJDCMT7FmXHj0e92hqlcldsCASa0HgQPtrKmS8Um2+
 yXsx/o/DuArD7jDQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1796653997;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tvyU2QG7h3LJ36BOjSjeZzaHRvMJvgf1tFZRUyIj5jI=;
 b=WCsSSAf49+lVjsmfobCsIxXnGE4Fsco7qa9oUre/gdQHaBtQ3VGAvA/7Aq9jAmhZ2luqTz
 fjzbzuNkumPk6YKEL/FFKcyS4UoWte7tyq/2flfO1ZYqiBpL7p1gIUEGAeviY7K39CtPcs
 C89nfRgQQICaHOfREA6qAjHLU2Sn1kM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1796653997;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tvyU2QG7h3LJ36BOjSjeZzaHRvMJvgf1tFZRUyIj5jI=;
 b=UCNLkn8K+mAF2vWAsLnwf5NtmmG3CJDCMT7FmXHj0e92hqlcldsCASa0HgQPtrKmS8Um2+
 yXsx/o/DuArD7jDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1A1BE134C6;
 Mon,  7 Dec 2026 14:33:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id ekjbOqzDFmvNbQAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Mon, 07 Dec 2026 14:33:17 +0000
Date: Mon, 7 Dec 2026 15:33:15 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Amir Goldstein <amir73il@gmail.com>, Daehyeon Ko <4ncienth@gmail.com>,
 Jan Kara <jack@suse.cz>, ltp@lists.linux.it
Message-ID: <20261207143315.GA407095@pevik>
References: <20261113175119.455908-1-amir73il@gmail.com>
 <20261201144405.GB70456@pevik>
 <CAOQ4uxiGMqBtwF+gDHbO2LSTVbYB4w2DVOa1Z+G7E_gOLLSf6w@mail.gmail.com>
 <20261201153742.GA77661@pevik>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201153742.GA77661@pevik>
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 FREEMAIL_TO(0.00)[gmail.com,suse.cz,lists.linux.it];
 TO_DN_SOME(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 MIME_TRACE(0.00)[0:+];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 ARC_NA(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com];
 RCPT_COUNT_THREE(0.00)[4]; MISSING_XM_UA(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.cz:replyto];
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Level: 
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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
Reply-To: Petr Vorel <pvorel@suse.cz>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

PiA+IE9uIFR1ZSwgRGVjIDEsIDIwMjYgYXQgMzo0NOKAr1BNIFBldHIgVm9yZWwgPHB2b3JlbEBz
dXNlLmN6PiB3cm90ZToKCj4gPiA+IEhpIEFtaXIsCgo+ID4gPiB0aGFua3MgZm9yIHRoZSB0ZXN0
LiBMR1RNLCBJJ2xsIGhhdmUgYSBkZWVwZXIgbG9vayBuZXh0IHdlZWsgKHdlIGhhdmUgaGFja3dl
ZWsKPiA+ID4gaW4gU1VTRSkuCgo+ID4gPiAuLi4KPiA+ID4gPiArI2lmIGRlZmluZWQoSEFWRV9O
QU1FX1RPX0hBTkRMRV9BVCkKPiA+ID4gdmVyeSBuaXQ6ICNpZmRlZiBIQVZFX05BTUVfVE9fSEFO
RExFX0FUCgo+ID4gPiA+ICsKPiA+ID4gPiArI2Vsc2UKPiA+ID4gPiArICAgICBUU1RfVEVTVF9U
Q09ORigiU3lzdGVtIGRvZXMgbm90IGhhdmUgcmVxdWlyZWQgbmFtZV90b19oYW5kbGVfYXQoKSBz
dXBwb3J0Iik7Cgo+ID4gPiBDYW4ndCB3ZSB1c2UgbmFtZV90b19oYW5kbGVfYXQoKSBmYWxsYmFj
ayBmcm9tIGluY2x1ZGUvbGFwaS9uYW1lX3RvX2hhbmRsZV9hdC5oCj4gPiA+IHRvIHJ1biB0aGUg
c3lzY2FsbCBkaXJlY3RseT8gSXQgd2lsbCBxdWl0IHdpdGggVENPTkYgb24gb2xkIGtlcm5lbHMg
d2l0aG91dCB0aGF0Cj4gPiA+IHN5c2NhbGwuCgo+ID4gZmluZSBieSBtZSwgYnV0IEkgZGlkbid0
IHRlc3QgdGhpcy4KCj4gKzEsIEknbGwgc2VuZCBhIGRpZmYgb3IgdjIgbmV4dCB3ZWVrLgoKSW4g
dGhlIGVuZCBJIG1lcmdlZCBhcyBpcyBhbmQgc2VuZCBhIHNlcGFyYXRlIHBhdGNoIHdoaWNoIGVu
YWJsZXMgaXQKKGNsZWFuZXIgc29sdXRpb24pLgoKVGhhbmtzIGZvciB0aGlzIHRlc3QhCgpLaW5k
IHJlZ2FyZHMsClBldHIKCj4gS2luZCByZWdhcmRzLAo+IFBldHIKCj4gPiBUaGFua3MsCj4gPiBB
bWlyLgoKLS0gCk1haWxpbmcgbGlzdCBpbmZvOiBodHRwczovL2xpc3RzLmxpbnV4Lml0L2xpc3Rp
bmZvL2x0cAo=
