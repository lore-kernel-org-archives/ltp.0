Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6F8606A31F
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 02:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=ZseOse1v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gOOZ2Vpv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1798425406; h=date : to :
 message-id : references : mime-version : in-reply-to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=us9Smaja7pi2JT63dwxnXeHdwLhLQ6zsIxnzieUaqtQ=;
 b=ZseOse1vPPX0ZnsLkyqoqjyyAGXV/ygz5uFgminO+t7il7J36XMflJVwaOMX2xSc5U9nD
 Nf9Vnh2TFpNSZYoyW4ajKx8SQA0AHTqYfPSqobYnECSijGIqQlBviO1QJm/zd9UQL4AjPFZ
 bEBHQEYXpitoFue3qFzR4PECkeNKpYY=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 058813D3E89
	for <ltp@archiver.kernel.org>; Mon, 28 Dec 2026 03:36:46 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id D3F383C21B5
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 03:36:25 +0100 (CET)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id 6F73A600296
 for <ltp@lists.linux.it>; Mon, 28 Dec 2026 03:36:19 +0100 (CET)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4f1540b4945so1065248f8f.1
 for <ltp@lists.linux.it>; Sun, 27 Dec 2026 18:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1798425379; x=1799030179; darn=lists.linux.it;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=c9xqKaWDN3g6Ltbwj2O6FqG09dPzmnbeRMdebwtybUY=;
 b=gOOZ2VpvBDx24f1a+tUe0oRiLo/s1dC+/T7N+ULygik+t9Jd8f6SjuRbg/2zUsZSPf
 RrXatlNkisMjqU8+K9gkCrxykJp+rlqWVXOYFEeDDdyqvS06n8+gXCPllxdimDAqCptK
 YOQeMQ7veGmOP2rZPxRP+U/O/H5uidojFks5qiGj7sR2HZ8R5siEqhcx82ASiQP8ORS6
 jgx7d7DohHUovMnbK49mD0w0sTY1YfZUmQtQt6bq4FkA1lrGoRt8YMjPnHfNMVMt0R+a
 dm0Qi7mDAOjWTGP8OjNQb7G+RG6NIOOPu1H1XxIzos//ruHUDqqiqvDojIRo9peiyfok
 Kk2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798425379; x=1799030179;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=c9xqKaWDN3g6Ltbwj2O6FqG09dPzmnbeRMdebwtybUY=;
 b=N0/Wns2aI8A41nfsCFo8YVdSXj1Lt3cObiJwItvre8FSDfTG2SYxuSLpTOccZcYQ86
 anOv1tZQR9x1XZrv6yd9Iuf1v73id1BGeha3JS/jDpyyyHYJr5Qn8mJbalnOgwiIwTXd
 93v3v/4FgLoLQUDPlVmRPf42Zu4KvQQwKJN2zAJ+8fzmnbmVY5D0HsaIBTjzhcpeZDt9
 b+tLYXXA0ZgdPf6C5qb6qA6C1aFgf2RA6id7zcePnCcZYqGAfzwtJ3buezVA0nL1gUdW
 5xW37UpQ7iYeZXD3ki2GdJKroBccEwsCf7p4l6JsnYKCMzpuruWrmjGnb8cOny5d8iiw
 eMqg==
X-Gm-Message-State: AB4q+uHne6I9gPFSXytzQridTcP/MrA5qRkLVlOtgCjf9QkIOP+X5Ogf
 w0vwRs+swk77p1PjIYuaN6fBvERK0J5LP5LGwfKbSNaRsUSkFCkYV+dwpAlbbuBDF2QIvoZg99O
 3PyLiPA==
X-Gm-Gg: AZFdTZdp67ijRxh2GlhLW/OXSwGTOApoeaEg+KW5nT5d/Mh/zIVLZiFjkVtqQYUVWRh
 hJMqWLzzwxfImObkPc4Pwk7RCsQKqmtbL1i6lLJk1ai1yuQmPTxU8Bgf+zhAuutT4ZlGwEJVzyP
 lsGiRfgX8EYiT25qAscV9HlzhPJUHbQ/GbSQKCI06yFAbgUkLj4Xw0DKZ4deXINqd5k2W8i/6q5
 EPf56vS0RADvw2QKE91X2uz1IrXAt6dxfxPjGc3XU4KNsA3Pbs32ofeW3yGFEAbblhf64v3HIXP
 5G2MFaYOEjCbd1SiFRgvFE6Mlxsq72SkmFEJ9dxBewotLKAG/JX0q4p61HTmlRN+ZDTGGnmJoe9
 OFD99tczHCB4QZs9CyEwt1Ln45LdmwlN1DmfDMblgh7Vb/T2JkwOStsVoN2sqjdUAsGjhaG7IDi
 Klt/tX8FrWb5LDpOlRHWvNwr4eW5Hq48Ij3eb6vPGE2W+jKSId0ECioJO6JmImFi7S3pJbvOSvR
 3U822k9OuADloaJ5b4N3OuNCGYbt4Zx/Ma4s7fkdXsu1ebR+VhP5s9MenJf3/1RSjy4SEkNsqE8
 RbAauc01J/55w8qHAU2koAnvkDq1IomsccGyjosvkQSmWl5XPn2YNLWYeyezAN8jdSk4Rf7vplH
 F1QFlrHUp0G/FebDkIT6DJZ+zaxN/nFN9c33UX7mIhax5u1HLOU0pxCVjKhxaa7RSG10o8Q3jWg
 xTwkZVEzSL
