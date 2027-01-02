Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895199;
	b=yWQCfUYXssIGbudCIX8fOdokeu45LpWEytdXzCiIR4lEabJfCNBJiCIJIcfGJkyQubKe
	 RSzQj4B8TvLfQ51TNgIMWLF68SaPUKeycWy1hMXlcp9Bsnx4cI8oMgu8WBMEWWyRPPwYm
	 e/Ll8MTP4HU1vpgXkpNnjwOrOrlqPCRlTW2qjOiE+AytL79fM20T4Ltq3wPEqz4wOAe/M
	 7SMDtffqnbIEA+mRDoMuam5eFZJIQwYJxNyyyUQg4kKPd4f+xe+HJZFkcWELVJun79wmT
	 qJnjN67kBop71KF7Ay76Ine4eNCjy3boCGSQt/rbG6lOiPueg6JGeT79f8iCTda7R2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895199;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hgg1pT6K1VWfrwzDfnq4lWZP/eaah6Y7LbGAAeumvPk=;
	b=LS/TC486wjJ6o25/ifqmo8P3RKtD2oJTY1NnN0to9DGLAiLSqRalrsh+LsWirZPffMYB
	 uRquu0zlDubimnNtdXXWtfXKQZXdfD8kNAVMHfI1JdzQQFNHtbCohhWo4pKu3eXPL5DT6
	 s7VszhjS8ZSpNEZbVDvdAByJMsBQc9TDuTuJCLnPyC5ZVtwtCTJqER5rKH4FGY0hpBRwr
	 QLp6fPFeY4Tt070EF3XVq1kPpBUQAP9EH/m8usIzY8grtlC/4PM8IBPsIE2zZkCNRfzM9
	 kzJq0WoXM0iDZu0hfllFg04kvmdW5JfvHO11X29tK+NPe7VkmSkCi4U+XN9/bUQbCGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uf9BUaWF;
	arc=none smtp.remote-ip=95.215.58.165
Received: from out-165.mta1.migadu.com (out-165.mta1.migadu.com [95.215.58.165])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524F8606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524F8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uf9BUaWF
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KttIwpWaWFGHCjckTP5WKb1SSfe1gdAFfKt0jmL2Cpo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895196; v=1; x=1799499996;
 b=uf9BUaWF3W1cqNI4f3blhCWgZ71XPkVG4SHzVATCHNwtPXjGKCQzOFyA8ZqBR1j2PmK+yOO3
 mV+FRBpK2aq9wxIwZSFg3uwvnj9Hfq73Ctk6QnzjM5NHsn6HFl3PBalxQMU/NiOvARcDSBOEr/5
 t2vfssnwThV7A2BRL0iQsPtc=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 503baa5327265697;
	Sat, 02 Jan 2027 13:06:36 +0000
X-Mizu-Trace-ID: 503baa5327265697
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	vincent.mc.li@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [RFC PATCH bpf-next 3/7] resolve_btfids: Fold complementary masked selects
Date: Sat,  2 Jan 2027 05:05:56 -0800
Message-ID: <20270102130601.362621-4-dongtai.guo@linux.dev>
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

For "return c ? -EFAULT : -ENOSPC" LoongArch can clear one of two
registers according to c and combine the results with OR. Treating
the OR as an unknown write loses both errors. This also loses the
tag of bpf_testmod_retval_called(), which makes the fmodret_retval
selftest skip all its checks.

Track the value and condition of each mask. Follow the OR as a select
only if both masks use the same condition with opposite senses and
both results reach the OR. Allow a constant load between the masks,
as emitted by clang. Reject a write to the condition or to the first
result, and a branch into the middle of the sequence. For that,
text_flow_resolve_branches() marks each instruction that a branch
goes to.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/bpf/resolve_btfids/text_flow.c | 43 +++++++++++++++++++++++++++-
 tools/bpf/resolve_btfids/text_insn.h |  4 +++
 tools/bpf/resolve_btfids/text_mc.cpp |  7 ++++-
 3 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/tools/bpf/resolve_btfids/text_flow.c b/tools/bpf/resolve_btfids/text_flow.c
index cadd12d43113..01fc1d7d0b03 100644
--- a/tools/bpf/resolve_btfids/text_flow.c
+++ b/tools/bpf/resolve_btfids/text_flow.c
@@ -164,8 +164,11 @@ void text_flow_resolve_branches(struct text_flow *flow)
 		struct text_insn *insn = &flow->insns[i];
 
 		insn->target = TEXT_NO_INSN;
-		if ((insn->kind == TEXT_BRANCH || insn->kind == TEXT_COND_BRANCH) && insn->imm)
+		if ((insn->kind == TEXT_BRANCH || insn->kind == TEXT_COND_BRANCH) && insn->imm) {
 			insn->target = insn_at(flow, insn->imm);
+			if (insn->target != TEXT_NO_INSN)
+				flow->insns[insn->target].branch_target = true;
+		}
 	}
 }
 
@@ -233,8 +236,11 @@ static struct text_facts transfer(const struct text_flow *flow, u32 i)
 	case TEXT_MOV_IMM:
 	case TEXT_ALU_IMM:
 	case TEXT_AND_REG:
+	case TEXT_OR_REG:
 		kill(&in, BIT(insn->dst));
 		break;
