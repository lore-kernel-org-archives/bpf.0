Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100107;
	b=I0KdKoaw0W20xtX/wgYh6xwmxDrdU/9lb4JJllgjCX/a/TA4X8PaXqroqvszzhMaWqu+
	 9TlwQVUCPZQvaOnx/kuMPtqf/DXTF68hhghgj2yIsiUa2fDdzAjM8T7FRktskJQBL/Uzp
	 8VGETvsxzTI1p3XgVITo4FiHPPi99EyCZpWbPTh3h+zred8xT7RPX+YS4TtlVGDybbtz7
	 hK4kDXacSw0AMUOhrPJamtlRHwCSlRy+7vLctOylyvBDqqCk+fQgPlchb5Agq6UQei48G
	 hhfwuH3C1HSFFwtQCe2hOxxMgt1ExEFDRma28cZRdTI3mEyjrCxzcJ4FIIrbm/HY8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=lECDoMBdvHIc8vRM1mamEHKYGbSdDm/MOTmUmxhIGwQ=;
	b=LQCch69Ln+dYKIVbHpYyOuRq+YAlficimlSUHNN31/3qeOVwSWZh8mfH9pkv24XFhlmv
	 JciI4rDndklmTL8pxdR2zF7ybyVXPLTn2D3lONr17HoKQ1GVMTKl33zrSLnEUwMd/USuy
	 dYUq8dNrb8F25edxyPzvLwgvzgWv74XJQgXf9kMqT6pGhljDVwtE24c8ltXACsm/YD7Pq
	 jeeZsLcs7uxxGLC34XmUbdWZ6mwUyf8OQCF3mumIQOn6emXFyX5aICgYIwTZax/Ev2pjh
	 7r/vB2HMrqC80f4LN/QKHshiLRx4T/XDQ5C/j/FuAOJDrjQ2dh1Ior/gX110/VVOw5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2be3yWk;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572E8606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 572E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2be3yWk
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so7741204fac.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100106; x=1796704906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lECDoMBdvHIc8vRM1mamEHKYGbSdDm/MOTmUmxhIGwQ=;
        b=I2be3yWkzOi7KUlCiGSrQMmy94zu0nc6HULejTv2ImRlk2pcNMmzX1kQShIwzp/jRd
         kIM9JfCbPlNn58hwy4ODXLQ+wVOiXMtpBS6hSrCY3GjOgNJ+dJSkpGi3DLA6uKqR6bEy
         ZAYVh/7sQHln2DmR+BrrHApdaa6u55dOP2hWNN2n1VAEbNZKC3JgqgWweSLxJqEdOqcN
         vzp6+uY7fOhN/YL0bJ1kF9AUK/8NMk8DB0TbEeJbhZ3vlXYisrBmGsEakApXX+2msSBH
         z3DAyaZ96masuzLtM1TYiHUEW+hwNexX+DqBKcH+SPvhmZO8qj0eB7zsydGr9qOf8WU1
         Xu0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100106; x=1796704906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lECDoMBdvHIc8vRM1mamEHKYGbSdDm/MOTmUmxhIGwQ=;
        b=z2YGeXIQLncRNxT7q6kPFiu2Ufx0IwVkeasRZjGB6/FDeyJKz1Ja9IQjx/0aHlQAmI
         SQZS+oRWfI2AK0dzy9ImNO0YXAatVOlYoGb5cQAUjfnkcW0tRu+upbQm2hkFD0G+Iej3
         yS4f8EdVu+t7LQD4/4Gb13CHJuM7AfsUc5vQ7XY3HvNaJQ4FOpFk0WbpxuiIADk/JLQI
         3NiUiZEohI+mYTXz1EwDkwiGd7MbouJ937picfiG+PeF8g965ZssdlLibrMCcn5K/20m
         frPZ7Ejgf/RuH4169fF6xD2xbXIQldUca9gbab7tHV3CvJjERx/GZjM3X9VcMToBg26d
         r0Sw==
