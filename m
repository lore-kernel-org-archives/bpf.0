Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527250;
	b=mkrgY2Uy7M0avGtxghai8Eoxoh6bBi5Ew5NbY3gCIAt60thaOO+3Cd04TCwFz3YBQYgd
	 Wr07hEwf2Er8tttuMtmaJiHfLH/y9h1J6O1qd2YBsv+TA4Hj56zK0Tg2CEZGGcoxGiWgW
	 pLn/H8CYuBIueWYhqLNH+HS/QLBAYLfM05w2vFW8O9sbdFk/LCkpFvbR6Xjh4rWX4unF5
	 BrstlTuISgGAS6I59oRE9ZaRzNBcSq+CPYQ0UlnwFQubOxDu4gCC4rxIRkVNigrkYbvHV
	 ktLdg7jg63KKawGBCZuY9olzOYwfHIcxGDhNTAvmDZ3kAEAUu0UJ9thfwgW3WchSC0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=HRLiIqNYD1ow7ZBBM2/THfi+NDzz2Ay+UQQ3nD0Am3E=;
	b=xkIbZ0p1zN3Uc/YZ3OPtJwoLgc8jg0Cuz/CpvBmj+16I2Z/Ri4S4GSNgSVfGKmqKU/3I
	 yVBsok/NLzoLzXhzJVupP2/sY43NRKJ0cxyfNha58cGE93cuq8TwXtpnLqZquAr2ZnMlZ
	 eLk68mndtdmPGAfc0+EwSjXPd+kKR8zOzt3D2hrRNJK/xKWcNpRCkZezWCFsXUHygjJme
	 AMDW4+N1Bn11mcs2Up4KtaaSXU3kI+Eb1lMr+eA53Z3FnbQMo6GWcarcghfNkynJXmQ+O
	 4Irs29lw8OuR80AvGlax/biBHduCt9Cnj0K/qcGeFn39fvrNLTUhF+mQc7VxRS0uocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeaiFV57;
	arc=none smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C66606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C66606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeaiFV57
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-92443d5db3fso4956906d6.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527249; x=1798132049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRLiIqNYD1ow7ZBBM2/THfi+NDzz2Ay+UQQ3nD0Am3E=;
        b=QeaiFV57FbHfj7QurPhWZb7ucA26HBNUn6b5z2OblIz1rx6kLvqFZFWr4MVlDGcxud
         FF+ih6QxXttu5k0/l8QUMzTuScS+N+BTJEE5i2Akx45+QYrRETQkAq2uDdEysOUApnVN
         vvpvF+pAgiuC1Ilh7/CK7IrpwHTw8Yc8QlGAtpsKGTr314ar2E7F9T673svr6JN2J5yp
         QMnv8+mB/zCmAKveroVKaYXoOcvwl+ISjebDm1XCYkBNp0TNFtJ+t5e87GiLzYtzi5PG
         MIuBldJT0k8HZ6OBiRO40eEnAeTjTcLG1st4YxVE6RTcbYNO7vrS7UKJua4LfkMfe3DK
         hhiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527249; x=1798132049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HRLiIqNYD1ow7ZBBM2/THfi+NDzz2Ay+UQQ3nD0Am3E=;
        b=0c7QQBm40jh+q+9LTZCc2fNJIAPMBVjgaqNqHVVFYR+XiMowPiMXmRRwUMfBlDkS61
         MJXayByL1fSrQHAqajmyHrtjZyGWwnoclxbp6mURSzwPwM3YW+DjcNmJwMuSanfml+nb
         jj/BZesQQmnZVGPdkIM2ztPaPERl0+r3OVzG9NxpfORRYZg7fXO6CXZVjqgai6vKcGro
         MVmKafJbCN3/sTvSbqWJdcl6iVdDuVgd3wdYzFkA3+UF8KFDQoZDrcqv+0LloxjHxJ5u
         gZnd25fqEBJjGbR/qhCrYkqGsI1CSK7gh+8BzMf+VSDl+DvRFFEOm69NRYtQBu84Xjtw
         bbrQ==
X-Gm-Message-State: AB4q+uFee5wV2MQf7vlsAcp2KpeDMMQsaDjOEfaoDRWzGqsXEUTWU4Q8
	F0SJnWUpPTbl7dDRijIS3SoeGRijtBdkIdmtl15G5TQNJE2YnHDqmJSdd068ts0uXH0=
