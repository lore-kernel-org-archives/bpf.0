Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100173;
	b=eXWxj4Qr0oNVJRt8BNu2+xb9b1BySYrN9i3aWdZcNAXU9ySlMryJBsh0Fld2UNb/MrKt
	 jC5CSvrjYNGyZ+ZRfb9bSmARxox8ORuY1qaOxMo7F90Aw/i4sCGnfqsZFYlCMMMfj+lbk
	 6EZuDfMfBp8ZOUJLlIrjLJ7xWis6SMO2AlojiRta8krWLcbMK/k8w9KLSkB+7Zgp3+heo
	 KFd4nMO1p+uEdTJNbpGaZVBRUEomj3iEF2KeGg4qTbFDMSMqT5huMkS0j66NhNfygzp0M
	 fYEm9J+PePfvyU0S1kDIbQowdPgu2oZQetQY6kjocjIvg6Xro3VczXspiT5CuHZZ2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=MG7tnec8lZSSIg4R5G1njL68fBHeNCgCjJsMK+Jm08c=;
	b=nM7etSFG7JfnltV2DMqv04BAC0fBDFZHqP5byidLj6A15AU4KJEDRxgj7xO3+erioaD9
	 owdsgrzDGLaW8MC1TGWoKr2iO7tZbumwvvRPyndDZQtupfFB1seEz0A62DVtTxuf5qou/
	 F0jRgtwKhYgfXkJG8Mdk/x8fFDyNBV/9L8saBjjyWO77byh0DNGAnlNSzwFi0ziAsHd/h
	 X4GMV+oW+zz3JooNAb+Tv4MvyYN6hpFmEyInrHjwv0q6cxTbDyBYy4eRizkZ99FsubPNb
	 /QgjQSbLuozaUYISnkJ1co9I9iXWd/pxbqQijqt/kHzAoE7QkHrZxLRRhmni3IsxVrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amrhWUx5;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D82606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amrhWUx5
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f0ac44a9so4200875a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100172; x=1796704972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MG7tnec8lZSSIg4R5G1njL68fBHeNCgCjJsMK+Jm08c=;
        b=amrhWUx5/UOj9fBjuJdCFjDvQd5OI09OOYbhBW2IpxO6R0JZkpz3HuP+JbIm2og73c
         JDqOmTT7FEzeHGwaIjl0ngzb9Yc1SwlT0spbvpitQnuBVJNiibvzfuyqu1jcyVQpz1nM
         +Ksoft7+fR/3sLwTQbhInCs3arhCLVOXp3WW1we4HFf/1pPqcT9EShBN3G0y6badFRyz
         awIHis8eeQACSR/5d8OVGhAzYUsc2Y4NaS0gqkDAMXR6TmxeAmLrUhcJxcLBqksgiMra
         01jqBi1C/f5uO9pndfgYu+3SS5JtWr1ke+F+WDaexchWxh4WsCz1CzJ5Ydog/iZn6+Q/
         zQUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100172; x=1796704972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MG7tnec8lZSSIg4R5G1njL68fBHeNCgCjJsMK+Jm08c=;
        b=TGW9L8+V1y+V2rZpti3nIFsMwsC+HaIzBNSYLigqyoJZmSAt2GLevOSC/HKllEYKCS
         4j/WLCg+zy850xKV/BVipPRux2j+0MJzOr+zmrs8sm2zIcD9Ay2Vy+N4/xGSajmeFMoD
         jNA2i3kIdJuGKM2p3rVsUS0P099j+ooGYJJCn1UjMni9MxW7OCxsfdpKNmrScsX5UEbz
         9RdWJ4jKXY5PF/m3AGbL3Ne6jpPDNA7zJF4NEodYq0dn25KVyimBc0r7kulasFr5zX50
         SGDTwEdlcKQHmIHMIUvYoRR9tOuCbjt4WNmpm2JwHb1jKPmpCvTwenGWjmidz0TkGlpV
         mCYw==
