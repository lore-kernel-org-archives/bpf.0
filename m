Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179168;
	b=1XJSxE3vybPsCi0l5dMhD89ZSImGMIOEkvohu0AJl7jR8RooOE/FTqQdexe9Z3ZfwiC8
	 7svrXHHqOIiZqxt3TSuxIhh9lNx2zHSH5hr00UUp4UyyZjzOWSyL1ANKG3e1egA3BtWGo
	 eSMBKnL6c2s7mpl81faTey6jzm7D74c5jBFq8rOsoweflWNfptXSYzfjY1k7n557246e6
	 OBEFbYDU+WHLIpwStHXPVcStWmuINit+sdAXtri654z90j9ScFuLCuCQkfWT7F7OJTqQX
	 kgD3q2n5YZoyfxk2lm5veWGKgHU4jdj1lBFINncUyHW2m10EqxR4KoUI3atxXEcHqZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HRaytBI1SjRpI3F+Fh1Ql+RUhBxMbGZrIj+4Fzsl2yc=;
	b=yqeldwMeVeaHn4Ze2DrxvE643wFpFwRR4oOErUa6HxNitX33/O6nD2A2+OJi4f8lnpVu
	 hF69DQ/EGtAekZuNsw7qUb8JanBU+tvt4IuZt9UAT+eRw7g3NRuot+r6wOvlstIhRsYmG
	 KJtT4zhhgrr3NEdiqYP/RA4XACczZHGs2+rPIosmYneHWxsp+yDXBDDFr66YH0oB/LxiQ
	 aoB4i7klmInPVEUDAwbHZy8vfb/kyBajOkGmqf60jJpKdzGlCxnncpq7Em/8noFhgciFg
	 eN5MLaqwOLvT22mkO7RelTyoyDzDfoixzR+ZxW0y4rik9Ew0REoYZX88KNybepHyN8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y6Pe/OSC";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308DE606A697
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 02:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 308DE606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6Pe/OSC
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so7635891f8f.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 18:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179166; x=1796783966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRaytBI1SjRpI3F+Fh1Ql+RUhBxMbGZrIj+4Fzsl2yc=;
        b=y6Pe/OSCQy8PT/wo8+jVq+MIbLgqHld/GBodAGiRvfLcuH43GLF+lhaciKusXX6D+N
         UIPryUOSgKU5RLCXZGw1QjWt7q3aL+fr8936GmPkh4sG7e08Ywh3TiObJtbiv2UW7Yv3
         Alt3lyeKTlFHmBRXKvLu4/I1ltJT9H5hRkaVY4nD6osWSa8lqKHcxW3fNFykJ3f+cqvz
         ANqKdawZZby4kZl4CbH5KDr0ax6Fl3JAXO5ZUgosbFBGZ5j+cVYrcOXdL/R12cVXznUx
         lm4ND6XfUrCo622lXozvC66E4IEhb57GpiOVT2eor7U/bvTs8ahTZq9/toaCM0doc05y
         SnFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179166; x=1796783966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HRaytBI1SjRpI3F+Fh1Ql+RUhBxMbGZrIj+4Fzsl2yc=;
        b=2FJUS2oSkFxBYOtVCG4IWltCXTh9crkkdx3pFqzdfdv2j3ce99k5z8DX23R0LiOjmu
         rq/uP60/27wBgFDb/BxAqZSWwrTUEiE0rl9FSB04SWZGp9IipqBC+1BNjvZNMVa8z2q1
         4pxz47noZ0LufB6/HfdPbghzkuLhGWG995D+mYuCNSlTeQDVEiuCUWa2BgfgbnNkf54/
         Y7E9+OlK+8lQHfNorCDyYLa/5u8PLkFdW5Riu2/AMyzRzhbWhz0FjNCsmC43QcHcwieR
         7juKXS55niYbA/sJoKqXHSxGBLoPFNJO8LpC9H1k2kCuR92QUrnsNGPR4dBhfqvdCVyO
         EucQ==
