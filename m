Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007678;
	b=3u9iuVR/ue9gyPMpsdjrKc4yj8TyVxzE50a6/vBc/xp4MHJEhxOL3CxOb8E5ingbjMdo
	 7CEVUFm5UWwFDvjCipsbvb/EUG7y73DX8en0NR2WILR1cgfcEBbwtOgqknajOejkYGg/4
	 MMnTsVSG+3mR8UK3ejQu8Lb8HQBfIUQ+QeIHZnUB/ipPX1BtsXEgT7MQLM7P/8hUKmJKS
	 FqVIKvZg1CYQBqq6QLdipsF7VjOiioyojNVIRY5Gueo8Q85600kEXPSdeV4kRG+wFkwKO
	 wviHEB065ATnXwfLsFuTohxIo+mHhgb0FyYv4cm4SHmk3DDfQH4gFOqNrK/71Q93FMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007678;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QjNtg8kzDZOFKZVKrODf05JoAcmvb9SBYRxXg7Ret0k=;
	b=NGjZB9JMYfZGPxOgnIz1gkx7HiZiRtylpuIAj9RlZb9rxI7YaENatN+XaX+hMtkw+9G2
	 ygNaDj1rdVmuJg3xAvFDsaWehSL1vEHkNbWTXFDKkK0M3VBRKfleAUp68GoY+Mn3zcmxW
	 +Zg1uzgirs6uzajhFsPOBooKZKXoDsxVLvjmptN1R7v4dhSPMgVm9lOVMbeFIdKmwkJ5p
	 7RAkj31qCIQRCQmGFo93oqo91SGb7vl8pBbydQ4nRQtSqwBbW7OUrJoa2s5LB82yPw6Zg
	 bEwf6KmC3ofODq6h6ueNRE4+iEYLXS9krSLLcGRdlCWAKSFIrK5pJH+nvaV5H/XFqGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2736606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 03:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2736606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMA2f9Dz5gxrqlcsAA--.59013S2;
	Mon, 30 Nov 2026 11:01:07 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wCXSTzx5gxr4E6FAA--.42182S2;
	Mon, 30 Nov 2026 11:01:05 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next v2] bpf: Free graph roots without taking the object lock
Date: Mon, 30 Nov 2026 11:01:05 +0800
Message-Id: <20261130030105.27875-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b887fe56f02f8578e41cf0009da7638fb6f8ec0c.1795627805.git.m202672221@hust.edu.cn>
References: <b887fe56f02f8578e41cf0009da7638fb6f8ec0c.1795627805.git.m202672221@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMA2f9Dz5gxrqlcsAA--.59013S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3Wr47CFWfCFy5Aw48tF45trb_yoWfGF15pF
	15JF9xCr48Xw48Ww4DJa18uw4fZa1jgr4jk3y8CryFyrsagrZ2qFn2kFy8ZFy5trZ7Wr4q
	vr4jgr9Ivr4kZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBEb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r4UJVWxJr1lYx0E74
	AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20x
	vE74AGY7Cv6cx26r4fZr1UJr1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07bcdb8UUUUU
	=
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

BPF list heads and rbtree roots can be protected by a resilient spin
lock. bpf_obj_free_fields() still requires a regular spin lock to
destroy either root. If the object only has a resilient lock, cleanup
warns and skips the root, leaking the references held by the container.
Surviving refcounted nodes also retain their old owner.

Since a3a81d247651 ("bpf: Cancel special fields on map value recycle"),
map update and delete paths no longer drain roots while programs can
still access the value. The remaining root cleanup runs at map
teardown, in the memory allocator's element destructor, or after the
last owning reference to a BPF object has been dropped. No BPF program
can reach the root at that point.

Drop the lock argument from the two root destructors and drain both
containers without taking a lock. Clear each node's linkage before
publishing a NULL owner, then drop the container's reference. Keep
accepting graph roots protected by either kind of lock.

Add Alexei Starovoitov's regression test to verify that a refcounted
node can be inserted again after its resilient-lock-protected roots
are destroyed. The cleanup changes also follow his review diff.

Fixes: 0de2046137f9 ("bpf: Implement verifier support for rqspinlock")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DN4SNHSNQ7E8.1Q1SW1CKDHLZS@gmail.com/
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
Changes in v2:
- Preserve support for resilient-lock-protected roots and fix teardown,
  as suggested by Alexei.
