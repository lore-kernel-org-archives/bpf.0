Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350884;
	b=NVWNbZ87gYFMG/3mOTB0Fprht57LRhcm9h7LfrbwtV6OVEwWpdpaKegD/tkovCB3GYF0
	 uZ/e92shIfkdA+yqV+ziy8TCqO1OuQNSapUEYqG3K7zpDJHlLX3hV6laWIIKBGtEmGllR
	 oanIBLbd/0/s94xstHUSsD8rSU51TO9HgAYu6pi6ANDZ8SZD3pn3QeU9wken5NzUUhveI
	 VM1u0CbqLRQ27TFNraPPz6OGMD0QHl/5sWOHQn1azhwcA+B43ZTT/vPVRkdpXWLgmPvAp
	 lRZB7A1pIJqzcV4+nKRb2Wn7txvdFx8pq1skbu7Gk9MMMTmDB+kuypinoqVhv6GoauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350884;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=EVBF61drri02AkMaHLmu3iVCZ/KS2/FP0HtToS0ezLU=;
	b=u7xoZs42ja+0NykKfDSkxqXs+6E5MUhRe0zsxH3wZKVNix0AVxbT1DzT/pamqWoIQEzJ
	 PsINORSxwzgqosBlpQdQ8NG096rqre7VoT7MKj5Ip1kD5sxiFmUZsFUd9VgjLQWA8Xu89
	 O6//NvcGIipYDVpvxroMy4znZJX1ogBpOQ1XNbpR5RkbmRfQ++dvnWz+wZJIVj1mJR1/I
	 ZxB1o9Oa4piCZxtiwRGTqfNABGpw/GcHEz48OSHA73BUnJ+GpRp2Hu3GE7IpU5yAbSVFH
	 zCoq+/DWnoDcmZIfHLGHMIrUmKOcJAtO3MiIVe1zzYwkAykX4rs1ava6ZdALCx0cX/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JrfcQRkK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3685E606A326
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3685E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JrfcQRkK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797350883;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EVBF61drri02AkMaHLmu3iVCZ/KS2/FP0HtToS0ezLU=;
	b=JrfcQRkKRwLab9FBhr3o9CHBT4bNAOm5vcnfaLXBFkYdA3ITW51OUP80JP6GU16WtS4D3L
	bahhh39eSXhCOeU1bM3FXIhq6bRtwb89+DLG/Yrx9bewfBiPQYel07tFU46j3+5AOSsmHz
	VT8sMKfkmzqMDy3A5SOko2BO1PKD+tM=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-484-jdzR1FNmO5mLqRxgyT-H8w-1; Tue,
 15 Dec 2026 16:07:56 +0000
X-MC-Unique: jdzR1FNmO5mLqRxgyT-H8w-1
X-Mimecast-MFC-AGG-ID: jdzR1FNmO5mLqRxgyT-H8w_1797350874
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id ACD4A1956079;
	Tue, 15 Dec 2026 16:07:53 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 848551800BFB;
	Tue, 15 Dec 2026 16:07:51 +0000 (UTC)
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
Subject: [PATCH bpf-next v3 1/2] bpf: Add kfunc to read user floating-point registers
Date: Tue, 15 Dec 2026 08:07:46 -0800
Message-ID: <20261215160747.3000160-2-deparker@redhat.com>
In-Reply-To: <20261215160747.3000160-1-deparker@redhat.com>
References: <20261215160747.3000160-1-deparker@redhat.com>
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
up with ptrace's find_regset(), made non-static for this, and read it
with regset_get_alloc(), as ptrace does. Some getters store through
typed pointers, so they need its aligned buffer rather than the BPF
program's. The getters save the current task's live registers first.

Make the kfunc sleepable. Only uprobes can attach a sleepable KPROBE
program, and they run in the probed task with interrupts on, which the
getters need: some use local_bh_disable(). bpf_wq and bpf_task_work
callbacks are sleepable too, but run in another task, such as a kworker
with no FPU state, so return -EPERM there.

Return the number of bytes copied. KF_PERFMON marks the kfunc as
exposing user register contents.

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
index 2031c3727320..5ed4e9bd135e 100644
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
+ *
+ * Return: the number of bytes copied, -EPERM in a bpf_wq or bpf_task_work
+ * callback, -EOPNOTSUPP if the architecture has no FP register set, -ENOMEM,
+ * or another negative error from the architecture's register set getter.
+ */
+__bpf_kfunc int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz)
+{
+	const struct user_regset *regset;
+	void *buf;
+	int ret;
+
+	/* bpf_wq and bpf_task_work callbacks don't run in a uprobe */
+	if (bpf_in_async_cb())
+		return -EPERM;
+
+	regset = find_regset(task_user_regset_view(current), NT_PRFPREG);
+	if (!regset)
+		return -EOPNOTSUPP;
+
+	/* As ptrace does, give the getter an aligned buffer */
+	ret = regset_get_alloc(current, regset, dst__sz, &buf);
+	if (ret > 0)
+		memcpy(dst__uninit, buf, ret);
+	kvfree(buf);
+	return ret;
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

