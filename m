Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432747;
	b=qkJigiGWgiGbExq6SzpngBu1x1vhoYiWPjb013foJH+ZcHCy4TgY1Rs7nWTPtvDVkV3x
	 qgewDgURk5Nl9OPiDEQ8R6LaiqfIuYnQasZBekuxWtUzoOJV/EuQSNYH0OLLmtmBd01Uk
	 L/XXsKlDo2kvOUpVObjmKh0VLGq8SZEVwSsfDWozgt7SJFsSzEe5qeIcz/ZEv5J5YYUH/
	 TJSOt008RlQrYNhm6BKfZ2JMSpmiiJksLGqRVo1QDf88dnXJ92m+tUqpb3S7poFjpA5/h
	 0ddYitxnSorILOsI+z7tkMZ7vBw9/R4wDF1sjWNDXW5hFOQjn9M4e1KATrbTsAqu2BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hwYEKkzmfYPCESC90rO5O3e1Nw5vhcgI2stiDlCW2Ow=;
	b=KtvVaWcZzhM/cvPUCjV6Tj+c4BqVDxzo8XmDltXozt2n8MXdUCfkJW3xLCgRZ9GcWr5s
	 u6JEtJIeq89WuateE56aLG+5vneT42DrtJd4IOgEOipAgdJTDU7Pe7lTZWNzqcKpnzn5Q
	 XZ6rj4284o5MJFj36Fi+mAUY9GJDkQ8XZfmFRoMyoToAsCEr9TsdtPfXjAV/eKuC+dnOV
	 SdnmjwbbZ0l2RLZnkSgpBf3EMjiiK6gAF62jTjpqmfnC8YD4v3By2bUlqRBAVWkjsPZXB
	 8cgrFnpwAJ6SrLKUd4NODFgiTuBfiVBVzAkb7TpLyPgN8kuo8fnYRH4kBJLFeuoePXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeqNQSAJ;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E065F606A32F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E065F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeqNQSAJ
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce13249fff8so112581a12.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432746; x=1797037546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hwYEKkzmfYPCESC90rO5O3e1Nw5vhcgI2stiDlCW2Ow=;
        b=FeqNQSAJSWpEaxLvpFQlTZrExqWzRk+bmmt8CxMUgjl7balmJD3fUg10mB4zUggK2o
         KoqT2O7Wd/cpbJew/NpY+JTn4Qs/gYTA45W73ji+5vU1ehPkx7PKHX+7Sx1igr7TTAuF
         mi58Q9R3nFgDVLipkikbj50nxjyGdq2oBh6ozk1D3mwYXwvzTIX+/LUJgK+vsQ7cKbrM
         mQYOi3cUoaqPaYeWYi/RUwtAFzsLFQaqQp2E5SKNS65Q5XCrOJd3X5PomGd+Q5rjhmog
         LwjoPxJkD5aW9GwXFBnuV6382gakZY+Ty75MDDgo+8wbDLtTG5iLIcm+kx7J2HqGdW75
         Yc+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432746; x=1797037546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hwYEKkzmfYPCESC90rO5O3e1Nw5vhcgI2stiDlCW2Ow=;
        b=OGjejEBRcNRPE+2B7X98rtKAWwvrHs2hvge58DY+ZjShGHVBiGyHGuWG5ow48Oc83n
         NTS8k6Fq+6ozV2A14t90Q42E3GWEqqJgBhS5iH3g2pLEULCKP51sCL24NDszSXKIIZtC
         m/Hu631E70iDBBlWUi7r8u7jycYmylRjEDPTwkkMHD1Qg8E2Se7AzKaWsqqq4g3efgvp
         B8GiTpp8GuX63vqOiRRkcDfZ9XwooQdPNk9fsxSn1d4KiRddeNPOGL2moqRuwWqq6fI6
         HPzXfKoGB0eXpMHIhj5a7yBNBPtg2ud79gDtXg6XxrqRX8p6/txgfCZNoD3Nkv4OhgV2
         8uww==