X-Gm-Message-State: APuU4Z/RsxEzH5EzfaM+KW1wdPbsqzBkYyS7izqg+rFl6z4ZklcyAEFp
	IpM9MHkQN475i308O0wOHXqHUoE97Fe5UHFlCSS/5ORWZuDYZYl6GHcUw8CD5aDccrY=
X-Gm-Gg: AZFdTZfw749kB81pxg+cw6Dyk2QC8incIhjdeY5vU6+Y0Jos3YNczli3H+wx5NHIJ7O
	Id/BFxTP1rqR+qdzNWTr9jn0mjuPdUbAYtsKO0k3mTPsCEbBhHIHTX3cCFDXl6fBc60n5Elp/1e
	U3IMiNDOJY3QhDTm8KKO31S5WxrGHtbTROiM74NKuGBPWRiPT69PjLo4yFxhdjXG7CHTp6depJ/
	HYWVOorve7DPQtNohCDapmdGGYL+sRkuEpLNl2gIdd5+VTM+LJzjla70ce4w5WDZidvheIgcUcl
	hmceMnV1N4GYWzp4HUxXZDaNrOvbqCed2Zba57rieNtmSkqoqGuAEf4EvHKblQResfYYFVbAMS+
	JHZYs8mo42DG3bRIpv4JpEPUrLeEsRe9r18qCwy8c8G/LkzXKJOQ1pV6HeJ7aF97/usBKWTFa4X
	sWbpMbjCETwYwWp/Ff7LL1CnhZH3Kk5YUJreHTCnb5y2L2G0Zw/yGHM885yuilV2CexmzMMcI07
	MwZWmiZmNYTuHt2XXNTv0YasjI1npggpZl/42nxUc9fL6rc+F34oFAwTvrNGRi2Bwwbmeyv2btV
	oQDYiKlc+U+Ie0F9EkRBXNgrMbdyksvK9cSgl9mM8Vg2+Qj6V+YfEFO+0xaXJe58h+py921nhRi
	GM35TpKx49RgDzxC3zbezIWgR3125RuLE3gn7
X-Received: by 2002:a05:6830:7194:b0:81e:bb4b:2324 with SMTP id 46e09a7af769-863159728f6mr38282134a34.26.1796100106340;
        Mon, 30 Nov 2026 20:41:46 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5e::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm9453080a34.24.2026.11.30.20.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:44 -0800 (PST)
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
Subject: [PATCH bpf-next v1 34/73] bpf, arm64: Go to the landing pad when an access to arena faults
Date: Tue,  1 Dec 2026 05:39:01 +0100
Message-ID: <c7f6421594920e787ff61de88091f86437e639e9.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4792; i=memxor@gmail.com; h=from:subject:message-id; bh=KAUojhzXCWYC3x6U+JbyIwkw1vgpKvC9Aduc+H9j1io=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb/5spfzPTdxb327u38YrliZQyrF8Yt49p7QVT+9dW14b Urm2o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABMxcWdkOG0Q/CD89/TgF4VZdfxlSu tSg+yu3BLbKuRR8OxKCc+lrYwMaya/mbHs2zVl6+0HcuoOfWdQUtm7aa3I64nJCtNrrD1fcAMA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently the arm64 fault handler skips an access to arena that faults,
whether unwind_goto follows the access or not. Do what the x86-64 JIT
does: unwind_goto after an access is an exception table entry and no code,
and ex_handler_bpf() looks for it at the last byte of the native code of
the access, E - 1:

      r1 = *(u64 *)(r7 + 8)    add x11, x28, #8
                               ldr x0, [x11, w20, uxtw]   <- S
      unwind_goto pad          no code                    <- E

    the table entry of unwind_goto    { E - 1, pad - E }

    with that entry     pc = pad            R0-R9 stay as they are
    without it          x0 = 0; pc = E      the access is skipped, as today

E is S + 4. In every form of an access the native insn that can fault is
the last one, and the insns before it write only temporaries. So the
landing pad gets R0-R9 and the stack as they were before the access. LL/SC
atomics are refused in arena.

