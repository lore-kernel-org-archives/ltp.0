Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA098606A31A
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 09:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOni83f2
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 85D583E6A50
	for <ltp@archiver.kernel.org>; Mon, 21 Dec 2026 10:58:48 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 62FB13E53D3
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 10:58:33 +0100 (CET)
Received: from mta0.migadu.com (out-206.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::ce])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id A37956001F7
 for <ltp@lists.linux.it>; Mon, 21 Dec 2026 10:58:32 +0100 (CET)
X-Envelope-To: ltp@lists.linux.it
DKIM-Signature: a=rsa-sha256; bh=sOu/7Y0ywwwXbTApwX/7fsrnVS32qpp0PBzX804MsGU=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847111; v=1; x=1798451911;
 b=uOni83f2OaLWaoyIf/+llZv2AN9IrKE+tRJNyaqIJ5c1lVVuh7RJps1beuB6YUBzdMuNrX2r
 q40m2ctXgll3eeeaS/2u3KucalSvPq+y6JWzIz1G4p/IUjnnbW8jkX7nbNJq1XbMB1bS9F6EXvZ
 ip/+8RXV8Tm9jE8BdNX2bDO4=
X-Envelope-To: ltp@lists.linux.it
Received: by smtp.migadu.com with ESMTPS id 3100bf6d837c80b3;
 Mon, 21 Dec 2026 09:58:31 +0000
X-Mizu-Trace-ID: 3100bf6d837c80b3
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-Id: <DNQBM10WT873.U7N081L6XSG4@alps1.migadu.com>
References: <20261218143102.938600-1-wakel@google.com>
In-Reply-To: <20261218143102.938600-1-wakel@google.com>
To: "Wake Liu" <wakel@google.com>, <ltp@lists.linux.it>
From: "Li Wang (Hieco)" <li.wang@linux.dev>
Date: Mon, 21 Dec 2026 09:58:31 +0000
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] lib: Check tmpfs memory requirements after
 mounting
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>


Reviewed-by: Li Wang (Hieco) <li.wang@linux.dev>

-- 
Regards,
Li Wang

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
