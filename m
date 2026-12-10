Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942170;
	b=lnwMUfspYTRq1poemLm4O6ssgTIxdO6HHlyDcPUo3oUaxe9nye3SRpTDkya6rR8H9cxN
	 fzl+XO0hOxYLB3FyDm3Ix1d1/Zt4p05cb1XScLu0zTwIPE+0fBJMjQEoY7zfX4m2LYSRb
	 oXBc0p5ct+H+3ZxD7CJkXF2DtsocAxB1OqLWEna8jc1PJ9vBLPVrfz8aZa5FYed/qOoF6
	 Z8Uwcn4R76SP1LlLZbNOKqDoxRtxOrTpk6Wsvj/mSzGx7GbLHi0Q4heShF41oON+OMFYJ
	 pbryqvW7ei4g+DhCtTUylBSarIFBliCbS2CtI5BIr0EUdPyh1NonvpirKZ/sfJR76jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942170;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=WlfnBr18GuAOKqy2Eo7L8bLKVudOI1B2mXwEQEm4xyk=;
	b=zssYZqNeILhDBsPefqzfaRBKJoaVgBEtK+4vNBdN0cO7zPLHBcYHfvznktAnbI8/trkR
	 Cq4a5PgsLdE5c2flXoLDxWF9rnODRn5WbRNnlMVApAWMyAyj4GabBvGWVttEj7T3HSVuq
	 JzXqnH2DpfKfh1oIy6AgJohZDGMVLWSuQy6m72+4eL3Pi80MnllPa1GIcv/1vHPPfRdIW
	 Tc9KZwFc45IIJR8PTSEPiIB4kv9m5r706b0TTfBmuuq3gCspVEYLfcZ/IeYqevras5rZy
	 Rn2p1wYTF/HB/Mgb4PzV4bUJkchcYDeENAv/H9p85yP9JBqoEWITkxifroodrzFjMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d2UPuQVx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7B1606A32E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 22:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7B1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d2UPuQVx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796942170;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WlfnBr18GuAOKqy2Eo7L8bLKVudOI1B2mXwEQEm4xyk=;
	b=d2UPuQVxjv9oFHoxFY9feVd1WKCHfcYw8GtNQ6ZU1qhCC1jV+pvPHr9Tv1Ls5lA1WNjYfv
	ATMRFTtxDsLBhhNPkitufRG4P8fHCLOnawsRB9T0dy1X3lQR/xF4P8hga2SIR2sj1FTAHs
	Mb1impcjvVa8Lq3GKh5jU+n981FjrGw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-50-yZtWJoE-OCasg8pVBsNNuw-1; Thu,
 10 Dec 2026 22:36:01 +0000
X-MC-Unique: yZtWJoE-OCasg8pVBsNNuw-1
X-Mimecast-MFC-AGG-ID: yZtWJoE-OCasg8pVBsNNuw_1796942160
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 25F431800366;
	Thu, 10 Dec 2026 22:36:00 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D8A921800286;
	Thu, 10 Dec 2026 22:35:57 +0000 (UTC)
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
Subject: [PATCH bpf-next v2 1/2] bpf: Add kfunc to read user floating-point registers
Date: Thu, 10 Dec 2026 14:35:52 -0800
Message-ID: <20261210223553.2612208-2-deparker@redhat.com>
In-Reply-To: <20261210223553.2612208-1-deparker@redhat.com>
References: <20261210223553.2612208-1-deparker@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

A uprobe gets the general-purpose registers in pt_regs, but a
floating-point argument or return value is often only in a register:
the x86-64 SysV and Go register ABIs pass them in XMM registers, and
optimized code may never spill them to the stack. Add
bpf_get_user_fpregs() so a uprobe can read them.

The kfunc copies the current task's NT_PRFPREG regset, in the layout
PTRACE_GETREGSET returns. On x86-64 that is struct fxregs_state, so XMMn
is at offsetof(struct fxregs_state, xmm_space) + 16 * n. Look the regset
up with ptrace's find_regset(), made non-static for this, and copy it
with regset_get(). The regset getters save the current task's live
registers first.