X-Gm-Gg: AZFdTZfOd+n9WhkHkHD3xImIW1DXea9DMG0+S5G5zb7BReDR4FOxp04qEYkqFhL2Ht3
	SUFkbkN1IAifRkY6CRd9uKDvHkG6O72I/amEbsBg2RS5axOfwPHkFR7HyEfgl+dKqVxNaC1CxOg
	5xRq0/3AqAkm7o7xubxm/ErUQj0ox4uXEjT0j6oy1CxtRprRWY1C1lHs7di4h3pbIXTpTbwZr7t
	LToBR8CRG02Gk0CPhD/9jARn8pF1yLu4YTXSUvXgqR6i2DLsOW/rKmabBylzHtad1w1UAjxxmb2
	nMK90OdYn0cLBsCXFBxI9YJsWZBnbK7JXyAe0k7Tr1H7mdVWEtjS+v5PhOqXUbf2PeWLetUhm2/
	prWE0/5yorMqk118agPEyTMpa7Xg9TiJQC3DwSw1ybo6zjy0IZSTuk8KVXTVkI3KI8NBR6j9Sdf
	VwGpH5LDgsLeNr+N2vdNN1CubLEY42Iy50L+buIzBdexEoi6vRE11l+GwcG6ZcifbQUPM+zmt7U
	TIosrlnJ3y8KfOvW2WrwfpA4m8yiwR3VzLp5gYFwzEenZnFiHP7/hpsd9od/7Epf6W14WyAsqbj
	r+8/+8HPJbMI+zVyF2xoDfabedsJZNfwNVRnBMRqx80YyJmQfu3OuFMHLxUjA3Ux+hTAKLwEOAL
	20FZ70bR2Y+7+iO92xAjP+v64bh/CIRB2nvSIuPNiaTitzoE4Q2bHjJeiRA==
X-Received: by 2002:a05:6214:dc1:b0:924:435e:e2a0 with SMTP id 6a1803df08f44-9245337364amr46314176d6.40.1797527248288;
        Thu, 17 Dec 2026 09:07:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5c::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd35fsm48804076d6.23.2026.12.17.09.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:27 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 26/36] bpf: Cancel the program on a fault in a typed arena object
Date: Thu, 17 Dec 2026 18:06:28 +0100
Message-ID: <834bd009a69d28ed69a49fbc0de8064242d08079.1797527075.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=31878; h=from:subject:message-id; bh=UeyLy44CZeM677mvu7J4D05pSP+61IugBLXbXwecfOM=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTP0DU8Bt0z1dtuY7ngo9dXt53+qGYOkza4OJIdFLHtcz lxt1lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCJKLxkZdgcLVjh9nXci+te63kUOJv qxT99mmigZuvQ4rDj7YG5mCiPDpMiH64Suf/NmWWN7zDxu9g/unTNji+06P2yfv33OX6UUZgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Typed arenas are mapped chunk by chunk, so a typed arena pointer can
point to an object without a page, and the verifier cannot tell. Make
such faults cancel the program, as they do in the raw arena. There are
three cases.

An access by the program. check_arena_site() makes an access through a
typed arena pointer a fault site, and bpf_convert_ctx_accesses()
rewrites it to BPF_PROBE_MEM32 or BPF_PROBE_ATOMIC, so that it shares
the exception table entries and landing pads of raw arena accesses. A
typed arena pointer is already a kernel address, so the instruction is
marked typed_access, and the x86-64 and arm64 JITs, the only ones with
typed arenas, do not add the arena base to it. Objects start at slot
boundaries, so the verifier's alignment check of the offset holds for
the address too, and x86-64 leaves out the run-time alignment check
that it emits for other arena atomics. An atomic instruction on a typed
arena object is accepted only where the JIT supports it for arena.

A helper or kfunc that is given a typed arena object. This is a call
with an arena pointer: if the helper faults in the object, the arena
page fault handler maps scratch memory there, the helper finishes on
it, and the program is cancelled when the call returns.

bpf_kptr_xchg() on a typed arena object. Where the JIT inlines it,
bpf_do_misc_fixups() turns the call into the atomic exchange
instruction, so the verifier treats the call as that access by the
program, which can fault before the exchange. The landing pad then has
to release the pointer that the program passed in, so, as with the
exchange instruction, the function gets no hidden slots for references.
In a function that cannot be cancelled a faulting access is skipped,
which would lose that pointer, so the exchange stays a plain atomic
instruction there. Its fault reaches the arena page fault handler like
a fault in kernel code, the exchange is made in scratch memory, and the
kptr is dropped when the typed arena is destroyed.

These instructions are rewritten differently from other accesses and
calls. One instruction cannot access a typed arena object on one path
and other memory on another, and one call instruction has to be the
same kind of call on all paths: a call with an arena pointer, an
inlined access to a typed arena object, or neither. arena_call of the
instruction records the kind, and a program that mixes them is
rejected.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c | 23 ++++++-----
 arch/x86/net/bpf_jit_comp.c   | 75 ++++++++++++++++++++++-------------
 include/linux/bpf.h           |  2 +
 include/linux/bpf_verifier.h  |  6 +++
 kernel/bpf/arena.c            | 19 +++++++--
 kernel/bpf/core.c             | 13 ++++++
 kernel/bpf/fixups.c           | 59 ++++++++++++++++++++++++---
 kernel/bpf/pads.c             |  9 ++++-
 kernel/bpf/verifier.c         | 51 ++++++++++++++++++++----
 9 files changed, 200 insertions(+), 57 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 587f604f8504..49ddf6014135 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -1287,12 +1287,13 @@ static u8 emit_atomic_addr(u8 reg, s32 off, const u8 tmp, struct jit_ctx *ctx)
 	return tmp;
 }
 
