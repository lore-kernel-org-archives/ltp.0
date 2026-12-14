Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00336606A31D
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 09:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=ofQz8qrH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MTO7rN/3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797241365; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=j2iPEoN74n/WMUdnWasXgAXm8nUqXeaQdFdl07mH9hs=;
 b=ofQz8qrHwKFRipnpxT8Lm/2AmbV0s9GIL3YhCn4hr3H7fPC5QFQMcCkHOv5mtyf4A/EXc
 +puX4egtyccdamKHioOKomrL2vToYtm+jlrXBU0FLfThzV7cvpKH/5MB7/mphEswN4MF9LV
 nAuFNNLqeat3d4DXREWOiHWrPKj5vx8=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 261663E2647
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 10:42:45 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 3A7723E2647
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 10:42:23 +0100 (CET)
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 873BA6005D4
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 10:42:22 +0100 (CET)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso2344042f8f.1
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 01:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797241342; x=1797846142; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mdzMwzoV05CeXWa4srmW39Gk2LlRo+QoizZfVRar6i8=;
 b=MTO7rN/3yvqQrY6GrGCMMuRiP/Bumpw2TwoBwTMiivTF9ogqNum6LjAAEZ8EOeMq3Q
 YbsiVwWviGYJnbfKU+UXUgS3k+gBy2hdHoIXJ3oEnclROoaq0z5Vo/MRZ9ui0nUpVecM
 daw1DE+VQR2pWLLQ8jKHZrhvxsq4YPNiRlHH3NGeeo5in6Jct75ut8I0aaSVdsiuHN1M
 qW2hwX9fEAlCylaEqrkAXca8cMb+EmGS9TJzfUVW5s8+eCpWyKm/j+88l94NkbLn2QAd
 2xYDnChRetvUiE+SMPB/SOogwI479FqXuOSSFcEr7zniB9CYG8lIpjI296fM068Qh6kP
 SrCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797241342; x=1797846142;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mdzMwzoV05CeXWa4srmW39Gk2LlRo+QoizZfVRar6i8=;
 b=ZdOO3AbPJtMxMB00My4SPPVVO/xzdF9ro3NKccnpvqJPiivrFH4g7E3ZnB93C9MnsQ
 IaGcR60wLAXcdEcmBAjzUzYqGuGpZzorNXGhNrMU1PUss4o6rNkIReyVmbjERjVKDnQz
 lhyrw8PL4bPmPgTBSOaMfhUFjmlM6cPiyVW4cJqs/pBiWbftTHK6J88wLVm1pcPWAGt8
 imP2G7zbXVjB3Jerl9PpZ7VgkdFzl+Wu8ihZ6+yW69P5lGk0lWfLG3S/g6/m1SbqRlCa
 3a4lFiQnEFDKcFWb7/G6/rnY95Hg4qXEdLqNZvwl7C73A4Oio20MVIcAmjhgdAmt1DqX
 TGfg==
X-Gm-Message-State: AB4q+uG1fnyrw42OxiXF6+3pQZQNi9NGcrvY9yaDG12qwEWhNKQrG4P4
 XJaKv3TfPiTexnJyOWbqmIlTnMm6KvkRIh+Vl09YooSqmvW9Si21vPEf4pBQBqUqQis=
X-Gm-Gg: AZFdTZdPJDIa/XERmOlM+u4qGOati2kiZx+mAEFK7KnAHe3GPc34u+zjnNSL6vfs1V2
 V479/OL1L10hy272Udhx50zifW1fzmJMa+EsNSfpJmlJpFPYN2FXIWk+q9qlPEv3LYRGBDDzPys
 /PyfQzBVvuTja+8gVOm0ZuC9DNC/P2IPjZoHLZNH0fB7I5CuJ8uknUOe+GcRRK9efLOnyNScy2Q
 DLpWk1eJGeU5VkIq4gWQdxADvC9PlN+zFznI1NRCFpybFFtrhZNQCoRB3u5yZy2D5DxGRPJMATo
 +qJiPYKHiFTjTt5L5e8SFOHLpTEoSuB0ipx8kl1EqcLUPnZnQRfuEoWdbOxYYyAVI8m+GCPdCOE
 Bcox2CBNBEBYRiNCJ9NA9U64c8q7CLx9pm0B9atkLOSu7KKbRKe/EoE9of0frcgyxCwRItopkFT
 KBf2hT5Pr+Yw+8rbTIzdcHryPEpEwWb4TMGrSXfX7dV2Fam90Zm8BVbFxQHtMWs75Blj8jV/xFx
 74WqP0CUeoyiz7Fae57ydpltdWgkg+BVDH5RE8nt0CUkfo3m95NMF9qD3Qzp6/MPtDmu1MLTOnv
 /bf8xLB+IK1TBHOHaU0R/N6V+4SY
X-Received: by 2002:a5d:5d01:0:b0:4e2:96e7:3480 with SMTP id
 ffacd0b85a97d-4e5587fe38amr10362264f8f.22.1797241341723; 
 Mon, 14 Dec 2026 01:42:21 -0800 (PST)
