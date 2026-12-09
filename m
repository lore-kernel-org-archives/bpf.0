Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840778;
	b=cuPlc//gBX902J3Qum4DcsV2JxKpywtVj0OfY1ZeHmbLA+yZ/EllMIzVwuaDhk4wuOER
	 tOyT5DmV7wG7jBaqpGGVXzgpekSNL0MPwkSN0WijnErAxya+no+ofWlUiY4evJWBeh5XU
	 /L48/qnrbbu2oJWh7lxt0DUIYIV35jLdahV9+xcLpGORURX9mLi4C0VrL2CWs4SlMtato
	 BHVU8brSyO1/ZcNonb3b9V5rEiH05G16fKodUDAeDngYQncpUgvJ9juC64abf17OKfMrt
	 +jGtA0/E2Sbvj88/UomygAHwnm1CrWGHrE4zbjV8lgV6smNraZ1mc6VzBktt8YmVBAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840778;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=utlN9IUzB/mwwU7ySikYvHzODqk6ErTFvbWEzqmYP2o=;
	b=ZFml0aENgvLuXt8FsSDZRt3GDuq5ia1hnBRlX0FTcuc3pTPnA8hwIzinqcf/4y2yE8CC
	 S3pxMdXDbMeE3CLl6z9lo7os5GhMTh9FsLLg30hOFypDapNsxcVh3NbRoSPzqHbIDVtLo
	 UaAsmXFHY+LbGrikMRgZY+X9N1+4aX5uh9oStX3GnNFXrlEOQaijBRiEpbj4TDSDPnoIY
	 MEWxfwdP1FLCUJd9NROilIJ4vhHURXS1BwfHKrLNZ2fXNZVLFg9xbfugh1IA9coCNvwIO
	 EQwwFpT9B3DYIm1WrxKzzoO36x+wIk7jg5Y6s7sJ12gzfeaERPrhb8eHfy/NCIMTabg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DnoGnd4J;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83B0606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E83B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DnoGnd4J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796840778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=utlN9IUzB/mwwU7ySikYvHzODqk6ErTFvbWEzqmYP2o=;
	b=DnoGnd4JZ7NitSTinVZ+1vHU/U5SMh8XAMHQ8v8JcOTMbecLaG1abzIguT9u4A5yI5iTyN
	imzlECf63YC7SuEJuAqs/+13V0YxeCojNmkIgXEmcxz7ZcFKqdoewCLYqqpSYnS+4VOIPP
	XaRGXnb+FAKUm/jvCw4+OK8MAWSg4iU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-270-TR78D_T7MA2OyjYc9sroVQ-1; Wed,
 9 Dec 2026 18:26:11 +0000
X-MC-Unique: TR78D_T7MA2OyjYc9sroVQ-1
X-Mimecast-MFC-AGG-ID: TR78D_T7MA2OyjYc9sroVQ_1796840770
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CE039190906F;
	Wed,  9 Dec 2026 18:26:09 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A14681800865;
	Wed,  9 Dec 2026 18:26:07 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	jolsa@kernel.org,
	oleg@redhat.com
Subject: [RFC PATCH bpf-next 1/2] bpf: Add kfunc to read user floating-point registers
Date: Wed,  9 Dec 2026 10:26:00 -0800
Message-ID: <20261209182601.2492487-2-deparker@redhat.com>
In-Reply-To: <20261209182601.2492487-1-deparker@redhat.com>
References: <20261209182601.2492487-1-deparker@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

A uprobe gets the general-purpose registers in pt_regs, but a
floating-point argument or return value is often only in a register:
the x86-64 SysV and Go register ABIs pass them in XMM registers, and
optimized code may never spill them to the stack. Add
bpf_get_user_fpregs() so a uprobe can read them.

The kfunc copies a byte range of the current task's NT_PRFPREG regset,
in the layout PTRACE_GETREGSET returns. On x86-64 that is struct
fxregs_state, so XMMn is at offsetof(struct fxregs_state, xmm_space) +
16 * n. Look the regset up with ptrace's find_regset(), made non-static
for this, and copy it with regset_get() into an elf_fpregset_t on the
stack, as binfmt_elf_fdpic does for core dumps. The regset getters save
the current task's live registers first. A range outside the regset, or
a getter that writes less than requested, gives -EINVAL.

Uprobes and kprobes both load as KPROBE programs, so check the program's
context instead: a uprobe gets task_pt_regs(current), the registers
saved on entry from user space, and a kernel probe gets some other
frame and -EOPNOTSUPP. user_mode() isn't enough, as riscv's kprobe.multi
builds partial registers with a zero status field. The verifier only
accepts the unmodified context pointer, so a program can't fake it.

