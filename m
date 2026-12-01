Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100164;
	b=Edx3LQu/gWVOFgGrJCcKRjR5eSoKlB3DRkChMbPQ5EJCdRQxNswY/6ElCEASBpd/xyqr
	 l0SGFqwjHkCQ4A4fO/u0DtB7gPaboFcYZ5yqnSTKpkLy2QZF7Kpl4nHybAod3Sd4IImbz
	 CI2Fw3kwA0EnHC8/bFUFwGXCtWy+e3pjYCTx7Gvdh3YS/H3PuEjt9CYLvMxjY3SKOudXI
	 Pd9A/yEIj6gvxFR27r4BGz3Guk0RKgkeuZL26G8Vj3lrCyfneLncqSGeq8py/cDPKA1z5
	 5kIbiFj0gfxpOhZHyW0OtPB5PUcfVoofYCTaYMEYB3yU/HZvw1yJy+JvMtbf5roXVyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=JxFwhl9FYClPqcj+bXl32UnmU8brsB4LCga6nbpXMBo=;
	b=GZVm9JxPz8cVAuuGnK9n/lhSJfbFSXOC0biQulOdlH8USgM5RhQSD4p/QCOQ4Ck+QPbE
	 jbhQol+nw49ouSDCGJEH1JUx8SVbL4mce3hat1deEUZPXBfZR9rOsMNk8ZTFGQN/NYF8l
	 gySSEcFfke8xaPW/zwLZjk3j4gp+Ko0RTfuv4Ur1jomlhEonEhnRjQBcDPe7G7WFKdzxS
	 tAK0d/IQ8y9bfOzYpF8Eip4+d1VpoPV6mqKJSqHHGcIwLvNV0bpYV4AfDDJADbUVfIRWK
	 C9hkyLDa8fa054XaqKCZ6ggn8xjUfDcHckJhIztkAAFr33NOX1rLp2yOez3RffXfs8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiFmW3QI;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69DA606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiFmW3QI
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-8629ff88e68so4122290a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100163; x=1796704963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JxFwhl9FYClPqcj+bXl32UnmU8brsB4LCga6nbpXMBo=;
        b=XiFmW3QIxuaNj3qcSBWpdvidntBef2l1nnyoExjcoXEshlRO3rd55sC+KNg5uRLw+d
         zH976XfwaiinrBvdzckue7KJEIyPcCII2L5IWIT/AAQgheDBrEzoM9LW+PsWJJwkaqry
         C/0aT/29Utw0uK3A8P4DjcZ/o1zc/Niyi0bIddtEIxV17X+VgR+B0F79dvGFQjwpnoun
         vt7wxqhKwPpeT0ZYtnUH7NCLejLGT8fe0Vvm0O4u9s/J3hbZxP844cyGhbDk0ShyhfaJ
         g6Xx+zR5XS3UYfkMd7ZJXrRkcOol/SqSR95ozjOh3tgDFH4Jny/j8kpd6BcQgpzhYjOz
         DT+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100163; x=1796704963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JxFwhl9FYClPqcj+bXl32UnmU8brsB4LCga6nbpXMBo=;
        b=MBtRkYSRhSTKuhbwzC0prUtT7SqVPtXZDGOF7gwhA3HSW53vRhHIQsAh4HSknH9pyh
         ShdOaEMunuZydzHMQ0mb3NqPhmnnXwGbdGA4dlb3/pdBGy/HPiK/MAJ8Ol2iQPhK/ylA
         x3AnwCxbGek11CRBzoSNFcGkw0OSlcUDE2HAguQKCwOMDMQ1RzQjJWSI50GMuzqxjc+a
         WvbRPGJ9aqkYdcIpalyUfcBbEkevgDPE/nH0F0DY7j+sLQghShyOIlTya6RfTEAjp5/d
         yZMRRCMT8ZpB2OydLxqEZb4PN+Vi0ervgnlIaZDGb/eNvwFrHkCoz51WWlrcp3VQCwuE
         F+9w==