X-Gm-Message-State: AB4q+uFcOD/2hmMTKhOc6sZIpKrVh0uAZZ3Vi6bqvrbdQXVcvd1g4Jbm
	QNJiLDCD6BuLtDMfvI64jkg/hjfHnykTpryDgRdMqQYGB5UNWB1nodVd+nDdKA==
X-Gm-Gg: AZFdTZe0beCWYnUMi0t+PUCz0xZC+6djvl5G25qWMcmekuuFRXhCSby98KKqt4EFnWp
	fPfjqCufszfuiDqrnZdiNZbM5c4E7ItMZp7LfZlPY3dc+t7uVfnCeNnMitBwgipQFlWL5Dvzct4
	r7nYVeKj57LdlsfAHXa5QFv1iM32nQtiyA3yps3HMVNMa+uh9hKZ+dzlWHSvirl6B4gvB7/EB2b
	GF0coVn9ZLTYhpxYA0lEQbJMRrQHdttJKw4jg2fSo5LKwbkdtNCMDqVUROPU58MhENqyBwJNypy
	q6S6AWEo0uVY4ZWbfxI6+L2vg1LHj+E+D8QKFUKgLe6KvCgIttM9qGo1Lehf3Q/CtkWhQ/TH3qE
	Bvvxkno4M02di4mym3v9PRLP8X9ehgVM59uUy+yV2feZHQnG24uxuEkO+rab70Lx5XLVWOcMVKT
	0unklquC4RYbfaNE2ktOHmK0noeUlhURBsEvGJvLLTJXLV0wyIKrn5G6qaLPBRqpWOUZlQO8eFP
	9S5b4ZlAl82x4BhW72oVqZJa7mdt5zYgc7hHYKBzplRxg/QMbAe4H3J9aUE50IVTHDd7a+lNXzv
	EZUX4nx0AciN6AdmZdVM4npmYiGsPT5Y7zIqgWLT9mAK6PwBUyKxmu6hDbbA9+VvynY95UuVp/z
	80HppRTXIYK7/KbtJDPlSuc6UDJflHeyiNCNnhgiX6dNmcL4o0HchtLRBYFP3T0DYuPPxfjyEJh
	Ke5oE+uKYWyPv6DRv/cITl
X-Received: by 2002:a17:90b:514d:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b5e068dd5cmr2030096a91.38.1796432745841;
        Fri, 04 Dec 2026 17:05:45 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm11799163a91.9.2026.12.04.17.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:05:45 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 4/4] selftests/bpf: Test places of programs and maps in a light skeleton
Date: Sat,  5 Dec 2026 01:05:19 +0000
Message-ID: <20261205010519.2565529-5-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
References: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

Load a signed light skeleton with an arena, struct_ops, and programs and
maps that are not loaded.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/testing/selftests/bpf/Makefile.skel     |  3 +-
 .../bpf/prog_tests/struct_ops_lskel.c         | 32 ++++++++++
 .../selftests/bpf/progs/struct_ops_places.c   | 63 +++++++++++++++++++
 3 files changed, 97 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_places.c

diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 2b8ceecacb29..f1708da95e74 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -38,7 +38,8 @@ LSKELS := fexit_sleep.c trace_printk.c trace_vprintk.c map_ptr_kern.c 	\
 	struct_ops_vmlinux.c struct_ops_mod.c				\
 	test_ksyms_strong_typeless.c
 
-LSKELS_SIGNED := fentry_test.c fexit_test.c share_subprogs_signed.c atomics.c
+LSKELS_SIGNED := fentry_test.c fexit_test.c share_subprogs_signed.c atomics.c \
+	struct_ops_places.c
 
 # Generate both light skeleton and libbpf skeleton for these
 LSKELS_EXTRA := test_ksyms_module.c test_ksyms_weak.c kfunc_call_test.c \
