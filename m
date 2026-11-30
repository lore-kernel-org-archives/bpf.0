Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025492;
	b=hlc7TLUdAKavJmD6TleO7n/IzqWEMmBOOHcQuC1u/rXO2hJER4Xy0KrKGlZAQ45pMaM+
	 gR5reJnmcc3IlQ5j5nqfjfOJTrWrkzqMf+mEl4QdcsC0qiLX1HC5I7a1I+vnoHoMJ1Q+j
	 TdS9uQViGkwnTQIE20lO9/kHgB5wO93N1tgl6aG+yYZFJlRFQNcgQE86qYn9pARBc1WbK
	 WBrAzuhaUTpNXrAYs53faAKnFdmpCpINxgKO1LWov0Ue3nME+JYRo1T4Tp6Rt55yYQexO
	 naX8C5qvJFPauTCpgSzv/w+Ljl9mlwpxCsoSa6gkRVySyU5TRsWrZdcSCQyn9NnuO2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025492;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=9iC3EQ6PWUX1MlYo+EdDF9RRpiJ2TSYT4pJkMosVSGw=;
	b=xtd+Q1QYRaZnzjIYKtiWY00sGARsREtr1H+i1XjshnLx3sk22h6Z9zcBDbNNbZCjXWZa
	 KZujMlAJWqi8TgDycdyMTq7IRecHFw/kMnBCTyl6fsRFTTeVMIegUDNfFCSlTGBoTP9Rb
	 rKQQEu0WBpvPTK++29ZJ/olBTA2A3FvitP4QoBSXGCjZ3qPclA4j+JVsRv7iaI0X1/l/T
	 Rd/jQDGGTS6YSXBwMfvIvSVp7IJ5q3vGO8au6nftwmLVDKPOk5RbofBbyBhflw45TCWSh
	 1nGA+tkdaR2hJ3rgWr6aFh6vlPmadSRGFF4PIEH1EL/B8l9eGdoGIW49mkVnZB3rrcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Ho4xMvG4;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A4C606A69D;
	Mon, 30 Nov 2026 07:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A4C606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Ho4xMvG4
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9iC3EQ6PWUX1MlYo+EdDF9RRpiJ2TSYT4pJkMosVSGw=;
	b=Ho4xMvG4iCOlvumRtiuat55uHulz3MfMvUxnd+olQLc8Xv8swLqCDgAl2S2Q0Nygywgsqp+PH
	qu2oWSF2nJoFlhlfTjZiIbgh5pQe+riinFWwhm71ENyT5/ZO42522Co0aC24SSeDhygBgU6Hh/9
	7Zt3oFTo7DuLwcSNenE9hzs=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jdGbC3XBbzKm4Z;
	Mon, 30 Nov 2026 15:57:43 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 3AD5440565;
	Mon, 30 Nov 2026 15:58:05 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 15:58:03 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <caixinchen1@huawei.com>,
	<maguicai@kylinos.cn>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
Subject: [PATCH v4 6/8] lockdown: bound the status string with scnprintf
Date: Mon, 30 Nov 2026 16:29:12 +0800
Message-ID: <20261130082914.129495-7-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
In-Reply-To: <20261130082914.129495-1-caixinchen1@huawei.com>
References: <20261130082914.129495-1-caixinchen1@huawei.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemk100010.china.huawei.com (7.152.184.41)

Use scnprintf() instead of sprintf() when composing the lockdown status
string in lockdown_read().  The current set of levels fits well within the
status buffer, but sprintf() provides no protection if more or longer
labels are added later.  scnprintf() makes the buffer bounds explicit.

Store the level label strings in named arrays and point the matching
lockdown_reasons[] entries at them.  Their sizes are compile-time
constants, so the status buffer itself can be sized for the string it
holds: all three level labels with their trailing spaces, the
brackets around the active one, and the terminating NUL.  Whichever
level is active, the string has the same length.  The label sizeof()
values include their own NULs, so only three more bytes are needed.

Suggested-by: Serge E. Hallyn <serge@hallyn.com>
Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
---
 security/lockdown/lockdown.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/security/lockdown/lockdown.c b/security/lockdown/lockdown.c
