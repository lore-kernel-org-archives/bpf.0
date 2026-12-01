Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100026;
	b=IdcdYk9SLjTMTDov1FjNnh6AzkwAM4li82r0u1I9XbQcIoBs0Bww0Xp4IV/iQocpplv+
	 g+KVQK9BiuFF+kpYO5FxaUnBYH9ShDZQIUs3o1Gn3CRFvf54VblnsUB3PosKmj91fqWwW
	 ETIU5MEePjGndzLrzbB4yZwBwgPcgpQqPMQV5g7a1GsbnggVdX3JYP1YDTd/rmmdloHhr
	 BwEcXm/d0SG6ZUS6W15S7xTb0Mhyikvwidakdcxo4RZ3izJnBTIEf5DgWaOTWzKOxQ0jo
	 htDbbWoypNOOaP73VQREV+NmyZNJRhKgmiNsjh+iQ9NpPyP/NfR+S4LMNs7SJOG5VUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=srGRz+ZhCNMAUQgeKyzJUU1c239/JL8WHuC4oExo9Cw=;
	b=ycQcT25pzpTtYUvsaeaLXKpudBA8+ntCTzsUW1Aii45eUspxH3W1Cnsd1Mq4s2lmk87b
	 C06yR+uHNi6Mhq/b9bOX+7L23EC993jAgtNbZW5I5VaXYv5gPRrHrkLZqj+zNWbZTFcd1
	 FcRvw2FBqLE608ptGlwfLNVrNujoNQHZdIw8YtjpB2JVfNA5BR5uyEVpGKmcQUFtnwnu5
	 kp1MDhHXD4o/MNWVefZDeovO6jG1XiuuZdu9qDfO0Krec50eq2G4W1GahmT1sC5gC6umF
	 md6xlvWCZak7A3Fsk849ZuR+sDldO555qecaU+WZUJd1sT0k6+tNBfvuJb0IC6aAhWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3W0nidY;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D38606A320
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D38606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H3W0nidY
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-8629eb92bebso3903519a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100025; x=1796704825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=srGRz+ZhCNMAUQgeKyzJUU1c239/JL8WHuC4oExo9Cw=;
        b=H3W0nidY2jQnqtttdMRu3p4h5l7de42NDeTyWuIkkDoLkDwk9Zi+Y7jnB8AhPANgTD
         uO8PHXBqtt6tyUQZz7c3pjGkPsQixdBmI8jB31vwDS+mn8QdewbL/DldQiMPE7As3Egy
         hnRx/lAUccRMZLLYdYB+0NDh/lKHRJnUVWXaXqLnHbgkt/yNOWKkZlyL2y7lyx5BxmQp
         tPHj89FT9hUi5XoG3PZkLqHR/pbYQ0PDmEPH0UpD2RIWRvGbGRowHwAcc6F77+kUEdE+
         zLtUozefWIHmNCwVAfRxL86ntgpqZD0WpSQ+wEKEzbgyUg8+9ms2+sfPMFJIE4FTGKX6
         J9QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100025; x=1796704825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=srGRz+ZhCNMAUQgeKyzJUU1c239/JL8WHuC4oExo9Cw=;
        b=skZeu/ZmdZa6VHZ6W9ttkmMPpT05qem8t7muwkDJSKcsiYhaKrHbpOwJhSdI5e80h9
         kPRaiRXEzNYDo8a/6ppPfeApokyhf0gM1+k5AHNQHDLY/OGGpwvWy1nBYSJFtX6BdB1X
         zjWzOHfATEOEl7lg/CXF0Jon8h9nhFaq3SlIqA/1tM6UtQEnbxqykDDhl4B7Vqk6yZMz
         ji+fFjSP8UcThmuQY+NSDuUdqVHCNP7s7sEm1ds4PPcGTuBzkeCnIqkovXpDuV9UPFHT
         nrBmfvEWesG9WZV58Zf5eqEKpevWwWu/bHHddntQ+kumnS62h0Ytum/nGdukLMBYWf32
         dspQ==
X-Gm-Message-State: APuU4Z+HJE7OmW4tg3wSeADAcRSGC2YnOFeIiG1UWT+8qAg1TQ3WmRNG
	WmrzCqrE56BhTIQ1OiLsdmhxxNM/Y+LEgSLx4am1Z5+FVcdyv2OS8ojSkdNBfqJcz9Q=