X-Gm-Message-State: APuU4Z/XZ+smTraUtZGJdO0ySyx/atMgTPOTpwarNR41+kpa3Z5+IRfD
	ZGpG2bTuc4sbFHskvppRX3tC3qunVwVFSax2n9nZFushXJWh3XOA5R0qfxN/6GSYCXw=
X-Gm-Gg: AZFdTZdAMWuSg36DtogL2mTeXviU4xvnJxb3/5N5yLMMwZz3jET+t/pq39kqwkZpC5r
	00EExWhUq8auYBNc4AUv4iZOEKOktsEVytE51iqIAqrH0++WMvIRGFv+WGmLqrAvrBNxcgVGBPI
	DlftqecMn7x+HmzEkkUtqpPKVDhdfp+AfXOCvSAtaC497GaPqsASD8OkJS/wdUpyoFXL/O3Oh/+
	6vHkRJOf52/6N44UAWhy7T53viT8Zqlp4SuVFrDiQikoRdZaICZUat8B3YKR0ujdoS3sNf7LVtt
	HNhGceKdZS48x+rThMrsropRfHAKBNgwNHuqIiGxW4J3caEV+Lo8mTR2ciC6Bok6XsDR3JmSxMd
	0SDJdw5UoBsFQEKejqM6WYWGBqNvJHKhEaUrWsN/xfh7pPEKBx3soxARheT+OFDdB2UcTOfA+jP
	3si78lBAPUHXusdQDI0Bo0LoMbphTFnV+JPzSh4ErH+E7LGPgiS+r44guMGXMjYVrtIiyLe3lfZ
	ChUOYqxUzw+9nS1kkUtCH/PHMuRHtFYpKzYnksEimEZhns876q+jhg0oh1228PErChG9/yzwlU9
	3q3N8X6N1hg9b8gMr4DHXa8lCHJKgG6j8TnrLuCk3mCrNEtCuVYSlB402k6anXmecbq+Lf3QURH
	I4NRUu7S49CfpUpmnarN+aV07wDRCx5skhEhOGA==
X-Received: by 2002:a05:6830:438c:b0:81f:b957:abba with SMTP id 46e09a7af769-863159cdd17mr45267622a34.23.1796100162780;
        Mon, 30 Nov 2026 20:42:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:53::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690fd36sm25931580a34.20.2026.11.30.20.42.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:42 -0800 (PST)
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
Subject: [PATCH bpf-next v1 52/73] bpf: Add cancel_goto and cancel_exit, which only the verifier emits
Date: Tue,  1 Dec 2026 05:39:19 +0100
Message-ID: <a4248a12ea719ecec9a0ef1c59d33bb20808ff47.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=14845; h=from:subject:message-id; bh=MxP/VmYkp94VDpvn+5qLqmUhAfB7gTDWRH8LXatld5A=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb6FytYqx3qs36w78uPWo4dyyns+yP+0Wx0ix75jqwrhi kqRDRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACYy8y8jw7wIBQ4vqePa877I+//Q+h iaP+vuDM3e8y7Gts4CW5RneDMyPOdc9oWPLexPbdaEhecb5vznrX6wQY0xve7nQV+Vj6m72QA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The landing pads of the verifier leave a function with unwind_exit, the
insn that a program uses for its own unwinding in C++ or Rust. So when the
kernel cancels a program inside a callee, the caller sees an ordinary
unwind. If the caller has an unwind_goto of its own after the call, the
cancellation lands in the program's landing pad, which is code like any
other and can continue running:

	call spins
	unwind_goto +1
	exit
	r0 = 42         <- the program's landing pad
	exit

The loop in spins() runs out of time, the kernel cancels the program in
spins(), and the program returns 42. A cancelled program must not be able
to continue, whether it ran out of time or stack, faulted in arena or
called bpf_throw().

