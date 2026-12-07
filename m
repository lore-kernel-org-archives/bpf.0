Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642031;
	b=2TZXJAy9rgM7baYQuEtqex5Efu28SarD4duYWASdDQxXensUZAmt9QkWmRipYA+wrtKK
	 bflnBBB3AEYvXEBl0Bd8H2mOGcF5hCpsI/DsiZBxHtnybL5uNCE/2JZVT+RaTEdpM7ZWN
	 Ra7YPhCxLpVRWOSNhzrRMj5rgGcbpdf8rGluj2yPohYFC1KqWz1ShvVSzQCa12Wm+VMHx
	 xZzbnfPqXmP/Jlse8R50O4t/+IPSYomiqls9viRflhVlK4xYq0U7dRLlYcZaNLQ8UawAo
	 qpWkK0+Nxh8q0AXR5fSX2pIHcYY+xuUU9E3AjNOCwvhs78CqsebgnVkyckxlu50Ki/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642031;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=rz4BfWFmDf7jvj8LoTrg0241zz/20rMcXUgV8HdoP8w=;
	b=iNupHjWsR5xr6HFHnNKKH7sLfbsidYpv/jJ6rH+k6Iaq4M2PF5OFoXYCPr3JUiEwuKTM
	 QRpdo6A0L8XROn8Pc5Cns1/lvLE3xHWrh6DmzU0GhR3pqllFlKQdRoVS0EEwvaSct9JPg
	 d3xyBJjsrVOo6ucBJ1KfsvzRQ6jMv2fgAlViu4UCbqKqMsxkJGS46lnTPd5PLzXFMTj4V
	 wn3EAvt/qtkfyY/p9raZrJfU9Bd+6gp6gPiqcNn6OXAXPpc/wxVOB+p9zYNE0x5p49Ua0
	 AEq9EYmcgwkeobxg1e9xzoR3qzAmNcfeh4TJeaeh/rap0MLVd+TAphII81RcVNoEzIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2iDNHxcx;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E63606A683;
	Mon,  7 Dec 2026 11:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E63606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2iDNHxcx
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=rz4BfWFmDf7jvj8LoTrg0241zz/20rMcXUgV8HdoP8w=;
	b=2iDNHxcxTcR8TKlkLLJzUaUXI+8zvFp9yidG5lt+uoCaSMZYy5JbIBmzTIqNB0Hs+oXiEXGlR
	vKRP34ECRJyyJgNcJiBUtx1gEJywU2EqfadIQYISSmeBqPtXor+t4X9lPrP5ScBjbf/j0VY6UyC
	zRPEnIRJ1DbFi3ry2mo09hs=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jjfZc5VjgzpT0Z;
	Mon,  7 Dec 2026 19:12:24 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 9664940538;
	Mon,  7 Dec 2026 19:13:48 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 19:13:47 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <nicolas.bouchinet@oss.cyber.gouv.fr>, <xiujianfeng@huawei.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<shuah@kernel.org>, <kalevi@kolttonen.fi>, <maguicai@kylinos.cn>,
	<caixinchen1@huawei.com>
CC: <linux-security-module@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <bpf@vger.kernel.org>,
	<lujialin4@huawei.com>
Subject: [PATCH v5 7/8] Documentation/ABI: document the lockdown securityfs file
Date: Mon, 7 Dec 2026 19:44:32 +0800
Message-ID: <20261207114433.2340643-8-caixinchen1@huawei.com>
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

The /sys/kernel/security/lockdown file has existed since v5.4 but was
never documented.  The rest of this series fixes the interface and adds
a selftest for it, so document it now: the levels it reports, how the
active level is marked, when the file is present, and the write
semantics (escalation only, EPERM for the current or a lower level,
EINVAL for an unknown level).

Also add the new ABI file to the LOCKDOWN SECURITY MODULE entry in
MAINTAINERS.

Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
---
 Documentation/ABI/testing/securityfs-lockdown | 47 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 48 insertions(+)
 create mode 100644 Documentation/ABI/testing/securityfs-lockdown

diff --git a/Documentation/ABI/testing/securityfs-lockdown b/Documentation/ABI/testing/securityfs-lockdown
new file mode 100644
index 000000000000..4ad13de1cf7d
--- /dev/null
+++ b/Documentation/ABI/testing/securityfs-lockdown
@@ -0,0 +1,47 @@
+What:		/sys/kernel/security/lockdown
+Date:		August 2019
+KernelVersion:	5.4
+Contact:	linux-security-module@vger.kernel.org
+Description:
+		The lockdown securityfs file reports and controls the
+		lockdown state of the running kernel.  It is provided by
+		the lockdown LSM and is located at
+		/sys/kernel/security/lockdown.
+
+		The file is present only when CONFIG_SECURITY_LOCKDOWN_LSM is
+		enabled and the lockdown LSM is active, either because
+		CONFIG_SECURITY_LOCKDOWN_LSM_EARLY is set, or because it is
+		ordered in through CONFIG_LSM, the "lsm=" kernel parameter
+		or the legacy "security=" kernel parameter.  Otherwise the
+		node is absent, and userspace must handle its absence.
+
+		Reading the file returns the supported lockdown levels,
+		with the currently active level enclosed in square
+		brackets.  For example, when the kernel is not locked
+		down::
+
+		  [none] integrity confidentiality
+
+		and when the kernel is in integrity mode::
+
+		  none [integrity] confidentiality
+
+		The file is created with mode 0644: anyone may read it,
+		but writing it requires privileges, and an unprivileged
+		writer fails at open() time with EACCES.
+
+		The file may be written with the name of a level to lock
+		the kernel down further.  Lockdown can only be escalated,
+		never relaxed, so writing the currently active level or a
+		lower level fails with EPERM.  Writing an unrecognized
+		level fails with EINVAL.  Successful writes return the
+		number of bytes written.
+
+		When the lockdown LSM is active, the kernel can also be
+		locked down at boot time with the "lockdown=" kernel
+		parameter, or at build time via
+		CONFIG_LOCK_DOWN_KERNEL_FORCE_INTEGRITY or
+		CONFIG_LOCK_DOWN_KERNEL_FORCE_CONFIDENTIALITY.
+
+Users:		fwupd and other userspace tools that query or manage
+		kernel lockdown state
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..49ea552910eb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15768,6 +15768,7 @@ M:	Xiu Jianfeng <xiujianfeng@huawei.com>
 L:	linux-security-module@vger.kernel.org
 S:	Maintained
 T:	git https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git
+F:	Documentation/ABI/testing/securityfs-lockdown
 F:	security/lockdown/
 
 LOCKING PRIMITIVES
-- 
2.18.0.huawei.25

