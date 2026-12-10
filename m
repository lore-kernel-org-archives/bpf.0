Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871738;
	b=kc5eCQAdxJULpjOrwa4HxSVpnwbKnVf3P5035OMJvYPis1KDkWjnGNehz9OhHYARJCpw
	 1uHFAHwqB0Fb2nvXQdIgkHnySFZ1VHLPTgMejwEnjHb7gdehnM8Mlls6G1zWc9U3CI0Ue
	 8VINdytJcOLOyfUAeGTo2jSWCij5Ah5RDMpR4uPcymeT02cTzOPXwHDEbMvjF/tegEryO
	 cGZZ5QZ6qYd/7T7dkT7gCt473+95sCHMwlGYyaLs93cupkoobAXM34CpcE3eaVY1QmKqt
	 Q6sYqMir0DSSeydswqEV/tIlafF1AeJwiTKWMlCoLNmmIluIM1APcx4eu80wlxv86Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871738;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mDWmh2LREb1c2xsctO7fa9IKLopO0Zu9IPbRaxyqkdU=;
	b=q4o74kw4NxK+Ywt+zdDPZcm5sifNsh4gkC4RjS/UKWHCPjRgGxYXKXIByrTbGrqyCsPm
	 FQzW+rMufGj4awg83rG4+x/rTpr9BKnOYUmFPvZiFGnAZyOsFszUYf1fBT5I07koRDZYA
	 KH+acB8epmNf8pq+PmKuT7s8TGgdshbVQe7at8o5/vXoRE+dITmSaI718XeEq8+xcLE+3
	 Xccr9Y4XtZJnNS4rtCIjt5OppfoLY9WvVcXQKxHDNfwZYsqNeA0QVivairtvwnSl4/jxw
	 ZFufwsPkJtMpmiV8nOhg1FftuhXjff0zc1NTazCTflxJC7b0OP0QW7mwq+prCws0MkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hMJMDGzR;
	arc=none smtp.remote-ip=95.215.58.3
Received: from mta1.migadu.com (out-3.mta1.migadu.com [95.215.58.3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05B1606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hMJMDGzR
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zTao2iTSit1eHAoljnA8+tyY2OBpQU/p3A2cphET/OM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871735; v=1; x=1797476535;
 b=hMJMDGzRGXD/OJaKSvScXAWzTaOWJTF+NqVJdILS92bPXjoh71IHFWIf1iYhaECseWWeQUa/
 EZP46PS2g9wERFrGYEd4tpmlhHpM/eWAmCqqZIUy+Wmuw8jvBgGHUpth7gU3DqdoTe3J7JuACor
 VeXPWvaahYdERPhF+7TzdD8s=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 96b46f147166e181;
	Thu, 10 Dec 2026 03:02:15 +0000
X-Mizu-Trace-ID: 96b46f147166e181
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
Subject: [PATCH bpf-next v4 2/2] selftests/bpf: Test enum value relocations of an ALU imm
Date: Wed,  9 Dec 2026 19:02:08 -0800
Message-ID: <20261210030208.45214-1-yonghong.song@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210030132.45016-1-yonghong.song@linux.dev>
References: <20261210030132.45016-1-yonghong.song@linux.dev>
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
0x80000000. The test loads raw instructions with a CO-RE relocation, so
it doesn't depend on the compiler.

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
 .../selftests/bpf/prog_tests/core_reloc_raw.c | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
index 51f42b02a267..9f17f4126a92 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
@@ -309,9 +309,58 @@ static void test_bad_local_id(void)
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
+		if (!ASSERT_OK(btf__load_into_kernel(btf), "btf_load")) {
+			btf__free(btf);
+			return;
+		}
+		prog_fd = load_core_relo_insns(btf__fd(btf), insns, ARRAY_SIZE(insns), NULL, 0,
+					       enum_id, str_off, 0, true);
+		if (tests[i].fits) {
+			ASSERT_GE(prog_fd, 0, "fits_load");
+			ASSERT_HAS_SUBSTR(log, "patched insn #0", tests[i].name);
+		} else {
+			ASSERT_LT(prog_fd, 0, "poisoned_load");
+			ASSERT_HAS_SUBSTR(log, "value out of range", tests[i].name);
+			ASSERT_HAS_SUBSTR(log, "substituting insn #0", "poison_log");
+		}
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