index 84efd533fe5a..239dbcdbabb4 100644
--- a/security/lockdown/lockdown.c
+++ b/security/lockdown/lockdown.c
@@ -14,13 +14,28 @@
 #include <linux/lsm_hooks.h>
 #include <uapi/linux/lsm.h>
 
+static const char lockdown_label_none[] = "none";
+static const char lockdown_label_integrity[] = "integrity";
+static const char lockdown_label_confidentiality[] = "confidentiality";
+
+/*
+ * The size of the lockdown status string: all three level labels
+ * with their trailing spaces, the brackets around the active one,
+ * and the terminating NUL.  Whichever level is active, the string
+ * has the same length.  The label sizeof() values include their
+ * own NULs, so only three more bytes are needed.
+ */
+#define LOCKDOWN_STATUS_LEN	(sizeof(lockdown_label_none) +		\
+				 sizeof(lockdown_label_integrity) +	\
+				 sizeof(lockdown_label_confidentiality) + 3)
+
 /*
  * These are descriptions of the reasons that can be passed to the
  * security_locked_down() LSM hook, used for the denial message and the
  * securityfs status file.
  */
 static const char *const lockdown_reasons[LOCKDOWN_CONFIDENTIALITY_MAX + 1] = {
-	[LOCKDOWN_NONE] = "none",
+	[LOCKDOWN_NONE] = lockdown_label_none,
 	[LOCKDOWN_MODULE_SIGNATURE] = "unsigned module loading",
 	[LOCKDOWN_DEV_MEM] = "/dev/mem,kmem,port",
 	[LOCKDOWN_EFI_TEST] = "/dev/efi_test access",
@@ -41,7 +56,7 @@ static const char *const lockdown_reasons[LOCKDOWN_CONFIDENTIALITY_MAX + 1] = {
 	[LOCKDOWN_DBG_WRITE_KERNEL] = "use of kgdb/kdb to write kernel RAM",
 	[LOCKDOWN_RTAS_ERROR_INJECTION] = "RTAS error injection",
 	[LOCKDOWN_XEN_USER_ACTIONS] = "Xen guest user action",
-	[LOCKDOWN_INTEGRITY_MAX] = "integrity",
+	[LOCKDOWN_INTEGRITY_MAX] = lockdown_label_integrity,
 	[LOCKDOWN_KCORE] = "/proc/kcore access",
 	[LOCKDOWN_KPROBES] = "use of kprobes",
 	[LOCKDOWN_BPF_READ_KERNEL] = "use of bpf to read kernel RAM",
@@ -50,7 +65,7 @@ static const char *const lockdown_reasons[LOCKDOWN_CONFIDENTIALITY_MAX + 1] = {
 	[LOCKDOWN_TRACEFS] = "use of tracefs",
 	[LOCKDOWN_XMON_RW] = "xmon read and write access",
 	[LOCKDOWN_XFRM_SECRET] = "xfrm SA secret",
-	[LOCKDOWN_CONFIDENTIALITY_MAX] = "confidentiality",
+	[LOCKDOWN_CONFIDENTIALITY_MAX] = lockdown_label_confidentiality,
 };
 
 static enum lockdown_reason kernel_locked_down;
@@ -134,7 +149,7 @@ static int __init lockdown_lsm_init(void)
 static ssize_t lockdown_read(struct file *filp, char __user *buf, size_t count,
 			     loff_t *ppos)
 {
-	char temp[80] = "";
+	char temp[LOCKDOWN_STATUS_LEN] = "";
 	int i, offset = 0;
 
 	for (i = 0; i < ARRAY_SIZE(lockdown_levels); i++) {
@@ -144,9 +159,13 @@ static ssize_t lockdown_read(struct file *filp, char __user *buf, size_t count,
 			const char *label = lockdown_reasons[level];
 
 			if (kernel_locked_down == level)
-				offset += sprintf(temp+offset, "[%s] ", label);
+				offset += scnprintf(temp + offset,
+						    sizeof(temp) - offset,
+						    "[%s] ", label);
 			else
-				offset += sprintf(temp+offset, "%s ", label);
+				offset += scnprintf(temp + offset,
+						    sizeof(temp) - offset,
+						    "%s ", label);
 		}
 	}
 
-- 
2.18.0.huawei.25

