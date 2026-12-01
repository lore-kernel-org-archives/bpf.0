Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100118;
	b=ZVmONFQrh5k59gPbIp1nD0qQTx17JgB0UD8iul8XVtdIFQsSXlJRCik8eXSMkMxAuG6v
	 Q1Izq3/oGM3JPk0td6lS8IIse5M6b8PBkHupI4u/pyvzy/uUV9hC4I1mfA/JRXo1PFUUX
	 ZNbOa7osR6LGNPI/sbbQL2GyuYNaUAgvaIUKn1DYOf8ywrnBX3PxmGw1U0dH5/YP8sbYh
	 3BCQf1P48g/OCQmyJ1u43EyZSrzUm0SNZ5gokeYnS7Ewi2502od3CzPr1I2vNL9UpHLnl
	 NgdsXmZkPSYfLLBeGkqS5DHtHYh76UsbNuef87cm7HjNJZiNGNfRS+ycAC/yvCDVLhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=8KlLJ36IuYyl32OJtDKbF0ydZAAg2yogr3EOrSp9OyE=;
	b=1DFLhx6MEI1uwlwG8ZPt1IENajHBAii/jIfyRE3EDCFsRJ6VR5UbwnRi1xoH3m9PH2jU
	 efmgMoa/Df/8kNsU9/iUDydzxztATFWPWH09W9miLm2wTJKvL6e0ohG03wCl4wWJ+Q+tW
	 Qvo2irs+3l0onIuTDT6X5u8Um1pj0W4bSIfvHrj2/FFotX3Vibgxq42yQLxmsSH0cXV3G
	 Lvjkly6X24DUS1lwp0ThpL+LuIL4jhXuFkcvysBUm1xM91KBfg/lWHKt3KP9O382fj4jd
	 Qkc+9Cbx6/8j8OGAa2Gj7afxJp0uDUoMstJPB0lZ3wIMC1sbvNVEc5isBz8/6nilF7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hB9ggcHG;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A214E606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A214E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hB9ggcHG
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f0ac44a9so4200654a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100116; x=1796704916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KlLJ36IuYyl32OJtDKbF0ydZAAg2yogr3EOrSp9OyE=;
        b=hB9ggcHGCXxstHsJx6wbZYllgr8UvVAuDPFeQXFbTO2Nz+b4Ng/DlZBgSm6EvPA1eu
         5Rq8ysvkEITnLuHEUhRMhCh7Wkj6/FVXWx18e4RiZkj/gfd1H/N7ZDJcSzj9zKBqCCx8
         mfn7VZmXnZsg2C0whBzAkQ9Xa90EwRsp/afN3nO+4jpq+4sW5Y+c40luMhRKR911p9vM
         UJuu73EgOKS9/74uA7leVkoPNiW+ZlhkpKxi3lxanKpyCooU0hqKWBPpbnUPMYVFNC7h
         4jWK/PVqZgct3BoJfE4p1yqgM7WtDgSd4lEf9U1m08nQ/mDG1PUevgPA58ozacAl7tFm
         g6bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100116; x=1796704916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8KlLJ36IuYyl32OJtDKbF0ydZAAg2yogr3EOrSp9OyE=;
        b=VBE+TP05YFdtmWn2TuZJm9skaafLRc9HZkPoRQxBQydO8ZcJJP28bXx0EGcZdvUseZ
         JhNV1ql9Oo1hVrrRT80St6mAkOKst2yJN4wbEtEjPytHgpnx603CWZGZLWMo7XLCJDZI
         BJL/AfzRCPQQAasWXzDbjIAYZox6cc3Gmrx1Ldhc1dKgPPAocFGQqPJxbJMzQnBBiCH2
         PEirfM0aCMun1cGgjwqizK99+zwkantSSyVRqtMDYL0GDrS4A6/f+snMPMH9KfSUnXiW
         4+OpfQqBnRIMMahptFXJi1FvaYqAITvcVkTZgWqpS5BfR+LSns/qdzUzC6uoN75L6cUm
         lulw==
X-Gm-Message-State: APuU4Z9aTtTTvnbuhVSEbYwhro1ka/tyGwEcjVWmdNs/3gY2wRR2wkLH
	ZTqsaFAJyz/D2N6em9H7c5PEXoy8YoYjpjHUeoOcgs1WzYW4AHHOtHjcjq6ADYwxxJI=
