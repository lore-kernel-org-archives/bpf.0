Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100167;
	b=Cuc6PbDnKAjhx0krNydwFsdNzCHN4xpaeH12jM94Nbg2tIfVGADMWpYwD8AS7pAlP8T1
	 LSGU1GzMl6JjxfCNSx450iCEzTsK8IbLeuywqEV1IaWh5jBfnQr47vmsbxxg1/CKiiPSw
	 Dku8+/XWyIUTeV8WPxqK/f/14jz9e42+HV9Af1sKaf/mjjIttWCd6+1wu6PMPzHV1pcLB
	 HPvkFPdI4r1aceCwYIITnlXuhmfMOxV7m9XTvhlT28X8QtAR0TCS6WubDiWvlgVX2jI8F
	 PpgeEdGuHg5sOSaDlUoZ1nItm3Nz/uVaZPIfPbTAKG8STNJ9VofbbZ1w8yZ3NmR35zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=CdkjuAp2h9f2qkbjl77e6oEM+Dydf5eytNaxCH15Dns=;
	b=gsR1usdtylD9qGf1rE8bSjp+bt9S2LZoe3qo5zkffxT0xK4TziuX29eQUbizakBE44ZW
	 kj+JBOuJwonTcV2WOb9J1U5y8Bc/SS9Tb0/rl60PlGa2lUf/MzMALg2NhkxaVB5ekejQD
	 ZWYirz+h4s0j72xUSqnTd/P7V8nuvOewENKO3pP2K84FUqqT/Wpbp3DOb/4kYBvNV0Hbv
	 u4SdlqZsM9Y3Vqmxg4u1y1JqoePQIyBEed1VMzyXFPfgZQiVI+ndgoDbxupfBcLgNG4Zl
	 DXHFAX2j67ffv4JMKh7DZxHdZMI1rRXGPB+IHGZo9o55geB885HT1qKxeVPuIuBcJkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpOwvN7C;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0677606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0677606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpOwvN7C
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862ac6a951dso4925513a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100166; x=1796704966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CdkjuAp2h9f2qkbjl77e6oEM+Dydf5eytNaxCH15Dns=;
        b=xpOwvN7CcPgcmU7Me5WX1ooQTe1xHFUyURyDvFJib0HmAbruOW/tBvNIsJGXTT7qVD
         LjEBWCk+9dPD8WVQjqpdH4Wwuzs9MMRwf0oepiQalhPDcOOdJGt7Ai8Q16qc13AyVJsg
         XzcILed9G8XTt5v9u+8Qb78HMVYmS8jPtAiHwi3APoNmFJzbIN2WEhxOyT54FPRgylkX
         KIz/hQJPbY9qEVolJRYTae7/gJLmw4d0f9lmNKppwTKjq+8lGttq7hPlVp2f7yP2jFLm
         q9k916sVB2NCSXyZ+haqdziBbzwY5MPwQOR5aZxvoFuNBFPDLWaKzKOCm+4jJp88QgLY
         F2hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100166; x=1796704966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CdkjuAp2h9f2qkbjl77e6oEM+Dydf5eytNaxCH15Dns=;
        b=J8Tq5ASwkuvkOVuv6Y6vNs8YVNhYx20EsHSf/IUkBat1aTm3LCptu/1E5nT43zYyMj
         kPUm8UY3sRQ6Co8OQahtUHsP/6mhg6bj1KDvf/6SjLImsW0TWR3fVVWsBMte1A0AJ/HQ
         v17/KT48wl3Wh/ss+Vx03dJFpw46ceVxdGEGFMGaNRaKfwULX7c5qifwiKF9SewdbXi7
         fJDh61bTNHaiwzQy4mNP0e4E6DpCcjWjGgjL5tgY56TwckcZnysti9aMuWipuyaSWyia
         JFQIdBep7SZX4ee7T8qdID6l2wu7QqMeBcQHunHZJCi3/oXsWYgT/rq+BRYTKINEUSvN
         aS7g==
X-Gm-Message-State: APuU4Z+3+kvVRlkF04cZHzTbTpgqVWOG7OVboUUdNT0pxZinrl6173sh
	9MWtew6j56pC5hpfyqX6QYUf75sUuF7CAaR9zivJvdCjhwEVRGnEkpcWMlxweR0gZEo=
