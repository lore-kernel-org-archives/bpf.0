Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100011;
	b=qQtHPMBJmb901ceRlgo5s43Q9sSDHjWNVQHiQMYNO6flDRRfp00ctnS+7PFGU+cdHBKb
	 vTiiLcXUOAOVfEhgPpEnGrHw9TH3BznH1+OL6ExHgkV4yoH2BC1S1oypnQCRMxLiUaVZQ
	 uLhbOcswikdZZPb/Kcxi+M4FMGfXDCCfvRRnnzQm00LGqvVy0OvwCyKlOsq6S8EN9GiAw
	 YTTdZemfkv2s8OLmVcaC3JzFBxxuU1tCS1WKvW66UgCXAf0vxRiL+/rCPzR0hx7DdnQH5
	 w3ANR9JeQh47Wa/eVWBC86eBYbzfsMulZB3v8wX9yfTH36mVQ4Bm+i2wjx/YVbPPD9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=LDmJogdjnnEhrkE4M2f+uwYeR+tO2fBY3ZVpi6A3OUs=;
	b=Zh8y33SabCRXbcAXYArZ+/8874tjQvDXiHFbESUzNrNroUbF7eLFGRDH0JAbLzHHa47J
	 qd9x5kUy1XNJzYZEOcZXQEoXvGLaO7MAMtFGc9l09Tnv8SfufPtlk9cMiYed/2G0bxPto
	 Z//P8Pg6MiTvRxuU3j2GWCeUHqRz2E91cwbalRguvTHJTNSmExjZl+3uj2K4kTXP3RRWK
	 zEh8Mbdwgna6sULf/c3785ucLIQ5aJgMIVexjmVIxmJBnJQGSA0Qi0MKxqRtCBSelNTI4
	 aI+7s/Ko1lJM9YPpVotcgTYs9e16EN7HZFLYDFz94nlpgAAh2+GP8zVfEQ3iaTDpg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6oA5DH4;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD81606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6oA5DH4
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b7aac1211so2140273eaf.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100009; x=1796704809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDmJogdjnnEhrkE4M2f+uwYeR+tO2fBY3ZVpi6A3OUs=;
        b=b6oA5DH4/Bxrr9KQdTmljocs5+0i2is7UPQlwxQ2pBxKWidifO/XLF8sq9nlLGriqB
         79oNlEXcHiCvusBL8KNnqK11V/rfXj0CESqF1CLw9yZbt7I/vk95d/1mm54614+0uzV0
         QO5wm38p1UOh8a16+YY4zLpwogoC7jl9cFmOBK1p5J1aI6ZfqzgTFFynt72BZ+v6ml72
         H5yFj6Xmiy++weUQ+tw7wwPfDUBFwUDZdbqmNj3EcpHCxrR5fFLgXvmByXp6XgoNlKIE
         QgN68xHREr2jbDSeI9r2nupoNRXu9MW4A+WaH2jjipFj+m70jhk2dokDReiCIfChkyBH
         ifng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100009; x=1796704809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDmJogdjnnEhrkE4M2f+uwYeR+tO2fBY3ZVpi6A3OUs=;
        b=PqdNVr4OkUk43KXltS5CyN0H7qNOssgia2y49ikMZ6zEC8Jqxsvq+VHEzRQxIkcynv
         XT5Qt+sf9+NIuESCcAQPAOx2dtKC24hKHIR8WkiVAphOi+kL/KDsI2osY4WGmVXsuiro
         ElxFxeP47SiWpDVHnkcivfhJUYX/TP/0QEfodE7SCPIF7mudxyMPgRHKuowV2u4Ldacw
         kjuq8CQUsjhf98MfDAiGjqFjbmp2vuIv7BwY6apUaQ6a9sYdYR5LDuEy2fSQrtbsHaeK
         PkGbwOOnVPk3kJIRLrLKXA5uLD0MSgT2ErOD1PoHGafp6ypyplVEoKZucH13XZ5Eg0A6
         yfXw==