X-Gm-Gg: AZFdTZeQuC4qQFc3QrzM8902A3W7OzWZG2VKgTswETi2lw3DmxtAhO8DPt2KzRCnwir
	JbIM0Z1mtF0/Yhuq+1fqSMnrMORIPvILDWcU66RsAM5HajPrpRJA5oD1tqgBk0U05U4tRC31ubf
	gfgKttKCbmFMxvOJLV0bCWcMjtYrVUnfRe+pWg0Of6IlGkxUl48bN2KIjDcd+VKzjRzCjafyWBC
	VTXew80qzdeJ3/OIbaL/PkmtMzDJLu78A2dTQ7XMZq2+CT6pNTzao5HiWs5uPeACKjmQdr/ZknT
	ZD30QdO1LHMAI3cLCWQHcainrLlhbTDk7AAQ6pa8QS799lN1aLlPnAYmgLQPD+gde0eqZVHQrPv
	NZanlxmnsiYjxNvYzXWT+bzp8eaX/e8Q/j3g/Rt5PoA+6sifLKorRF1WlJTcJGq2o10hoXvmnWA
	vaGBiomSsreJrUifYLBFwtAASvmIST3UU8ahhVcw2MFCVawq4FDjAD8O6noJpAO6N3Hc/auXIv3
	SxqzhQhFhy/MAFfJcgBrRYuc6XISAsgR8Xo1+p5B5a5cKmLFZMScxN+1Qq8IBXSLNfxVKvhMrV1
	a0VmXekeNEpRO08RNXu3pYFJsKLTXTu2ekjWfaJQPk6ZPu+O1K38t6Y6QqFxw4kz/LEpri88+wr
	8phSyQmgO2TTim7vTfZKYpCstUFBdqB5vx8g=
X-Received: by 2002:a05:6830:7185:b0:862:c089:d886 with SMTP id 46e09a7af769-86315085b9dmr40830313a34.0.1796100116346;
        Mon, 30 Nov 2026 20:41:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:8::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639825528bsm9209296a34.1.2026.11.30.20.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:54 -0800 (PST)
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
Subject: [PATCH bpf-next v1 37/73] bpf: Share one landing pad among accesses to arena where nothing is held
Date: Tue,  1 Dec 2026 05:39:04 +0100
Message-ID: <cdd0d9363bab572b864d410ecf77c6e83af94e31.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=25402; i=memxor@gmail.com; h=from:subject:message-id; bh=KzD6QlOHXeSDctCwUtiZlgyISlqicNM3JwzQbKiCsqA=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb/6/M36P+8p64h5clAnQ4dy85sOuY/ku/FZtz+3q7165 X3moo5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABP5t5+RYeLpGX1ffpw9qBKjnS9fsW pSpsdhu7zg82rrD/T+sY485s7I0Jisx57WrK5Z5/DviKCp0tx9zl+tJp1g2ajQvdbr3q1JbAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently every access to arena that can cancel the program has an
unwind_goto after it: an insn and a second exception table entry, 20 bytes
per access. At most accesses the frame holds nothing, and within a
function their landing pads are the same, 'r0 = 0; exit' in the main
program. In code compiled from Rust that is nearly all accesses, and one
program can have more than ten thousand. Their unwind_gotos are about a
fifth of what such a program takes in insns, native code and exception
table.

The access has an exception table entry of its own already. Put a bit into
it, UNWINDS, in place of the unwind_goto:

           r1 = *(u64 *)(r7 + 8)   entry of the access { .., UNWINDS }
    -      unwind_goto pad         entry of unwind_goto
           ...
      pad: r0 = 0
           exit

At a fault bpf_arena_fault() takes the first line that applies:

    the entry of the access has UNWINDS     go to prog->aux->fault_pad
    unwind_goto follows the access          go to its landing pad
    neither                                 skip the access

An access at which something is held keeps its unwind_goto.