X-Gm-Message-State: APuU4Z/zl+HVw0CXIS2hNvLwDYD3hLjiDlhgQ1oV3/CSEzXsjnkCwmym
	JF5R1Q3NdOYzZkWvAx2V/UlaYKQH/ZEa+moPVb/j82G4YaVe9ApFvPt585ClnE9p8wg=
X-Gm-Gg: AZFdTZfdgVQQXlMeXlBaN2FNuIwbeCSL7xZNpwxugkz0mTHzMiFat1B8KLtOzA+agQV
	XC38bzAdHc2pugH+bVmoPv6/kxFhDyzyvLuQoo376KkX4bVH+zeKPKSOIXePgdpnmh6WceW+OSD
	TSHCbCbYlnyvFpHsSjmIAKZswQsbaXubdu2bsTbQKJq/cYjqNAHZDXhnS/CunChfda9RIdoPOrm
	is3lNmfGsSP4EPRsGyW+mKtD+DIG35m5IDS0bQl1u95uza9H0BJpPHGyBhpi4fQT0T7WgSi7jWh
	HAxf9uG4Hw+IKtAbtDBgrAXkAhGmYNS7KpJAqUUCJkmDJ4wB63grtjnmiHWO+618YzkRzrKA/8i
	ERqqiMGg0ngH/HEprvbQo3gv4UOQKP8l/scKXErOk5MpT44knhTKUOLLFnP1N3s4HHce6Ay55Xm
	aeNPCr4Al7obRrqJXJlLaSgPeVWeQ7dlbwi5eovZc3MI2YYVuZmXy0DVzkwIEOxNpE33o7ab9tL
	X8yG7uxASC9c+KIQAtnxsY7cTVdNZjgQwMDcn7pGAeSlFEdlm66gjo6/0uNnfRaV/7VEdXOAECU
	HI7VH7WKbSTafev8GRtwTdBWwWfN64MykM/FXhaWZwealjw9v1fKrxPB5RFMbDzgDqs6+BkBFet
	89ptFFVbannh6YBHXfFI3BvqAxXQSVKxOy59jEwVTi6ZXN9hhDOKZId4pLA==
X-Received: by 2002:a05:6830:412a:b0:862:a48e:24e0 with SMTP id 46e09a7af769-8631598c215mr35401808a34.17.1796100171977;
        Mon, 30 Nov 2026 20:42:51 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5e::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm27483349a34.8.2026.11.30.20.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:50 -0800 (PST)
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
Subject: [PATCH bpf-next v1 55/73] bpf, x86: Return to cancel_goto at cancel_exit
Date: Tue,  1 Dec 2026 05:39:22 +0100
Message-ID: <d93ef0588fdf5a085a82fb51af9991bfa20afef5.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=20881; h=from:subject:message-id; bh=rpkWNrePNDDxqF3Wwe7ml47u3EB0p5XDWjhxz+L3BW8=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb5GuMMuk5hP6HwWtNEunXFt231f7buIku6zD+oX7S/R9 J9t0lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCK8FxgZpu56fO1CxvHz+2ZyrH4TUy Ie/OnzuY89zJfb4zzMQz/cf8zwT//MpKnSK6OClXW/rs3VvjPzb9+Jb1e9zoby2qmJnk5IZAAA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Teach the x86-64 JIT the two insns. cancel_exit emits the code of
unwind_exit with bpf_cancel_target() in place of bpf_unwind_target().
cancel_goto is an exception table entry for the call before it, like
unwind_goto. It has a key of its own, so that unwind_exit never finds the
entry of a cancel_goto, nor cancel_exit that of an unwind_goto. Where
code follows the native call, each of the two has a landing after the
function:

	call foo		   returns to ret_addr
	pop r9
	...
	leave; ret
	pop r9; jmp A		<- unwind_goto A: { .insn = ret_addr - 1 }
	pop r9; jmp B		<- cancel_goto B: { .insn = ret_addr - 2 }

