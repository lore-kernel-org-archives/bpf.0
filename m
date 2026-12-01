Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086698;
	b=BwqEwpDpB1eRqSMVRjSugMfAkM7UHvbuVHYQenrd6HTJPizveCWzdfUP7ICHjTBMTdxv
	 brV64RbBKjcMxSD/6E+t8ca1wIU/Bl2UqAGdJ3oiuajURX0uZbaBR0yZaviYEaKJxUWys
	 EUFcz+VKr+uxwx4by5/ftGcT33+np1Ypo2DOnyfxtI2i6BgzK5wuNk3Aq/e27+CjPfyv8
	 yeFoGbp7bN3pTGlBTk6zI/OWxleZBLoeUJCjd4jgjjAMQlFQ3mnXvqRfvw+TkB17odcm+
	 OBaQL/OAN8uHN8V2hHQIP6fKqx1HgqfwOFKQ39hOODFPzfu1D4WiofK+oxyHVoxG+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=6ADaLE8jYm8rNT2IAQKAXJepPjBkKDtxdmKU8mc9rGM=;
	b=TI82BcgfNs1pcGhYLlh7bW1zDsFj+Vkf9X2u0BbOK/0LgsT1Y6RRO63Gpdx1IoRfDuDg
	 8dy095qE54FTtMLWCPDVcHMsOBoHmXWi09XJR5mUYcvFYDWK5C8uGlS2DMr8d2igvSbkO
	 xEG+Cp2IrSBMxjbqllw8ELAHfeIMbr6Nl01F/IGITmkniIBbK0kLb8gC+kCFwbzGOs3m7
	 czz+E/mgOxFVLpKTOAA8fFLcr1svLZeTbVmZpiBChkz4he/lz+UdM8iR/WxTdwHwRKFmS
	 owlmE53xIk/lAzP0TcstV6eX6jM8NyZAmhVGShnpYyahYDzxd86e21R2/TeSOZX547A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCptzuuc;
	arc=none smtp.remote-ip=74.125.231.195
