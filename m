Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527213;
	b=VmxK1V6tA22O8LJkoyIMX1XR2xkxFrKHoLeqpeJlY88Nnd2bBQSJ+ynzA9NbdsGnD4tj
	 +A1XRYgpAyEsqmhqDTNVCZ+UgX8SH95BTzecItVHcw6mCK0MqW75pOHHDt0Hyv4ccxNBi
	 TE0uxbkstvxH4hgERvn7yosZp80WXG2Gmod8FZPwqlPyxg4tWU17ciUa1rngDO6TD10Ew
	 erSaNRYcXPUpahO2g4uuSlgwbAmBUf2oqFYvTv37LmfpLfRcm7IOqN5nZOSlh/ee+jesv
	 wf+8fHVpA+bcZ4BdgH4dSRDhdLbkvLeTo8c/PBtPsr/jygRuOFblb3EuefVqyZ3EHHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=PKyNC23jzmeFf9k7S3eBnqJF3RxjP20b6/SZLYJw5ec=;
	b=iAepFu/XbAb4MwTYlGZsyEmm8bG90wIaFDIREjxDdHoqlsKbhWyyi3nlk0UW/BrLfC+p
	 pbrOuv/jxxp3ZRIu+YzmokDl/0xmJh/xUGwugyTtkm0/IKt9/JMVnkOCkglNrqZZOfSZp
	 v1WHLhqJbtBO4DyIWV6a2BKXZod+L08ManPgrtg1XiG2WHTUkjM2SBzoxVaOb3oCzjfYD
	 2mko8vJZ9NKO+rdXNpBz+Z3asQX9wROoam5DMmCkclzWeu9UEC+Z4/fZwgP66n7WtANbs
	 UJK6ENdkuIAKEGNhLXLpZCQ6juL2ZxXP4ExlGeAeOdkYYkInLouzCXWz53UWjb2suwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adRooE6G;
	arc=none smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592F5606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 592F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adRooE6G
Received: by mail-qk2-f11.google.com with SMTP id d75a77b69052e-53503aceef0so5729621cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527212; x=1798132012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKyNC23jzmeFf9k7S3eBnqJF3RxjP20b6/SZLYJw5ec=;
        b=adRooE6G3HdtQ73uWzAp8TtmzrmLDYJgFuIuSJJM/6NokEiPIgP7I5zQJgp/ao+9cJ
         aEQ4AcrVK/1SPdz870+3VTCayxqkBKH8uXHjS5W+OggKj8cAl04xWrlRBY7RMVZPny5W
         6c8KHtki1fSMmP5LjOpUsPZfC9jvjbmJSWXSJ2LJlEGKhuKaHVsKu/cvE26qocGkS3O2
         EWkkcaoOtc2VF98Mxhx4cHgsbs2RvNg2Kft9cTO4M7RueX/ek86LotwfbbryxsulqC+c
         KXRZvkGcHGxYuQHETHi7ztkcUkn8DtSb+Pj+bp1tQxclEmQxfFPqLQOhlx27beH9vjK1
         vc/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527212; x=1798132012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKyNC23jzmeFf9k7S3eBnqJF3RxjP20b6/SZLYJw5ec=;
        b=q989dCyfWik71ZzPPywByjLEoyLVgrIuqui+K68t8FK6iJ6E9pObrPI6dDwZVg5Amj
         JWkXrHHCpYwIlxg3G50uK6bjPQGaCtfD+IHiVcQZlit87ptB6HrKbMOnPY4LfGdS0YwN
         fGRKAvtJ17aUEIwGqQIxi28Y0Y1qPCCAH9zkVRLINyERKgm7zuS1XATIf7ve3VHlBMZA
         pl4ecJyImXJ9FvkwDvzXNehHE8UoQQLK4YujV1vzuhYM+FewDEqBsxNIb7/em8h0gZYR
         5F65kVqMRQLWP2WexAi3MBDHYEVGk0hUpDXeRe9x2gbFN0f/GNH2YyrTBF67oPfUTzJC
         QcVA==