X-Gm-Message-State: APuU4Z/OTyUumU6ojd9X7FcnrNPOtouFyWj5S+YFH27hI17KPCzN6LAk
	1qIqngNDNzOgRrWNwF301KjjxxEkgJ4TPCGhh3603YmgZT5/KTxKV6f7D9uOlbuWasE=
X-Gm-Gg: AZFdTZd6lI/JmuBzJupeOA6ws8ACLrG5p42y68f2B3/SJ9UAvgRHWBMIHWQ5DrRs3Hs
	jGVWXeH4JeskK3w1ZilwYqtbkHkFQue1mLqP5ZjECmCMlyUQLVNCHYvHQA6wJWikbZ68bs64X1V
	O0jzjQ2Wvhir+3z36AGMo9vmCiZZd/tMSIIFJORXo64PmFVbGgedpm+KRP32UtYeI/G89cbJ2Jm
	ofRTscWwGc3+XQCrml1ozCR2KUPxFEZ4YCj3CHuK7/smqUam4j5MDsWh8Et31LP9kVzuu1wdS7P
	YYjrFn2yM/HOFYMb60ulEaVUVaM3J5vlTf6euoNbDeAmbLEdXWPAUFsfmUugnRsJIL2epXvOjQD
	5LtERpr4ZlN4aeKkwG9kgQz7FTsOFVYT7ZYU1AMW7BCYubJUmtJ9X+/fOXkqEu0KrqXmsU/RrmD
	O4tQeeGxc80FImu89LctMQRibcgOUIGPWBLli7+5UlsX54qMNE6tTbskfJiAAkCG8ckJGSW/W66
	qFjN767SMMk/4zWUjcNbIxTNvTjDLjSqBkmfUr+m41Cp1G1pgdwDTmhF7RmZm4EFwORJftUJV+m
	Z4K6A283Alc2OtYoECkkaFS2YyaVlbyDSPUjYmHth4nc9Mmf+X0kFIusLn9AdKEuf5N566pUuOk
	gv+GCtNOHaed7+6/NDko+BxTcjPg/yuTjNt+X
X-Received: by 2002:a05:6820:1ca8:b0:71b:85a5:c1a1 with SMTP id 006d021491bc7-71b85a5cc23mr15310155eaf.44.1796100009378;
        Mon, 30 Nov 2026 20:40:09 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b3806fc45sm23826917eaf.8.2026.11.30.20.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:07 -0800 (PST)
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
Subject: [PATCH bpf-next v1 05/73] bpf: Let a helper call its callback with an unwind label
Date: Tue,  1 Dec 2026 05:38:32 +0100
Message-ID: <29b6ba5660c9d8caa606b30c36b1ab190965b276.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=22123; h=from:subject:message-id; bh=K1bD3GHclfSco/3j+TVpholFwNOfSVpmXQ6vfSbvWhg=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb/b2/nnzimVzQ9IXH5hygddbR9f1zMVulsN6jUEMRj+O 67h2lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCJbFjIyTFyvEBWxXeLVEu4TjzQFQ6 3ST3RcOsFSUb7ef4/6oRP/5zH8s+XQEjgr/H+PmN6m3rCmzuCvYfprjJd+yhEpSry7o2ciDwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a callback of bpf_loop() or of another helper cannot unwind. The
helper is a C frame between the callback and the BPF code that called the
helper. unwind_exit of the callback would find no unwind_goto at its
return address and return like exit, and the helper would continue as if
the callback had returned. The callback cannot skip the frame of the
helper either, because the helper holds things that only its own code
releases, such as the mmap lock in bpf_find_vma().

Add the unwind label of a helper. It is a C label in the helper at which
the helper continues when its callback leaves with unwind_exit. The
identifiers call it a pad (BPF_HAS_CB_PADS). A helper that a program calls
with 'call helper; unwind_goto pad' uses it like this:

        rcu_read_lock();
        bpf_call_cb(cb, a1, a2, a3, a4, a5, r0, unwound);
        rcu_read_unlock();
        return 0;
  unwound:                      <- 1. unwind_exit of cb returns here
        rcu_read_unlock();      <- 2. the helper releases what it holds
        bpf_unwind_leave();     <- 3. makes the helper return to 'pad'
        return r0;

