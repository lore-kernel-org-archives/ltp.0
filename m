Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F17606A32D
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 18:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=D8s4Vp/6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dCPwlqdP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797617806; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=wSoFyhSCVywMjihsDBHtRsf4xME0UIAowTfDg4hgnpM=;
 b=D8s4Vp/6ye3rQ3zaMeCCBHSJnZIP6JyxsAyKJaRtQASjxYxQyM8lQPEANWc8q8sFOEA45
 ZXVv5N852HmHYYzN1wUxa7pJm/WfGUY0ng9aPsuNYiHo2MofFnqygrQsPAy0Wsu6HmaGqgB
 q78Qt3BYgqLdW+S3vyeUzm2ULMVjV6U=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 0E6FA3E9339
	for <ltp@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:46 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id E9C023C2ABE
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 19:16:24 +0100 (CET)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 66A8C600B32
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 19:16:24 +0100 (CET)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4e8cea62795so498112f8f.0
 for <ltp@lists.linux.it>; Fri, 18 Dec 2026 10:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797617784; x=1798222584; darn=lists.linux.it;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nlTuIHEm54UNbWCFtwfxas3vOu+NMp1T1A8fNRmsgxc=;
 b=dCPwlqdPKmpBuOkIFJZ4yUqueW9IhemNpo9EjV2BfaKf+vzdjjaUPJtBu6MGshzgGC
 x+Ew/w0XGsY8XkubS3lmFN6D2Ry6IUh6HjNIjLf7ywDZjWSuOf45Ueub4h0asE5bD3dg
 qrhRx1tnlQR7xwHOVK8uCMBZriuHF+5MtsBQ3Xb0VNQKGHqhLarUvouE4cI4xa3aW56m
 h/kRWCOoNp2vBoNSf6Sf6UrYeMu2TxUd0FtNKAYmDHbGfHduQn5H2mkm/Gfw6ryP/DCU
 vzHKn9nTqWbX/BvH50kG7hKmELYAIimhhssleY51BQc82dkH12BNJuoXnft6jR0mO1a9
 f5NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617784; x=1798222584;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nlTuIHEm54UNbWCFtwfxas3vOu+NMp1T1A8fNRmsgxc=;
 b=ctZIUkJql9xQz4Y2TbMO7gxQK5lCL0GRguArxoDFEnrdJyLC3wd2DxeCXXLz/zBOlQ
 DyBSXvsm5rvT+QOhyA+vIIaM/UsxEmU8NiBm0SjYCnaXEQKZ1mUBFQYl747CbVgZ9g2c
 fpaEVejpkr5vxVJxFZueueFFk8FfWiJc2dPP2wb8MmLBbxGwv1IPbKmFgZ/iCPblqhMt
 pPEC/el3MBEtHlBhkaFp5Kt9wLm7wJ3+Fej+yHCSpQ9T+nhuYrs3wAh2/M20QBO+OuuR
 dMBcU7of7ZaS7HU2GVZJ4aw1oaz6f2JNjTvoN6zXXkFO1/tbHA127vGblObdLUdURgpO
 Sueg==
X-Gm-Message-State: AB4q+uFO+Q4AVyv96MoVMJlcb+ezT9BmOGUL05RlP9MiY+XhzfqEwV3O
 4eNgZ+R9+iTIplWtiibkSM3bNjtVDBXDzq8XqD/B/yYgoR0Fef2XMWTvSythEheLdNexMTQzvBK
 6ncUAZ7U=
X-Gm-Gg: AZFdTZezuJU5pR+UnogVMavEsK1NryCp+jkbcF5pWeJNsNJ2gbVtbNJRtgWKQfb/abS
 YMCESRozvXeBgOqx9ECPwwQCsH/39/uyh8/EbAtwQh+Z5jQp6dJDAzhTlwCjbCCP3WmJoGP/Q27
 a07xGWebfshxX3QgLnGTjF+ZjZYwq5/IdPgP5uZ+Zw2WDWga2VxC7T2tXph38LQuLjDpY+lWCLB
 UdE8FudGaqm57MoR032jT2ilm1c+FUGuv0o+BZ8eCPip1uQ+5UdwEPFs/ngBQ3FEKboBc7baH2d
 0HllQlHyr8ImD7dr+urc7Wn76MVqlrdTjbYLdhPErFhDTpx2KzI5Y7ktIwBuzOZK+rz2T38WW5S
 4tmzH/xF53cQxC4NBYnjhdMKa1DHn7cEvSWPCjJU3tfAKm196rwQPb/4sa5pA1gYWNSwJFUgTdd
 2CVnBhQ/WuyGXOwjDhLx1E/dHNUlKfiPE5Zw3A+uA0mq9KrmnsNkpjPE2lBnfsvd5/Tlf2Ll2Zv
 /AgRTfU8LKN4sArsambBllBeyJovFN/wV7X6OwP7xWFprub1dFg5iXlcEvANQxDe6WjH92kkIvg
 DEBeGZq6boPXMNC7Ajs2FuFch5AXvmEc+tNAATf2E0tVEEUcPQ==
X-Received: by 2002:a05:6000:238a:b0:4eb:76c1:6857 with SMTP id
 ffacd0b85a97d-4ee53277f8amr1705541f8f.23.1797617783705; 
 Fri, 18 Dec 2026 10:16:23 -0800 (PST)
Received: from localhost ([176.114.240.8]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec982a2dcbsm10647669f8f.57.2026.12.18.10.16.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:16:23 -0800 (PST)
To: wakel@google.com
Date: Fri, 18 Dec 2026 19:16:22 +0100
Message-ID: <179761778078.400997.10468907599363728935.ltpq@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143102.938600-1-wakel@google.com>
References: <20261218143102.938600-1-wakel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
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
From: Avinesh Kumar via ltp <ltp@lists.linux.it>
Reply-To: Avinesh Kumar <avinesh.kumar@suse.com>
Cc: ltp@lists.linux.it
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Wake,

Reviewed-by: Avinesh Kumar <avinesh.kumar@suse.com>

--
Avinesh

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