X-Gm-Message-State: AB4q+uGRbnqaX8ox6cHnK8VOeNv4KPQrC7wIsK//lDL8JM0ogf9K0qel
	uNUMu16Q/GIG4wlfBtBMwaCqanjjEUo10W22bz+dNH/Q0KYDHmbyQK4ATMH49PxGIyw=
X-Gm-Gg: AZFdTZcf4Cxr5SNKtHq0Yv4g3BBDE6B1+y7vO3/XovlpSHW9e/+hcKCiskLMV4EeWQ5
	Lc5q81K92dCtU44+pc7+d0UK21+QIic0QZUPK9yYEpBgIJHyH+rE8jPWedWDu8GrNIgHZpj21Oa
	vszwHt5MycggQyeNsEI9IUNie/MOw9sKBGX6xPnY+xc87+szISj8+y/se3cYHOVq1Qwf0sBa8gZ
	1nSU3VCogVojebStzKhTCYuD9L6r5O/8GzFMAHxTkSSI9zsUwXKJx5tAsxhRj1ITEh3MB4GKvRy
	RkE/Z8T8jZMsmHSY41KOYZo3HvdG/tqFvtTyMKEx5f1rthgU19UfYtFuN+L/IwBodDXNycdafdr
	bEyRtrg05x2uPU2aej2vebHXL48VnQCyy5eoNtYWJlGL+dVQyxRY/zY4Se6h590Hqul1REI5Zrs
	Cj14ZPeMucyki9ueYJi/tnsQyq5XDhJCFE0/Y2TidutC/uOc4SNzG4p60w0UbH1nC92UPwsPcPn
	GVcMhJJMIBXSyuIy2cKcqURrzxZ1ovg9Q59CcEtdUcBCHHoi8jJndC0CWOJnhXJHvPL/u97nQL2
	zF+tfXnxa2kiqZLGbk842BuciIMtCSc1L3yIa/o/GX2KrDAqvh+7n30ELaj+el14K8psuDzUj2E
	XunTyQWfNW9TT8OT+WAK1GS1SaX3PPR0rIIjZRbYaU+Kr+6RFxr/JP1zubw==
X-Received: by 2002:ac8:6904:0:b0:560:35cd:bd1f with SMTP id d75a77b69052e-56050a9fd66mr35306801cf.12.1797527212195;
        Thu, 17 Dec 2026 09:06:52 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4b::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm49357471cf.2.2026.12.17.09.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:51 -0800 (PST)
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
Subject: [PATCH bpf-next v1 04/36] bpf: Read and change return addresses saved by return tracers
Date: Thu, 17 Dec 2026 18:06:06 +0100
Message-ID: <f4ea4645f4a9811eb5ee0bca8fa1bbf13dbcf1b5.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9085; h=from:subject:message-id; bh=gjCgFv4KGxHiNcPGydvMom68yOYodWCcjk+PWGBEiq8=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTKUhvTf/R7AQ6zbLk2vdFxZUrDtft7/zirvrwh+rMrz+ KV7vKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwEScBBn+uzAl3mKfUZHYcn6vH+fVuL rW85amIcILbr241WeS5LrYhZHhiNCHqTL3Fdblsm07YX/9786CDNYQn1uZDjHZt6+c+D+dEwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

To cancel a program when a kfunc that it called faults in arena, the
JIT changes the return address of the kfunc so that the call returns to
its landing pad. A function return tracer on the kfunc may have
replaced that address with its trampoline and saved the original: the
function graph tracer (fgraph), which fprobes use, in
current->ret_stack, and kretprobes in current->rethooks or
current->kretprobe_instances. The helpers added here find the saved
address in these tracer entries and let the caller change it.