These cases need care:

 - No insn may start at a key, so that a fault cannot hit the entry.
   'call *%rax' of callx has 2 bytes, so it gets an empty REX prefix
   when a cancel_goto follows it.
 - The code of an access to arena can end in an insn of 2 bytes. A
   cancel_goto never follows such an access, and the JIT fails if it
   finds one there.
 - The exception table is sorted by address. When a call has both
   insns, the entry of the cancel_goto is added second and takes the
   place of the entry of the unwind_goto, which moves up.
 - The landing of a cancel_goto does not redo 'mov rsi, rdx' after a
   kfunc that returns 16 bytes, because R2 after cancel_exit is not the
   second half of what the kfunc returned.

The lookup is one function for both keys. For a callback that a helper
called, it now adds the offset of the entry point to the address of the
stub of bpf_call_cb(): BPF_CB_PAD_OFF or BPF_CB_CANCEL_OFF. Nothing runs
the first byte of the x86-64 stub any more, and it becomes an int3. The
jump of an optimized kprobe before the stub could cover a nop and end
after the first entry point. Such a jump never covers an int3.

Both lookups become notrace and are put on the kprobe blacklist, because
the kernel is going to find the program by the address that they return
to. The verifier emits neither insn yet.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/x86/net/bpf_jit_comp.c | 221 ++++++++++++++++++++++++++----------
 include/linux/bpf_unwind.h  |  14 ++-
 2 files changed, 168 insertions(+), 67 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 19fb1b20c51d..1c7bc301784f 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -10,6 +10,7 @@
 #include <linux/if_vlan.h>
 #include <linux/bitfield.h>
 #include <linux/bpf.h>
+#include <linux/bpf_unwind.h>
 #include <linux/bpf_verifier.h>
 #include <linux/memory.h>
 #include <linux/sort.h>
