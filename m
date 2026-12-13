Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201115;
	b=qLrnNCKc+bDs2wrf9h+/jBTAGAHRU6ih63WaIsiLLQ/579RBBeqgKiJKOO3pvwKrjC19
	 bdgzyiYyEYpTb7C1UR4f/gDGdd1MTLT9xegM1/dC6iXePbf6+hlfS1XE1I2alqPtA8T8X
	 plrbYNTsXweJozC55b6o2XCrUdmrctyLISL51dVfTADMe9YmmTBE50M3ic5z0e86c2Vmu
	 8P+BTULLqvJR/PQX8pE6EuQQwN5M+ATCrGtD6g1BTtLMxuG7QOQ1moDwBs4YtAFWYX5wn
	 sFPoWRrebOdQ6s+B3NoIaeZXebRV4XQfZDCkDArGGAJwEWhwk3w4rRY/VeOVpIzIHEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XmV2PQyMT/PB6JIgF1Xjqb8K2Sn6VpCgp9OGmLqdUh4=;
	b=dfPYkjb3PhyvCJZcTP1SIsjIg8kiG9Uzz3AUEA5bgim5SDDkoJzUtjnKrjTo7S7lorpC
	 K1oKMTqI0GcnZImsGI21tsND7JePTBOSRfa8AsbEzy++lkLygHKT6kxlF5cbJTv+vDRD/
	 vsP0hAmkSkuf/1C9o5gkpdtwKZNkc0VQeHScZCeNOMHGVOaAob+avLXhAlQnUuYBvie+4
	 yr2wwIWyDEop9ID15TK9pEvfT6tgAF2kxWir+qMrEPxEeK5hFcQGYjGls9swVziDYjRTX
	 MePRbR8stY/ioVTrrgNY7onupt//NkHrpPupY2nWc5IpH+J1an3lcqHaXt2NI/iiV3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vf+4iKHm;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25FD606A327
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25FD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vf+4iKHm
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1982111b3a.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201114; x=1797805914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmV2PQyMT/PB6JIgF1Xjqb8K2Sn6VpCgp9OGmLqdUh4=;
        b=vf+4iKHmf2UV0cdc4WrE7wCRBoqWp7TVbrXfLLyUHlASZzy/nF0nBvwr7GZDfictb+
         1DsyoacLpAfQu9wfOEHSA+yic+2XR0RZJfgWvxtF//iFk/Q/ld8Bd0sChAjPN58H0+JU
         oGaiTG6PUXixqILKc8UAPAaYFWk/m/IhqG+KEOdRQO09U3mZ8f2W0ArvY0HrfrcU+5jj
         0kozBztpD06mz7DPeUztZkXyWXp3ONBNkez6omVFZjLxn0TKhtZkgk+rJAV44vqiumAt
         XBFrsRRCzuIxRbDWfFf6UOxid7JEteh+gRqfRdyVtZR/BT4ddOsb5lLGz2v/cuidGTeK
         dzZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201114; x=1797805914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmV2PQyMT/PB6JIgF1Xjqb8K2Sn6VpCgp9OGmLqdUh4=;
        b=zs1kb22VXbOzM8mtS6l0UANLg8w0kwLCE3maZdyJMmG3++fmSguplt6EeN6B1jocJU
         +lIYDWyZ5XfeeAuvFBgHRDCdjMenJCofKgXcyu4750btQH+IzsV9eLtbdvWWHnpKvAX1
         IxKpaM/zAc9gR2KKE9NVs/lliYQk8opHycSP7mHt4iAdOFmxoFCcuANdw/TpX2ijQkUt
         dCbxG3vfxwGZx0HFFeL+xNsadhPMxNvQyxh2BZtAxAONukhzPlapff1kpKB6orL0LpKJ
         JnHvpHNwZCEBCpKaAIe39FncYm2Aamm7E1Wp4eypJ9rQ1dlmNy5uW3bF788KPOQ8Ey0T
         N92g==