X-Forwarded-Encrypted: i=1; AL+hErEPq4Ruv4ACwiZZfmco9UyWwf2zMIyzwjEbaCf324mt39z5Vd81ck2l72FKJspqZFEP8vg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5iSOMRlz3S02LK12WlPqGVjrhuY+0FMOWQvO8sEOkYD4tv7nk
	AAm1hZR/eQpELpTtuVJY7pHHxb6s4VkasHOLIdBLdz/kj1PWQvhWtzu1
X-Gm-Gg: AZFdTZcHV0CWeaQB7KxZHAW6/S4rqdS0btseznkhTtYZ4CEn/DJbjHjDBY7x1wKVV2B
	t9RI5MRpC9pyRMu3eEOIX2H5UdpQcwejgV+IRPK8PV96lLKZaSR2Wo2R0/LF3yBH37larMkCdgD
	8I9sxQ3CKjG+wUDS8hy0DRlz3/SSpoG3zh2MhGrlZjpEfykrBENged6E2xjh/m8Nl+PW/pcH6Sj
	dOQEMn7sKA0YKEiGHPVGt9ZD4IqO6QhG2MuE8KnCogkWW5vwbxd/4lHNv2rQCoC7oYqlUMouzjh
	72R1BkdG6vb8ZHChnGwyeVMO0OlA/JHThAFs5DlIyV21euEq3vIlyqTwCUCAEBAj4bIdSw/rCP7
	Mq6FT0GAOWG1VjZTrggDMI95nuYqo+4DkmFzbRaGpO86zwS+66oeuDFqXB8IJ1qthGVOBQuzeBa
	r7uRIULN38kJ4NfmdDxLEyjEvmisKLnZ/5B5UxGwEbQMHIE7UFR1be1cJian5BewrGBlMmhTgD3
	hwMIqJzmiW2lgmWajxu6Zm0NYkgkVweH24lAc+lRKMjhFBTS/vC4kMi8JKOCAhHmeSEIPq3zpZQ
	ic8ppq1+YGyDz3n2WXM5kltpDkqIqTcdmqPY56lsDy2C7LYegOHAw1SS1wuccM4jl77WajTFM07
	R3Wg4208MygqAsSRIvqyLjmIHvr7rGB9IyKLDRAFuhUQj/RZMhuQoKEjDL9tHFIBKSPa6vXguEw
	aaNv9TXRgFqV8EmaK7QvWVl9CsteAroW/sUw7nfe3iWsUIbA6/R8oLGA==
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr744279505e9.24.1796179165292;
        Tue, 01 Dec 2026 18:39:25 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1056804345e9.2.2026.12.01.18.39.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 18:39:24 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Amery Hung <ameryhung@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 1/2] bpf: Move arena allocations and frees outside arena->spinlock
Date: Wed,  2 Dec 2026 03:35:05 +0100
Message-Id: <20261202023506.35176-2-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261202023506.35176-1-kmehltretter@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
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

Some arena paths allocate and free with arena->spinlock held and IRQs
disabled. range_tree_clear() and range_tree_set() call kmalloc_nolock()
when they split a free interval or add one, and kfree_nolock() when they
remove or merge intervals. arena_vm_fault() calls bpf_alloc_page(), that
is alloc_pages_nolock(), when the page it found before taking the lock
was freed meanwhile.

On PREEMPT_RT the locks behind both allocators are rtmutex-based. The
following patch, "mm: restrict can_spin_trylock() to preemptible context
on PREEMPT_RT", makes both fail when preemption is disabled. Arena
allocations at a fixed address, reservations and faults that split a
free interval would then fail on PREEMPT_RT, and frees that add an
interval would leave the range allocated.

Allocate a spare range_node before taking the lock and pass it to
range_tree_clear() and range_tree_set(). One node per call is enough: a
clear splits at most one interval and a set adds at most one. Queue the
nodes that a call removes and free them after the lock is dropped.
Reuse rb_range_size as the list link, so that struct range_node does not
grow.

arena_free_range() drops the lock between its clear and its set. It
allocates the node for the set after the pages are freed. Its clear gets
no spare: it needs one only when the whole range is free already, and
then there is nothing to do, as before. If the node for the set cannot
be allocated, the range stays allocated, as it did when kmalloc_nolock()
failed under the lock.