@@ -289,10 +290,8 @@ int bpf_arch_text_invalidate(void *dst, size_t len)
 }
 
 /*
- * A LANDING: where unwind_exit of a callee comes back to when the call has code
- * behind its native call, like 'pop r9'. That code, done once more, and a jump
- * to the insn that unwind_goto goes to. The landings stand behind the body of
- * the function, see do_jit().
+ * The landing of an unwind_goto or cancel_goto, see BPF_JCOND in do_jit(): the
+ * @len bytes of @code that follow the native call, and a jump to insn @to.
  */
 struct jit_landing {
 	u8 code[16];
@@ -312,9 +311,9 @@ struct jit_context {
 	int tail_call_indirect_label;
 
 	/*
-	 * Room for one landing per unwind_goto of the prog. Each pass fills it
-	 * again. It lives as long as addrs[]: the extra pass of a prog with
-	 * subprogs has it from the first call of bpf_int_jit_compile().
+	 * Room for one landing per unwind_goto and cancel_goto of the prog.
+	 * Each pass fills the array again. It is allocated and freed together
+	 * with addrs[], so the extra pass of a prog with subprogs has it too.
 	 */
 	struct jit_landing *landings;
 	int max_landings;
@@ -728,20 +727,29 @@ static void emit_indirect_jump(u8 **pprog, int bpf_reg, u8 *ip)
 	*pprog = prog;
 }
 
-static void __emit_indirect_call(u8 **pprog, int reg, bool ereg)
+static void __emit_indirect_call(u8 **pprog, int reg, bool ereg, bool rex)
 {
 	u8 *prog = *pprog;
 
 	if (ereg)
 		EMIT1(0x41);
+	else if (rex)
+		EMIT1(0x40);
 
 	EMIT2(0xFF, 0xD0 + reg);
 
 	*pprog = prog;
 }
 
-/* call *bpf_reg */
-static int emit_indirect_call(u8 **pprog, int bpf_reg, u8 *ip)
+/*
+ * call *bpf_reg
+ *
+ * @rex: a cancel_goto follows the call. Its extable entry is 2 bytes before the
+ * return address, and no insn may start there, see CANCEL_EXKEY. 'call *%rax'
+ * is 2 bytes long, so give it a REX prefix with no bits set, which only adds a
+ * byte. The call of a thunk is 5 bytes long.
+ */
+static int emit_indirect_call(u8 **pprog, int bpf_reg, u8 *ip, bool rex)
 {
 	u8 *prog = *pprog;
 	int reg = reg2hex[bpf_reg];
@@ -753,7 +761,7 @@ static int emit_indirect_call(u8 **pprog, int bpf_reg, u8 *ip)
 		err = emit_call(&prog, its_thunk(reg + 8*ereg), ip);
 	} else if (cpu_feature_enabled(X86_FEATURE_RETPOLINE_LFENCE)) {
 		EMIT_LFENCE();
-		__emit_indirect_call(&prog, reg, ereg);
+		__emit_indirect_call(&prog, reg, ereg, rex);
 	} else if (cpu_feature_enabled(X86_FEATURE_RETPOLINE)) {
 		OPTIMIZER_HIDE_VAR(reg);
 		if (cpu_feature_enabled(X86_FEATURE_CALL_DEPTH))
@@ -761,7 +769,7 @@ static int emit_indirect_call(u8 **pprog, int bpf_reg, u8 *ip)
 		else
 			err = emit_call(&prog, &__x86_indirect_thunk_array[reg + 8*ereg], ip);
 	} else {
-		__emit_indirect_call(&prog, reg, ereg);
+		__emit_indirect_call(&prog, reg, ereg, rex);
 	}
 
 	*pprog = prog;
@@ -2349,11 +2357,31 @@ static void adjust_cmp_imm(u32 *op, s32 *imm)
  * replaces the return address of its frame with bpf_unwind_target() of it.
  * ret_addr - 1, because what follows the call can have an entry of its own.
  * No insn starts there, so a fault cannot hit the entry.
+ *
+ * unwind_goto can also follow an access to arena. ret_addr is then the end of
+ * the code of the access, and a fault in the access goes to the target, see
+ * bpf_fault_unwind_target().
+ *
+ * cancel_goto is the same for cancel_exit and bpf_cancel_target(). Its entry
+ * is at ret_addr - 2, because the unwind_goto of the same call has the one at
+ * ret_addr - 1. No insn starts there either: a call that cancel_goto follows
+ * is at least 3 bytes long, see emit_indirect_call(). cancel_goto never
+ * follows an access to arena, whose code can end in an insn of 2 bytes.
+ */
+#define UNWIND_EXKEY	1
+#define CANCEL_EXKEY	2
+
+/*
+ * Add the extable entry of an unwind_goto or a cancel_goto with the key @key.
+ *
+ * @after_unwind: the entry before this one is that of the unwind_goto of the
+ * same call. The table is sorted by address and the key of cancel_goto is the
+ * lower one, so the new entry takes that slot and the other one moves up.
  */
 static int add_unwind_exentry(struct bpf_prog *prog, u8 *image, u8 *rw_image, int *excnt,
-			      int ret_addr, int target)
+			      int ret_addr, int target, int key, bool after_unwind)
 {
-	struct exception_table_entry *ex;
+	struct exception_table_entry *ex, *rw;
 	s64 delta;
 
 	if (!prog->aux->extable)
@@ -2363,54 +2391,80 @@ static int add_unwind_exentry(struct bpf_prog *prog, u8 *image, u8 *rw_image, in
 		return -EFAULT;
 	}
 	ex = &prog->aux->extable[(*excnt)++];
-	delta = image + ret_addr - 1 - (u8 *)&ex->insn;
+	/* switch ex to rw buffer for writes */
+	rw = (void *)rw_image + ((void *)ex - (void *)image);
+	if (after_unwind) {
+		/* insn is relative to the address of the entry, which moves */
+		*rw = rw[-1];
+		rw->insn -= sizeof(*rw);
+		ex--;
+		rw--;
+	}
+	delta = image + ret_addr - key - (u8 *)&ex->insn;
 	if (!is_simm32(delta)) {
 		pr_err("extable->insn doesn't fit into 32-bit\n");
 		return -EFAULT;
 	}
-	/* switch ex to rw buffer for writes */
-	ex = (void *)rw_image + ((void *)ex - (void *)image);
-	ex->insn = delta;
-	ex->fixup = target - ret_addr;
-	ex->data = EX_TYPE_BPF;
+	rw->insn = delta;
+	rw->fixup = target - ret_addr;
+	rw->data = EX_TYPE_BPF;
 	return 0;
 }
 
 /*
- * The verifier made sure that unwind_goto follows a call in a prog. When the
- * kernel called an async callback, it's exit. A helper that calls a callback
- * has a pad when it wants one, see bpf_call_cb().
+ * Where a frame that leaves with unwind_exit, @key UNWIND_EXKEY, or with
+ * cancel_exit, @key CANCEL_EXKEY, returns to.
+ * The verifier made sure that unwind_goto follows a call in a prog, and
+ * cancel_goto where the callee has cancel_exit. When the kernel called an async
+ * callback, it's exit. A helper that calls a callback has a pad when it wants
+ * one, see bpf_call_cb().
  */