X-Gm-Message-State: AB4q+uGvcpH8RWB29KLsfXjY91myxEp3H7k0WfyEIB0BKNsu3hcwNAsB
	0YjyszeBIWtuckIzTkBiqOWehmSimpqwmXnd2DhN2ZdjAxCRUvUxQeVEUSzfkA==
X-Gm-Gg: AZFdTZfbSXE/sSq/Dwa81mJQuevIbe/f4bzzihoiDTLqWeDjc1vKqMD5tejUCHwgth2
	vnzOw+EENX4bWED20DJaC6BNX2ndkWv/RjX4NGEM9sNbB/JQnv9BKaj+5ODqQd7YvtC7ifLpXEs
	HZZ60PZ91Qrga5dnckGNq3kGp+lxAUK7vkn/s8iu7V+YuNyrtdA5TvGPU4ZrXKNIgox9wbz/jrY
	n+bFOfH7FsYiGZ5vPObk5l/bi2AakXCFkwprxobaGE5KdLDfTHPzsoxZUBG1bq1jY8iLJh56o1P
	FFNT2FGWNnlgcgvKK75nSgZE2RYJKcLgJWIU9uOE5BDk0sNGg4HdojJM4A3LnKjS81bo7wRBosi
	Eb1BFbv2iCpFF8PDQ7Yl2tVT3h5A223XJP3blSvS9WtalqlPhyWs+DT2WHCzI5KGKFAOASUJWzM
	4mkOXbf+J4mCtmhEbMMnjrnOouKL+K2pKqHLasjoM3MRR/34OZ6fixtsTPz7MDBHJF6RctXetsF
	ke0UCdGAczXpZghlwk6g9luMKXlICq0YFzqdcBbZKQydJrjts6g/m+Mq5ix+ja6h9nIMMOplqit
	8s8r+vLScXyU6WJJjJCkynIXCV5aonOi9gLiIL0rox8L3G5VVJ2vLZtqSId3te5JuOAXqgmfKP6
	UBReNtOpoGrXB1IGPIpIgN+1HuPph59sIwAe/1ewLgk5+aOWfge9LrEF3ICDwha89l4OqghnFNX
	Fg4DKdnPTsD1LaHidpUSg=
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b8ea03101dmr3047318a91.67.1797201113379;
        Sun, 13 Dec 2026 14:31:53 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm13331580a91.14.2026.12.13.14.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:31:52 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 03/22] resolve_btfids: Decode compares and conditions
Date: Sun, 13 Dec 2026 22:31:07 +0000
Message-ID: <20261213223126.3689016-4-alexei.starovoitov@gmail.com>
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

The next patches follow an errno through the code of a caller. They must
know which branch the errno takes at "if (err)", "if (err < 0)" and
IS_ERR():

  call  f
  test  %eax, %eax   <- compare:   an errno is less than 0
  js    fail         <- condition: jump if negative

Decode the compares and the conditions. For each condition, record when
it is true:

  js   ->  less
  je   ->  equal
  jne  ->  less or greater

The tags do not change.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/bpf/resolve_btfids/text_insn.h     | 17 +++++++++++++++
 tools/bpf/resolve_btfids/text_mc.cpp     | 27 ++++++++++++++++++++++--
 tools/bpf/resolve_btfids/text_mc.h       | 11 ++++++++--
 tools/bpf/resolve_btfids/text_mc_arm64.c | 26 +++++++++++++++++++----
 tools/bpf/resolve_btfids/text_mc_x86.c   | 21 ++++++++++++++++--
 5 files changed, 92 insertions(+), 10 deletions(-)

diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
index 70ee74366f29..7a24a84900af 100644
--- a/tools/bpf/resolve_btfids/text_insn.h
+++ b/tools/bpf/resolve_btfids/text_insn.h
@@ -36,6 +36,17 @@ enum text_alu_op {
 	TEXT_SUB,
 };
 