bpf_call_cb() calls the callback from inline assembly and adds an
exception table entry at the return address that points to the label.
unwind_exit of the callback looks up its return address as before, finds
that entry and returns to the label. The callee-saved registers and the
stack are as after a return, and r0 is the R0 of the callback.

bpf_unwind_leave() replaces the return address of the helper with what
bpf_unwind_target() gives for it, which is the target of the unwind_goto
after the call of the helper. So the helper leaves the way a subprog
leaves at unwind_exit, with the R0 that the callback unwound with. The
slot of the return address is found where the compiler keeps it, so a
helper pays nothing on the path on which nothing unwinds. One cost
remains: on x86-64 clang reaches the slot through a frame pointer, so
with clang a function with an unwind label gets one.

A function with an unwind label must be:

- noinline. bpf_unwind_leave() rewrites the return address of the function
  that it is in. So the label has to be in the function that the BPF code
  called, or in one that such a function called through bpf_call_cb(). A
  body that two kfuncs share has to be inlined into both.
- notrace and on the kprobe blacklist. An fexit or fmod_ret trampoline,
  the function graph tracer, an fprobe and a kretprobe put a return
  address of their own into the slot, and bpf_unwind_target() would find
  nothing for it.

The exception table entry of bpf_call_cb() has the type EX_TYPE_BPF and is
keyed at the return address itself, because objtool wants the key to be an
insn. The JITs key their entries for unwind_goto one byte earlier. So
bpf_unwind_target(), which the JITs and the helpers now share, searches
the tables of the BPF programs first, as before. Then it searches the
tables of the kernel and of the modules for the return address itself,
and takes only an entry of the type EX_TYPE_BPF there.

Two cases need care:

- fixup_exception() searches the same tables. So the insn at the key must
  be one that cannot fault and has no fixup of its own. On x86-64 that is
  the insn after bpf_call_cb() in the helper. On arm64 it is a mov of the
  assembly itself.
- When bpf_unwind_target() finds nothing, unwind_exit returns like exit.
  That is right when the kernel called the function: an async callback,
  or the main program of an extension. It is a bug when BPF code called
  it, so bpf_unwind_target() now warns once when such a return address is
  inside a program.

All of this needs asm goto with outputs. Without it, and on every
architecture other than x86-64 and arm64, bpf_call_cb() is a plain call
and BPF_HAS_CB_PADS is 0, so that the verifier can keep rejecting a
callback that unwinds there.

Nothing calls bpf_call_cb() yet. A helper that leaves from its label
skips the code that a JIT emits after the native call of the helper, and
the JITs have to handle that first. Later patches also rely on the labels
when the kernel ends a program inside a callback, for example at a loop
whose time is up.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c |  41 ++++-
 arch/x86/net/bpf_jit_comp.c   |  34 +++-
 include/linux/bpf_unwind.h    | 289 ++++++++++++++++++++++++++++++++++
 include/linux/filter.h        |   1 +
 kernel/bpf/core.c             |  10 ++
 5 files changed, 365 insertions(+), 10 deletions(-)
 create mode 100644 include/linux/bpf_unwind.h

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 85008d55233e..0108b66b5619 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -1734,16 +1734,47 @@ static int add_unwind_exentry(struct jit_ctx *ctx, int pad)
 	return 0;
 }
 