arena_vm_fault() now allocates the page and the node before taking the
lock. When the page that it found before taking the lock is gone, it
drops the lock, allocates and retries.

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
 kernel/bpf/arena.c      | 129 +++++++++++++++++++++++++---------------
 kernel/bpf/range_tree.c |  80 ++++++++++++++++++-------
 kernel/bpf/range_tree.h |  15 ++++-
 3 files changed, 152 insertions(+), 72 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 70a49b1200a..56ba6540618 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -282,6 +282,7 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 	struct vm_struct *kern_vm;
 	int numa_node = bpf_map_attr_numa_node(attr);
 	struct bpf_arena *arena;
+	struct range_tree_nodes range_nodes = {};
 	u64 vm_range;
 	int err = -ENOMEM;
 
@@ -331,7 +332,10 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 		goto err_free_arena;
 
 	range_tree_init(&arena->rt);
-	err = range_tree_set(&arena->rt, 0, attr->max_entries);
+	if (range_tree_nodes_prepare(&range_nodes))
+		goto err_free_scratch;
+	err = range_tree_set(&arena->rt, 0, attr->max_entries, &range_nodes);
+	range_tree_nodes_release(&range_nodes);
 	if (err)
 		goto err_free_scratch;
 	mutex_init(&arena->lock);
@@ -495,6 +499,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	struct bpf_map *map = vmf->vma->vm_file->private_data;
 	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
 	struct mem_cgroup *new_memcg, *old_memcg;
+	struct range_tree_nodes range_nodes = {};
 	LLIST_HEAD(pages);
 	struct page *page, *new_page = NULL;
 	struct apply_range_data data;
@@ -507,28 +512,18 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	kaddr = kbase + (u32)(vmf->address);
 
 	page = vmalloc_to_page((void *)kaddr);
-	if (!page && !(arena->map.map_flags & BPF_F_SEGV_ON_FAULT)) {
-		/*
-		 * Preallocate outside the lock so the allocation can reclaim;
-		 * __GFP_RETRY_MAYFAIL keeps the OOM killer out of it.
-		 */
-		bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
-		new_page = alloc_pages_node(map->numa_node,
-					    GFP_KERNEL | __GFP_ZERO |
-					    __GFP_ACCOUNT | __GFP_NOWARN |
-					    __GFP_RETRY_MAYFAIL, 0);
-		bpf_map_memcg_exit(old_memcg, new_memcg);
-	}
+	if (!page && !(arena->map.map_flags & BPF_F_SEGV_ON_FAULT))
+		goto prepare;
 
+lock:
 	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags)) {
 		/*
 		 * A failed lock means a possible deadlock was detected. Don't
 		 * return VM_FAULT_RETRY: this handler never took mmap_lock, but
 		 * the fault path would re-take it on retry and deadlock. Fail.
 		 */
-		if (new_page)
-			free_pages_nolock(new_page, 0);
-		return VM_FAULT_SIGBUS;
+		fault_ret = VM_FAULT_SIGBUS;
+		goto out_free;
 	}
 
 	page = vmalloc_to_page((void *)kaddr);
@@ -558,24 +553,16 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 		goto out_err_locked;
 	}
 