X-Gm-Gg: AZFdTZcwhe0hO1+FRnsa9jEreleInCCFsIawZXCZo2If6wDz99MfrJDxIKscneD6J+c
	MQf3JBqizBYTa3HINsD/lVnoaQH0BB2N78SvN3hXoKguJpPkjXBVoVVSB2RBNMESRzmcEDAqh18
	A0xX2bJ0Wx+hipRZud+ii/riRQQwmQNdQF4r+hL3Bxz9E33nkT5NxYgR86z5AbpnKXnaSxZK5Vu
	Jg2IGU5E6yiAvWBhY1R8w3jLE3PFOO2hE0Zw5JGcUJMzoJvtG2oMHfzEaa3wPJKWgyVBoCYxr+R
	NOMS1AeB9j0hDuf2FiVZ85Vei+qaGns9YAh6oWL2STWbdV641c3llxnV71iMyWIz1FtuoNiyi6k
	gpD1L3AJ1M2qpgBTRCj6gtHYU/vqpN62gSj0i3ItrIAhpdxPOl6IJpxCyOyvGdG0dhVelll+xfe
	LjFJVgTBJ0KQUlzcLUgACidGJcgFxMp3Wm85TxBYPzBt/Uhisa+ODqYTo+F+BXKJYcwMvhuJ7sf
	l/P2E5JKci2WScxxhKD7XMnjGD5wE8EYwJl1Q3bDaM4MQPj9TYi9OHwnij+SwhZx6DenUm7qbaV
	ODLngpI/7VmwqVsCcKHmhYY2pb/KWION9mb3nMQZxnNgUwfFeTJxDcL/NgW1Y+7jiiePUXFe6Wx
	rDUa+iZ1Ty1Kq5P12qoEYJALTKfZLhVopgLUG
X-Received: by 2002:a05:6808:30a6:b0:571:7119:5855 with SMTP id 5614622812f47-57a0a4079b4mr41412298b6e.52.1796100165508;
        Mon, 30 Nov 2026 20:42:45 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:56::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31928e6dsm25631837b6e.2.2026.11.30.20.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:43 -0800 (PST)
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
Subject: [PATCH bpf-next v1 53/73] bpf: Give the unwind label of a helper a second way in
Date: Tue,  1 Dec 2026 05:39:20 +0100
Message-ID: <8880338a36e9af1e3ce6bd5b94ae675f70c62bdf.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=23526; h=from:subject:message-id; bh=htRK1+Qd2iAJx+GU0XnMzpYvs9/8asOb6OG4cg7Bwks=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb9GfWPd9yqdDf73/9ipvtcTKtsuGuZH6DX17Xyz4Jbdx 3645HaUsDGJcDLJiiiwl//cxGZ+o/B1ou4wbZg4rE8gQBi5OAZjIzkmMDCdu+BjrlOrZPTNNKbyoJb Hz+2mLhTPOfc7WubnWypv71HeGf7Yz9Db9z9lwj78lQr8psWanhtYZXfcnq5ufrZ8475y4IjsA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently the unwind label of a helper serves unwind_exit only: the
helper releases what it holds and leaves to the unwind_goto after its own
call. A callback that leaves with cancel_exit needs the same label, but
the helper then has to leave to the cancel_goto after its call, or the
cancellation would come out in a landing pad of the program. So the
helper has to learn which insn its callback left with.

A flag in a register cannot tell it, because the helper is the C frame in
which such a flag is lost. bpf_for_each_map_elem() calls the op of the
map, which calls the callback, and what the op leaves in a register after
its own unwind label is up to the compiler. The exception table cannot
name a second label either, because a return address has one entry.

Tell the helper the way a caller is told, by the address that the
callback returns to. The exception table entry of bpf_call_cb() now
points to a stub with two entry points, BPF_CB_PAD_OFF and
BPF_CB_CANCEL_OFF bytes from its start. On x86-64 the stub is:

	nop
	clc			<- unwind_exit returns here
	jnc 1f
	stc			<- cancel_exit returns here
  1:	sbb %ecx, %ecx		   kind: 0 if the carry flag is clear
	jmp <unwind label>

bpf_call_cb() returns the result in a new argument, kind, and
bpf_unwind_leave(kind) looks up the target of the same kind for the
return address of the helper, with bpf_cancel_target() if kind is not 0.
The stub is out of line and computes kind in rcx, which the call clobbers
anyway, so the helper pays nothing for it when the callback returns. On
arm64 each entry point branches to a C label of its own that sets kind,
so that no register has to carry it.