The verifier marks each access at which nothing is held and records one
landing pad per function for all of them, 'fault_pad'. It is the landing
pad of the first such access. Two things need care:

 - Later rewrites have to keep both right. The mark stays on the access
   when a patch adds insns after it, and fault_pad is remapped like the
   target of a jump.
 - The fault handler needs fault_pad as an address. The x86-64 and arm64
   JITs compute it from the start of the image and not from bpf_func,
   which is after the CFI preamble. The offsets of insns count from the
   image.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c                 | 34 ++++++++-----
 arch/x86/net/bpf_jit_comp.c                   | 48 ++++++++++++-------
 include/linux/bpf.h                           | 10 +++-
 include/linux/bpf_verifier.h                  |  3 ++
 kernel/bpf/arena.c                            | 13 +++--
 kernel/bpf/core.c                             | 18 +++++++
 kernel/bpf/fixups.c                           | 40 ++++++++++++----
 .../bpf/progs/verifier_arena_stack.c          |  1 -
 .../selftests/bpf/progs/verifier_zext.c       |  1 -
 9 files changed, 120 insertions(+), 48 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 730f9d95bca1..5e4e08a65ea3 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -1559,11 +1559,11 @@ static void build_epilogue(struct jit_ctx *ctx, bool was_classic, bool unwind)
  *
  * Bit layout of `fixup` (32-bit):
  *
- * +-----------+--------+-------------+-----------+-----------+----------+
- * |   31-27   | 26-23  |      22     |     21    |   20-16   |   15-0   |
- * |           |        |             |           |           |          |
- * | FIXUP_REG | Unused | ARENA_WRITE | ARENA_ACC | ARENA_REG |  OFFSET  |
- * +-----------+--------+-------------+-----------+-----------+----------+
+ * +-----------+--------+---------+-------------+-----------+-----------+----------+
+ * |   31-27   | 26-24  |    23   |      22     |     21    |   20-16   |   15-0   |
+ * |           |        |         |             |           |           |          |
+ * | FIXUP_REG | Unused | UNWINDS | ARENA_WRITE | ARENA_ACC | ARENA_REG |  OFFSET  |
+ * +-----------+--------+---------+-------------+-----------+-----------+----------+
  *
  * - OFFSET (16 bits): Offset used to compute address for Load/Store instruction.
  * - ARENA_REG (5 bits): Register that is used to calculate the address for load/store when
@@ -1572,6 +1572,9 @@ static void build_epilogue(struct jit_ctx *ctx, bool was_classic, bool unwind)
  * - ARENA_WRITE (1 bit): This bit is set when the faulting instruction wrote to the arena region.
  *                        It is independent of FIXUP_REG, since a read-modify-write both writes to
  *                        memory and reads the old value into a register.
+ * - UNWINDS (1 bit): The frame holds nothing at the insn, and no unwind_goto follows it. The
+ *                    handler goes to prog->aux->fault_pad, the landing pad that all such
+ *                    accesses of the function share.
  * - FIXUP_REG (5 bits): Destination register for the load instruction (cleared on fault) or set to
  *                       DONT_CLEAR if the instruction does not read into a register.
  */
@@ -1580,6 +1583,7 @@ static void build_epilogue(struct jit_ctx *ctx, bool was_classic, bool unwind)
 #define BPF_FIXUP_ARENA_REG_MASK   GENMASK(20, 16)
 #define BPF_ARENA_ACCESS           BIT(21)
 #define BPF_ARENA_WRITE            BIT(22)
+#define BPF_ARENA_UNWINDS          BIT(23)
 #define BPF_FIXUP_REG_MASK	GENMASK(31, 27)
 #define DONT_CLEAR 5 /* Unused ARM64 register from BPF's POV */
 