-	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
-
-	if (!new_page) {
-		/*
-		 * The probed page was freed meanwhile or preallocation failed;
-		 * try the non-blocking allocator, we cannot sleep here.
-		 */
-		new_page = bpf_alloc_page(map->numa_node, false);
-		if (!new_page) {
-			fault_ret = VM_FAULT_SIGBUS;
-			goto out_err_locked_memcg;
-		}
+	if (!new_page || !range_nodes.spare) {
+		/* The page found before locking was freed. Prepare and retry. */
+		raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+		goto prepare;
 	}
 
-	ret = range_tree_clear(&arena->rt, vmf->pgoff, 1);
+	ret = range_tree_clear(&arena->rt, vmf->pgoff, 1, &range_nodes);
 	if (ret) {
 		fault_ret = VM_FAULT_SIGBUS;
-		goto out_err_locked_memcg;
+		goto out_err_locked;
 	}
 	llist_add(&new_page->pcp_llist, &pages);
 	data.arena = arena;
@@ -586,12 +573,12 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	ret = apply_to_page_range(&init_mm, kaddr, PAGE_SIZE, apply_range_set_cb, &data);
 	if (ret) {
 		llist_del_first(&pages);
-		range_tree_set(&arena->rt, vmf->pgoff, 1);
+		WARN_ON_ONCE(range_tree_set(&arena->rt, vmf->pgoff, 1,
+					    &range_nodes));
 		fault_ret = VM_FAULT_SIGBUS;
-		goto out_err_locked_memcg;
+		goto out_err_locked;
 	}
 	flush_vmap_cache(kaddr, PAGE_SIZE);
-	bpf_map_memcg_exit(old_memcg, new_memcg);
 	/* new_page was consumed */
 	page = new_page;
 	new_page = NULL;
@@ -600,6 +587,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
 	if (new_page)
 		free_pages_nolock(new_page, 0);
+	range_tree_nodes_release(&range_nodes);
 
 	/*
 	 * A free clears the kernel pte and then takes the page lock before it
@@ -617,13 +605,32 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	put_page(page);
 	return fault_ret;
 
-out_err_locked_memcg:
-	bpf_map_memcg_exit(old_memcg, new_memcg);
 out_err_locked:
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+out_free:
 	if (new_page)
 		free_pages_nolock(new_page, 0);
+	range_tree_nodes_release(&range_nodes);
 	return fault_ret;
+
+prepare:
+	/*
+	 * Preallocate outside the lock so the allocation can reclaim;
+	 * __GFP_RETRY_MAYFAIL keeps the OOM killer out of it.
+	 */
+	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	if (!new_page)
+		new_page = alloc_pages_node(map->numa_node,
+					    GFP_KERNEL | __GFP_ZERO |
+					    __GFP_ACCOUNT | __GFP_NOWARN |
+					    __GFP_RETRY_MAYFAIL, 0);
+	range_tree_nodes_prepare(&range_nodes);
+	bpf_map_memcg_exit(old_memcg, new_memcg);
+	if (!new_page || !range_nodes.spare) {
+		fault_ret = VM_FAULT_SIGBUS;
+		goto out_free;
+	}
+	goto lock;
 }
 
 static const struct vm_operations_struct arena_vm_ops = {
@@ -749,7 +756,8 @@ static u64 clear_lo32(u64 val)
 	return val & ~(u64)~0U;
 }
 
-static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt, long *pgoff)
+static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt, long *pgoff,
+			     struct range_tree_nodes *range_nodes)
 {
 	int ret;
 
@@ -758,7 +766,7 @@ static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt,
 		ret = is_range_tree_set(&arena->rt, *pgoff, page_cnt);
 		if (ret)
 			return ret;
-		return range_tree_clear(&arena->rt, *pgoff, page_cnt);
+		return range_tree_clear(&arena->rt, *pgoff, page_cnt, range_nodes);
 	}
 
 	ret = range_tree_find(&arena->rt, page_cnt);
@@ -767,7 +775,7 @@ static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt,
 
 	*pgoff = ret;
 