Each tracer entry is keyed by the frame that it belongs to: the address
of the return address slot on x86, and the frame pointer at the entry
of the function on arm64. Several tracers can hook a function, and when
a function ends in a tail call, the tracers of both functions hook the
same return address. Each tracer saves what it finds and puts its
trampoline in its place. So while the function runs, exactly one place
holds the real return address, the return address slot or the entry of
one tracer for the frame, whatever the order in which the tracers
hooked the function, and every other entry for the frame holds a
trampoline. With fgraph and a kretprobe on a function A that jumps to a
function B, and the same two tracers on B, from the last tracer to hook
back to the first:

	return address slot:   kretprobe trampoline
	kretprobe entry of B:  return_to_handler
	fgraph entry of B:     kretprobe trampoline
	kretprobe entry of A:  return_to_handler
	fgraph entry of A:     the real return address

The unwinders look the address up once in fgraph and then once in
kretprobes, so here they stop at return_to_handler.

Add two helpers. bpf_ret_addr_recover() takes the address that an
unwinder read for a frame and, if it is a trampoline, returns the real
address from the tracer entries of the frame. bpf_ret_addr_word()
returns a pointer to the word that holds the real return address, the
return address slot or a tracer entry, so that the caller can change
it. The tracer then returns from its trampoline to the new address.

The tracers already expose what a reader of the current task's entries
needs, so they need no change. The helpers read ret and retp of the
entries that ftrace_graph_get_ret_stack() returns, ret_addr and frame
of the rethook nodes in current->rethooks, and, where kretprobes do not
use rethook, ret_addr and fp of the instances in
current->kretprobe_instances. The caller writes only the saved return
address. Only the current task is looked at. Its tracers push and pop
entries in the order of calls and returns, interrupts included, so the
entries of frames that are still active do not move while they are
read.

The helpers are built with CONFIG_BPF_JIT, since the JITs use them.
Without it, bpf_ret_addr_recover() returns the address unchanged,
because the arm64 arch_bpf_stack_walk(), which is built without the JIT
too, calls it.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/filter.h |   8 +++
 kernel/bpf/core.c      | 107 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 115 insertions(+)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index 8ab2ee983fcb..515eda895363 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1837,6 +1837,9 @@ bool is_bpf_text_address(unsigned long addr);
 int bpf_get_kallsym(struct bpf_kallsym_cursor *cursor, loff_t pos,
 		    bool first, unsigned long *value, char *type, char *sym);
 struct bpf_prog *bpf_prog_ksym_find(unsigned long addr);
+unsigned long bpf_ret_addr_recover(unsigned long addr, unsigned long key);
+unsigned long *bpf_ret_addr_word(unsigned long *word, unsigned long val, unsigned long key,
+				 unsigned long ret_addr);
 
 void bpf_prog_kallsyms_add(struct bpf_prog *fp);
 void bpf_prog_kallsyms_del(struct bpf_prog *fp);
@@ -1899,6 +1902,11 @@ static inline struct bpf_prog *bpf_prog_ksym_find(unsigned long addr)
 	return NULL;
 }
 
+static inline unsigned long bpf_ret_addr_recover(unsigned long addr, unsigned long key)
+{
+	return addr;
+}
+
 static inline void bpf_prog_kallsyms_add(struct bpf_prog *fp)
 {
 }
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index fdbff9d04cda..b7163471adca 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -43,6 +43,8 @@
 #include <linux/bpf_mem_alloc.h>
 #include <linux/memcontrol.h>
 #include <linux/execmem.h>
+#include <linux/ftrace.h>
+#include <linux/kprobes.h>
 #include <crypto/sha2.h>
 
 #include <asm/barrier.h>
@@ -4199,6 +4201,111 @@ bool __weak bpf_arch_cancel_caller(u64 ret_addr, u64 sp, u64 bp)
 	return false;
 }
 