diff --git a/tools/testing/selftests/bpf/prog_tests/struct_ops_lskel.c b/tools/testing/selftests/bpf/prog_tests/struct_ops_lskel.c
index a1fe16af6934..f3eda59c1d1d 100644
--- a/tools/testing/selftests/bpf/prog_tests/struct_ops_lskel.c
+++ b/tools/testing/selftests/bpf/prog_tests/struct_ops_lskel.c
@@ -1,11 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/btf.h>
+#include <linux/keyctl.h>
 #include <test_progs.h>
 #include "network_helpers.h"
 #include "test_btf.h"
 #include "struct_ops_vmlinux.lskel.h"
 #include "struct_ops_mod.lskel.h"
+#include "struct_ops_places.lskel.h"
 
 static int set_tcp_ca_cb(int fd, void *opts)
 {
@@ -115,6 +117,34 @@ static void test_module(void)
 	struct_ops_mod_lskel__destroy(skel);
 }
 
+static void test_places(void)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	struct struct_ops_places_lskel *skel;
+
+	if (!env.has_testmod) {
+		test__skip();
+		return;
+	}
+
+	skel = struct_ops_places_lskel__open();
+	if (!ASSERT_OK_PTR(skel, "open"))
+		return;
+	skel->keyring_id = KEY_SPEC_SESSION_KEYRING;
+	if (!ASSERT_OK(struct_ops_places_lskel__load(skel), "load"))
+		goto cleanup;
+
+	ASSERT_EQ(skel->maps.not_created.map_fd, 0, "not_created");
+	ASSERT_EQ(skel->progs.not_attached.prog_fd, 0, "not_attached");
+	ASSERT_EQ(skel->progs.not_loaded.prog_fd, 0, "not_loaded");
+	ASSERT_OK(struct_ops_places_lskel__attach(skel), "attach");
+	ASSERT_EQ(skel->bss->mul_result, 4 * 6, "mul_result");
+	ASSERT_OK(bpf_prog_test_run_opts(skel->progs.alloc_arena_page.prog_fd, &opts), "run");
+	ASSERT_EQ(opts.retval, 7, "alloc_arena_page");
+cleanup:
+	struct_ops_places_lskel__destroy(skel);
+}
+
 static void check_crafted_btf(const char *field_name, __u32 int_off,
 			      __u32 int_bits, __u32 int_sz, __u32 member_bit_off)
 {
@@ -195,6 +225,8 @@ void test_struct_ops_lskel(void)
 		test_vmlinux();
 	if (test__start_subtest("module"))
 		test_module();
+	if (test__start_subtest("places"))
+		test_places();
 	if (test__start_subtest("invalid_local_btf"))
 		test_invalid_local_btf();
 }
diff --git a/tools/testing/selftests/bpf/progs/struct_ops_places.c b/tools/testing/selftests/bpf/progs/struct_ops_places.c
new file mode 100644
index 000000000000..7f0c9ab2ba88
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/struct_ops_places.c
@@ -0,0 +1,63 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_experimental.h"
+#include <bpf_arena_common.h>
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 16);
+#ifdef __TARGET_ARCH_arm64
+	__ulong(map_extra, 0x1ull << 32);
+#else
+	__ulong(map_extra, 0x1ull << 44);
+#endif
+} arena SEC(".maps");
+
+int mul_result;
+
+SEC("?raw_tp/sys_enter")
+int not_attached(void *ctx)
+{
+	return 0;
+}
+
+SEC("struct_ops/none")
+int BPF_PROG(not_loaded)
+{
+	return 0;
+}
+
+/* The map turns it on */
+SEC("?struct_ops/test_2")
+void BPF_PROG(mul_args, int a, int b)
+{
+	mul_result = a * b;
+}
+
+SEC("syscall")
+int alloc_arena_page(void *ctx)
+{
+	return bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0) ? 7 : 0;
+}
+
+struct bpf_testmod_ops___places {
+	int data;
+	void (*test_2)(int a, int b);
+	int (*none)(void);
+};
+
+SEC("?.struct_ops.link")
+struct bpf_testmod_ops___places not_created = {
+	.none = (void *)not_loaded,
+};
+
+SEC(".struct_ops.link")
+struct bpf_testmod_ops___places mul_ops = {
+	.data = 6,
+	.test_2 = (void *)mul_args,
+};
+
+char _license[] SEC("license") = "GPL";
-- 
2.55.0

