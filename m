Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201143;
	b=X3fyup+fTC/m3V/LNITd4wfMV8bkZ8RpgM//kDji0I9eTEG2BjqgDUF+zS7s01jqpwGR
	 vjehd/mDG1pVcAFXh2aZuffrRBC1fFozXs3SNfAgmTQMfSk03lF/zBpn+fMP8PrfIeqjg
	 w84Xg/6QxK2tDCgnTOrNRPzuGsr5GM365SxBALtjpWAX6kMGEW33bVYGTP3EQWjoTjtFd
	 PcokwxAk38MXyABYDqlihzBCBz4J0KZDiThnUyeUk/3lKrBo/HypQSJNYcy2kqH65o1Ba
	 oM6lzuPUoVTTxfzeVROxJ1W+gwJ0nGpJwuDSDyXl1QRGl9FvqPpRvwQ+L8SvfY1U0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zMtx2a2EqOW/uWNKb/eUtwJwh8pHgDOCAksgj7paNik=;
	b=KTzGSY1LtsPGJlVtWrcayCfkRbcVdUCALDeJWPWaBf7Oz+ys9CwLyVv994rOX1Rptp+7
	 ScNIk7nLGnjBVW0waO7V6zYcwDtOeETVpwP72BI887iLzG802N3U7utgP8F0BKap+d8cW
	 MehhtQlCH5UqeVLNjlDunGyH7P99qUo+ttSqHQA6GepPEoW8VocJnNWJm0IW+ZTKChV5l
	 kcoJGgt/SsC8z7KEUIunR2HB79kTiE6zv1848TyQIdKimfHBKEVAQXP25VXQfN2VhIAT/
	 4U2hj/UCOdUNPK6ZZO8IZik5Abx9opdjKxgypxfzLywoPxatH0Q4w8B/oppns9ot9ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="itmDG/8w";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709C2606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 709C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itmDG/8w
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1190556b3a.1
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201143; x=1797805943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zMtx2a2EqOW/uWNKb/eUtwJwh8pHgDOCAksgj7paNik=;
        b=itmDG/8wrN451luQgTziViOqM09uVTlTKnWd7v3epiXRmeAVxZ1Z/ipPcQSxvvBmeB
         wMPTxLaXO+i35UQHPyljtJDp5Sr5x4b8K68z4owAUpgqRw/v0Mm1c18ZVB7lf/GYmVSn
         odJ7BS+nrToWwmTPgcir5wBt12mjAh5XrWfYAgi+yRd+BoM96mQD0xYPICKSTdO7Hcmw
         b5d7C8C8yR/JoxdE9pfBLnwr5SDPwI6jqnhjxr7utDZKgR+c00O2/HPEoRO37RgPKoZ0
         VRI06xgyzXTigEUwif3suBAYWHOLFoZkxvgSLUgZo9uJcMmCNZbKlcoarAZRe5oAk9io
         TyNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201143; x=1797805943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zMtx2a2EqOW/uWNKb/eUtwJwh8pHgDOCAksgj7paNik=;
        b=FC5V4t8LQUw+7/He4SfI2XOURT0tIzo7URtvBgHA9T/Ue0ZU7AlmTlB+6yql4+9jZm
         s2EuPaG9RYoL8hUbrRkHb9NlvGP+81fEBH0QCBjWuMGKN/qRQhPRecR4b0nmklo+6yCe
         hS34w4DBa6p4wdCUbA2R4EQDJgmBBZef2/5mLptHM9y9N8Wi9CTlai9yKooJQKClvDEl
         sQeFkqva8S3H+07IR/w/OorvinICUXLhFxO0EqZplYJfyZzKKA1zEaPi/Gz1MbiLbXo0
         PV9mue3eYI08mTt5sXEweYVk0fwrVHbev0M+Ax3yt2P/5kTwvcgssIrORCE/GMImy4IM
         05+g==
X-Gm-Message-State: AB4q+uGTnhNrOuUVqUXm7c2umVZ9Op9Bc8+FSbeISOFUfxaXmJPTtan8
	emjSYDm5C7xDQdJfAbAOsaawc+/fJFmINWlgCqyZLb2ymShXXby48FQfMHG6+A==
