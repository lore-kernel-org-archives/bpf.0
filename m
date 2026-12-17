Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527215;
	b=011oJzQoWJ29XWQufsPbx/F6gyiNpnkER3YoqyibyXJzQGFSzzIfKEYbJHsGK+ZDrTfb
	 qYqEIKG7K1YSeF2YteCErwjN872rAmjHO89QAn7M6Zzbm2V7f27z5i4ycwGv4ZpmKz5Ky
	 0qogPlIlV3QFRG1Tv+lTba3p0tM0qv+sAU483QQ8IbAgRdwWva6Ot4M2cvdzdU9o1PZdY
	 CPciFCHIhdZMEOrNHrcZW367wDneh/oY19gAbc8a2/oodxU2+z8X23gM3rYDzoCEYYNZ3
	 raWob4nZCWZpF4L02BU/PeguxkHSkEUugokMbmXkOyFuk/GPkTmzamREMr7Ym81komA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=jvcV8TluQ8WnMS0ySRb+xhFAFjUY6FytV6UQk5hATz0=;
	b=kTbtTSUvK4y/G5zfQszCSyswLwSlS2QpQxRAxfdNIlZ4BisLguXwFlYpWmgy9i1YORiT
	 mIZeG9YTygdtkjosmhBHeGHyaPOauaSMCesuKzKn4eg5DL2cMcrR10fygrHr5jfrEx8WY
	 cTX4BOU0L3nGPQnewWT4UGqJyZN5eaC2wQOZTu3/+jgTFwlawdbhL0eIcJOkJELbV9mkZ
	 jubmFwxqUJpjRgt9aZLWPY/c1gLO93alZWEYWr8lfjIYGbSrjwBnR/Hq39Wc69SBC+atd
	 291q4e95RVJSkwbfOjTYSIgAPvMgEd/owoEQSQ2rf5QPu3CB/CSQVbBswYem1g+QlRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sN4JUvgA;
	arc=none smtp.remote-ip=74.125.227.11