X-Gm-Gg: AZFdTZfSKLLj6RyEBECpAU1vMhsIWXmUtIHJ29JwVQpdU+NPUDg5wpDGTC2T2HFy7Lw
	GNQtpMyslC/tSF4KjZc08tSwmgd5S8DajDNscm+GPSIe0HrMsukrT+w+gGOKAkRZc4/9ZMtryb8
	x1DO0qqBHHqvnI6DQ833Lv+1F0RBrCByhlfGy8OuwemiVmv/7wP4Q6t/8ger1wX6tPKECtF8SLa
	gCtRqiWSXwkQDFkm0KJ7FSK3K3BZqWtTf0UU+BiViCfNLY6Gy33lK6cZWGjCFCAaK/vHDvXNgR+
	iXj8rmK0qkAX/DzPaEe3Z19HrusnAsegzpE00WwHZ2FfxKZOkrC6paZaa+eX874Lzh0dN5x8XQL
	Gr+jeFgBihBwbchVxQ40lQSstx6OB6xvqlavnWliolB+6U2JxzdWKuSEWm02RQ8Qjt2oS6kyt8N
	BKMFJvMoRtp6VG+6P9kWtYHATlq3zawJdnnJjk3f0u0MhqSs47slhLBJiP221tabSlX7antBmA4
	PtFyShrdJgBNfVXuPWhfRHUAQjU5t03El7S7Ypvuv5cK0RPcI9cidLJxYj/mM8wCZ+Kk3Hq1pzH
	W56Vry9FAmjdosXq3LFNgqxo8SPieuylqkiTBTD+rrvbtx0l5cGVyY2KPgWz9Z0UjrzjcAC1zXx
	j51sUiKWm+Re82M5RWBeKaCvXn1LzBDsjNXo=
X-Received: by 2002:a05:6830:4391:b0:862:cc8d:abc5 with SMTP id 46e09a7af769-86315979136mr38384872a34.12.1796100025192;
        Mon, 30 Nov 2026 20:40:25 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm9450699a34.24.2026.11.30.20.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:23 -0800 (PST)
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
Subject: [PATCH bpf-next v1 10/73] bpf: Let the comparator of bpf_rbtree_add unwind
Date: Tue,  1 Dec 2026 05:38:37 +0100
Message-ID: <aec7ac0ce4f324555b22aee0e3953a24d6fbbfc8.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12373; h=from:subject:message-id; bh=EM8CoSqv504Yqd7mkMmbXQZ1TNEo2JhkcYo28P6bQ9E=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb06N+Hl9393X5WQvV2ZEVMlnvE3s5xZ5Mn29kdXj6JYp YYIdpSwMYlwMsmKKLCX/9zEZn6j8HWi7jBtmDisTyBAGLk4BmAjXYYa/YlxhvpOqL2tpTtN+8GBNuO 7WZ3sF1lSv/v2Qv2pJqSffI0aGJsE/8yMnvStaOc36m+3pL+unzwhJ3KNSMleWd+rl4unHWQA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently the verifier rejects a comparator of bpf_rbtree_add() that can
unwind, because the kfunc has no unwind label. Give bpf_rbtree_add() and
bpf_rbtree_add_impl() one, and add them to kfunc_has_cb_pad().

When the comparator unwinds, the node is not in the tree, and the program
has let go of it: the kfunc consumes the node whichever way it returns. So
at the label the kfunc drops the node and leaves with the R0 of the
comparator. The lock of the tree is the caller's and stays held.

In the kfuncs:

- The node is unlinked before the drop, by clearing node->owner. If
  somebody else holds a reference, the node survives the drop, and with
  its owner still poisoned every later add would refuse it.
- Both kfuncs get the body inlined, because the label has to be in the
  function that the BPF code called. A call from bpf_rbtree_add_impl() to
  bpf_rbtree_add() is a tail jump on x86-64 but a real call on arm64.
- Both return long instead of int, which would cut the R0 of the
  comparator to 32 bits. The change shows in BTF. libbpf takes integers
  of any width as compatible, so a program that declares int still loads.