X-Gm-Gg: AZFdTZc3I5FA6sbW3bGFYqSzh5S4FIvp1KgRaQEggpLCLgYiRkO65JI8havJtkaFho/
	WSZ7bDXut2jIoDt6zwvnasNBOSHmQeoU/MJwLld5+eIyY+Rr3TSWcFvHBcW/hw11aM1fm6kM+cp
	fnzpGYAYH3LTb/oyK2IJ3sQWB1bxsHCiKoUaJqsbeqdx6Hwa/6i5mUm8aSjZ+HNFNuQ/VcI6eFk
	AdzZ9MkoXnXvS1UqGrqJBpXB5ezkFJDMpjCsYnCfTCC6g/9q6s7IU9bWEnzrduERReX6nyu4yaL
	m5clIblKQHtNwdm7z1PeGQUDtFQj6vcLiC7LOmwcNhFpITTVb4H0tVEIXNlwNrdKRS8N00kECa2
	nTjCVOHIcOWjFPndonwEOImtm67MZI1sjMN5MH6rg0CHBU1V4ocChbQr0Uro0MPd6lbKax1mhXZ
	aBspJJ1vltAE9QN50Yk63MTmRMCvIaAR7Eu2FPeeFD1GzFDzjP3eCEIP6NUPf4UbK6g29Rk+mPY
	BW/7Rk0Q4aFu3kUfWAeu/F7lagi5RNzBAYDxodqAjT3bn3gKUORzvCBtuiz2PVhuAyBSBVT0/m3
	cXeZ3cIvmPvlH8/59590LgdvvOVIyxbC62SvOBMMM5hZ/vZe93IoK5QA+wJMnxRqQQf7DxwrOLc
	aZAFegbF99R0FlLwnaPm0iAGe3VP2uofwr03ffCNb2BJGhQmv2sEEJ2J2m2Ri8JAE2ltf6c61TA
	==
X-Received: by 2002:a17:90b:2d0c:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b8dd739aa5mr2976157a91.9.1797201142668;
        Sun, 13 Dec 2026 14:32:22 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm9660279a91.11.2026.12.13.14.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:32:22 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 08/22] resolve_btfids: Follow an errno through a spill
Date: Sun, 13 Dec 2026 22:31:12 +0000
Message-ID: <20261213223126.3689016-9-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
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

GCC often saves an errno on the stack during a call. The scan follows
only registers, so it loses the errno:

  call  f
  mov   %eax, 12(%rsp)   <- spill
  call  g                <- the scan loses the errno of f() here
  mov   12(%rsp), %eax   <- fill
  ret

For example, the errno of xfrm_policy_insert_list() gets to a WARN() in
xfrm_hash_rebuild(). With GCC the scan misses that, and keeps the tag.

Decode the addresses of common loads and stores. Remember the last address
where the code stored the errno.

On x86-64 this removes 309 of 17702 tags with GCC, and 93 with clang.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/text_insn.h     |  4 ++++
 tools/bpf/resolve_btfids/text_mc.cpp     | 12 +++++++++++-
 tools/bpf/resolve_btfids/text_mc.h       |  9 ++++++---
 tools/bpf/resolve_btfids/text_mc_arm64.c |  8 +++++++-
 tools/bpf/resolve_btfids/text_mc_x86.c   |  7 +++++++
 tools/bpf/resolve_btfids/text_retval.c   | 10 ++++++++++
 6 files changed, 45 insertions(+), 5 deletions(-)

diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
index 6a06cd228be6..de6a1b772072 100644
--- a/tools/bpf/resolve_btfids/text_insn.h
+++ b/tools/bpf/resolve_btfids/text_insn.h
@@ -72,6 +72,10 @@ struct text_insn {
 	 * A branch which reads a register, like cbz, compares that one with 0.
 	 */
 	u8 cond;
+	/* The address of a common load or store: the mask of a register, and an offset */
+	u32 base;
+	s32 off;
+	bool store;	/* It writes there */
 	u64 imm, imm2;
 	/* For the user of the decoder */
 	u64 addr;
diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index 9f0ed9a82e1c..ecc64502f920 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -64,7 +64,7 @@ struct Opcode {
 	u32 implicit_uses = 0;
 	unsigned int implicit_def = 0, implicit_use = 0;	/* the first ones, LLVM registers */
 	bool unmodeled = false, is_return = false, sets_flags = false;
-	const mc_pattern *nop = nullptr, *cond = nullptr;
+	const mc_pattern *nop = nullptr, *cond = nullptr, *address = nullptr;
 	std::vector<const mc_pattern *> patterns;
 };
 
@@ -218,6 +218,8 @@ bool read_opcodes()
 			it->second->is_return = true;
 		} else if (pattern->cond) {
 			it->second->cond = pattern;
+		} else if (pattern->scale) {
+			it->second->address = pattern;
 		} else if (pattern->kind != TEXT_OTHER) {
 			it->second->patterns.push_back(pattern);
 		} else {
@@ -408,6 +410,11 @@ int decode(const void *code, unsigned int len, u64 addr, text_insn *ti)
 	ti->trap = d.MII->get(inst.getOpcode()).isTrap();
 	ti->sets_flags = o.sets_flags;
 	ti->cond = cond_of(inst, o);
+	if (o.address && holds(inst, o.address->predicates[0])) {
+		ti->base = reg_of(inst, o, o.address->src, false).mask;
+		ti->off = inst.getOperand(o.address->imm).getImm() * o.address->scale;
+		ti->store = d.MII->get(inst.getOpcode()).mayStore();
+	}
 	for (const mc_pattern *pattern : o.patterns) {
 		if (match(inst, o, *pattern, ti)) {
 			if (ti->kind != TEXT_CMP_IMM)
@@ -429,6 +436,7 @@ void print(raw_ostream &os, const text_insn &ti)
 	   << " imm2 " << format_hex(ti.imm2, 1);
 	os << " uses " << format_hex(ti.uses, 1) << " load " << ti.load;
 	os << " cond " << format_hex(ti.cond, 1) << " trap " << ti.trap;
+	os << " base " << format_hex(ti.base, 1) << " off " << ti.off << " store " << ti.store;
 }
 
 bool run_tests()
@@ -451,6 +459,8 @@ bool run_tests()
 		    ti.op == want.op &&
 		    (!want.uses || (ti.uses == want.uses && ti.load == want.load)) &&
 		    (!want.cond || ti.cond == want.cond) &&
+		    (!want.base ||
+		     (ti.base == want.base && ti.off == want.off && ti.store == want.store)) &&
 		    ti.defs == want.defs && ti.imm == want.imm && ti.imm2 == want.imm2)
 			continue;
 		print(error() << test->code << " is "
diff --git a/tools/bpf/resolve_btfids/text_mc.h b/tools/bpf/resolve_btfids/text_mc.h
index d402268c3dfb..8a30558dfd53 100644
--- a/tools/bpf/resolve_btfids/text_mc.h
+++ b/tools/bpf/resolve_btfids/text_mc.h
@@ -36,6 +36,7 @@ struct mc_predicate {
 #define IMM(a, b)	{ MC_IMM, a, b }
 #define VALUE(v)	.fixed = true, .value = v
 #define COND(operand)	.cond = true, .imm = operand
+#define ADDRESS(base, off, n)	.src = base, .imm = off, .scale = n
 
 /* Instead of the number of an operand: the first implicit def or use */
 #define MC_IMPLICIT	0xff
@@ -66,9 +67,10 @@ struct mc_predicate {
  *
  * A pattern with COND has no kind, and comes on top of the others: the immediate is
  * the condition code of a branch or a select, if the first predicate holds.
+ * So does one with SCALE: the address is SRC + the immediate * SCALE.
  *
- * Without a pattern errors are lost, none is made up. So an opcode has one only
- * if that brings more than a few errors in some kernel.
+ * Without a pattern errors are lost or not pruned, none is made up. So an opcode
+ * has one only if that changes more than a few tags in some kernel.
  */
 struct mc_pattern {
 	const char *opcode;
@@ -85,6 +87,7 @@ struct mc_pattern {
 	u32 defs;		/* of TEXT_OTHER */
 	bool nop;		/* of TEXT_OTHER */
 	bool cond;
+	u8 scale;
 	bool optional;		/* the opcode is missing in some LLVM releases */
 	struct mc_predicate predicates[2];
 };
@@ -92,7 +95,7 @@ struct mc_pattern {
 /* An instruction, in hex, and what text_arch.decode() has to say about it at MC_TEST_ADDR */
 struct mc_test {
 	const char *code;
-	/* uses and load are compared only if uses is set, cond only if it is set */
+	/* uses with load, cond, and base with off and store are compared only if they are set */
 	struct text_insn insn;
 };
 
diff --git a/tools/bpf/resolve_btfids/text_mc_arm64.c b/tools/bpf/resolve_btfids/text_mc_arm64.c
index 96375c57c7ba..b0fee78c4807 100644
--- a/tools/bpf/resolve_btfids/text_mc_arm64.c
+++ b/tools/bpf/resolve_btfids/text_mc_arm64.c
@@ -35,6 +35,9 @@ static const struct mc_pattern arm64_patterns[] = {
 	{ "TBZX",	 .cond = true, VALUE(PL), .predicates = { IMM(1, 63) } },
 	{ "TBNZW",	 .cond = true, VALUE(MI), .predicates = { IMM(1, 31) } },
 	{ "TBNZX",	 .cond = true, VALUE(MI), .predicates = { IMM(1, 63) } },
+	{ "LDRWui", ADDRESS(1, 2, 4) }, { "LDRXui", ADDRESS(1, 2, 8) },
+	{ "STRWui", ADDRESS(1, 2, 4) }, { "STRXui", ADDRESS(1, 2, 8) },
+	WX("LDUR", "i", ADDRESS(1, 2, 1)), WX("STUR", "i", ADDRESS(1, 2, 1)),
 	/* HINT: nop, bti, yield, wfe ... */
 	{ "HINT", TEXT_OTHER }, { "AUTIASP", TEXT_OTHER }, { "PRFMui", TEXT_OTHER },
 	{ "HINT", TEXT_OTHER, .nop = true, .predicates = { IMM(0, 0) } },	/* nop */
@@ -79,6 +82,8 @@ static const struct mc_test arm64_tests[] = {
 	T("03 00 00 54", TEXT_COND_BRANCH, .cond = TEXT_BELOW, .imm = MC_TEST_ADDR),	/* b.lo */
 	T("00 00 f8 b7", TEXT_COND_BRANCH, .cond = TEXT_LT, .imm = MC_TEST_ADDR),	/* tbnz x0, #63 */
 	T("e0 03 88 9a", TEXT_SELECT, .cond = ~TEXT_EQ, SRC(8)),	/* csel x0, xzr, x8, eq */
+	T("e0 0f 00 b9", TEXT_OTHER, .base = BIT(31), .off = 12, .store = true), /* str w0, [sp, #12] */
+	T("a0 43 5f b8", TEXT_OTHER, .base = BIT(29), .off = -12, .defs = BIT(0)), /* ldur w0, [x29, #-12] */
 	T("1f 20 03 d5", TEXT_OTHER, .nop = true),			/* nop */
 	T("5f 24 03 d5", TEXT_OTHER),					/* bti c */
 	T("bf 23 03 d5", TEXT_OTHER, .defs = BIT(30)),			/* autiasp */
@@ -135,12 +140,13 @@ const struct mc_arch mc_arch = {
 		.even_reg_align = true,
 		/* AAPCS64: x0 to x18 and x30 */
 		.caller_saved = 0x4007ffff,
+		.stack_pointer = BIT(31),
 	},
 	.machine = EM_AARCH64,
 	.triple = "aarch64-unknown-linux-gnu",
 	.features = "+all",
 	.regs = "X0 X1 X2 X3 X4 X5 X6 X7 X8 X9 X10 X11 X12 X13 X14 X15 X16 X17 X18 X19 X20 "
-		"X21 X22 X23 X24 X25 X26 X27 X28 FP LR",
+		"X21 X22 X23 X24 X25 X26 X27 X28 FP LR SP",
 	.regs32 = "W0 W1 W2 W3 W4 W5 W6 W7 W8 W9 W10 W11 W12 W13 W14 W15 W16 W17 W18 W19 W20 "
 		  "W21 W22 W23 W24 W25 W26 W27 W28 W29 W30",
 	.zero_regs = "WZR XZR",
diff --git a/tools/bpf/resolve_btfids/text_mc_x86.c b/tools/bpf/resolve_btfids/text_mc_x86.c
index 0d50f4adbe63..8852f5c68aca 100644
--- a/tools/bpf/resolve_btfids/text_mc_x86.c
+++ b/tools/bpf/resolve_btfids/text_mc_x86.c
@@ -9,6 +9,8 @@
 enum { RAX, RCX, RDX, RBX, RSP, RBP, RSI, RDI, R8, R9, R10, R11 };
 
 #define I	MC_IMPLICIT
+/* From operand N on: base, scale, index, displacement. The index and the segment are ignored */
+#define MEM(n)	ADDRESS(n, n + 3, 1)
 
 static const struct mc_pattern x86_patterns[] = {
 	/* A 64-bit immediate, MOV64ri, may be a runtime constant, which the kernel patches */
@@ -45,6 +47,9 @@ static const struct mc_pattern x86_patterns[] = {
 	{ "TEST64rr",		TEXT_CMP_IMM, VALUE(0), .predicates = { SAME_REG(0, 1) } },
 	{ "JCC_1", COND(1) }, { "JCC_4", COND(1) },
 	{ "CMOV32rr", COND(3) }, { "CMOV64rr", COND(3) },
+	{ "MOV32rm", MEM(1) }, { "MOV64rm", MEM(1) }, { "MOVSX64rm32", MEM(1) },
+	{ "MOV32mr", MEM(0) }, { "MOV64mr", MEM(0) },
+	{ "MOV32mi", MEM(0) }, { "MOV64mi32", MEM(0) },
 	{ "LOCK_PREFIX",	TEXT_OTHER },
 	{ "NOOPL",		TEXT_OTHER, .nop = true },
 	{ "NOOPW",		TEXT_OTHER, .nop = true },
@@ -91,6 +96,8 @@ static const struct mc_test x86_tests[] = {
 	T("85 d8",		  TEXT_OTHER),					/* test %ebx, %eax */
 	T("79 fe",		  TEXT_COND_BRANCH, .cond = ~TEXT_LT, .imm = MC_TEST_ADDR), /* jns */
 	T("48 0f 42 c3",	  TEXT_SELECT, .cond = TEXT_BELOW, .src = RBX),	/* cmovb %rbx, %rax */
+	T("89 44 24 0c",	  TEXT_OTHER, .base = BIT(RSP), .off = 12, .store = true), /* mov %eax, 12(%rsp) */
+	T("8b 45 f4",		  TEXT_OTHER, .base = BIT(RBP), .off = -12, .defs = BIT(RAX)), /* mov -12(%rbp), %eax */
 	T("f0",			  TEXT_OTHER),					/* lock */
 	T("0f 1f 44 00 00",	  TEXT_OTHER, .nop = true),			/* nopl 0x0(%rax,%rax,1) */
 	T("66 0f 1f 44 00 00",	  TEXT_OTHER, .nop = true),			/* nopw 0x0(%rax,%rax,1) */
diff --git a/tools/bpf/resolve_btfids/text_retval.c b/tools/bpf/resolve_btfids/text_retval.c
index 89513c884621..419e546783e5 100644
--- a/tools/bpf/resolve_btfids/text_retval.c
+++ b/tools/bpf/resolve_btfids/text_retval.c
@@ -9,11 +9,14 @@
 #include "text_flow.h"
 
 #define FLAGS_UNKNOWN	0xff
+/* Pseudo register: the memory location where the error was last stored */
+#define MEM_SLOT	BIT_ULL(TEXT_MAX_REGS)
 
 struct path_state {
 	u64 retval_regs;	/* the registers which hold the return value */
 	u8 flags;		/* possible results of the last compare */
 	bool err_branch;	/* the error determined the last conditional branch */
+	const struct text_insn *last_store;	/* to MEM_SLOT */
 };
 
 struct walk_ctx {
@@ -89,6 +92,13 @@ static void simulate_insn(struct walk_ctx *w, struct path_state *s, const struct
 	}
 	if (s->retval_regs & uses)
 		w->use->used = true;
+	if (insn->store && insn->base && s->retval_regs & uses & ~insn->base)
+		s->last_store = insn;
+	if (s->last_store && insn->base == s->last_store->base &&
+	    insn->off == s->last_store->off) {
+		src_regs = insn->load ? MEM_SLOT : uses & ~insn->base;
+		dst_regs = insn->store ? MEM_SLOT : dst_regs;
+	}
 	s->retval_regs = s->retval_regs & src_regs ? s->retval_regs | dst_regs :
 						     s->retval_regs & ~dst_regs;
 }
-- 
2.55.0

