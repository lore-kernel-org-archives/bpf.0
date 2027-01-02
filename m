Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895186;
	b=yvNZ0YvC/AgXQ0QOMX9qLSJVA+BJLKOhZZPEzDvZU8VwnuLAy9GWudq9q9Z+g6ZQ+jB7
	 sZ/v39uYH1wBXZMoppkH1nBoX5E05ieYEpKdtCT3DHu6eopleap0Kh9golDv4ZzLHWLyO
	 ogdyAFgR27sgVg6+31KDspD9rU2cFTrnxtHNqTF1HO2//R59XeturPkaTpqNiAIUc+NWG
	 z5+H4pfx9EusNj7Ai8/QM/6/JTaSGKQRtJ/FuGEXvMNZFuri+VwtMYYZac4OlRvVgzOtj
	 RQtoQarbk9h1AtC5l64PH8cAt5gnteM/YTP1txQ/sThcsJSh4abS5v6hG3cvev1sCsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895186;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ws7woyDi03P8CYwySGpl47Zsew639wjgOGRx78L7Xc=;
	b=IyhYfFFrCr0btIRwqX/EthHgfEfN3+VG8sFa62nzBlIcsfrkkkNhJWsWSBMzqjmQu+iQ
	 L5h11apG3A9SemVE3F4XyyvSCPRD+HkyhDteo2pIUJpRPaukFnT1QV6aXgBrKcya6QFvW
	 EJAQZ9snJ3s+w90alyac4Q3jnxLDuTGxLKJ8V7xt9YyHyFqzAGhjBmrDBVo7JjirzTxvS
	 07/cIJF1HCGKR5bbcyBGCfON6fbyqyYY/5xpvvh2mfakbSHkdv/im/gGH9dygtoSzT7QH
	 4ktp9fxSyU8twdDebmp70oO8UZcZK0+HGsUyfEA9UiuD9srFFjEa30S/tDYlKblolbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vgNbe6wj;
	arc=none smtp.remote-ip=95.215.58.157
Received: from out-157.mta1.migadu.com (out-157.mta1.migadu.com [95.215.58.157])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07424606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07424606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vgNbe6wj
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Nx2u4PrtMtXXtu4UZmJwRdy5i7QYclaJgFaaJ7UR8rU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895184; v=1; x=1799499984;
 b=vgNbe6wjzci9fL7qRN2PJYL0HXG92Ej5jWIF4HG8G/6AyLlRd5X4dYV78CS0I1fZVKlNGYu1
 T755jFkzvP9KbFTh7x3mrsgs3VfPwxfTlHh4CeDVTAkaavI79uH4leblgm/hP0xogI5k6YGaXG4
 WTeGrpareB05NWY3blyq+1ME=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fec4bff654ea4229;
	Sat, 02 Jan 2027 13:06:23 +0000
X-Mizu-Trace-ID: fec4bff654ea4229
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	vincent.mc.li@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [RFC PATCH bpf-next 1/7] resolve_btfids: Allow predicates on return instructions
Date: Sat,  2 Jan 2027 05:05:54 -0800
Message-ID: <20270102130601.362621-2-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102130601.362621-1-dongtai.guo@linux.dev>
References: <20270102130601.362621-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

LoongArch uses JIRL for returns, indirect calls and indirect jumps.
The opcode alone cannot tell a return through $ra from a call which
writes $ra.

Keep the return pattern and check its predicates before classifying
the instruction. Add a predicate for a specific register so the
decoder can match the link register. The existing x86 and arm64
return patterns have no conditions and still match unconditionally.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/bpf/resolve_btfids/text_mc.cpp | 9 ++++++---
 tools/bpf/resolve_btfids/text_mc.h   | 5 ++++-
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index ecc64502f920..8e573b8b79d4 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -63,7 +63,8 @@ struct Opcode {
 	u32 implicit_defs = 0;
 	u32 implicit_uses = 0;
 	unsigned int implicit_def = 0, implicit_use = 0;	/* the first ones, LLVM registers */
-	bool unmodeled = false, is_return = false, sets_flags = false;
+	bool unmodeled = false, sets_flags = false;
+	const mc_pattern *ret = nullptr;	/* of kind TEXT_RETURN */
 	const mc_pattern *nop = nullptr, *cond = nullptr, *address = nullptr;
 	std::vector<const mc_pattern *> patterns;
 };
@@ -215,7 +216,7 @@ bool read_opcodes()
 			error() << "no opcode " << pattern->opcode << "\n";
 			ok = false;
 		} else if (pattern->kind == TEXT_RETURN) {
-			it->second->is_return = true;
+			it->second->ret = pattern;
 		} else if (pattern->cond) {
 			it->second->cond = pattern;
 		} else if (pattern->scale) {
@@ -262,6 +263,8 @@ bool holds(const MCInst &inst, const mc_predicate &p)
 		return a->isReg() && b->isReg() && a->getReg() == b->getReg();
 	case MC_IMM:
 		return a->isImm() && a->getImm() == p.b;
+	case MC_REG:
+		return a->isReg() && d.regs[a->getReg()].nr == p.b && d.regs[a->getReg()].bits == 64;
 	}
 	return false;
 }
@@ -327,7 +330,7 @@ void control_flow(const MCInst &inst, const Opcode &o, u64 addr, text_insn *ti)
 	const MCInstrAnalysis &MIA = *thread_state().MIA;
 	u64 target;
 
-	if (o.is_return)
+	if (o.ret && holds(inst, o.ret->predicates[0]) && holds(inst, o.ret->predicates[1]))
 		ti->kind = TEXT_RETURN;
 	else if (MIA.isCall(inst))
 		ti->kind = TEXT_CALL;
diff --git a/tools/bpf/resolve_btfids/text_mc.h b/tools/bpf/resolve_btfids/text_mc.h
index 8a30558dfd53..10d02e911719 100644
--- a/tools/bpf/resolve_btfids/text_mc.h
+++ b/tools/bpf/resolve_btfids/text_mc.h
@@ -23,6 +23,7 @@ enum mc_predicate_kind {
 	MC_ZERO_REG,	/* operand A is the zero register */
 	MC_SAME_REG,	/* operands A and B are the same register */
 	MC_IMM,		/* operand A is the immediate B */
+	MC_REG,		/* operand A is register B of text_insn.h */
 };
 
 struct mc_predicate {
@@ -34,6 +35,7 @@ struct mc_predicate {
 #define ZERO_REG(a)	{ MC_ZERO_REG, a, 0 }
 #define SAME_REG(a, b)	{ MC_SAME_REG, a, b }
 #define IMM(a, b)	{ MC_IMM, a, b }
+#define REG(a, b)	{ MC_REG, a, b }
 #define VALUE(v)	.fixed = true, .value = v
 #define COND(operand)	.cond = true, .imm = operand
 #define ADDRESS(base, off, n)	.src = base, .imm = off, .scale = n
@@ -63,7 +65,8 @@ struct mc_predicate {
  * A pattern of kind TEXT_RETURN names a return to the caller. isReturn() holds
  * for a return from an exception as well, which does not hand the return value
  * register to a caller. Without such a pattern it is an opcode like any other,
- * and LLVM says hasUnmodeledSideEffects() of it.
+ * and LLVM says hasUnmodeledSideEffects() of it. The predicates tell a return from
+ * the other uses of an opcode which is a call or a jump as well.
  *
  * A pattern with COND has no kind, and comes on top of the others: the immediate is
  * the condition code of a branch or a select, if the first predicate holds.
-- 
2.53.0