bpf_for_each_map_elem() is two C frames. The op of the map leaves with
bpf_unwind_leave(kind), which takes it to the matching entry point in the
helper, and the helper leaves with the same kind. Only R0 of the callback
gets through a helper, so no code may read R2 after the call of a helper
as a value of the callback.

When the callback returns, the helpers run the same code as before on
x86-64 with clang, with two exceptions: bpf_for_each_map_elem() is
shorter, and bpf_find_vma() pays five more pushes and pops per call for
fewer loads and stores. Nothing enters the second entry point yet. The
verifier emits no cancel_exit, and the lookup of both JITs still returns
the start of the stub, which runs into the first entry point.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_unwind.h | 103 +++++++++++++++++++++++++++----------
 kernel/bpf/arraymap.c      |   8 +--
 kernel/bpf/bpf_iter.c      |  15 +++---
 kernel/bpf/hashtab.c       |  17 +++---
 kernel/bpf/helpers.c       |  11 ++--
 kernel/bpf/ringbuf.c       |  17 +++---
 kernel/bpf/task_iter.c     |  10 ++--
 7 files changed, 114 insertions(+), 67 deletions(-)

diff --git a/include/linux/bpf_unwind.h b/include/linux/bpf_unwind.h
index 2a3bb47e2b10..10cef80cfb86 100644
--- a/include/linux/bpf_unwind.h
+++ b/include/linux/bpf_unwind.h
@@ -6,18 +6,20 @@
  * The unwind label of a helper, which the identifiers call a pad.
  *
  * A helper that calls a callback is a C frame between the callback and the BPF code that called
- * the helper. For the callback to leave with unwind_exit, the helper calls it with bpf_call_cb()
- * and names a label, at which it continues when the callback does not return:
+ * the helper. For the callback to leave with unwind_exit or cancel_exit, the helper calls it with
+ * bpf_call_cb() and names a label, at which it continues when the callback does not return:
  *
- *		bpf_call_cb(cb, a1, a2, a3, a4, a5, r0, unwound);
+ *		bpf_call_cb(cb, a1, a2, a3, a4, a5, r0, kind, unwound);
  *		...
  *	unwound:
  *		rcu_read_unlock();		<- the helper releases what it holds
- *		bpf_unwind_leave();		<- and returns to the unwind_goto after its own
- *		return r0;			   call, with R0 of the callback alone
+ *		bpf_unwind_leave(kind);		<- and returns to the unwind_goto or cancel_goto
+ *		return r0;			   after its own call, with R0 of the callback alone
  *
- * The return address of the callback has an exception table entry, EX_TYPE_BPF, for the label.
- * unwind_exit of the callback finds the entry with bpf_unwind_target() and returns there.
+ * The return address of the callback has an exception table entry, EX_TYPE_BPF, that points to a
+ * stub with two entry points. unwind_exit returns to the one at BPF_CB_PAD_OFF and cancel_exit to
+ * the one at BPF_CB_CANCEL_OFF, see bpf_unwind_target() and bpf_cancel_target(). The stub sets
+ * 'kind' and jumps to the label. It is out of line, so a callback that returns costs nothing.
  *
  * A function with an unwind label must be:
  *  - noinline. bpf_unwind_leave() rewrites the return address of the function that it is in, so
@@ -83,6 +85,15 @@
 #define BPF_KCFI_CHECK(type)
 #endif
 
+/*
+ * The offsets of the two entry points in the stub. unwind_exit returns after a nop. A stack walk
+ * looks up the insn before a return address, and for a sample that is taken while the callback
+ * returns to the stub that has to be an insn of the stub. cancel_exit returns after the clc and
+ * the jnc.
+ */
+#define BPF_CB_PAD_OFF		1
+#define BPF_CB_CANCEL_OFF	4
+
 /*
  * The registers that the call clobbers are outputs, so that the compiler uses none of them for
  * another operand. r0 is rax after the call and at the label: the outputs of an asm goto are
@@ -90,8 +101,15 @@
  * before the call, never after it, so the return address stays the byte after the call. The
  * arguments are evaluated before the register variables are set, because a call among them,
  * instrumentation included, would clobber the variables.
+ *
+ * The stub is in a subsection after the code, where nothing falls into it. unwind_exit returns
+ * after the nop at 4, with the carry flag clear from there on. cancel_exit returns to 5, which
+ * sets the flag. sbb turns the flag into 'kind', in rcx, which the call clobbers anyway. objtool
+ * reaches 4 through the exception table and 5 as the fall-through of the jnc, although the jnc
+ * is always taken. The jnc is spelled in bytes so that its length does not depend on the
+ * assembler.
  */
