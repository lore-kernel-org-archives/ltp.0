Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043B9606A6B9
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 16:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=J8RT7uZD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GG5+/mQ/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797611027; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=H101j9y2FxI+QJTubyEjwq+UdhrHVJzfHyrGZQeW4+w=;
 b=J8RT7uZDsIMYcQQP+g1Gfxs/exeV5o9EDQm1IfIbhfyhM7Ys9yrd2kTQZoISwNMBHAnJ4
 wT5wr418ld1JBRMpXjFiTE0jSuhJdLtNsIiwJN+o+gep48geaofPNujOX2fKK3UuWjRv35m
 QyGMrcaaj+feAISBP1lI+gwY5NfNxqU=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 5509E3E8DEF
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 17:23:47 +0100 (CET)
Received: from in-6.smtp.seeweb.it (in-6.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 23DFC3C4D7C
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 17:23:28 +0100 (CET)
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-6.smtp.seeweb.it (Postfix) with ESMTPS id 451F41400973
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 17:23:27 +0100 (CET)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so15332845e9.0
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 08:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797611006; x=1798215806; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OwHKdUCt4V8g6sa9M/RhhxWuIWkxlqnckiad/UFWC/k=;
 b=GG5+/mQ/s4VnCyNP+P4S9+Rv+ecXyVlC1y6ypRKAzqPVCxOo5sXsshzLXK6YAURSQn
 pUgsMCT/j+rU+dj0ozM549QBW908RNRMgVdbRjhH1XLcwJzocrIxfzpFvIjWKuORlsfQ
 mhEHufK8OR3Ce5e9rQN+eJAdnmtpyPw1mTKxnEUpXjtuieyxZQcsQ4IjFJaRXUSBRuSo
 Ry3DxhsQtf7RkeR++0GmdLE3jg1xWj9jaWp9UL4TAnDxHjzN48poD4pKJyAAc9iVSzsx
 WpOV7/HzFTz37KPzSv+vnphGpzwPmrNBbPc+OxdMIzVMWTCrdSoN4RjLHam0leL/mC8y
 vQcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611006; x=1798215806;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OwHKdUCt4V8g6sa9M/RhhxWuIWkxlqnckiad/UFWC/k=;
 b=mQwwn6oTEnosmrU2FISWPnH/PcOMFRN314e3oIEIyu4DJepF7UNhToRXqvA+89vlEV
 xibENnCRPw+8+6FULQ2qKSvIC4r+XLxrHmcBGcwtLSLZjyqfRGNBlghsAEi1wGEiLCpA
 +RsiayXqtiTLU1pwv/wqsf+19Q+Lwqt0+GwzKMz6dAkaDmswIt9Xer6oKsvsaR3hPBvX
 8LpMZ9KNWVhWfb7Wfbk8bT1LQSy+1AxEeqvg57Nc8n/tdg0kSJXo4tc3JnpJKpgyYtF8
 mYStv4YYkuZ630l3JySz5a0GnDMB9qnmRTQ4hQkzurEYpBTtlS4S/N2rcsJb7jPHyciQ
 Mhrg==
X-Gm-Message-State: AB4q+uHxn64+t6NOFPj0/n4DesgUmpASHhCgBX9Ycg79KYEOZr+vD+xs
 ayHG7DGyRhncfNnuA6M27ZsI8OzNXG5hwBVDY/WWcnRKtjZoUu45HBBG0MQEzZ36/cg=
X-Gm-Gg: AZFdTZeuIjFnWqTkZYPBgrBawvPr7wEvuxS1Ww3jFSz7fqmh9pIqftm2lTqQwI3VQbD
 lTF/kUTHKW5dBHKNmIe1MgfajreySdapLtxqa09ebe1j05ko9/vvrKV7gh7Oi1fD3XNQXBoi4Je
 bvvj6RO0GMeBr/Ov7foDulzkM6qKQh55aFXkq2593C0ZwLRX4HGTzi1XbRBOmWXzXye2nuvhnGi
 5E5E2k2Who6QHKB3Vzw7rVtIIJx0BxGYdINB6R+FSqlX7gyBDJL9phAkwIeU6FdecFlLhTt2sjg
 /WKIj6Gn5U5UrKNXc2HvC8KpbxgCOpIFsCuU9f4VzQpDzhpgTyPZ0tDU4/FhdOzol61RKSZejWy
 GycZvBCX+vewM4ccMQ4jydwkVJW1Pv7oPoWwcwU2+tqTHe1JpEi7Q4eNNqkrhW6n0rBhPwz9rPz
 o9UawyNI0ryChx9D74Cjiy7vb5e5DDH7CFtn5nrtp+diY2918E4L4PywveylhaCeFp1uEhO2hN1
 vf6tKveSxV6EXEZgaa4h7o+WQWZMluBNbld4NarVMvEuT353GTPd87DhrgZELS/scFtsxGc/dev
 xOHOgqupuDHMpCtxQqO/0++jTtifwDz5NGbZp6QJ9ezlibeOww==
X-Received: by 2002:a05:600c:1f82:b0:4bd:86e1:712c with SMTP id
 5b1f17b1804b1-4bd9e0dbe7fmr112593725e9.27.1797611006200; 
 Fri, 18 Dec 2026 08:23:26 -0800 (PST)
Received: from localhost ([176.114.240.8]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46fbcbdsm26924455e9.4.2026.12.18.08.23.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:23:25 -0800 (PST)
To: pvorel@suse.cz
Date: Fri, 18 Dec 2026 17:23:24 +0100
Message-ID: <179761100317.383295.3685819738776657262.ltpq@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216124254.76970-1-pvorel@suse.cz>
References: <20261216124254.76970-1-pvorel@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-6.smtp.seeweb.it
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
From: Avinesh Kumar via ltp <ltp@lists.linux.it>
Reply-To: Avinesh Kumar <avinesh.kumar@suse.com>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Petr,

Tested-by: Avinesh Kumar <avinesh.kumar@suse.com>
Reviewed-by: Avinesh Kumar <avinesh.kumar@suse.com>
for both patches.

--
Avinesh

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