Received: from mail-oi2-f3.google.com (mail-oi2-f3.google.com [74.125.231.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD59606A334
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 00:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD59606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCptzuuc
Received: by mail-oi2-f3.google.com with SMTP id 5614622812f47-4af85d1cb34so1017670b6e.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 16:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796086697; x=1796691497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ADaLE8jYm8rNT2IAQKAXJepPjBkKDtxdmKU8mc9rGM=;
        b=cCptzuucfhyga1xVwvC3NWAMdas50kByNINQ8fQrNdyAx9IN5qkIFBVyRDJA3r/Eli
         6AcRYFR295zVlwExYdu8HnOEAvKdXzr7QIb9q50MCCqvAGg7DU+IhSJyLe4v3QqMu0zT
         gZ2YNkGFYCpjqAhNLhCpQCTmh61655hmuDfZRqRwZNODeY0ZlMpsV+N1gjhOti41Afo1
         GLd2ypJAry7gBmm5t7223KeS9OlnUBU3LR5Ol78jw8tMerk/oj/Qx3U/p11d/fSyb/NE
         7ivpzswuhVZ6nMHgbip27d69XR0SvSmQOCuSXbVoRUWOnLTonCNpD0mxIUwQXa1NX7Kp
         KYpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086697; x=1796691497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ADaLE8jYm8rNT2IAQKAXJepPjBkKDtxdmKU8mc9rGM=;
        b=rxuqbz/u8KsQeaP7j6dv3Ako73X6W+sf7VXOm/rN7R3/gfQEu0zusOeGJ86LUXycvv
         6xRLpPFJ/pQpeIkOsfu5L14j9vL4cFvrsJ0nTIglYw8WepJTIrXNyhErq4C4Z+ojaCBR
         mA2FoGL4hUsZ24lEB/qSqPX/QgWxilus/gIR30cCRSg+WAqqfAsRuVmY728CoZSNKZu0
         /J224a6mdVIEURmbidKm7XgJBIIMMaO78c8u7W7sQrvBxXRKRnNi8NyMemsn/AfkTvLe
         qoEHHOUsfkar8JOoUxJgGh1X48ulkYZdy0oUxx4ePTLiFdgsMwZBgh2R1RcluT0wZn8n
         EX3w==
X-Gm-Message-State: APuU4Z8Dy0C9KVQPKIiZ5Bhs8h0XqZbkVWElKdS/XWm7sGape0MqQTHH
	6mEI9O5D593zRePv9W8g83fc4N3X5ZLjYjg+DduzBixIaWL/fCHSwtdaDWYzooOKlX4=
X-Gm-Gg: AZFdTZeHl0EGeYNoENN65KP4a8KZUG7IpHE2j2OwrPR4tH+cYNdSsUnW6kVEfQ0gAz6
	yQnuIIDvVf1bwDXWt1ksY45FRGBI/vKxGn1XbjCz7RKhgOqSaXXM2JyQ0qiojqqXpAYU54WKLDQ
	43QD/Qr/dP1/IdbaiC43DmvjCoCk6Xvn8/apPoyW+jaKxNsAJFrPi3brfcKr3hRWZAF4p2tsdhg
	7H2GvkVmOWymRD2Vx/wRtAJiK/HnGitUWjTbhsyQineVFLjw5GceeKxLDXQO1l9gB/dj3qWjjEn
	Dsw359b7gumPFs4E2aip+0mKxl9+eND/N8eWbD5U473z1RSzOyjZKUYsMOsU5M+MX/lPw+Zozid
	uhJGDidfjdu9hn5SEj5FU6g3ZUTOkfzWjeQlGz2hZRSlwPDxo6UaQK9qnsPQfOCMPFz7n5if2gy
	nR7dhI2DUUgeS7mnEhw+Uwjc39ZI3BQ/rYZhkoOFxbFiY7Wk7aF/I1qUQZ97OGw6mLaPfZTFg3M
	9i1weBhDO4s6Z7xCCKodBYOa9gkmhD6ntN2kqBCMEoxCxBsmpFM/Pi2wl04tq/ro3URSf+UHXML
	9Bpk8e2esHCp9XkZvEbBVppqEb3ZQR+T2ShqTCbcr/z8mQ+LbwAKM3iC188xxJVxt5C+gWKGy5m
	NIbD8wFLzwQUtWgmHccpb/am3+yvD5P21EUU=
X-Received: by 2002:a05:6808:6413:b0:4f3:68d6:f07a with SMTP id 5614622812f47-57a0bb607c9mr24983488b6e.30.1796086697098;
        Mon, 30 Nov 2026 16:58:17 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3485e3ecsm24921129b6e.9.2026.11.30.16.58.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:58:15 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Puranjay Mohan <puranjay@kernel.org>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v3 3/3] selftests/bpf: Test PROBE_MEM loads from invalid addresses
Date: Tue,  1 Dec 2026 01:58:02 +0100
Message-ID: <bc5804a5e45cb8e30e31a0305a56255e23204867.1796086624.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796086624.git.memxor@gmail.com>
References: <cover.1796086624.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5118; h=from:subject:message-id; bh=lBEd9gswYQp8x9IxA02i2vKePHOg/na7EqogNIBgb3g=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZtPOtHreEDJrBXyE4T/tLbEpa6dyBFgdbr0xp0ZORL7J6/f bCrfUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgImcK2b4p3hk9r9gpXDRg+es6rUiWZ cGHl4ne4OVb/X/o7xpExedb2Zk6JyV5VP5WTVF/glji0lWcnrb0jq7Fe4OZeELYwLSmE9yAAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Add a test that performs PROBE_MEM loads of three sizes through a
bpf_core_cast() pointer whose value is chosen by userspace: NULL, a low
user address, the last user page and the guard page of both the four and
five level paging layouts, a non-canonical address and, on x86-64, the
vsyscall page and an offset into it. Each load must read zero and the
kernel must survive. A load through the current task pointer checks that
the same loads read real values when the address is valid. NULL and the low
user address are left out on s390x, which has its lowcore there.

The test passes on kernels that reject the addresses with the JIT's range
check and on kernels that rely on the fault handler. With only the JIT
change applied, the first subtest oopses.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 .../bpf/prog_tests/probe_mem_fault.c          | 77 +++++++++++++++++++
 .../selftests/bpf/progs/probe_mem_fault.c     | 41 ++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/probe_mem_fault.c
 create mode 100644 tools/testing/selftests/bpf/progs/probe_mem_fault.c

diff --git a/tools/testing/selftests/bpf/prog_tests/probe_mem_fault.c b/tools/testing/selftests/bpf/prog_tests/probe_mem_fault.c
new file mode 100644
index 000000000000..9b89864b9ac2
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/probe_mem_fault.c
@@ -0,0 +1,77 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+#include <test_progs.h>
+#include "probe_mem_fault.skel.h"
+
+#if defined(__x86_64__)
+#include <asm/vsyscall.h>
+#endif
+
+/*
+ * Addresses a PROBE_MEM load has to survive. Either the JIT's address check
+ * or the fault handler must turn each load into a zero result. The user and
+ * guard page addresses are those of x86-64 with four and five paging levels;
+ * on other kernels they are merely unmapped.
+ */
+static const struct {
+	const char *name;
+	__u64 addr;
+} bad_addrs[] = {
+#if !defined(__s390x__)
+	/* s390x has its lowcore at these addresses, so the loads read it. */
+	{ "null", 0 },
+	{ "low_user", 4096 },
+#endif
+	{ "last_user_page_4l", (1ULL << 47) - 2 * 4096 },
+	{ "guard_page_4l", (1ULL << 47) - 4096 },
+	{ "last_user_page_5l", (1ULL << 56) - 2 * 4096 },
+	{ "guard_page_5l", (1ULL << 56) - 4096 },
+	{ "non_canonical", 1ULL << 63 },
+#if defined(__x86_64__)
+	{ "vsyscall", VSYSCALL_ADDR },
+	{ "vsyscall_tail", VSYSCALL_ADDR + 0x800 },
+#endif
+};
+
+static void trigger(struct probe_mem_fault *skel, int *runs)
+{
+	skel->bss->val_dw = ~0ULL;
+	skel->bss->val_w = ~0U;
+	skel->bss->val_b = ~0;
+	usleep(1);
+	ASSERT_EQ(skel->bss->runs, ++*runs, "runs");
+}
+
+void test_probe_mem_fault(void)
+{
+	struct probe_mem_fault *skel;
+	int runs = 0, i;
+
+	skel = probe_mem_fault__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	skel->bss->target_pid = getpid();
+	if (!ASSERT_OK(probe_mem_fault__attach(skel), "attach"))
+		goto out;
+
+	/* A valid kernel address is read for real. */
+	skel->bss->use_current_task = true;
+	trigger(skel, &runs);
+	ASSERT_EQ(skel->bss->val_w, getpid(), "pid");
+	ASSERT_NEQ(skel->bss->val_dw, 0, "start_time");
+	ASSERT_NEQ(skel->bss->val_b, 0, "comm");
+
+	skel->bss->use_current_task = false;
+	for (i = 0; i < ARRAY_SIZE(bad_addrs); i++) {
+		if (!test__start_subtest(bad_addrs[i].name))
+			continue;
+		skel->bss->addr = bad_addrs[i].addr;
+		trigger(skel, &runs);
+		ASSERT_EQ(skel->bss->val_dw, 0, "start_time");
+		ASSERT_EQ(skel->bss->val_w, 0, "pid");
+		ASSERT_EQ(skel->bss->val_b, 0, "comm");
+	}
+out:
+	probe_mem_fault__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/probe_mem_fault.c b/tools/testing/selftests/bpf/progs/probe_mem_fault.c
new file mode 100644
index 000000000000..f95db455722e
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/probe_mem_fault.c
@@ -0,0 +1,41 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+int target_pid;
+bool use_current_task;
+__u64 addr;
+int runs;
+__u64 val_dw;
+__u32 val_w;
+__u8 val_b;
+
+SEC("fentry/" SYS_PREFIX "sys_nanosleep")
+int probe_mem_fault(void *ctx)
+{
+	struct task_struct *task;
+	__u64 p = addr;
+
+	if ((bpf_get_current_pid_tgid() >> 32) != target_pid)
+		return 0;
+
+	if (use_current_task)
+		p = (__u64)bpf_get_current_task_btf();
+	/*
+	 * bpf_core_cast() yields an untrusted pointer, so every load through it
+	 * is a PROBE_MEM load. Whatever the address is, the load must either
+	 * read the field or produce zero; the kernel must not oops.
+	 */
+	task = bpf_core_cast((void *)p, struct task_struct);
+	val_dw = task->start_time;
+	val_w = task->pid;
+	val_b = task->comm[0];
+	runs++;
+	return 0;
+}
-- 
2.53.1-Meta