-	return range_tree_clear(&arena->rt, *pgoff, page_cnt);
+	return range_tree_clear(&arena->rt, *pgoff, page_cnt, range_nodes);
 }
 
 /*
@@ -781,6 +789,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	long page_cnt_max = (arena->user_vm_end - arena->user_vm_start) >> PAGE_SHIFT;
 	u64 kern_vm_start = bpf_arena_get_kern_vm_start(arena);
 	struct mem_cgroup *new_memcg, *old_memcg;
+	struct range_tree_nodes range_nodes = {};
 	struct apply_range_data data;
 	LLIST_HEAD(pages);
 	long mapped = 0;
@@ -806,6 +815,8 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 			return 0;
 	}
 	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	if (range_tree_nodes_prepare(&range_nodes))
+		goto out_memcg;
 
 	ret = bpf_alloc_pages(node_id, page_cnt, &pages, sleepable);
 	if (ret)
@@ -820,7 +831,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
 		goto out_free_pages;
 
-	ret = arena_adjust_tree(arena, uaddr, page_cnt, &pgoff);
+	ret = arena_adjust_tree(arena, uaddr, page_cnt, &pgoff, &range_nodes);
 	if (ret) {
 		raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
 		goto out_free_pages;
@@ -862,6 +873,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	bpf_free_pages(&pages);
 
 out_memcg:
+	range_tree_nodes_release(&range_nodes);
 	bpf_map_memcg_exit(old_memcg, new_memcg);
 
 	return addr;
@@ -939,6 +951,7 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	u64 full_uaddr = clear_lo32(arena->user_vm_start) + uaddr;
 	long kaddr = bpf_arena_get_kern_vm_start(arena) + uaddr;
 	long pgoff = compute_pgoff(arena, uaddr);
+	struct range_tree_nodes range_nodes = {};
 	struct clear_range_data cdata;
 	struct llist_node *pos, *t;
 	LLIST_HEAD(free_pages);
@@ -954,11 +967,12 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 		return ret;
 
 	/*
-	 * Take the free pages of the range too. It allocates, and can fail,
-	 * only when the whole range is free. Then there is nothing to do.
+	 * Take the free pages of the range too. Without a spare node this
+	 * fails only when the whole range is free. Then there is nothing to do.
 	 */
-	if (range_tree_clear(&arena->rt, pgoff, page_cnt)) {
+	if (range_tree_clear(&arena->rt, pgoff, page_cnt, &range_nodes)) {
 		raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+		range_tree_nodes_release(&range_nodes);
 		return 0;
 	}
 
@@ -970,6 +984,7 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 
 	/* drop the lock to do the tlb flush and zap pages */
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	range_tree_nodes_release(&range_nodes);
 
 	/* wait for arena_vm_fault() that found the page before its pte was cleared */
 	llist_for_each_entry(page, free_pages.first, pcp_llist) {
@@ -996,11 +1011,18 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 		__free_page(page);
 	}
 
+	/*
+	 * The set needs a node when neither neighbour is free. Allocate it now
+	 * that the pages are back. If that fails, the range stays allocated.
+	 */
+	range_tree_nodes_prepare(&range_nodes);
+
 	/* The callers hold no other rqspinlock, so this one can only time out */
 	while (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
 		cond_resched();
-	range_tree_set(&arena->rt, pgoff, page_cnt);
+	range_tree_set(&arena->rt, pgoff, page_cnt, &range_nodes);
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	range_tree_nodes_release(&range_nodes);
 	return 0;
 }
 
@@ -1057,6 +1079,7 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 {
 	long page_cnt_max = (arena->user_vm_end - arena->user_vm_start) >> PAGE_SHIFT;
 	struct mem_cgroup *new_memcg, *old_memcg;
+	struct range_tree_nodes range_nodes = {};
 	unsigned long flags;
 	long pgoff;
 	int ret;
@@ -1068,8 +1091,16 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 	if (pgoff + page_cnt > page_cnt_max)
 		return -EINVAL;
 
-	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
-		return -EBUSY;
+	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	if (range_tree_nodes_prepare(&range_nodes)) {
+		ret = -ENOMEM;
+		goto out_memcg;
+	}
+
+	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags)) {
+		ret = -EBUSY;
+		goto out_free_node;
+	}
 
 	/* Cannot guard already allocated pages. */
 	ret = is_range_tree_set(&arena->rt, pgoff, page_cnt);
@@ -1079,11 +1110,13 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 	}
 
 	/* "Allocate" the region to prevent it from being allocated. */
-	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
-	ret = range_tree_clear(&arena->rt, pgoff, page_cnt);
-	bpf_map_memcg_exit(old_memcg, new_memcg);
+	ret = range_tree_clear(&arena->rt, pgoff, page_cnt, &range_nodes);
 out:
 	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+out_free_node:
