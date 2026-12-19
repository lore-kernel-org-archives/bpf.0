Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702386;
	b=g5o0YXX5IqTJSjtyoW/harPV06sWqb3lrxo3iQCp7rV/FQG/S2F//VLbqOUvTU2wmcB9
	 zMO0+TAwSZsZCQ6J34x5oF0jYRm96w9n9CQWYW7Y2VUAuwvwmcW4Iwly35jNI1ys0Je8H
	 osJ6x8z/9DKQdQKoItMCaJ4uHyrkvxiSjPdH2idsUnvIukJd/5cWghMAJ3JKdr/Cfzasx
	 odHSBP6qX347kzGbINfqz5AzpeWvS467MIYXicXsuccNmqjD7dLuxe29RisV3X1lD681s
	 CicLmKILIB1DltF4chYZyJ1dLoI5LUS/fVx282M3u7yfa2ZSoxX5AR2sNWmMGnoqHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702386;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=t+U2hkGDtti5O1i7g/PGllsEQ/d6dV0UxcLWFohwHVU=;
	b=1gWJgVbp686Dhnbjl2t6PZrbcXP8QmdOBQSf/+HzZq4B4z3GVe2aD2Ivf6/rabjPOj1Y
	 9NWuZsKOnzgQKjDpbE5gS0L9LsIs5/zeC6rMLsSHzx9oLANvnwU0BnHNGrEqdqI1qwbdg
	 wuMEau1wJnE7ExTR8BU6aeLCVF6Alj3MxrTi5Emq+bnBNTI4S8fgbFVYQw2NFQJ3jqJVf
	 dxwx8XXB0odTvsacd67Ue5MTNUnwLznuj1P1Fsz1/aYL5eck9X8N/+RsBy8SNg41Q4TxZ
	 lFVeaIhf0PAm/BuswvRdQXaS+1l4RvJT3Z7eUU3O4JoflNwY6D5cCu9v6fzaVshZCaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A37B606A32F;
	Sat, 19 Dec 2026 17:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A37B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMA2H0nowiZre6EpAA--.60642S2;
	Sun, 20 Dec 2026 01:46:16 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wBHQFfnwiZrUScPAA--.31399S2;
	Sun, 20 Dec 2026 01:46:15 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v4 1/2] bpf: Free graph roots without taking the object lock
Date: Sun, 20 Dec 2026 01:46:15 +0800
Message-ID: <20261219174615.3082633-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219160616.2099464-1-m202672221@hust.edu.cn>
References: <20261219160616.2099464-1-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMA2H0nowiZre6EpAA--.60642S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3Wr47CFWfCFyxAr17Aw4fKrg_yoWxGF47p3
	ZxGF9xCr48Xw4kWw4DJa1kuw4fZa1UWw4jkay0k34FyrsY9rZFqFn29F97ZFyYyrZ7Gr4q
	yr4jgr90vr1kZF7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQjb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAaw2AFwI
	0_Jrv_JF1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCE
	c2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14
	v26r4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26F4j6r4U
	JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw
	1lc2xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GFW3Jr1UJwCF
	x2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14
	v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY
	67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2
	IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bVc_fUUUUU=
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

Fixes: 0de2046137f9 ("bpf: Implement verifier support for rqspinlock")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/DN4SNHSNQ7E8.1Q1SW1CKDHLZS@gmail.com/
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 include/linux/bpf.h  |  6 ++----
 kernel/bpf/helpers.c | 48 +++++++++-----------------------------------
 kernel/bpf/syscall.c |  8 ++------
 3 files changed, 13 insertions(+), 49 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 953037925..8b99a3c91 100644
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
index b35b37ca0..d0ac8c76e 100644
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
@@ -2409,28 +2389,18 @@ unlock:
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
index 53b4d5c84..7fb0b552a 100644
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
-- 
2.34.1