A call can now end in three ways: the callee returns, unwinds, or is
cancelled, and the caller has to tell the last two apart. unwind_goto and
unwind_exit tell a return from an unwind by where the callee returns to,
without a register. Do the same for a cancellation, with a second pair of
insns:

  cancel_exit   BPF_JMP | BPF_EXIT with BPF_CANCEL_EXIT in src_reg. Leaves
                a frame like unwind_exit, but returns to the cancel_goto
                after the call, never to an unwind_goto.
  cancel_goto   BPF_JMP32 | BPF_JCOND with BPF_CANCEL_GOTO in src_reg, the
                offset in imm. Follows a call, or the unwind_goto of a
                call, and jumps to the landing pad of the caller.

	call spins
	unwind_goto +2          <- spins() left with unwind_exit
	cancel_goto pad         <- spins() left with cancel_exit

Like unwind_goto, cancel_goto is not a jump that is taken. A JIT turns it
into an exception table entry for the call, so neither insn costs anything
when the callee returns.

A flag in a register, set before unwind_exit and tested after the call,
does not work in place of the two insns. It is lost in a helper that
calls a callback: bpf_loop() is a C frame between the callback and its
caller, and what it leaves in a register is up to the compiler. It would
also be a second insn that every later rewrite of an exit has to keep
before it, where cancel_exit carries the meaning itself.

The passes that run after the main pass treat a cancel_goto like an
unwind_goto, through bpf_is_pad_goto(): the hard wiring of dead branches
keeps one whose target is alive, the zero extension of what a call
returns goes after it, and it is counted for the exception table.
bpf_check_unwind_gotos() reports a cancel_goto that follows neither a
call nor the unwind_goto of a call as a verifier bug, and also a
cancel_exit in the main program, which the kernel calls.

bpf_cancel_target() is for cancel_exit what bpf_unwind_target() is for
unwind_exit. Add the weak default, which returns the address unchanged. A
JIT that supports the two insns overrides it.

A program cannot contain either insn: both values of src_reg are above
what the uapi defines, and check_jmp_fields() rejects them. Nothing emits
them yet.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/filter.h | 37 +++++++++++++++++++++++++++++++--
 kernel/bpf/core.c      |  9 +++++++++
 kernel/bpf/disasm.c    |  9 ++++++++-
 kernel/bpf/fixups.c    | 46 ++++++++++++++++++++++++++++++++----------
 kernel/bpf/verifier.c  |  2 ++
 5 files changed, 89 insertions(+), 14 deletions(-)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index 05a0bf8689a4..74e61ef02285 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -295,7 +295,23 @@ static inline bool insn_is_mov_percpu_addr(const struct bpf_insn *insn)
 		.off   = 0,					\
 		.imm   = 1 })
 
-/* gotol, and unwind_goto that the verifier adds, have 32 bits for the offset */
+/*
+ * The two insns of a cancellation. Only the verifier emits them, see kernel/bpf/pads.c. A program
+ * that has one is rejected, see check_jmp_fields().
+ *
+ * cancel_exit: BPF_JMP | BPF_EXIT with BPF_CANCEL_EXIT in src_reg. It leaves a frame like
+ * unwind_exit, but returns to the cancel_goto after the call and never to an unwind_goto, so that
+ * no landing pad of the program can catch a cancellation.
+ * cancel_goto: BPF_JMP32 | BPF_JCOND with BPF_CANCEL_GOTO in src_reg, the offset in imm. It
+ * follows a call, or the unwind_goto of a call.
+ */
+#define BPF_CANCEL_GOTO	2
+#define BPF_CANCEL_EXIT	2
+
+static_assert(BPF_CANCEL_GOTO > BPF_UNWIND_GOTO);
+static_assert(BPF_CANCEL_EXIT > BPF_UNWIND_EXIT);
+
+/* gotol, cancel_goto and an unwind_goto that the verifier adds have a 32 bit offset, in imm */
 static inline bool bpf_jmp_offset_is_imm(const struct bpf_insn *insn)
 {
 	return insn->code == (BPF_JMP32 | BPF_JA) || insn->code == (BPF_JMP32 | BPF_JCOND);
@@ -317,7 +333,23 @@ static inline bool bpf_is_unwind_exit(const struct bpf_insn *insn)
 	return insn->code == (BPF_JMP | BPF_EXIT) && insn->src_reg == BPF_UNWIND_EXIT;
 }
 