-static int emit_atomic_ld_st(const struct bpf_insn *insn, struct jit_ctx *ctx)
+/* @typed: the access is to arena through a typed pointer, a kernel address. No base is added. */
+static int emit_atomic_ld_st(const struct bpf_insn *insn, struct jit_ctx *ctx, bool typed)
 {
 	const s32 imm = insn->imm;
 	const s16 off = insn->off;
 	const u8 code = insn->code;
-	const bool arena = BPF_MODE(code) == BPF_PROBE_ATOMIC;
+	const bool arena = BPF_MODE(code) == BPF_PROBE_ATOMIC && !typed;
 	const u8 arena_vm_base = bpf2a64[ARENA_VM_START];
 	const u8 dst = bpf2a64[insn->dst_reg];
 	const u8 src = bpf2a64[insn->src_reg];
@@ -1371,7 +1372,7 @@ static int emit_atomic_ld_st(const struct bpf_insn *insn, struct jit_ctx *ctx)
 	return 0;
 }
 
-static int emit_lse_atomic(const struct bpf_insn *insn, struct jit_ctx *ctx)
+static int emit_lse_atomic(const struct bpf_insn *insn, struct jit_ctx *ctx, bool typed)
 {
 	const u8 code = insn->code;
 	const u8 arena_vm_base = bpf2a64[ARENA_VM_START];
@@ -1381,7 +1382,7 @@ static int emit_lse_atomic(const struct bpf_insn *insn, struct jit_ctx *ctx)
 	const u8 tmp2 = bpf2a64[TMP_REG_2];
 	const u8 tmp3 = bpf2a64[TMP_REG_3];
 	const bool isdw = BPF_SIZE(code) == BPF_DW;
-	const bool arena = BPF_MODE(code) == BPF_PROBE_ATOMIC;
+	const bool arena = BPF_MODE(code) == BPF_PROBE_ATOMIC && !typed;
 	const s16 off = insn->off;
 	u8 reg = dst;
 
@@ -2590,6 +2591,8 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 	const int i = insn - ctx->prog->insnsi;
 	const bool is64 = BPF_CLASS(code) == BPF_ALU64 ||
 			  BPF_CLASS(code) == BPF_JMP;
+	/* A typed arena pointer is a kernel address. The arena base is not added. */
+	const bool typed = bpf_insn_typed_access(env, ctx->prog, i);
 	u8 jmp_op = BPF_OP(code);
 	s32 cmp_imm = imm;
 	u8 jmp_cond;
@@ -3193,8 +3196,8 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 			emit(A64_MOVZ(1, dst, 0, 0), ctx);
 			emit(A64_B(2), ctx);
 		}
-		if (BPF_MODE(insn->code) == BPF_PROBE_MEM32 ||
-		    BPF_MODE(insn->code) == BPF_PROBE_MEM32SX)
+		if ((BPF_MODE(insn->code) == BPF_PROBE_MEM32 ||
+		     BPF_MODE(insn->code) == BPF_PROBE_MEM32SX) && !typed)
 			emit_arena_ldst(code, dst, src, off, tmp2, tmp, ctx);
 		else
 			emit_ldst(code, dst, src, off_adj, tmp, ctx);
@@ -3231,7 +3234,7 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 		/* A zero comes from the zero register, any other imm through a register */
 		if (imm)
 			emit_a64_mov_i(1, tmp, imm, ctx);
-		if (BPF_MODE(insn->code) == BPF_PROBE_MEM32)
+		if (BPF_MODE(insn->code) == BPF_PROBE_MEM32 && !typed)
 			emit_arena_ldst(code, imm ? tmp : A64_ZR, dst, off, tmp3, tmp2, ctx);
 		else
 			emit_ldst(code, imm ? tmp : A64_ZR, dst, off, tmp2, ctx);
@@ -3255,7 +3258,7 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 	case BPF_STX | BPF_PROBE_MEM32 | BPF_H:
 	case BPF_STX | BPF_PROBE_MEM32 | BPF_W:
 	case BPF_STX | BPF_PROBE_MEM32 | BPF_DW:
-		if (BPF_MODE(insn->code) == BPF_PROBE_MEM32)
+		if (BPF_MODE(insn->code) == BPF_PROBE_MEM32 && !typed)
 			emit_arena_ldst(code, src, dst, off, tmp2, tmp, ctx);
 		else
 			emit_ldst(code, src, dst, off, tmp, ctx);
@@ -3274,9 +3277,9 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 	case BPF_STX | BPF_PROBE_ATOMIC | BPF_W:
 	case BPF_STX | BPF_PROBE_ATOMIC | BPF_DW:
 		if (bpf_atomic_is_load_store(insn))
-			ret = emit_atomic_ld_st(insn, ctx);
+			ret = emit_atomic_ld_st(insn, ctx, typed);
 		else if (cpus_have_cap(ARM64_HAS_LSE_ATOMICS))
-			ret = emit_lse_atomic(insn, ctx);
+			ret = emit_lse_atomic(insn, ctx, typed);
 		else
 			ret = emit_ll_sc_atomic(insn, ctx);
 		if (ret)
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 3937bdd155ee..0f4a9ba96df7 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -1460,10 +1460,19 @@ static void emit_ldsx(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int off)
 	*pprog = prog;
 }
 
