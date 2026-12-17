Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527226;
	b=pss7fqbJ+lvpztPJ8dOzQz80C3+0bZaxHWXoY0yAxvmFPppCsJgx+PZmSSAvRD3EUb4D
	 ukatlWDlRDB2tMCSPBRwFQG9M99qhS37J0wq+9/0M/+O2aAWAx29QIkiFRRHci6z0uWdc
	 +LApZUsqiDqSMWj4ks8TddbzC9UQyChwCPuEHJHSJF9Yyv1iT050cnH5XGkHgOSoFrUQC
	 l/97xXUFqrkFJsvHsByJiNLvFL7a48+AwBK62C1UCgkalabUakXBWizC+y1AB1+G5cpi1
	 Q6ya6JVYMaDTWVA1iU03I7tSbKujrHjdcEeepLBCeArDY6jkZ8D5UJYUp6lJIp4WAfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=A2S87JHADXu0Owb8ep83nPjDZtJkm/sA5mA3SYitkls=;
	b=1LQ+MT6hu4iA6nY5vg5o2pImdrR34LlMf8MdMIz0GfQL9GBu0Fsvp/tnmiCBug/G6zuu
	 zlk2tcJBpnh/o6eq595Nlei6Gnm5oXACr7xoLvcmqtvKJMMpOcMj5vgZD9LJ+y7zL/uKO
	 yXa8LDGb1GBtT8Dy/KQcab/6Q0D3Y4dHPQfayQokP9V0tKDhFrCHm59o1yvUP4VDU9Elu
	 HenIR5SWLMm1VGqwCaxtMPMs4jRQhb40Ud2Xb61AidPBdMh1B2vDNY6R445nvFyhlElaY
	 KfZSaHpm9dPb6/HdcI+vJ2iz0g6nN3OQdH62Fvy22NYRYmwn4f+JrKHBFFvjwIkM0kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xpjm53v7;
	arc=none smtp.remote-ip=74.125.230.193