- Add coverage for both list and rbtree node reuse after teardown.
- Correct the impact description to cover skipped cleanup and stale owners.

git apply --check passed on the base below. checkpatch reported only
that the Fixes commit was absent from the local snapshot. Its ID and
subject were verified upstream. The kernel and BPF selftests have not
been built or run for this revision.

 include/linux/bpf.h                           |  6 +--
 kernel/bpf/helpers.c                          | 48 ++++---------------
 kernel/bpf/syscall.c                          |  8 +---
 .../selftests/bpf/progs/refcounted_kptr.c     | 44 +++++++++++++++++
 4 files changed, 57 insertions(+), 49 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 4f9c2bf..c8770cc 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -673,10 +673,8 @@ void copy_map_value_locked(struct bpf_map *map, void *dst, void *src,
 void bpf_timer_cancel_and_free(void *timer);
 void bpf_wq_cancel_and_free(void *timer);
 void bpf_task_work_cancel_and_free(void *timer);
-void bpf_list_head_free(const struct btf_field *field, void *list_head,
-			struct bpf_spin_lock *spin_lock);
-void bpf_rb_root_free(const struct btf_field *field, void *rb_root,
-		      struct bpf_spin_lock *spin_lock);
+void bpf_list_head_free(const struct btf_field *field, void *list_head);
+void bpf_rb_root_free(const struct btf_field *field, void *rb_root);
 u64 bpf_arena_get_kern_vm_start(struct bpf_arena *arena);
 u64 bpf_arena_get_user_vm_start(struct bpf_arena *arena);
 /*
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 7b3e10a..4354048 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -2351,42 +2351,22 @@ bpf_base_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 }
 EXPORT_SYMBOL_GPL(bpf_base_func_proto);
 
-void bpf_list_head_free(const struct btf_field *field, void *list_head,
-			struct bpf_spin_lock *spin_lock)
+/*
+ * These helpers run only when the object containing the root is freed.
+ * No BPF program can reach the root at that point, so no lock is needed.
+ */
+void bpf_list_head_free(const struct btf_field *field, void *list_head)
 {
-	struct list_head *head = list_head, drain, *pos, *n;
-	unsigned long flags;
+	struct list_head *head = list_head, *pos, *n;
 
 	BUILD_BUG_ON(sizeof(struct list_head) > sizeof(struct bpf_list_head));
 	BUILD_BUG_ON(__alignof__(struct list_head) > __alignof__(struct bpf_list_head));
-	INIT_LIST_HEAD(&drain);
 
-	/* Do the actual list draining outside the lock to not hold the lock for
-	 * too long, and also prevent deadlocks if tracing programs end up
-	 * executing on entry/exit of functions called inside the critical
-	 * section, and end up doing map ops that call bpf_list_head_free for
-	 * the same map value again.
-	 */
-	local_irq_save(flags);
-	__bpf_spin_lock(spin_lock);
-	if (!head->next || list_empty(head))
-		goto unlock;
+	if (!head->next)
+		return;
 	list_for_each_safe(pos, n, head) {
 		struct bpf_list_node_kern *node;
 
-		node = container_of(pos, struct bpf_list_node_kern, list_head);
-		WRITE_ONCE(node->owner, BPF_PTR_POISON);
-		list_move_tail(pos, &drain);
-	}
-unlock:
-	INIT_LIST_HEAD(head);
-	__bpf_spin_unlock(spin_lock);
-	local_irq_restore(flags);
-
-	while (!list_empty(&drain)) {
-		struct bpf_list_node_kern *node;
-
-		pos = drain.next;
 		node = container_of(pos, struct bpf_list_node_kern, list_head);
 		list_del_init(pos);
 		/* Ensure __bpf_list_add() sees the node as unlinked. */
@@ -2412,28 +2392,18 @@ unlock:
 	    pos && ({ n = rb_next_postorder(pos); 1; }); \
 	    pos = n)
 
-void bpf_rb_root_free(const struct btf_field *field, void *rb_root,
-		      struct bpf_spin_lock *spin_lock)
+void bpf_rb_root_free(const struct btf_field *field, void *rb_root)
 {
 	struct rb_root_cached orig_root, *root = rb_root;
 	struct bpf_rb_node_kern *node;
 	struct rb_node *pos, *n;
-	unsigned long flags;
 	void *obj;
 
 	BUILD_BUG_ON(sizeof(struct rb_root_cached) > sizeof(struct bpf_rb_root));
 	BUILD_BUG_ON(__alignof__(struct rb_root_cached) > __alignof__(struct bpf_rb_root));
 
-	local_irq_save(flags);
-	__bpf_spin_lock(spin_lock);
 	orig_root = *root;
-	bpf_rbtree_postorder_for_each_entry_safe(pos, n, &orig_root.rb_root) {
-		node = rb_entry(pos, struct bpf_rb_node_kern, rb_node);
-		WRITE_ONCE(node->owner, BPF_PTR_POISON);
-	}
 	*root = RB_ROOT_CACHED;
-	__bpf_spin_unlock(spin_lock);
-	local_irq_restore(flags);
 
 	bpf_rbtree_postorder_for_each_entry_safe(pos, n, &orig_root.rb_root) {
 		obj = pos;
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 198438b..002ac6b 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -872,14 +872,10 @@ void bpf_obj_free_fields(const struct btf_record *rec, void *obj)
 			unpin_uptr_kaddr(*(void **)field_ptr);
 			break;
 		case BPF_LIST_HEAD:
-			if (WARN_ON_ONCE(rec->spin_lock_off < 0))
-				continue;
-			bpf_list_head_free(field, field_ptr, obj + rec->spin_lock_off);
+			bpf_list_head_free(field, field_ptr);
 			break;
 		case BPF_RB_ROOT:
-			if (WARN_ON_ONCE(rec->spin_lock_off < 0))
-				continue;
-			bpf_rb_root_free(field, field_ptr, obj + rec->spin_lock_off);
+			bpf_rb_root_free(field, field_ptr);
 			break;
 		case BPF_LIST_NODE:
 		case BPF_RB_NODE:
diff --git a/tools/testing/selftests/bpf/progs/refcounted_kptr.c b/tools/testing/selftests/bpf/progs/refcounted_kptr.c
index cae00f7..24551dd 100644
--- a/tools/testing/selftests/bpf/progs/refcounted_kptr.c
+++ b/tools/testing/selftests/bpf/progs/refcounted_kptr.c
@@ -757,6 +757,50 @@ int list_push_back_uninit_head(void *ctx)
 	return ret;
 }
 
+struct res_roots {
+	struct bpf_res_spin_lock lock;
+	struct bpf_rb_root root __contains(node_data, r);
+	struct bpf_list_head head __contains(node_data, l);
+};
+
+SEC("tc")
+__description("res_lock_roots_drop: drop of the roots unlinks the node")
+__success __retval(0)
+int res_lock_roots_drop(void *ctx)
+{
+	struct node_data *n, *m;
+	struct res_roots *o;
+	int err;
+
+	o = bpf_obj_new(typeof(*o));
+	if (!o)
+		return -1;
+	n = bpf_obj_new(typeof(*n));
+	if (!n) {
+		bpf_obj_drop(o);
+		return -2;
+	}
+
+	err = bpf_res_spin_lock(&o->lock);
+	if (!err) {
+		m = bpf_refcount_acquire(n);
+		err |= bpf_rbtree_add(&o->root, &m->r, less);
+		m = bpf_refcount_acquire(n);
+		err |= bpf_list_push_front(&o->head, &m->l);
+		bpf_res_spin_unlock(&o->lock);
+	}
+	bpf_obj_drop(o);
+
+	/* Both fail when the node is still owned by the roots in 'o' */
+	m = bpf_refcount_acquire(n);
+	bpf_spin_lock(&lock);
+	err |= bpf_rbtree_add(&root, &m->r, less);
+	err |= bpf_list_push_front(&head, &n->l);
+	bpf_spin_unlock(&lock);
+
+	return err;
+}
+
 SEC("?tc")
 __failure __msg("bpf_spin_lock at off=32 must be held for bpf_list_head")
 long list_del_without_lock_fail(void *ctx)

base-commit: b7a509bd447085118d03dd962d2cca308e283b57

-- 
2.51.0.windows.2

