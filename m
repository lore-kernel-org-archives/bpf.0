Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612716;
	b=iwZ7vMY4cpqzYqWXEBFCnKN2+12FBR8jKT3yT1w/hy+fvdz6k0jo6PLJLE2DZjCciFUn
	 FRHRICHuu+lotH4YVO4pz/Kf1dHMEYuI3juw37gv70KeewLA7s1FgPynEPLRWFSwsJtSQ
	 Pf7AYrCpn+Ez87OKHqrZ+gdF3U43TKnM5phjjEv+bZg66cMgcUeVPm8fSLzpRE75Oedqm
	 aWZ8IHKrhrKytcr0+Vt+ITiDUBKkjb86WqTke9LxrLvSjUM7KLVY9+k2iDQdKtnTz6OBd
	 geHuJh1AQ4LWE7EvSbQ5ZA9JeFph8OWISGo2YCVkYehjwbkVN72ufmxG/xyJGbsYlqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NU5KwcrZfKN7QzoMRGmgS1Prb8AEUIunxCSHVhLMdL4=;
	b=PihR23uTBfVyDb4OcnM4D5eIqDLiyDzqX/rYWVulX2cjAqTxx33caSvCmctghBdAsPJI
	 FwkRxbflEvCTASogYm6X3Qld8G1VfwfXBoF+Nr8hxEn9CbiNOC2Gw6GgdGRAu19e9/46e
	 fOS/xIV1Y8M/eEjHj7cO4Mbrj4HQ+Fhqc1EkjT+UBXNSjct7x5hYdixrq6+SgnBcU4SaL
	 yDTpCcxeKYA+ExRL/LMr50zkUmlsGECmEjJDNd/U0UibDKCxfUlE/8yFCxLwJXoUoubm3
	 fVD8aF4yXH6/flffZtFMTy0tUz98bRDzcLHH1nnvfWTP78DGElaeIF1PS+IncgAfvwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=008AM0Vr;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D08606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=008AM0Vr
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so77599b3a.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 19:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612715; x=1797217515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NU5KwcrZfKN7QzoMRGmgS1Prb8AEUIunxCSHVhLMdL4=;
        b=008AM0VrU05SYrrhoJtzC5N2erRXyQ900qA8ebqKA1FUjYUebLRDTYwYqiRqFkAORx
         +JboBKZvqp6+8IUnzfcB+7wlAj4YKk6rTKq5b7ORMj12vkhcGPm2VjLSPHhrC4OhiZar
         emzMl1nVfXstG9w8DZT8NCliN9Nkc3Auk6OLW5h3UAt4yVS/9oDrhVftIC7ogeQXxKIp
         kevGZaTrseMgj5Z2qMMn1ldbycpOzfiMz7xPm4XK2tMSH4aDrqc6V73sM6zHXAaDisTo
         MOilHhQT6+dA11kT31dUIM7BHXxXoibnkcCAlZht/zJFZxEjeClCimScAIhISwDIC+YF
         sONQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612715; x=1797217515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NU5KwcrZfKN7QzoMRGmgS1Prb8AEUIunxCSHVhLMdL4=;
        b=I7sLC2CheSWy2nQXKk7ETVWns9hXbOHJPcb6EcLKA0P/nz4y59pQwI39al31OW+9bk
         nJhwbE3PQxMO/QI5ISVNx1Hwsvxo8Q9ByMnccKj+MWNVN/7D3lXTmSN5JKFqASFHDac+
         J0poecyro41sZBCumA/BBp2yfzHTfTv/hluESMm3qe+vWKSHbZ9qbFCbkwpoXuiFyNpw
         fw8bLYr54I6BoH2jt4o+z1b4rHTqaHFfhCaUOE2DGOhAJqyS6xFGiXNXcTr1unoDX01a
         V3yvbdcu/UFvVsbibmNXUKPaJdsSRxSjipuBiovpLP4ClVQgwDeKWJHwm/91t/ZikYK5
         ZPUw==
X-Gm-Message-State: APuU4Z+84VHKQpfHui2668vihLHQrF1pZaKiY/ydfPkLxlE1xmmFKa5o
	6N68E4RwmTx9KRTk+BTY7GhYSQ79JMi1QBH7o8mPKWw6mApYNLg4hzUMlpymHw==