Received: from mail-qk2-f1.google.com (mail-qk2-f1.google.com [74.125.230.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A490E606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A490E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xpjm53v7
Received: by mail-qk2-f1.google.com with SMTP id d75a77b69052e-55eac4ac84dso8894461cf.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527224; x=1798132024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2S87JHADXu0Owb8ep83nPjDZtJkm/sA5mA3SYitkls=;
        b=Xpjm53v7Zte9r05Djcl97VD1HnzG6hUVLAYtgNv58xRsw7dJWoEWAPGrEsthAwVrXS
         bynbAYEBH5a/MlVz4H7PF2khhOXnOEpT85WPVFG4rvDlURzif7W1mZTD4Hw7LzUgTfQ9
         0xI+6M/RBBxGGlJMBio3OuLkAZTEKFFd6z0ZiXp8aPpv2hP88bRghkRvVMeP8KqxM7OS
         NLhOnsIHYzK/iWBX6oXHvRj3ZZLvmI7xuxLgjQc5jddrqYm00SMUVvnORwa3VKEESCOU
         NTQGpnXo+aO8whLz94H/pXlPrdl/M3tsEjc6GmbZeuyO5pC0oER6TxQkoBYoqygLHglp
         nv3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527224; x=1798132024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2S87JHADXu0Owb8ep83nPjDZtJkm/sA5mA3SYitkls=;
        b=0J3QrUSjSmQq+DkXmOVO+mww56NJmm+GkkNXf61n5kuQ0pU9BrQrBNaSmEvCDdEJIj
         HPo4Cww0OAwp6WwQ5thAYwwXIDGfMMOM5qEqa4Qyx2vga62f75+E+fv7WfhTtSpifYyD
         Av/cgO5/eqoVxO31R5UiLXfgk16JXtw+YupQCqBNsUwuJwrHXNqUemrE24h8LuGjLD3Y
         uyIKxzcX/oiBsj4OrrLkN7NN9155Kbbl3E3erI9scHM1rwQfWopfaJL/JpW0P3BPPt77
         y8qZuwhoP8yRPGALCp8qWj5tsyifZgqwBrtVX+znEj7IapCqhEQHCwrfom3epivre1x/
         2tcA==
X-Gm-Message-State: AB4q+uFd03IaDBEStHNmS10O/x7A72Z4jRo0xvf7Kk8n8FBdGdlwSyVp
	xW1IjYXbPFS+2WenqGWQGG9SvzMhqfBcVMtdMCJ1HEP085ET6yPIiHQ2/f1BBr5H25Y=
X-Gm-Gg: AZFdTZcJZdYiF167GkxYEFXJlnphYX3OQFWHEc6yOo672/d9rdEu+pYlDT8ruMFy+s1
	w5YUFVZ88JIjMdcQQJsbD57h4KacbFwA0VucSvBQl7nYi2FUQTxH1I8c/OM23b7Lh05raYTBasu
	S5NttqMcFpEljHDC2DFSqyeJyhhjNUxq7+ejLX0cn8H611mxR6m+jgOtQAJoaUYYPn32kgwSguc
	QCsRA+O/2wVts2wvTvuBImvJfXHmy36jfQB9xxqnYtEcP+45hmt3mr/YagP/HeaY+bvd55uJOWm
	Hhd4/UOkn0mCefLbct3R3LEEFfIhdF/q2VzDQ8EsgO+a795XtDLJ5puAOy2VtdRMuOmMIocbMxG
	aOPdsta27PYUPZL3XySel7z0y5B+Qg0E3LF1qAoHzVy9gDhHKYGmHXWhZwvJVn8CxcXZh0019ol
	YPKQgTvTOCPblDsZ8BGoyaFo9j5YQnIldoyG9oJZxZ1Ldmu9gzcdW70M5IJQDaT8D6v5OfSH603
	RRA7cAVWLMsQDLhUu+ob5jmhtctEEftAxBalt3eYkLkmO4352+rcP5ehFayohWloSJDm5Dr9yiz
	vA+BLOfQFWhzagf+myW+WrcUqtsKi9stD/uzQuSoxqQDQcVOq77nsIQi6taBKVBbG+iTDfYV+wR
	RpY94UyS53gjIlPIVefweWheQnkMXxEnKUTNBR0u4jcmdIIECcFJPK1Pohw==
X-Received: by 2002:a05:620a:2a0f:b0:949:733e:dde5 with SMTP id af79cd13be357-94f13849667mr442911985a.66.1797527224097;
        Thu, 17 Dec 2026 09:07:04 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:11::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm454726885a.36.2026.12.17.09.07.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:03 -0800 (PST)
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
Subject: [PATCH bpf-next v1 11/36] bpf: Move the arena's kernel range into struct arena_base
Date: Thu, 17 Dec 2026 18:06:13 +0100
Message-ID: <85007c4c0c4f81826765e44a7a5dbed6f2a21e6d.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=19888; h=from:subject:message-id; bh=Y4lpc+5qL/c+fTRIuLaJ+RVdtclM3EYDwpmHWrR8Img=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTDWC7eiPw7kPMuevtFGLZWNtvKdgsnHdC1O2+lbVu5dX m77oKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwERuPmP4Z14WFvt8gfy95NY5ESIVju v9sj87iR4+9EbR1VcuR1Snn5Fh4qqlkzL3JrPXHrTnKlKym3j5necbNssVv8wepSYc49vEBAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The kernel side of an arena map, its kernel range, is the range of
kernel addresses that programs access the arena at, together with the
range tree of its free pages, its scratch page and the work that frees
pages. Typed arenas, added later in the series, give a map one more
kernel range for each struct type, so the map needs these as a unit.

Move them from struct bpf_arena into struct arena_base, embedded in
struct bpf_arena as the member raw, for the raw arena that user space
maps, with a pointer back to the map. The fault lookup tree, the PTE
callbacks and the free worker now work on an arena_base. No functional
change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 177 ++++++++++++++++++++++++---------------------
 1 file changed, 96 insertions(+), 81 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index b9aa9227a46c..9c270dbd1740 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -55,27 +55,40 @@ static DEFINE_SPINLOCK(arena_tree_lock);
 
 static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt, bool sleepable);
 
+/*
+ * The kernel range of an arena: the kernel addresses that programs access it
+ * at, the range tree of its free pages, and the work that frees pages.
+ * bpf_arena.raw is the kernel range described at the top of this file, which
+ * user space maps too; it is called the raw arena below.
+ */
+struct arena_base {
+	struct bpf_arena *arena;
+	struct latch_tree_node tnode;	/* in arena_tree, looked up by address on a fault */
+	struct vm_struct *vm;
+	struct page *scratch_page;
+
+	/* Protects the range tree and nr_pages. */
+	rqspinlock_t spinlock;
+	struct range_tree rt;		/* free pages */
+	u64 nr_pages;
+
+	/* Deferred frees, done in a context that can sleep. */
+	struct irq_work free_irq;
+	struct work_struct free_work;
+	struct llist_head free_spans;
+};
+
 struct bpf_arena {
 	struct bpf_map map;
-	struct latch_tree_node tnode;
+	struct arena_base raw;
 	struct rcu_work destroy_work;
 	u64 user_vm_start;
 	u64 user_vm_end;
-	struct vm_struct *kern_vm;
-	struct page *scratch_page;
-	struct range_tree rt;
-	/* protects rt and nr_pages */
-	rqspinlock_t spinlock;
-	/* number of pages currently populated in the arena */
-	u64 nr_pages;
 	struct list_head vma_list;
 	/* protects vma_list */
 	struct mutex lock;
 	u64 zap_gen;
 	struct mutex zap_mutex;
-	struct irq_work     free_irq;
-	struct work_struct  free_work;
-	struct llist_head   free_spans;
 	struct arena_stacks __percpu *stacks;
 };
 
@@ -116,7 +129,7 @@ struct arena_free_span {
 
 u64 bpf_arena_get_kern_vm_start(struct bpf_arena *arena)
 {
-	return arena ? (u64) (long) arena->kern_vm->addr + GUARD_SZ / 2 : 0;
+	return arena ? (u64) (long) arena->raw.vm->addr + GUARD_SZ / 2 : 0;
 }
 
 u64 bpf_arena_get_user_vm_start(struct bpf_arena *arena)
@@ -153,16 +166,16 @@ struct bpf_map *bpf_prog_arena(struct bpf_prog *prog)
 static __always_inline bool arena_tree_less(struct latch_tree_node *a,
 					   struct latch_tree_node *b)
 {
-	struct bpf_arena *arena_a = container_of(a, struct bpf_arena, tnode);
-	struct bpf_arena *arena_b = container_of(b, struct bpf_arena, tnode);
+	struct arena_base *left = container_of(a, struct arena_base, tnode);
+	struct arena_base *right = container_of(b, struct arena_base, tnode);
 
-	return bpf_arena_get_kern_vm_start(arena_a) < bpf_arena_get_kern_vm_start(arena_b);
+	return bpf_arena_get_kern_vm_start(left->arena) < bpf_arena_get_kern_vm_start(right->arena);
 }
 
 static __always_inline int arena_tree_comp(void *key, struct latch_tree_node *node)
 {
-	struct bpf_arena *arena = container_of(node, struct bpf_arena, tnode);
-	unsigned long kbase = bpf_arena_get_kern_vm_start(arena);
+	struct arena_base *base = container_of(node, struct arena_base, tnode);
+	unsigned long kbase = bpf_arena_get_kern_vm_start(base->arena);
 	unsigned long addr = (unsigned long)key;
 
 	if (addr < kbase)
@@ -208,7 +221,7 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
 }
 
 struct apply_range_data {
-	struct bpf_arena *arena;
+	struct arena_base *base;
 	struct llist_head *pages;
 	int i;
 	bool can_flush;	/* the caller can flush TLB of all cpus after it drops the lock */
@@ -216,7 +229,7 @@ struct apply_range_data {
 };
 
 struct clear_range_data {
-	struct bpf_arena *arena;
+	struct arena_base *base;
 	struct llist_head *free_pages;
 };
 
@@ -251,7 +264,7 @@ static int apply_range_set_cb(pte_t *pte, unsigned long addr, void *data)
 
 		if (pte_none(old))
 			continue;
-		if (WARN_ON_ONCE(pte_page(old) != d->arena->scratch_page))
+		if (WARN_ON_ONCE(pte_page(old) != d->base->scratch_page))
 			return -EBUSY;
 #ifndef flush_tlb_before_set
 		/* The scratch page is in TLB, and it takes an IPI to flush it */
@@ -274,7 +287,7 @@ static int apply_range_set_cb(pte_t *pte, unsigned long addr, void *data)
 #endif
 	WARN_ON_ONCE(llist_del_first(d->pages) != node);
 	d->i++;
-	WRITE_ONCE(d->arena->nr_pages, d->arena->nr_pages + 1);
+	WRITE_ONCE(d->base->nr_pages, d->base->nr_pages + 1);
 	return 0;
 }
 
@@ -306,11 +319,11 @@ static int apply_range_clear_cb(pte_t *pte, unsigned long addr, void *data)
 	 * scratches its PTE. A later bpf_arena_free_pages() over that range walks
 	 * here. Without the skip, scratch_page would be freed.
 	 */
-	if (page == d->arena->scratch_page)
+	if (page == d->base->scratch_page)
 		return 0;
 
 	__llist_add(&page->pcp_llist, d->free_pages);
-	WRITE_ONCE(d->arena->nr_pages, d->arena->nr_pages - 1);
+	WRITE_ONCE(d->base->nr_pages, d->base->nr_pages - 1);
 	return 0;
 }
 
@@ -377,42 +390,43 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 	if (!arena)
 		goto err;
 
-	arena->kern_vm = kern_vm;
+	arena->raw.arena = arena;
+	arena->raw.vm = kern_vm;
 	arena->user_vm_start = attr->map_extra;
 	if (arena->user_vm_start)
 		arena->user_vm_end = arena->user_vm_start + vm_range;
 
 	INIT_LIST_HEAD(&arena->vma_list);
-	init_llist_head(&arena->free_spans);
-	init_irq_work(&arena->free_irq, arena_free_irq);
-	INIT_WORK(&arena->free_work, arena_free_worker);
+	init_llist_head(&arena->raw.free_spans);
+	init_irq_work(&arena->raw.free_irq, arena_free_irq);
+	INIT_WORK(&arena->raw.free_work, arena_free_worker);
 	bpf_map_init_from_attr(&arena->map, attr);
 
-	arena->scratch_page = bpf_alloc_page(NUMA_NO_NODE, true);
-	if (!arena->scratch_page)
+	arena->raw.scratch_page = bpf_alloc_page(NUMA_NO_NODE, true);
+	if (!arena->raw.scratch_page)
 		goto err_free_arena;
 
-	range_tree_init(&arena->rt);
-	err = range_tree_set(&arena->rt, 0, attr->max_entries);
+	range_tree_init(&arena->raw.rt);
+	err = range_tree_set(&arena->raw.rt, 0, attr->max_entries);
 	if (err)
 		goto err_free_scratch;
 	mutex_init(&arena->lock);
 	mutex_init(&arena->zap_mutex);
-	raw_res_spin_lock_init(&arena->spinlock);
+	raw_res_spin_lock_init(&arena->raw.spinlock);
 	err = populate_pgtable_except_pte(arena);
 	if (err)
 		goto err_destroy_rt;
 
 	spin_lock(&arena_tree_lock);
-	latch_tree_insert(&arena->tnode, &arena_tree, &arena_tree_ops);
+	latch_tree_insert(&arena->raw.tnode, &arena_tree, &arena_tree_ops);
 	spin_unlock(&arena_tree_lock);
 
 	return &arena->map;
 
 err_destroy_rt:
-	range_tree_destroy(&arena->rt);
+	range_tree_destroy(&arena->raw.rt);
 err_free_scratch:
-	__free_page(arena->scratch_page);
+	__free_page(arena->raw.scratch_page);
 err_free_arena:
 	bpf_map_area_free(arena);
 err:
@@ -434,7 +448,7 @@ static int existing_page_cb(pte_t *ptep, unsigned long addr, void *data)
 	 * Skip the scratch page. The walk is page-table-driven, not range-tree-driven,
 	 * so it can visit scratch PTEs at uaddrs the BPF program never allocated.
 	 */
-	if (page == arena->scratch_page)
+	if (page == arena->raw.scratch_page)
 		return 0;
 	/*
 	 * We do not update pte here:
@@ -460,9 +474,9 @@ static void arena_map_destroy(struct work_struct *work)
 	 */
 	apply_to_existing_page_range(&init_mm, bpf_arena_get_kern_vm_start(arena),
 				     SZ_4G + GUARD_SZ / 2, existing_page_cb, arena);
-	free_vm_area(arena->kern_vm);
-	range_tree_destroy(&arena->rt);
-	__free_page(arena->scratch_page);
+	free_vm_area(arena->raw.vm);
+	range_tree_destroy(&arena->raw.rt);
+	__free_page(arena->raw.scratch_page);
 	free_percpu(arena->stacks);
 	bpf_map_area_free(arena);
 }