-u64 bpf_unwind_target(u64 ret_addr)
+static u64 unwind_target(u64 ret_addr, int key)
 {
 	const struct exception_table_entry *e;
 
-	e = search_bpf_extables(ret_addr - 1);
+	e = search_bpf_extables(ret_addr - key);
 	if (e)
 		return ret_addr + e->fixup;
 	/*
-	 * The pad of a helper that called a callback with bpf_call_cb(): its
-	 * entries are the EX_TYPE_BPF ones of the kernel and module tables.
-	 * Anything else at a return address is some caller's own fixup, and
-	 * what a JIT keyed there is a fixup of the insn after the call.
+	 * A helper that called the frame with bpf_call_cb() has an EX_TYPE_BPF
+	 * entry at the return address itself. An entry of another type there
+	 * is the fixup of the insn after some call. The entry points to the
+	 * stub of the helper's unwind label, which has one entry point for
+	 * unwind_exit and one for cancel_exit.
 	 */
 	e = search_kernel_exception_table(ret_addr);
 	if (!e)
 		e = search_module_extables(ret_addr);
 	if (e && (e->data & EX_DATA_TYPE_MASK) == EX_TYPE_BPF)
-		return (unsigned long)&e->fixup + e->fixup;
+		return (unsigned long)&e->fixup + e->fixup +
+		       (key == CANCEL_EXKEY ? BPF_CB_CANCEL_OFF : BPF_CB_PAD_OFF);
 	/*
 	 * No pad. That is how it ends when the kernel called an async callback
 	 * or the main prog of an extension: it's exit. A call in a prog of what
 	 * can unwind has unwind_goto behind it, which is an entry also when the
-	 * pad is the next insn. So a return address in a prog without an entry
-	 * is an unwind_exit that gets lost: the verifier sent it to a pad.
+	 * pad is the next insn, and cancel_goto behind a call of what has
+	 * cancel_exit. So a return address in a prog without an entry is an
+	 * unwind_exit or a cancel_exit that gets lost: the verifier sent it to
+	 * a pad.
 	 */
 	scoped_guard(rcu)
 		WARN_ON_ONCE(bpf_prog_ksym_find(ret_addr - 1));
 	return ret_addr;
 }
 