Make the kfunc sleepable. Only uprobes can attach a sleepable KPROBE
program, and they run in the probed task with interrupts on, which the
getters need: some use local_bh_disable(). bpf_wq and bpf_task_work
callbacks are sleepable too, but run in another task, such as a kworker
with no FPU state, so return -EPERM there.

Return the number of bytes copied. Zero the rest of the destination, or
all of it on error. KF_PERFMON marks the kfunc as exposing user register
contents.

Signed-off-by: Derek Parker <deparker@redhat.com>
---
 Documentation/bpf/kfuncs.rst | 11 +++++++++
 include/linux/regset.h       |  3 +++
 kernel/ptrace.c              |  2 +-
 kernel/trace/bpf_trace.c     | 46 ++++++++++++++++++++++++++++++++++++
 4 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/Documentation/bpf/kfuncs.rst b/Documentation/bpf/kfuncs.rst
index ab29552cddd7..67b059eea9ba 100644
--- a/Documentation/bpf/kfuncs.rst
+++ b/Documentation/bpf/kfuncs.rst
@@ -995,3 +995,14 @@ mapping performed by these kfuncs.
 
 .. kernel-doc:: kernel/bpf/helpers.c
    :identifiers: bpf_copy_to_user bpf_user_anon_mmap bpf_user_munmap
+
+4.5 User floating-point register kfuncs
+---------------------------------------
+
+``bpf_get_user_fpregs()`` lets a sleepable uprobe read floating-point
+arguments and return values held in registers. It copies the current task's
+floating-point registers, laid out as ``PTRACE_GETREGSET`` returns them for
+``NT_PRFPREG``.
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
index 2031c3727320..128f5699e1fa 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -24,6 +24,7 @@
 #include <linux/key.h>
 #include <linux/namei.h>
 #include <linux/file.h>
+#include <linux/regset.h>
 
 #include <net/bpf_sk_storage.h>
 
@@ -3459,6 +3460,41 @@ __bpf_kfunc __u64 *bpf_session_cookie(void *ctx)
 	return session_ctx->data;
 }
 
+/**
+ * bpf_get_user_fpregs - Read the current task's user floating-point registers
+ * @dst__uninit: destination buffer; its previous contents are not read
+ * @dst__sz: size of @dst__uninit in bytes
+ *
+ * Copy up to @dst__sz bytes of the current task's floating-point register
+ * set, in the layout PTRACE_GETREGSET returns for NT_PRFPREG. A sleepable
+ * uprobe can use this to read floating-point arguments and return values.
+ * Bytes past the end of the register set, or all of @dst__uninit on error,
+ * are zeroed.
+ *
+ * Return: the number of bytes copied, -EPERM in a bpf_wq or bpf_task_work
+ * callback, -EOPNOTSUPP if the architecture has no FP register set, or
+ * another negative error from the architecture's register set getter.
+ */
+__bpf_kfunc int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz)
+{
+	const struct user_regset *regset;
+
+	memset(dst__uninit, 0, dst__sz);
+
+	/* bpf_wq and bpf_task_work callbacks don't run in a uprobe */
+	if (bpf_in_async_cb())
+		return -EPERM;
+
+	if (!IS_ENABLED(CONFIG_HAVE_ARCH_TRACEHOOK))
+		return -EOPNOTSUPP;
+
+	regset = find_regset(task_user_regset_view(current), NT_PRFPREG);
+	if (!regset)
+		return -EOPNOTSUPP;
+
+	return regset_get(current, regset, dst__sz, dst__uninit);
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(session_kfunc_set_ids)
@@ -3483,12 +3519,22 @@ static const struct btf_kfunc_id_set bpf_session_kfunc_set = {
 	.filter = bpf_session_filter,
 };
 
+BTF_KFUNCS_START(user_fpregs_kfunc_set_ids)
+BTF_ID_FLAGS(func, bpf_get_user_fpregs, KF_SLEEPABLE | KF_PERFMON)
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