X-Gm-Gg: AZFdTZcJXEGnfe/jYZArpDheg8K6CUtS8UqTkZfOBGgcj3otoFK9FHUqnXzyUpVmMa7
	6ue/fDj6wlJW7VQuFmWeuMV3QueRBS/PTw0xYR0ETmtAAQEi1ZgnTxvBUQPjpaJCbRz6MR0K318
	7uJ7mFKUoIk30lk3D0Mf4WlgxdP550Y5lnkfkR0dHQjD92OD1p2R0DdTro9KBZYhRLpr39n83iQ
	pmA0scLqUu2Vfe14GevFkfTXU3yk9dzl27HXfpjXlEZUvF7etbfimnE2W7Uwf1f214WcPjd1OEi
	nqBBJHC5G+g0vsQ3SgMODDyP0c11YugKF2eN7h5E4YkBcVA0fKEtGvdAR0s7hFq0l2td45yZK/F
	pUO7AM85gEmZe59pjdOITRQBB/11qrx/jDA2/oM5FlQnVp9uLNXlxXgeOYDYNQcsCW1Yeo+qSI2
	6s4nibexqjIzmQVL2O7lsI7Oz8YqgOwA4Erl55cwHb7ddIK8IT6bZZOs5vDMLB8yltCUUB9FnLY
	fISHDkQ+WqgOUp/C9dnfRjd3slUn2AWHBZDr0Dpdzu0rvUAs8tskZGyrv3G/zAgcALYcqsqrD/o
	O2BUPIHb1UtrmYA9Ix0GjPtIFmUYXyfCarr5lOWCdW83Jh3BP9fFbSKjQFvItrMgCMPP6o5YsFF
	Mr+P3/ASyywOj1tPvmSoVOYuEG1P1qoMHvp3aNY2kfOZ7AW4C1Dq9EWtihEfA1rcAuaFHd75T5g
	==
X-Received: by 2002:a05:6a00:4199:b0:87c:9094:b72d with SMTP id d2e1a72fcca58-8de2a69a4f2mr7897496b3a.6.1796612714772;
        Sun, 06 Dec 2026 19:05:14 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm4898140b3a.48.2026.12.06.19.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:14 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 3/7] bpf, x86: Turn calls in tail position into jumps
Date: Mon,  7 Dec 2026 03:04:50 +0000
Message-ID: <20261207030454.1522917-4-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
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

  static __noinline int foo(int x)
  {
          return bar(x + 1);
  }

foo() has nothing to do after bar() returns, but its frame stays on the
stack, and bar() returns through it. Do what compilers do and emit a
sibling call: run the epilogue of foo() and jump to bar(). Then bar()
returns to the caller of foo().

It's done when the frame of foo() is not needed by bar():

- foo() is direct_calls_only and cannot reach a tail call.
- foo() doesn't let the address of its stack escape.
- There are no stack arguments, no private stack, no stack in arena and
  no recursion check.
- bar() has no unwind_exit. It finds the landing pad by its return
  address, which would be the one of the caller of foo().
- bar() can be cancelled only if the landing pad of foo() is empty.
- The state of may_goto doesn't have to be reloaded after the call.

The main program keeps its calls, because streams look for its frame.
foo() is not in the stack trace of bar(), as in C.

A chain of calls on Icelake, in ns:

  calls    before   after
      8        15      11
     24        96      34
     40       224      56

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/x86/net/bpf_jit_comp.c | 55 +++++++++++++++++++++++++++++++++++++
 include/linux/filter.h      | 10 +++++++
 2 files changed, 65 insertions(+)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 4dfdde673e54..d990abbc77be 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -2690,6 +2690,37 @@ static int emit_may_goto_slowpath(u8 *code, u8 *ip, u8 *next_ip)
 	return prog - code;
 }
 
