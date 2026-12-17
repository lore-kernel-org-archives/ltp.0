Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678FF606A31D
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 10:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=QjTIVCr4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=icKE8bDp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1797502750; h=date :
 in-reply-to : mime-version : references : message-id : to : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : cc : content-type :
 content-transfer-encoding : sender : from;
 bh=6WhT0DnIIYYGtaObmK0AHgWtpJj9kUezAcbU3j+6Z3Q=;
 b=QjTIVCr4XWAtYI6w8gE3Al3kUfJMEJtIS06gHpCjvOOrzctjENrj5qE7sceNAXiMU9BHU
 s6qperbh5HUkUAQ7T1dSOLDepxBFS7hYw1If16vrlcAY9E5Owc0HQSNWvVwpNU5VNJd/roP
 G9hmTAilwrXl/6YdP8+bt94M+LaL8JA=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 8D9533E2FCA
	for <ltp@archiver.kernel.org>; Thu, 17 Dec 2026 11:19:10 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it [217.194.8.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1))
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 706473C008D
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 11:18:50 +0100 (CET)
Received: from mail-wr1-x447.google.com (mail-wr1-x447.google.com
 [IPv6:2a00:1450:4864:20::447])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id F0A46600874
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 11:18:49 +0100 (CET)
Received: by mail-wr1-x447.google.com with SMTP id
 ffacd0b85a97d-490c1867460so366627f8f.2
 for <ltp@lists.linux.it>; Thu, 17 Dec 2026 02:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797502729; x=1798107529; darn=lists.linux.it;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=D9w5xzT165yhz2zxTGew6ATvHJbgwrHDdb0d5UH+JOI=;
 b=icKE8bDp7upwOYKxGyQvhvBlpcd7f0NGQ8NAWypzasHrYWLD4cUTCttv+xbTKzLGjn
 zz/l+zQpW+xZYF4DbvoT8tTnvfMDCYat/8tDpifPMN8vS79m1iVa8OJM/4xwZPsHr/7H
 Ynjtc4c6GX04dbG/RERDdZDlkJzc92VzCAezuVBmkpglqQAXbmD+hvZA5/79wK7yU0tm
 FRRRrz6vf7FFiBBbGl0qceYIfouoZSFKsVZ29Low0D6lhL5vVtKykOMjtXyQJPQkK2hu
 qLdTf7Uos+rQhKbI8V51pHUCrm6CuJntImpl9x5/McE2qJArUA6qlotpv+lbN3B5rWJq
 V1kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502729; x=1798107529;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D9w5xzT165yhz2zxTGew6ATvHJbgwrHDdb0d5UH+JOI=;
 b=vAj2FiaTRuxSMANmnPM+6fsA2BJkfoRiv5hUuInPhXk2AqbBvwRBQvmCGsemImpcA0
 PG07+oUznnLA6BRnAHbuDh15OU0jaLdGyUm33KcPxGDRRe9RSyEnK/dZt9edpBvLYTu2
 hyAkSj2f0RJH0cXYcHIdLFA1gboL35LKIlHEUX42sBv43XdeZ7SXr2lH/NMGaMfb1ctV
 7pmlveIhduJdJ235W3Da4dOGZ399HQhSXJOCcfHByzXeM37xaylSxW2zNxjghXy7JQsA
 +CE216sZ/vNE89Y4eDRDfDVVailc3g7bB12BhTWvubzTgdRvcWx/QUG/vgIl5VrFibS2
 Wr0Q==
X-Gm-Message-State: AB4q+uECLcdS+M8WHo2BosdcnW7oCde/1YC3NXZhhyDpzeKQgiRxyfl/
 w/ZtD7gwDi/BF/WTSunf0ic0B/UEa9aJruqlx4pABvll/gT+P3fjGB0aK5s2WCH7/oSrOGu+nfw
 y0mMimiV2KopSA/CyqFwqsyLqd4YFRfe3nfCEwltmPGzVkZbbhSvq9Dhue+2E/emW/zMbxHoKbl
 vEUqBohWbXkFX6sUX12JL2Zs3Z/6l54Ws=
X-Received: from wrwx18.prod.google.com ([2002:a5d:6b52:0:b0:4a3:bf:d56f])
 (user=hmazur job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2992:10b0:492:20e0:f200
 with SMTP id ffacd0b85a97d-4ec1c92ad82mr1907935f8f.14.1797502728612; Thu, 17
 Dec 2026 02:18:48 -0800 (PST)
Date: Thu, 17 Dec 2026 10:18:46 +0000
In-Reply-To: <20261202082138.529331-1-hmazur@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202082138.529331-1-hmazur@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217101846.1362145-1-hmazur@google.com>
To: Linux Test Project <ltp@lists.linux.it>, Cyril Hrubis <chrubis@suse.cz>,
 Petr Vorel <pvorel@suse.cz>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-5.smtp.seeweb.it
X-Virus-Status: Clean
Subject: Re: [LTP] [PATCH v2] sys_cpu_topology02: Drop upper bound on core_id
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Hubert Mazur via ltp <ltp@lists.linux.it>
Reply-To: Hubert Mazur <hmazur@google.com>
Cc: Kazuhiro Inaba <kinaba@google.com>, Wake Liu <wakel@google.com>,
 Hubert Mazur <hmazur@google.com>, Grzegorz Jaszczyk <jaszczyk@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Hi Cyril, Petr, Li,

Gentle ping on v2 now that hackweek is over -- it already has Petr's
Reviewed-by and Tested-by tags and passed the AI review:

  https://lore.kernel.org/ltp/20261202082138.529331-1-hmazur@google.com/

Please let me know if anything else is needed or if it is ready to be
merged.

Thanks,
Hubert

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
