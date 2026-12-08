Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765436;
	b=z6tb8Z/Pux3igZbYCBzUkc9Y44nRzCHl7hA4bokBaYh8nyMgI2zWssIC7MuqK8SJ1c+w
	 HC8Y0gUUE7pMwkUrSe/N736+V4NooLowm5d66s4102P6UFB4qKZTS7uvQC3V2/OuEC1LB
	 EfDkEwNA9oC82sgWYMUqvH5urm+nkY9tNm2prUi4nf0tYxc3kPx9dWf0uFqC50Q8W4/+t
	 t6a3IB8MzaFT+eqEXo43EOgbbcIKpnggsFdW5Pow8frYt1IO5e1dCPGDjSOt/rbsW1e+2
	 /GZ69qWy3uDfLE4zcyjL1mjjujO9GexXxZiurAQcZIOo08apfK6KHlU1b49HWVmkUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765436;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=hlkX1btE2+r5ho3FZSzkO5GMRgB+Jq5XJyvB1hUN9Es=;
	b=m4qLu/99SKVKA8q1oBLMhnDMZbq+4NKI4SA3Ooa8KYCwztJFl8PBwlv+xo4k+pt+m3C+
	 No+sKYyjyVyjFoOCnyn2UnX2xUK/HncSuvZfJLnpOZQwKYG0DmGKOHuWfvQ0OnoBzLCEs
	 MVqpVoq/F9WBkJXrTpo/7M1bsgU5BL1iwzFiSmVFP1Yk2Q2OTsjmUkKZX/wZpD1srlhsz
	 8yMA2VrMs1pryJ/AsnQBzoVX2kS/04PngGfKSCuVvHntvZ2AOcJJ5fq+ZK4NyPWHr6xGM
	 BjgLzPcy6xSJI8/NXktGDhvPC6nmNA8hkdjBibgHqJX5SjPRWstFZMxN+EnnTyqqTMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VnMKqXdT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAFD606A684
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAFD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VnMKqXdT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796765436;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hlkX1btE2+r5ho3FZSzkO5GMRgB+Jq5XJyvB1hUN9Es=;
	b=VnMKqXdTrbvq16NC4lM4eHvmP8y9SyKpCdaPdY/G6d9OzNFX7pU1y4AgD2WXw2VWYZNa1L
	Ur47DyDvTT8TAuLgWqCVkm0JylMbOru4RWUYHW1NY2rtEtgGBPWsqV6CCXzUcbop0Ketdm
	8sEBGsjoMtEM+h2jTVqwOkKCEZJGAqQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-711-JAXIUwUKPBm9LxszLoHE_Q-1; Tue,
 8 Dec 2026 21:30:31 +0000
X-MC-Unique: JAXIUwUKPBm9LxszLoHE_Q-1
X-Mimecast-MFC-AGG-ID: JAXIUwUKPBm9LxszLoHE_Q_1796765429
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 53DBE191272B;
	Tue,  8 Dec 2026 21:30:29 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 518A57C6;
	Tue,  8 Dec 2026 21:30:25 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	mhiramat@kernel.org,
	oleg@redhat.com,
	peterz@infradead.org,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH bpf-next 5/5] selftests/bpf: Refuse SIMD register reads from kernel probes
Date: Tue,  8 Dec 2026 13:30:00 -0800
Message-ID: <20261208213000.2441599-6-deparker@redhat.com>
In-Reply-To: <20261208213000.2441599-1-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Run a kprobe on getpgid from the test thread. Check that the kfunc
returns -EAGAIN and leaves the destination untouched before the syscall
returns. A probe that never runs leaves both results at zero.

Signed-off-by: Derek Parker <deparker@redhat.com>
---
 .../bpf/prog_tests/user_simd_context.c        | 24 +++++++++++++++++++
 .../selftests/bpf/progs/user_simd_context.c   | 22 +++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/user_simd_context.c
 create mode 100644 tools/testing/selftests/bpf/progs/user_simd_context.c

diff --git a/tools/testing/selftests/bpf/prog_tests/user_simd_context.c b/tools/testing/selftests/bpf/prog_tests/user_simd_context.c
new file mode 100644
index 0000000..9e020f2
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/user_simd_context.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <errno.h>
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "user_simd_context.skel.h"
+
+void test_user_simd_context(void)
+{
+	struct user_simd_context *skel;
+	int err;
+
+	skel = user_simd_context__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	skel->bss->tid = syscall(__NR_gettid);
+	err = user_simd_context__attach(skel);
+	if (!ASSERT_OK(err, "attach"))
+		goto out;
+	syscall(__NR_getpgid, 0);
+	ASSERT_EQ(skel->bss->rc, -EAGAIN, "kernel_probe_refused");
+	ASSERT_EQ(skel->bss->value, 42, "destination_unchanged");
+out:
+	user_simd_context__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/user_simd_context.c b/tools/testing/selftests/bpf/progs/user_simd_context.c
new file mode 100644
index 0000000..8ce2f20
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/user_simd_context.c
@@ -0,0 +1,22 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+extern int bpf_get_user_simd_reg(void *dst, __u32 dst__sz, __u32 regno) __ksym;
+
+int tid;
+int rc;
+__u64 value;
+
+SEC("kprobe/" SYS_PREFIX "sys_getpgid")
+int kernel_probe(void *ctx)
+{
+	if ((__u32)bpf_get_current_pid_tgid() != tid)
+		return 0;
+	value = 42;
+	rc = bpf_get_user_simd_reg(&value, sizeof(value), 0);
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.56.1

