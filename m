Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FED606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 07:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kg2Ytlsk
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 79C183E816E
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 08:54:49 +0100 (CET)
Received: from in-7.smtp.seeweb.it (in-7.smtp.seeweb.it [217.194.8.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id B9DC23C85A4
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 08:54:32 +0100 (CET)
Received: from mta1.migadu.com (out-143.mta1.migadu.com
 [IPv6:2001:41d0:203:375::8f])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-7.smtp.seeweb.it (Postfix) with ESMTPS id 0295A200963
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 08:54:31 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=eEnPisKaHsMp9IQPxKyK6r38psOrZEu3hsJl8/NroAk=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797580470; v=1; x=1798185270;
 b=kg2YtlskDZ/vajnYYW5Ipfjb0kuhA4W4VDM3VCvcVL/pm2QNMFwv55ZVIZcxGDSYXbOszO7q
 Jwmvn3aQGYTSKEeiPMeFcCZfaGFQx62ESeWQwGkWSOGoXyzJTXL0wFmsHWGJmcp6BJSKCnAHG/6
 hjHkvLTPTU27mUJO3dYZI9dc=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id ad67911234ed13cc;
 Fri, 18 Dec 2026 07:54:30 +0000
X-Mizu-Trace-ID: ad67911234ed13cc
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 15:54:22 +0800
From: Li Wang <li.wang@linux.dev>
To: Wake Liu <wakel@google.com>
Message-ID: <ayTmrpQSaN0ZJgwM@linux.dev>
Mail-Followup-To: Wake Liu <wakel@google.com>, Petr Vorel <pvorel@suse.cz>,
 ltp@lists.linux.it, Cyril Hrubis <chrubis@suse.cz>,
 Avinesh Kumar <avinesh.kumar@suse.com>
References: <20261216124254.76970-1-pvorel@suse.cz>
 <20261217145941.1774701-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217145941.1774701-1-wakel@google.com>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-7.smtp.seeweb.it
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
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Petr, Wake,

> On Wed, Dec 16, 2026 at 01:42:53PM +0100, Petr Vorel wrote:
> >  	if ((tst_available_mem() / 1024) < (tmpfs_size * 2))
> >  		tst_brk(TCONF, "No enough memory for tmpfs use");
> >
> > +	/* Put the default first so that test supplied mnt_data can override it */
> >  	if (mnt_data)
> > -		snprintf(buf, buf_size, "%s,size=%uM", mnt_data, tmpfs_size);
> > +		snprintf(buf, buf_size, "size=%uM,%s", tmpfs_size, mnt_data);
> 
> The reordering itself looks good to me. FWIW I checked it on a 4KB
> kernel: "size=32M,nr_blocks=16384" gives 16384 blocks, while the
> current order "nr_blocks=16384,size=32M" gives 8192.
> 
> One concern: once mnt_data overrides the size, the MemAvailable check
> above (from 21c8759f445f) and the "Limiting tmpfs size to %uMB" TINFO
> right below this hunk still use the 32MB default rather than the size
> that actually gets mounted.
> 
> For inode01 with nr_blocks=8192 on 64KB pages, tmpfs is 512MB and the
> test puts ~341MiB into it, but the check only requires 64MB
> MemAvailable (and the log says 32MB). Before 3c212bef5d11 inode01
> required 1GB MemAvailable on tmpfs (dev_min_size = 512).
> 
> Since an empty tmpfs mount does not allocate data pages, the check
> could be done right after mounting, using the real size (building on
> your f_frsize observation on my v2). Something like (compile-tested
> only):
> 
> static void check_tmpfs_mount_size(const char *fs_type)
> {
> 	struct statvfs st;
> 	unsigned long long size_kb;
> 
> 	if (strcmp(fs_type, "tmpfs"))
> 		return;
> 
> 	SAFE_STATVFS(tst_test->mntpoint, &st);
> 
> 	/* size=0 or nr_blocks=0 means unlimited */
> 	if (!st.f_blocks)
> 		return;
> 
> 	size_kb = (unsigned long long)st.f_blocks * (st.f_frsize / 1024);
> 	tst_res(TINFO, "Limiting tmpfs size to %lluMB", size_kb / 1024);
> 
> 	if ((unsigned long long)tst_available_mem() < size_kb * 2)
> 		tst_brk(TCONF, "No enough memory for tmpfs use");
> }
> 
> called in prepare_device() right after context->mntpoint_mounted = 1
> (so that do_cleanup() unmounts it on TCONF), with the check and the
> TINFO removed from limit_tmpfs_mount_size(). That covers the default
> size=, an explicit size= (including %) and nr_blocks= without parsing
> mnt_data, and inode01 on 64KB pages would again require 1GB.

Agreed.

Using statvfs() after mounting seems like a good approach.
It avoids parsing mnt_data ourselves and ensures that both the
memory availability check and the TINFO message reflect the
effective tmpfs size.

Perhaps we could also rename the two functions to better reflect
their respective responsibilities:

  limit_tmpfs_mount_size() -> prepare_tmpfs_mount_options()
  check_tmpfs_mount_size() -> check_tmpfs_memory_requirements()

One minor suggestion: since we're moving the memory check anyway,
could we also make the TCONF message more informative by reporting
both the available memory and the tmpfs size?

Something like:

        available_kb = tst_available_mem();

        if (size_kb > available_kb / 2)
                tst_brk(TCONF,
                        "Not enough memory: %llu KiB available for "
                        "a %llu KiB tmpfs (2x required)",
                        available_kb, size_kb);

This would make it easier to diagnose why a test was skipped.
Using available_kb / 2 would also avoid a potential overflow in
size_kb * 2.

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