X-Received: by 2002:a05:6000:144b:b0:4f1:5f1d:5627 with SMTP id
 ffacd0b85a97d-4f15f1d5c44mr9736064f8f.36.1798425378757; 
 Sun, 27 Dec 2026 18:36:18 -0800 (PST)
Received: from autotest-wegao.qe.prg2.suse.org
 ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef8425c812sm50017410f8f.24.2026.12.27.18.36.18
 for <ltp@lists.linux.it>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 18:36:18 -0800 (PST)
Date: Mon, 28 Dec 2026 02:36:17 +0000
To: ltp@lists.linux.it
Message-ID: <azHLIeRrQuQM9GhX@autotest-wegao.qe.prg2.suse.org>
References: <20261224022759.2726-1-wegao@suse.com> <ay4zKTcEnuHNKadV@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay4zKTcEnuHNKadV@linux.dev>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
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
From: Wei Gao via ltp <ltp@lists.linux.it>
Reply-To: Wei Gao <wegao@suse.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

On Fri, Dec 25, 2026 at 05:11:05PM +0800, Li Wang wrote:
> On Thu, Dec 24, 2026 at 02:27:57AM +0000, Wei Gao via ltp wrote:
> > When tests iterate over multiple filesystems on a block device (such as
> > .all_filesystems =3D 1 in setxattr01), unmounting a filesystem and
> > immediately formatting the next one can race with udev and background
> > probing daemons (e.g. udisks2 or blkid).
> > =

> > Commit d09ba862f5e8 ("tst_mkfs: print short hint when mkfs fails in
> > device busy") noted this issue and added a warning message.
> > =

> > Mitigate this transient failure by retrying tst_cmd() in tst_mkfs_()
> > up to 50 times with a 100ms delay, similar to the retry logic in
> > tst_umount(), giving background probing services time to finish and
> > release the device.
> > =

> > Signed-off-by: Wei Gao <wegao@suse.com>
> > ---
> >  lib/tst_mkfs.c | 11 +++++++++--
> >  1 file changed, 9 insertions(+), 2 deletions(-)
> > =

> > diff --git a/lib/tst_mkfs.c b/lib/tst_mkfs.c
> > index 961ffc091..5b7906664 100644
> > --- a/lib/tst_mkfs.c
> > +++ b/lib/tst_mkfs.c
> > @@ -99,8 +99,15 @@ void tst_mkfs_(const char *file, const int lineno, v=
oid (cleanup_fn)(void),
> >  	tst_resm_(file, lineno, TINFO,
> >  		"Formatting %s with %s opts=3D'%s' extra opts=3D'%s'",
> >  		dev, fs_type, fs_opts_str, extra_opts_str);
> > -	ret =3D tst_cmd(cleanup_fn, argv, "/dev/null", NULL, TST_CMD_PASS_RET=
VAL |
> > -				  TST_CMD_TCONF_ON_MISSING);
> > +
> > +	for (i =3D 0; i < 50; i++) {
> > +		ret =3D tst_cmd(cleanup_fn, argv, "/dev/null", NULL, TST_CMD_PASS_RE=
TVAL |
> > +					  TST_CMD_TCONF_ON_MISSING);
> > +		if (!ret || ret =3D=3D 255)
> > +			break;
> > +
> > +		usleep(100000);
> > +	}
> =

> 50=D7100ms (5s) stalls too long on permanent errors.
> 50=D710ms (500ms) risks a tight exec loop and is too short for slow CI ru=
nners.
> =

> An exponential backoff would handle quick races fast without penalizing r=
eal failures.
> =

> How about starting at 10ms, ~1.5s total:
> =

> 	useconds_t delay =3D 10000; /* 10ms initial delay */
> =

> 	for (i =3D 0; i < 8; i++) {
> 		ret =3D tst_cmd(cleanup_fn, argv, "/dev/null", NULL,
> 			      TST_CMD_PASS_RETVAL | TST_CMD_TCONF_ON_MISSING);
> 		if (!ret || ret =3D=3D 255)
> 			break;
> =

> 		if (i =3D=3D 0) {
> 			tst_resm_(file, lineno, TINFO,
> 				  "mkfs failed with %d, device may be busy, retrying...",
> 				  ret);
> 		}
> =

> 		usleep(delay);
> 		delay =3D MIN(delay * 2, 500000);
> 	}
> =

> WDYT?
Good idea, patchv2 sent.
> =

> -- =

> Regards,
> Li Wang

-- =

Mailing list info: https://lists.linux.it/listinfo/ltp
