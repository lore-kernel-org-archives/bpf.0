Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527220;
	b=joIjjTUnmuQSwrLXZpQrqbUll2uUU2HiUqoqznVCKT/fo0e7+kKwJwDZ7gpuVZTt8yO3
	 PNd3QQFKkTlULy4aZQhyJAHzYzMypGyQDStaqa3Cbse6NQkSlW6IFZ3M5mpc9CyarJ0tW
	 l7sBZ7nCK+pKH7tycHFXcHjbhJtwj9hL7p6eNZnOUXN2q2kxSMKduoarnxc8pcj0zBZeR
	 FtHdarhGmceuF/nAf4JXohD1GTpNqbPtHo9IfZqTlGmARGyjfqZGBVSMuth1KZoRCriQW
	 yNQXQRAE43teILec6AwC1VjFvqGr+ttaDZumjvaZRRNwIDn360Y3WFnGRl59u21PitQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=aYqd7CpRLPBBOTzoHVw9e+3P2Kd5c+dswbtLp1gA098=;
	b=wO+SWtxC9DYCb+G98mZAdRllGV0B5DYII2rpog/4OP4QBiPU6qbOISfCtK020pM7OM/x
	 eYGqnk2gKsLnBs6xfPNKGuFYjxRMwJr3RtxZjpsvSQN6BzKAMU0w/h61YbvfSJ8AUteJ0
	 FbBN4nstybsjAMI34qSJzMoVoN+kbyoQy2SYBwHXjhibtHXc9L8SFRvZ+3oY7VUxYOx3y
	 nQwNMA4asYf/jziKVmNiL94eql8RjSl1qFalij/lww5i+9O0cEAvKzDqnqy+kTmpTJaWr
	 C6F7KIZ7w4PXhh6MpqSGfCTF1B3/YP0g0OjNY566awQkepw7QYZ4JuouKYZlsq7ST3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahCHmubJ;
	arc=none smtp.remote-ip=74.125.227.1