In the verifier, the second visit of the call after the comparator
unwound releases the reference to the node, where a return turns it into
a non-owning reference. It also invalidates all non-owning references,
as an unlock does, because the comparator was given the node as one and
may have unwound with it in R0.

The drop at the label runs the destructors of the fields of the node,
under the lock of the tree. So when the comparator can unwind
(bpf_subprog_unwinds()), the verifier rejects two kinds of programs:

- A tracing program that can run in NMI context, on a type with NMI
  unsafe fields. That is the rule of bpf_obj_drop().
- Any program, on a type with a list head, an rb root or a referenced
  kptr. Under a lock a program can call nothing that releases an object,
  and the drop must not do what the program could not. The destructor of
  a list head, for example, takes the lock in the node, and all
  bpf_spin_locks of a cpu keep the irq flags in one per-cpu word:

    bpf_spin_lock(&tree_lock)            word = flags of the program
      bpf_rbtree_add(), the comparator unwinds
        bpf_obj_free_fields(node)
          bpf_spin_lock(&node->lock)     word = 'off'
          bpf_spin_unlock(&node->lock)
    bpf_spin_unlock(&tree_lock)          restores 'off', irqs stay off

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/helpers.c  | 55 ++++++++++++++++++++++++----------
 kernel/bpf/verifier.c | 69 ++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 100 insertions(+), 24 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 7b3e10a4a97e..bc6f2a8da05e 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2011-2014 PLUMgrid, http://plumgrid.com
  */
 #include <linux/bpf.h>
+#include <linux/bpf_unwind.h>
 #include <linux/btf.h>
 #include <linux/bpf-cgroup.h>
 #include <linux/cgroup.h>
@@ -2832,17 +2833,20 @@ __bpf_kfunc struct bpf_rb_node *bpf_rbtree_remove(struct bpf_rb_root *root,
 	return (struct bpf_rb_node *)n;
 }
 
-/* Need to copy rbtree_add_cached's logic here because our 'less' is a BPF
- * program
+/*
+ * Need to copy rbtree_add_cached's logic here because our 'less' is a BPF
+ * program. The unwind label has to be in the function that the BPF code
+ * called, so the body is inlined into both kfuncs.
  */
-static int __bpf_rbtree_add(struct bpf_rb_root *root,
-			    struct bpf_rb_node_kern *node,
-			    void *less, struct btf_record *rec, u64 off)
+static __always_inline long __bpf_rbtree_add(struct bpf_rb_root *root,
+					     struct bpf_rb_node_kern *node,
+					     void *less, struct btf_record *rec, u64 off)
 {
 	struct rb_node **link = &((struct rb_root_cached *)root)->rb_root.rb_node;
 	struct rb_node *parent = NULL, *n = &node->rb_node;
 	bpf_callback_t cb = (bpf_callback_t)less;
 	bool leftmost = true;
+	u64 r0;
 
 	/* node->owner != NULL implies !RB_EMPTY_NODE(n), no need to separately
 	 * check the latter
@@ -2855,7 +2859,8 @@ static int __bpf_rbtree_add(struct bpf_rb_root *root,
 
 	while (*link) {
 		parent = *link;
-		if (cb((uintptr_t)node, (uintptr_t)parent, 0, 0, 0)) {
+		bpf_call_cb(cb, node, parent, 0, 0, 0, r0, unwound);
+		if (r0) {
 			link = &parent->rb_left;
 		} else {
 			link = &parent->rb_right;
@@ -2867,6 +2872,17 @@ static int __bpf_rbtree_add(struct bpf_rb_root *root,
 	rb_insert_color_cached(n, (struct rb_root_cached *)root, leftmost);
 	WRITE_ONCE(node->owner, root);
 	return 0;
+
+unwound:
+	/*
+	 * The comparator left with unwind_exit. The node is not in the tree, and
+	 * the caller has let go of it: unlink it for whoever else holds it, as
+	 * bpf_rb_root_free() does, and drop it, as the error path above does.
+	 */
+	smp_store_release(&node->owner, NULL);
+	__bpf_obj_drop_impl((void *)n - off, rec, false);
+	bpf_unwind_leave();
+	return r0;
 }
 
 /**
@@ -2880,25 +2896,32 @@ static int __bpf_rbtree_add(struct bpf_rb_root *root,
  * Insert @node into @root using @less. The verifier rewrites @meta and @off;
  * BPF programs do not set them.
  *
- * Return: 0 on success, or %-EINVAL if @node is already linked in a tree.
+ * Return: 0 on success, or %-EINVAL if @node is already linked in a tree. If
+ * @less unwinds or is cancelled, the kfunc drops @node and leaves the same way,
+ * with the R0 of @less.
  */
