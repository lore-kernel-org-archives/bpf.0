Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669991;
	b=pP4PdM9TskUeezsiWO5HBDAcCGKqNuO18c3UFO0aLBoLI2RVywuH5xO2jGzI+uc1IRse
	 raQ1wJe1VzOpwg99W/arpO58G6Q+22r3tpxukLAOyOhFbcwh7avTivAMc25uQ0Y/GaY01
	 hrbNv+YLWokMccQEjUPGS+0FfC5/Vb9T715mmuLww7coipU+UyBCTKcjM53wCP/Djey1r
	 awTfm4H93lkeJbln8mlygIPzC6VLvwkrxKvILaveLQFz4Imv87W1aonLI4UUVvYk4Q55h
	 8E4VlPQT5NKlTBuZBg+JV/UpB0B2TG7CcdYLbEByoIczJiL7hy0H8bEhdgjFgeJcTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669991;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TeE3JVlJ27/K784LyfyLk9TFJjcBoMw+zJzKzQ2uuN4=;
	b=CHA7PMt84eA4w5Ttge+SVvTx3d5OPPxSbM30VIQ1BWCb+5UlVBoRuUB1jIPVLLydzPiy
	 tpSXdKt03LgQBtEH1JUCBu+14igbPujsWtAt1/vhw8NzBEML4MpbLNZUS0FZz0erVflRu
	 Vj5Qm3Yx80RipwiANVq4QZZsVqBhNmRi+8OSwcxp1DDDjnZNjtfB5gRUpTe2YOWMijvvC
	 t1cOzez8TVus+FAUOBzp94d6Umv7qGFlwJzSYmMCJ3GtqxOgO2gjJMtAQD59HgCpDan7h
	 L9M28CxN361H3G5iqypJnJ/Z7aG9+6DvZXwZ7cnFgriXdFLwx/uUiSM89gCMLk8Wbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L6Vsfj4U;
	arc=none smtp.remote-ip=91.218.175.203
Received: from mta0.migadu.com (out-203.mta0.migadu.com [91.218.175.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2559D606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 18:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2559D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L6Vsfj4U
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=r6x7ljysQljcgrvxQsORFbWejwN3cNiT38fsBbIk5mI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796669989; v=1; x=1797274789;
 b=L6Vsfj4U+MXOSt+VF4CSIXy9VyUO6H89nvScejUIEfL7YqqRh7m6muxhWPGsGelE/3HeNTuO
 cj/9C+j2b6Grbjcu3XeSXo2Z8CU/MGkBHZB5AK6jmDcZDgPF8ICrEhJ0M4Ju5wLGyjDSf4wP4Nl
 bApt/ZI0pyJvOvLtB3JaycN8=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eaab64a193631ba0;
	Mon, 07 Dec 2026 18:59:49 +0000
X-Mizu-Trace-ID: eaab64a193631ba0
X-Migadu-Flow: FLOW_OUT
From: Yonghong Song <yonghong.song@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	kernel-team@fb.com,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>
Subject: [PATCH bpf-next v3 2/2] selftests/bpf: Test enum value relocations of an ALU imm
Date: Mon,  7 Dec 2026 10:59:40 -0800
Message-ID: <20261207185940.26668-1-yonghong.song@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207185912.26513-1-yonghong.song@linux.dev>
References: <20261207185912.26513-1-yonghong.song@linux.dev>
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

Relocate the imm of a mov against an enumerator in vmlinux BTF.
DCACHE_PRIVATE is 0x80000000 and PERF_EVENT_STATE_OFF is -1. A 32-bit
mov gets 0x80000000 but not -1, and a 64-bit mov gets -1 but not
0x80000000. A local value with bit 31 set accepts both. The test loads
raw instructions with a CO-RE relocation, so it doesn't depend on the
compiler.

Without the libbpf fix, the two out-of-range cases load with a wrong
value:

  enumval_imm:FAIL:DCACHE_PRIVATE unexpected DCACHE_PRIVATE: 'value out
  of range' is not a substring of '...
  prog '': relo #0: patched insn #0 (ALU/ALU64) imm 1 -> 2147483648
  ...
  enumval_imm:FAIL:PERF_EVENT_STATE_OFF unexpected PERF_EVENT_STATE_OFF:
  'value out of range' is not a substring of '...
  prog '': relo #0: patched insn #0 (ALU/ALU64) imm 1 -> 18446744073709551615

Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Signed-off-by: Yonghong Song <yonghong.song@linux.dev>
---
 .../selftests/bpf/prog_tests/core_reloc_raw.c | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
index 51f42b02a267..aad90e9dff0f 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
@@ -309,9 +309,52 @@ static void test_bad_local_id(void)
 	close(btf_fd);
 }
 
+/*
+ * Relocate the imm of a mov to an enumerator of vmlinux.
+ * DCACHE_PRIVATE is 0x80000000, PERF_EVENT_STATE_OFF is -1.
+ */
+static void test_enumval_imm(void)
+{
+	struct {
+		struct bpf_insn mov;
+		const char *type, *name;
+		bool fits;
+	} tests[] = {
+		{ BPF_MOV32_IMM(BPF_REG_0, 1), "dentry_flags", "DCACHE_PRIVATE", true },
+		{ BPF_MOV64_IMM(BPF_REG_0, 1), "dentry_flags", "DCACHE_PRIVATE", false },
+		{ BPF_MOV32_IMM(BPF_REG_0, 1), "perf_event_state", "PERF_EVENT_STATE_OFF", false },
+		{ BPF_MOV64_IMM(BPF_REG_0, 1), "perf_event_state", "PERF_EVENT_STATE_OFF", true },
+		/* bit 31 of the local value is set: both forms fit */
+		{ BPF_MOV64_IMM(BPF_REG_0, -1), "dentry_flags", "DCACHE_PRIVATE", true },
+		{ BPF_MOV32_IMM(BPF_REG_0, -1), "perf_event_state", "PERF_EVENT_STATE_OFF", true },
+	};
+	int i, enum_id, str_off, prog_fd;
+	struct btf *btf;
+
+	for (i = 0; i < ARRAY_SIZE(tests); i++) {
+		struct bpf_insn insns[] = { tests[i].mov, BPF_EXIT_INSN() };
+
+		btf = btf__new_empty();
+		if (!ASSERT_OK_PTR(btf, "btf_new"))
+			return;
+		enum_id = btf__add_enum(btf, tests[i].type, 4);
+		btf__add_enum_value(btf, tests[i].name, tests[i].mov.imm);
+		str_off = btf__add_str(btf, "0");
+		ASSERT_OK(btf__load_into_kernel(btf), "btf_load");
+		prog_fd = load_core_relo_insns(btf__fd(btf), insns, ARRAY_SIZE(insns), NULL, 0,
+					       enum_id, str_off, 0, true);
+		ASSERT_HAS_SUBSTR(log, tests[i].fits ? "patched insn #0" : "value out of range",
+				  tests[i].name);
+		close(prog_fd);
+		btf__free(btf);
+	}
+}
+
 void test_core_reloc_raw(void)
 {
 	test_early_core_relo();
+	if (test__start_subtest("enumval_imm"))
+		test_enumval_imm();
 	if (test__start_subtest("bad_local_id"))
 		test_bad_local_id();
 }
-- 
2.53.1-Meta