-static void emit_ldx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, u32 index_reg, int off)
+/*
+ * The _index emitters serve the accesses to arena. @index_reg is X86_REG_R12,
+ * the arena base, or -1 for a typed arena pointer, which is a kernel address.
+ */
+static void emit_ldx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int index_reg, int off)
 {
 	u8 *prog = *pprog;
 
+	if (index_reg < 0) {
+		emit_ldx(pprog, size, dst_reg, src_reg, off);
+		return;
+	}
+
 	switch (size) {
 	case BPF_B:
 		/* movzx rax, byte ptr [rax + r12 + off] */
@@ -1486,10 +1495,15 @@ static void emit_ldx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, u32 i
 	*pprog = prog;
 }
 
-static void emit_ldsx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, u32 index_reg, int off)
+static void emit_ldsx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int index_reg, int off)
 {
 	u8 *prog = *pprog;
 
+	if (index_reg < 0) {
+		emit_ldsx(pprog, size, dst_reg, src_reg, off);
+		return;
+	}
+
 	switch (size) {
 	case BPF_B:
 		/* movsx rax, byte ptr [rax + r12 + off] */
@@ -1508,16 +1522,6 @@ static void emit_ldsx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, u32
 	*pprog = prog;
 }
 
-static void emit_ldx_r12(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int off)
-{
-	emit_ldx_index(pprog, size, dst_reg, src_reg, X86_REG_R12, off);
-}
-
-static void emit_ldsx_r12(u8 **prog, u32 size, u32 dst_reg, u32 src_reg, int off)
-{
-	emit_ldsx_index(prog, size, dst_reg, src_reg, X86_REG_R12, off);
-}
-
 /* STX: *(u8*)(dst_reg + off) = src_reg */
 static void emit_stx(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int off)
 {
@@ -1553,10 +1557,15 @@ static void emit_stx(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int off)
 }
 
 /* STX: *(u8*)(dst_reg + index_reg + off) = src_reg */
-static void emit_stx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, u32 index_reg, int off)
+static void emit_stx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int index_reg, int off)
 {
 	u8 *prog = *pprog;
 
+	if (index_reg < 0) {
+		emit_stx(pprog, size, dst_reg, src_reg, off);
+		return;
+	}
+
 	switch (size) {
 	case BPF_B:
 		/* mov byte ptr [rax + r12 + off], al */
@@ -1579,11 +1588,6 @@ static void emit_stx_index(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, u32 i
 	*pprog = prog;
 }
 
-static void emit_stx_r12(u8 **pprog, u32 size, u32 dst_reg, u32 src_reg, int off)
-{
-	emit_stx_index(pprog, size, dst_reg, src_reg, X86_REG_R12, off);
-}
-
 /* ST: *(u8*)(dst_reg + index_reg + off) = imm32 */
 static void emit_st_index(u8 **pprog, u32 size, u32 dst_reg, u32 index_reg, int off, int imm)
 {
@@ -1816,7 +1820,7 @@ static int emit_atomic_ld_st(struct bpf_verifier_env *env, u8 **pprog,
 }
 
 static int emit_atomic_ld_st_index(u8 **pprog, u32 atomic_op, u32 size,
-				   u32 dst_reg, u32 src_reg, u32 index_reg,
+				   u32 dst_reg, u32 src_reg, int index_reg,
 				   int off)
 {
 	switch (atomic_op) {
@@ -1839,7 +1843,8 @@ static int emit_atomic_ld_st_index(u8 **pprog, u32 atomic_op, u32 size,
 
 /*
  * A fetching AND/OR/XOR can't be implemented with a single x86 insn, so do a
- * CMPXCHG loop. @index_reg is X86_REG_R12 for an arena access or -1 otherwise.
+ * CMPXCHG loop. @index_reg is X86_REG_R12 for an access to the raw arena or -1
+ * otherwise.
  * The caller has saved R0 in BPF_REG_AX and has substituted BPF_REG_AX for R0
  * in @dst_reg and @src_reg.
  *
@@ -3125,6 +3130,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 		u32 jmp_op = BPF_OP(insn->code);
 		bool has_flags = false;
 		u32 fixup_flags;
+		int arena_idx;
 		s32 cmp_imm;
 		int fused;
 
@@ -3153,6 +3159,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			      false;
 		fixup_flags = bpf_insn_fault_unwinds(env, bpf_prog, i - 1) ?
 			      FIXUP_ARENA_UNWINDS : 0;
+		/* A typed arena pointer is a kernel address. The arena base is not added. */
+		arena_idx = bpf_insn_typed_access(env, bpf_prog, i - 1) ? -1 : X86_REG_R12;
 
 		/* prev is what has run right before insn */
 		if (test_bit(i - 1, ctx->jmp_target))
@@ -3603,7 +3611,10 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 		case BPF_ST | BPF_PROBE_MEM32 | BPF_W:
 		case BPF_ST | BPF_PROBE_MEM32 | BPF_DW:
 			start_of_ldx = prog;
-			emit_st_r12(&prog, BPF_SIZE(insn->code), dst_reg, insn->off, insn->imm);
+			if (arena_idx < 0)
+				emit_st(&prog, insn, dst_reg, insn->off);
+			else
+				emit_st_r12(&prog, BPF_SIZE(insn->code), dst_reg, insn->off, insn->imm);
 			goto populate_extable;
 
 			/* LDX: dst_reg = *(u8*)(src_reg + r12 + off) */
@@ -3621,15 +3632,19 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			start_of_ldx = prog;
 			if (BPF_CLASS(insn->code) == BPF_LDX) {
 				if (BPF_MODE(insn->code) == BPF_PROBE_MEM32SX)
-					emit_ldsx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->off);
+					emit_ldsx_index(&prog, BPF_SIZE(insn->code), dst_reg, src_reg,
+							arena_idx, insn->off);
 				else if (BPF_SIZE(insn->code) == BPF_DW &&
 					 !test_bit(i, ctx->jmp_target) &&
 					 is_zext(insn + 1, dst_reg))
-					emit_ldx_r12(&prog, BPF_W, dst_reg, src_reg, insn->off);
+					emit_ldx_index(&prog, BPF_W, dst_reg, src_reg, arena_idx,
+						       insn->off);
 				else
-					emit_ldx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->off);
+					emit_ldx_index(&prog, BPF_SIZE(insn->code), dst_reg, src_reg,
+						       arena_idx, insn->off);
 			} else {
-				emit_stx_r12(&prog, BPF_SIZE(insn->code), dst_reg, src_reg, insn->off);
+				emit_stx_index(&prog, BPF_SIZE(insn->code), dst_reg, src_reg,
+					       arena_idx, insn->off);
 			}
 populate_extable:
 			{
@@ -3907,7 +3922,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				}
 				err = emit_atomic_fetch_rmw(&prog, insn, real_dst_reg,
 							    real_src_reg, X86_REG_R11,
-							    X86_REG_R12, fault);
+							    arena_idx, fault);
 				if (err)
 					return err;
 				if (has_may_goto)
@@ -3934,14 +3949,18 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				}
 				break;
 			}
-			if (!bpf_atomic_is_load_store(insn))
+			/* The verifier has checked the alignment of a typed access. */
+			if (!bpf_atomic_is_load_store(insn) && arena_idx >= 0)
 				emit_arena_align_check(&prog, insn, dst_reg, tmp);
 			start_of_ldx = prog;
 
 			if (bpf_atomic_is_load_store(insn))
 				err = emit_atomic_ld_st_index(&prog, insn->imm,
 							      BPF_SIZE(insn->code), dst_reg,
-							      src_reg, X86_REG_R12, insn->off);
+							      src_reg, arena_idx, insn->off);
+			else if (arena_idx < 0)
+				err = emit_atomic_rmw(&prog, insn->imm, dst_reg, src_reg,
+						      insn->off, BPF_SIZE(insn->code));
 			else
 				err = emit_atomic_rmw_index(&prog, insn->imm, BPF_SIZE(insn->code),
 							    tmp, src_reg, X86_REG_R12,
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2808693eb7b5..bee3c99a6199 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1794,6 +1794,8 @@ bool bpf_insn_is_indirect_target(const struct bpf_verifier_env *env, const struc
 				 int insn_idx);
 bool bpf_insn_fault_unwinds(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
 			    int insn_idx);
+bool bpf_insn_typed_access(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
+			   int insn_idx);
 bool bpf_insn_maybe_misaligned(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
 			       int insn_idx);
 int bpf_prog_fault_pad(const struct bpf_verifier_env *env, const struct bpf_prog *prog);
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index eaab4477397f..6247c41c97b1 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1326,6 +1326,8 @@ struct bpf_insn_aux_data {
 	u64 non_sleepable:1; /* helper/kfunc may be called from non-sleepable context */
 	u64 cast_arena:1; /* addr_space_cast of an address in arena */
 	u64 cast_mov:1; /* addr_space_cast of a pointer that is not in arena, it's a move */
+	/* how a call passes pointers into arena, the same on all paths, see check_arena_call_site() */
+	u64 arena_call:2;
 	u64 loop_guard:1; /* may_goto is added in front of this instruction */
 	u64 needs_guard:1; /* these two: of the loop header, see bpf_flow_note_guards() */
 	u64 no_guard_edges:1;
@@ -1359,6 +1361,7 @@ struct bpf_insn_aux_data {
 	u64 fault_skips:1; /* a fault is skipped: its subprog cannot be cancelled */
 	u64 fault_empty:1; /* in this pass a state that holds nothing passed without a record */
 	u64 fault_unwinds:1; /* in the final program a fault goes to 'fault_pad' of the subprog */
+	u64 typed_access:1; /* the address is a typed arena pointer: no arena base is added */
 	u64 unwind_goto_follows:1; /* the verifier added an unwind_goto after the insn */
 	u64 cancel_goto_follows:1; /* the verifier added a cancel_goto after the insn */
 	);
@@ -2486,6 +2489,7 @@ int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *cal
 int bpf_insert_sites(struct bpf_verifier_env *env);
 int bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env, bool in_pass);
 bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan);