-__bpf_kfunc int bpf_rbtree_add(struct bpf_rb_root *root,
-			       struct bpf_rb_node *node,
-			       bool (less)(struct bpf_rb_node *a, const struct bpf_rb_node *b),
-			       struct btf_struct_meta *meta,
-			       u64 off)
+__bpf_kfunc notrace long bpf_rbtree_add(struct bpf_rb_root *root,
+				struct bpf_rb_node *node,
+				bool (less)(struct bpf_rb_node *a, const struct bpf_rb_node *b),
+				struct btf_struct_meta *meta,
+				u64 off)
 {
 	struct bpf_rb_node_kern *n = (void *)node;
 
 	return __bpf_rbtree_add(root, n, (void *)less, meta ? meta->record : NULL, off);
 }
+NOKPROBE_SYMBOL(bpf_rbtree_add);
 
-__bpf_kfunc int bpf_rbtree_add_impl(struct bpf_rb_root *root, struct bpf_rb_node *node,
-				    bool (less)(struct bpf_rb_node *a, const struct bpf_rb_node *b),
-				    void *meta__ign, u64 off)
+__bpf_kfunc notrace long bpf_rbtree_add_impl(struct bpf_rb_root *root, struct bpf_rb_node *node,
+				     bool (less)(struct bpf_rb_node *a, const struct bpf_rb_node *b),
+				     void *meta__ign, u64 off)
 {
-	return bpf_rbtree_add(root, node, less, meta__ign, off);
+	struct btf_struct_meta *meta = meta__ign;
+	struct bpf_rb_node_kern *n = (void *)node;
+
+	return __bpf_rbtree_add(root, n, (void *)less, meta ? meta->record : NULL, off);
 }
+NOKPROBE_SYMBOL(bpf_rbtree_add_impl);
 
 __bpf_kfunc struct bpf_rb_node *bpf_rbtree_first(struct bpf_rb_root *root)
 {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index ca8e6fad617d..35126b785f1f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -11467,10 +11467,9 @@ static bool helper_has_cb_pad(enum bpf_func_id func_id)
 	}
 }
 
-/* The kfunc calls its callback with a pad. None yet. */
 static bool kfunc_has_cb_pad(u32 btf_id)
 {
-	return false;
+	return is_bpf_rbtree_add_kfunc(btf_id);
 }
 
 static bool insn_has_cb_pad(struct bpf_insn *insn)