The key is not where it is after a call. After a call it is the return
address of 'bl' minus one, and 'mov x8, x0' follows 'bl', so the key is
one insn back from the end of the code. After an access it is the last
byte of the code.

The arm64 bpf_fault_unwind_target() does not warn when it finds no entry:
that only means that no unwind_goto follows the access. The verifier adds
none yet, so no program changes.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index d1bf402bc42b..730f9d95bca1 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -1591,17 +1591,21 @@ bool ex_handler_bpf(const struct exception_table_entry *ex,
 	int arena_reg = FIELD_GET(BPF_FIXUP_ARENA_REG_MASK, ex->fixup);
 	bool is_arena = !!(ex->fixup & BPF_ARENA_ACCESS);
 	bool is_write = !!(ex->fixup & BPF_ARENA_WRITE);
+	unsigned long end = regs->pc + AARCH64_INSN_SIZE, pad = end;
 	unsigned long addr;
 
 	if (is_arena) {
 		addr = regs->regs[arena_reg] + off;
-		bpf_arena_fault(is_write, addr, regs->pc, regs->pc + AARCH64_INSN_SIZE);
+		pad = bpf_arena_fault(is_write, addr, regs->pc, end);
 	}
 
-	if (dst_reg != DONT_CLEAR)
+	/*
+	 * Without a landing pad, skip the faulting instruction. A landing pad
+	 * gets the registers as they were before the access.
+	 */
+	if (pad == end && dst_reg != DONT_CLEAR)
 		regs->regs[dst_reg] = 0;
-	/* Skip the faulting instruction */
-	regs->pc += AARCH64_INSN_SIZE;
+	regs->pc = pad;
 
 	return true;
 }
@@ -1708,10 +1712,14 @@ static bool unwind_goto_after_helper(const struct bpf_insn *insn)
 /*
  * There is no branch for unwind_goto, only an extable entry
  *   { .insn = ret_addr - 1, .fixup = target - ret_addr }
- * where ret_addr is the return address of the call in front of it, and target
- * the pad, or the way into it. unwind_exit adds .fixup to its LR.
+ * where ret_addr is the return address of the call in front of it. unwind_exit
+ * adds .fixup to its LR.
  * ret_addr - 1, because what follows the call can have an entry of its own.
  * No insn starts there, so a fault cannot hit the entry.
+ * target is the insn that unwind_goto goes to, or its landing after the call of
+ * a helper, see build_landings().
+ * After an access to arena, ret_addr is the end of the code of the access, and
+ * a fault in the access goes to the target, see bpf_fault_unwind_target().
  */
 static int add_unwind_exentry(struct jit_ctx *ctx, int ret_addr, int target)
 {
@@ -1810,6 +1818,18 @@ u64 bpf_unwind_target(u64 ret_addr)
 	return ret_addr;
 }
 
+/*
+ * Return where a program continues after a fault in an access to arena whose
+ * code ends at @end: at the target of the unwind_goto after the access, or at
+ * @end when none follows it. A missing entry is not a bug here.
+ */
+u64 bpf_fault_unwind_target(u64 end)
+{
+	const struct exception_table_entry *e = search_bpf_extables(end - 1);
+
+	return e ? end + e->fixup : end;
+}
+
 /* The offset that the epilogue adds to LR once it is authenticated */
 static long bpf_unwind_fixup(u64 lr)
 {
@@ -2471,6 +2491,9 @@ static int build_insn(const struct bpf_verifier_env *env, const struct bpf_insn
 		if (unwind_goto_after_helper(insn)) {
 			ctx->landing_ex[ctx->landing_idx++] = ctx->exentry_idx;
 			target = ret_addr;
+		} else if (BPF_CLASS(insn[-1].code) != BPF_JMP) {
+			/* After an access to arena. Its last insn is the one that can fault. */
+			ret_addr = ctx->idx;
 		}
 		ret = add_unwind_exentry(ctx, ret_addr, target);
 		if (ret)
-- 
2.53.1-Meta