+/*
+ * Can a function that is called get the address of something in the frame?
+ * The check of a recursive subprog has r10 as an operand too, see emit_stack_check().
+ */
+static bool frame_escapes(const struct bpf_prog *prog)
+{
+	const struct bpf_insn *insn = prog->insnsi;
+	int i;
+
+	for (i = 0; i < prog->len; i++, insn++)
+		if (insn->src_reg == BPF_REG_FP && BPF_CLASS(insn->code) != BPF_LDX)
+			return true;
+	return false;
+}
+
+/* Is exit all that is left to do at insn @i? A call that doesn't return can be the last insn. */
+static bool leads_to_exit(const struct bpf_prog *prog, int i)
+{
+	const struct bpf_insn *insn = &prog->insnsi[i];
+
+	if (i == prog->len)
+		return false;
+	if (bpf_is_cancel_goto(insn) && bpf_pad_is_empty(insn))
+		insn++;
+	if (insn->code == (BPF_JMP | BPF_JA))
+		insn += insn->off + 1;
+	else if (insn->code == (BPF_JMP32 | BPF_JA))
+		insn += insn->imm + 1;
+	return insn->code == (BPF_JMP | BPF_EXIT) && !insn->src_reg;
+}
+
 /* R11 as a temporary. The JIT fails if insn_preserves_r11() is true for the insn. */
 #define AUX_REG ({ r11_used = true; X86_REG_R11; })
 
@@ -2729,6 +2760,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	int after_call_len = 0, after_call_cancel_len = 0;
 	/* the number of landings in this pass, and their size in bytes so far */
 	int nr_landings = 0, tail = 0;
+	bool sibling_calls;
 	int err;
 
 	stack_depth = bpf_prog->aux->stack_depth;
@@ -2851,6 +2883,10 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	if (r11_off && !bpf_prog->aux->may_goto_in_reg)
 		emit_stx(&prog, BPF_DW, BPF_REG_FP, X86_REG_R11, r11_off);
 
+	/* Only callee-saved regs are below the frame, and the callee needs nothing from it */
+	sibling_calls = bpf_prog->aux->direct_calls_only && !tail_call_reachable && !arena_sp &&
+			!priv_frame_ptr && !outgoing_rsp && !frame_escapes(bpf_prog);
+
 	ilen = prog - temp;
 	if (rw_image)
 		memcpy(rw_image + proglen, temp, ilen);
@@ -3675,6 +3711,25 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			if (err)
 				return err;
 			func = (u8 *)addr;
+			/* A mispredicted unwind_exit must not find the pad of our caller */
+			if (src_reg == BPF_PSEUDO_CALL && sibling_calls &&
+			    !env->subprog_info[imm32].can_unwind && leads_to_exit(bpf_prog, i) &&
+			    !call_needs_may_goto_fill(bpf_prog, insn)) {
+				u8 *start = prog;
+
+				/*
+				 * It returns to our caller. That is BPF code, rbp is its frame
+				 * at the jump: an unwinder misses nothing but its name.
+				 */
+				if (r11_off && !bpf_prog->aux->may_goto_in_reg)
+					emit_ldx(&prog, BPF_DW, X86_REG_R11, BPF_REG_FP, r11_off);
+				pop_callee_regs(&prog, callee_regs_used);
+				EMIT1(0xC9);         /* leave */
+				if (emit_jump(&prog, func, ip + (prog - start)))
+					return -EINVAL;
+				after_call_len = after_call_cancel_len = 0;
+				break;
+			}
 			if (src_reg == BPF_PSEUDO_CALL && tail_call_reachable) {
 				u8 *tcc_load = prog;
 
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 05ddcb0b9391..e7395cf00e6f 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -405,6 +405,16 @@ static inline bool bpf_is_pad_goto(const struct bpf_insn *insn)
 	return bpf_is_unwind_goto(insn) || bpf_is_cancel_goto(insn);
 }
 
+/* The pad of @cancel_goto releases nothing, so the callee can leave to the pad of our caller */
+static inline bool bpf_pad_is_empty(const struct bpf_insn *cancel_goto)
+{
+	const struct bpf_insn *insn = cancel_goto + 1 + cancel_goto->imm;
+
+	while (insn->code == (BPF_ALU64 | BPF_MOV | BPF_K))
+		insn++;
+	return bpf_is_cancel_exit(insn);
+}
+
 /* The caller of the main prog cannot tell unwind_exit or cancel_exit from exit */
 static inline bool bpf_prog_can_unwind(const struct bpf_prog *prog)
 {
