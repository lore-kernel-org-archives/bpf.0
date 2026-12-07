Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621319;
	b=OGjDw/lspj2lI+KRgC9/0MEsIxA+rfP8V4LD1qns4kLdNdaiF8W61yI5G2akCOx4OH65
	 Uy1+cxDqm9PuCoPizBwCYSa4BNYZ0GY35Gh0Q5iR0fwL+cA9+3W+tIMnxOQ0VPmrW+7pZ
	 6sX8r7k9krsguXM7muNijjlQC7haDU6KMzRGJ/PjXvmpqbN5Ulr/iGN6hQ59k4B0zFeO3
	 GjrvXD81VFkBEWXBpC3/qalDO3e9S3cM1Ipza+UC4XBOP8lj/vuiyX34WpAYshCrr4Vps
	 Jqkfcm6LjlPZ/VdVykqnU7lo9E5fgdtPbug8vQpK/VPF5Aw7ogLMiUUF2Ke2qzBO1Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=OCzYh0Y//eVJeAlSbcKdXhnKKDnlLixtSzEL8pscb1Y=;
	b=mkKQ94X7Zli6xb3LweuqnVLCccvV2R1p3aCJhLSL2jpoTLN1n8t0l3nTc0yzW+xTC37y
	 zNRcgb8qNLs82Hv9ESg2KGeml0y6cxtZiNoFOpDLt/QLnhO/AZDGShEWXRiolOhrj/Uqc
	 5cklEHpFgHz3HUbGqyBBliCNAPRZ2lC0eBGa5Lo9I95AXj3tr1vzNWtGOjbFnvqLzDL47
	 Nt0kt/tFoHN9l9Q4ryhPknTfe+IgBQJE1GwvaxQBFxGA0WO8s1DnM44HIhErYuGdOO3zr
	 7eMDbyA+EIK0+FXnztHl7e6n2H16zIgFcLeYuc0O90Ud8pC3fiWE1vGI8xu9/Z23C6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkK7L7HC;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16A7606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 05:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkK7L7HC
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9906870a9baso1336290241.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 21:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621317; x=1797226117; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCzYh0Y//eVJeAlSbcKdXhnKKDnlLixtSzEL8pscb1Y=;
        b=xkK7L7HCCZF7fUX+QQ8OQEAX50Ybmo43Wu/Bvw0COibXV2sg/FyC2aQQvStAQk9ZrX
         n2wDHJBJHN4QUhlUnurZdASiom8dkJ/iSqvw0Eddb9V//YiXnnUFJCz3jIwjjIrfNhN0
         5HGIFdhfyiEC29BAl9v/eZj0hiPt1sWkI9t78sD2S4pvWik2jSKQmuQuydQYSRsqrIRv
         qddXhAImibLgDhWKHuBeyySQsb6rYX0IF9gdks1UZHQypz/yKyxuqzs95A99/9JzY9bU
         VR164pzQW1F3g5bdlwX9y33CSf09vqPIn111exO9I6vow1RNUXem2ZzY+GvHcZn97jR8
         mqig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621317; x=1797226117;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OCzYh0Y//eVJeAlSbcKdXhnKKDnlLixtSzEL8pscb1Y=;
        b=tA0/QJRWUPqUZ241IwomStLEuSw/TRloOv3D29EOcBbglTS4gAEIYGLC1XZ/5xXj63
         20BMTCgxbSEXfYqEOkUUrn4YZNmbDsYXHHV3rPonmBxle3k0I+1hAIh6EM3gm21tRz7N
         UdLNAnk+7mHA2U5HNm3/1ri7Ur6nUdII3imemBJ4OmIxbccrGDrZ960DtCkXW9uHpiNA
         omCR7nmQjGkgkoUp+LFkrKG/oIYLSPIxkGYt391rdmpdwUCbe1finpXaZ8RNYh75gHu5
         k8cqobKfPjX0mkmQ+ncgfcYCUXeR1TLTIJQRZKSfEo9w6Nc0g6Dhwc7woWerjsDxATET
         flYg==
X-Forwarded-Encrypted: i=1; AL+hErHJA5VTI5Ad1J9BRBHR8zHRUM7Eu7poQ2gl9UEq+/Yjw4Ql4+sjLTWJFuLm/8KEUY3Q1Ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtNLz1kMThCjPL7SRh/1RH07ZNU35Q8jeFdNuRQeiggEIaVMPi
	1l2qsGXp4vLI2aU0tOZjw6p2K54zgMYZt2Stbn9hG58AG95iVKDB7R8A
