Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5FA606A31D
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 10:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=NeTymPTJ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OoBFwfXO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797243130; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=MaP1XDHIQR+3xZHQ6OVKhEuyFzDhbVffGH0mbPZKW8M=;
 b=NeTymPTJrzEQjQIywOF+B5fHVw2HnOPFR8Tus++9FpX77OflwaBbB7/j0JXKwd1cOMZVB
 qr4tYZoORl1/WSBlq8RR4Lht38n4ts7nbAWDBsRJ/RlTt1OUaPnfB8QhcV9lYaIOpgL2mpY
 17TDqOaZ4i0QrAhLX6z/INOTlEoj5CE=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 8D3223E9AF8
	for <ltp@archiver.kernel.org>; Mon, 14 Dec 2026 11:12:10 +0100 (CET)
Received: from in-2.smtp.seeweb.it (in-2.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 4288E3E9480
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 11:11:50 +0100 (CET)
Received: from mail-oo1-xc48.google.com (mail-oo1-xc48.google.com
 [IPv6:2607:f8b0:4864:20::c48])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-2.smtp.seeweb.it (Postfix) with ESMTPS id D855A600279
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 11:11:49 +0100 (CET)
Received: by mail-oo1-xc48.google.com with SMTP id
 006d021491bc7-71ad06319caso3463050eaf.3
 for <ltp@lists.linux.it>; Mon, 14 Dec 2026 02:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797243108; x=1797847908; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=K0+egRVX9q/9LOy7waq240BBeQowNoUY0HxWF8S6pXA=;
 b=OoBFwfXOL56eFvVMBlykc5w3v9f48LQqtWX2Aal/2vlhjtgSbr14fXjA6wxxyBZb2l
 XvPJilRpygkVdb2hk+LNK9kdLo9PmeOrPmc69p3LndpM5ayZ+sdFLLf2fEJhRz0njvDN
 2vhxzdeC7T18GuM30Cdu+OWDF1amSjtrsP/7SNmQoMdg+IKsFnbN3LZ+oYEkkr1Gny7k
 dDt53vexiVDNOi8EGfPFVNwjDvCJB7ThmKC7wgUZqzY4eYHEySizco318wEgXIr7Irgj
 JQHl4E20wYWNhdTFX3tdYpP0Ft+zwTxstmnm7HsyoKe30/aDyTr55EH7QMrCHIVlksM9
 rGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797243108; x=1797847908;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K0+egRVX9q/9LOy7waq240BBeQowNoUY0HxWF8S6pXA=;
 b=ZCxcYlAD2pBZCjxCCSEL6au/trq7YAvrYwOCHhFuhzyzrSpHmVqQPZY6uHusG2zMPQ
 4XBhUFTHl1kQssRGmB5w3/11pc4vZOOykxqpvIYlDbTDkl8U7vPXHJxkXz1VNs7I1Rxx
 YWLFDN1enf7llOCxx2zE/2eLOJ8FSQWvXVIcefvpvZebQev3Bt5NZsDdA3AZTcMQVY7R
 v8LlubyEJ2JJAdlPYrp4FZjxm6tnOqh2lNTOw122Sf1hcg0JzUZpL+miAY0UupQoPRUk
 vYr+a5h7fmKOuQM66n+txYIzCVWEYS8w/b1Mn8DFD1qClx2KjIr3cD0qtjNEE7YIObsX
 fG/Q==
X-Gm-Message-State: APuU4Z9OdcRCViFAoTcYhhqKQNI0PHdKa4zlyoHa8o9REZ1KuJ8NKo/a
 LQK0qnwFyeOWoo2RDjRuRyiO3HAXoKpRPLuD7qjhiQhiFij44aKdksfejT7ExENBemWTKkYTwrj
 sMRg4JJ7q8CJq9UiqDejQ19P2Fr0XjxLLv8bTSBTECSG4BMPFFrQPoJ8CJ7Dxxmbo88YyirGf4W
 CrV6RcJLmoTY/jFtCOT45Is0ULzQ==
X-Received: from jabep12.prod.google.com
 ([2002:a05:6638:4e0c:b0:624:3efa:b1f9])
 (user=wakel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2d0a:b0:6d8:57bf:57bf
 with SMTP id 006d021491bc7-71c6238e189mr5296420eaf.21.1797243108205; Mon, 14
 Dec 2026 02:11:48 -0800 (PST)
Date: Mon, 14 Dec 2026 10:11:13 +0000
In-Reply-To: <20261205133705.1004549-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205133705.1004549-1-wakel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214101114.1426884-1-wakel@google.com>
To: ltp@lists.linux.it
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-2.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH] ioctl_loop05: Account for backing file
 STATX_DIOALIGN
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
Cc: Wake Liu <wakel@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Cyril, Andrea, Petr,

Gentle ping on this patch:
https://lore.kernel.org/ltp/20261205133705.1004549-1-wakel@google.com/

Please let me know if you have any comments.

Thanks,
Wake

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