+bool bpf_helper_inlined_to_access(const struct bpf_verifier_env *env, int func_id, bool arena);
 bool bpf_insn_is_iter_next(struct bpf_verifier_env *env, struct bpf_insn *insn);
 bool bpf_insn_leaves_loop(struct bpf_verifier_env *env, int h, int n);
 int bpf_insert_recursion_checks(struct bpf_verifier_env *env);
@@ -3051,6 +3055,8 @@ struct bpf_call_arg_meta {
 	struct arg_raw_mem_desc arg_raw_mem;
 	/* the helper or kfunc gets a pointer into arena, see check_arena_call_site() */
 	bool arena_arg;
+	/* the helper is inlined into an access to arena through it, see check_func_arg() */
+	bool arena_access;
 
 	/* Only set by subprog */
 	bool subprog_may_change_pkt;
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 5e1c08fb4a86..2dcdcf22a3e7 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -1950,19 +1950,30 @@ unsigned long bpf_arena_fault(bool write, unsigned long addr, unsigned long faul
 			      unsigned long end, bool unwinds)
 {
 	unsigned long pad = unwinds ? end : bpf_fault_unwind_target(end);
+	struct typed_region *r = NULL;
+	struct arena_base *base;
 	struct bpf_prog *prog;
 
 	/*
-	 * The RCU read lock is held to safely traverse the latch tree, but we
-	 * don't need its protection when accessing the prog, since it will not
-	 * disappear while we are handling the fault.
+	 * The RCU read lock is held to safely traverse the latch trees, but we
+	 * don't need its protection when accessing the prog or a region of its
+	 * arena, since they will not disappear while we are handling the fault.
 	 */
 	rcu_read_lock();
 	prog = bpf_prog_ksym_find(fault_ip);
+	/*
+	 * A typed arena pointer is a kernel address in its region. An address
+	 * in the raw arena has the low 32 bits, and is in no region.
+	 */
+	base = arena_find(addr);
 	rcu_read_unlock();
+	if (base) {
+		r = arena_typed(base);
+		addr -= base->start;
+	}
 	if (prog && unwinds)
 		pad = prog->aux->fault_pad;
 	if (prog)
-		__bpf_prog_report_arena_violation(prog, NULL, write, addr, fault_ip, pad != end);
+		__bpf_prog_report_arena_violation(prog, r, write, addr, fault_ip, pad != end);
 	return pad;
 }
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index b7163471adca..482fc6a61e9c 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2061,6 +2061,19 @@ bool bpf_insn_fault_unwinds(const struct bpf_verifier_env *env, const struct bpf
 	return env->insn_aux_data[insn_idx].fault_unwinds;
 }
 
+/*
+ * Is the access to arena at @insn_idx of @prog made through a typed arena
+ * pointer? That is a kernel address, and a JIT adds no arena base to it.
+ */
+bool bpf_insn_typed_access(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
+			   int insn_idx)
+{
+	if (!env)
+		return false;
+	insn_idx += prog->aux->subprog_start;
+	return env->insn_aux_data[insn_idx].typed_access;
+}
+
 bool bpf_insn_maybe_misaligned(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
 			       int insn_idx)
 {
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 937f800992f3..f75c4d85d855 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -292,6 +292,8 @@ static void patch_list_adj_aux(struct bpf_prog *prog, struct bpf_insn_patch *p,
 			last->non_stack_access = false;
 			slot[i].fault_unwinds = last->fault_unwinds;
 			last->fault_unwinds = false;
+			slot[i].typed_access = last->typed_access;
+			last->typed_access = false;
 			slot[i].maybe_misaligned = last->maybe_misaligned;
 			last->maybe_misaligned = false;
 		} else if (bpf_is_mem_insn(&patch[i])) {
@@ -1884,6 +1886,23 @@ static int insert_prologue(struct bpf_verifier_env *env, int s)
 	return 0;
 }
 
+/*
+ * An atomic access to arena faults like any other access to arena, see check_arena_site(). Where
+ * the fault cannot cancel the program, the access is skipped. An exchange on a typed arena object
+ * stays a plain atomic there instead, because a skipped kptr exchange would lose the pointer that
+ * the program gave it. Its fault reaches the arena page fault handler, which maps scratch memory
+ * there, see bpf_arena_handle_page_fault(), and the exchange is made in scratch memory.
+ */
+static void probe_arena_atomic(struct bpf_verifier_env *env, struct bpf_insn *insn,
+			       const struct bpf_insn_aux_data *aux)
+{
+	if (aux->typed_access && insn->imm == BPF_XCHG &&
+	    (aux->fault_skips || !bpf_jit_supports_unwind()))
+		return;
+	insn->code = BPF_STX | BPF_PROBE_ATOMIC | BPF_SIZE(insn->code);
+	env->prog->aux->num_exentries++;
+}
+
 int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 {
 	struct bpf_subprog_info *subprogs = env->subprog_info;
@@ -1985,9 +2004,11 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			    insn->code == (BPF_STX | BPF_ATOMIC | BPF_H) ||
 			    insn->code == (BPF_STX | BPF_ATOMIC | BPF_W) ||
 			    insn->code == (BPF_STX | BPF_ATOMIC | BPF_DW)) &&
-			   env->insn_aux_data[i].ptr_type == PTR_TO_ARENA) {
-			insn->code = BPF_STX | BPF_PROBE_ATOMIC | BPF_SIZE(insn->code);
-			env->prog->aux->num_exentries++;
+			   (env->insn_aux_data[i].ptr_type == PTR_TO_ARENA ||
+			    type_is_typed_arena_obj(env->insn_aux_data[i].ptr_type))) {
+			env->insn_aux_data[i].typed_access =
+				env->insn_aux_data[i].ptr_type != PTR_TO_ARENA;
+			probe_arena_atomic(env, insn, &env->insn_aux_data[i]);
 			continue;
 		} else if (bpf_is_pad_goto(insn)) {
 			/* jit_subprogs() counts them too, but only for a prog with subprogs */
@@ -2054,6 +2075,15 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 		}
 
 		ptr_type = env->insn_aux_data[i].ptr_type;
+		/*
+		 * A typed arena object is accessed like the raw arena, so that
+		 * a fault cancels the program in the same way. Its pointer is
+		 * a kernel address, see bpf_insn_typed_access().
+		 */
+		if (type_is_typed_arena_obj(ptr_type)) {
+			env->insn_aux_data[i].typed_access = true;
+			ptr_type = PTR_TO_ARENA;
+		}
 		switch ((int)ptr_type) {
 		case PTR_TO_CTX:
 			if (!ops->convert_ctx_access)
@@ -3190,6 +3220,21 @@ static int div_by_const(const struct bpf_insn *insn, struct bpf_insn *buf)
 }
 #endif
 
+/*
+ * Is the call of helper @func_id inlined into an access through its pointer argument, see
+ * bpf_do_misc_fixups()? Only bpf_kptr_xchg() is, into the atomic exchange insn. @arena says that
+ * the pointer is to a typed arena object; the JIT then has to have that insn for arena too. The
+ * access is then the program's own: a fault cancels the program before the exchange, as at the
+ * insn.
+ */
+bool bpf_helper_inlined_to_access(const struct bpf_verifier_env *env, int func_id, bool arena)
+{
+	struct bpf_insn xchg = BPF_ATOMIC_OP(BPF_DW, BPF_XCHG, BPF_REG_1, BPF_REG_0, 0);
+
+	return func_id == BPF_FUNC_kptr_xchg && env->prog->jit_requested && BITS_PER_LONG == 64 &&
+	       bpf_jit_supports_ptr_xchg() && (!arena || bpf_jit_supports_insn(&xchg, true));
+}
+
 /* Do various post-verification rewrites in a single program pass.
  * These rewrites simplify JIT and interpreter implementations.
  */
@@ -3981,12 +4026,14 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 		}
 
 		/* Implement bpf_kptr_xchg inline */
