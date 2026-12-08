Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713768;
	b=0GcXHXNhKcqjK+RmZiP4LXi80s0iHYYCc9cHKF7ypeXRKJuCcDECFtjBDKyxSPO54whF
	 L281LUpcvUcGU/W8OaFBZhl2YgnuNrYXMTKhReLe+dpZDnniI3rJX/Cw6e43eamLjx1cv
	 uPJ116RTIGdubp8aL6vFEp6B2KbXc0SHf+UyhoSbrRdHTQi1gD404I/qtM970QXgmpdFH
	 nXI9TMp4VtoAG55rwJ4tQ1qeBqBTDHxQKW73YrVvVzAu6YwJI4n9pEbFnPVF1HBcel7CK
	 Dw08whS+bBd7xEjkYoezhrYiIrwNfXUMuD39D1styg/4Q3wVb3ujwqB+axmVc2IKKiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713768;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=815vEH8RKrWzNcbxXFYLMlAShUNvOLi43vUsbJSLPXI=;
	b=BJyo+Z9TmMdtPbiE/nQZuGGp5Ugpwq4QoreeFFaOWR7LFjcm5P3zTfIdEBN5cbI2qQSa
	 3XP/xZMSWb9CUvOtSCf8qSB/9Wr/9YIk5869JUsTrj0jMRz1XfeFlnGiIzsIwpfroDKDs
	 0ogomNvwkyo3TpX1XiXf8gKKrzuEfT5y19C6X5DNaIz7X7PMMqgddJVhhVQAqJ3gSqF4W
	 NsuMnwRkWh2npFmMffFxKTy3S0P13e+oo410F9qR2533JY9WILtf9olqSqIdKJKqRdvrS
	 rkGVFAp9XnJ4u1Ie1KcKlHvtMZooYlUbjeyIAxvZ+fl/QznloVYdyD2WZiQcyBeAVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBB9606A336
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 07:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEBB9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so5192289eec.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 23:09:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713767; x=1797318567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=815vEH8RKrWzNcbxXFYLMlAShUNvOLi43vUsbJSLPXI=;
        b=S6VgcaRtwNIVu7Si/rsLDTn9Ty2a6WfSxa+565JDAXgUUo2/Jlec3UQEroqn3h100l
         cj87cXPVQMjONjtfeiLPe8Hlu5nKe9kiDzwZGuOIfs1TBvCYrQiPc8W4Sk1u2ttwnHro
         dTw0v6ke5iWIqz/Cff2N7GtQF7LEfCkRjVbSfhvofCwK5/KRJSNjGB2yOzlyPUJkzruw
         p0FZVWY435lDwKGz188d+qycq4jGw9H78ZT5iGmN4QSWsGsHfAXarfgkIQYnepAt9Fey
         2ub9k72S8SyXuWAFoj87GKm/ihMo7Id5T2glxPWBPEc33YZjsH4oJ/GqafeQLmaqF372
         a4sA==
X-Gm-Message-State: AB4q+uFHEfSJakn6oIeFDTp+NCDtKc912BHFXLxo3BnFvP/78NXcyUaF
	0fLxzaeDt3U4ON2Lo6APLn3V5KWED62elJ4KV6iS25241FbR8838AHlrPMjkOg==
X-Gm-Gg: AZFdTZejugCEOXE+xySm5VxkeePbkazCcQDfpvL006+ltZ8EV1gOTQ3bejrVWfGHxvi
	yL3st7hPKr5MFwlyWzI9zD2eebnNlnwh/H4JBXjgPKhjC+ep7LuBm8GloleeXI8PngKMSR4D+cA
	ZwE5TBMS1m4vUGVJ+N+kLVJgqHYIZpco1l/vpcuTyuva9P4TbQ6cMrLQaER2G9LTxLlfm8Lz5DS
	OCn5l1IZUglkiWy5R/nIho7vvlmm78ezEBSSsYGaeALxVIw4A7KSHp26OAdbN6ZW5+nuwO2GGpH
	VKy2m+PmInwI8P+2pG7qa7WVbWnASHnDBk1qmYFU+oCYUGPHls5ItdA4XQfHmIUfpkXMj4gYYaB
	ufOxcz4v8lzHorTsevVHyKvbHtHO/iX/VVznw3p9Avqx0WJF9BMz6BsWWGirL8BFad69tDwdO6/
	gavvDDq2Ue67p2TRvd6WxGRk2KFlFo5MVLkD4P/rZwTFAMyPwixnOLITm7PjzIWB6uxXolViAKF
	rNZGejYKEUhcLRpQn4RC9kFKWpk8bnUBYmr8wHiRxii2RxviOZvnl0pSO8zXhY6T/AYqJyWEdbT
	Orf209MVz+YPN1DIP1CKVGs2H0Y3VD9RY9s=
X-Received: by 2002:a05:693c:885a:b0:385:b8f4:756a with SMTP id 5a478bee46e88-387520dbf61mr12885236eec.12.1796713766932;
        Mon, 07 Dec 2026 23:09:26 -0800 (PST)