+u64 notrace bpf_unwind_target(u64 ret_addr)
+{
+	return unwind_target(ret_addr, UNWIND_EXKEY);
+}
+NOKPROBE_SYMBOL(bpf_unwind_target);
+
+u64 notrace bpf_cancel_target(u64 ret_addr)
+{
+	return unwind_target(ret_addr, CANCEL_EXKEY);
+}
+NOKPROBE_SYMBOL(bpf_cancel_target);
+
 /*
  * Return where a program continues after a fault in an access to arena whose
  * code ends at @end: at the target of the unwind_goto after the access, or at
@@ -2418,16 +2472,31 @@ u64 bpf_unwind_target(u64 ret_addr)
  */
 u64 bpf_fault_unwind_target(u64 end)
 {
-	const struct exception_table_entry *e = search_bpf_extables(end - 1);
+	const struct exception_table_entry *e = search_bpf_extables(end - UNWIND_EXKEY);
 
 	return e ? end + e->fixup : end;
 }
 
 /*
- * unwind_exit: fix the return address of this frame. r0 and r2 are returned.
- * So is BPF_REG_ARENA_SP, when it's used.
+ * Return true if a cancel_goto follows @call, directly or after the unwind_goto
+ * of the call. @cnt insns follow @call in the prog.
+ */
+static bool call_has_cancel_goto(const struct bpf_insn *call, int cnt)
+{
+	if (cnt && bpf_is_unwind_goto(call + 1)) {
+		call++;
+		cnt--;
+	}
+	return cnt && bpf_is_cancel_goto(call + 1);
+}
+
+/*
+ * unwind_exit, cancel_exit: replace the return address of this frame with what
+ * @target returns for it, bpf_unwind_target() or bpf_cancel_target(). The
+ * epilogue then returns there. r0 and r2 are returned, so they are saved
+ * around the call. So is BPF_REG_ARENA_SP, when it's used.
  */
