Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D87C606A31F
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:57 +0000 (UTC)
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id 3C0393EA044
	for <ltp@archiver.kernel.org>; Tue, 15 Dec 2026 11:30:56 +0100 (CET)
Received: from in-3.smtp.seeweb.it (in-3.smtp.seeweb.it [217.194.8.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id 237A53E7037
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 10:42:01 +0100 (CET)
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-3.smtp.seeweb.it (Postfix) with ESMTPS id 2B6E21A00242
 for <ltp@lists.linux.it>; Tue, 15 Dec 2026 10:41:58 +0100 (CET)
X-UUID: c134ad82f86b11f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19, REQID:bd6d247c-5157-4e68-a0e2-faf8c77e0ff1, IP:0,
 U
 RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
 N:release,TS:-25
X-CID-META: VersionHash:7db8b62, CLOUDID:a152c1f49322a459547d5e152a17606b,
 BulkI
 D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99|300|350,
 EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
 A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c134ad82f86b11f19a56ed5b684f684d-20261215
X-User: wangyibo@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
 (envelope-from <wangyibo@kylinos.cn>)
 (Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
 with ESMTP id 890281323; Tue, 15 Dec 2026 17:41:51 +0800
From: Wang Yibo <wangyibo@kylinos.cn>
To: ltp@lists.linux.it
Date: Tue, 15 Dec 2026 17:41:48 +0800
Message-Id: <20261215094148.1069245-1-wangyibo@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Virus-Scanned: clamav-milter 1.0.9 at in-3.smtp.seeweb.it
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:30:42 +0100
X-Content-Filtered-By: Mailman/MimeDel 2.1.29
Subject: [LTP] [RFC PATCH] refluxfs: require a minimum number of race
 iterations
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

Hi Andrea, all,

While running the refluxfs reproducer in downstream regression testing,
we noticed that the test can report TPASS on a vulnerable kernel when
the machine is slow or the fuzzy-sync alignment does not converge: the
verdict only depends on the source file surviving the runtime budget,
not on how many race iterations actually ran.

Some numbers from our testing (180 s budget):

  - vulnerable 5.4-based kernel: corruption triggered around iteration
    8200
  - fixed kernel: about 600000 iterations completed within the budget

The attached patch adds a MIN_LOOPS floor (20000, comfortably above the
observed hit point and far below the fixed-kernel throughput). If the
budget expires before the floor is reached, the test reports TBROK
instead of passing, and the TPASS message now includes the executed
loop count so borderline runs are visible in the log.

We verified this with an A/B comparison on a vulnerable 4.19-based
aarch64 kernel: same machine, same LTP build, runtime reduced to 2 s,
four runs per version. The unpatched test reported TPASS in 3 of 4 runs
(the race hit only once, at loop 627); the patched version never passed
falsely, stopping short runs with TBROK instead (e.g. 10747 loops against
the 20000 floor). One such 10747-loop run is below iteration 11345, where
the same kernel corrupted the source file in a default 180 s run, so the
old code would have passed a kernel whose race window had barely been
exercised.

Before sending this as a formal patch, a few questions:

1. Is TBROK the right result for "not enough iterations", or would you
   prefer TCONF / TFAIL?
2. Is a fixed 20000 floor acceptable across architectures, or should it
   scale with the runtime budget?
3. A downstream variant of the reproducer uses multiple racer threads
   plus a few background threads consuming XFS log space (O_DIRECT
   writes + fdatasync + ftruncate loops) to widen the ILOCK-drop window;
   it reproduced the corruption within roughly 1700 rounds. Would such
   a log-pressure helper be welcome in the upstream test, or do you
   prefer to keep the current two-thread fzsync design?
4. For impact demonstration we keep a downstream PoC (derived from the
   Qualys advisory) that reproduces the privilege-escalation effect
   against a copy of /etc/passwd placed on the scratch XFS; the real
   /etc/passwd is never touched. Is there any interest in an optional
   impact-demo phase in LTP, or should the test stay
   corruption-detection only?

Thanks,
Wang Yibo

-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