Received: from mail-vs2-f11.google.com (mail-vs2-f11.google.com [74.125.227.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D92C606A32D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D92C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sN4JUvgA
Received: by mail-vs2-f11.google.com with SMTP id ada2fe7eead31-7dbb454c7d3so185545137.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527214; x=1798132014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvcV8TluQ8WnMS0ySRb+xhFAFjUY6FytV6UQk5hATz0=;
        b=sN4JUvgAipx7K4MYnB8ItqA4/kq3k7e2H0EWaGhuSLxUlstKFp/pCPN5E4LGUsB8H4
         1eRB4+ZVRY0HgyugetttMDhIiKWNI6JvGGqWC5aEqJd403KVV3lrd9lZtHI2OmEwtogx
         EkvTgXGgyKystlssKjaeBlMr3iqi25ZYZfw3Df9HScPRrwqyltLbYMBeXeqKd/yX9tGS
         sIFFt5lq3F2rmyLOLtCW0hKyBJA+LEKOunoZd9EBTzI4rYF/ZJGdkb6W3DcA0POvR2fA
         BIEALTuKAa5E4f4iuJ0SzdvmIa9V4ShIFpSL/cg6hHU6n4MU7XD3NYzLftUwQkfZxIt3
         1ydQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527214; x=1798132014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvcV8TluQ8WnMS0ySRb+xhFAFjUY6FytV6UQk5hATz0=;
        b=MVVKJCbxkKLskf2gqeMDkjBN1f5bue8rBIJjmbQ3PT2R+hZcRQxyhTiY0kZ7onMebH
         OlRbMh8qKXnfQcwHK2P0SrMIeA8ZXXdMjF7auWlE5c5P9IT50+88iSVT/mwI9f+I6arI
         fiAn0OOOROt6ZXmBOeEAo+TeaeYCPbm6Si6+tYlavR2n88kwegTzwAza59/DtKiwxr4F
         LabJVRzQxyY6NqC/C035EhZqDyz2flfod4dogefZ0LBHryu3WidGD/PvzRAEK/11MLwP
         jo6qi+fmbo0vwxvM+p+MxTAL6t8HLbofWky4YnEO25+fjKLtsRJ0RZyrSIQrEGzlBUY8
         hj3g==
X-Gm-Message-State: AB4q+uGaS1DvVnEc4Y0mCrS/HfFE00d686adgHdw5zdz5DsbQO4vP8XL
	fdI5D1sBX1Lw4cQU1XoNHVnRKfuR4WMFxeravR7yMYCagSlAPh4RMvsW/bV23E8VWv8=
X-Gm-Gg: AZFdTZc4v2ORhtOV7zOghONwgn4a6cOrZvaaTAF6Vc6JiwomiziyLoetoqMngvcQQyG
	euKegQgPuji6Romqsy1Y+6MkB80G8O+GNwrUSKnGSgOB4cblUKxVMAJPhvdeE9KqeEKvGtBxmRU
	5vYdd+5cufgH3C/QM8uvjCt3wyalm8x3XFDtkkB9qDMX29mvYWHjtTcgDyy64jTqx0CnedZ6KX5
	t3/gljOn8D/4+UiTEXeSeprVjpNeHA4YQ1UhgQy5NYTPXUaHczDpusVfXV5teZEcgupG5bfCgvU
	I5sytVI32ElHwrVVOKtU/eHAPnF4oXRNhe4mMP6ZCy+cIY6WAk7T5JGgJstYi2Z5/BQgVtjUreG
	cnwSz+RjTbGO+GFipo18sqPrdItMJavNloXEdaSOmJHQNDGkmvvVolCICsM3x+eLySowJbxudSz
	XrlSzm0I7IpLmZFCVMP3uzjVmYGoJp8zVpd4/YPpZIm4QAm6EUnk8dz9A1469VPRJ8O6zRQ7fU5
	a+2JfP2zUhr0FgqI2d36iWmnv8mMMZXrfpadUuvYNCuffZJpQAh3f3HXyElcIKWqQRbz4fUVzk5
	/mi8wyYrdm7QS/D3lnaYHvusf09l01WwG2MsmR94MkML4PghlnRWElTdF26sQuL73d5BgaWfjb2
	vtzkiKyKE64+EvhYsS5CqxINdQp/AjRMn7GS3LWXBvtwH8yX05x1SFRYlPg==
X-Received: by 2002:a05:6102:5090:b0:7c3:fc96:fbdc with SMTP id ada2fe7eead31-7dd6c346e02mr1279940137.37.1797527213955;
        Thu, 17 Dec 2026 09:06:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm48283316d6.14.2026.12.17.09.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:53 -0800 (PST)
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
Subject: [PATCH bpf-next v1 05/36] bpf, x86: Return to the landing pad of a call that faulted in arena
Date: Thu, 17 Dec 2026 18:06:07 +0100
Message-ID: <34dc442287756af97c7ae8317e1ce8a53111e28e.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7340; h=from:subject:message-id; bh=EUlrjjBNAmEJpNZYKbd0hOWyl7G1CQwVYkXHap4+4gQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTIVhzYLoGS+kMpk+//jF2PLPZ/PDGMeDHMd0hbVMNM+a p0zsKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZwIZwcQrARMzLGf5KZwvo2H75XDzr0UmHvvak04 9W5dvU3WKd2LlP0ZJhm8pnRoY5d2xjbzccvjR58xJjbtPJbbxLbphMveJa7d51yf5uWyMTAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

When a kfunc that a program called with an arena pointer faults in the
arena, the arena page fault handler maps a scratch page and calls
bpf_arch_cancel_caller() to make the call return to its landing pad.
x86-64 does not implement the hook, so the program goes on with what
the kfunc read from the scratch page.

Implement it. The hook looks up the ARENA_EXKEY entry of the return
address, walks the stack with the ORC unwinder to the frame that
arch_bpf_stack_walk() found, which it recognizes by return address and
stack pointer, and replaces the return address with the address of the
landing pad, the target of the cancel_goto. An fexit or fmod_ret
trampoline of the kfunc returns through the same return address slot
after its programs, so it needs nothing.

The call is left alone, and the fault only reported, when the code that
faulted does not run under the call. The walk starts at the exception
frame of the fault. If the frame of the program is an exception frame,
the program was interrupted and made no call. If another exception
frame comes before the program, the fault was in an interrupt that ran
during the call. If another BPF program comes between the fault and the
call, the code that faulted ran for that program, such as an fexit
program of the kfunc. If the walk changes stacks before the program
without an exception frame, the fault was in a softirq that the kfunc
ran on the IRQ stack with local_bh_enable().

A function return tracer of the kfunc may have replaced the return
address with its trampoline. bpf_ret_addr_word() then finds the tracer
entry by the address of the return address slot, and the hook changes
the address saved there instead. The ORC unwinder recovers such an
address through one tracer, or through a kretprobe that hooked the
function before the function graph tracer, but not in the other order,
nor through the tracers of a kfunc and of a function that the kfunc
jumps to. It then reports the trampoline and cannot find the next
frame, so the walk never reaches the program. arch_bpf_stack_walk() and
the walk of the hook therefore recover the address with
bpf_ret_addr_recover() and point the unwinder at it. The other users of
arch_bpf_stack_walk() get the recovered address too.

Without CONFIG_UNWINDER_ORC, arch_bpf_stack_walk() finds no program,
and the fault is only reported.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/x86/net/bpf_jit_comp.c | 100 +++++++++++++++++++++++++++++++++++-
 1 file changed, 99 insertions(+), 1 deletion(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 1fd52d4a3372..3937bdd155ee 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -5906,6 +5906,42 @@ bool bpf_jit_supports_local_atomics(void)
 	return true;
 }
 
+#if defined(CONFIG_UNWINDER_ORC)
+/*
+ * Return the return address of the current frame of @state, or 0. The unwinder recovers an
+ * address that tracers replaced only for some orders of the tracers, and otherwise stops at a
+ * trampoline. Recover it with bpf_ret_addr_recover(), and point the unwinder at it, so that it
+ * finds the next frame.
+ */
+static unsigned long bpf_unwind_ret_addr(struct unwind_state *state)
+{
+	unsigned long addr = unwind_get_return_address(state);
+
+	if (addr && !state->regs) {
+		addr = bpf_ret_addr_recover(addr, (unsigned long)unwind_get_return_address_ptr(state));
+		state->ip = addr;
+	}
+	return addr;
+}
+
+/* Is @addr in a BPF program, rather than in a trampoline or the kernel? */
+static bool in_bpf_prog(unsigned long addr)
+{
+	guard(rcu)();
+	return bpf_prog_ksym_find(addr);
+}
+
+/*
+ * Write a return address without KASAN checks, as the unwinder reads one with
+ * READ_ONCE_NOCHECK(): the call insn wrote the slot, which can lie under stale
+ * stack poison.
+ */
+static noinline __no_sanitize_address void write_ret_addr(unsigned long *word, unsigned long val)
+{
+	WRITE_ONCE(*word, val);
+}
+#endif
+
 void arch_bpf_stack_walk(bool (*consume_fn)(void *cookie, u64 ip, u64 sp, u64 bp), void *cookie)
 {
 #if defined(CONFIG_UNWINDER_ORC)
@@ -5914,7 +5950,7 @@ void arch_bpf_stack_walk(bool (*consume_fn)(void *cookie, u64 ip, u64 sp, u64 bp
 
 	for (unwind_start(&state, current, NULL, NULL); !unwind_done(&state);
 	     unwind_next_frame(&state)) {
-		addr = unwind_get_return_address(&state);
+		addr = bpf_unwind_ret_addr(&state);
 		if (!addr || !consume_fn(cookie, (u64)addr, (u64)state.sp, (u64)state.bp))
 			break;
 	}
@@ -5922,6 +5958,68 @@ void arch_bpf_stack_walk(bool (*consume_fn)(void *cookie, u64 ip, u64 sp, u64 bp
 #endif
 }
 
+/*
+ * Kernel code faulted in arena, and arch_bpf_stack_walk() found a frame of a
+ * program that uses the arena, with the return address @ret_addr and the stack
+ * pointer @sp. If the program made a call with an arena pointer there, which
+ * has an ARENA_EXKEY entry, make the call return to its landing pad. Where a
+ * tracer has replaced the return address, change the address in its tracer
+ * entry. An fexit or fmod_ret trampoline of the called function returns
+ * through the same return address slot and needs nothing.
+ *
+ * Return false and change nothing if the program did not call the code that
+ * faulted. The walk starts at the exception frame of the fault. Then:
+ *  - if the frame of the program is an exception frame, the program was
+ *    interrupted at @ret_addr;
+ *  - if another exception frame comes before the program, an interrupt of
+ *    the call faulted;
+ *  - if a frame of another BPF program comes before the program, that
+ *    program faulted, as an fexit program of the called function does;
+ *  - if the stack changes before the program without an exception frame, a
+ *    softirq that local_bh_enable() ran on the IRQ stack faulted.
+ */
+bool bpf_arch_cancel_caller(u64 ret_addr, u64 sp, u64 bp)
+{
+#if defined(CONFIG_UNWINDER_ORC)
+	const struct exception_table_entry *e = search_bpf_extables(ret_addr - ARENA_EXKEY);
+	enum stack_type stack = STACK_TYPE_UNKNOWN;
+	struct unwind_state state;
+	unsigned long *slot, addr;
+
+	if (!e)
+		return false;
+	for (unwind_start(&state, current, NULL, NULL); !unwind_done(&state);
+	     unwind_next_frame(&state)) {
+		if (state.regs) {
+			if (stack != STACK_TYPE_UNKNOWN)
+				return false;
+			stack = state.stack_info.type;
+		} else if (stack != STACK_TYPE_UNKNOWN && state.stack_info.type != stack) {
+			return false;
+		}
+		addr = bpf_unwind_ret_addr(&state);
+		if (!addr)
+			return false;
+		if (addr != ret_addr || state.sp != sp) {
+			if (stack != STACK_TYPE_UNKNOWN && in_bpf_prog(addr))
+				return false;
+			continue;
+		}
+		if (state.regs)
+			return false;
+		/* tracer entries are keyed by the address of the return address slot */
+		slot = unwind_get_return_address_ptr(&state);
+		slot = bpf_ret_addr_word(slot, READ_ONCE_NOCHECK(*slot), (unsigned long)slot,
+					 ret_addr);
+		if (!slot)
+			return false;
+		write_ret_addr(slot, ret_addr + e->fixup);
+		return true;
+	}
+#endif
+	return false;
+}
+
 void bpf_arch_poke_desc_update(struct bpf_jit_poke_descriptor *poke,
 			       struct bpf_prog *new, struct bpf_prog *old)
 {
-- 
2.53.1-Meta

