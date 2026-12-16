Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70D5606A31D
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 12:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=22eXMc/I;
	dkim=fail reason="signature verification failed" header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6dfzRJz0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=22eXMc/I;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6dfzRJz0
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 119963EA380
	for <ltp@archiver.kernel.org>; Wed, 16 Dec 2026 13:47:20 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id BC04D3E6269
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 13:47:04 +0100 (CET)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 19A8A1A00706
 for <ltp@lists.linux.it>; Wed, 16 Dec 2026 13:47:03 +0100 (CET)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 9A0A01FE6D;
 Wed, 16 Dec 2026 12:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797425222;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ZcLJsMhZYfXgTKJ1J6kjpO1zSMhGKsxChIGakW9Klyw=;
 b=22eXMc/IrlGog5g1ApPjSEZrF4p4qdl8vFZ5s/EBxH3ryQR13548A+2g4LCjboLDs60eCk
 L6p3WEv1IdjOmoLXOrGoXw4TybUEbBswSYsDcjdQtyKV9n4cjJQX7U34gMEppuBqYg0nIW
 419rpXqlcdzafn74hI7+G+8w5g2VnGY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797425222;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ZcLJsMhZYfXgTKJ1J6kjpO1zSMhGKsxChIGakW9Klyw=;
 b=6dfzRJz0KUinjSM+PDJoAjEMcC5KpK+3CDOjo1wBzJZ7Bb9jRCG6mWSrUXd9eV7GcKyb4D
 6szXUgqXLb27msCQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1797425222;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ZcLJsMhZYfXgTKJ1J6kjpO1zSMhGKsxChIGakW9Klyw=;
 b=22eXMc/IrlGog5g1ApPjSEZrF4p4qdl8vFZ5s/EBxH3ryQR13548A+2g4LCjboLDs60eCk
 L6p3WEv1IdjOmoLXOrGoXw4TybUEbBswSYsDcjdQtyKV9n4cjJQX7U34gMEppuBqYg0nIW
 419rpXqlcdzafn74hI7+G+8w5g2VnGY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1797425222;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ZcLJsMhZYfXgTKJ1J6kjpO1zSMhGKsxChIGakW9Klyw=;
 b=6dfzRJz0KUinjSM+PDJoAjEMcC5KpK+3CDOjo1wBzJZ7Bb9jRCG6mWSrUXd9eV7GcKyb4D
 6szXUgqXLb27msCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6756C13505;
 Wed, 16 Dec 2026 12:47:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 3bwYFEaIImtQPAAAD6G6ig
 (envelope-from <pvorel@suse.cz>); Wed, 16 Dec 2026 12:47:02 +0000
Date: Wed, 16 Dec 2026 13:46:57 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Wake Liu <wakel@google.com>
Message-ID: <20261216124657.GB75812@pevik>
References: <20261123123351.1496233-1-wakel@google.com>
 <20261215143238.2954725-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215143238.2954725-1-wakel@google.com>
X-Spamd-Result: default: False [-12.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 MID_RHS_NOT_FQDN(0.50)[]; HAS_REPLYTO(0.30)[pvorel@suse.cz];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; RCPT_COUNT_THREE(0.00)[4];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,imap1.dmz-prg2.suse.org:helo]; 
 REPLYTO_EQ_FROM(0.00)[]
X-Spam-Score: -12.50
X-Spam-Level: 
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] inode01: Resize tmpfs mount when block limit
 is too small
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
Cc: ltp@lists.linux.it, kaleshsingh@google.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Wake Liu,

It looks to me still quite complicated. Therefore I posted a patch which allows
mnt_data to override default tmpfs size. I'm sorry I have forgotten to Cc you.
WDYT?

https://lore.kernel.org/ltp/20261216124254.76970-1-pvorel@suse.cz/T/#t
https://patchwork.kernel.org/project/ltp/list/?series=1245410&state=*

>  testcases/kernel/fs/inode/inode01.c | 62 +++++++++++++++++++++++++++++
...
> +static void setup(void)
> +{
> +	struct statvfs st;
> +	unsigned long long bsize, needed_blocks, needed_mb;
> +	long long avail_kb;
> +	char opts[64];
> +
> +	if (tst_fs_type(MNTPOINT) != TST_TMPFS_MAGIC)
> +		return;
> +
> +	SAFE_STATVFS(MNTPOINT, &st);
> +	bsize = st.f_frsize ? st.f_frsize : st.f_bsize;

IMHO it should be safe just to rely on st.f_frsize.

Looking at shmem_statfs() sets f_bsize to PAGE_SIZE: mm/shmem.c,
it never sets f_frsize.

static int shmem_statfs(struct dentry *dentry, struct kstatfs *buf)
{
	struct shmem_sb_info *sbinfo = SHMEM_SB(dentry->d_sb);

	buf->f_type = TMPFS_MAGIC;
	buf->f_bsize = PAGE_SIZE;
	...

which is tmpfs's .statfs callback.
  ...

Then VFS copies f_bsize into f_frsize in fs/statfs.c:

static int statfs_by_dentry(struct dentry *dentry, struct kstatfs *buf)
{
	int retval;

	if (!dentry->d_sb->s_op->statfs)
		return -ENOSYS;

	memset(buf, 0, sizeof(*buf));
	retval = security_sb_statfs(dentry);
	if (retval)
		return retval;
	retval = dentry->d_sb->s_op->statfs(dentry, buf);
	if (retval == 0 && buf->f_frsize == 0)
		buf->f_frsize = buf->f_bsize;
	return retval;
}

> +	if (!st.f_blocks || !bsize)
> +		return;

Therefore this should be enough:
	if (!st.f_blocks)
 		return;

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