@@ -15928,10 +15927,23 @@ static int check_special_kfunc(struct bpf_verifier_env *env, struct bpf_call_arg
 
 static int check_return_code(struct bpf_verifier_env *env, int regno, const char *reg_name);
 
+/*
+ * Does freeing an object of this type run code that a program may not call under a lock? The
+ * destructors of a list head and of an rb root take the bpf_spin_lock in the object, and the
+ * destructor of a kptr releases another object. No other field runs code when it is freed.
+ */
+static bool obj_free_runs_dtor(const struct btf *btf, u32 btf_id)
+{
+	const struct btf_struct_meta *meta = btf_find_struct_meta(btf, btf_id);
+
+	return meta && btf_record_has_field(meta->record,
+					    BPF_GRAPH_ROOT | BPF_KPTR_REF | BPF_KPTR_PERCPU);
+}
+
 static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			    int *insn_idx_p)
 {
-	bool sleepable, rcu_lock, rcu_unlock, preempt_disable, preempt_enable;
+	bool sleepable, rcu_lock, rcu_unlock, preempt_disable, preempt_enable, nmi_prog;
 	enum bpf_prog_type prog_type = resolve_prog_type(env->prog);
 	struct bpf_reg_state *regs = cur_regs(env), unwound_r0;
 	const char *func_name, *ptr_type_name;
@@ -16049,11 +16061,12 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	if (err)
 		return err;
 
+	nmi_prog = is_tracing_prog_type(prog_type) ||
+		   /* is_tracing_prog_type() for now doesn't cover non-iterator tracing progs. */
+		   (prog_type == BPF_PROG_TYPE_TRACING && env->prog->expected_attach_type != BPF_TRACE_ITER
+		    && !env->prog->sleepable);
 	if ((is_bpf_obj_drop_kfunc(meta.func_id) ||
-	     is_bpf_percpu_obj_drop_kfunc(meta.func_id)) && (is_tracing_prog_type(prog_type) ||
-	     /* is_tracing_prog_type() for now doesn't cover non-iterator tracing progs. */
-	     (prog_type == BPF_PROG_TYPE_TRACING && env->prog->expected_attach_type != BPF_TRACE_ITER
-	      && !env->prog->sleepable))) {
+	     is_bpf_percpu_obj_drop_kfunc(meta.func_id)) && nmi_prog) {
 		struct_meta = btf_find_struct_meta(meta.arg_btf, meta.arg_btf_id);
 		if (struct_meta && btf_record_has_nmi_unsafe_fields(struct_meta->record)) {
 			verbose(env, "%s cannot be used in tracing programs on types with NMI unsafe fields\n",
@@ -16073,6 +16086,33 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	}
 
 	if (is_bpf_rbtree_add_kfunc(meta.func_id)) {
+		/*
+		 * The pad of the kfunc drops the node when the comparator
+		 * unwinds, the destructors of its fields included, which is a
+		 * bpf_obj_drop() under the rule above. The comparator unwinds
+		 * from the check of its recursion too, see check_cb_unwind().
+		 */
+		if (bpf_subprog_unwinds(&env->subprog_info[meta.subprogno]) && nmi_prog) {
+			struct_meta = btf_find_struct_meta(meta.arg_btf, meta.arg_btf_id);
+			if (struct_meta && btf_record_has_nmi_unsafe_fields(struct_meta->record)) {
+				verbose(env,
+					"%s with a comparator that unwinds cannot be used in tracing programs on types with NMI unsafe fields\n",
+					func_name);
+				return -EINVAL;
+			}
+		}
+		/*
+		 * The drop runs under the lock of the tree, where a program can call nothing that
+		 * releases an object, so no destructor of a field may run. A list head's would take
+		 * the lock in the node, and bpf_spin_locks of a cpu share one word for irq flags.
+		 */
+		if (bpf_subprog_unwinds(&env->subprog_info[meta.subprogno]) &&
+		    obj_free_runs_dtor(meta.arg_btf, meta.arg_btf_id)) {
+			verbose(env,
+				"%s with a comparator that unwinds cannot be used on types that take a lock when freed\n",
+				func_name);
+			return -EINVAL;
+		}
 		err = push_callback_call(env, insn, insn_idx, meta.subprogno,
 					 set_rbtree_add_callback_state);
 		if (err) {
@@ -16179,11 +16219,24 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	}
 
 	if (is_bpf_list_push_kfunc(meta.func_id) || is_bpf_rbtree_add_kfunc(meta.func_id)) {
-		ref_convert_owning_non_owning(env, regs[BPF_REG_2].id);
+		id = regs[BPF_REG_2].id;
 		struct_meta = btf_find_struct_meta(meta.arg_btf, meta.arg_btf_id);
 		err = record_call_fixup(env, regs[BPF_REG_2].var_off.value, struct_meta);
 		if (err)
 			return err;
+		/*
+		 * If the comparator unwound, the node is not in the tree and the kfunc has dropped
+		 * it. The comparator got the node as a non-owning reference and may have unwound
+		 * with it in R0, so all non-owning references are invalidated.
+		 */
+		if (env->cur_state->unwound) {
+			invalidate_non_owning_refs(env);
+			err = release_reference(env, id);
+			if (err)
+				return err;
+		} else {
+			ref_convert_owning_non_owning(env, id);
+		}
 	}
 
 	if ((is_kfunc_call(&meta, special_kfunc_list[KF_bpf_dynptr_slice]) ||
-- 
2.53.1-Meta

