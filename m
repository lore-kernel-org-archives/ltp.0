Received: from picard.linux.it (picard.linux.it [213.254.12.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DE7606A32D
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 14:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.linux.it header.i=@lists.linux.it header.a=rsa-sha256 header.s=picard header.b=fqd0u7hD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QlmeQCFv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lists.linux.it;
 i=@lists.linux.it; q=dns/txt; s=picard; t=1796740155; h=to : date :
 message-id : in-reply-to : references : mime-version : subject :
 list-id : list-unsubscribe : list-archive : list-post : list-help :
 list-subscribe : from : reply-to : content-type :
 content-transfer-encoding : sender : from;
 bh=7wOAmWTjNrjfZRIPZuiAoOIUs49g2WnYdG9tS4SbNnk=;
 b=fqd0u7hDVES3oBpPz2O5pwsDrPGAqKrnjGre9kFKIGogoa7OFvu2oNeIi4JRtcXd+orGM
 FbLpdNDUoNcFrO1ia6oEQSJvI93P6+wwgZge49Uzw4Y6woaV3gMeD/6qXzz53UpUVBgYitw
 RNEtBBOU4GH1KfMvx8how4vfoiNwn54=
Received: from picard.linux.it (localhost [IPv6:::1])
	by picard.linux.it (Postfix) with ESMTP id CC8633EA531
	for <ltp@archiver.kernel.org>; Tue,  8 Dec 2026 15:29:15 +0100 (CET)
Received: from in-5.smtp.seeweb.it (in-5.smtp.seeweb.it
 [IPv6:2001:4b78:1:20::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
 (No client certificate requested)
 by picard.linux.it (Postfix) with ESMTPS id F0B383E72D0
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 15:28:39 +0100 (CET)
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by in-5.smtp.seeweb.it (Postfix) with ESMTPS id 6FF606005C5
 for <ltp@lists.linux.it>; Tue,  8 Dec 2026 15:28:39 +0100 (CET)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so41998195e9.1
 for <ltp@lists.linux.it>; Tue, 08 Dec 2026 06:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1796740119; x=1797344919; darn=lists.linux.it;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1/XPGTntLFBVLXGkesziXy6o4e2IrABgVuqxdT5zEWM=;
 b=QlmeQCFvrzoTHVmOFqqYUc7PPxkimwa+Im0vhPw3xLOrEfcirPAN/jynQIlSd8lW7P
 ew66Q0PNaA/7j6xnTlAwLuR1u0O74TTlRVLIGdWiXMolM8kqNa+wK1jF51HcjULHrZpf
 RTXj23w7KKj0AO3QtysRG74i/inpxAyKaWYzK5MHnMEVk8Yt3kQ/36lwcVLDw6HmVS99
 CQCwBCWWwom/QXW4V32Cdhze2bCgUndBBFWhV8Z6ADi9qso4qecJoLudo/w5jpo2rTul
 8EGo5nkGhBGLtXu97u6vPRgSivqIJQMzRRQnF64v5qxPoQ/Zge59CFZ45npyfpWVS1Iy
 qKZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796740119; x=1797344919;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1/XPGTntLFBVLXGkesziXy6o4e2IrABgVuqxdT5zEWM=;
 b=O8MqojQIJHd/ge179vXjrDEReWrQsEgCqK2vZcWcqz9kgSY6h6yiCR+rkFkwQvBnNc
 ywXWYTPE+AWVshLzzwoNF6YpUkUrzLesSFg7qxWONlXGUPrn4aB2o84GhJcc0xoUQ2za
 Yr5JKgWXEDlLe+5qdHZ+Ljry5lPvXjtZ300VgN9hEQPhypBwbjBV3tlsq7mUn6rVRma8
 ye73x2gRtAaaeVYXu164UZKzgZfeZfcoKAq1ZDa5493kPPwsYN8QhsmInecM2bBK9tAl
 bU7E2NO0ZU7PIDws73nrsqA29PpXpJCMIiC1DsRP7HHAKtDqAiCUsMbzIelRHOnzejyL
 OcGw==
X-Gm-Message-State: APuU4Z8KvahgDMo8LqvY67LjOAb+SKR0Hjv2nsECNaFrHGb4uYtTkfMp
 MELr3hx03VqABWbis6yDCxGvkmHQP/hhsaMqQny1QdZu3J8XMcpqOrxAKHce8NKELHrH4pYAzu6
 PBlKh8j+VPfY=
X-Gm-Gg: AZFdTZfM6Rx9dDb32oY3ID9pGss+HgA4bxyMC1rm11OQZ1098joHENJeIfYYYYOwVsG
 JQadkMXZ2TWFu5Bl7oKRNjAkGlMYNkqTn9V/IRxRpBQS7bglR4pHS52oJqZSMQngESkHMi+6PlK
 RS8hKByt6RdE7AqLcExv8K9NoRLyu5/joWy1mGkXEY+nwFJujWbzqLbLE8odCGq5ByXdLoD/Ret
 R+7EE+676AWySr9sqQe8nM72syAiilPXdeGhPuNYis5Bxxxu7/cYAT4/JvwHW5myAMK8WM+BoqK
 ehmVQgRn3zsi+/zpbDd0ywW0fK7N04SgiKN+4s2eNmbs/DU83rucDgvrOPa27ZDSG8EwOZLThp4
 /6PUWOnyLrUym0TT3icOD3BSlz5GLqX3rggxdDjTKxpqcYafjf2pvklUYKgtq9eaRg3hemCD0Be
 a+e4v7G5NFVJkid+J2op02cmALw+iPRep1VIgo4+ZF59Ht4vCWEIJNGLyMZXsbZtmHZL3zerYND
 G13+IN7AGYUgjB03GiNUKoRtnjBnkb0lmhAbur1ZbTi1hoY82tyYetIzf5R/THUIZ3uVKq/z3NL
 cs67WqLR6qKD8MArnbFO0UZ28M8mFyIxWIPexuZGW01B4DPmC/2sMojnx+NOgi6b9CCP/Ctxxi1
 Z/l7lVsAE8pwvEJgaJaqDcNK8AfdRSXs+oQ==
X-Received: by 2002:a05:600c:4584:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bbeb6eed30mr297393795e9.1.1796740118869; 
 Tue, 08 Dec 2026 06:28:38 -0800 (PST)
Received: from localhost ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
 by smtp.gmail.com with UTF8SMTPSA id
 5b1f17b1804b1-4bc06c30220sm76426335e9.7.2026.12.08.06.28.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:28:38 -0800 (PST)
To: ltp@lists.linux.it
Date: Tue,  8 Dec 2026 14:27:52 +0000
Message-ID: <20261208142832.7670-2-wegao@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208142832.7670-1-wegao@suse.com>
References: <20261208142832.7670-1-wegao@suse.com>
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
Subject: [LTP] [PATCH v20 1/3] lib: Add tst_attach_loopdev()
X-BeenThere: ltp@lists.linux.it
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Linux Test Project <ltp.lists.linux.it>
List-Archive: <http://lists.linux.it/pipermail/ltp/>
List-Post: <mailto:ltp@lists.linux.it>
List-Help: <mailto:ltp-request@lists.linux.it?subject=help>
List-Subscribe: <https://lists.linux.it/listinfo/ltp>,
 <mailto:ltp-request@lists.linux.it?subject=subscribe>
From: Wei Gao via ltp <ltp@lists.linux.it>
Reply-To: Wei Gao <wegao@suse.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "ltp" <ltp-bounces+ltp=archiver.kernel.org@lists.linux.it>

Calling tst_find_free_loopdev() followed by tst_attach_device() has
a race window where another process can claim the loop device before
LOOP_SET_FD is issued, causing attachment to fail with EBUSY.

Introduce tst_attach_loopdev() which finds an unused loop device and
attaches a backing file to it, retrying the lookup with exponential
backoff if the candidate device is claimed concurrently (EBUSY).
The function returns a newly allocated string containing the device
path on success, or NULL on failure. Also introduce the
SAFE_ATTACH_LOOPDEV() helper macro.

Update tst_acquire_loop_device() to use tst_attach_loopdev().

Suggested-by: Cyril Hrubis <chrubis@suse.cz>
Signed-off-by: Wei Gao <wegao@suse.com>
---
 include/old/tso_device.h |  4 +-
 include/tst_device.h     | 26 ++++++++++++
 lib/tst_device.c         | 92 ++++++++++++++++++++++++++++++++++------
 3 files changed, 108 insertions(+), 14 deletions(-)

diff --git a/include/old/tso_device.h b/include/old/tso_device.h
index 7081c554e..fbf19deed 100644
--- a/include/old/tso_device.h
+++ b/include/old/tso_device.h
@@ -47,8 +47,8 @@ static inline const char *tst_acquire_device(void (cleanup_fn)(void))
  * If you call this function directly, use tst_detach_device() to release
  * the devices. tst_release_device() will not work correctly.
  *
- * The return value points to a static buffer and additional calls of
- * tst_acquire_loop_device() or tst_acquire_device() will overwrite it.
+ * The return value is a dynamically allocated string containing the device
+ * path on success, or NULL on failure.
  */
 const char *tst_acquire_loop_device(unsigned int size, const char *filename);
 
diff --git a/include/tst_device.h b/include/tst_device.h
index 0989e4501..4e2e14b89 100644
--- a/include/tst_device.h
+++ b/include/tst_device.h
@@ -110,6 +110,32 @@ int tst_find_free_loopdev(char *path, size_t path_len);
  */
 int tst_attach_device(const char *dev_path, const char *file_path);
 
+/**
+ * tst_attach_loopdev() - Find a free loop device and attach a file to it.
+ * @file_path: Path to a file (e.g. disk.img).
+ *
+ * Finds an unused loop device and attaches @file_path to it, automatically
+ * retrying the lookup if the chosen device is claimed concurrently (EBUSY).
+ *
+ * Return: Newly allocated string containing the device path on success,
+ *         or NULL on failure. Caller is responsible for free()-ing the string.
+ */
+char *tst_attach_loopdev(const char *file_path);
+
+/**
+ * safe_attach_loopdev() - Safe wrapper for tst_attach_loopdev().
+ * @file: Source file where called.
+ * @lineno: Line number where called.
+ * @file_path: Path to a file (e.g. disk.img).
+ *
+ * Return: Newly allocated string containing the device path. Calls tst_brk()
+ *         on failure. Caller is responsible for free()-ing the string.
+ */
+char *safe_attach_loopdev(const char *file, const int lineno, const char *file_path);
+
+#define SAFE_ATTACH_LOOPDEV(file_path) \
+	safe_attach_loopdev(__FILE__, __LINE__, (file_path))
+
 /**
  * tst_get_device_size() - Get device size in megabytes.
  * @dev_path: Device path.
diff --git a/lib/tst_device.c b/lib/tst_device.c
index bf77c9ded..8fa93b9be 100644
--- a/lib/tst_device.c
+++ b/lib/tst_device.c
@@ -35,7 +35,6 @@
 #define UUID_STR_SZ 37
 #define UUID_FMT "%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x"
 
-static char dev_path[PATH_MAX];
 static int device_acquired;
 static unsigned long prev_dev_sec_write;
 
@@ -156,7 +155,7 @@ int tst_find_free_loopdev(char *path, size_t path_len)
 	return -1;
 }
 
-int tst_attach_device(const char *dev, const char *file)
+static int attach_device(const char *dev, const char *file, int warn_on_ebusy)
 {
 	int dev_fd, file_fd;
 	struct loop_info loopinfo;
@@ -168,7 +167,11 @@ int tst_attach_device(const char *dev, const char *file)
 
 	dev_fd = TST_RETRY_FN_EXP_BACKOFF(open(dev, O_RDWR), TST_RETVAL_GE0, 1);
 	if (dev_fd < 0) {
-		tst_resm(TWARN | TERRNO, "open('%s', O_RDWR) failed", dev);
+		int err = errno;
+
+		if (warn_on_ebusy || errno != EBUSY)
+			tst_resm(TWARN | TERRNO, "open('%s', O_RDWR) failed", dev);
+		errno = err;
 		return 1;
 	}
 
@@ -180,10 +183,17 @@ int tst_attach_device(const char *dev, const char *file)
 	}
 
 	if (ioctl(dev_fd, LOOP_SET_FD, file_fd) < 0) {
+		int err = errno;
+
 		close(dev_fd);
 		close(file_fd);
-		tst_resm(TWARN | TERRNO, "ioctl(%s, LOOP_SET_FD, %s) failed",
-			 dev, file);
+		errno = err;
+
+		if (warn_on_ebusy || errno != EBUSY) {
+			tst_resm(TWARN | TERRNO, "ioctl(%s, LOOP_SET_FD, %s) failed",
+				 dev, file);
+		}
+		errno = err;
 		return 1;
 	}
 
@@ -207,6 +217,70 @@ int tst_attach_device(const char *dev, const char *file)
 	return 0;
 }
 
+int tst_attach_device(const char *dev, const char *file)
+{
+	return attach_device(dev, file, 1);
+}
+
+static int attach_loopdev(char *dev, size_t dev_len, const char *file)
+{
+	if (tst_find_free_loopdev(dev, dev_len) == -1)
+		return -1;
+
+	if (attach_device(dev, file, 0) == 0)
+		return 0;
+
+	if (errno == EBUSY)
+		return 1;
+
+	return -1;
+}
+
+char *tst_attach_loopdev(const char *file)
+{
+	char dev[PATH_MAX];
+	unsigned int delay = 1;
+	unsigned int max_delay = tst_multiply_timeout(1000000);
+	int ret;
+
+	for (;;) {
+		ret = attach_loopdev(dev, sizeof(dev), file);
+		if (ret <= 0)
+			break;
+
+		if (delay < max_delay) {
+			usleep(delay);
+			delay *= 2;
+		} else {
+			ret = -1;
+			break;
+		}
+	}
+
+	if (ret == 0) {
+		char *ret_dev = strdup(dev);
+
+		if (!ret_dev)
+			tst_brkm(TBROK | TERRNO, NULL, "strdup() failed");
+
+		return ret_dev;
+	}
+
+	return NULL;
+}
+
+char *safe_attach_loopdev(const char *file, const int lineno, const char *file_path)
+{
+	char *dev = tst_attach_loopdev(file_path);
+
+	if (!dev) {
+		tst_brkm_(file, lineno, TBROK, NULL,
+			  "Failed to attach %s to loop device", file_path);
+	}
+
+	return dev;
+}
+
 uint64_t tst_get_device_size(const char *dev_path)
 {
 	int fd;
@@ -392,13 +466,7 @@ const char *tst_acquire_loop_device(unsigned int size, const char *filename)
 		return NULL;
 	}
 
-	if (tst_find_free_loopdev(dev_path, sizeof(dev_path)) == -1)
-		return NULL;
-
-	if (tst_attach_device(dev_path, filename))
-		return NULL;
-
-	return dev_path;
+	return tst_attach_loopdev(filename);
 }
 
 const char *tst_acquire_device__(unsigned int size)
-- 
2.55.0


-- 
Mailing list info: https://lists.linux.it/listinfo/ltp