-static int emit_unwind_ret_addr(u8 **pprog, u8 *ip, bool arena_sp)
+static int emit_unwind_ret_addr(u8 **pprog, u8 *ip, bool arena_sp, void *target)
 {
 	u8 *prog = *pprog, *start = prog;
 
@@ -2435,7 +2504,7 @@ static int emit_unwind_ret_addr(u8 **pprog, u8 *ip, bool arena_sp)
 	if (arena_sp)
 		push_r9(&prog);
 	EMIT4(0x48, 0x8B, 0x7D, 0x08);		/* mov rdi, [rbp + 8] */
-	if (emit_rsb_call(&prog, bpf_unwind_target, ip + (prog - start)))
+	if (emit_rsb_call(&prog, target, ip + (prog - start)))
 		return -EINVAL;
 	EMIT4(0x48, 0x89, 0x45, 0x08);		/* mov [rbp + 8], rax */
 	if (arena_sp)
@@ -2471,7 +2540,8 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	s32 arena_sp_off = 0;
 	/* the bytes emitted after the native call of the last call insn */
 	u8 after_call[16], *ret_addr;
-	int after_call_len = 0;
+	/* how many of them the landing of unwind_goto repeats, and that of cancel_goto */
+	int after_call_len = 0, after_call_cancel_len = 0;
 	/* the number of landings in this pass, and their size in bytes so far */
 	int nr_landings = 0, tail = 0;
 	int err;
@@ -3443,6 +3513,11 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				emit_sub_rsp(&prog, 8);
 			if (arena_sp && call_clobbers_arena_sp(insn))
 				emit_ldx(&prog, BPF_DW, BPF_REG_ARENA_SP, BPF_REG_FP, arena_sp_off);
+			/*
+			 * The landing of cancel_goto ends here: after cancel_exit RDX
+			 * is not the second half of what the kfunc returned.
+			 */
+			after_call_cancel_len = prog - ret_addr;
 			/*
 			 * A kfunc returning more than 8 bytes hands the second
 			 * half back in RDX (the native ABI's second return reg),
@@ -3470,54 +3545,75 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				push_r9(&prog);
 				ip += 2;
 			}
-			if (emit_indirect_call(&prog, insn->dst_reg, ip))
+			if (emit_indirect_call(&prog, insn->dst_reg, ip,
+					       call_has_cancel_goto(insn, insn_cnt - i)))
 				return -EINVAL;
 			ret_addr = prog;
 			if (priv_frame_ptr)
 				pop_r9(&prog);
-			after_call_len = prog - ret_addr;
+			after_call_len = after_call_cancel_len = prog - ret_addr;
 			memcpy(after_call, ret_addr, after_call_len);
 			break;
 
-			/* unwind_goto. The verifier expanded may_goto. */
+			/* unwind_goto, cancel_goto. The verifier expanded may_goto. */
 		case BPF_JMP | BPF_JCOND:
 		case BPF_JMP32 | BPF_JCOND: {
+			bool cancel_goto = bpf_is_cancel_goto(insn);
+			/* 'call; unwind_goto; cancel_goto', and this is the second one */
+			bool after_unwind = cancel_goto && i > 1 && bpf_is_unwind_goto(insn - 1);
+			int key = cancel_goto ? CANCEL_EXKEY : UNWIND_EXKEY;
 			int to = i + bpf_jmp_offset(insn);
 			int target = addrs[to];
+			/* how many bytes of after_call[] the landing of this insn repeats */
+			int len = cancel_goto ? after_call_cancel_len : after_call_len;
 			struct jit_landing *landing;
 
-			/* an access to arena is in front: no call, nothing to redo */
-			if (BPF_CLASS(insn[-1].code) != BPF_JMP)
-				after_call_len = 0;
+			if (BPF_CLASS(insn[-1 - after_unwind].code) != BPF_JMP) {
+				if (cancel_goto) {
+					pr_err("bpf_jit: cancel_goto follows no call\n");
+					return -EFAULT;
+				}
+				/* after an access to arena: no call, nothing to repeat */
+				after_call_len = after_call_cancel_len = len = 0;
+			}
 			/*
-			 * What follows the native call, like 'pop r9', has to be
-			 * done on the way to the pad too. Not in the way of what
-			 * returns: the landing goes behind the body of the
-			 * function, and the next insn follows the call.
+			 * Neither insn emits code here, only an extable entry for the
+			 * call before it, see UNWIND_EXKEY. Where code follows the
+			 * native call, like 'pop r9', the entry points to a landing,
+			 * which repeats that code and jumps to the target. The landings
+			 * go after the last insn, so that a call that returns does not
+			 * jump over them:
+			 *
 			 *   call foo
-			 *   pop r9      <- exit returns here
+			 *   pop r9                 <- exit returns here, to ret_addr
 			 *   ...
 			 *   leave; ret
-			 *   ...
-			 *   pop r9      <- unwind_exit returns here
-			 *   jmp pad
-			 * addrs[insn_cnt] is where the body ended in the pass before.
-			 * The entry is written when no insn moves any more.
+			 *   pop r9; jmp pad        <- unwind_exit returns here, key ret_addr - 1
+			 *   pop r9; jmp cancel_pad <- cancel_exit returns here, key ret_addr - 2
+			 *
+			 * The entry is written once the image is allocated. The landings
+			 * then start at addrs[insn_cnt], where the pass before ended the
+			 * body.
 			 */
-			if (after_call_len) {
+			if (len) {
 				if (nr_landings >= ctx->max_landings) {
 					pr_err("bpf_jit: landings bug\n");
 					return -EFAULT;
 				}
 				landing = &ctx->landings[nr_landings++];
-				memcpy(landing->code, after_call, after_call_len);
-				landing->len = after_call_len;
+				memcpy(landing->code, after_call, len);
+				landing->len = len;
 				landing->to = to;
 				target = addrs[insn_cnt] + tail;
-				tail += after_call_len + 5;
+				tail += len + 5;
 			}
+			/*
+			 * The return address of the native call: the code of the call
+			 * insn ends where the first goto after it begins.
+			 */
 			err = add_unwind_exentry(bpf_prog, image, rw_image, &excnt,
-						 addrs[i - 1] - after_call_len, target);
+						 addrs[i - 1 - after_unwind] - after_call_len,
+						 target, key, after_unwind);
 			if (err)
 				return err;
 			break;
@@ -3792,7 +3888,10 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 
 		case BPF_JMP | BPF_EXIT:
 			if (src_reg == BPF_UNWIND_EXIT && bpf_prog_can_unwind(bpf_prog) &&
-			    emit_unwind_ret_addr(&prog, ip, arena_sp))
+			    emit_unwind_ret_addr(&prog, ip, arena_sp, bpf_unwind_target))
+				return -EINVAL;
+			if (src_reg == BPF_CANCEL_EXIT && bpf_prog_can_unwind(bpf_prog) &&
+			    emit_unwind_ret_addr(&prog, ip, arena_sp, bpf_cancel_target))
 				return -EINVAL;
 			if (seen_exit) {
 				jmp_offset = ctx->cleanup_addr - addrs[i] + moved;
@@ -4943,7 +5042,7 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 	if (!addrs)
 		goto out_addrs;
 	for (i = 0; i < prog->len; i++)
-		ctx.max_landings += bpf_is_unwind_goto(&prog->insnsi[i]);
+		ctx.max_landings += bpf_is_pad_goto(&prog->insnsi[i]);
 	if (ctx.max_landings) {
 		ctx.landings = kvmalloc_objs(*ctx.landings, ctx.max_landings);
 		if (!ctx.landings)
diff --git a/include/linux/bpf_unwind.h b/include/linux/bpf_unwind.h
index 10cef80cfb86..71512d96688b 100644
--- a/include/linux/bpf_unwind.h
+++ b/include/linux/bpf_unwind.h
@@ -86,10 +86,12 @@
 #endif
 
 /*
- * The offsets of the two entry points in the stub. unwind_exit returns after a nop. A stack walk
- * looks up the insn before a return address, and for a sample that is taken while the callback
- * returns to the stub that has to be an insn of the stub. cancel_exit returns after the clc and
- * the jnc.
+ * The offsets of the two entry points in the stub. unwind_exit returns after an int3 that nothing
+ * runs. A stack walk looks up the insn before a return address, and for a sample that is taken
+ * while the callback returns to the stub that has to be an insn of the stub. It is not a nop,
+ * because the 5 byte jump of an optimized kprobe before the stub could cover a nop and end after
+ * the entry point. No such jump covers an int3, see copy_optimized_instructions(), or the jnc
+ * before the second entry point, where cancel_exit returns.
  */
 #define BPF_CB_PAD_OFF		1
 #define BPF_CB_CANCEL_OFF	4
@@ -103,7 +105,7 @@
  * instrumentation included, would clobber the variables.
  *
  * The stub is in a subsection after the code, where nothing falls into it. unwind_exit returns
- * after the nop at 4, with the carry flag clear from there on. cancel_exit returns to 5, which
+ * after the int3 at 4, with the carry flag clear from there on. cancel_exit returns to 5, which
  * sets the flag. sbb turns the flag into 'kind', in rcx, which the call clobbers anyway. objtool
  * reaches 4 through the exception table and 5 as the fall-through of the jnc, although the jnc
  * is always taken. The jnc is spelled in bytes so that its length does not depend on the
@@ -123,7 +125,7 @@ do {										\
 		 "	" CALL_NOSPEC "\n"					\
 		 "1:\n"								\
 		 "	.subsection 1\n"					\
-		 "4:	nop\n"							\
+		 "4:	int3\n"							\
 		 "	clc\n"							\
 		 "	.byte 0x73, 0x01\n"	/* jnc 6f */			\
 		 "5:	stc\n"							\
-- 
2.53.1-Meta