-#define __bpf_call_cb(type, fn, a1, a2, a3, a4, a5, r0, unwound)		\
+#define __bpf_call_cb(type, fn, a1, a2, a3, a4, a5, r0, kind, unwound)		\
 do {										\
 	u64 __f = (u64)(long)(fn), __1 = (u64)(long)(a1), __2 = (u64)(long)(a2),	\
 	    __3 = (u64)(long)(a3), __4 = (u64)(long)(a4), __5 = (u64)(long)(a5);	\
@@ -99,13 +117,21 @@ do {										\
 	register u64 __a5 asm("r8") = __5;					\
 	register u64 __c5 asm("r8");						\
 	register u64 __c11 asm("r11");						\
-	u64 __c1, __c2, __c3, __c4;						\
+	u64 __c1, __c2, __c3;							\
 										\
 	asm_goto_output(BPF_KCFI_CHECK(type)					\
 		 "	" CALL_NOSPEC "\n"					\
 		 "1:\n"								\
-		 _ASM_EXTABLE_TYPE(1b, %l[unwound], EX_TYPE_BPF)		\
-		 : "=a"(r0), "=D"(__c1), "=S"(__c2), "=d"(__c3), "=c"(__c4),	\
+		 "	.subsection 1\n"					\
+		 "4:	nop\n"							\
+		 "	clc\n"							\
+		 "	.byte 0x73, 0x01\n"	/* jnc 6f */			\
+		 "5:	stc\n"							\
+		 "6:	sbb %%ecx, %%ecx\n"					\
+		 "	jmp %l[" __stringify(unwound) "]\n"			\
+		 "	.previous\n"						\
+		 _ASM_EXTABLE_TYPE(1b, 4b, EX_TYPE_BPF)				\
+		 : "=a"(r0), "=D"(__c1), "=S"(__c2), "=d"(__c3), "=c"(kind),	\
 		   "=r"(__c5), "=r"(__c11)					\
 		 : [thunk_target] "r"(__fn), "D"(__1), "S"(__2), "d"(__3),	\
 		   "c"(__4), "r"(__a5)						\
@@ -115,17 +141,18 @@ do {										\
 
 /*
  * Make the function that this is inlined into return to the target of the unwind_goto after its
- * call. The return address is the word below the canonical frame address. Nothing checks that a
- * target was found: after 'unwind_goto +0' the target is the return address itself, because the
- * JIT emits no code for unwind_goto.
+ * call, or of the cancel_goto if @kind, which the stub of bpf_call_cb() set, is not 0. The return
+ * address is the word below the canonical frame address. Nothing checks that a target was found:
+ * after 'unwind_goto +0' the target is the return address itself, because the JIT emits no code
+ * for unwind_goto.
  * The store is the last thing before the return, into the frame of the function itself, so a
  * compiler may take it for a dead store. Hence WRITE_ONCE().
  */
-static __always_inline void bpf_unwind_leave(void)
+static __always_inline void bpf_unwind_leave(u64 kind)
 {
 	unsigned long *slot = (unsigned long *)__builtin_dwarf_cfa() - 1;
 
-	WRITE_ONCE(*slot, bpf_unwind_target(*slot));
+	WRITE_ONCE(*slot, kind ? bpf_cancel_target(*slot) : bpf_unwind_target(*slot));
 }
 
 #elif defined(CONFIG_ARM64) && defined(CONFIG_CC_HAS_ASM_GOTO_OUTPUT)
@@ -166,15 +193,23 @@ static __always_inline void bpf_unwind_leave(void)
 #define BPF_CB_CLOBBER_X18	"x18",
 #endif
 
+/* The offsets of the two entry points in the stub: the second one is two insns in */
+#define BPF_CB_PAD_OFF		0
+#define BPF_CB_CANCEL_OFF	8
+
 /*
  * r0 is x0, which only a register variable can name, and gcc does not keep such a variable across
  * a call. KCOV puts a call at the head of each block, and an asm goto ends its block, so C code
  * after it would read x0 too late on either edge. So the assembly moves x0 to r0 itself, after
- * the call and where unwind_exit returns to, out of line. For the same reason the arguments are
- * evaluated before the register variables are set.
+ * the call and at both entry points. For the same reason the arguments are evaluated before the
+ * register variables are set.
+ * unwind_exit returns to 3 and cancel_exit to 4. Each branches to a C label of its own that sets
+ * 'kind'. A register for it would have to be one that the call keeps, and the helper would save
+ * that register also when the callback returns.
  */
-#define __bpf_call_cb(type, fn, a1, a2, a3, a4, a5, r0, unwound)		\
+#define __bpf_call_cb(type, fn, a1, a2, a3, a4, a5, r0, kind, unwound)		\
 do {										\
+	__label__ __prog, __cancel;						\
 	u64 __f = (u64)(long)(fn), __1 = (u64)(long)(a1), __2 = (u64)(long)(a2),	\
 	    __3 = (u64)(long)(a3), __4 = (u64)(long)(a4), __5 = (u64)(long)(a5);	\
 	register u64 __fn asm("x15") = __f;					\
@@ -195,7 +230,9 @@ do {										\
 		 "1:	mov %[ret], x0\n"					\
 		 "	.subsection 1\n"					\
 		 "3:	mov %[ret], x0\n"					\
-		 "	b %l[" __stringify(unwound) "]\n"			\
+		 "	b %l[__prog]\n"						\
+		 "4:	mov %[ret], x0\n"					\
+		 "	b %l[__cancel]\n"					\
 		 "	.previous\n"						\
 		 __ASM_EXTABLE_RAW("1b", "3b", __stringify(EX_TYPE_BPF), "0")	\
 		 : [ret] "=r"(r0), "=r"(__c0), "=r"(__c1), "=r"(__c2),		\
@@ -204,7 +241,14 @@ do {										\
 		   "r"(__a4)							\
 		 : "x5", "x6", "x7", "x8", "x9", "x10", "x11", "x12", "x13",	\
 		   "x14", "x16", "x17", BPF_CB_CLOBBER_X18 "x30", "memory", "cc"	\
-		 : unwound);							\
+		 : __prog, __cancel);						\
+	break;									\
+__prog:										\
+	(kind) = 0;								\
+	goto unwound;								\
+__cancel:									\
+	(kind) = 1;								\
+	goto unwound;								\
 } while (0)
 
 /*
@@ -224,12 +268,12 @@ do {										\
  * 20 pushes first, so the copy is plain. The copy is read and written in assembly, because KASAN
  * poisons the shadow call stack.
  */
-static __always_inline void bpf_unwind_leave(void)
+static __always_inline void bpf_unwind_leave(u64 kind)
 {
 	unsigned long *slot = (unsigned long *)__builtin_frame_address(0) + 1;
 	unsigned long old = *slot;
 	unsigned long from = ptrauth_strip_kernel_insn_pac(old);
-	unsigned long to = bpf_unwind_target(from), sig = to;
+	unsigned long to = kind ? bpf_cancel_target(from) : bpf_unwind_target(from), sig = to;
 
 	WARN_ON_ONCE(to == from);
 #ifdef CONFIG_ARM64_PTR_AUTH_KERNEL
@@ -260,20 +304,23 @@ static __always_inline void bpf_unwind_leave(void)
 
 #else
 
-#define BPF_HAS_CB_PADS 0
+#define BPF_HAS_CB_PADS		0
+#define BPF_CB_PAD_OFF		0
+#define BPF_CB_CANCEL_OFF	0
 
 #define BPF_CB_PAD_TYPE(name, type)
 
-#define __bpf_call_cb(type, fn, a1, a2, a3, a4, a5, r0, unwound)		\
+#define __bpf_call_cb(type, fn, a1, a2, a3, a4, a5, r0, kind, unwound)		\
 do {										\
 	(r0) = ((bpf_callback_t)(void *)(fn))((u64)(long)(a1), (u64)(long)(a2),	\
 					      (u64)(long)(a3), (u64)(long)(a4),	\
 					      (u64)(long)(a5));			\
+	(kind) = 0;								\
 	if (0)									\
 		goto unwound;							\
 } while (0)
 
-static __always_inline void bpf_unwind_leave(void)
+static __always_inline void bpf_unwind_leave(u64 kind)
 {
 }
 
@@ -285,7 +332,7 @@ static __always_inline void bpf_unwind_leave(void)
  */
 BPF_CB_PAD_TYPE(__bpf_callback_fn, typeof(*(bpf_callback_t)0));
 
-#define bpf_call_cb(fn, a1, a2, a3, a4, a5, r0, unwound)			\
-	__bpf_call_cb(__bpf_callback_fn, fn, a1, a2, a3, a4, a5, r0, unwound)
+#define bpf_call_cb(fn, a1, a2, a3, a4, a5, r0, kind, unwound)			\
+	__bpf_call_cb(__bpf_callback_fn, fn, a1, a2, a3, a4, a5, r0, kind, unwound)
 
 #endif /* _LINUX_BPF_UNWIND_H */
diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
index 15e9a18b4ec6..b0becb2abbd4 100644
--- a/kernel/bpf/arraymap.c
+++ b/kernel/bpf/arraymap.c
@@ -807,7 +807,7 @@ static noinline notrace long bpf_for_each_array_elem(struct bpf_map *map, bpf_ca
 	u32 i, key, num_elems = 0;
 	struct bpf_array *array;
 	bool is_percpu;
-	u64 ret = 0;
+	u64 ret = 0, kind;
 	void *val;
 
 	cant_migrate();
@@ -824,7 +824,7 @@ static noinline notrace long bpf_for_each_array_elem(struct bpf_map *map, bpf_ca
 			val = array_map_elem_ptr(array, i);
 		num_elems++;
 		key = i;
-		bpf_call_cb(callback_fn, map, &key, val, callback_ctx, 0, ret, unwound);
+		bpf_call_cb(callback_fn, map, &key, val, callback_ctx, 0, ret, kind, unwound);
 		/* return value: 0 - continue, 1 - stop and return */
 		if (ret)
 			break;
@@ -833,8 +833,8 @@ static noinline notrace long bpf_for_each_array_elem(struct bpf_map *map, bpf_ca
 	return num_elems;
 
 unwound:
-	/* The callback left with unwind_exit: nothing to drop here */
-	bpf_unwind_leave();
+	/* The callback left with unwind_exit or cancel_exit. Nothing is held here. */
+	bpf_unwind_leave(kind);
 	return ret;
 }
 NOKPROBE_SYMBOL(bpf_for_each_array_elem);
diff --git a/kernel/bpf/bpf_iter.c b/kernel/bpf/bpf_iter.c
index 57e1800a5741..350082f66da5 100644
--- a/kernel/bpf/bpf_iter.c
+++ b/kernel/bpf/bpf_iter.c
@@ -760,14 +760,15 @@ BPF_CALL_x(4, noinline notrace, bpf_for_each_map_elem, struct bpf_map *, map, vo
 	   void *, callback_ctx, u64, flags)
 {
 #if BPF_HAS_CB_PADS
-	u64 ret;
+	u64 ret, kind;
 
 	__bpf_call_cb(__bpf_for_each_op, map->ops->map_for_each_callback, map, callback_fn,
-		      callback_ctx, flags, 0, ret, unwound);
+		      callback_ctx, flags, 0, ret, kind, unwound);
 	return ret;
 
 unwound:
-	bpf_unwind_leave();
+	/* The map function left the way the callback did, and so does the helper */
+	bpf_unwind_leave(kind);
 	return ret;
 #else
 	/* The fallback of __bpf_call_cb() calls through bpf_callback_t, and kCFI would trap */
@@ -790,7 +791,7 @@ BPF_CALL_x(4, noinline notrace, bpf_loop, u32, nr_loops, void *, callback_fn, vo
 	   u64, flags)
 {
 	bpf_callback_t callback = (bpf_callback_t)callback_fn;
-	u64 ret;
+	u64 ret, kind;
 	u32 i;
 
 	/* Note: these safety checks are also verified when bpf_loop
@@ -803,7 +804,7 @@ BPF_CALL_x(4, noinline notrace, bpf_loop, u32, nr_loops, void *, callback_fn, vo
 		return -E2BIG;
 
 	for (i = 0; i < nr_loops; i++) {
-		bpf_call_cb(callback, i, callback_ctx, 0, 0, 0, ret, unwound);
+		bpf_call_cb(callback, i, callback_ctx, 0, 0, 0, ret, kind, unwound);
 		/* return value: 0 - continue, 1 - stop and return */
 		if (ret)
 			return i + 1;
@@ -812,8 +813,8 @@ BPF_CALL_x(4, noinline notrace, bpf_loop, u32, nr_loops, void *, callback_fn, vo
 	return i;
 
 unwound:
-	/* The callback left with unwind_exit: the loop is over, and so is the helper */
-	bpf_unwind_leave();
+	/* The callback left with unwind_exit or cancel_exit. Nothing is held here. */
+	bpf_unwind_leave(kind);
 	return ret;
 }
 NOKPROBE_SYMBOL(bpf_loop);
diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 690f5ad80cc8..3117339da751 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -2530,7 +2530,7 @@ static noinline notrace long bpf_for_each_hash_elem(struct bpf_map *map, bpf_cal
 	struct bucket *b;
 	void *key, *val;
 	bool is_percpu;
-	u64 ret = 0;
+	u64 ret = 0, kind;
 
 	cant_migrate();
 
@@ -2557,7 +2557,8 @@ static noinline notrace long bpf_for_each_hash_elem(struct bpf_map *map, bpf_cal
 				val = htab_elem_value(elem, map->key_size);
 			}
 			num_elems++;
-			bpf_call_cb(callback_fn, map, key, val, callback_ctx, 0, ret, unwound);
+			bpf_call_cb(callback_fn, map, key, val, callback_ctx, 0, ret, kind,
+				    unwound);
 			/* return value: 0 - continue, 1 - stop and return */
 			if (ret) {
 				rcu_read_unlock();
@@ -2570,9 +2571,9 @@ static noinline notrace long bpf_for_each_hash_elem(struct bpf_map *map, bpf_cal
 	return num_elems;
 
 unwound:
-	/* The callback left with unwind_exit, inside the RCU section of the bucket */
+	/* The callback left with unwind_exit or cancel_exit: leave the RCU section of the bucket */
 	rcu_read_unlock();
-	bpf_unwind_leave();
+	bpf_unwind_leave(kind);
 	return ret;
 }
 NOKPROBE_SYMBOL(bpf_for_each_hash_elem);
@@ -3436,7 +3437,7 @@ static noinline notrace long bpf_each_rhash_elem(struct bpf_map *map, bpf_callba
 	void *prev_key = NULL;
 	struct rhtab_elem *elem;
 	int num_elems = 0;
-	u64 ret = 0;
+	u64 ret = 0, kind;
 
 	cant_migrate();
 
@@ -3454,7 +3455,7 @@ static noinline notrace long bpf_each_rhash_elem(struct bpf_map *map, bpf_callba
 			break;
 		num_elems++;
 		bpf_call_cb(callback_fn, map, elem->data, rhtab_elem_value(elem, map->key_size),
-			    callback_ctx, 0, ret, unwound);
+			    callback_ctx, 0, ret, kind, unwound);
 		if (ret)
 			break;
 
@@ -3465,9 +3466,9 @@ static noinline notrace long bpf_each_rhash_elem(struct bpf_map *map, bpf_callba
 	return num_elems;
 
 unwound:
-	/* The callback left with unwind_exit, under RCU */
+	/* The callback left with unwind_exit or cancel_exit: leave the RCU section */
 	rcu_read_unlock();
-	bpf_unwind_leave();
+	bpf_unwind_leave(kind);
 	return ret;
 }
 NOKPROBE_SYMBOL(bpf_each_rhash_elem);
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 1c637c70b1da..a06ad655ac6e 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -2846,7 +2846,7 @@ static __always_inline long __bpf_rbtree_add(struct bpf_rb_root *root,
 	struct rb_node *parent = NULL, *n = &node->rb_node;
 	bpf_callback_t cb = (bpf_callback_t)less;
 	bool leftmost = true;
-	u64 r0;
+	u64 r0, kind;
 
 	/* node->owner != NULL implies !RB_EMPTY_NODE(n), no need to separately
 	 * check the latter
@@ -2859,7 +2859,7 @@ static __always_inline long __bpf_rbtree_add(struct bpf_rb_root *root,
 
 	while (*link) {
 		parent = *link;
-		bpf_call_cb(cb, node, parent, 0, 0, 0, r0, unwound);
+		bpf_call_cb(cb, node, parent, 0, 0, 0, r0, kind, unwound);
 		if (r0) {
 			link = &parent->rb_left;
 		} else {
@@ -2875,13 +2875,12 @@ static __always_inline long __bpf_rbtree_add(struct bpf_rb_root *root,
 
 unwound:
 	/*
-	 * The comparator left with unwind_exit. The node is not in the tree, and
-	 * the caller has let go of it: unlink it for whoever else holds it, as
-	 * bpf_rb_root_free() does, and drop it, as the error path above does.
+	 * The comparator left with unwind_exit or cancel_exit, and the program has given up the
+	 * node. Clear the owner, so that others who hold the node can add it again, and drop it.
 	 */
 	smp_store_release(&node->owner, NULL);
 	__bpf_obj_drop_impl((void *)n - off, rec, false);
-	bpf_unwind_leave();
+	bpf_unwind_leave(kind);
 	return r0;
 }
 
diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index 4aa7c78a6b6e..f3c16a464c71 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -822,7 +822,8 @@ BPF_CALL_x(4, noinline notrace, bpf_user_ringbuf_drain, struct bpf_map *, map,
 	long samples, discarded_samples = 0, ret = 0;
 	bpf_callback_t callback = (bpf_callback_t)callback_fn;
 	u64 wakeup_flags = BPF_RB_NO_WAKEUP | BPF_RB_FORCE_WAKEUP;
-	bool unwound = false;
+	/* 0, or how the callback left: 1 after unwind_exit, 2 after cancel_exit */
+	u64 kind, unwound = 0;
 	int busy = 0;
 
 	if (unlikely(flags & ~wakeup_flags))
@@ -854,17 +855,15 @@ BPF_CALL_x(4, noinline notrace, bpf_user_ringbuf_drain, struct bpf_map *, map,
 		}
 
 		bpf_dynptr_init(&dynptr, sample, BPF_DYNPTR_TYPE_LOCAL, 0, size);
-		bpf_call_cb(callback, &dynptr, callback_ctx, 0, 0, 0, ret, unwound_at);
+		bpf_call_cb(callback, &dynptr, callback_ctx, 0, 0, 0, ret, kind, unwound_at);
 		if (0) {
 unwound_at:
 			/*
-			 * The callback left with unwind_exit. The sample is
-			 * consumed and counted like after a return, so that
-			 * the wakeup below is sent for it, and the helper
-			 * leaves through the door below, as the error paths
-			 * do, with the r0 of the callback.
+			 * The callback left with unwind_exit or cancel_exit. Consume and count the
+			 * sample as after a return, so that the wakeup is sent for it, then leave
+			 * the way the error paths do.
 			 */
-			unwound = true;
+			unwound = 1 + !!kind;
 		}
 		__bpf_user_ringbuf_sample_release(rb, size, flags);
 		if (unwound) {
@@ -885,7 +884,7 @@ BPF_CALL_x(4, noinline notrace, bpf_user_ringbuf_drain, struct bpf_map *, map,
 	else if (!(flags & BPF_RB_NO_WAKEUP) && samples > 0)
 		irq_work_queue(&rb->work);
 	if (unwound)
-		bpf_unwind_leave();
+		bpf_unwind_leave(unwound - 1);
 	return ret;
 }
 NOKPROBE_SYMBOL(bpf_user_ringbuf_drain);
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 3480f6d9f648..4ee51743d539 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -763,7 +763,7 @@ BPF_CALL_x(5, noinline notrace, bpf_find_vma, struct task_struct *, task, u64, s
 	bool __maybe_unused mmput_needed = false;
 	struct mm_struct *mm;
 	int ret = -ENOENT;
-	u64 r0;
+	u64 r0, kind;
 
 	if (flags)
 		return -EINVAL;
@@ -817,7 +817,7 @@ BPF_CALL_x(5, noinline notrace, bpf_find_vma, struct task_struct *, task, u64, s
 		 * verifier checks it as an RCU read-side critical section.
 		 */
 		rcu_read_lock();
-		bpf_call_cb(callback_fn, task, vma, callback_ctx, 0, 0, r0, unwound);
+		bpf_call_cb(callback_fn, task, vma, callback_ctx, 0, 0, r0, kind, unwound);
 		rcu_read_unlock();
 		ret = 0;
 	}
@@ -831,8 +831,8 @@ BPF_CALL_x(5, noinline notrace, bpf_find_vma, struct task_struct *, task, u64, s
 
 unwound:
 	/*
-	 * The callback left with unwind_exit, under the mmap lock and in the
-	 * RCU section. The way out is the same as after a return.
+	 * The callback left with unwind_exit or cancel_exit. Leave the RCU section, drop the mmap
+	 * lock and put the mm, as after a return.
 	 */
 	rcu_read_unlock();
 	bpf_mmap_unlock_mm(work, mm);
@@ -840,7 +840,7 @@ BPF_CALL_x(5, noinline notrace, bpf_find_vma, struct task_struct *, task, u64, s
 	if (mmput_needed)
 		mmput_async(mm);
 #endif
-	bpf_unwind_leave();
+	bpf_unwind_leave(kind);
 	return r0;
 }
 NOKPROBE_SYMBOL(bpf_find_vma);
-- 
2.53.1-Meta

