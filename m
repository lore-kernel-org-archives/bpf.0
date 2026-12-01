Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100136;
	b=jropKYLDiOcUBhSskdgcvGcSRKwPA1qo26ILux/57bG/G+UVkoqHxA6VTDms4HZopv9X
	 b8cyBLDuZRhXmvhDWQn+sHXAUFCDNBTwcNfi39Ac7U9eRtVYNMzYWOg6+AzJtpMbG1Szd
	 dJ+dUFWbZWNLvpi6nm6eyRtvdp41x8cVYK+qOjzCtCGQ0+r/aMGwu2UF0sLiBb9j2Kky9
	 F3Aa775SagXJVo7nE/QsWVtesXYwJTKLkp3laZH37KuyLKhem6g0ASW/3pA8TCgYD/eMt
	 u0C39grMbUdQ+Rth6IsFCFpWPX2U4nENPW2LxnNvfrtm+PFvrOGZJFAQTfHcMSvGrlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=i9zanBYa0UP8wh8CkvErubBOQfqjUB8SYyJMYhD1Sm8=;
	b=3Iqc06K3ni+NT/6P6LtNQ7849/ygFM20ppHRc4WsOjO/H5lJgvK2WE+BWRlALzDOFT82
	 IKmqtYjmzWcmuEgyyhrpiFiOxSYrEOHGmBWlwhnghSIUap5A7PROmp8raT5jtD37PFULJ
	 BD9oBP5bnHh3DZQN1hdMsWWw+f5tldx/dZscUPvmJnHR5J3jPlhcBZBqAwRf9qUJIAnl+
	 6mSmAod52fo1FIUgm0Cs+5LgIdXeROryvq6BUlsQIAI9uoB3vg8rueUXYJgJjLXCS1OSA
	 EgsYE3tpFfKfxAN+nptK+7VEFsOJKNXt9f/W4ledck15a9NTg5BLvysqHDYEpGqoKvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ax20VVH2;
	arc=none smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177BC606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ax20VVH2
Received: by mail-oo2-f7.google.com with SMTP id 46e09a7af769-861b66a5ac3so1585807a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100135; x=1796704935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9zanBYa0UP8wh8CkvErubBOQfqjUB8SYyJMYhD1Sm8=;
        b=ax20VVH24tHT4JdUFq8fnLl3h0QjsBO3y1de2pKlWeuamrW2EodSGXk1tR0RprQeeN
         keLrMP8GE4n60gQWNE1ypqgOyzM2WtkseoZB6IZDsXEVmv25vox6Cr92gTye5beSJp+V
         S4/f+qx7WykxKoV4+hngWqHeAd1Mvk88ZLtMeqnJUse8qUF4RiY6KVryjPZaiT+CFWef
         NYzdpCCLIAOQpe48JMy93YMse44n/z1ffTgwKGAVW6BUoUpIZn9SEOyX6KRH2SBvOIfU
         HHzXXCqrCOFw5MPJsyKmzqO9cD8mgHBy7yt1hAsTY5H+7M0CuzzGosNIUdytU70NpS/K
         iMZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100135; x=1796704935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i9zanBYa0UP8wh8CkvErubBOQfqjUB8SYyJMYhD1Sm8=;
        b=rMeotG2NtDsT8035jHO1QMUO/beolN3miCKSbGdmFLbwuzYahnPA8OZLiQtxSAUGH6
         lQUZz/mXTpNNyX0nVpyGHZkq3aXZ/HuWfJfd6DQXEfJ09haRWA7S1LG8LBcFj4+3B8sQ
         kCbx0dYx57x3nTMt0GpHLyLwsUv3VgMdSEvpBsCJ/yxSC3i8ItdSd7gMzBHcyQ+++gtQ
         R8pZ+ZplYiSA154gQbtStx0xE9uo5UVkGOcO7QQ0iHo6ocCBLMAcLS65Si52uemfwY3Q
         H0BVt06Yw+ncjV9RkMZqivawN3NdD61PF/NC3aWd3HvpmGMojbaA19kOqTrwAQHjrLeo
         mpcQ==