Received: from mail-vs2-f1.google.com (mail-vs2-f1.google.com [74.125.227.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDADA606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDADA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahCHmubJ
Received: by mail-vs2-f1.google.com with SMTP id ada2fe7eead31-754acd5ebe8so1144436137.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527219; x=1798132019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYqd7CpRLPBBOTzoHVw9e+3P2Kd5c+dswbtLp1gA098=;
        b=ahCHmubJ1xFKJNzpQedLKSD319mqG+EKiZW6t70Rd4d74Qp/bQ07YytHFCDoeLjy5i
         CIQcrmSzLn1ir3z6wEymE6YpHC7BjEgxmgZ5hyqrkNJLLp1U+b+9tQ32ytbhLtf4zAvX
         QS49m/g6U8ASQYj+ogrgNSv85AOscpRxkaJeaHWU6fgT7YFpVVVPXw52oefUYWZ9GEL/
         Pu1Z6NGZTq+BS7pcxdFvqiRNAphgSoaXzJr+ZFRFYbXR9ujrEeVChiJ4lYLQosHy5O/Q
         Fy9eIJDgaKGrPb7/5sU18B6nuK/YkenDuNttmBu2dgJTCH5TaS6Cz4zlimORBgzUbPnM
         ILXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527219; x=1798132019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aYqd7CpRLPBBOTzoHVw9e+3P2Kd5c+dswbtLp1gA098=;
        b=lmhNd+6ZxwgX9g3dc8giDmJSkm/VeOl4HvaId6V16u3fY1mxg/5IpXjX6sHPMQ4qMi
         W6fv0WC2udbgYKq2OlQjEX0vPTt71ssn4Mu6cRvYr6aNiVH61bpIFCYQvlJtBkbucpNv
         x84pmMa3q53ZFZYRSRtK5R++wkDaIwa1s9mZgMzcByUnrI9b1r5vhsWp/LvAiYPdlege
         b4kunUeGLDvBH3NJTe85P/blS20R3BR4+RUYJ1utzAyxQJVZEqgzYyiuf1fhf316nevL
         M3K+mBSM3ICY7VnMvZzjLd/+8e4+s02sB8IbHSZRflCgm6k0rUJezP8wRYSdDTkbj2TW
         tPDw==
X-Gm-Message-State: AB4q+uECJkfTUByrZoiCXMSfRPwPuxQ7FXnGFsGBUdHsSCeafHuRGvOB
	WoaiAUeYkex3IGQ4HmyzzmDlQHo/t17iZamD6/1cR7N6B5TVPazlO5DM5WihhW3JQ9o=
X-Gm-Gg: AZFdTZdTEYPQTSMhFsw1fg5u9iU9tcKCgaZw0nRY2HLCvd+pHI6DCmR4/mG6cR6yteM
	2VUjKd0LSrX2xxliMKJEeV6gOVPYdTz12PAPbNG3L6enQdLZ97ndY18I+LXAfcxkggrMh++Xl/L
	ym0rtoWPTWhP9+ZdakqbRJ5IdmElEObg5tk+0W1N2ly3t5raXfznP1sQKbanlrgHmPAhJ7DJIMd
	SWznORsox1IuSsCp0BVuDPG/2rDqkJ7tR32sbXXtnfEzVXgHux5wO6jJ8dX284IThioa1s4LYBr
	jyTaCpm6YNkD5uTmg8FafGG0f9B7JBB1Li/8XJB6/XUhvhYsazRiR3HQZ9nAJ8ynQbFZcgI0PQM
	yVVWgs2TeXdVVKhNeKhy/AyTkPAz1dusMuj5xdSjOhqIz1qYZsWjwg1yVW2avhl6iVgTDX3YAUs
	A5V7QjO8HX3tMH4iakuhY+OrCSH5MCf3ZzcZAFkEJaz4uedCRiBFct+VGb38W2+PaYVO9J+25S2
	TYVCus15QKW4NHFGMTdRueetVlNt4c7+SLSrcESwi0hczbQJGWpfljiKLqUC+xVYEgAi0/PsTAJ
	0Esz5SJmptR9fFEtX0DKo2vQTbgDkH+0hQ/WWBV5eX4xwmAV756E9SFaaYYp7NZLawoJ1dVPBOR
	LOhgWp3tmZoJGXHbHf3wO6Tjc93BxiEe4/gNorREcj1j23LJYAZRv/StJJQ==
X-Received: by 2002:a05:6102:3ec7:b0:7c0:c6e3:3b88 with SMTP id ada2fe7eead31-7dd6c50405fmr1403630137.28.1797527218675;
        Thu, 17 Dec 2026 09:06:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:15::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be08asm48223036d6.2.2026.12.17.09.06.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:58 -0800 (PST)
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
Subject: [PATCH bpf-next v1 08/36] bpf, arm64: Return to the landing pad through a BPF trampoline
Date: Thu, 17 Dec 2026 18:06:10 +0100
Message-ID: <e1fada2180bb50eaba86e6cb64b0da5ef026dc35.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7365; h=from:subject:message-id; bh=eILiyejuRZMio6bNa0rdiH+pZ0ZGHmxYqfHxVrYTmzQ=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTHXtHd0ZG/8mv8x4JXtV9PD5dAeHpevWzGCdI3YoaV0a p4daRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACbCnc/IsO75UfM5HbO/HpoRxM12tr Jv2a7VUfyr1gr9C9ec4ntaVI6RYUKwUnu4XsYBls0p6eFRuqtDK73CInT8W5+Ieab8ysrhBQA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

An fexit or fmod_ret program on a kfunc puts a BPF trampoline between
the program that calls the kfunc and the kfunc: the patched entry of
the kfunc calls the trampoline, which calls the kfunc and, after the
tracing programs, returns to the caller of the kfunc. Such a program on
a function that the kfunc calls puts a trampoline between the kfunc and
that function. When the kfunc faults in arena, bpf_arch_cancel_caller()
meets the trampoline in the walk, stops there as at other BPF code, and
leaves the call alone. An fentry-only trampoline is not in the stack
then: it returns into the traced function before the body of the
function runs.

Such a trampoline first pushes a frame record for the caller of the
traced function, holding the return address that the patched entry
passed in x9, and then one for the function, at the frame pointer of
the trampoline. Its epilogue returns to the address in the caller's
record. The function had not signed that address yet, and the
trampoline pushes nothing to the shadow call stack.

tramp_ret_addr_ptr() returns where that address is, given the frame
pointer of the trampoline. The walk goes on through a trampoline and
remembers that word. If the return address of the call is then read
from it, the trampoline is the kfunc's own, and the address there is
replaced unsigned. The tracing programs still run, since the kfunc
returns to the trampoline as usual; the trampoline then returns to the
landing pad. The trampoline of a function that the kfunc called holds
another address, and the walk passes it like any other frame.

The function graph tracer, fprobes and kretprobes hook the kfunc at its
entry, before the trampoline is called, so the word can hold the
trampoline of a tracer; bpf_ret_addr_word() then leads to the tracer
entry, as for a frame record of the kfunc. A BPF program between the
fault and the call, unlike a trampoline, still stops the walk. A
struct_ops trampoline, which pushes one frame record, is never reached
by this walk: the only code that it calls besides the program enter and
exit helpers is a BPF program, so a fault in arena under it reaches the
frame of that program first, which stops the walk.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c | 54 ++++++++++++++++++++++++++++-------
 1 file changed, 44 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index bb7bd1dda1d8..587f604f8504 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -2208,6 +2208,23 @@ static notrace long bpf_cancel_fixup(u64 lr)
 }
 NOKPROBE_SYMBOL(bpf_cancel_fixup);
 
+/*
+ * A trampoline that runs for a traced function first pushes a frame record for
+ * the caller of the function, with the return address that the patched entry
+ * of the function passed in x9, and then one for the function itself. Its
+ * epilogue returns to the address in the first record. The function had not
+ * signed anything yet, so the address is unsigned.
+ *
+ * Return where that address is, given the frame pointer of the trampoline.
+ */
+static unsigned long *tramp_ret_addr_ptr(unsigned long fp)
+{
+	struct frame_record *record = (struct frame_record *)fp;
+
+	/* the frame pointer points to the second record, the first is right above */
+	return (unsigned long *)&record[1].lr;
+}
+
 /*
  * BPF code called a kernel function, and the exception that is being handled
  * interrupted that function or a function it called. The return address of
@@ -2216,6 +2233,8 @@ NOKPROBE_SYMBOL(bpf_cancel_fixup);
  *  - in the frame record of the called function, signed.
  *  - in x30, which the exception saved, while the called function has not
  *    saved it in its frame record, which a leaf function never does.
+ *  - in the first frame record of an fexit or fmod_ret trampoline of the
+ *    function, see tramp_ret_addr_ptr().
  *
  * A tracer of the function may have put its trampoline there and saved the
  * address in a tracer entry, see bpf_ret_addr_word(). arch_bpf_stack_walk()
@@ -2226,10 +2245,18 @@ struct arena_ret_walk {
 	u64 ret_addr;
 	struct pt_regs *regs;	/* registers saved by the exception */
 	int frames;		/* frames reported since the exception */
+	unsigned long *tramp;	/* where the last trampoline keeps its return address */
 	unsigned long *word;	/* word that @ret_addr was read from */
 	u64 fp;			/* frame pointer reported with @ret_addr */
 };
 
