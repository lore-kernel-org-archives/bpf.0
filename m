Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014247;
	b=ReD9Dw7aYehFWKzUSy8MRluH0I+pjlBt/D9N2riw/eLmXBXajXULK932N6FpDuG8WQHr
	 Dwg/oMFo7C3PD/kx19nZMkn2zam8nhM+X3G+q+UMTbxmkGYcz57VLenGnbuTuC/sPuV2W
	 yxXa6oMEV89l8tiuGRfAzRISDe6d1Fp6K6Wp2z5AZwlVh+tsEOR7bK2qWnyfoyrd4e38T
	 TTihDUG7EC0KPTaRqp1JfieT83dH5N8eAEbpexb0zMQ+FKvsxLSwMYJvta4nOBcvMLwJs
	 Iao/rs9S6KZBXnYbW2J9eL7CHiyQsr4wl/KuayALouAz5rpzvDscY+WHGzgBjlLgqIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014247;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sNYDwy/eCosPDbGpEKh67UP6nKolbDOaYQRf4417j3Y=;
	b=UV1XP2s46ZlmKYR/t33zC6t3p43hXdX5PKcNHM7K49ewpUTv0Btnm2drQbgDYoJZd4h1
	 zlNYCyHVbN+q5tVJ9uGu1Yo0Tzwen4f+kJWwmWZ/KM4l847cPkurgL9ZzoYf9KDrzpnRs
	 gVPzBfIj0rO5npmwz40V350LgjQnlq7YRU109SgEA7QJTHDNH63qYgghogX+VFEHBHJbl
	 fgFcYx3rVf5WYjGmspoECXnYnVYArRBTLtpaq8kVcet7UHGxePCL4YgE/gsu1UJLMhodg
	 LLdVGFhs6UtXUSQvwPvGYbzvhIQNXkQPmLl4rd2gjag/89TMgJXcUNvJwDzWPzrcxQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C135B606A682;
	Wed, 23 Dec 2026 08:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C135B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMBmL8kehStrNHURAA--.43615S2;
	Wed, 23 Dec 2026 16:23:58 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wAXEZkahStr18AeAA--.45211S3;
	Wed, 23 Dec 2026 16:23:57 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v5 1/2] bpf: Free graph roots without taking the object lock
Date: Wed, 23 Dec 2026 16:23:52 +0800
Message-Id: <20261223082353.29507-2-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223082353.29507-1-m202672221@hust.edu.cn>
References: <20261223082353.29507-1-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMBmL8kehStrNHURAA--.43615S2
Authentication-Results: app2; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3JF17ZryDCFy5KrykZr4fKrg_yoWxAr48pa
	n8CF9xCr48Xw48Ww4DJan5uw4fAa1UWw4jkay0k34Fyr4F9rZFqFn29F97uFy5trZ7Gr4j
	yr4jgr90vr1kZF7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBKb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26F4j6r4UJwAv7VCjz4
	8v1sIEY20_GFW3Jr1UJwAv7VCY1x0262k0Y48FwI0_Gr1j6F4UJwAm72CE4IkC6x0Yz7v_
	Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcV
	Cjz48v1sIEY20_GFW3Jr1UJwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v2
	6r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2
	Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
	Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMI
	IF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU51a0PUUUUU=
	=
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

BPF list heads and rbtree roots can be protected by a resilient spin
lock. bpf_obj_free_fields() still requires a regular spin lock to
destroy either root. If the object only has a resilient lock, cleanup
warns and skips the root, leaking the references held by the container.
Surviving refcounted nodes also retain their old owner.

Graph roots are freed at map teardown, in the allocator's element
destructor, or after the last owning reference to a BPF object has been
dropped. No BPF program can reach the root at that point.

Drop the lock argument from the two root destructors and drain both
containers without taking a lock. Clear each node's linkage before
publishing a NULL owner, then drop the container's reference. Keep
accepting graph roots protected by either kind of lock.

This relies on commit a3a81d247651 ("bpf: Cancel special fields on map
value recycle"), which is also required for backports. It moved graph
root destruction out of the map update and delete paths. Without that
change, those paths still need the object lock.

Fixes: 0de2046137f9 ("bpf: Implement verifier support for rqspinlock")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DN4SNHSNQ7E8.1Q1SW1CKDHLZS@gmail.com/
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
Please queue this fix only for stable trees that already contain
a3a81d247651 or an equivalent change. Linux 6.18.70 lacks that
prerequisite. Linux 7.1.5 picked it up as 9ea734e2cc01.

 include/linux/bpf.h  |  6 ++----
 kernel/bpf/helpers.c | 48 +++++++++-----------------------------------
 kernel/bpf/syscall.c |  8 ++------
 3 files changed, 13 insertions(+), 49 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 9530379..8b99a3c 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -675,10 +675,8 @@ void copy_map_value_locked(struct bpf_map *map, void *dst, void *src,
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
index b35b37c..d0ac8c7 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -2348,42 +2348,22 @@ bpf_base_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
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
@@ -2409,28 +2389,18 @@ void bpf_list_head_free(const struct btf_field *field, void *list_head,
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
index 53b4d5c..7fb0b55 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -871,14 +871,10 @@ void bpf_obj_free_fields(const struct btf_record *rec, void *obj)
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

