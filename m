Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF734606A329
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 15:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=fTnw7z/5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ix/ogEH0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797519609; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=Mf+76f3LXEKaTBgOli/67GeyQfu2C2piemSqyZCiiyo=;
 b=fTnw7z/50XQZa6hjC0f/tZpOmyTMy/wwV5jAm/J5Km9Zw0nbr2VRTeIYkB5cI+td6zbvD
 GO9kl7ZMpOh2oJ6Q2haPOQpEcTUFhdRHEt+fN3000WgsDUR3ocmSzvPo5vdi8YUpHqXho5K
 ImgwgLc8lDEdIttubAlnFH4FWMPRTTg=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 272683E9C2D
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 16:00:09 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 76F3D3E8E26
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:59:47 +0100 (CET)
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com
 [IPv6:2607:f8b0:4864:20::1048])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 0DF1F1A00A42
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 15:59:46 +0100 (CET)
Received: by mail-pj1-x1048.google.com with SMTP id
 98e67ed59e1d1-3b42ebf632cso785409a91.2
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 06:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797519585; x=1798124385; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RDoK/w+m1nXbMXSQTpeDsnUQrvSL8GR84Nlc+udoDG8=;
 b=ix/ogEH0cadsWSToFAbvOsyt/6oSBZLThbY8kR8hVsJ67plY4Er+nfHRt/Oq2fUq5u
 BT3pKt0y9i5TskOpSKXlTn1RAENnEUK8gUufnqZ3681jCnm6WWPDLl9ufrmtGDvbJkNq
 IY8WRrx7YqRAeDJfwAvT1gZZ0h5fYCcFpwPJtO/9ZZvm18QYilaNnWvGXlN3+IvqEnGr
 QzGbQkqTc6sBJLGCpzkNXR+UbR3LjvdPWWhg/nPD+71wA2iXf2Vgi4gmcl/AU8kRuJm2
 yc5nQhrc8iWfmqu+eWm4EMJgMmtwQcHw+wfUZgOLXb16msXfbMBvOGwgQnuncRfRrmnw
 imqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519585; x=1798124385;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RDoK/w+m1nXbMXSQTpeDsnUQrvSL8GR84Nlc+udoDG8=;
 b=tM8pJdskUUMQRfs5h3JHl0tVU0o27vBfr5zs1VjNlRhDKVoFFI+Hc8xFfC5t6yUbYg
 j39cRHKrlM9x9fziH++1eB8Ho7CZpv6Owqb3hq3punOGZvU/cDjaSdssE0Rielqkbi4L
 ZrAHoZRp2KKDFK5ZjLcFTcKIVmwZEOTy9FjYMVdzgnqPdQRfY8OoWWeihURDTxJGRD8M
 ydX2RScO+YODGfbXv/vfwHBWcHKpNQkeZGPykAgKxMsViMGs2t6CWgaX9JFd70o8jfjj
 6i0HhCYTBTFyqBlm21ajUMUMsbNTWSdsQj3GEQDH+y8olykhlIt241mlnOblgoBrvYWF
 Yoxg==
X-Forwarded-Encrypted: i=1;
 AL+hErFN6BQO8H3wXTKvJ43nfzhS6UXGvaWmV1qABYroI9ndvb1ke9mDcW8dyoHtY0MWtG4E2IA=@lists.linux.it
X-Gm-Message-State: AB4q+uEKk7RB4b0Mf+hv9fPNnk/0tnwS69PUzKtq3oOOiOpQk3RQUzT2
 7xJTNdufAWZYUheBPlxWVq6PCZWUK+EP9DGqZuv4H60rtImBOAz/QX358U9qC1XQZJZCZUu7xSA
 gsg==
X-Received: from pjrd23.prod.google.com ([2002:a17:90a:b317:b0:3b9:438d:901b])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2705:b0:3b9:47cb:f674
 with SMTP id 98e67ed59e1d1-3b96ffdfb22mr1503959a91.52.1797519585054; Thu, 17
 Dec 2026 06:59:45 -0800 (PST)
Date: Thu, 17 Dec 2026 14:59:41 +0000
In-Reply-To: <20261216124254.76970-1-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216124254.76970-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217145941.1774701-1-wakel@google.com>
To: Petr Vorel <pvorel@suse.cz>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH 1/2] lib: Allow mnt_data to override default tmpfs
 size
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wake Liu via ltp <ltp@lists.linux.it>
Reply-To: Wake Liu <wakel@google.com>
Cc: Wake Liu <wakel@google.com>, ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Petr,

On Wed, Dec 16, 2026 at 01:42:53PM +0100, Petr Vorel wrote:
>  	if ((tst_available_mem() / 1024) < (tmpfs_size * 2))
>  		tst_brk(TCONF, "No enough memory for tmpfs use");
>
> +	/* Put the default first so that test supplied mnt_data can override it */
>  	if (mnt_data)
> -		snprintf(buf, buf_size, "%s,size=%uM", mnt_data, tmpfs_size);
> +		snprintf(buf, buf_size, "size=%uM,%s", tmpfs_size, mnt_data);

The reordering itself looks good to me. FWIW I checked it on a 4KB
kernel: "size=32M,nr_blocks=16384" gives 16384 blocks, while the
current order "nr_blocks=16384,size=32M" gives 8192.

One concern: once mnt_data overrides the size, the MemAvailable check
above (from 21c8759f445f) and the "Limiting tmpfs size to %uMB" TINFO
right below this hunk still use the 32MB default rather than the size
that actually gets mounted.

For inode01 with nr_blocks=8192 on 64KB pages, tmpfs is 512MB and the
test puts ~341MiB into it, but the check only requires 64MB
MemAvailable (and the log says 32MB). Before 3c212bef5d11 inode01
required 1GB MemAvailable on tmpfs (dev_min_size = 512).

Since an empty tmpfs mount does not allocate data pages, the check
could be done right after mounting, using the real size (building on
your f_frsize observation on my v2). Something like (compile-tested
only):

static void check_tmpfs_mount_size(const char *fs_type)
{
	struct statvfs st;
	unsigned long long size_kb;

	if (strcmp(fs_type, "tmpfs"))
		return;

	SAFE_STATVFS(tst_test->mntpoint, &st);

	/* size=0 or nr_blocks=0 means unlimited */
	if (!st.f_blocks)
		return;

	size_kb = (unsigned long long)st.f_blocks * (st.f_frsize / 1024);
	tst_res(TINFO, "Limiting tmpfs size to %lluMB", size_kb / 1024);

	if ((unsigned long long)tst_available_mem() < size_kb * 2)
		tst_brk(TCONF, "No enough memory for tmpfs use");
}

called in prepare_device() right after context->mntpoint_mounted = 1
(so that do_cleanup() unmounts it on TCONF), with the check and the
TINFO removed from limit_tmpfs_mount_size(). That covers the default
size=, an explicit size= (including %) and nr_blocks= without parsing
mnt_data, and inode01 on 64KB pages would again require 1GB.

If you'd rather keep this series minimal, I'm happy to send this as a
follow-up patch instead. WDYT?

Regards,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