X-Gm-Message-State: APuU4Z9KM1EEalex4V9uOpRwYkyENAqgXJQfJztN4tzfzVj5C9EsYW7N
	jxz6p05tAzmo7FQF6R5c/GZqgcxjBmr94aNNII/V7TcOsU2ZS6pJqz1WYu/IzSdWXv4=
X-Gm-Gg: AZFdTZfm6n3InFK1cOVdRLkoKEv3g1afxT+DUzkMPIUmNXkMj4x9ZXYd5rRqg7hEXUl
	FJ9YpWNhzZa2QDWeWn2wmFBeWDIkby19XP32nD8Qm2RlGIhJQU6luBxzR2TO0o3ZWLZbZBFG7Ia
	WsD2aqXZLYbMBJBWI/TYDilgymYICKSGzk0hILSsGTOdjooR/5+ROmhxE+j6iO7e2RschycHpM0
	9ySae5bbDptGbOFQvPwxzU9p7Xl92kXI8cc53ntWvJZorzldDtN+4Sm+iWhsBAez6bKGf1TVTYQ
	UYLQ2vx68hdw4DEGEAZjD+7fT8JfwsLE2ctN9ChBq1/6pycNqt9tpQB/dWBjlMzPbl8JAPfr3Do
	pYFVvxVnZiMpFC5KBUhNfVoGZ4uLufni4V/Bgy3vdKnwJjEZxBwlaluGkvhuTDsrCiY53/oxYto
	I684m114FOy4+sBwThrBHd9qB8PLHm3DLb80cPbSGUEILBI0P14QmvSU97JDdB4elHtrfWMH2kK
	1Xnus+vGTK7iV4dNCpxwIgTfOOfRitbubiMeixXoybIWO2o6xu4ARQMadujr4YLJgHBq35qYVJl
	yQSK5O6XItSv/qw9B6PpTGDVYSNWr2ioUcn1k65blOjWTOPCceEE1WNO5kScCftxHtD2Lk4yVJo
	zXkVU3ynjt565K+5gu0jVyNVSWrAizwhYPzsG5g==
X-Received: by 2002:a05:6830:438e:b0:81e:b1d2:95f with SMTP id 46e09a7af769-8631592c71amr36651267a34.28.1796100135034;
        Mon, 30 Nov 2026 20:42:15 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:54::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690fd36sm25930544a34.20.2026.11.30.20.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:13 -0800 (PST)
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
Subject: [PATCH bpf-next v1 43/73] bpf, x86: Remove the exception boundary
Date: Tue,  1 Dec 2026 05:39:10 +0100
Message-ID: <86ea7ea84710219eeeff436b2297038a711c5641.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7626; i=memxor@gmail.com; h=from:subject:message-id; bh=dGMwYWkZrGFXJHrgPwgFlZbo+UudWpI2d0AgCWHBckw=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb8GZ0B+adlXzem82ZXNcrnGyfnpBXkM2wthi8fElttmB Rus7SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMJGOYkaGzxP159643xNpG13VZ8bQ/p WpkUvnjALLhDauoxzVrOdzGRl+1KmwNzjPTLlx5vXx0vCm5T5qH+KXBioF1y1Oj196qoAPAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

The x86-64 JIT still has the code of the exception boundary, which served
the stack walk of bpf_throw(). A main program that could throw saved r12,
rbx, r13, r14 and r15 in each invocation, used or not, so that the
exception callback could restore them. The callback had a prologue of its
own, which took over rsp and rbp of that frame.

A call of bpf_throw() is a jump to a landing pad now. Each frame leaves
through its own epilogue, and a landing pad of the main program calls the
exception callback like any subprog. Nothing sets exception_boundary and
exception_cb of a program any more.

Remove the code that reads them, and the store to stack_arg_sp_adjust,
which told bpf_throw() where the saved registers are.

The native code does not change: both bits are 0 already.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/x86/net/bpf_jit_comp.c | 95 +++++++------------------------------
 1 file changed, 17 insertions(+), 78 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index e91148abbfbb..aa0d760deeb5 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -33,7 +33,6 @@ void __asan_load8(void *p);
 void __asan_store8(void *p);
 #endif
 