+/* Is @pc in a BPF program, rather than in a trampoline? */
+static bool in_bpf_prog(unsigned long pc)
+{
+	guard(rcu)();
+	return bpf_prog_ksym_find(pc);
+}
+
 static bool arena_ret_walk(void *cookie, u64 ip, u64 sp, u64 bp)
 {
 	struct arena_ret_walk *w = cookie;
@@ -2256,8 +2283,13 @@ static bool arena_ret_walk(void *cookie, u64 ip, u64 sp, u64 bp)
 		w->fp = bp;
 		return false;
 	}
-	/* stop at other BPF code */
-	return !is_bpf_text_address(ip);
+	if (!is_bpf_text_address(ip))
+		return true;
+	/* stop at a BPF program, go on through a trampoline */
+	if (in_bpf_prog(ip))
+		return false;
+	w->tramp = tramp_ret_addr_ptr(bp);
+	return true;
 }
 
 /*
@@ -2266,9 +2298,10 @@ static bool arena_ret_walk(void *cookie, u64 ip, u64 sp, u64 bp)
  * bpf_ret_scs_new(). Return the address of the copy of @old, the return
  * address in the frame record of the called function, or NULL. The copy is
  * among the words below the x18 that the exception saved, one for each frame
- * at most, since assembly functions push nothing. No function in between
- * returns to BPF code, so the first match is the copy. The words are read with
- * get_kernel_nofault(), since KASAN poisons the shadow call stack.
+ * at most, since assembly functions and trampolines push nothing. No function
+ * in between returns to BPF code, so the first match is the copy. The words
+ * are read with get_kernel_nofault(), since KASAN poisons the shadow call
+ * stack.
  */
 static unsigned long *scs_ret_addr_copy(const struct arena_ret_walk *w, unsigned long old)
 {
@@ -2349,11 +2382,12 @@ bool bpf_arch_cancel_caller(u64 ret_addr, u64 sp, u64 bp)
 	target = ret_addr + e->fixup;
 
 	/*
-	 * x30 holds the address unsigned. Where a tracer has put its trampoline,
-	 * write its tracer entry, which is unsigned too, and leave the frame
-	 * record and the shadow call stack alone.
+	 * x30 and the word of a trampoline hold the address unsigned. Where a
+	 * tracer has put its trampoline, write its tracer entry, which is
+	 * unsigned too, and leave the frame record and the shadow call stack
+	 * alone.
 	 */
-	plain = w.word == (unsigned long *)&w.regs->regs[30];
+	plain = w.word == (unsigned long *)&w.regs->regs[30] || w.word == w.tramp;
 	old = READ_ONCE_NOCHECK(*w.word);
 	word = bpf_ret_addr_word(w.word, plain ? old : ptrauth_strip_kernel_insn_pac(old), bp,
 				 ret_addr);
@@ -4162,7 +4196,7 @@ static int prepare_trampoline(struct jit_ctx *ctx, struct bpf_tramp_image *im,
 
 	/* x9 is not set for struct_ops */
 	if (!is_struct_ops) {
-		/* frame for parent function */
+		/* frame for parent function, see tramp_ret_addr_ptr() */
 		emit(A64_PUSH(A64_FP, A64_R(9), A64_SP), ctx);
 		emit(A64_MOV(1, A64_FP, A64_SP), ctx);
 	}
-- 
2.53.1-Meta