+#ifdef CONFIG_BPF_JIT
+/*
+ * A function return tracer replaces the return address of a function with the address of a
+ * trampoline of its own when the function is entered, and saves the address that it replaced in a
+ * tracer entry: the function graph tracer, which fprobes use too, in the shadow stack of the task,
+ * and kretprobes in a list of the task. A tracer entry is keyed by its frame: the address of the
+ * return address slot on x86, the frame pointer at the entry of the function on arm64.
+ *
+ * Several tracers can hook a function, and a function that ends in a jump to another lets the
+ * tracers of both hook the same return address. Each saves what it found. So while the function
+ * runs, its return address is in the return address slot or in one tracer entry for the frame, and
+ * every other tracer entry for the frame holds a trampoline. With a kretprobe and the function
+ * graph tracer on a function and on the function that it jumps to, from the last tracer to hook
+ * back to the first:
+ *
+ *   return address slot:              kretprobe trampoline
+ *   kretprobe, second function:       return_to_handler
+ *   function graph, second function:  kretprobe trampoline
+ *   kretprobe, first function:        return_to_handler
+ *   function graph, first function:   the return address
+ *
+ * Only the tracer entries of the current task are read and written. The tracers add and remove
+ * them in order, interrupts included, so the entries of a frame that the task is in stay where
+ * they are.
+ */
+static bool is_ret_trampoline(unsigned long addr)
+{
+#ifdef CONFIG_FUNCTION_GRAPH_TRACER
+	if (addr == (unsigned long)dereference_kernel_function_descriptor(return_to_handler))
+		return true;
+#endif
+	return is_kretprobe_trampoline(addr);
+}
+
+static unsigned long *fgraph_ret_addr_copy(unsigned long key)
+{
+#ifdef CONFIG_FUNCTION_GRAPH_TRACER
+	struct ftrace_ret_stack *ret_stack;
+	int i;
+
+	for (i = 0; (ret_stack = ftrace_graph_get_ret_stack(current, i)); i++)
+		if (ret_stack->retp == (unsigned long *)key && !is_ret_trampoline(ret_stack->ret))
+			return &ret_stack->ret;
+#endif
+	return NULL;
+}
+
+static unsigned long *kretprobe_ret_addr_copy(unsigned long key)
+{
+#if defined(CONFIG_KRETPROBE_ON_RETHOOK)
+	struct rethook_node *node;
+
+	llist_for_each_entry(node, current->rethooks.first, llist)
+		if (node->frame == key && !is_ret_trampoline(node->ret_addr))
+			return &node->ret_addr;
+#elif defined(CONFIG_KRETPROBES)
+	struct kretprobe_instance *ri;
+
+	llist_for_each_entry(ri, current->kretprobe_instances.first, llist)
+		if ((unsigned long)ri->fp == key && !is_ret_trampoline((unsigned long)ri->ret_addr))
+			return (unsigned long *)&ri->ret_addr;
+#endif
+	return NULL;
+}
+
+/* Return where the tracers keep the return address of the frame @key, or NULL */
+static unsigned long *ret_addr_copy(unsigned long key)
+{
+	return fgraph_ret_addr_copy(key) ?: kretprobe_ret_addr_copy(key);
+}
+
+/*
+ * An unwinder read @addr as the return address of the frame @key of the current task. If @addr is
+ * a tracer's trampoline, return the address from the tracer entry that is not one, or 0 if there
+ * is none. The unwinders check the function graph tracer once and then kretprobes once, so they
+ * stop at a trampoline when the tracers hooked the function in another order.
+ */
+unsigned long bpf_ret_addr_recover(unsigned long addr, unsigned long key)
+{
+	unsigned long *copy;
+
+	if (!is_ret_trampoline(addr))
+		return addr;
+	copy = ret_addr_copy(key);
+	return copy ? READ_ONCE(*copy) : 0;
+}
+
+/*
+ * @word holds the return address of the frame @key of the current task, and @val is *@word with
+ * any pointer authentication code removed. Return the place that holds @ret_addr, @word or a
+ * tracer entry, so that the caller can change where the function returns to. NULL if neither
+ * holds it.
+ */
+unsigned long *bpf_ret_addr_word(unsigned long *word, unsigned long val, unsigned long key,
+				 unsigned long ret_addr)
+{
+	unsigned long *copy;
+
+	if (val == ret_addr)
+		return word;
+	copy = ret_addr_copy(key);
+	return copy && READ_ONCE(*copy) == ret_addr ? copy : NULL;
+}
+#endif /* CONFIG_BPF_JIT */
+
 bool __weak bpf_jit_supports_may_goto_insn(void)
 {
 	return false;
-- 
2.53.1-Meta