Received: from localhost ([176.114.240.8]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a1518b4sm7879658f8f.1.2026.12.14.01.42.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 01:42:21 -0800 (PST)
To: wakel@google.com
Date: Mon, 14 Dec 2026 10:42:20 +0100
Message-ID: <179724133797.57441.8842099368956458814.ltpq@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123123351.1496233-1-wakel@google.com>
References: <20261119134825.294248-1-wakel@google.com>
 <20261123123351.1496233-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] lib/tst_test.c: Scale default tmpfs size with
 filesystem block size
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Avinesh Kumar via ltp <ltp@lists.linux.it>
Reply-To: Avinesh Kumar <avinesh.kumar@suse.com>
Cc: ltp@lists.linux.it, kaleshsingh@google.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Wake,

> When .dev_min_size is not set, limit_tmpfs_mount_size() mounts tmpfs
> with a fixed 32MB size limit. Because tmpfs allocates space in whole
> filesystem blocks (kernel PAGE_SIZE), 32MB provides 8192 blocks with
> 4KB pages, but only 2048 blocks with 16KB pages and 512 blocks with
> 64KB pages.
>
> After commit 3c212bef5d11 ("inode01: Drop redundant 512MB dev_min_size
> requirement"), inode01 creates 5460 non-empty files in parallel across
> 5 workers and fails with ENOSPC on tmpfs when the kernel uses 16KB or
> 64KB pages.
>
> Query the actual tmpfs block size via memfd_create() and fstatvfs()
> (falling back to getpagesize() when unavailable) rather than deriving
> it from getpagesize(), as the kernel page size can also differ from the
> page size reported to userspace. Scale the default 32MB limit by
> MAX(block_size / 4096, 1) to keep a consistent 8192-block budget across
> all page configurations.
>
> Fixes: 21c8759f445f ("lib: adjust the tmpfs size according to .dev_min_size and MemAvailable")
> Fixes: 3c212bef5d11 ("inode01: Drop redundant 512MB dev_min_size requirement")
> Suggested-by: Avinesh Kumar <avinesh.kumar@suse.com>
> Signed-off-by: Wake Liu <wakel@google.com>
> ---
> Context: https://lore.kernel.org/ltp/20261117125658.1743505-1-wakel@google.com/
>
>  lib/tst_test.c | 27 ++++++++++++++++++++++++++-
>  1 file changed, 26 insertions(+), 1 deletion(-)
>
> diff --git a/lib/tst_test.c b/lib/tst_test.c
> index 10ff73397..957635e02 100644
> --- a/lib/tst_test.c
> +++ b/lib/tst_test.c
> @@ -1257,6 +1257,31 @@ int tst_creat_unlinked(const char *path, int flags, mode_t mode)
>  	return fd;
>  }
>  
> +/*
> + * tmpfs allocates space in filesystem blocks (kernel PAGE_SIZE), which may
> + * exceed 4KB or differ from the page size reported to userspace. Query the
> + * actual tmpfs block size via memfd_create() + fstatvfs() so the default
> + * mount size keeps an 8192-block budget across all page configurations.
> + */
> +static unsigned long get_tmpfs_block_size(void)
> +{
> +	struct statvfs st;
> +	int fd = -1;
> +
> +	if (__NR_memfd_create != __LTP__NR_INVALID_SYSCALL)
> +		fd = syscall(__NR_memfd_create, "ltp_tmpfs", 0);
I am not sure if we need memfd probe here.

> +
> +	if (fd >= 0) {
> +		int ret = fstatvfs(fd, &st);
> +
> +		SAFE_CLOSE(fd);
> +		if (!ret && st.f_bsize > 0)
> +			return st.f_bsize;
> +	}
> +
> +	return getpagesize();
> +}
> +
>  static const char *limit_tmpfs_mount_size(const char *mnt_data,
>  		char *buf, size_t buf_size, const char *fs_type)
>  {
> @@ -1266,7 +1291,7 @@ static const char *limit_tmpfs_mount_size(const char *mnt_data,
>  		return mnt_data;
>  
>  	if (!tst_test->dev_min_size)
> -		tmpfs_size = 32;
> +		tmpfs_size = 32 * MAX(get_tmpfs_block_size() / 4096, 1UL);

This changes the default tmpfs size for every .mount_device /
.all_filesystems test without .dev_min_size, not only inode01. On
64KB-page systems it grows to 512MB.

Tests that fill the filesystem now use up to 16x more RAM. For
example, fallocate05 runs tst_fill_fs() on the mount, so with 64K
pages it writes 512MB into tmpfs instead of 32MB.

And the memory check below scales with it:

	if ((tst_available_mem() / 1024) < (tmpfs_size * 2))
		tst_brk(TCONF, "No enough memory for tmpfs use");

It now needs 1GB of MemAvailable with 64K pages instead of 64MB. So
this change might TCONF on smaller machines with 64KB or 16KB pages.

I think we need to limit the fix to inode01.

>  	else
>  		tmpfs_size = tdev.size;
>  

--
Avinesh

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
