Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642039;
	b=5Pi2wtZ3thjSA7wCQ9afM+JXFFW5Ps1ShXj4zMoeqsS44H6qxo6TvFjeRbmHrLlo9FZN
	 sdWISQObo/MXIBJnHJfpc4CnbLFF7CPBrTFtnFtlfkhL/rNy9NZrPU5BgCDH05uvsw/XW
	 B1OkxujpS0zxDXRkE5NfocYTabOTJNJ+UM+YkaFKxrRMHC3O2krAioSlrfMH/wmUYGVfr
	 Udz/KTEvohCMhvArzCc9L/a40Cf9G8EYz1rW7WjPM5CEWutxZpKZRVu/WEPstYWCq8uOs
	 NinFv29AQIma7Gb10mE4MpfERwiK0/ryhBquScQqQvsjY8r74OINnGr7JNuGrYzvgwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642039;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=Otvae9rpvfO9Q1CRI6DtE74N9odZGip54FwdN0vKjjA=;
	b=P4cWeKMYVIrZGnHrNeJDSL6VPIdOypv0FYu1+nTzG67fygTXQQqIVJhHUVnHAy+sgzeA
	 bhCnZcOUIRNtaIucW5PwG3AA5a1NJIac8eHMT7nnz3w8E+xj0MPf3Qa640obHdkNJc8fl
	 alf4x/ub9yHMwwD3tgFlxy7xS3FLsEVgXPF1ctiJqHYnXTQHBW63zQ0zOo2HaHjYAe3tg
	 x5bkTdh78gn3vZTgGQrf8T9NLxsm2sW1o24Id3+7IQ6Kz9idP8oMUdhh8FE5/CIx/1x6S
	 XoKSUWELSXPINdliJVuF6U7CEBRs3osPyqBdk1STwyo9h3wNetDHkdnoimK2On1rBqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nefCQRkM;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E28C606A681;
	Mon,  7 Dec 2026 11:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E28C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nefCQRkM
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Otvae9rpvfO9Q1CRI6DtE74N9odZGip54FwdN0vKjjA=;
	b=nefCQRkM4ZzttYUYV3KR9CPA3sbKoBWEsBeBLE39MXSM3IH2p7owFdbognLQsjfzvPHCJezzq
	q/XyzG05VtCiR8xpv4KKjX8AOi3wqlRCXlOqhO255P3OzRZIkVwLsNqaN53R2qC47kAlPJwp9As
	lQjHWRj7yHYyBH8A+sRcr2Q=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jjfZX2Zc0z1prLv;
	Mon,  7 Dec 2026 19:12:20 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 609BB40561;
	Mon,  7 Dec 2026 19:13:47 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:13:45 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <maguicai@kylinos.cn>,
	<caixinchen1@huawei.com>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
Subject: [PATCH v5 6/8] lockdown: bound the status string with scnprintf
Date: Mon, 7 Dec 2026 19:44:31 +0800
Message-ID: <20261207114433.2340643-7-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
In-Reply-To: <20261207114433.2340643-1-caixinchen1@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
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

Read the current level once before the loop, so that a concurrent
lockdown_write() cannot make more than one level match and overflow the
exactly sized buffer.

Suggested-by: Serge E. Hallyn <serge@hallyn.com>
Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
---
 security/lockdown/lockdown.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/security/lockdown/lockdown.c b/security/lockdown/lockdown.c
index 84efd533fe5a..ee265deb847f 100644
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
@@ -134,7 +149,8 @@ static int __init lockdown_lsm_init(void)
 static ssize_t lockdown_read(struct file *filp, char __user *buf, size_t count,
 			     loff_t *ppos)
 {
-	char temp[80] = "";
+	char temp[LOCKDOWN_STATUS_LEN] = "";
+	enum lockdown_reason locked_down = READ_ONCE(kernel_locked_down);
 	int i, offset = 0;
 
 	for (i = 0; i < ARRAY_SIZE(lockdown_levels); i++) {
@@ -143,10 +159,14 @@ static ssize_t lockdown_read(struct file *filp, char __user *buf, size_t count,
 		if (lockdown_reasons[level]) {
 			const char *label = lockdown_reasons[level];
 
-			if (kernel_locked_down == level)
-				offset += sprintf(temp+offset, "[%s] ", label);
+			if (locked_down == level)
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

