Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527240;
	b=t512nNCdoDcGpy495abCVqB3XqGZbkodPQVI/mtrcg/2vwwevXRE4IqXH+k6OXDVtMA6
	 c2w+QbEqCh2jSoNX5BmcFZugS2tq23uXtOQbrYTQA2JQWQV0A1q7vFTmAufo6XajELb4t
	 shDaRuuvwnW/L7dgSu54zo2q6Zz8NAKoRa/hNZBvsdapkxt2ygIn60pm51rcbmbLYspB5
	 h46wDVG5r9/9uTKHNSBH1VJ0qXElsGmaYr/cWF4qBVT8Y4EF91lgsUuIt2OJqEURBWNqH
	 Qfxorw5rK0Ijhu/a0WKlxJBQbsCompwaDshi3gUGO9u8kdbE7q3Zm+/lmqWYEafF95g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=S94m2Cb7L0J3N0WjFcYhFNGEDfBsDTB7bRRCzi8vJS4=;
	b=ePzelHgKWaWL6TMNn2ny4cLn4eXFwRFgCl9iHN8jkYXIipfrUNtxB/jcwuBCoHmLuCZ2
	 zmQqZi9SRgQx5GZ8xHWFr523WuwNyYyXdNdYTcPA35Telw7WlW1UZTI9NDfxOwi2I9LDY
	 ao0C2ITy47PjPn8BVGa7UC1V6R3JwMTMGlTwLilH7VHUrves7qpEQElkGzTdHGCwoNxeA
	 ZlQ4SI9lL4OWkagyj/AjlTYmB06oXp5QO3jJaze3KnanM9oC/obueAZ+CpRrXZL3Kk/dr
	 C8qPG31wqKSz6dQFrSN97dHW6T3w0aW3Xpc3c08vXgMoCp9WjQPShwW2y0oYcVA7lwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnvU9aAo;
	arc=none smtp.remote-ip=74.125.230.193