-/* The caller of the main prog doesn't tell unwind_exit from exit */
+static inline bool bpf_is_cancel_goto(const struct bpf_insn *insn)
+{
+	return insn->code == (BPF_JMP32 | BPF_JCOND) && insn->src_reg == BPF_CANCEL_GOTO;
+}
+
+static inline bool bpf_is_cancel_exit(const struct bpf_insn *insn)
+{
+	return insn->code == (BPF_JMP | BPF_EXIT) && insn->src_reg == BPF_CANCEL_EXIT;
+}
+
+/* unwind_goto or cancel_goto: no code, an exception table entry for the insn before it */
+static inline bool bpf_is_pad_goto(const struct bpf_insn *insn)
+{
+	return bpf_is_unwind_goto(insn) || bpf_is_cancel_goto(insn);
+}
+
+/* The caller of the main prog cannot tell unwind_exit or cancel_exit from exit */
 static inline bool bpf_prog_can_unwind(const struct bpf_prog *prog)
 {
 	return bpf_is_subprog(prog);
@@ -1406,6 +1438,7 @@ bool bpf_jit_supports_kfunc_ret_reg_pair(void);
 bool bpf_jit_supports_unwind(void);
 bool bpf_jit_supports_hmul(void);
 u64 bpf_unwind_target(u64 ret_addr);
+u64 bpf_cancel_target(u64 ret_addr);
 u64 bpf_fault_unwind_target(u64 end);
 bool bpf_jit_supports_stack_args(void);
 bool bpf_jit_supports_arena_args(void);
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 52fbca734d13..25fd3213d000 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -3863,6 +3863,15 @@ u64 __weak bpf_unwind_target(u64 ret_addr)
 	return ret_addr;
 }
 
+/*
+ * The same for cancel_exit and the cancel_goto after the call. Without a JIT that overrides this
+ * the verifier emits no cancel_exit.
+ */
+u64 __weak bpf_cancel_target(u64 ret_addr)
+{
+	return ret_addr;
+}
+
 /*
  * Where the program continues after a fault in an access to arena whose native code ends at @end:
  * at the target of the unwind_goto after the access, or at @end, which skips the access. A JIT
diff --git a/kernel/bpf/disasm.c b/kernel/bpf/disasm.c
index 43aa0656a588..8426c6c04610 100644
--- a/kernel/bpf/disasm.c
+++ b/kernel/bpf/disasm.c
@@ -10,6 +10,8 @@
 /* Only defined by the non-UAPI linux/filter.h, which this file cannot use. */
 #define BPF_PROBE_ATOMIC 0xe0
 #define BPF_ATOMIC_LOCAL 0x1000