Declare the context as void *, as the session kfuncs do: the KPROBE
context type, bpf_user_pt_regs_t, isn't the struct pt_regs that
BPF_UPROBE() provides on arm64, s390 and riscv. Like them, add the
kfunc to special_kfunc_list so the verifier treats it as the context.

The FP regset getters may use local_bh_disable(), which needs
interrupts on, so return -EAGAIN in a uprobe that disabled them with
bpf_local_irq_save().

Return 0 on success, and zero the destination on error as
bpf_probe_read_kernel() does. KF_PERFMON marks the kfunc as exposing
user register contents.

Signed-off-by: Derek Parker <deparker@redhat.com>
---
 Documentation/bpf/kfuncs.rst | 11 +++++
 include/linux/regset.h       |  3 ++
 kernel/bpf/verifier.c        |  9 +++-
 kernel/ptrace.c              |  2 +-
 kernel/trace/bpf_trace.c     | 80 ++++++++++++++++++++++++++++++++++++
 5 files changed, 103 insertions(+), 2 deletions(-)

diff --git a/Documentation/bpf/kfuncs.rst b/Documentation/bpf/kfuncs.rst
index ab29552cddd7..09a5a76a22b1 100644
--- a/Documentation/bpf/kfuncs.rst
+++ b/Documentation/bpf/kfuncs.rst
@@ -995,3 +995,14 @@ mapping performed by these kfuncs.
 
 .. kernel-doc:: kernel/bpf/helpers.c
    :identifiers: bpf_copy_to_user bpf_user_anon_mmap bpf_user_munmap
+
+4.5 User floating-point register kfuncs
+---------------------------------------
+
+``bpf_get_user_fpregs()`` lets a uprobe read floating-point arguments and
+return values held in registers. It copies bytes from the current
+task's floating-point registers, laid out as ``PTRACE_GETREGSET`` returns them
+for ``NT_PRFPREG``. Kernel probes get ``-EOPNOTSUPP``.
+
+.. kernel-doc:: kernel/trace/bpf_trace.c
+   :identifiers: bpf_get_user_fpregs
diff --git a/include/linux/regset.h b/include/linux/regset.h
index ad1ca6fe04f4..8a77d38dd130 100644
--- a/include/linux/regset.h
+++ b/include/linux/regset.h
@@ -307,6 +307,9 @@ static inline void user_regset_copyin_ignore(unsigned int *pos,
 	}
 }
 
+extern const struct user_regset *
+find_regset(const struct user_regset_view *view, unsigned int type);
+
 extern int regset_get(struct task_struct *target,
 		      const struct user_regset *regset,
 		      unsigned int size, void *data);
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index e49382e654e0..fdecaf694fb3 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -14894,6 +14894,7 @@ enum special_kfunc_type {
 	KF_bpf_arena_free_pages,
 	KF_bpf_session_is_return,
 	KF_bpf_stream_print_stack,
+	KF_bpf_get_user_fpregs,
 };
 
 BTF_ID_LIST(special_kfunc_list)
@@ -14996,6 +14997,11 @@ BTF_ID(func, bpf_session_is_return)
 BTF_ID_UNUSED
 #endif
 BTF_ID(func, bpf_stream_print_stack)
+#ifdef CONFIG_BPF_EVENTS
+BTF_ID(func, bpf_get_user_fpregs)
+#else
+BTF_ID_UNUSED
+#endif
 
 /* The kfunc can call bpf_may_goto_clear_cnt() */
 bool bpf_kfunc_may_dump_stack(const struct bpf_insn *insn)
@@ -15262,7 +15268,8 @@ get_kfunc_arg_type(struct bpf_verifier_env *env, struct bpf_call_arg_meta *meta,
 	 */
 	if (is_kfunc_call(meta, special_kfunc_list[KF_bpf_cast_to_kern_ctx]) ||
 	    is_kfunc_call(meta, special_kfunc_list[KF_bpf_session_is_return]) ||
-	    is_kfunc_call(meta, special_kfunc_list[KF_bpf_session_cookie]))
+	    is_kfunc_call(meta, special_kfunc_list[KF_bpf_session_cookie]) ||
+	    (is_kfunc_call(meta, special_kfunc_list[KF_bpf_get_user_fpregs]) && arg == 0))
 		arg_type = ARG_PTR_TO_CTX;
 	else if (btf_is_prog_ctx_type(&env->log, meta->btf, t, resolve_prog_type(env->prog), arg))
 		arg_type = ARG_PTR_TO_CTX;