Received: from mail-qk2-f1.google.com (mail-qk2-f1.google.com [74.125.230.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF72606A68E
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF72606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnvU9aAo
Received: by mail-qk2-f1.google.com with SMTP id d75a77b69052e-55e6e1f4d95so5689641cf.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527239; x=1798132039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S94m2Cb7L0J3N0WjFcYhFNGEDfBsDTB7bRRCzi8vJS4=;
        b=HnvU9aAoxTrHVblGIyW8lhrOBYwRS3HTQ2wH/0E1PcOd2L0Xog9URcjy/2FSvMwXCF
         xvHKWvkPeP2fxIPvsvJcyyBeuS2Dr+WG6GdkMLBiCQHjjd6xrg6vwq540wW/fBStg244
         Tz/pc1vckjULMn0JJYKN++SoMYrH0VamVRkC2iC8yrWZ4xFHRZlKmJXE4EKH42L+9aas
         ETqEpYeFy4FuvRNLJjq+l9+sSqfOMx8bg7WJ0wnj/n/Y36v8aQR+/WpwDuqN3bwPBQ8I
         CjzuJ3AKvyKzyL4B5IEXhdwbYHHeWzlqaWLeWpAV8aGm3GZhlT8gPFJk+TvTH7kamrbJ
         GljQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527239; x=1798132039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S94m2Cb7L0J3N0WjFcYhFNGEDfBsDTB7bRRCzi8vJS4=;
        b=y6G9HRySZ18jJqudWnGtFwaRAlJIu2Q/Ydx0OJcEHqNI1W1DUTM/c+mrYLG39mv6PE
         YA/OqFGYTQElNj49U4W1VkG80UgFs/vytX5Nph4wojAlhaIZFf6yhZrsRtuc9j5NwkX9
         OFXF17Y3qE1Goa010VVsqOw+O40TE9VFJwP3uVHioZn5Uv08dcc+CCEv/5Hu+3tqSsQX
         NjuW3vvM656Uuwr//zn6xKVT/8i/9i7t6ym2Pzwur2IdQBLcO5DKu7ruddth4PDOIQXE
         Y5duE5RZ2FCWYo7Ow9u6AW556eXXXouB/dUjjleN1S+v/Opqis5k8PsVTJxMApsAfHS4
         Li0A==
X-Gm-Message-State: AB4q+uFjafqgs7Okqbq+9RbOQ2FFyBd8N7qqhkYPvsiTqYhh2S3du3hO
	ERLWe78f4Madfi6JR7xaiUdwyN54kUXhRCH825d0SMBFYlWs5PeszAwNQeSLJgZutVQ=
X-Gm-Gg: AZFdTZc2u3ff725Pr1r9C8Bwt2f3Nyx1VgVMuGs3BdrSe3cwadJ5khnnVTZ+YzdnBrt
	o2VE22F7pUGmIhKOBxtG1jb90Ai4jn/pBNgaR7kH08qfTZHnSzhVmDI3r4aK+uVRIkMe6qVj0P3
	zcDK+y0e+sLOBWDF/9hnyqx650+unOC3yWaXipFMXAOPUYfvhTAl3tFqkf35p2X7XfoF+IfirxT
	LbPRK4D2Mzlr0bNhL6to+OdK/bciDPNaZ64D77OqRmBJg7ESAJc8aMrmM7fsJ8+hBqHEKXMhNVF
	6fQFTiJFqQW8jqblYTHIdXzmTs4GWVHfZ0vAUfR7OQhK6ATOfBhdsNTMWErR/Jrc8juF0OjGtmp
	vX1OCLHUzdASAQSMz9zWmBaZslMa1fXRZxfJAcS+xkibnU8+1TOar4HxJEb3pSMh5oXe0SlsvxE
	8zLHejYSgi+nOYFSkV46OvbDzm4pOjekG0Fu8/5gw1rekDi6tO/2CgNzBHUzf8MB+x/yvofEwyK
	2oAY9h/xBIg2/1kKdCPxvVDk/Gbv+UgsY1VJdRXLk6NEirrAx3XPRZN2mAKEiZZ2LNeD/lqOpeM
	WQHMrFtipIS0JVs/FBSy7P2m4oLEtIcAwAKrOsiLW/WGGLsmtf0JosbPn8HQ+yQX2tbBEAUnIhq
	+aT90W3B5MTpP2dIhIPCpgaYfqeoALuDFJo9DtYgR8d/IIGbN9Zoukm5HdaI=
X-Received: by 2002:ac8:5fd0:0:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-56050848d66mr36002411cf.6.1797527237480;
        Thu, 17 Dec 2026 09:07:17 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:12::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0ca49esm49758531cf.22.2026.12.17.09.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:17 -0800 (PST)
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
Subject: [PATCH bpf-next v1 19/36] bpf: Let an arena map register typed arenas
Date: Thu, 17 Dec 2026 18:06:21 +0100
Message-ID: <e01f215b07f7c7cb30060741a583f91d1f88755a.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9811; h=from:subject:message-id; bh=vIJNgywQsI1qscj9C7JURMndKIvH/K2f9DJxL1cEI9c=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTK20/SDXn71CGUdaHqSmy7nW3alf3/x/lbPQwQjXUyuu VNh2lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCIxrxgZvj0o6hDL5lGZnKR1/b3nno C0SYk2/f5GE44auXKtNrS2YWSYW7ji2Olrn03Dj36bfTHmiM4Zm4IjPsx/WebfWdaquCmfFwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A program that uses an arena map needs a typed arena for each struct
with special fields that it uses. An arena without such objects should
reserve nothing, so typed arenas are created when they are first asked
for, not by a map flag.

Add bpf_typed_arena_get(). It looks up the typed arena of a BTF object
and type ID in the map, so that programs loaded with the same BTF
object share it, and creates it, for a struct of up to 2 MiB, if there
is none. Two loads of the same object file have two BTF objects, so
they get separate typed arenas, even when they share the arena map.

A new typed arena holds a reference to the BTF and its own copy of the
struct's field record. It reserves a 4 GiB area aligned to 4 GiB with
get_vm_area_align(), sets up the range tree of its free chunks, and
allocates every page table level down to the PTE tables, leaving the
PTEs empty, before it joins the fault lookup tree, since the arena page
fault handler cannot allocate page tables. With 4 KiB pages the PTE
tables of a region take 8 MiB. It is built outside arena->lock, which
arena_map_mmap() takes under mmap_lock, and inserted under arena->lock
unless another load registered the same struct meanwhile. The typed
arenas of a map are freed with the map.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf.h |  13 ++++
 kernel/bpf/arena.c  | 144 +++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 154 insertions(+), 3 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2d909fe59d63..edf6b9e9a46b 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -283,11 +283,15 @@ struct btf_record {
 struct bpf_typed_arena {
 	struct btf *btf;
 	u32 btf_id;
+	struct btf_record *record;	/* special fields of the struct, owned by the typed arena */
 	u8 slot_shift;		/* log2 of the struct size, rounded up */
 	u8 chunk_shift;		/* log2 of the larger of a slot and a page */
 	void *base;		/* start of the region, aligned to its size */
 };
 
+/* The largest struct that a typed arena holds, and so its largest slot. */
+#define BPF_TYPED_ARENA_MAX_SLOT	SZ_2M
+
 static inline u64 bpf_typed_arena_size(const struct bpf_typed_arena *ta)
 {
 	return SZ_4G;
@@ -801,12 +805,21 @@ int bpf_dynptr_from_file_sleepable(struct file *file, u32 flags,
 				   struct bpf_dynptr *ptr__uninit);
 
 #if defined(CONFIG_MMU) && defined(CONFIG_64BIT)
+struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, struct btf *btf, u32 btf_id,
+					    const struct btf_record *record);
 void *bpf_arena_alloc_pages_non_sleepable(void *p__map, void *addr__ign, u32 page_cnt, int node_id,
 					  u64 flags);
 void bpf_arena_free_pages_non_sleepable(void *p__map, void *ptr__ign, u32 page_cnt);
 void *bpf_arena_alloc_pages_sleepable(void *p__map, void *addr__ign, u32 page_cnt, int node_id,
 				      u64 flags);
 #else
+static inline struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, struct btf *btf,
+							  u32 btf_id,
+							  const struct btf_record *record)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
+
 static inline void *bpf_arena_alloc_pages_non_sleepable(void *p__map, void *addr__ign, u32 page_cnt,
 							int node_id, u64 flags)
 {
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 28a576148d9e..d22fcc431ce2 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -72,7 +72,7 @@ struct arena_base {
 
 	/* Protects the range tree and nr_pages. */
 	rqspinlock_t spinlock;
-	struct range_tree rt;		/* free pages */
+	struct range_tree rt;		/* free pages, or free chunks of a typed arena */
 	u64 nr_pages;
 
 	/* Deferred frees, done in a context that can sleep. */
@@ -88,7 +88,8 @@ struct bpf_arena {
 	u64 user_vm_start;
 	u64 user_vm_end;
 	struct list_head vma_list;
-	/* protects vma_list */
+	struct list_head typed_arenas;
+	/* protects vma_list and typed_arenas */
 	struct mutex lock;
 	u64 zap_gen;
 	struct mutex zap_mutex;
@@ -270,7 +271,8 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
  * such as kptrs, as it does for a map value. Programs and user space can write
  * any value at any address of the raw arena, so these fields cannot live there.
  * A typed arena is a separate 4 GiB region of kernel address space, which user
- * space does not map.
+ * space does not map. An arena map gets one for each struct with special fields
+ * that its programs use, see bpf_typed_arena_get().
  *
  * The region is an array of slots, each the size of the struct rounded up to a
  * power of two. Pages are allocated and freed in chunks, each the larger of a
@@ -299,8 +301,14 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
 struct typed_region {
 	struct arena_base base;
 	struct bpf_typed_arena ta;	/* what the verifier and the JITs use */
+	struct list_head node;		/* in bpf_arena.typed_arenas */
 };
 
+static unsigned long typed_nr_chunks(const struct typed_region *r)
+{
+	return bpf_typed_arena_size(&r->ta) >> r->ta.chunk_shift;
+}
+
 struct apply_range_data {
 	struct arena_base *base;
 	struct llist_head *pages;
@@ -499,6 +507,7 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 		arena->user_vm_end = arena->user_vm_start + vm_range;
 
 	INIT_LIST_HEAD(&arena->vma_list);
+	INIT_LIST_HEAD(&arena->typed_arenas);
 	bpf_map_init_from_attr(&arena->map, attr);
 
 	arena->raw.scratch_page = bpf_alloc_page(NUMA_NO_NODE, true);
@@ -556,11 +565,140 @@ static int existing_page_cb(pte_t *ptep, unsigned long addr, void *data)
 	return 0;
 }
 
+/* Free a region that nothing can reach, including one typed_init() did not finish. */
+static void typed_destroy(struct typed_region *r)
+{
+	struct arena_base *base = &r->base;
+
+	if (base->vm)
+		free_vm_area(base->vm);
+	range_tree_destroy(&base->rt);
+	btf_record_free(r->ta.record);
+	btf_put(r->ta.btf);
+	kfree(r);
+}
+
+static int typed_init(struct typed_region *r, u32 size)
+{
+	struct arena_base *base = &r->base;
+	int err;
+
+	r->ta.slot_shift = order_base_2(size);
+	r->ta.chunk_shift = max_t(u8, r->ta.slot_shift, PAGE_SHIFT);
+	err = arena_base_init(base, typed_nr_chunks(r));
+	if (err)
+		return err;
+
+	base->vm = get_vm_area_align(SZ_4G, SZ_4G, VM_SPARSE);
+	if (!base->vm)
+		return -ENOMEM;
+	base->start = (unsigned long)base->vm->addr;
+	base->end = base->start + SZ_4G;
+	r->ta.base = base->vm->addr;
+
+	/*
+	 * The arena page fault handler can run in NMI or under a spin lock, so
+	 * it cannot allocate page tables. Allocate every level down to the PTE
+	 * tables before bpf_typed_arena_get() publishes the region.
+	 */
+	return populate_pgtable_except_pte(base);
+}
+
+/* The typed arena of (@btf, @btf_id), or NULL */
+static struct typed_region *typed_find(struct bpf_arena *arena, struct btf *btf, u32 btf_id)
+{
+	struct typed_region *r;
+
+	lockdep_assert_held(&arena->lock);
+	list_for_each_entry(r, &arena->typed_arenas, node) {
+		if (r->ta.btf == btf && r->ta.btf_id == btf_id)
+			return r;
+	}
+	return NULL;
+}
+
+/*
+ * The verifier calls bpf_typed_arena_get() for each struct with special fields
+ * that a program uses. A typed arena is looked up by BTF object and type ID, so
+ * programs loaded with the same BTF object share it. It holds a reference to
+ * the BTF.
+ *
+ * arena_map_mmap() and arena_vm_close() take arena->lock under mmap_lock, so
+ * a typed arena is created and destroyed without arena->lock, which only
+ * covers the list.
+ */
+struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, struct btf *btf, u32 btf_id,
+					    const struct btf_record *record)
+{
+	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
+	const struct btf_type *t = btf_type_by_id(btf, btf_id);
+	struct mem_cgroup *old_memcg, *new_memcg;
+	struct typed_region *r, *found;
+	int err = -ENOMEM;
+
+	if (!t || !t->size || !record)
+		return ERR_PTR(-EINVAL);
+	if (t->size > BPF_TYPED_ARENA_MAX_SLOT)
+		return ERR_PTR(-E2BIG);
+
+	scoped_guard(mutex, &arena->lock) {
+		found = typed_find(arena, btf, btf_id);
+		if (found)
+			return &found->ta;
+	}
+
+	bpf_map_memcg_enter(map, &old_memcg, &new_memcg);
+	r = kzalloc(sizeof(*r), GFP_KERNEL_ACCOUNT);
+	if (r) {
+		r->base.arena = arena;
+		btf_get(btf);
+		r->ta.btf = btf;
+		r->ta.btf_id = btf_id;
+		r->ta.record = btf_record_dup(record);
+		err = PTR_ERR_OR_ZERO(r->ta.record) ?: typed_init(r, t->size);
+	}
+	bpf_map_memcg_exit(old_memcg, new_memcg);
+	if (err) {
+		if (r)
+			typed_destroy(r);
+		return ERR_PTR(err);
+	}
+
+	scoped_guard(mutex, &arena->lock) {
+		/* Another load can have created the typed arena meanwhile. */
+		found = typed_find(arena, btf, btf_id);
+		if (!found) {
+			list_add(&r->node, &arena->typed_arenas);
+			arena_publish(&r->base);
+			return &r->ta;
+		}
+	}
+	/* Unpublished, so nothing can reach it. */
+	typed_destroy(r);
+	return &found->ta;
+}
+
+static void typed_arenas_free(struct bpf_arena *arena)
+{
+	struct typed_region *r, *tmp;
+
+	if (list_empty(&arena->typed_arenas))
+		return;
+	list_for_each_entry(r, &arena->typed_arenas, node)
+		arena_unpublish(&r->base);
+	synchronize_rcu();
+	list_for_each_entry_safe(r, tmp, &arena->typed_arenas, node) {
+		list_del(&r->node);
+		typed_destroy(r);
+	}
+}
+
 static void arena_map_destroy(struct work_struct *work)
 {
 	struct bpf_arena *arena = container_of(to_rcu_work(work), struct bpf_arena,
 					     destroy_work);
 
+	typed_arenas_free(arena);
 	/*
 	 * Fault handlers that found the arena before arena_unpublish() have
 	 * finished. Free the data pages before free_vm_area() clears their PTEs.
-- 
2.53.1-Meta

