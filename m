Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783743;
	b=m7JgUOB9wohNvg7DUi4WvKAf4t4ei6JWU2+OSS46fgHf8UlLxXgL1whlSV/fZ+RqPlFa
	 RVOcJukcHqLk7VLUz0/pK55traGFhaJ/JNc0ojnNJ1zxlzu6bHG2MJZvn6C2PhrdPMQAb
	 lOX8vUH4E8xQV+hIU1TvG1/HXsoUTwIaJKGznZtmzkrxprg5gtHfjQjA/HlrkdrP1JSID
	 vrkFLj3RqD5xM57/FvvIUr21+RI8QCVi2xMgUXFN9BN16q0yuSqGzAklkuhrGlD3S+ww6
	 iKpjpvwcxD/Eg6mtHsyAmbZEqg30L6CQVQ0T/6R64HGWmyHVnczYGN6xLULNnlxCJyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783743;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8kTy+ba59/2vxB6pLTZJkCG6HSJgFhBxUM6/fdnv42g=;
	b=BnA9z1gWOVxxh3iKSUJLs/clw7B2JPNbblvXfy2d4uUCiRUnByMr967g8vYGdRCqoRjU
	 t4RuD5LWntWecCJeNzjD15IFVz4lXlSALfIHuhEyuukoUCaAi96VnV0PaSo/JN95gPjmZ
	 4BcofhJeSswY7eW3sL4Sh7BZeJu83I+0eUbb6gbyJFYmpm4wAsZOIu/loEBEvNcuRFPzc
	 WP0pCQ4DevSti8iPQNgFPWo/aJXBbXfsanlurj9uuXR2bkQDsAHQGOD5VTY2yPGElt+QK
	 pQ2nU8b9XpTjlieNFVOg6MjQ53jBhzWvyGQ3hz/8qgVzLgi6lmsGgAGpWAL8FIHESVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LTXYD1aB;
	arc=none smtp.remote-ip=95.215.58.100
Received: from mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDA4606A320
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 02:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDA4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LTXYD1aB
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Wymelf4Q7YH9OHUB/4jUKXCeS78sL6P8Gyp9OAOwoXc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783740; v=1; x=1797388540;
 b=LTXYD1aBElBse7D1qpCZ1SsyfDOaet+/w/NUT4hHk1J7eqRR0rvxNNvvdgznERP3k5xSImoC
 F++aDCpR/Xhj9eL08/cABSW8S6x0WF2WCwslXszroAFyQehNnm525YaFQilPqCKkpz4xXZ9Ydkc
 I8Ni7QacC0lrnobOHEptTyZ8=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 99f660a5ba86d253;
	Wed, 09 Dec 2026 02:35:40 +0000
X-Mizu-Trace-ID: 99f660a5ba86d253
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] LoongArch: BPF: Support unwind_goto and unwind_exit
Date: Tue,  8 Dec 2026 18:35:19 -0800
Message-ID: <20261209023520.17347-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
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

In order to implement JIT support for the instructions unwind_goto
(BPF_JMP | BPF_JCOND, src_reg BPF_UNWIND_GOTO) and unwind_exit
(BPF_JMP | BPF_EXIT, src_reg BPF_UNWIND_EXIT), add them as below.

unwind_goto follows the call of a subprog. It emits no code, only an
extable entry with the key at ret_addr - 1, where ret_addr is the
return address of the call, and the fixup that is the offset of the
pad from ret_addr. No instruction starts at the key, so a fault never
hits the entry.

unwind_exit of a subprog loads the return address from the ra slot of
the frame at fp - 8, calls bpf_unwind_target() to look up the pad from
it, writes the pad back into the slot and goes to the epilogue, which
returns to the pad. r0 and r2 are returned, so a5 and a1 are saved
around the call. When the kernel called the frame, there is no entry,
and the frame returns like exit.

This is similar to commit fc85015a5e86 ("bpf, arm64: Support
unwind_goto and unwind_exit") and commit cff94a3d78d8 ("bpf, x86:
Support unwind_goto and unwind_exit").

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
Not tested yet, just RFC.

This is based on loongarch-next, which has the first version of
unwind_goto and unwind_exit. bpf-next has extended them since then
(cancel_goto and cancel_exit, landings after helper calls, faults in
arena going to a landing pad), and bpf_throw() is built on them after
commit 0af9879da4c0 ("bpf: Remove the stack walk of bpf_throw()").
I will post the LoongArch support for those on top of this once the
trees converge.

The patch also applies on top of the v4 series "LoongArch: BPF: Add
private stack, exceptions, large stack and arena support":
https://lore.kernel.org/loongarch/20261201095106.468000-1-dongtai.guo@linux.dev/

 arch/loongarch/net/bpf_jit.c | 98 ++++++++++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 906f34f420f1..331c24cf050f 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -4,6 +4,7 @@
  *
  * Copyright (C) 2022 Loongson Technology Corporation Limited
  */
+#include <linux/extable.h>
 #include <linux/memory.h>
 #include <asm/asm-offsets.h>
 #include "bpf_jit.h"
@@ -270,6 +271,11 @@ bool bpf_jit_supports_far_kfunc_call(void)
 	return true;
 }
 