@@ -481,12 +495,12 @@ static void arena_map_free(struct bpf_map *map)
 		return;
 
 	spin_lock(&arena_tree_lock);
-	latch_tree_erase(&arena->tnode, &arena_tree, &arena_tree_ops);
+	latch_tree_erase(&arena->raw.tnode, &arena_tree, &arena_tree_ops);
 	spin_unlock(&arena_tree_lock);
 
 	/* Ensure no pending deferred frees */
-	irq_work_sync(&arena->free_irq);
-	flush_work(&arena->free_work);
+	irq_work_sync(&arena->raw.free_irq);
+	flush_work(&arena->raw.free_work);
 
 	INIT_RCU_WORK(&arena->destroy_work, arena_map_destroy);
 	queue_rcu_work(system_dfl_wq, &arena->destroy_work);
@@ -513,7 +527,7 @@ static u64 arena_map_mem_usage(const struct bpf_map *map)
 {
 	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
 
-	return (u64)READ_ONCE(arena->nr_pages) << PAGE_SHIFT;
+	return (u64)READ_ONCE(arena->raw.nr_pages) << PAGE_SHIFT;
 }
 
 struct vma_list {
@@ -600,7 +614,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 		bpf_map_memcg_exit(old_memcg, new_memcg);
 	}
 