X-Gm-Gg: AZFdTZfs+BiSHxUlIM7TGaqt1Wkw+YWYHxKvwlCmZTBAVnYk1oIx2IkDgOU/QvONH6A
	90BwQiUs0g8XTwL40mlZavFsDElJ7uFJO8xgcoupNatdcoMWeYyKZlhPVTv1PcQsX6pV7ydCLBt
	+FOUewaqWjDnXjy9q4NqvTTcDUuFSguekWPU8PT9qhOOhjUWKUhPV3yPLUJC+YbKUvtxndTUA6Z
	5S0LG8Hv/FxmZYl+/8RgnQ8/RHfqvpsyYOZRbC6LThFpYN5Q9vkJKA7nrb/8EU10bl4ftJEAufd
	RfIirgwMGnJt36v8Fx2o+Dkh+gwEYoB/Ax/sVTFTEGlnxnN+MwCUGrD3ygzrKlbTGuSfeVBPN9P
	boWlwG1s8GDR5Ld3MWxYf6WTAQCdASrhKs4dDr82FjovVn1XpnsAoYYPT+nSHhBt14m8aZ8fNxX
	Uy4GFpMzfUWTVxdmqPS9nQbG4z30MqgVdRsthnrLnMNGw9AIMDiSPwBCbZRw8Lq5p9C8cBBq4TL
	NQH6HYJ35cHW2VMAkHxXLn3Pf1SXZ/566Q5kkehlKfB/91w2fNCEK/K3i8JxfNME1MA2zBEotvn
	iObv6OAIRz4oLKlpAL25vFaYuTQ9phVY56O/pHHx8ROXQ958kSFuaWJ+U22kYD/fMxDA3lOIBf8
	hXHDSS4UPUVy6XwZzrkJ8s00L63yYyuEdNJPcBNBbdJykTJRJx1PxWzXvWQ==
X-Received: by 2002:a05:6102:3ec3:b0:7c7:f976:ea9c with SMTP id ada2fe7eead31-7daec79a3afmr8663485137.13.1796621317398;
        Sun, 06 Dec 2026 21:28:37 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96977casm5160194137.3.2026.12.06.21.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:28:36 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 21:28:33 -0800
Message-Id: <DNE93P8NFYUJ.4QNZ327VGKJB@gmail.com>
To: "Yonghong Song" <yonghong.song@linux.dev>, <bpf@vger.kernel.org>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Eduard Zingerman" <eddyz87@gmail.com>,
 <kernel-team@fb.com>
Subject: Re: [PATCH bpf-next v2 0/3] libbpf: Poison an ALU relocation whose
 value does not fit in the imm
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261206183026.35420-1-yonghong.song@linux.dev>
References: <20261206183026.35420-1-yonghong.song@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 06, 2026 at 10:30 AM Yonghong Song <yonghong.song@linux.dev> wrote:
> Patch 2 tests relocations whose target values fit in the imm, also from
> 8-byte target enums and with negative values. Patch 3 tests target
> values that do not fit, which make the load fail.
>
>   [1] https://github.com/llvm/llvm-project/pull/232498
>   [2] https://github.com/llvm/llvm-project/pull/246702

selftests are growing too fast. It's 254 lines for a 19 line patch.
No released clang has [2], so I think CI will skip all 8 cases.
In test_progs none of them needs the 'insn->imm < 0' part of
insn_imm_fits().
test_progs-no_alu32 uses -mcpu=v2. If clang emits ld_imm64 there,
___err_uint loads and the test fails.

can we use core_reloc_raw.c instead ?
It relocates raw insns against vmlinux BTF, so any compiler works.
Values above 32 bits are not covered. The kernel doesn't match
an enum with an enum64.

No need to change insn_imm_fits() because of sashiko.
BTF before v6.0 doesn't say whether 0xffffffff is -1.
The local value decides. When it's 0, a target of -1 is poisoned there.
Pls add that to the log of patch 1.

Instead of patches 2 and 3. I didn't try to build test_progs with it:

diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
index 51f42b0..aad90e9 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
@@ -309,9 +309,52 @@ out:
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

pw-bot: cr