+/* The result of a compare. LT and GT are the signed order, BELOW and ABOVE the unsigned one */
+enum text_cmp_result {
+	TEXT_EQ		= 1 << 0,
+	TEXT_LT_BELOW	= 1 << 1,
+	TEXT_LT_ABOVE	= 1 << 2,
+	TEXT_GT_BELOW	= 1 << 3,
+	TEXT_GT_ABOVE	= 1 << 4,
+	TEXT_LT		= TEXT_LT_BELOW | TEXT_LT_ABOVE,
+	TEXT_BELOW	= TEXT_LT_BELOW | TEXT_GT_BELOW,
+};
+
 /* The arch numbers its registers */
 #define TEXT_MAX_REGS	32
 #define TEXT_ALL_REGS	(~0U)
@@ -53,6 +64,12 @@ struct text_insn {
 	/* The registers which it reads. TEXT_ALL_REGS if the decoder does not know it */
 	u32 uses;
 	bool load;	/* It reads memory */
+	bool sets_flags;
+	/*
+	 * The compare results for which it branches, or selects src. 0 if that is not known.
+	 * A branch which reads a register, like cbz, compares that one with 0.
+	 */
+	u8 cond;
 	u64 imm, imm2;
 	/* For the user of the decoder */
 	u64 addr;
diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index cb55cca07a6e..a0623117d6dc 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -63,8 +63,8 @@ struct Opcode {
 	u32 implicit_defs = 0;
 	u32 implicit_uses = 0;
 	unsigned int implicit_def = 0, implicit_use = 0;	/* the first ones, LLVM registers */
-	bool unmodeled = false, is_return = false;
-	const mc_pattern *nop = nullptr;
+	bool unmodeled = false, is_return = false, sets_flags = false;
+	const mc_pattern *nop = nullptr, *cond = nullptr;
 	std::vector<const mc_pattern *> patterns;
 };
 
@@ -78,6 +78,7 @@ struct Decoder {
 	std::unique_ptr<MCSubtargetInfo> STI;
 	std::vector<Reg> regs;
 	std::vector<Opcode> opcodes;
+	unsigned int flags;	/* an LLVM register */
 };
 
 Decoder d;
@@ -174,6 +175,7 @@ bool read_regs()
 	});
 	ok &= for_each_reg(mc_arch.regs32, [&](unsigned int r, unsigned int) { d.regs[r].bits = 32; });
 	ok &= for_each_reg(mc_arch.zero_regs, [&](unsigned int r, unsigned int) { d.regs[r].nr = ZERO_REG; });
+	ok &= for_each_reg(mc_arch.flags_reg, [&](unsigned int r, unsigned int) { d.flags = r; });
 	return ok;
 }
 
@@ -199,6 +201,7 @@ bool read_opcodes()
 				o.implicit_use = r;
 		for (MCPhysReg r : desc.implicit_uses())
 			o.implicit_uses |= d.regs[r].mask;
+		o.sets_flags = desc.hasImplicitDefOfPhysReg(d.flags) || desc.isCall();
 		/* defs_of() does not look for the last two */
 		o.unmodeled = desc.hasUnmodeledSideEffects() || desc.hasOptionalDef() ||
 			      desc.variadicOpsAreDefs();
@@ -213,6 +216,8 @@ bool read_opcodes()
 			ok = false;
 		} else if (pattern->kind == TEXT_RETURN) {
 			it->second->is_return = true;
+		} else if (pattern->cond) {
+			it->second->cond = pattern;
 		} else if (pattern->kind != TEXT_OTHER) {
 			it->second->patterns.push_back(pattern);
 		} else {
@@ -363,6 +368,20 @@ u32 uses_of(const MCInst &inst, const Opcode &o)
 	return uses;
 }
 