+bool bpf_jit_supports_unwind(void)
+{
+	return true;
+}
+
 static int emit_bpf_tail_call(struct jit_ctx *ctx, int insn)
 {
 	int off, jmp_offset;
@@ -683,6 +689,85 @@ static int add_exception_handler(const struct bpf_insn *insn,
 	return 0;
 }
 
+/*
+ * There is no branch for unwind_goto, only an extable entry
+ *   { .insn = ret_addr - 1, .fixup = pad - ret_addr }
+ * where ret_addr is the return address of the call in front of it, and
+ * unwind_exit returns to ret_addr + fixup.
+ * ret_addr - 1, because what follows the call can have an entry of its own.
+ * No instruction starts there, so a fault cannot hit the entry.
+ * The call of a subprog is in front of unwind_goto, and nothing follows its
+ * jirl: r0 is a5 in the subprog too, and its epilogue leaves a5 as it is.
+ */
+static int add_unwind_exentry(struct jit_ctx *ctx, int pad)
+{
+	int ret_addr = ctx->idx;
+	struct exception_table_entry *ex;
+	off_t ins_offset;
+
+	if (!ctx->image || !ctx->ro_image)
+		return 0;
+
+	if (!ctx->prog->aux->extable ||
+	    WARN_ON_ONCE(ctx->num_exentries >= ctx->prog->aux->num_exentries))
+		return -EINVAL;
+
+	ex = &ctx->prog->aux->extable[ctx->num_exentries];
+	ins_offset = (long)&ctx->ro_image[ret_addr] - 1 - (long)&ex->insn;
+	if (WARN_ON_ONCE(ins_offset >= 0 || ins_offset < INT_MIN))
+		return -ERANGE;
+
+	/* Switch ex to rw buffer for writing */
+	ex = (void *)ctx->image + ((void *)ex - (void *)ctx->ro_image);
+	ex->insn = ins_offset;
+	ex->fixup = (ctx->offset[pad] - ret_addr) * LOONGARCH_INSN_SIZE;
+	ex->type = EX_TYPE_BPF;
+
+	ctx->num_exentries++;
+
+	return 0;
+}
+
+static u64 bpf_unwind_target(u64 ret_addr)
+{
+	const struct exception_table_entry *e = search_bpf_extables(ret_addr - 1);
+
+	/*
+	 * The verifier made sure that unwind_goto follows a call in a prog. When
+	 * the kernel called an async callback, it's exit.
+	 */
+	return e ? ret_addr + e->fixup : ret_addr;
+}
+
+/*
+ * unwind_exit: return to the pad. The return address is in the ra slot of
+ * the frame at fp - 8. Replace it with what bpf_unwind_target() returns, and
+ * the epilogue returns to the pad. r0 and r2 are returned, so a5 and a1 are
+ * saved around the call.
+ */
+static int emit_unwind_exit(struct jit_ctx *ctx, bool is_last)
+{
+	const u8 r0 = regmap[BPF_REG_0];
+	const u8 r2 = regmap[BPF_REG_2];
+
+	emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP, -16);
+	emit_insn(ctx, std, r0, LOONGARCH_GPR_SP, 0);
+	emit_insn(ctx, std, r2, LOONGARCH_GPR_SP, 8);
+	emit_insn(ctx, ldd, LOONGARCH_GPR_A0, LOONGARCH_GPR_FP, -8);
+	move_addr(ctx, LOONGARCH_GPR_T1, (u64)bpf_unwind_target);
+	emit_insn(ctx, jirl, LOONGARCH_GPR_RA, LOONGARCH_GPR_T1, 0);
+	emit_insn(ctx, std, LOONGARCH_GPR_A0, LOONGARCH_GPR_FP, -8);
+	emit_insn(ctx, ldd, r0, LOONGARCH_GPR_SP, 0);
+	emit_insn(ctx, ldd, r2, LOONGARCH_GPR_SP, 8);
+	emit_insn(ctx, addid, LOONGARCH_GPR_SP, LOONGARCH_GPR_SP, 16);
+
+	/* The epilogue follows the last insn */
+	if (is_last)
+		return 0;
+
+	return emit_uncond_jmp(ctx, epilogue_offset(ctx));
+}
+
 static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool extra_pass)
 {
 	u8 tm = -1;
@@ -1257,8 +1342,21 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 			return -EINVAL;
 		break;
 
+	/* unwind_goto, the verifier expanded may_goto */
+	case BPF_JMP | BPF_JCOND:
+		ret = add_unwind_exentry(ctx, i + 1 + off);
+		if (ret)
+			return ret;
+		break;
+
 	/* function return */
 	case BPF_JMP | BPF_EXIT:
+		if (bpf_is_unwind_exit(insn) && bpf_prog_can_unwind(ctx->prog)) {
+			if (emit_unwind_exit(ctx, i == ctx->prog->len - 1) < 0)
+				goto toofar;
+			break;
+		}
+
 		if (i == ctx->prog->len - 1)
 			break;
 

base-commit: 79ec987b8ef1316970d9d9938b35beaf6f4e1cd8
-- 
2.53.0

