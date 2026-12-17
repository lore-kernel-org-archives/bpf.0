Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527218;
	b=dAzCCrT+XgYJAg4cDQ7cF2giKlASCqdX8YO9yB6bngSoV3PWwEoiil4A3LVGpUj8SMJr
	 9G4VhS9eKkUwOw/pCyN1kMDRER160ietQbBDitj1HwZ/503JvCNB513eKPZgzXTGHuu7v
	 QQT1k1E/ydpmh0J2f5Jc6pkOxoxCcuVYv2Yul/5bDOGhrKSACpDHwTj93wM/kOjzIynck
	 Y5dulQ4XFpBD2lsxCQySYfw1Vu2TxphFJUZiUpwACM35qsytuI85VeCDG1A5oYSmdlFJp
	 OQxA1W3JtYWdJhEfx9mhMS8KPJOPnKDYxCnNVGFeUH2xqgcVJE7A+uANsaQEn5IHtiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=KBEstQS7S+BiTvOCGOZtImN7hiQPzughiC/GAgKyRG0=;
	b=E5xMfQBSd1/Hl51SnhNFQw45CUvlrYqJll+PSTk2yzVOGN0Kd2CuokRyc0LOy3DjWwnl
	 DZN2W/wqtup9+SRGABG1WvoD2EaIg6SID2DCPGxGy/9X44L9qkwWB0IYXC9aDACOby3hm
	 BVXTOeA2+HqvlFtyPlYkF0Mwbsbyf7ffhT4pcnWDurCaV+OmpIlKzd47qStMUtlbyqJpE
	 oKFdFV/uSxCx6TjlL5y6x7ObhTJS4u2crlcY1jRff9BSCI6YyQdqTN/NoCjFEaVg5iiOb
	 6XhbukQIMl1IPDu7hCxzpc3Jfizf2+8bJlPqxd6gwzLN5grlOrKRRCjx2xbCIV2gjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nce2bfcU;
	arc=none smtp.remote-ip=74.125.230.192