+u8 cond_of(const MCInst &inst, const Opcode &o)
+{
+	unsigned int code;
+	u8 cond;
+
+	if (!o.cond || !holds(inst, o.cond->predicates[0]))
+		return 0;
+	code = o.cond->fixed ? o.cond->value : inst.getOperand(o.cond->imm).getImm();
+	/* Of "csel w0, wzr, w1" match() takes w1 for src */
+	code ^= reg_of(inst, o, 1, false).nr == ZERO_REG;
+	cond = mc_arch.conds[code / 2];
+	return cond && code & 1 ? ~cond : cond;
+}
+
 int decode(const void *code, unsigned int len, u64 addr, text_insn *ti)
 {
 	ThreadState &t = thread_state();
@@ -383,6 +402,8 @@ int decode(const void *code, unsigned int len, u64 addr, text_insn *ti)
 	ti->defs = defs_of(inst, o);
 	ti->uses = uses_of(inst, o);
 	ti->load = d.MII->get(inst.getOpcode()).mayLoad();
+	ti->sets_flags = o.sets_flags;
+	ti->cond = cond_of(inst, o);
 	for (const mc_pattern *pattern : o.patterns) {
 		if (match(inst, o, *pattern, ti)) {
 			if (ti->kind != TEXT_CMP_IMM)
@@ -403,6 +424,7 @@ void print(raw_ostream &os, const text_insn &ti)
 	   << " defs " << format_hex(ti.defs, 1) << " imm " << format_hex(ti.imm, 1)
 	   << " imm2 " << format_hex(ti.imm2, 1);
 	os << " uses " << format_hex(ti.uses, 1) << " load " << ti.load;
+	os << " cond " << format_hex(ti.cond, 1);
 }
 
 bool run_tests()
@@ -424,6 +446,7 @@ bool run_tests()
 		    ti.src == want.src && ti.src2 == want.src2 &&
 		    ti.op == want.op &&
 		    (!want.uses || (ti.uses == want.uses && ti.load == want.load)) &&
+		    (!want.cond || ti.cond == want.cond) &&
 		    ti.defs == want.defs && ti.imm == want.imm && ti.imm2 == want.imm2)
 			continue;
 		print(error() << test->code << " is "
diff --git a/tools/bpf/resolve_btfids/text_mc.h b/tools/bpf/resolve_btfids/text_mc.h
index 23478eb7d8b2..d402268c3dfb 100644
--- a/tools/bpf/resolve_btfids/text_mc.h
+++ b/tools/bpf/resolve_btfids/text_mc.h
@@ -35,6 +35,7 @@ struct mc_predicate {
 #define SAME_REG(a, b)	{ MC_SAME_REG, a, b }
 #define IMM(a, b)	{ MC_IMM, a, b }
 #define VALUE(v)	.fixed = true, .value = v
+#define COND(operand)	.cond = true, .imm = operand
 
 /* Instead of the number of an operand: the first implicit def or use */
 #define MC_IMPLICIT	0xff
@@ -63,6 +64,9 @@ struct mc_predicate {
  * register to a caller. Without such a pattern it is an opcode like any other,
  * and LLVM says hasUnmodeledSideEffects() of it.
  *
+ * A pattern with COND has no kind, and comes on top of the others: the immediate is
+ * the condition code of a branch or a select, if the first predicate holds.
+ *
  * Without a pattern errors are lost, none is made up. So an opcode has one only
  * if that brings more than a few errors in some kernel.
  */
@@ -80,6 +84,7 @@ struct mc_pattern {
 	s64 value;
 	u32 defs;		/* of TEXT_OTHER */
 	bool nop;		/* of TEXT_OTHER */
+	bool cond;
 	bool optional;		/* the opcode is missing in some LLVM releases */
 	struct mc_predicate predicates[2];
 };
@@ -87,7 +92,7 @@ struct mc_pattern {
 /* An instruction, in hex, and what text_arch.decode() has to say about it at MC_TEST_ADDR */
 struct mc_test {
 	const char *code;
-	/* uses and load are compared only if uses is set */
+	/* uses and load are compared only if uses is set, cond only if it is set */
 	struct text_insn insn;
 };
 
@@ -103,7 +108,9 @@ struct mc_arch {
 	 * alias is not a copy.
 	 */
 	const char *regs, *regs32;
-	const char *zero_regs;
+	const char *zero_regs, *flags_reg;
+	/* The text_insn.cond of condition code 2 * N. Code 2 * N + 1 is its opposite */
+	u8 conds[8];
 	const struct mc_pattern *patterns;
 	/*
 	 * LLVM's tables and names change from release to release, and the ones
diff --git a/tools/bpf/resolve_btfids/text_mc_arm64.c b/tools/bpf/resolve_btfids/text_mc_arm64.c
index 24e66a330852..639f2f7f33e2 100644
--- a/tools/bpf/resolve_btfids/text_mc_arm64.c
+++ b/tools/bpf/resolve_btfids/text_mc_arm64.c
@@ -6,6 +6,8 @@
 
 #include "text_mc.h"
 
+enum { EQ, NE, HS, LO, MI, PL };
+
 /* The W and the X form of an opcode */
 #define WX(before, after, ...) \
 	{ before "W" after, __VA_ARGS__ }, { before "X" after, __VA_ARGS__ }
@@ -22,9 +24,17 @@ static const struct mc_pattern arm64_patterns[] = {
 	{ "CSINCWr",	 TEXT_SELECT, .src = 1, .src2 = 1 },
 	/* and rd, rn, rm, asr #31: rn or 0 */
 	{ "ANDWrs",	 TEXT_SELECT, .src = 1, .src2 = 1, .predicates = { IMM(3, 2 << 6 | 31) } },
-	/* cmn of IS_ERR() */
-	{ "ADDSXri",	 TEXT_CMP_IMM, .dst = 1, .src = 1, .imm = 2, .shift = 3, .negate = true,
-			 .predicates = { ZERO_REG(0) } },
+	/* cmn and cmp, and what depends on them */
+	WX("ADDS", "ri", TEXT_CMP_IMM, .dst = 1, .src = 1, .imm = 2, .shift = 3, .negate = true,
+			 .predicates = { ZERO_REG(0) }),
+	WX("SUBS", "ri", TEXT_CMP_IMM, .dst = 1, .src = 1, .imm = 2, .shift = 3,
+			 .predicates = { ZERO_REG(0) }),
+	{ "Bcc", COND(0) }, WX("CSEL", "r", COND(3)),
+	WX("CBZ", "", .cond = true, VALUE(EQ)), WX("CBNZ", "", .cond = true, VALUE(NE)),
+	{ "TBZW",	 .cond = true, VALUE(PL), .predicates = { IMM(1, 31) } },
+	{ "TBZX",	 .cond = true, VALUE(PL), .predicates = { IMM(1, 63) } },
+	{ "TBNZW",	 .cond = true, VALUE(MI), .predicates = { IMM(1, 31) } },
+	{ "TBNZX",	 .cond = true, VALUE(MI), .predicates = { IMM(1, 63) } },
 	/* HINT: nop, bti, yield, wfe ... */
 	{ "HINT", TEXT_OTHER }, { "AUTIASP", TEXT_OTHER }, { "PRFMui", TEXT_OTHER },
 	{ "HINT", TEXT_OTHER, .nop = true, .predicates = { IMM(0, 0) } },	/* nop */
@@ -41,7 +51,7 @@ static const struct mc_pattern arm64_patterns[] = {
 #define IMMS(a, b)		.imm = a, .imm2 = b
 #define SRC(reg)		.src = reg, .src2 = reg
 
-/* Each pattern, and what must not match it */
+/* Each kind of pattern, and what must not match it */
 static const struct mc_test arm64_tests[] = {
 	T("a0 02 80 12", TEXT_MOV_IMM, .is32 = true, IMMS(0xffffffea, 0xffffffea)),	/* mov w0, #-22 */
 	T("a0 02 80 92", TEXT_MOV_IMM, IMMS(-22, -22)),			/* mov x0, #-22 */
@@ -65,6 +75,10 @@ static const struct mc_test arm64_tests[] = {
 	T("7f fe 3f b1", TEXT_CMP_IMM, SRC(19), IMMS(-4095, -4095)),	/* cmn x19, #4095 */
 	T("1f 04 40 b1", TEXT_CMP_IMM, IMMS(-4096, -4096)),		/* cmn x0, #1, lsl #12 */
 	T("60 fe 3f b1", TEXT_OTHER, .defs = BIT(0)),			/* adds x0, x19, #4095 */
+	T("1f 04 00 71", TEXT_CMP_IMM, .is32 = true, IMMS(1, 1)),	/* cmp w0, #1 */
+	T("03 00 00 54", TEXT_COND_BRANCH, .cond = TEXT_BELOW, .imm = MC_TEST_ADDR),	/* b.lo */
+	T("00 00 f8 b7", TEXT_COND_BRANCH, .cond = TEXT_LT, .imm = MC_TEST_ADDR),	/* tbnz x0, #63 */
+	T("e0 03 88 9a", TEXT_SELECT, .cond = ~TEXT_EQ, SRC(8)),	/* csel x0, xzr, x8, eq */
 	T("1f 20 03 d5", TEXT_OTHER, .nop = true),			/* nop */
 	T("5f 24 03 d5", TEXT_OTHER),					/* bti c */
 	T("bf 23 03 d5", TEXT_OTHER, .defs = BIT(30)),			/* autiasp */
@@ -130,6 +144,10 @@ const struct mc_arch mc_arch = {
 	.regs32 = "W0 W1 W2 W3 W4 W5 W6 W7 W8 W9 W10 W11 W12 W13 W14 W15 W16 W17 W18 W19 W20 "
 		  "W21 W22 W23 W24 W25 W26 W27 W28 W29 W30",
 	.zero_regs = "WZR XZR",
+	.flags_reg = "NZCV",
+	/* eq, hs, mi, vs, hi, ge, gt. The sign is tested after a compare with 0 */
+	.conds = { TEXT_EQ, ~TEXT_BELOW, TEXT_LT, 0, ~(TEXT_BELOW | TEXT_EQ), ~TEXT_LT,
+		   ~(TEXT_LT | TEXT_EQ) },
 	.patterns = arm64_patterns,
 	.tests = arm64_tests,
 };
diff --git a/tools/bpf/resolve_btfids/text_mc_x86.c b/tools/bpf/resolve_btfids/text_mc_x86.c
index d0ced79c2e27..a1bf8344939f 100644
--- a/tools/bpf/resolve_btfids/text_mc_x86.c
+++ b/tools/bpf/resolve_btfids/text_mc_x86.c
@@ -35,6 +35,15 @@ static const struct mc_pattern x86_patterns[] = {
 	/* The compares of IS_ERR() */
 	{ "CMP64ri32",		TEXT_CMP_IMM, .imm = 1 },
 	{ "CMP64i32",		TEXT_CMP_IMM, .dst = I, .src = I },
+	/* The compares with 0 and with an error, and what depends on them */
+	{ "CMP64ri8",		TEXT_CMP_IMM, .imm = 1 },
+	{ "CMP32ri8",		TEXT_CMP_IMM, .imm = 1 },
+	{ "CMP32ri",		TEXT_CMP_IMM, .imm = 1 },
+	{ "CMP32i32",		TEXT_CMP_IMM, .dst = I, .src = I },
+	{ "TEST32rr",		TEXT_CMP_IMM, VALUE(0), .predicates = { SAME_REG(0, 1) } },
+	{ "TEST64rr",		TEXT_CMP_IMM, VALUE(0), .predicates = { SAME_REG(0, 1) } },
+	{ "JCC_1", COND(1) }, { "JCC_4", COND(1) },
+	{ "CMOV32rr", COND(3) }, { "CMOV64rr", COND(3) },
 	{ "LOCK_PREFIX",	TEXT_OTHER },
 	{ "NOOPL",		TEXT_OTHER, .nop = true },
 	/* A rep prefix is not a part of the MCInst */
@@ -47,7 +56,7 @@ static const struct mc_pattern x86_patterns[] = {
 #define IMMS(a, b)		.imm = a, .imm2 = b
 #define SRC(reg)		.src = reg, .src2 = reg
 
-/* Each pattern, and what must not match it */
+/* Each kind of pattern, and what must not match it */
 static const struct mc_test x86_tests[] = {
 	T("b8 ea ff ff ff",	  TEXT_MOV_IMM, .is32 = true, IMMS(0xffffffea, 0xffffffea)), /* mov $-22, %eax */
 	T("48 c7 c3 ea ff ff ff", TEXT_MOV_IMM, .dst = RBX, IMMS(-22, -22)),	/* mov $-22, %rbx */
@@ -75,7 +84,11 @@ static const struct mc_test x86_tests[] = {
 	T("f7 d0",		  TEXT_ALU_IMM, .is32 = true, .op = TEXT_XOR, IMMS(0xffffffff, 0xffffffff)), /* not %eax */
 	T("48 81 fd 01 f0 ff ff", TEXT_CMP_IMM, SRC(RBP), IMMS(-4095, -4095)),	/* cmp $-4095, %rbp */
 	T("48 3d 00 f0 ff ff",	  TEXT_CMP_IMM, IMMS(-4096, -4096)),		/* cmp $-4096, %rax */
-	T("3d 01 f0 ff ff",	  TEXT_OTHER),					/* cmp $-4095, %eax */
+	T("48 83 f8 fe",	  TEXT_CMP_IMM, IMMS(-2, -2)),			/* cmp $-2, %rax */
+	T("85 db",		  TEXT_CMP_IMM, .is32 = true, SRC(RBX)),	/* test %ebx, %ebx */
+	T("85 d8",		  TEXT_OTHER),					/* test %ebx, %eax */
+	T("79 fe",		  TEXT_COND_BRANCH, .cond = ~TEXT_LT, .imm = MC_TEST_ADDR), /* jns */
+	T("48 0f 42 c3",	  TEXT_SELECT, .cond = TEXT_BELOW, .src = RBX),	/* cmovb %rbx, %rax */
 	T("f0",			  TEXT_OTHER),					/* lock */
 	T("0f 1f 44 00 00",	  TEXT_OTHER, .nop = true),			/* nopl 0x0(%rax,%rax,1) */
 	T("f3 48 ab",		  TEXT_OTHER, .defs = BIT(RCX) | BIT(RDI)),	/* rep stosq */
@@ -143,6 +156,10 @@ const struct mc_arch mc_arch = {
 	.features = "",
 	.regs = "RAX RCX RDX RBX RSP RBP RSI RDI R8 R9 R10 R11 R12 R13 R14 R15",
 	.regs32 = "EAX ECX EDX EBX ESP EBP ESI EDI R8D R9D R10D R11D R12D R13D R14D R15D",
+	.flags_reg = "EFLAGS",
+	/* o, b, e, be, s, p, l, le. The sign is tested after a compare with 0 */
+	.conds = { 0, TEXT_BELOW, TEXT_EQ, TEXT_BELOW | TEXT_EQ, TEXT_LT, 0, TEXT_LT,
+		   TEXT_LT | TEXT_EQ },
 	.patterns = x86_patterns,
 	.tests = x86_tests,
 };
-- 
2.55.0