+	case TEXT_MASK_EQZ:
+	case TEXT_MASK_NEZ:
 	case TEXT_MOV:
 	case TEXT_SEXT32:
 	case TEXT_SELECT:
@@ -308,6 +314,38 @@ static void solve_forward(struct text_flow *flow)
 	} while (changed);
 }
 
+/*
+ * (c ? x : 0) | (c ? 0 : y) selects x or y. GCC emits the masks next
+ * to each other. Clang may load the second constant between them.
+ * Do not follow an ordinary OR, or a path that bypasses either mask.
+ */
+static bool masked_select(const struct text_flow *flow, u32 i)
+{
+	const struct text_insn *or_insn = &flow->insns[i], *a, *b;
+	u32 j;
+
+	if (i < 2)
+		return false;
+	b = &flow->insns[i - 1];
+	j = i - 2;
+	if (j && flow->insns[j].kind == TEXT_MOV_IMM)
+		j--;
+	a = &flow->insns[j];
+	if (!((a->kind == TEXT_MASK_EQZ && b->kind == TEXT_MASK_NEZ) ||
+	      (a->kind == TEXT_MASK_NEZ && b->kind == TEXT_MASK_EQZ)))
+		return false;
+	if (a->src2 != b->src2 || a->dst == a->src2 || a->dst == b->dst)
+		return false;
+	if ((BIT(or_insn->src) | BIT(or_insn->src2)) != (BIT(a->dst) | BIT(b->dst)))
+		return false;
+	if (j + 3 == i && (a[1].dst == a->dst || a[1].dst == a->src2))
+		return false;
+	for (; j < i; j++)
+		if (next_insn(flow, j) != j + 1 || flow->insns[j + 1].branch_target)
+			return false;
+	return true;
+}
+
 /*
  * Sweep from the last instruction to the first one until nothing changes. The
  * sets only grow, and one more sweep is needed only for what goes around a loop.
@@ -318,6 +356,9 @@ void text_flow_solve(struct text_flow *flow)
 	u32 i;
 
 	memset(flow->facts, 0, flow->nr_insns * sizeof(*flow->facts));
+	for (i = 0; i < flow->nr_insns; i++)
+		if (flow->insns[i].kind == TEXT_OR_REG && masked_select(flow, i))
+			flow->insns[i].kind = TEXT_SELECT;
 	/* Where do the pointers go? A call which gets none is not an effect. Then the paths */
 	solve_forward(flow);
 	for (i = 0; i < flow->nr_insns; i++)
diff --git a/tools/bpf/resolve_btfids/text_insn.h b/tools/bpf/resolve_btfids/text_insn.h
index d4b64c091263..b88c60215a70 100644
--- a/tools/bpf/resolve_btfids/text_insn.h
+++ b/tools/bpf/resolve_btfids/text_insn.h
@@ -23,6 +23,9 @@ enum text_insn_kind {
 	TEXT_MOV,		/* dst = src */
 	TEXT_SEXT32,		/* dst = (s32)src */
 	TEXT_SELECT,		/* dst = src or src2 */
+	TEXT_MASK_EQZ,		/* dst = src2 == 0 ? 0 : src */
+	TEXT_MASK_NEZ,		/* dst = src2 != 0 ? 0 : src */
+	TEXT_OR_REG,		/* dst = src | src2, possibly a select of two masked values */
 	TEXT_SELECT_IMM,	/* dst = src or imm */
 	TEXT_CMP_IMM,		/* the flags = src compared with imm, dst is not written */
 	/*
@@ -73,6 +76,7 @@ struct text_insn {
 	/* The registers which it reads. TEXT_ALL_REGS if the decoder does not know it */
 	u32 uses;
 	bool load;	/* It reads memory */
+	bool branch_target;	/* A branch can enter here */
 	bool trap;	/* BUG() or WARN() */
 	bool sets_flags;
 	/*
diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index caaf44a0b105..48d5586b925e 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -277,7 +277,8 @@ bool writes_dst(u8 kind)
 /* Of two sources */
 bool has_src2(u8 kind)
 {
-	return kind == TEXT_SELECT || kind == TEXT_CMP || kind == TEXT_COND_BRANCH;
+	return kind == TEXT_SELECT || kind == TEXT_CMP || kind == TEXT_COND_BRANCH ||
+	       kind == TEXT_MASK_EQZ || kind == TEXT_MASK_NEZ || kind == TEXT_OR_REG;
 }
 
 /* Describe INST as PATTERN says. Return false, and leave TI alone, if it does not match */
@@ -313,6 +314,10 @@ bool match(const MCInst &inst, const Opcode &o, const mc_pattern &pattern, text_
 		src = src2 = reg_of(inst, o, pattern.src, false).nr;
 		if (has_src2(kind))
 			src2 = reg_of(inst, o, pattern.src2, false).nr;
+		/* A mask never copies its condition, even if the value is zero */
+		if ((kind == TEXT_MASK_EQZ || kind == TEXT_MASK_NEZ) &&
+		    (src == ZERO_REG || src2 == ZERO_REG || (kind == TEXT_MASK_NEZ && src == src2)))
+			return false;
 		/* The zero register is a constant which is not an error: only the other source counts */
 		if (src == ZERO_REG)
 			src = src2;
-- 
2.53.0