-		if (prog->jit_requested && BITS_PER_LONG == 64 &&
-		    insn->imm == BPF_FUNC_kptr_xchg &&
-		    bpf_jit_supports_ptr_xchg()) {
+		if (bpf_helper_inlined_to_access(env, insn->imm,
+						 env->insn_aux_data[i].typed_access)) {
 			insn_buf[0] = BPF_MOV64_REG(BPF_REG_0, BPF_REG_2);
 			insn_buf[1] = BPF_ATOMIC_OP(BPF_DW, BPF_XCHG, BPF_REG_1, BPF_REG_0, 0);
 			cnt = 2;
+			/* the atomic exchange insn on a typed arena object, see check_func_arg() */
+			if (env->insn_aux_data[i].typed_access)
+				probe_arena_atomic(env, &insn_buf[1], &env->insn_aux_data[i]);
 
 			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
 			if (IS_ERR(insn))
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 99585d0626b4..5f687d7aed8b 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -1910,6 +1910,7 @@ void bpf_pad_note_release(struct bpf_verifier_env *env, int idx)
 	int r, nr = 0, group = class_group(ref_class(ref));
 	const struct bpf_stack_state *obj;
 	struct bpf_pad_place place = {};
+	const struct bpf_insn *insn = &env->prog->insnsi[env->insn_idx];
 	struct bpf_pad_note *note;
 	struct bpf_reg_state addr;
 
@@ -1937,9 +1938,13 @@ void bpf_pad_note_release(struct bpf_verifier_env *env, int idx)
 	 * The insns in front of a call that releases a reference clear its slot, with R0 for a
 	 * temporary register, which the call clobbers anyway. The atomic exchange insn of a kptr
 	 * releases without a call, see check_kptr_xchg(), and the program may still need R0 there.
-	 * So the function gets no hidden slots for references.
+	 * bpf_kptr_xchg() inlined on a typed arena object can fault before the exchange, and its
+	 * landing pad then has to release the pointer whose slot would be cleared already. In both
+	 * cases the function gets no hidden slots for references.
 	 */
-	if (env->prog->insnsi[env->insn_idx].code != (BPF_JMP | BPF_CALL)) {
+	if (insn->code != (BPF_JMP | BPF_CALL) ||
+	    (bpf_helper_call(insn) && env->insn_aux_data[env->insn_idx].typed_access &&
+	     bpf_helper_inlined_to_access(env, insn->imm, true))) {
 		sub->no_slots |= BIT(group);
 		return;
 	}
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 2e74d61b5632..7ee81a1609c9 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -5613,7 +5613,7 @@ static bool atomic_ptr_type_ok(struct bpf_verifier_env *env, int regno,
 		return false;
 	if (is_sk_reg(env, regno))
 		return false;
-	if (is_arena_reg(env, regno))
+	if (is_arena_reg(env, regno) || type_is_typed_arena_obj(reg_state(env, regno)->type))
 		return bpf_jit_supports_insn(insn, true);
 	if (is_load_acq_unsafe(env, regno, insn))
 		return false;
@@ -10436,9 +10436,25 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 		return 0;
 	}
 
-	/* A helper or kfunc that gets a pointer into arena can fault there. */
-	if ((is_helper(meta) || is_kfunc(meta)) && base_type(arg_type) == ARG_PTR_TO_ARENA)
-		meta->arena_arg = true;
+	/*
+	 * The code of the helper or kfunc can fault in arena, see check_arena_call_site(). But a
+	 * helper that is inlined into an access through the pointer is an access of the program, like
+	 * the atomic exchange insn. bpf_do_misc_fixups() inlines the helper on the same condition,
+	 * bpf_helper_inlined_to_access(), so both agree.
+	 */
+	if ((is_helper(meta) || is_kfunc(meta)) &&
+	    (base_type(arg_type) == ARG_PTR_TO_ARENA || type_is_typed_arena_obj(reg->type))) {
+		cur_aux(env)->typed_access |= type_is_typed_arena_obj(reg->type);
+		if (is_helper(meta) && type_is_typed_arena_obj(reg->type) &&
+		    bpf_helper_inlined_to_access(env, meta->func_id, true)) {
+			meta->arena_access = true;
+			err = check_arena_site(env, reg);
+			if (err)
+				return err;
+		} else {
+			meta->arena_arg = true;
+		}
+	}
 
 	err = resolve_func_arg_type(env, reg, arg, argno, meta, &arg_type, &arg_size);
 	if (err)
@@ -21515,6 +21531,9 @@ static enum bpf_reg_type merge_ptr_types(enum bpf_reg_type type_a,
 					PTR_UNTRUSTED;
 	else
 		type_merged |= ((type_a | type_b) & MEM_RDONLY);
+	/* Both or neither are typed arena objects, see save_aux_ptr_type(). */
+	if (!to_mem)
+		type_merged |= type_a & MEM_TYPED_ARENA;
 	return type_merged;
 }
 
@@ -21539,7 +21558,8 @@ static int save_aux_ptr_type(struct bpf_verifier_env *env, enum bpf_reg_type typ
 		 */
 		if (allow_trust_mismatch &&
 		    bpf_is_ptr_to_mem_or_btf_id(type) &&
-		    bpf_is_ptr_to_mem_or_btf_id(*prev_type)) {
+		    bpf_is_ptr_to_mem_or_btf_id(*prev_type) &&
+		    type_is_typed_arena_obj(type) == type_is_typed_arena_obj(*prev_type)) {
 			/*
 			 * Have to support a use case when one path through
 			 * the program yields a TRUSTED pointer while another
@@ -22732,7 +22752,8 @@ static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_s
 	bool visits;
 
 	/* frame_cannot_unwind() does not ask the JIT about a frame that the kernel called. */
-	if (reg->type != PTR_TO_ARENA || !bpf_jit_supports_unwind())
+	if ((reg->type != PTR_TO_ARENA && !type_is_typed_arena_obj(reg->type)) ||
+	    !bpf_jit_supports_unwind())
 		return 0;
 	if (sub->stuck || frame_cannot_unwind(env, st)) {
 		env->faults_late |= (sub->soft_unwinds || sub->made_calls) && !sub->stuck;
@@ -22768,6 +22789,13 @@ static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_s
 	return push_unwind_edge(env, BPF_SITE_FAULT);
 }
 
+/* How a call passes pointers into arena, see arena_call of struct bpf_insn_aux_data */
+enum {
+	ARENA_CALL_NONE = 1,
+	ARENA_CALL_SITE,	/* the helper or kfunc gets one */
+	ARENA_CALL_ACCESS,	/* the helper is inlined into an access through it */
+};
+
 /*
  * The helper or kfunc of this call gets a pointer into arena, see check_func_arg(). If it touches
  * a page that is not mapped, the arena page fault handler maps a scratch page there so that the
@@ -22776,6 +22804,9 @@ static int check_arena_site(struct bpf_verifier_env *env, const struct bpf_reg_s
  * return normally. So the verifier also explores, from the state after the call, the path on which
  * the frame is cancelled there.
  *
+ * The cancel_goto, and the exception table entry of an inlined access, are there for all paths.
+ * So the call has to pass a pointer into arena in the same way on all of them.
+ *
  * As at an access to arena, the call is not a site in a function that cannot be cancelled
  * ('stuck'): the function works on scratch memory, and the program goes on. It is not a site
  * either if the helper calls a callback before it returns, because the cancel_goto after such a
@@ -22785,8 +22816,14 @@ static int check_arena_call_site(struct bpf_verifier_env *env, struct bpf_insn *
 				 const struct bpf_call_arg_meta *meta)
 {
 	struct bpf_subprog_info *sub = &env->subprog_info[cur_func(env)->subprogno];
+	struct bpf_insn_aux_data *aux = cur_aux(env);
+	u8 kind = meta->arena_arg ? ARENA_CALL_SITE :
+		  meta->arena_access ? ARENA_CALL_ACCESS : ARENA_CALL_NONE;
 
-	if (!meta->arena_arg || !bpf_jit_supports_unwind() ||
+	if (aux->arena_call && aux->arena_call != kind)
+		return fixups_differ(env, "same call cannot be used with and without arena pointer");
+	aux->arena_call = kind;
+	if (kind != ARENA_CALL_SITE || !bpf_jit_supports_unwind() ||
 	    bpf_is_sync_callback_calling_insn(insn))
 		return 0;
 	if (sub->stuck || frame_cannot_unwind(env, env->cur_state)) {
-- 
2.53.1-Meta