+	range_tree_nodes_release(&range_nodes);
+out_memcg:
+	bpf_map_memcg_exit(old_memcg, new_memcg);
 	return ret;
 }
 
diff --git a/kernel/bpf/range_tree.c b/kernel/bpf/range_tree.c
index 2460e78d6a5..db8cf5dce94 100644
--- a/kernel/bpf/range_tree.c
+++ b/kernel/bpf/range_tree.c
@@ -20,27 +20,61 @@
  * in commit 6772fcc8890a ("xfs: convert xbitmap to interval tree").
  *
  * The implementation relies on external lock to protect rbtree-s.
- * The alloc/free of range_node-s is done via kmalloc_nolock().
+ * Callers allocate a spare range_node before taking that lock. Removed nodes
+ * are queued and freed after dropping the lock.
  *
  * bpf arena is using range_tree to represent unallocated slots.
  * At init time:
- *   range_tree_set(rt, 0, max);
+ *   range_tree_set(rt, 0, max, nodes);
  * Then:
  *   start = range_tree_find(rt, len);
  *   if (start >= 0)
- *     range_tree_clear(rt, start, len);
+ *     range_tree_clear(rt, start, len, nodes);
  * to find free range and mark slots as allocated and later:
- *   range_tree_set(rt, start, len);
+ *   range_tree_set(rt, start, len, nodes);
  * to mark as unallocated after use.
  */
 struct range_node {
 	struct rb_node rn_rbnode;
-	struct rb_node rb_range_size;
+	union {
+		struct rb_node rb_range_size;
+		/* Out of both trees, waiting to be freed */
+		struct range_node *next;
+	};
 	u32 rn_start;
 	u32 rn_last; /* inclusive */
 	u32 __rn_subtree_last;
 };
 
+/* Make sure @nodes holds a spare node. Call it without the tree lock held. */
+int range_tree_nodes_prepare(struct range_tree_nodes *nodes)
+{
+	if (!nodes->spare)
+		nodes->spare = kmalloc_nolock(sizeof(struct range_node),
+					      __GFP_ACCOUNT, NUMA_NO_NODE);
+	return nodes->spare ? 0 : -ENOMEM;
+}
+
+void range_tree_nodes_release(struct range_tree_nodes *nodes)
+{
+	struct range_node *node, *next;
+
+	kfree_nolock(nodes->spare);
+	for (node = nodes->to_free; node; node = next) {
+		next = node->next;
+		kfree_nolock(node);
+	}
+	nodes->spare = NULL;
+	nodes->to_free = NULL;
+}
+
+static void range_tree_node_defer_free(struct range_tree_nodes *nodes,
+				       struct range_node *node)
+{
+	node->next = nodes->to_free;
+	nodes->to_free = node;
+}
+
 static struct range_node *rb_to_range_node(struct rb_node *rb)
 {
 	return rb_entry(rb, struct range_node, rb_range_size);
@@ -133,7 +167,8 @@ range_it_iter_first(struct range_tree *rt, u32 start, u32 last)
 }
 
 /* Clear the range in this range tree */
-int range_tree_clear(struct range_tree *rt, u32 start, u32 len)
+int range_tree_clear(struct range_tree *rt, u32 start, u32 len,
+		     struct range_tree_nodes *nodes)
 {
 	u32 last = start + len - 1;
 	struct range_node *new_rn;
@@ -144,14 +179,13 @@ int range_tree_clear(struct range_tree *rt, u32 start, u32 len)
 			u32 old_last = rn->rn_last;
 
 			/*
-			 * Pre-allocate the right-half node before modifying
-			 * the tree. If allocation fails we return -ENOMEM
-			 * without altering the range tree.
+			 * Use the node allocated before the caller took the lock.
+			 * Without it, leave the tree unchanged.
 			 */
-			new_rn = kmalloc_nolock(sizeof(struct range_node),
-						__GFP_ACCOUNT, NUMA_NO_NODE);
-			if (!new_rn)
+			if (!nodes->spare)
 				return -ENOMEM;
+			new_rn = nodes->spare;
+			nodes->spare = NULL;
 
 			/* Overlaps with the entire clearing range */
 			range_it_remove(rn, rt);
@@ -176,7 +210,7 @@ int range_tree_clear(struct range_tree *rt, u32 start, u32 len)
 		} else {
 			/* in the middle of the clearing range */
 			range_it_remove(rn, rt);
-			kfree_nolock(rn);
+			range_tree_node_defer_free(nodes, rn);
 		}
 	}
 	return 0;