@@ -1596,7 +1600,8 @@ bool ex_handler_bpf(const struct exception_table_entry *ex,
 
 	if (is_arena) {
 		addr = regs->regs[arena_reg] + off;
-		pad = bpf_arena_fault(is_write, addr, regs->pc, end);
+		pad = bpf_arena_fault(is_write, addr, regs->pc, end,
+				      ex->fixup & BPF_ARENA_UNWINDS);
 	}
 
 	/*
@@ -1611,7 +1616,8 @@ bool ex_handler_bpf(const struct exception_table_entry *ex,
 }
 
 /* For accesses to BTF pointers, add an entry to the exception table */
-static int add_exception_handler(const struct bpf_insn *insn,
+static int add_exception_handler(const struct bpf_verifier_env *env,
+				 const struct bpf_insn *insn,
 				 struct jit_ctx *ctx,
 				 int dst_reg)
 {
@@ -1678,6 +1684,8 @@ static int add_exception_handler(const struct bpf_insn *insn,
 		ex->fixup |= BPF_ARENA_ACCESS;
 		if (is_write)
 			ex->fixup |= BPF_ARENA_WRITE;
+		if (bpf_insn_fault_unwinds(env, ctx->prog, insn - ctx->prog->insnsi))
+			ex->fixup |= BPF_ARENA_UNWINDS;
 		/*
 		 * insn->src_reg/dst_reg holds the address in the arena region with upper 32-bits
 		 * being zero because of a preceding addr_space_cast(r<n>, 0x0, 0x1) instruction.
@@ -2583,7 +2591,7 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 		else
 			emit_ldst(code, dst, src, off_adj, tmp, ctx);
 
-		ret = add_exception_handler(insn, ctx, dst);
+		ret = add_exception_handler(env, insn, ctx, dst);
 		if (ret)
 			return ret;
 		break;
@@ -2620,7 +2628,7 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 		else
 			emit_ldst(code, imm ? tmp : A64_ZR, dst, off, tmp2, ctx);
 
-		ret = add_exception_handler(insn, ctx, DONT_CLEAR);
+		ret = add_exception_handler(env, insn, ctx, DONT_CLEAR);
 		if (ret)
 			return ret;
 		break;
@@ -2644,7 +2652,7 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 		else
 			emit_ldst(code, src, dst, off, tmp, ctx);
 
-		ret = add_exception_handler(insn, ctx, DONT_CLEAR);
+		ret = add_exception_handler(env, insn, ctx, DONT_CLEAR);
 		if (ret)
 			return ret;
 		break;
@@ -2675,7 +2683,7 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 			 */
 			int load_reg = bpf_atomic_load_reg(insn);
 
-			ret = add_exception_handler(insn, ctx, load_reg < 0 ?
+			ret = add_exception_handler(env, insn, ctx, load_reg < 0 ?
 						    DONT_CLEAR : bpf2a64[load_reg]);
 			if (ret)
 				return ret;
@@ -2997,6 +3005,10 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	}
 
 	prog->bpf_func = (void *)ctx.ro_image + cfi_get_offset();
+	/* offset[] counts from the image, not from bpf_func */
+	if (bpf_prog_fault_pad(env, prog))
+		prog->aux->fault_pad =
+			(unsigned long)&ctx.ro_image[ctx.offset[bpf_prog_fault_pad(env, prog)]];
 	prog->jited = 1;
 	prog->jited_len = prog_size - cfi_get_offset();
 
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 0f35aed5df7e..e91148abbfbb 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -1879,18 +1879,18 @@ static int emit_atomic_fetch_rmw(u8 **pprog, struct bpf_insn *insn, u32 dst_reg,
  *
  * Bit layout of `fixup` (32-bit):
  *
- * +-----------+-------------+----------+--------+-----------+---------+----------+
- * | 31        | 30          | 29       | 28-24  |   23-16   |   15-8  |    7-0   |
- * |           |             |          |        |           |         |          |
- * | ARENA_ACC | ARENA_WRITE | R0_IN_AX | Unused | ARENA_REG | DST_REG | INSN_LEN |
- * +-----------+-------------+----------+--------+-----------+---------+----------+
+ * +-----------+-------------+----------+---------+--------+-----------+---------+----------+
+ * | 31        | 30          | 29       | 28      | 27-24  |   23-16   |   15-8  |    7-0   |
+ * |           |             |          |         |        |           |         |          |
+ * | ARENA_ACC | ARENA_WRITE | R0_IN_AX | UNWINDS | Unused | ARENA_REG | DST_REG | INSN_LEN |
+ * +-----------+-------------+----------+---------+--------+-----------+---------+----------+
  *
- * - INSN_LEN (8 bits): How far the end of the code of the BPF insn is from the faulting insn.
- *                      That is its own length for a single-insn access, but the distance to
- *                      the end of the whole sequence where one BPF insn became several, as for
- *                      the CMPXCHG loop of a fetching AND/OR/XOR. A sequence long enough to
- *                      overflow this field would first have to exceed BPF_MAX_INSN_SIZE, which
- *                      do_jit() rejects with -EFAULT before the image is used.
+ * - INSN_LEN (8 bits): How far past the faulting insn the BPF insn ends. That is its own length
+ *                      for a single-insn access, but the distance to the end of the whole
+ *                      sequence where one BPF insn became several, as for the CMPXCHG loop
+ *                      of a fetching AND/OR/XOR. A sequence long enough to overflow this
+ *                      field would first have to exceed BPF_MAX_INSN_SIZE, which do_jit()
+ *                      rejects with -EFAULT before the image is used.
  * - DST_REG  (8 bits): Offset of dst_reg from reg2pt_regs[] (max offset = 112 (fits in 8 bits)).
  *                      This is set to DONT_CLEAR if the insn does not read into a register.
  * - ARENA_REG (8 bits): Offset of the register that is used to calculate the
@@ -1899,9 +1899,12 @@ static int emit_atomic_fetch_rmw(u8 **pprog, struct bpf_insn *insn, u32 dst_reg,
  *                        It is independent of DST_REG, since a read-modify-write both writes to
  *                        memory and reads the old value into a register.
  * - ARENA_ACCESS (1 bit): This bit is set when the faulting instruction accessed the arena region.
- * - R0_IN_AX (1 bit): R0 is in BPF_REG_AX while the faulting insn runs: the CMPXCHG loop of a
- *                     fetching AND/OR/XOR keeps it there while RAX serves the CMPXCHG. The
- *                     handler puts it back, since it leaves the sequence.
+ * - R0_IN_AX (1 bit): R0 is in BPF_REG_AX when the insn faults. The CMPXCHG loop of a fetching
+ *                     AND/OR/XOR keeps it there while RAX serves the CMPXCHG. The handler skips
+ *                     the insn that moves it back, so it copies BPF_REG_AX to RAX itself.
+ * - UNWINDS (1 bit): The frame holds nothing at the insn, and no unwind_goto follows it. The
+ *                    handler goes to prog->aux->fault_pad, the landing pad that all such
+ *                    accesses of the function share.
  *
  * Bit layout of `data` (32-bit):
  *
@@ -1919,6 +1922,7 @@ static int emit_atomic_fetch_rmw(u8 **pprog, struct bpf_insn *insn, u32 dst_reg,
 #define FIXUP_INSN_LEN_MASK	GENMASK(7, 0)
 #define FIXUP_REG_MASK		GENMASK(15, 8)
 #define FIXUP_ARENA_REG_MASK	GENMASK(23, 16)
+#define FIXUP_ARENA_UNWINDS	BIT(28)
 #define FIXUP_ARENA_R0_IN_AX	BIT(29)
 #define FIXUP_ARENA_WRITE	BIT(30)
 #define FIXUP_ARENA_ACCESS	BIT(31)
@@ -1939,7 +1943,8 @@ bool ex_handler_bpf(const struct exception_table_entry *x, struct pt_regs *regs)
 		arena_reg = FIELD_GET(FIXUP_ARENA_REG_MASK, x->fixup);
 		off = FIELD_GET(DATA_ARENA_OFFSET_MASK, x->data);
 		addr = *(unsigned long *)((void *)regs + arena_reg) + off;
-		pad = bpf_arena_fault(is_write, addr, regs->ip, end);
+		pad = bpf_arena_fault(is_write, addr, regs->ip, end,
+				      x->fixup & FIXUP_ARENA_UNWINDS);
 	}
 
 	/*
@@ -2625,6 +2630,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 		u8 *func;
 		int nops;
 		u32 jmp_op = BPF_OP(insn->code);
+		u32 fault_unwinds;
 		s32 cmp_imm;
 
 		if (priv_frame_ptr) {
@@ -2643,6 +2649,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 		accesses_stack_only =
 			env ? !env->insn_aux_data[insn_idx].non_stack_access :
 			      false;
+		fault_unwinds = bpf_insn_fault_unwinds(env, bpf_prog, i - 1) ?
+				FIXUP_ARENA_UNWINDS : 0;
 
 		switch (insn->code) {
 			/* ALU */
@@ -3137,8 +3145,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				err = emit_arena_exentry(bpf_prog, image, rw_image, &excnt,
 							 image + proglen + (start_of_ldx - temp),
 							 prog - start_of_ldx, fixup_reg, arena_reg,
-							 is_write ? FIXUP_ARENA_WRITE : 0,
-							 insn->off);
+							 (is_write ? FIXUP_ARENA_WRITE : 0) |
+							 fault_unwinds, insn->off);
 				if (err)
 					return err;
 			}
@@ -3372,7 +3380,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 								 prog - fault[j],
 								 reg2pt_regs[real_src_reg],
 								 reg2pt_regs[real_dst_reg],
-								 FIXUP_ARENA_WRITE |
+								 FIXUP_ARENA_WRITE | fault_unwinds |
 								 FIXUP_ARENA_R0_IN_AX, insn->off);
 					if (err)
 						return err;
@@ -5059,6 +5067,10 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 		 * decrement proglen.
 		 */
 		prog->bpf_func = (void *)image + cfi_get_offset();
+		/* addrs[] counts from the image, not from bpf_func */
+		if (bpf_prog_fault_pad(env, prog))
+			prog->aux->fault_pad = (unsigned long)image +
+					       addrs[bpf_prog_fault_pad(env, prog)];
 		prog->jited = 1;
 		prog->jited_len = proglen - cfi_get_offset();
 	}
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index f7ac105d9dd3..e981d486a337 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1734,6 +1734,9 @@ void bpf_jit_uncharge_modmem(u32 size);
 bool bpf_prog_has_trampoline(const struct bpf_prog *prog);
 bool bpf_insn_is_indirect_target(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
 				 int insn_idx);
+bool bpf_insn_fault_unwinds(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
+			    int insn_idx);
+int bpf_prog_fault_pad(const struct bpf_verifier_env *env, const struct bpf_prog *prog);
 u16 bpf_out_stack_arg_cnt(const struct bpf_verifier_env *env, const struct bpf_prog *prog);
 #else
 static inline int bpf_trampoline_link_prog(struct bpf_tramp_node *node,
@@ -2046,6 +2049,8 @@ struct bpf_prog_aux {
 	struct module *mod;
 	u32 num_exentries;
 	struct exception_table_entry *extable;
+	/* the address of the landing pad that releases nothing, see bpf_arena_fault() */
+	unsigned long fault_pad;
 	union {
 		struct work_struct work;
 		struct rcu_head	rcu;
@@ -3512,7 +3517,7 @@ void bpf_dynptr_init(struct bpf_dynptr_kern *ptr, void *data,
 void bpf_dynptr_set_null(struct bpf_dynptr_kern *ptr);
 void bpf_dynptr_set_rdonly(struct bpf_dynptr_kern *ptr);
 unsigned long bpf_arena_fault(bool write, unsigned long addr, unsigned long fault_ip,
-			      unsigned long end);
+			      unsigned long end, bool unwinds);
 
 static __always_inline u32
 bpf_prog_run_array_sleepable(const struct bpf_prog_array *array,
@@ -3858,7 +3863,8 @@ static inline void bpf_dynptr_set_rdonly(struct bpf_dynptr_kern *ptr)
 }
 
 static inline unsigned long bpf_arena_fault(bool write, unsigned long addr,
-					    unsigned long fault_ip, unsigned long end)
+					    unsigned long fault_ip, unsigned long end,
+					    bool unwinds)
 {
 	return end;
 }
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 0b3e9dcd6aef..3d699dd1045f 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1288,6 +1288,7 @@ struct bpf_insn_aux_data {
 	/* An access to arena, see check_arena_site() */
 	u64 fault_skips:1; /* a fault is skipped: no pad, or the frame cannot be cancelled */
 	u64 fault_empty:1; /* in this pass a state that holds nothing passed without a record */
+	u64 fault_unwinds:1; /* in the final program a fault goes to 'fault_pad' of the subprog */
 	u64 unwind_goto_follows:1; /* the verifier added an unwind_goto after the insn */
 	);
 
@@ -1559,6 +1560,8 @@ struct bpf_subprog_info {
 	/* its hidden slots and words take that many words of 8 bytes below its stack */
 	u8 hidden_words;
 	u8 code_stack_args;
+	/* the pad that releases nothing, for all accesses to arena with 'fault_unwinds'. 0: none */
+	u32 fault_pad;
 	u16 stack_arg_cnt; /* incoming + max outgoing */
 	u16 max_out_stack_arg_cnt;
 };
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 2890c65ad26a..ebe4ac74f219 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -1464,14 +1464,15 @@ bool bpf_arena_handle_page_fault(unsigned long addr, bool is_write, unsigned lon
 }
 
 /*
- * JITed code faulted at @fault_ip, in an access to arena at @addr. The code of the BPF insn ends at
- * @end. Report it. Returns where the program goes on: at the landing pad when unwind_goto follows
- * the insn, else at @end: the access is skipped.
+ * JITed code faulted at @fault_ip in an access to arena at @addr. Report the fault and return where
+ * the program continues: at prog->aux->fault_pad if @unwinds, else at the landing pad of the
+ * unwind_goto after the access. Without either, the access is skipped and the program continues at
+ * @end, where the code of the insn ends.
  */
 unsigned long bpf_arena_fault(bool write, unsigned long addr, unsigned long fault_ip,
-			      unsigned long end)
+			      unsigned long end, bool unwinds)
 {
-	unsigned long pad = bpf_fault_unwind_target(end);
+	unsigned long pad = unwinds ? end : bpf_fault_unwind_target(end);
 	struct bpf_prog *prog;
 
 	/*
@@ -1482,6 +1483,8 @@ unsigned long bpf_arena_fault(bool write, unsigned long addr, unsigned long faul
 	rcu_read_lock();
 	prog = bpf_prog_ksym_find(fault_ip);
 	rcu_read_unlock();
+	if (prog && unwinds)
+		pad = prog->aux->fault_pad;
 	if (prog)
 		__bpf_prog_report_arena_violation(prog, write, addr, fault_ip, pad != end);
 	return pad;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 0f7199c5c1b8..3582cde3cfe3 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2010,6 +2010,24 @@ bool bpf_insn_is_indirect_target(const struct bpf_verifier_env *env, const struc
 	return env->insn_aux_data[insn_idx].indirect_target;
 }
 
+/* Does a fault in the access to arena at @insn_idx of @prog lead to bpf_prog_fault_pad()? */
+bool bpf_insn_fault_unwinds(const struct bpf_verifier_env *env, const struct bpf_prog *prog,
+			    int insn_idx)
+{
+	if (!env)
+		return false;
+	insn_idx += prog->aux->subprog_start;
+	return env->insn_aux_data[insn_idx].fault_unwinds;
+}
+
+/* The first insn of the landing pad of @prog that releases nothing, or 0 if it has none */
+int bpf_prog_fault_pad(const struct bpf_verifier_env *env, const struct bpf_prog *prog)
+{
+	u32 pad = env ? env->subprog_info[prog->aux->func_idx].fault_pad : 0;
+
+	return pad ? pad - prog->aux->subprog_start : 0;
+}
+
 u16 bpf_out_stack_arg_cnt(const struct bpf_verifier_env *env, const struct bpf_prog *prog)
 {
 	const struct bpf_subprog_info *sub;
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 8e007e4fad99..75ad6f567e14 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -292,6 +292,8 @@ static void patch_list_adj_aux(struct bpf_prog *prog, struct bpf_insn_patch *p,
 		if (i >= p->target && !memcmp(&patch[i], orig, sizeof(*orig))) {
 			slot[i].non_stack_access = last->non_stack_access;
 			last->non_stack_access = false;
+			slot[i].fault_unwinds = last->fault_unwinds;
+			last->fault_unwinds = false;
 		} else if (bpf_is_mem_insn(&patch[i])) {
 			slot[i].non_stack_access = true;
 		}
@@ -484,6 +486,10 @@ static void patch_list_remap_subprogs(struct bpf_verifier_env *env,
 	/* NOTE: fake 'exit' subprog should be updated as well. */
 	for (i = 0; i <= env->subprog_cnt; i++) {
 		info[i].start = bpf_patch_image_remap(img, img->new_off, info[i].start);
+		/* a fault jumps to fault_pad, so remap it like the target of a jump */
+		if (info[i].fault_pad)
+			info[i].fault_pad = bpf_patch_image_remap(img, img->new_tgt,
+								  info[i].fault_pad);
 		if (img->new_linfo)
 			info[i].linfo_idx =
 				img->new_linfo[min(info[i].linfo_idx, img->nr_linfo)];
@@ -703,14 +709,22 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 	int last = env->subprog_info[s + 1].start - 1, cnt = 0, i, n, pad, len;
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	struct bpf_insn *buf = *pads, *insn;
-	struct bpf_pad_plan *plan;
+	struct bpf_pad_plan *plan, *shared = NULL;
 
 	for (i = env->subprog_info[s].start; i <= last; i++) {
 		if (aux[i].loop_guard && !unvisited_plan(env, i, BPF_SITE_GUARD))
 			return -ENOMEM;
-		/* nothing is held there: the same */
-		if (aux[i].fault_empty && !unvisited_plan(env, i, BPF_SITE_FAULT))
-			return -ENOMEM;
+		/*
+		 * Nothing is held there: the same. There are many such accesses. They get no insn,
+		 * a bit in the entry that they have in the exception table tells, and the pad of
+		 * the first one serves all of the function, see bpf_arena_fault().
+		 */
+		aux[i].fault_unwinds = aux[i].fault_empty && !aux[i].fault_skips;
+		if (aux[i].fault_unwinds && !shared) {
+			shared = unvisited_plan(env, i, BPF_SITE_FAULT);
+			if (!shared)
+				return -ENOMEM;
+		}
 		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
 			if (!plan_has_pad(env, i, plan))
 				continue;
@@ -747,7 +761,7 @@ static const struct bpf_pad_plan *unwind_goto_plan(struct bpf_verifier_env *env,
 	const struct bpf_pad_plan *plan;
 
 	plan = bpf_pad_plan(aux, BPF_SITE_CALL) ?: bpf_pad_plan(aux, BPF_SITE_FAULT);
-	return plan && bpf_site_is_used(env, i, plan) ? plan : NULL;
+	return plan && bpf_site_is_used(env, i, plan) && !aux->fault_unwinds ? plan : NULL;
 }
 
 /*
@@ -928,11 +942,16 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 	aux = env->insn_aux_data;
 	for (s = 0; s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
-		for (i = sub->start; added[s] && i < sub[1].start - added[s]; i++)
-			for (plan = aux[i].pad_plans; plan; plan = plan->next)
-				if (plan_has_pad(env, i, plan))
-					emit_pad(env, s, plan, new,
-						 &aux[sub[1].start - added[s] + plan->pad]);
+		for (i = sub->start; added[s] && i < sub[1].start - added[s]; i++) {
+			for (plan = aux[i].pad_plans; plan; plan = plan->next) {
+				if (!plan_has_pad(env, i, plan))
+					continue;
+				cnt = sub[1].start - added[s] + plan->pad;
+				emit_pad(env, s, plan, new, &aux[cnt]);
+				if (plan->kind == BPF_SITE_FAULT && aux[i].fault_unwinds)
+					sub->fault_pad = cnt;
+			}
+		}
 	}
 	err = insert_slot_stores(env, new, added);
 	err = err ?: insert_unwind_gotos(env, added);
@@ -2198,6 +2217,7 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 	prog->aux->ksym.fp_start = func[0]->aux->ksym.fp_start;
 	prog->aux->ksym.fp_end = func[0]->aux->ksym.fp_end;
 	prog->aux->ksym.fp_ret = func[0]->aux->ksym.fp_ret;
+	prog->aux->fault_pad = func[0]->aux->fault_pad;
 	prog->aux->func = func;
 	prog->aux->func_cnt = env->subprog_cnt - env->hidden_subprog_cnt;
 	prog->aux->real_func_cnt = env->subprog_cnt;
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
index c7d613669c38..63697cbd5a92 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
@@ -47,7 +47,6 @@ SEC("syscall")
 __description("arena stack: load and store")
 __success __retval(12)
 __xlated("r0 = *(u64 *)(r12 -16)")
-__xlated("unwind_goto pc+")
 __xlated("r2 = *(u64 *)(r12 -8)")
 __naked void load_store(void)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_zext.c b/tools/testing/selftests/bpf/progs/verifier_zext.c
index fc8594542845..9fce1dd8ef7b 100644
--- a/tools/testing/selftests/bpf/progs/verifier_zext.c
+++ b/tools/testing/selftests/bpf/progs/verifier_zext.c
@@ -361,7 +361,6 @@ __naked void arena_ptr(void)
 SEC("socket")
 __success
 __xlated("probe r0 = atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
-__xlated("unwind_goto pc+")
 __xlated("w0 = w0")
 __naked void zext_arena_cmpxchg32(void)
 {
-- 
2.53.1-Meta