-static long bpf_unwind_fixup(u64 lr)
+/*
+ * The verifier made sure that unwind_goto follows a call in a prog. When the
+ * kernel called an async callback, it's exit. A helper that calls a callback
+ * has a pad when it wants one, see bpf_call_cb().
+ */
+u64 bpf_unwind_target(u64 ret_addr)
 {
 	const struct exception_table_entry *e;
 
-	e = search_bpf_extables(ptrauth_strip_kernel_insn_pac(lr) - 1);
+	e = search_bpf_extables(ret_addr - 1);
+	if (e)
+		return ret_addr + e->fixup;
+	/*
+	 * The pad of a helper that called a callback with bpf_call_cb(): its
+	 * entries are the EX_TYPE_BPF ones of the kernel and module tables.
+	 * Anything else at a return address is some caller's own fixup, and
+	 * what a JIT keyed there is a fixup of the insn after the call.
+	 */
+	e = search_kernel_exception_table(ret_addr);
+	if (!e)
+		e = search_module_extables(ret_addr);
+	if (e && e->type == EX_TYPE_BPF)
+		return (unsigned long)&e->fixup + e->fixup;
 	/*
-	 * The verifier made sure that unwind_goto follows a call in a prog. When
-	 * the kernel called an async callback, it's exit.
+	 * No pad. That is how it ends when the kernel called an async callback
+	 * or the main prog of an extension: it's exit. A call in a prog of what
+	 * can unwind has unwind_goto behind it, which is an entry also when the
+	 * pad is the next insn. So a return address in a prog without an entry
+	 * is an unwind_exit that gets lost: the verifier sent it to a pad.
 	 */
-	return e ? e->fixup : 0;
+	scoped_guard(rcu)
+		WARN_ON_ONCE(bpf_prog_ksym_find(ret_addr - 1));
+	return ret_addr;
+}
+
+/* The offset that the epilogue adds to LR once it is authenticated */
+static long bpf_unwind_fixup(u64 lr)
+{
+	u64 ret_addr = ptrauth_strip_kernel_insn_pac(lr);
+
+	return bpf_unwind_target(ret_addr) - ret_addr;
 }
 
 /*
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 2b2a81e02cfc..5558dbc80669 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -2374,15 +2374,39 @@ static int add_unwind_exentry(struct bpf_prog *prog, u8 *image, u8 *rw_image, in
 	return 0;
 }
 
-static u64 bpf_unwind_target(u64 ret_addr)
+/*
+ * The verifier made sure that unwind_goto follows a call in a prog. When the
+ * kernel called an async callback, it's exit. A helper that calls a callback
+ * has a pad when it wants one, see bpf_call_cb().
+ */
+u64 bpf_unwind_target(u64 ret_addr)
 {
-	const struct exception_table_entry *e = search_bpf_extables(ret_addr - 1);
+	const struct exception_table_entry *e;
 
+	e = search_bpf_extables(ret_addr - 1);
+	if (e)
+		return ret_addr + e->fixup;
+	/*
+	 * The pad of a helper that called a callback with bpf_call_cb(): its
+	 * entries are the EX_TYPE_BPF ones of the kernel and module tables.
+	 * Anything else at a return address is some caller's own fixup, and
+	 * what a JIT keyed there is a fixup of the insn after the call.
+	 */
+	e = search_kernel_exception_table(ret_addr);
+	if (!e)
+		e = search_module_extables(ret_addr);
+	if (e && (e->data & EX_DATA_TYPE_MASK) == EX_TYPE_BPF)
+		return (unsigned long)&e->fixup + e->fixup;
 	/*
-	 * The verifier made sure that unwind_goto follows a call in a prog. When
-	 * the kernel called an async callback, it's exit.
+	 * No pad. That is how it ends when the kernel called an async callback
+	 * or the main prog of an extension: it's exit. A call in a prog of what
+	 * can unwind has unwind_goto behind it, which is an entry also when the
+	 * pad is the next insn. So a return address in a prog without an entry
+	 * is an unwind_exit that gets lost: the verifier sent it to a pad.
 	 */
-	return e ? ret_addr + e->fixup : ret_addr;
+	scoped_guard(rcu)
+		WARN_ON_ONCE(bpf_prog_ksym_find(ret_addr - 1));
+	return ret_addr;
 }
 
 /*
diff --git a/include/linux/bpf_unwind.h b/include/linux/bpf_unwind.h
new file mode 100644
index 000000000000..097e540b1844
--- /dev/null
+++ b/include/linux/bpf_unwind.h
@@ -0,0 +1,289 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_BPF_UNWIND_H
+#define _LINUX_BPF_UNWIND_H
+
+/*
+ * The unwind label of a helper, which the identifiers call a pad.
+ *
+ * A helper that calls a callback is a C frame between the callback and the BPF code that called
+ * the helper. For the callback to leave with unwind_exit, the helper calls it with bpf_call_cb()
+ * and names a label, at which it continues when the callback does not return:
+ *
+ *		bpf_call_cb(cb, a1, a2, a3, a4, a5, r0, unwound);
+ *		...
+ *	unwound:
+ *		rcu_read_unlock();		<- the helper releases what it holds
+ *		bpf_unwind_leave();		<- and returns to the unwind_goto after its own
+ *		return r0;			   call, with R0 of the callback alone
+ *
+ * The return address of the callback has an exception table entry, EX_TYPE_BPF, for the label.
+ * unwind_exit of the callback finds the entry with bpf_unwind_target() and returns there.
+ *
+ * A function with an unwind label must be:
+ *  - noinline. bpf_unwind_leave() rewrites the return address of the function that it is in, so
+ *    the label has to be in the function that BPF code called, or in one that such a function
+ *    called with bpf_call_cb(). A body that two kfuncs share is inlined into both. noinline also
+ *    keeps gcc from splitting the label out of the function (ipa-split).
+ *  - notrace and on the kprobe blacklist. An fexit or fmod_ret trampoline, the function graph
+ *    tracer, an fprobe and a kretprobe put a return address of their own into the slot.
+ *
+ * The key of the entry is the return address itself, not ret_addr - 1 as in the JITs, because
+ * objtool wants the key to be an insn. fixup_exception() searches the same table, so that insn,
+ * which follows bpf_call_cb(), must not fault or have a fixup of its own.
+ *
+ * Without asm goto outputs, and on other architectures, bpf_call_cb() is a plain call and
+ * BPF_HAS_CB_PADS is 0: the verifier rejects a callback that can unwind.
+ */
+
+#include <linux/bug.h>
+#include <linux/compiler.h>
+#include <linux/kprobes.h>
+#include <linux/types.h>
+#include <linux/filter.h>
+#include <linux/stringify.h>
+
+/* UML on x86-64 has no JIT, and the x86 headers below are not for it */
+#if defined(CONFIG_X86_64) && !defined(CONFIG_UML) && defined(CONFIG_CC_HAS_ASM_GOTO_OUTPUT)
+
+#include <asm/asm.h>
+#include <asm/extable_fixup_types.h>
+#include <asm/nospec-branch.h>
+
+#define BPF_HAS_CB_PADS 1
+
+#ifdef CONFIG_CFI
+/*
+ * The kCFI check as the compiler emits it, byte for byte, so that apply_fineibt() and
+ * handle_cfi_failure() take it for one of the compiler: the hash where the compiler and the JIT
+ * put it, the trap in .kcfi_traps, the target in r11 for FineIBT. The type id is the symbol that
+ * clang emits for a declaration of the type whose address is taken, see BPF_CB_PAD_TYPE(). The
+ * symbol is absolute, so the assembler can negate it.
+ */
+#define BPF_CB_PAD_TYPE(name, type)						\
+	extern type name;							\
+	__ADDRESSABLE(name)
+
+#ifdef CONFIG_CALL_PADDING
+#define BPF_KCFI_HASH_OFF	(4 + CONFIG_FUNCTION_PADDING_CFI)
+#else
+#define BPF_KCFI_HASH_OFF	4
+#endif
+
+#define BPF_KCFI_CHECK(type)							\
+	"	movl $-__kcfi_typeid_" #type ", %%r10d\n"			\
+	"	addl -" __stringify(BPF_KCFI_HASH_OFF) "(%%r11), %%r10d\n"	\
+	"	je 2f\n"							\
+	"3:	ud2\n"								\
+	"	.pushsection .kcfi_traps, \"ao\", @progbits, .text\n"		\
+	"	.long 3b - .\n"							\
+	"	.popsection\n"							\
+	"2:\n"
+#else
+#define BPF_CB_PAD_TYPE(name, type)
+#define BPF_KCFI_CHECK(type)
+#endif
+
+/*
+ * The registers that the call clobbers are outputs, so that the compiler uses none of them for
+ * another operand. r0 is rax after the call and at the label: the outputs of an asm goto are
+ * valid on both edges, see CC_HAS_ASM_GOTO_OUTPUT. apply_retpolines() and apply_fineibt() pad
+ * before the call, never after it, so the return address stays the byte after the call. The
+ * arguments are evaluated before the register variables are set, because a call among them,
+ * instrumentation included, would clobber the variables.
+ */
+#define __bpf_call_cb(type, fn, a1, a2, a3, a4, a5, r0, unwound)		\
+do {										\
+	u64 __f = (u64)(long)(fn), __1 = (u64)(long)(a1), __2 = (u64)(long)(a2),	\
+	    __3 = (u64)(long)(a3), __4 = (u64)(long)(a4), __5 = (u64)(long)(a5);	\
+	register u64 __fn asm("r11") = __f;					\
+	register u64 __a5 asm("r8") = __5;					\
+	register u64 __c5 asm("r8");						\
+	register u64 __c11 asm("r11");						\
+	u64 __c1, __c2, __c3, __c4;						\
+										\
+	asm_goto_output(BPF_KCFI_CHECK(type)					\
+		 "	" CALL_NOSPEC "\n"					\
+		 "1:\n"								\
+		 _ASM_EXTABLE_TYPE(1b, %l[unwound], EX_TYPE_BPF)		\
+		 : "=a"(r0), "=D"(__c1), "=S"(__c2), "=d"(__c3), "=c"(__c4),	\
+		   "=r"(__c5), "=r"(__c11)					\
+		 : [thunk_target] "r"(__fn), "D"(__1), "S"(__2), "d"(__3),	\
+		   "c"(__4), "r"(__a5)						\
+		 : "r9", "r10", "memory", "cc"					\
+		 : unwound);							\
+} while (0)
+
+/*
+ * Make the function that this is inlined into return to the target of the unwind_goto after its
+ * call. The return address is the word below the canonical frame address. Nothing checks that a
+ * target was found: after 'unwind_goto +0' the target is the return address itself, because the
+ * JIT emits no code for unwind_goto.
+ * The store is the last thing before the return, into the frame of the function itself, so a
+ * compiler may take it for a dead store. Hence WRITE_ONCE().
+ */
+static __always_inline void bpf_unwind_leave(void)
+{
+	unsigned long *slot = (unsigned long *)__builtin_dwarf_cfa() - 1;
+
+	WRITE_ONCE(*slot, bpf_unwind_target(*slot));
+}
+
+#elif defined(CONFIG_ARM64) && defined(CONFIG_CC_HAS_ASM_GOTO_OUTPUT)
+
+#include <linux/scs.h>
+#include <asm/asm-extable.h>
+#include <asm/brk-imm.h>
+#include <asm/compiler.h>
+
+#define BPF_HAS_CB_PADS 1
+
+#ifdef CONFIG_CFI
+/*
+ * The kCFI check as the compiler emits it: the type id is in w17 and the target in x15, and the
+ * brk says so. The hash of the callee is the word before its first insn.
+ */
+#define BPF_CB_PAD_TYPE(name, type)						\
+	extern type name;							\
+	__ADDRESSABLE(name)
+
+#define BPF_KCFI_CHECK(type)							\
+	"	ldur w16, [x15, #-4]\n"						\
+	"	movz w17, #:abs_g0_nc:__kcfi_typeid_" #type "\n"		\
+	"	movk w17, #:abs_g1_nc:__kcfi_typeid_" #type "\n"		\
+	"	cmp w16, w17\n"							\
+	"	b.eq 2f\n"							\
+	"	brk #" __stringify((CFI_BRK_IMM_BASE | (17 << 5) | 15)) "\n"	\
+	"2:\n"
+#else
+#define BPF_CB_PAD_TYPE(name, type)
+#define BPF_KCFI_CHECK(type)
+#endif
+
+/* x18 is a temporary, unless it holds the shadow call stack: then the callee keeps it */
+#ifdef CONFIG_SHADOW_CALL_STACK
+#define BPF_CB_CLOBBER_X18
+#else
+#define BPF_CB_CLOBBER_X18	"x18",
+#endif
+
+/*
+ * r0 is x0, which only a register variable can name, and gcc does not keep such a variable across
+ * a call. KCOV puts a call at the head of each block, and an asm goto ends its block, so C code
+ * after it would read x0 too late on either edge. So the assembly moves x0 to r0 itself, after
+ * the call and where unwind_exit returns to, out of line. For the same reason the arguments are
+ * evaluated before the register variables are set.
+ */
+#define __bpf_call_cb(type, fn, a1, a2, a3, a4, a5, r0, unwound)		\
+do {										\
+	u64 __f = (u64)(long)(fn), __1 = (u64)(long)(a1), __2 = (u64)(long)(a2),	\
+	    __3 = (u64)(long)(a3), __4 = (u64)(long)(a4), __5 = (u64)(long)(a5);	\
+	register u64 __fn asm("x15") = __f;					\
+	register u64 __a0 asm("x0") = __1;					\
+	register u64 __a1 asm("x1") = __2;					\
+	register u64 __a2 asm("x2") = __3;					\
+	register u64 __a3 asm("x3") = __4;					\
+	register u64 __a4 asm("x4") = __5;					\
+	register u64 __c0 asm("x0");						\
+	register u64 __c1 asm("x1");						\
+	register u64 __c2 asm("x2");						\
+	register u64 __c3 asm("x3");						\
+	register u64 __c4 asm("x4");						\
+	register u64 __c15 asm("x15");						\
+										\
+	asm_goto_output(BPF_KCFI_CHECK(type)					\
+		 "	blr x15\n"						\
+		 "1:	mov %[ret], x0\n"					\
+		 "	.subsection 1\n"					\
+		 "3:	mov %[ret], x0\n"					\
+		 "	b %l[" __stringify(unwound) "]\n"			\
+		 "	.previous\n"						\
+		 __ASM_EXTABLE_RAW("1b", "3b", __stringify(EX_TYPE_BPF), "0")	\
+		 : [ret] "=r"(r0), "=r"(__c0), "=r"(__c1), "=r"(__c2),		\
+		   "=r"(__c3), "=r"(__c4), "=r"(__c15)				\
+		 : "r"(__fn), "r"(__a0), "r"(__a1), "r"(__a2), "r"(__a3),	\
+		   "r"(__a4)							\
+		 : "x5", "x6", "x7", "x8", "x9", "x10", "x11", "x12", "x13",	\
+		   "x14", "x16", "x17", BPF_CB_CLOBBER_X18 "x30", "memory", "cc"	\
+		 : unwound);							\
+} while (0)
+
+/*
+ * See x86-64 above. The return address is the second word of the frame record. A missing target
+ * is a bug: the helper would return as if the callback had returned.
+ *
+ * With pointer authentication the return address is signed with the stack pointer at entry, so
+ * the new one is signed the same way. pacia1716 is a hint, a nop without pointer authentication,
+ * like paciasp. On arm64 clang gives the frame pointer for __builtin_dwarf_cfa() and the stack
+ * pointer at entry for __builtin_sponentry().
+ *
+ * A shadow call stack holds a copy of the return address, which the epilogue prefers. A dynamic
+ * one is off where there is pointer authentication. A static one holds what the compiler pushed:
+ * gcc and clang from 21 on sign first, so the copy is the word of the frame record. clang up to
+ * 20 pushes first, so the copy is plain. The copy is read and written in assembly, because KASAN
+ * poisons the shadow call stack.
+ */
+static __always_inline void bpf_unwind_leave(void)
+{
+	unsigned long *slot = (unsigned long *)__builtin_frame_address(0) + 1;
+	unsigned long old = *slot;
+	unsigned long from = ptrauth_strip_kernel_insn_pac(old);
+	unsigned long to = bpf_unwind_target(from), sig = to;
+
+	WARN_ON_ONCE(to == from);
+#ifdef CONFIG_ARM64_PTR_AUTH_KERNEL
+	{
+		register unsigned long x17 asm("x17") = to;
+#ifdef __clang__
+		register unsigned long x16 asm("x16") = (unsigned long)__builtin_sponentry();
+#else
+		register unsigned long x16 asm("x16") = (unsigned long)__builtin_dwarf_cfa();
+#endif
+
+		asm("pacia1716" : "+r"(x17) : "r"(x16));
+		sig = x17;
+	}
+#endif
+	/* the store is the last before the return, see x86-64 above */
+	WRITE_ONCE(*slot, sig);
+#ifdef CONFIG_SHADOW_CALL_STACK
+	if (scs_is_enabled()) {
+		unsigned long copy;
+
+		asm volatile("ldur %0, [x18, #-8]" : "=r"(copy));
+		asm volatile("stur %0, [x18, #-8]"
+			     : : "r"(copy == old ? sig : to) : "memory");
+	}
+#endif
+}
+
+#else
+
+#define BPF_HAS_CB_PADS 0
+
+#define BPF_CB_PAD_TYPE(name, type)
+
+#define __bpf_call_cb(type, fn, a1, a2, a3, a4, a5, r0, unwound)		\
+do {										\
+	(r0) = ((bpf_callback_t)(void *)(fn))((u64)(long)(a1), (u64)(long)(a2),	\
+					      (u64)(long)(a3), (u64)(long)(a4),	\
+					      (u64)(long)(a5));			\
+	if (0)									\
+		goto unwound;							\
+} while (0)
+
+static __always_inline void bpf_unwind_leave(void)
+{
+}
+
+#endif
+
+/*
+ * bpf_call_cb() checks the call against the type of a callback, bpf_callback_t. A function of
+ * another type is called with __bpf_call_cb() and a name that BPF_CB_PAD_TYPE() declares for it.
+ */
+BPF_CB_PAD_TYPE(__bpf_callback_fn, typeof(*(bpf_callback_t)0));
+
+#define bpf_call_cb(fn, a1, a2, a3, a4, a5, r0, unwound)			\
+	__bpf_call_cb(__bpf_callback_fn, fn, a1, a2, a3, a4, a5, r0, unwound)
+
+#endif /* _LINUX_BPF_UNWIND_H */
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 5f038006ecbc..4aad10c3c8e9 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1400,6 +1400,7 @@ bool bpf_jit_supports_callx(void);
 bool bpf_jit_supports_kfunc_ret_reg_pair(void);
 bool bpf_jit_supports_unwind(void);
 bool bpf_jit_supports_hmul(void);
+u64 bpf_unwind_target(u64 ret_addr);
 bool bpf_jit_supports_stack_args(void);
 bool bpf_jit_supports_arena_args(void);
 bool bpf_jit_supports_far_kfunc_call(void);
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index b1c8c246dc25..2b1d655aa070 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -3821,6 +3821,16 @@ bool __weak bpf_jit_supports_hmul(void)
 	return false;
 }
 
+/*
+ * Where unwind_exit returns to: the target of the unwind_goto after the call if the caller has
+ * one, and where exit returns to otherwise. A JIT that supports unwinding overrides this. Without
+ * such a JIT no callback unwinds, so no helper asks.
+ */
+u64 __weak bpf_unwind_target(u64 ret_addr)
+{
+	return ret_addr;
+}
+
 /*
  * How this arch places a by-value kfunc argument, or NULL for one that has
  * not opted in and so only takes an argument of a single eightbyte, which
-- 
2.53.1-Meta