+#define BPF_CANCEL_GOTO 2
+#define BPF_CANCEL_EXIT 2
 
 #define __BPF_FUNC_STR_FN(x) [BPF_FUNC_ ## x] = __stringify(bpf_ ## x)
 static const char * const func_id_str[] = {
@@ -408,12 +410,17 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 			   insn->src_reg == BPF_UNWIND_GOTO) {
 			verbose(cbs->private_data, "(%02x) unwind_goto pc%+d",
 				insn->code, insn->imm);
+		} else if (insn->code == (BPF_JMP32 | BPF_JCOND) &&
+			   insn->src_reg == BPF_CANCEL_GOTO) {
+			verbose(cbs->private_data, "(%02x) cancel_goto pc%+d",
+				insn->code, insn->imm);
 		} else if (insn->code == (BPF_JMP32 | BPF_JA)) {
 			verbose(cbs->private_data, "(%02x) gotol pc%+d",
 				insn->code, insn->imm);
 		} else if (insn->code == (BPF_JMP | BPF_EXIT)) {
 			verbose(cbs->private_data, "(%02x) %s", insn->code,
-				insn->src_reg == BPF_UNWIND_EXIT ? "unwind_exit" : "exit");
+				insn->src_reg == BPF_UNWIND_EXIT ? "unwind_exit" :
+				insn->src_reg == BPF_CANCEL_EXIT ? "cancel_exit" : "exit");
 		} else if (BPF_SRC(insn->code) == BPF_X) {
 			verbose(cbs->private_data,
 				"(%02x) if %c%d %s %c%d goto pc%+d",
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index f36e99814ab0..1ce65bc8ca46 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -1193,10 +1193,11 @@ void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
 	int i;
 
 	for (i = 0; i < insn_cnt; i++, insn++) {
-		unwinds = bpf_is_unwind_goto(insn) && aux_data[i + 1 + bpf_jmp_offset(insn)].seen;
+		unwinds = bpf_is_pad_goto(insn) && aux_data[i + 1 + bpf_jmp_offset(insn)].seen;
 		calls = (bpf_pseudo_call(insn) || bpf_is_callx(insn)) && aux_data[i].seen;
 		/*
-		 * The callee never exits. Its unwind_exit needs unwind_goto all the same.
+		 * The callee never exits. Its unwind_exit needs unwind_goto all the same, and
+		 * its cancel_exit needs cancel_goto.
 		 * The cpu predicts that it returns to what follows, or speculates to an exit.
 		 * Don't let the removal of dead code put something else there.
 		 */
@@ -1208,9 +1209,10 @@ void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
 		if (unwinds || !aux_data[i].seen || !bpf_insn_is_cond_jump(insn->code))
 			continue;
 
+		/* the 32 bit form of unwind_goto has its offset in imm */
 		if (!aux_data[i + 1].seen)
 			ja.off = insn->off;
-		else if (!aux_data[i + 1 + insn->off].seen)
+		else if (!aux_data[i + 1 + bpf_jmp_offset(insn)].seen)
 			ja.off = 0;
 		else
 			continue;
@@ -1558,7 +1560,7 @@ int bpf_opt_subreg_zext_lo32_rnd_hi32(struct bpf_verifier_env *env,
 	struct bpf_insn *zext_patch = env->insn_buf;
 	struct bpf_insn *rnd_hi32_patch = &env->insn_buf[2];
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
-	int i, err, patch_len, len = env->prog->len;
+	int i, err, patch_len, gotos, len = env->prog->len;
 	struct bpf_insn *insns = env->prog->insnsi;
 	bool rnd_hi32;
 
@@ -1634,11 +1636,14 @@ int bpf_opt_subreg_zext_lo32_rnd_hi32(struct bpf_verifier_env *env,
 		patch_len = 2;
 apply_patch_buffer:
 		/*
-		 * Nothing stands between an insn and its unwind_goto. On the way to the
-		 * landing pad the insn has not written the register.
+		 * Nothing may stand between an insn and its unwind_goto or cancel_goto, so the
+		 * zero extension goes after them. The landing pad does not need it: on that path
+		 * the insn has not written the register.
 		 */
-		if (bpf_is_unwind_goto(&insns[i + 1])) {
-			err = bpf_patch_list_insert(env, i + 2, patch + 1, patch_len - 1);
+		gotos = bpf_is_pad_goto(&insns[i + 1]);
+		gotos += gotos && bpf_is_pad_goto(&insns[i + 2]);
+		if (gotos) {
+			err = bpf_patch_list_insert(env, i + 1 + gotos, patch + 1, patch_len - 1);
 			if (err)
 				return err;
 			continue;
@@ -1813,7 +1818,7 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			insn->code = BPF_STX | BPF_PROBE_ATOMIC | BPF_SIZE(insn->code);
 			env->prog->aux->num_exentries++;
 			continue;
-		} else if (bpf_is_unwind_goto(insn)) {
+		} else if (bpf_is_pad_goto(insn)) {
 			/* jit_subprogs() counts them too, but only for a prog with subprogs */
 			env->prog->aux->num_exentries++;
 			continue;
@@ -2203,7 +2208,7 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 			if (BPF_CLASS(insn->code) == BPF_STX &&
 			     BPF_MODE(insn->code) == BPF_PROBE_ATOMIC)
 				num_exentries++;
-			if (bpf_is_unwind_goto(insn))
+			if (bpf_is_pad_goto(insn))
 				num_exentries++;
 		}
 		func[i]->aux->num_exentries = num_exentries;
@@ -2398,10 +2403,16 @@ static bool is_arena_access(const struct bpf_insn *insn)
 	return class == BPF_STX && (mode == BPF_PROBE_MEM32 || mode == BPF_PROBE_ATOMIC);
 }
 
+/* Is @insn a call of any kind? Its callee returns to the insn after it. */
+static bool is_call(const struct bpf_insn *insn)
+{
+	return insn->code == (BPF_JMP | BPF_CALL) || bpf_is_callx(insn);
+}
+
 /* A call or an access to arena: the exception table can have an entry for the end of the insn */
 static bool can_have_unwind_goto(const struct bpf_insn *insn)
 {
-	return insn->code == (BPF_JMP | BPF_CALL) || bpf_is_callx(insn) || is_arena_access(insn);
+	return is_call(insn) || is_arena_access(insn);
 }
 
 /*
@@ -2414,6 +2425,9 @@ static bool can_have_unwind_goto(const struct bpf_insn *insn)
  * front, and such an insn that the verifier gave unwind_goto still has it behind. An insn that a
  * pass has replaced by other code is no site any more: the inlined bpf_loop() has unwind_goto of
  * its own, see inline_bpf_loop().
+ * cancel_goto is the same for cancel_exit. It stands behind a call, or behind unwind_goto of a
+ * call. Not behind an access to arena: the handler of a fault looks for unwind_goto there.
+ * cancel_exit is in no frame that the kernel calls: the main program leaves with exit.
  */
 int bpf_check_unwind_gotos(struct bpf_verifier_env *env)
 {
@@ -2426,6 +2440,16 @@ int bpf_check_unwind_gotos(struct bpf_verifier_env *env)
 				    "unwind_goto at insn %d follows no call and no access to arena",
 				    i))
 			return -EFAULT;
+		if (bpf_is_cancel_goto(insn) &&
+		    verifier_bug_if(!i || !(is_call(insn - 1) ||
+					    (i > 1 && bpf_is_unwind_goto(insn - 1) &&
+					     is_call(insn - 2))), env,
+				    "cancel_goto at insn %d follows no call", i))
+			return -EFAULT;
+		if (bpf_is_cancel_exit(insn) &&
+		    verifier_bug_if(i < env->subprog_info[1].start, env,
+				    "cancel_exit at insn %d of the main program", i))
+			return -EFAULT;
 		if (env->insn_aux_data[i].unwind_goto_follows && can_have_unwind_goto(insn) &&
 		    verifier_bug_if(i + 1 == len || !bpf_is_unwind_goto(insn + 1), env,
 				    "insn %d has lost its unwind_goto", i))
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 7036baf1efe7..ed73f660d5ce 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -23652,6 +23652,7 @@ static int check_jmp_fields(struct bpf_verifier_env *env, struct bpf_insn *insn)
 		}
 		return 0;
 	case BPF_EXIT:
+		/* Only the verifier emits cancel_exit, see BPF_CANCEL_EXIT. */
 		if (BPF_SRC(insn->code) != BPF_K || insn->imm != 0 ||
 		    insn->src_reg > BPF_UNWIND_EXIT || insn->dst_reg != BPF_REG_0 ||
 		    class == BPF_JMP32) {
@@ -23660,6 +23661,7 @@ static int check_jmp_fields(struct bpf_verifier_env *env, struct bpf_insn *insn)
 		}
 		return 0;
 	case BPF_JCOND:
+		/* The same for cancel_goto and for the form of unwind_goto with a 32 bit offset. */
 		if (insn->code != (BPF_JMP | BPF_JCOND) || insn->src_reg > BPF_UNWIND_GOTO ||
 		    insn->dst_reg || insn->imm) {
 			verbose(env, "invalid may_goto imm %d\n", insn->imm);
-- 
2.53.1-Meta