@@ -196,7 +230,8 @@ int is_range_tree_set(struct range_tree *rt, u32 start, u32 len)
 }
 
 /* Set the range in this range tree */
-int range_tree_set(struct range_tree *rt, u32 start, u32 len)
+int range_tree_set(struct range_tree *rt, u32 start, u32 len,
+		   struct range_tree_nodes *nodes)
 {
 	u32 last = start + len - 1;
 	struct range_node *new_rn = NULL;
@@ -212,16 +247,16 @@ int range_tree_set(struct range_tree *rt, u32 start, u32 len)
 	left = range_it_iter_first(rt, start - 1, start - 1);
 	right = range_it_iter_first(rt, last + 1, last + 1);
 	if (!left && !right) {
-		new_rn = kmalloc_nolock(sizeof(struct range_node),
-					__GFP_ACCOUNT, NUMA_NO_NODE);
-		if (!new_rn)
+		if (!nodes->spare)
 			return -ENOMEM;
+		new_rn = nodes->spare;
+		nodes->spare = NULL;
 	}
 
 	/* Clear out everything in the range we want to set. */
-	err = range_tree_clear(rt, start, len);
+	err = range_tree_clear(rt, start, len, nodes);
 	if (err)
-		goto out_free_new;
+		goto out_restore_spare;
 
 	if (left && right) {
 		/* Combine left and right adjacent ranges */
@@ -229,7 +264,7 @@ int range_tree_set(struct range_tree *rt, u32 start, u32 len)
 		range_it_remove(right, rt);
 		left->rn_last = right->rn_last;
 		range_it_insert(left, rt);
-		kfree_nolock(right);
+		range_tree_node_defer_free(nodes, right);
 	} else if (left) {
 		/* Combine with the left range */
 		range_it_remove(left, rt);
@@ -248,8 +283,9 @@ int range_tree_set(struct range_tree *rt, u32 start, u32 len)
 	}
 	return 0;
 
-out_free_new:
-	kfree_nolock(new_rn);
+out_restore_spare:
+	if (new_rn)
+		nodes->spare = new_rn;
 	return err;
 }
 
diff --git a/kernel/bpf/range_tree.h b/kernel/bpf/range_tree.h
index ff0b9110eb7..e028c37c557 100644
--- a/kernel/bpf/range_tree.h
+++ b/kernel/bpf/range_tree.h
@@ -3,6 +3,13 @@
 #ifndef _RANGE_TREE_H
 #define _RANGE_TREE_H 1
 
+struct range_node;
+
+struct range_tree_nodes {
+	struct range_node *spare;
+	struct range_node *to_free;
+};
+
 struct range_tree {
 	/* root of interval tree */
 	struct rb_root_cached it_root;
@@ -13,8 +20,12 @@ struct range_tree {
 void range_tree_init(struct range_tree *rt);
 void range_tree_destroy(struct range_tree *rt);
 
-int range_tree_clear(struct range_tree *rt, u32 start, u32 len);
-int range_tree_set(struct range_tree *rt, u32 start, u32 len);
+int range_tree_nodes_prepare(struct range_tree_nodes *nodes);
+void range_tree_nodes_release(struct range_tree_nodes *nodes);
+int range_tree_clear(struct range_tree *rt, u32 start, u32 len,
+		     struct range_tree_nodes *nodes);
+int range_tree_set(struct range_tree *rt, u32 start, u32 len,
+		   struct range_tree_nodes *nodes);
 int is_range_tree_set(struct range_tree *rt, u32 start, u32 len);
 s64 range_tree_find(struct range_tree *rt, u32 len);
 
-- 
2.39.5 (Apple Git-154)