diff --git a/kernel/ptrace.c b/kernel/ptrace.c
index 3f2fe68ccb14..311dd46d50ed 100644
--- a/kernel/ptrace.c
+++ b/kernel/ptrace.c
@@ -896,7 +896,7 @@ static int ptrace_resume(struct task_struct *child, long request,
 
 #ifdef CONFIG_HAVE_ARCH_TRACEHOOK
 
-static const struct user_regset *
+const struct user_regset *
 find_regset(const struct user_regset_view *view, unsigned int type)
 {
 	const struct user_regset *regset;
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c3727320..1af6eb1ae803 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -24,6 +24,7 @@
 #include <linux/key.h>
 #include <linux/namei.h>
 #include <linux/file.h>
+#include <linux/regset.h>
 
 #include <net/bpf_sk_storage.h>
 
@@ -3459,6 +3460,75 @@ __bpf_kfunc __u64 *bpf_session_cookie(void *ctx)
 	return session_ctx->data;
 }
 
+/* Read part of current's NT_PRFPREG regset, as PTRACE_GETREGSET would. */
+static int read_user_fpregs(void *dst, u32 size, u32 offset)
+{
+	const struct user_regset *regset;
+	elf_fpregset_t fp;
+	u32 end = offset + size;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_HAVE_ARCH_TRACEHOOK))
+		return -EOPNOTSUPP;
+
+	regset = find_regset(task_user_regset_view(current), NT_PRFPREG);
+	if (!regset)
+		return -EOPNOTSUPP;
+	if (end < offset || end > sizeof(fp) || end > regset->n * regset->size)
+		return -EINVAL;
+
+	ret = regset_get(current, regset, end, &fp);
+	if (ret < 0)
+		return ret;
+	/* Don't copy out stack bytes the getter didn't write. */
+	if ((u32)ret < end)
+		return -EINVAL;
+	memcpy(dst, (void *)&fp + offset, size);
+	return 0;
+}
+
+/**
+ * bpf_get_user_fpregs - Read the current task's user floating-point registers
+ * @ctx: the program's context
+ * @dst__uninit: destination buffer; its previous contents are not read
+ * @dst__sz: number of bytes to read
+ * @offset: byte offset into the register set
+ *
+ * Copy part of the current task's floating-point register set, in the
+ * layout PTRACE_GETREGSET returns for NT_PRFPREG. A uprobe can use this
+ * to read floating-point arguments and return values.
+ *
+ * Only works in a uprobe, where @ctx is the current task's user register
+ * frame, and with interrupts enabled. On error, @dst__uninit is zeroed.
+ *
+ * Return: 0 on success, -EINVAL if the range is outside the register set,
+ * -EOPNOTSUPP for a kernel probe or if the architecture has no FP register
+ * set, -EAGAIN with interrupts disabled, or another negative error from the
+ * architecture's register set getter.
+ */
+__bpf_kfunc int bpf_get_user_fpregs(void *ctx, void *dst__uninit, u32 dst__sz,
+				    u32 offset)
+{
+	struct pt_regs *regs = ctx;
+	int ret;
+
+	/*
+	 * A uprobe gets the registers saved when current entered the kernel
+	 * from user space; kernel probes get other register frames. FP regset
+	 * getters may use local_bh_disable(), which needs IRQs on. Check the
+	 * context first: kernel probes often run with IRQs off.
+	 */
+	if (regs != task_pt_regs(current))
+		ret = -EOPNOTSUPP;
+	else if (irqs_disabled())
+		ret = -EAGAIN;
+	else
+		ret = read_user_fpregs(dst__uninit, dst__sz, offset);
+	if (ret)
+		memset(dst__uninit, 0, dst__sz);
+	return ret;
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(session_kfunc_set_ids)
@@ -3483,12 +3553,22 @@ static const struct btf_kfunc_id_set bpf_session_kfunc_set = {
 	.filter = bpf_session_filter,
 };
 
+BTF_KFUNCS_START(user_fpregs_kfunc_set_ids)
+BTF_ID_FLAGS(func, bpf_get_user_fpregs, KF_PERFMON)
+BTF_KFUNCS_END(user_fpregs_kfunc_set_ids)
+
+static const struct btf_kfunc_id_set bpf_user_fpregs_kfunc_set = {
+	.owner = THIS_MODULE,
+	.set = &user_fpregs_kfunc_set_ids,
+};
+
 static int __init bpf_trace_kfuncs_init(void)
 {
 	int err = 0;
 
 	err = err ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_KPROBE, &bpf_session_kfunc_set);
 	err = err ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_TRACING, &bpf_session_kfunc_set);
+	err = err ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_KPROBE, &bpf_user_fpregs_kfunc_set);
 
 	return err;
 }
-- 
2.56.1