Received: from x1c ([103.158.43.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49652858eec.27.2026.12.07.23.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:09:26 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: varunrmallya@gmail.com,
	kc@kcsrk.info,
	ngs@cse.iitm.ac.in,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test raw_tp test_run ctx backing for tail calls
Date: Tue,  8 Dec 2026 12:39:05 +0530
Message-ID: <20261208070905.128385-3-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208070905.128385-1-r41k0u@ubuntu.com>
References: <axPUDKyHAFXUXdp_@x1c>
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

Add tailcall_raw_tp_ctx: a raw_tp caller that only tail-calls
(max_ctx_offset 0) and a target that reads 96 bytes of ctx and
returns 42 only if everything past the bytes supplied by test_run
reads as zero.  The 8-byte run checks the zero-fill without KASAN;
on unpatched kernels the target reads past the copy, which may or
may not read as non-zero.  The zero-length run covers the minimum
backing for an empty ctx; on unpatched kernels it faults on a NULL
ctx, so it runs last.

Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
---
 .../selftests/bpf/prog_tests/tailcalls.c      | 46 +++++++++++++++++++
 .../selftests/bpf/progs/tailcall_raw_tp_ctx.c | 37 +++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c

diff --git a/tools/testing/selftests/bpf/prog_tests/tailcalls.c b/tools/testing/selftests/bpf/prog_tests/tailcalls.c
index 88d223110ec..e4a3d878976 100644
--- a/tools/testing/selftests/bpf/prog_tests/tailcalls.c
+++ b/tools/testing/selftests/bpf/prog_tests/tailcalls.c
@@ -17,6 +17,50 @@
 #include "tailcall_callback.skel.h"
 #include "tailcall_bpf2bpf2.skel.h"
 #include "tailcall_bpf2bpf_fexit.skel.h"
+#include "tailcall_raw_tp_ctx.skel.h"
+
+/*
+ * test_tailcall_raw_tp_ctx checks that a raw_tp program run through
+ * BPF_PROG_TEST_RUN gets a fully backed ctx when it can be reached by
+ * a tail call.  The caller supplies 8 bytes of ctx and tail-calls a
+ * target that reads 96 bytes; without the backing the target reads
+ * past the copy, which an unpatched kernel may or may not report as
+ * non-zero.  The zero-length run covers the minimum backing for an
+ * empty ctx; it faults on a NULL ctx on unpatched kernels, so it runs
+ * last.
+ */
+static void test_tailcall_raw_tp_ctx(void)
+{
+	struct tailcall_raw_tp_ctx *skel;
+	__u64 ctx[12] = {};
+	int err, key = 0, prog_fd;
+
+	skel = tailcall_raw_tp_ctx__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	prog_fd = bpf_program__fd(skel->progs.target);
+	err = bpf_map_update_elem(bpf_map__fd(skel->maps.jmp_table), &key,
+				  &prog_fd, BPF_ANY);
+	if (!ASSERT_OK(err, "jmp_table"))
+		goto out;
+
+	/* raw_tp test_run does not accept repeat */
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = ctx,
+		.ctx_size_in = 8,
+	);
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.caller), &topts);
+	ASSERT_OK(err, "test_run 8-byte ctx");
+	ASSERT_EQ(topts.retval, 42, "ctx backed with zeros");
+
+	LIBBPF_OPTS(bpf_test_run_opts, topts_empty);
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.caller), &topts_empty);
+	ASSERT_OK(err, "test_run empty ctx");
+	ASSERT_EQ(topts_empty.retval, 42, "empty ctx backed with zeros");
+out:
+	tailcall_raw_tp_ctx__destroy(skel);
+}
 
 /* test_tailcall_1 checks basic functionality by patching multiple locations
  * in a single program for a single tail call slot with nop->jmp, jmp->nop
@@ -2138,4 +2182,6 @@ void test_tailcalls(void)
 		test_tailcall_bpf2bpf_fexit_links();
 	if (test__start_subtest("tailcall_large_stack"))
 		test_tailcall_large_stack();
+	if (test__start_subtest("tailcall_raw_tp_ctx"))
+		test_tailcall_raw_tp_ctx();
 }
diff --git a/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
new file mode 100644
index 00000000000..d21b91d231a
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+
+struct {
+	__uint(type, BPF_MAP_TYPE_PROG_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u32);
+} jmp_table SEC(".maps");
+
+SEC("raw_tracepoint/sched_switch")
+int caller(void *ctx)
+{
+	bpf_tail_call(ctx, &jmp_table, 0);
+	return 0;
+}
+
+SEC("raw_tracepoint/sched_switch")
+int target(void *ctx)
+{
+	__u64 *a = ctx;
+
+	/*
+	 * The test runs the caller with an 8-byte or empty ctx.  Everything
+	 * past the supplied bytes must read as zero: without the test_run
+	 * ctx backing, these reads go out of bounds.  The verifier only
+	 * accepts constant-offset ctx loads, so the loop must unroll.
+	 */
+	for (int i = 1; i < 12; i++) {
+		if (a[i])
+			return 1;
+	}
+	return 42;
+}
+
+char LICENSE[] SEC("license") = "GPL";
-- 
2.53.0