Received: from mail-qk2-f0.google.com (mail-qk2-f0.google.com [74.125.230.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DC5606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58DC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nce2bfcU
Received: by mail-qk2-f0.google.com with SMTP id af79cd13be357-94b3dc2a05aso30273985a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527217; x=1798132017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBEstQS7S+BiTvOCGOZtImN7hiQPzughiC/GAgKyRG0=;
        b=Nce2bfcUKlUUq7+BWMUyXtvG4FIAJO6kFloL6GB7zM19uQxQ+3w6dyWBHCOyOGdKm/
         GrlvmMuEnO4B7DJKUd5TjCnaSxyO6HPepGxrqqfgFXirUzhG6y2CONtH+YLtMcHPImUm
         xVzL13/RcZJnofcv22bpxf2vrWRzifNR+OUaylviqnyp4U46JdNom34KslBzPQiZl/Z5
         67klWdX4RQZVOlwJU6bu+/rbiZmA67enWoHD7l2dT/EfaVZ2+rzNEJjQOWezTvyg8L+B
         JMKNbw0gQhNRnijyms8udIGLv1H5gsfVc33bvT3FpZsiUuOnVjmfDpBH146Q8RwMfnC6
         7BSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527217; x=1798132017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBEstQS7S+BiTvOCGOZtImN7hiQPzughiC/GAgKyRG0=;
        b=Xr0JpWLPUTjKky3/1OPsSuPHSJZyjmUDEeW6ogEEg5cqGh0F14phApsdZOWVnFXznT
         xufNbwGnkL9VCX5m5af52VHUKDTUQczPYMeyj3uXyUU5AULCjBWOF2bhdCLnAWB1J5wc
         5BlGRS2NXNJp4v5NoRSSNh4Tc7QU+0ffYk4IQVgpY0IGKJzs6fZ/VlFSY++zPgTBW/1f
         J6plC+4U/Rdt9CfdV6OhQPKwnAmmWEYXq3BqKe+uOvAeUwU52y7KhPQ7mvU3zWFz501r
         FBrroIAMWtH+HmSi238hqE7AwZbzRd9VgFlyidp9ejmaTRtiqM7kFCrFv40Gi2IWKO7c
         5GWg==
X-Gm-Message-State: AB4q+uGuBBwugJf23TOFIkhCfEwblyQue3Ot2h2QrQOxzcM4hi6zheSa
	AhD5/szxS6KBxzOe1mIOaSvraYOHF5kOUQflT/S/gzUZmi45kx8phoYCiqvBpyVHQhg=
X-Gm-Gg: AZFdTZc2NR1X0wrxq/3rz2d7nyCzBcz7vxwkFglmu6OctAjKdqON6Un1Ofg88LABZyx
	KqGvwEfMm4FcqriwLU2mEKNbPKZNmVfQRvp8bfKkWqFoAC1mC2l2/LT03xwAcyqU7KT34sHPAU7
	zZ5piM7MWYg1TPkYNqtIpbx9s7JrOr4YE7k3Hc1GCx2bTpchnPHS1Qk08v+H3by9sCO2q/ojhng
	PiYFekrK1KErvm78XGUPpYS+qREY7bT6McWBvwuvd7mWO5PQXdaXPApxiMLza90UsWXBjzg1nut
	/iTUn/gSXC/+Y2GunW2wVRrPCNogno65TNAS6++ToFvaTJrWGa0WHFW0s+tLx3TRXwEt+H/5opS
	oTxxuDctKFimBG0vex7Zu0LQDgOwIfaV3vsvA6UXKoTjS53zwNw32lyVPCLArTTgLa9SsiQHA0t
	EA5iwZpDkPnMnbE300sle4bmQOq1XFCxhe7AB01P4xPbAinqV2fZYdVGjpZtLeuAgQgTUsyVsKy
	+DhC7MQ1t74SXjMHqMT+CiE8AnkUivn0htf7yPYnbzIYCIMO/hHVXzp8LciV05DoDueUnSweSum
	x0jURKssGw11RF0UwCwWQfS6lKjWBP06umMVe+iIH+Ag2Db5kKm3HyFYp+zQw+6a4YWzKnn6fuq
	qZZcepjBfS7t84QbYJQ3yqYQzqy7OXJK9A0jjPoNgxYlwLdpgNjUag90WRDY=
X-Received: by 2002:a05:620a:294c:b0:93e:c12c:fbd0 with SMTP id af79cd13be357-94f12e8d0f6mr424793985a.76.1797527217109;
        Thu, 17 Dec 2026 09:06:57 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5d::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f98csm457492885a.3.2026.12.17.09.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:56 -0800 (PST)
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
Subject: [PATCH bpf-next v1 07/36] bpf, arm64: Return to the landing pad of a call that faulted in arena
Date: Thu, 17 Dec 2026 18:06:09 +0100
Message-ID: <8eadf527e098f0b2602291fca5fee9fa2fd9b84d.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12693; h=from:subject:message-id; bh=ioJ95Pn4Fr/dv2VjD7vMWXMcDJVaHTVvjwW1AjO4NVE=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTLU0SdZNuomxI85Zj5t/49aLJrJtBl9Wmje9azD8ulDy eUpHKQuDGBeDrJgiS8n/fUzGJyp/B9ou44aZw8oEMoSBi1MAJmJ3lZFh7VW2TSzpVcrHypbGHbQTyR Tb4q3KcWrHzw192a223H26DP80o2s55/5S+fnawDd+5azq694MzJceLjkqvmPdqhrb1OXcAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

When a kfunc faults on an unmapped page of the program's arena, the
arena page fault handler maps a scratch page and calls
bpf_arch_cancel_caller() so that the kfunc returns to the landing pad
of its call. arm64 does not implement the hook, so the program goes on
with whatever the kfunc read from the scratch page.

Implement the hook in the JIT. It looks up the ARENA_EXKEY entry of the
call, which gives the landing pad, and walks the stack with
arch_bpf_stack_walk(), which reports for each frame where it read the
pc from. The first frame after the fault whose pc is the return address
of the call gives the word to change. Its frame pointer must be the one
that the arena page fault handler found, so that the word belongs to
this call and not to another run of the same program deeper in the
stack. The word is one of:

 - x30 in the registers saved by the fault, while the kfunc has not
   saved it in its frame record, which a leaf function never does;
 - the return address in the frame record of the kfunc, signed with
   pointer authentication;
 - the saved address in the tracer entry of a function return tracer
   (the function graph tracer, fprobes, kretprobes) that put its
   trampoline in one of the places above. bpf_ret_addr_word() finds
   the entry by the frame pointer at the entry of the kfunc, which is
   the program's.

x30 and a tracer entry get the address of the landing pad unsigned. The
frame record needs it signed as paciasp signed the old address at the
entry of the kfunc, with SP as it was at the call. The JIT stores the
distance from the frame pointer of the program to that SP in the data
field of the ARENA_EXKEY entry, see call_sp_off(). The hook first signs
the old address with it, and leaves the call alone unless the result
matches the frame record.

With the shadow call stack, the epilogue of the kfunc returns to its
copy there, so the copy has to change too. Each function between the
fault and the kfunc that saved x30 in a frame record pushed one word,
and assembly functions push none, so the copy is among the last N words
below the x18 that the fault saved, N being the number of frames
walked. None of these functions returns to BPF code, so the first word
that holds the old address is the copy of the kfunc. gcc, and clang
from 21.1 on, push the signed address, and older clang the unsigned
one; the hook writes the new address in the form that the compiler of
the kernel uses.

The call is left alone, and the fault only reported, when:

 - the fault is in BPF code, which then made no call;
 - another exception or another BPF program comes between the fault
   and the call;
 - the walk moves to another stack than the one that the fault came in
   on, which is how a softirq that the kfunc runs with
   local_bh_enable() reaches the call, through call_on_irq_stack();
 - a tracer put its trampoline in place, but no tracer entry for the
   frame holds the address;
 - the frame record does not hold the expected signature, or the copy
   on the shadow call stack cannot be found or its form is not certain.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c | 204 +++++++++++++++++++++++++++++++++-
 1 file changed, 203 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index e82b433b8031..bb7bd1dda1d8 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -16,13 +16,16 @@
 #include <linux/filter.h>
 #include <linux/memory.h>
 #include <linux/printk.h>
+#include <linux/scs.h>
 #include <linux/slab.h>
+#include <linux/uaccess.h>
 
 #include <asm/asm-extable.h>
 #include <asm/byteorder.h>
 #include <asm/cpufeature.h>
 #include <asm/debug-monitors.h>
 #include <asm/insn.h>
+#include <asm/stacktrace.h>
 #include <asm/text-patching.h>
 
 #include "bpf_jit.h"
@@ -1170,6 +1173,20 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf, void *cfi_st
 	return 0;
 }
 
+/*
+ * How far A64_SP is below A64_FP in the body, where the calls are, see the
+ * stack layout in build_prologue(). In a short frame both point to the frame
+ * record.
+ */
+static int call_sp_off(const struct jit_ctx *ctx)
+{
+	if (ctx->short_frame)
+		return 0;
+	/* the tail call counter, the callee saved registers, the stack, the stack arguments */
+	return 16 + round_up(ctx->nr_used_callee_reg, 2) * 8 +
+	       (ctx->priv_sp_used ? 0 : ctx->stack_size) + ctx->stack_arg_size;
+}
+
 static int emit_bpf_tail_call(struct jit_ctx *ctx)
 {
 	/* bpf_tail_call(void *prog_ctx, struct bpf_array *array, u64 index) */
@@ -1991,7 +2008,9 @@ static bool goto_has_landing(const struct bpf_prog *prog, const struct bpf_insn
  *
  * The cancel_goto after a call with an arena pointer, BPF_CANCEL_GOTO_ARENA,
  * has its entry at ret_addr - 3, so that only bpf_arch_cancel_caller() finds
- * it.
+ * it. Its entry also holds in .data how far SP is below FP at the call, which
+ * the kernel needs to sign a new return address for the call, see
+ * bpf_arch_cancel_caller().
  */
 #define UNWIND_EXKEY	1
 #define CANCEL_EXKEY	2
@@ -2020,6 +2039,7 @@ static int add_unwind_exentry(struct jit_ctx *ctx, int ret_addr, int target, int
 	ex->insn = ins_offset;
 	ex->fixup = (target - ret_addr) * AARCH64_INSN_SIZE;
 	ex->type = EX_TYPE_BPF;
+	ex->data = key == ARENA_EXKEY ? call_sp_off(ctx) : 0;
 
 	ctx->exentry_idx++;
 	return 0;
@@ -2188,6 +2208,188 @@ static notrace long bpf_cancel_fixup(u64 lr)
 }
 NOKPROBE_SYMBOL(bpf_cancel_fixup);
 
+/*
+ * BPF code called a kernel function, and the exception that is being handled
+ * interrupted that function or a function it called. The return address of
+ * the call is in one of these places:
+ *
+ *  - in the frame record of the called function, signed.
+ *  - in x30, which the exception saved, while the called function has not
+ *    saved it in its frame record, which a leaf function never does.
+ *
+ * A tracer of the function may have put its trampoline there and saved the
+ * address in a tracer entry, see bpf_ret_addr_word(). arch_bpf_stack_walk()
+ * reports the frames from the exception outwards, each with where its pc was
+ * read from.
+ */
+struct arena_ret_walk {
+	u64 ret_addr;
+	struct pt_regs *regs;	/* registers saved by the exception */
+	int frames;		/* frames reported since the exception */
+	unsigned long *word;	/* word that @ret_addr was read from */
+	u64 fp;			/* frame pointer reported with @ret_addr */
+};
+
+static bool arena_ret_walk(void *cookie, u64 ip, u64 sp, u64 bp)
+{
+	struct arena_ret_walk *w = cookie;
+	unsigned long *word = (unsigned long *)(sp & ~1UL);
+
+	/* Skip the fault handler. BPF code that the fault interrupted made no call. */
+	if (!w->regs) {
+		if (!(sp & 1))
+			return true;
+		w->regs = container_of((u64 *)word, struct pt_regs, pc);
+		return !is_bpf_text_address(ip);
+	}
+	/*
+	 * Another exception came in between, or a change of stack without one:
+	 * softirqs that local_bh_enable() runs on the IRQ stack.
+	 */
+	if (!word || (sp & 1) ||
+	    on_task_stack(current, (unsigned long)word, sizeof(*word)) !=
+	    on_task_stack(current, (unsigned long)w->regs, sizeof(*w->regs)))
+		return false;
+	w->frames++;
+	if (ip == w->ret_addr) {
+		w->word = word;
+		w->fp = bp;
+		return false;
+	}
+	/* stop at other BPF code */
+	return !is_bpf_text_address(ip);
+}
+
+/*
+ * With the shadow call stack, a function that saves x30 in its frame record
+ * also pushes it there, signed like the frame record or not, see
+ * bpf_ret_scs_new(). Return the address of the copy of @old, the return
+ * address in the frame record of the called function, or NULL. The copy is
+ * among the words below the x18 that the exception saved, one for each frame
+ * at most, since assembly functions push nothing. No function in between
+ * returns to BPF code, so the first match is the copy. The words are read with
+ * get_kernel_nofault(), since KASAN poisons the shadow call stack.
+ */
+static unsigned long *scs_ret_addr_copy(const struct arena_ret_walk *w, unsigned long old)
+{
+	unsigned long *scs = (unsigned long *)w->regs->regs[18], copy;
+	int i;
+
+	for (i = 1; i <= w->frames; i++)
+		if (!get_kernel_nofault(copy, scs - i) &&
+		    (copy == old || copy == ptrauth_strip_kernel_insn_pac(old)))
+			return scs - i;
+	return NULL;
+}
+
+/*
+ * The called function signed the return address @old in its frame record and
+ * pushed a copy of it, @copy, to the shadow call stack. When the frame record
+ * gets @new, which is @target signed, return what the copy has to get, or 0 if
+ * that is not certain.
+ *
+ * gcc and clang from 21.1 on sign x30 before they push it, so the copy is the
+ * signed word of the frame record. Older clang pushes x30 first and returns to
+ * the unsigned copy. A clang 21.0 snapshot can do either: there the old copy
+ * shows which, unless signing left the address unchanged.
+ */
+static unsigned long bpf_ret_scs_new(unsigned long copy, unsigned long old,
+				     unsigned long new, unsigned long target)
+{
+	unsigned long plain = ptrauth_strip_kernel_insn_pac(old);
+	bool signs_first = IS_ENABLED(CONFIG_CC_IS_GCC) || CONFIG_CLANG_VERSION >= 210100;
+
+	if (IS_ENABLED(CONFIG_CC_IS_CLANG) && CONFIG_CLANG_VERSION / 100 == 2100) {
+		if (old == plain && new != target)
+			return 0;
+		signs_first = copy == old;
+	}
+	if (copy != (signs_first ? old : plain))
+		return 0;
+	return signs_first ? new : target;
+}
+
+/* Sign @addr like paciasp at the entry of a function, where SP is @sp */
+static unsigned long bpf_ret_sign(unsigned long addr, unsigned long sp)
+{
+#ifdef CONFIG_ARM64_PTR_AUTH_KERNEL
+	register unsigned long x17 asm("x17") = addr;
+	register unsigned long x16 asm("x16") = sp;
+
+	/* a hint, which does nothing without pointer authentication */
+	asm("pacia1716" : "+r"(x17) : "r"(x16));
+	return x17;
+#else
+	return addr;
+#endif
+}
+
+/*
+ * Kernel code faulted in arena, and arch_bpf_stack_walk() found a frame of a
+ * program that uses the arena, with the return address @ret_addr and the frame
+ * pointer @bp. If the program made a call with an arena pointer there, make the
+ * call return to its landing pad and return true.
+ *
+ * Return false and change nothing if the code that faulted does not run under
+ * that call, see arena_ret_walk(), or if it is not certain where the called
+ * code keeps its return address.
+ */
+bool bpf_arch_cancel_caller(u64 ret_addr, u64 sp, u64 bp)
+{
+	const struct exception_table_entry *e = search_bpf_extables(ret_addr - ARENA_EXKEY);
+	struct arena_ret_walk w = { .ret_addr = ret_addr };
+	unsigned long target, old, new, copy, call_sp, *scs, *word;
+	bool plain;
+
+	if (!e)
+		return false;
+	arch_bpf_stack_walk(arena_ret_walk, &w);
+	if (!w.word || w.fp != bp)
+		return false;
+	target = ret_addr + e->fixup;
+
+	/*
+	 * x30 holds the address unsigned. Where a tracer has put its trampoline,
+	 * write its tracer entry, which is unsigned too, and leave the frame
+	 * record and the shadow call stack alone.
+	 */
+	plain = w.word == (unsigned long *)&w.regs->regs[30];
+	old = READ_ONCE_NOCHECK(*w.word);
+	word = bpf_ret_addr_word(w.word, plain ? old : ptrauth_strip_kernel_insn_pac(old), bp,
+				 ret_addr);
+	if (!word)
+		return false;
+	if (plain || word != w.word) {
+		WRITE_ONCE(*word, target);
+		return true;
+	}
+
+	/*
+	 * paciasp signed the saved address with SP at the entry of the called
+	 * function, which is SP of the BPF code at the call, e->data below the
+	 * frame record of the BPF code. Sign the new one the same way, after
+	 * checking that the old one matches that SP.
+	 */
+	call_sp = bp - e->data;
+	if (old != bpf_ret_sign(ret_addr, call_sp))
+		return false;
+	new = bpf_ret_sign(target, call_sp);
+
+	/* The epilogue returns to the copy on the shadow call stack. */
+	if (scs_is_enabled()) {
+		scs = scs_ret_addr_copy(&w, old);
+		if (!scs || get_kernel_nofault(copy, scs))
+			return false;
+		copy = bpf_ret_scs_new(copy, old, new, target);
+		if (!copy)
+			return false;
+		/* written in assembly, because KASAN poisons the shadow call stack */
+		asm volatile("str %0, [%1]" : : "r"(copy), "r"(scs) : "memory");
+	}
+	WRITE_ONCE(*w.word, new);
+	return true;
+}
+
 /*
  * unwind_exit, cancel_exit: return to the pad. LR in the frame record is
  * signed. Instead of signing the address of the pad, let the epilogue
-- 
2.53.1-Meta