-	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags)) {
+	if (raw_res_spin_lock_irqsave(&arena->raw.spinlock, flags)) {
 		/*
 		 * A failed lock means a possible deadlock was detected. Don't
 		 * return VM_FAULT_RETRY: this handler never took mmap_lock, but
@@ -613,7 +627,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 
 	page = vmalloc_to_page((void *)kaddr);
 	if (page) {
-		if (page == arena->scratch_page) {
+		if (page == arena->raw.scratch_page) {
 			/* BPF triggered scratch here; don't lazy-alloc over it */
 			fault_ret = (arena->map.map_flags & BPF_F_SEGV_ON_FAULT)
 				    ? VM_FAULT_SIGSEGV : VM_FAULT_SIGBUS;
@@ -632,7 +646,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 		goto out_err_locked;
 	}
 
-	if (is_range_tree_set(&arena->rt, vmf->pgoff, 1)) {
+	if (is_range_tree_set(&arena->raw.rt, vmf->pgoff, 1)) {
 		/* Allocated without a page: reserved or being freed */
 		fault_ret = VM_FAULT_SIGBUS;
 		goto out_err_locked;
@@ -652,13 +666,13 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 		}
 	}
 
-	ret = range_tree_clear(&arena->rt, vmf->pgoff, 1);
+	ret = range_tree_clear(&arena->raw.rt, vmf->pgoff, 1);
 	if (ret) {
 		fault_ret = VM_FAULT_SIGBUS;
 		goto out_err_locked_memcg;
 	}
 	llist_add(&new_page->pcp_llist, &pages);
-	data.arena = arena;
+	data.base = &arena->raw;
 	data.can_flush = false;
 	data.pages = &pages;
 	data.i = 0;
@@ -666,7 +680,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	ret = apply_to_page_range(&init_mm, kaddr, PAGE_SIZE, apply_range_set_cb, &data);
 	if (ret) {
 		llist_del_first(&pages);
-		range_tree_set(&arena->rt, vmf->pgoff, 1);
+		range_tree_set(&arena->raw.rt, vmf->pgoff, 1);
 		fault_ret = VM_FAULT_SIGBUS;
 		goto out_err_locked_memcg;
 	}
@@ -677,7 +691,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	new_page = NULL;
 out:
 	page_ref_add(page, 1);
-	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 	if (new_page)
 		free_pages_nolock(new_page, 0);
 
@@ -700,7 +714,7 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 out_err_locked_memcg:
 	bpf_map_memcg_exit(old_memcg, new_memcg);
 out_err_locked:
-	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 	if (new_page)
 		free_pages_nolock(new_page, 0);
 	return fault_ret;
@@ -835,19 +849,19 @@ static int arena_adjust_tree(struct bpf_arena *arena, long uaddr, long page_cnt,
 
 	/* Special case where user is requesting specific range. */
 	if (uaddr) {
-		ret = is_range_tree_set(&arena->rt, *pgoff, page_cnt);
+		ret = is_range_tree_set(&arena->raw.rt, *pgoff, page_cnt);
 		if (ret)
 			return ret;
-		return range_tree_clear(&arena->rt, *pgoff, page_cnt);
+		return range_tree_clear(&arena->raw.rt, *pgoff, page_cnt);
 	}
 
-	ret = range_tree_find(&arena->rt, page_cnt);
+	ret = range_tree_find(&arena->raw.rt, page_cnt);
 	if (ret < 0)
 		return ret;
 
 	*pgoff = ret;
 
-	return range_tree_clear(&arena->rt, *pgoff, page_cnt);
+	return range_tree_clear(&arena->raw.rt, *pgoff, page_cnt);
 }
 
 /*
@@ -891,18 +905,18 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	if (ret)
 		goto out_memcg;
 
-	data.arena = arena;
+	data.base = &arena->raw;
 	data.can_flush = sleepable;
 	data.flush = false;
 	data.pages = &pages;
 	data.i = 0;
 
-	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
+	if (raw_res_spin_lock_irqsave(&arena->raw.spinlock, flags))
 		goto out_free_pages;
 
 	ret = arena_adjust_tree(arena, uaddr, page_cnt, &pgoff);
 	if (ret) {
-		raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+		raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 		goto out_free_pages;
 	}
 
@@ -923,7 +937,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 		goto out_unmap;
 
 	flush_vmap_cache(kern_vm_start + uaddr32, mapped << PAGE_SHIFT);
-	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 	if (data.flush)
 		flush_tlb_kernel_range(kern_vm_start + uaddr32,
 				       kern_vm_start + uaddr32 + (mapped << PAGE_SHIFT));
@@ -934,7 +948,7 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 out_unmap:
 	/* Error handling: Undo partial mappings, unmap the scratch page. */
 	flush_vmap_cache(kern_vm_start + uaddr32, mapped << PAGE_SHIFT);
-	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 	arena_free_pages(arena, uaddr32, page_cnt, sleepable);
 
 out_free_pages:
@@ -1029,7 +1043,7 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	/* An overlapping free must not release the range before this one is done */
 	guard(mutex)(&arena->zap_mutex);
 
-	ret = raw_res_spin_lock_irqsave(&arena->spinlock, flags);
+	ret = raw_res_spin_lock_irqsave(&arena->raw.spinlock, flags);
 	if (ret)
 		return ret;
 
@@ -1037,19 +1051,19 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	 * Take the free pages of the range too. It allocates, and can fail,
 	 * only when the whole range is free. Then there is nothing to do.
 	 */
-	if (range_tree_clear(&arena->rt, pgoff, page_cnt)) {
-		raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	if (range_tree_clear(&arena->raw.rt, pgoff, page_cnt)) {
+		raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 		return 0;
 	}
 
-	cdata.arena = arena;
+	cdata.base = &arena->raw;
 	cdata.free_pages = &free_pages;
 	/* clear ptes and collect struct pages */
 	apply_to_existing_page_range(&init_mm, kaddr, page_cnt << PAGE_SHIFT,
 				     apply_range_clear_cb, &cdata);
 
 	/* drop the lock to do the tlb flush and zap pages */
-	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 
 	/* wait for arena_vm_fault() that found the page before its pte was cleared */
 	llist_for_each_entry(page, free_pages.first, pcp_llist) {
@@ -1077,10 +1091,10 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	}
 
 	/* The callers hold no other rqspinlock, so this one can only time out */
-	while (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
+	while (raw_res_spin_lock_irqsave(&arena->raw.spinlock, flags))
 		cond_resched();
-	range_tree_set(&arena->rt, pgoff, page_cnt);
-	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	range_tree_set(&arena->raw.rt, pgoff, page_cnt);
+	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 	return 0;
 }
 
@@ -1125,8 +1139,8 @@ static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt,
 
 	s->page_cnt = page_cnt;
 	s->uaddr = uaddr;
-	llist_add(&s->node, &arena->free_spans);
-	irq_work_queue(&arena->free_irq);
+	llist_add(&s->node, &arena->raw.free_spans);
+	irq_work_queue(&arena->raw.free_irq);
 }
 
 /* Called when a program that uses BPF_REG_ARENA_SP is loaded */
@@ -1263,11 +1277,11 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 	if (pgoff + page_cnt > page_cnt_max)
 		return -EINVAL;
 
-	if (raw_res_spin_lock_irqsave(&arena->spinlock, flags))
+	if (raw_res_spin_lock_irqsave(&arena->raw.spinlock, flags))
 		return -EBUSY;
 
 	/* Cannot guard already allocated pages. */
-	ret = is_range_tree_set(&arena->rt, pgoff, page_cnt);
+	ret = is_range_tree_set(&arena->raw.rt, pgoff, page_cnt);
 	if (ret) {
 		ret = -EBUSY;
 		goto out;
@@ -1275,23 +1289,24 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 
 	/* "Allocate" the region to prevent it from being allocated. */
 	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
-	ret = range_tree_clear(&arena->rt, pgoff, page_cnt);
+	ret = range_tree_clear(&arena->raw.rt, pgoff, page_cnt);
 	bpf_map_memcg_exit(old_memcg, new_memcg);
 out:
-	raw_res_spin_unlock_irqrestore(&arena->spinlock, flags);
+	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 	return ret;
 }
 
 static void arena_free_worker(struct work_struct *work)
 {
-	struct bpf_arena *arena = container_of(work, struct bpf_arena, free_work);
+	struct arena_base *base = container_of(work, struct arena_base, free_work);
+	struct bpf_arena *arena = base->arena;
 	struct mem_cgroup *new_memcg, *old_memcg;
 	struct llist_node *pos, *t;
 	struct arena_free_span *s;
 
 	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
 
-	llist_for_each_safe(pos, t, llist_del_all(&arena->free_spans)) {
+	llist_for_each_safe(pos, t, llist_del_all(&base->free_spans)) {
 		s = llist_entry(pos, struct arena_free_span, node);
 		while (arena_free_range(arena, s->uaddr, s->page_cnt))
 			cond_resched();
@@ -1303,9 +1318,9 @@ static void arena_free_worker(struct work_struct *work)
 
 static void arena_free_irq(struct irq_work *iw)
 {
-	struct bpf_arena *arena = container_of(iw, struct bpf_arena, free_irq);
+	struct arena_base *base = container_of(iw, struct arena_base, free_irq);
 
-	schedule_work(&arena->free_work);
+	schedule_work(&base->free_work);
 }
 
 __bpf_kfunc_start_defs();
@@ -1439,16 +1454,16 @@ bool bpf_arena_handle_page_fault(unsigned long addr, bool is_write, unsigned lon
 	rcu_read_lock();
 	prog = bpf_prog_find_from_stack();
 	arena = prog ? prog->aux->arena : NULL;
-	if (!arena || arena_tree_comp((void *)page_addr, &arena->tnode)) {
+	if (!arena || arena_tree_comp((void *)page_addr, &arena->raw.tnode)) {
 		node = latch_tree_find((void *)page_addr, &arena_tree, &arena_tree_ops);
 		if (!node)
 			goto out;
-		arena = container_of(node, struct bpf_arena, tnode);
+		arena = container_of(node, struct arena_base, tnode)->arena;
 	}
 	kbase = bpf_arena_get_kern_vm_start(arena);
 
 	apply_to_page_range(&init_mm, page_addr, PAGE_SIZE,
-			    apply_range_set_scratch_cb, arena->scratch_page);
+			    apply_range_set_scratch_cb, arena->raw.scratch_page);
 	flush_vmap_cache(page_addr, PAGE_SIZE);
 
 	/*
-- 
2.53.1-Meta