-static bool all_callee_regs_used[4] = {true, true, true, true};
 
 static u8 *emit_code(u8 *ptr, u32 bytes, unsigned int len)
 {
@@ -517,8 +516,7 @@ static void emit_prologue_tail_call(u8 **pprog, bool is_subprog)
  * while jumping to another program
  */
 static void emit_prologue(u8 **pprog, u8 *ip, u32 stack_depth, bool ebpf_from_cbpf,
-			  bool tail_call_reachable, bool is_subprog,
-			  bool is_exception_cb)
+			  bool tail_call_reachable, bool is_subprog)
 {
 	u8 *prog = *pprog;
 
@@ -541,22 +539,8 @@ static void emit_prologue(u8 **pprog, u8 *ip, u32 stack_depth, bool ebpf_from_cb
 			/* Keep the same instruction layout. */
 			emit_nops(&prog, 3);     /* nop3 */
 	}
-	/* Exception callback receives FP as third parameter */
-	if (is_exception_cb) {
-		EMIT3(0x48, 0x89, 0xF4); /* mov rsp, rsi */
-		EMIT3(0x48, 0x89, 0xD5); /* mov rbp, rdx */
-		/* The main frame must have exception_boundary as true, so we
-		 * first restore those callee-saved regs from stack, before
-		 * reusing the stack frame.
-		 */
-		pop_callee_regs(&prog, all_callee_regs_used);
-		pop_r12(&prog);
-		/* Reset the stack frame. */
-		EMIT3(0x48, 0x89, 0xEC); /* mov rsp, rbp */
-	} else {
-		EMIT1(0x55);             /* push rbp */
-		EMIT3(0x48, 0x89, 0xE5); /* mov rbp, rsp */
-	}
+	EMIT1(0x55);             /* push rbp */
+	EMIT3(0x48, 0x89, 0xE5); /* mov rbp, rsp */
 
 	/* X86_TAIL_CALL_OFFSET is here */
 	EMIT_ENDBR();
@@ -848,14 +832,9 @@ static void emit_bpf_tail_call_indirect(struct bpf_prog *bpf_prog,
 	/* Inc tail_call_cnt if the slot is populated. */
 	EMIT4(0x48, 0x83, 0x00, 0x01);            /* add qword ptr [rax], 1 */
 
-	if (bpf_prog->aux->exception_boundary) {
-		pop_callee_regs(&prog, all_callee_regs_used);
+	pop_callee_regs(&prog, callee_regs_used);
+	if (bpf_prog_uses_arena_insns(bpf_prog))
 		pop_r12(&prog);
-	} else {
-		pop_callee_regs(&prog, callee_regs_used);
-		if (bpf_prog_uses_arena_insns(bpf_prog))
-			pop_r12(&prog);
-	}
 
 	/* Pop tail_call_cnt_ptr. */
 	EMIT1(0x58);                              /* pop rax */
@@ -914,14 +893,9 @@ static void emit_bpf_tail_call_direct(struct bpf_prog *bpf_prog,
 	/* Inc tail_call_cnt if the slot is populated. */
 	EMIT4(0x48, 0x83, 0x00, 0x01);                /* add qword ptr [rax], 1 */
 
-	if (bpf_prog->aux->exception_boundary) {
-		pop_callee_regs(&prog, all_callee_regs_used);
+	pop_callee_regs(&prog, callee_regs_used);
+	if (bpf_prog_uses_arena_insns(bpf_prog))
 		pop_r12(&prog);
-	} else {
-		pop_callee_regs(&prog, callee_regs_used);
-		if (bpf_prog_uses_arena_insns(bpf_prog))
-			pop_r12(&prog);
-	}
 
 	/* Pop tail_call_cnt_ptr. */
 	EMIT1(0x58);                                  /* pop rax */
@@ -2528,40 +2502,22 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 
 	emit_prologue(&prog, image, stack_depth,
 		      bpf_prog_was_classic(bpf_prog), tail_call_reachable,
-		      bpf_is_subprog(bpf_prog), bpf_prog->aux->exception_cb);
+		      bpf_is_subprog(bpf_prog));
 
 	bpf_prog->aux->ksym.fp_start = prog - temp - cfi_get_offset();
 	bpf_prog->aux->ksym.fp_end = U32_MAX;
 
-	/* Exception callback will clobber callee regs for its own use, and
-	 * restore the original callee regs from main prog's stack frame.
-	 */
-	if (bpf_prog->aux->exception_boundary) {
-		/* We also need to save r12, which is not mapped to any BPF
-		 * register, as we throw after entry into the kernel, which may
-		 * overwrite r12.
-		 */
+	if (arena_vm_start)
 		push_r12(&prog);
-		push_callee_regs(&prog, all_callee_regs_used);
-	} else {
-		if (arena_vm_start)
-			push_r12(&prog);
-		push_callee_regs(&prog, callee_regs_used);
-	}
+	push_callee_regs(&prog, callee_regs_used);
 
 	/* Compute callee-saved register area size. */
 	callee_saved_size = 0;
-	if (bpf_prog->aux->exception_boundary || arena_vm_start)
+	if (arena_vm_start)
 		callee_saved_size += 8; /* r12 */
-	if (bpf_prog->aux->exception_boundary) {
-		callee_saved_size += 4 * 8; /* rbx, r13, r14, r15 */
-	} else {
-		int j;
-
-		for (j = 0; j < 4; j++)
-			if (callee_regs_used[j])
-				callee_saved_size += 8;
-	}
+	for (i = 0; i < 4; i++)
+		if (callee_regs_used[i])
+			callee_saved_size += 8;
 	/*
 	 * Base offset from rbp for translating BPF outgoing args 7+
 	 * to native offsets. BPF uses negative offsets from r11
@@ -2590,15 +2546,6 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	outgoing_rsp = out_stack_arg_cnt > 1 ? (out_stack_arg_cnt - 1) * 8 : 0;
 	if (arena_sp)
 		outgoing_rsp = out_stack_arg_cnt * 8;
-	/*
-	 * bpf_throw() sees rsp of this frame as it is at a call. The callee-saved
-	 * regs are above the outgoing args, or above r9, which is pushed around
-	 * every call when the stack is private. With BPF_REG_ARENA_SP the slot
-	 * that keeps r9 over calls is between the two.
-	 */
-	if (bpf_prog->aux->exception_boundary)
-		bpf_prog->aux->stack_arg_sp_adjust = outgoing_rsp +
-						     (priv_frame_ptr || arena_sp_save ? 8 : 0);
 	emit_sub_rsp(&prog, outgoing_rsp);
 
 	if (arena_vm_start)
@@ -3437,10 +3384,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 				if (err < 0)
 					return err;
 				ip += err;
-				/*
-				 * Other kfuncs leave rsp alone. bpf_throw() is one of
-				 * them, see stack_arg_sp_adjust.
-				 */
+				/* Other kfuncs leave rsp alone. */
 				arena_sp_args = arena_sp && kfunc_has_stack_args(fm);
 				if (arena_sp_args) {
 					u8 *start = prog;
@@ -3833,14 +3777,9 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 			}
 			/* Deallocate outgoing args 7+ area and the slot of BPF_REG_ARENA_SP. */
 			emit_add_rsp(&prog, outgoing_rsp + (arena_sp_save ? 8 : 0));
-			if (bpf_prog->aux->exception_boundary) {
-				pop_callee_regs(&prog, all_callee_regs_used);
+			pop_callee_regs(&prog, callee_regs_used);
+			if (arena_vm_start)
 				pop_r12(&prog);
-			} else {
-				pop_callee_regs(&prog, callee_regs_used);
-				if (arena_vm_start)
-					pop_r12(&prog);
-			}
 			EMIT1(0xC9);         /* leave */
 			bpf_prog->aux->ksym.fp_ret = proglen + (prog - temp) - cfi_get_offset();
 
-- 
2.53.1-Meta

