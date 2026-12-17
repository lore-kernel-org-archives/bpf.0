Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527256;
	b=01dlAkhFW62AJSdfuKXciuDiS77hHBga1K8aoh5YE+4xvUE7tjYe4yECBvJOd2HD2m+M
	 Am9Xuh5+QXrHjepCfjNhhJohQQfvZrLTapUYXWhSy3LNFTXWSxRNsxSZQPTbCey2LUh37
	 6qrE60NJzd6h1R9UaQEnQWHity66258bwezLN+fBUzkIyZyPJGGiSOiUo9cF+bTcPW1Zd
	 oRxi/oqHyxsEEkKJN5SNSJzW0Rf9qqDjp30PCWkUdt5+BxOOqOtvooT+hgN5W2++D+0vq
	 Nd+kIBbO/NNFBIO/YKig7RO/IPT7WJLhJe2xRo2Jli9BmEvOL0oanHZZyZI5Ggi0gzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=go9cQ1/3UA0IVmkPL6mlloiol69JpfZCO3YAj2OYjaI=;
	b=p80hA9WNzlF+cPX2T237wYrQD9BaaDCkG4KoCSDO+NvQf6xzBhJ5AmSsZoBVgFzGE+8/
	 pBEIZi1KB2dcHb8gRLaBqtk3ithQQ5CdSnu3b8efm6dMmB+xuh+xcy0hSJ0Y8ZRhu56hx
	 lhGOdUzNdd28hAtpS/hvBgDXR3Qco+9QW6OCl5MzOBl5yvUgKDmTedY+BgKmj2v16JMyv
	 5Hs6e4B3/cTeIljOQ7c+xXICD/y15pJZR6g3gdVVyoY6MMsfsZYWlMtu+91LWpYwQsqmZ
	 bADVSmpdb42OXIGIXy86+/60rW35HidGrgq/3innl212yXHfv0jPp61HRaIs6JlbbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJTNkEL0;
	arc=none smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A70606A695
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A70606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJTNkEL0
Received: by mail-qk2-f8.google.com with SMTP id d75a77b69052e-55d846fd531so426261cf.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527255; x=1798132055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go9cQ1/3UA0IVmkPL6mlloiol69JpfZCO3YAj2OYjaI=;
        b=YJTNkEL02aBoCuCURWjJxA/Jf98PgoVZnVEUvzy0ZXWM42io/9pgKoAnk4hkHQddad
         jwKB0cimMQqzfN4+yoSiWTMR2KA9PrDj8wLCEGtjPGLFJgiChQ5jyAJ9fXl2xps1ZM9f
         +l6TNisrDMm4SbfvlW6geCJK6jB8ZJ2Z29EJrQcVRhqh2m8tiTANF2w2qYyPbLRyDBuq
         hNPLuyQwXvP7psyp2Jq9eswBWyDOyaqvN+sArzYj15saaDdma7AuxrYHVmaXXxWzYGD8
         zpXQt9K3tOzOdVPQx7nTFejqWcRs/un/ya6Jb4YNDuO4mwtOqZA1hbzYQSHAd4bsAF6f
         aHHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527255; x=1798132055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=go9cQ1/3UA0IVmkPL6mlloiol69JpfZCO3YAj2OYjaI=;
        b=Z85Eyj/G4kN1Rq8bZAYfNB0YX2+SItBM8d5mtV+y6I16S4BEmSJAmTbsVuljcN7q4W
         tBoONVZBw9vSSfDsg+1oHZ1i/SPFdDJ9OroyW8HCO8cVwV9aX19XstGDSWYTtbm3F57M
         Jani1HyerVY2AMvZZWmnKtzF0/n4ArznFcUrQxR9N6j5XedHnDOyBU58Z/gQeXHjKBCx
         bWEB5xozBKjUtBZmS17Fzi1P5FyuB1BUywhsYwfjnImCD4jOThEBI4yI9hSP4HjXoJ/J
         +9JHU5GcBBhc6IsusyMmjvos5+HyWbdJTUQXbJFMLuLhSffeYxN/W6iMj5eu1b77uee2
         ficQ==
X-Gm-Message-State: AB4q+uF8fLvX8+PD164Z9jDRlnBsR7mzyAaGGpRFsCbT0mck0O60XVx/
	vOhLfGOTpFhwQzYbRDLLG4L07430LRTi/ge7xC1WR6xHEZKe5NzEv4l5ExGcx8W0B4c=
X-Gm-Gg: AZFdTZcKLwGuYlbZSzUho1IugzVA02UhD08GZnqcyk5NhB3SBw+/WLpo0+bxlYQmImD
	Ikh7L89lfx9K3pL0OVMIHLDGRwhR9/bOhmgexrsYvU2LfgzxMS4CsuPJ83IhFcXzV0iQKXeHm9o
	7ZhJdc56PnVVmHJwI2d1f9iZYvUJNPKbz1FjLz95W0b0TLzvPCB5dIz43jYlF93MrNJS+4Ohu+2
	+mdv5grVqAM2mIbkTfrALkOEOEy7YxodnXc+iPpRv9SmJYq1VJhHDbsD5mSJEcHnrpUh7mDzY6y
	iA0LDhHNpUS5uDlwjLthwtNKfKIRNOBzOuPTT8mGATjwMvLkw+YqaaNh6WSBmdWrsqK/BE3/yjB
	huD/s8PVJCpkqz7A5sMcJWB2CejX9bqlrNe+0s4OpLrXaaWQNTwBUTSZnttGrl/cPjtARg/YVbn
	TnQjMNEGMaQ8N3Q+1F68NwSwTArQvm3T7W7AmquDQIjnXjljp3pfmXLc9tYex+S9RmqPCH/G/Ra
	YV0b0g7+viMtQDfeGp7R1LsoYGZPtBQiizTOd/CXFD25yXrCw/RBO2Z99LJZLhru+MdKnxeV8bD
	s1Z9DRaHTCnoracxynyh7mCXGEGgjX/cG+lHh7lpjWP3h3Yx0b4Bph7aal3uGUrm/jZsEvzMgL3
	KX521EbRU3Tg4Iyxw+gxFySJJeKWZqZrPcSfD0vm+w+U96Nu04pFsonwJIY0=
X-Received: by 2002:ac8:5e10:0:b0:55d:360c:a4ba with SMTP id d75a77b69052e-5605084a66fmr34803161cf.2.1797527254450;
        Thu, 17 Dec 2026 09:07:34 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4d::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086eefsm49279901cf.9.2026.12.17.09.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:34 -0800 (PST)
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
Subject: [PATCH bpf-next v1 30/36] bpf: Add bpf_typed_arena_alloc_pages() and bpf_typed_arena_free_pages()
Date: Thu, 17 Dec 2026 18:06:32 +0100
Message-ID: <ef55bf6ec5f37e22358f783e2a45131f2bef423b.1797527076.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=29874; h=from:subject:message-id; bh=mfYZs9D4mGx2Iqi0QLPv3RKCncXzPY9dOtlIDxjpiGc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTGNF1pHdBc8ZUmPMu76c+7BrKe+KlZcVH5/q0Tb2TMu4 0x7ZUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIl83szI8HklQ1ODzxqfyRMFGwRiLp e8kPh/ZaJdyMU9l/d1x59aeIrhf8oPlqP2tce2lr908zkqNL1c9Xeh2s2qPaz7XZ8brtx0kAMA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A program can cast any arena address to a pointer to a typed arena
object, but no kfunc maps pages in a typed arena, so every access
through such a pointer faults and cancels the program.

Add bpf_typed_arena_alloc_pages() and bpf_typed_arena_free_pages(), the
typed arena counterparts of bpf_arena_alloc_pages() and
bpf_arena_free_pages(). They allocate and free chunks: a chunk is one
page, or one object if the object is larger than a page. A page count
is rounded up to whole chunks, and an address selects the chunk that
holds it.

bpf_typed_arena_alloc_pages() takes the arena, the BTF ID of a struct
in the program's BTF, an address or NULL, a page count and a NUMA node,
and returns a pointer to the first object, or NULL. The verifier checks
that the struct has a typed arena, passes a pointer to that typed arena
in place of the type ID, and gives the result the type of a pointer to
the struct that may be NULL. As with bpf_obj_new(), a call site must
pass the same type on every path, because the argument is replaced once
per call site. As with bpf_arena_alloc_pages(), the call fails if a
chunk that it asks for is taken.

bpf_typed_arena_free_pages() takes the arena, an address and a page
count, and frees the chunks that the page count covers, counting from
the start of the chunk that holds the address. It needs no type ID: the
typed arena is found from the address. A program can pass any address,
so only a typed arena of the caller's map that the map keeps is
accepted; that one stays until the map is freed, and the program of the
caller holds the map. Like bpf_arena_free_pages(), it returns nothing,
and does nothing for an address outside the typed arenas of the map,
for a range past the end, or when there is no memory to queue the
request.

A program can reach any slot through a cast, so a freed chunk cannot be
unmapped while a program that may use it still runs. The free only
queues the range for the free worker of the typed arena, which waits
for an RCU and an RCU Tasks Trace grace period before it unmaps the
chunks and frees their pages and special fields. A program that loaded
a pointer to an object before the free can keep using the object until
it finishes, instead of faulting on it and being cancelled.

A range can include chunks that are not allocated, and two frees in one
batch of the worker can cover the same chunk. After the first gives the
chunk back to the range tree, another allocation can take it before the
worker gets to the second. To free each allocated chunk once, keep a bit
per chunk that is set while the chunk is allocated. A chunk is then in
one of three states:

  free         in the range tree, its bit clear
  allocated    its bit set, all its pages mapped
  being freed  neither: the worker cleared its bit and has not given
               it back yet

The worker clears the bits of each queued range, waits for the grace
period, and then unmaps the chunks of the range that are being freed at
that point. It gives back only the chunks that it unmapped, so a chunk
that an allocation keeps out meanwhile stays out.

An allocation can meet scratch memory. When kernel code touches an
address that has no page, the arena page fault handler maps a scratch
page there without taking the lock of the typed arena, and the scratch
page stays until the region is destroyed. An allocation that finds a
scratch page in its range fails. The chunk with the scratch page is
kept out of the range tree, so it is never allocated, and the chunks
after it go back to the tree. A program can already reach the chunks
mapped before it through a cast, so they are marked allocated and freed
through the worker. The pages mapped before the scratch page in its own
chunk stay until the region is destroyed. A chunk kept out this way
looks like a chunk being freed: a free that covers it frees those pages
and gives it back to the tree with its scratch page, and the next
allocation that picks it fails and keeps it out again.

typed_destroy() frees the data pages still mapped in the region. It
takes them out of the page tables with arena_remove_pages(), which
leaves the scratch pages alone, and frees them with their special fields
after the walk, as the free worker does. It frees the scratch pages
separately.

The free worker flushes the TLB only after it drops the lock, so a
stale TLB entry for a page that it unmapped can still exist when the
arena page fault handler maps a scratch page at that address. In a
typed arena the handler flushes the address first.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |   2 +-
 kernel/bpf/arena.c           | 370 +++++++++++++++++++++++++++++++++--
 kernel/bpf/verifier.c        |  42 ++++
 3 files changed, 397 insertions(+), 17 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index df6afff495b5..2a3a6bb8c27f 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1315,7 +1315,7 @@ struct bpf_insn_aux_data {
 	};
 	union {
 		struct btf_struct_meta *kptr_struct_meta;
-		struct bpf_typed_arena *typed_arena; /* arena_type_cast */
+		struct bpf_typed_arena *typed_arena; /* arena_type_cast, typed arena alloc kfunc */
 	};
 	u64 suspect_loops; /* of the states that got here */
 	u64 map_key_state; /* constant (32 bit) key tracking for maps */
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index d2b8a35573b5..abcce48ee2a6 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -14,6 +14,7 @@
 #include <linux/printk.h>
 #include <linux/ratelimit.h>
 #include <linux/rbtree_latch.h>
+#include <linux/rcupdate_wait.h>
 #include <asm/tlbflush.h>
 #include "range_tree.h"
 
@@ -127,7 +128,7 @@ static void arena_free_irq(struct irq_work *iw);
 
 struct arena_free_span {
 	struct llist_node node;
-	unsigned long uaddr;
+	unsigned long addr;
 	u32 page_cnt;
 };
 
@@ -300,17 +301,19 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
  * checked it against.
  *
  * The pages of a chunk are separate allocations, so an object larger than a
- * page is contiguous only in the region, not in the direct mapping. The
- * kernel frees the special fields of such a page through the page's direct
- * mapping, with a btf_record for that page; see typed_split_record().
+ * page is contiguous only in the region, not in the direct mapping. When a
+ * chunk is freed, the kernel unmaps it first, so that no program can reach its
+ * objects, and then frees the special fields of each page through the page's
+ * direct mapping, with a btf_record for that page; see typed_split_record().
  *
  * A helper or kfunc can be passed a slot that has no page. As in the raw arena,
  * the arena page fault handler then maps a scratch page at the faulting
  * address. The scratch memory of a typed arena is one chunk of pages, and page
  * i of any chunk gets scratch page i, so a field in scratch memory has the same
  * offset and type as in an object. A helper can leave a kptr there, so scratch
- * memory stays mapped until the region is destroyed. Its fields are freed
- * then. The other pages mapped in the region are called data pages.
+ * memory stays mapped, and the chunk that holds it is never allocated, until
+ * the region is destroyed. Its fields are freed then. The other pages mapped
+ * in the region are called data pages.
  */
 struct typed_region {
 	struct arena_base base;
@@ -321,6 +324,10 @@ struct typed_region {
 	bool kept;			/* kept by the map until the map is freed */
 	struct btf_record **page_records;	/* fields of each page, if a chunk has several */
 	struct page **scratch_pages;		/* one chunk */
+	/* One bit per chunk, set while the chunk is allocated. Changed under base.spinlock. */
+	unsigned long *allocated;
+	/* Chunks that typed_free_range() unmapped and has not given back. Only it uses this. */
+	unsigned long *unmapped;
 	u64 fixed_mem;				/* bytes it holds besides its data pages */
 };
 
@@ -415,6 +422,9 @@ static int apply_range_set_cb(pte_t *pte, unsigned long addr, void *data)
 
 		if (pte_none(old))
 			continue;
+		/* A typed arena keeps its scratch pages, see typed_map_pages(). */
+		if (arena_typed(d->base))
+			return -EBUSY;
 		if (WARN_ON_ONCE(pte_page(old) != d->base->scratch_page))
 			return -EBUSY;
 #ifndef flush_tlb_before_set
@@ -450,9 +460,23 @@ static void flush_vmap_cache(unsigned long start, unsigned long size)
 static int apply_range_clear_cb(pte_t *pte, unsigned long addr, void *data)
 {
 	struct clear_range_data *d = data;
+	struct typed_region *r = arena_typed(d->base);
 	pte_t old_pte;
 	struct page *page;
 
+	/*
+	 * A typed arena keeps its scratch pages until the region is destroyed,
+	 * see struct typed_region. Leave an empty PTE alone too: the arena page
+	 * fault handler can map a scratch page there at any time. Only a data
+	 * page is cleared, and nothing else changes a PTE that maps one.
+	 */
+	if (r) {
+		old_pte = ptep_get(pte);
+		if (!pte_present(old_pte) ||
+		    pte_page(old_pte) == arena_scratch_page(d->base, pte_index(addr)))
+			return 0;
+	}
+
 	/*
 	 * Pairs with ptep_try_set() in the kernel-fault scratch installer.
 	 * Both sides must be atomic.
@@ -470,8 +494,11 @@ static int apply_range_clear_cb(pte_t *pte, unsigned long addr, void *data)
 	 * scratches its PTE. A later bpf_arena_free_pages() over that range walks
 	 * here. Without the skip, scratch_page would be freed.
 	 */
-	if (page == d->base->scratch_page)
+	if (page == arena_scratch_page(d->base, pte_index(addr)))
 		return 0;
+	if (r)
+		/* Keep the index of the page in its chunk for typed_free_range(). */
+		set_page_private(page, pte_index(addr) & (typed_chunk_pages(r) - 1));
 
 	__llist_add(&page->pcp_llist, d->free_pages);
 	WRITE_ONCE(d->base->nr_pages, d->base->nr_pages - 1);
@@ -484,6 +511,12 @@ static int apply_range_set_scratch_cb(pte_t *pte, unsigned long addr, void *data
 
 	if (!pte_none(ptep_get(pte)))
 		return 0;
+	/*
+	 * typed_free_range() clears the PTEs under the lock and flushes the TLB
+	 * after dropping it, so the page that it freed can still be in a TLB here.
+	 */
+	if (arena_typed(base))
+		flush_tlb_before_set(addr);
 	/*
 	 * Best-effort install. ptep_try_set() returns false only if another
 	 * installer (real allocation or concurrent fault) won the cmpxchg.
@@ -660,7 +693,7 @@ static int typed_split_record(struct typed_region *r)
 	return 0;
 }
 
-/* Free page @index of a chunk with the special fields in it. */
+/* Free page @index of a chunk, a data or scratch page, with the special fields in it. */
 static void typed_free_page(struct typed_region *r, struct page *page, unsigned int index)
 {
 	u32 off;
@@ -704,6 +737,39 @@ static int existing_page_cb(pte_t *ptep, unsigned long addr, void *data)
 	return 0;
 }
 
+/* Free pages that arena_remove_pages() collected, with their special fields. */
+static void typed_free_pages(struct typed_region *r, struct llist_node *first)
+{
+	struct page *page, *tmp;
+
+	llist_for_each_entry_safe(page, tmp, first, pcp_llist) {
+		unsigned int index = page_private(page);
+
+		set_page_private(page, 0);
+		typed_free_page(r, page, index);
+		cond_resched();
+	}
+}
+
+/*
+ * Free the data pages of a region that nothing can reach any more. Take them
+ * out of the page tables first and free them with their special fields after
+ * the walk, as typed_free_range() does: the destructors of kptrs and the
+ * teardown of timers do not belong in the walk's lazy MMU section.
+ */
+static void typed_free_mapped_pages(struct typed_region *r)
+{
+	struct arena_base *base = &r->base;
+	unsigned long addr;
+	LLIST_HEAD(pages);
+
+	for (addr = base->start; addr != base->end; addr += PMD_SIZE) {
+		arena_remove_pages(base, addr, PMD_SIZE >> PAGE_SHIFT, &pages);
+		typed_free_pages(r, __llist_del_all(&pages));
+		cond_resched();
+	}
+}
+
 static int typed_alloc_scratch(struct typed_region *r)
 {
 	unsigned int nr = typed_chunk_pages(r);
@@ -727,9 +793,12 @@ static void typed_destroy(struct typed_region *r)
 	struct arena_base *base = &r->base;
 	unsigned int i;
 
-	if (base->vm)
+	if (base->vm) {
+		typed_free_mapped_pages(r);
 		free_vm_area(base->vm);
+	}
 	range_tree_destroy(&base->rt);
+	kvfree(r->allocated);
 	if (r->scratch_pages) {
 		for (i = 0; i < typed_chunk_pages(r); i++) {
 			if (r->scratch_pages[i])
@@ -758,6 +827,12 @@ static int typed_init(struct typed_region *r, u32 size)
 	err = arena_base_init(base, typed_nr_chunks(r));
 	if (err)
 		return err;
+	/* r->unmapped is the second half of the allocation of r->allocated. */
+	r->allocated = kvcalloc(2 * BITS_TO_LONGS(typed_nr_chunks(r)), sizeof(long), GFP_KERNEL_ACCOUNT);
+	if (!r->allocated)
+		return -ENOMEM;
+	r->unmapped = r->allocated + BITS_TO_LONGS(typed_nr_chunks(r));
+	r->fixed_mem += 2 * BITS_TO_LONGS(typed_nr_chunks(r)) * sizeof(long);
 	err = typed_split_record(r);
 	if (err)
 		return err;
@@ -880,7 +955,8 @@ void bpf_typed_arena_put(struct bpf_map *map, struct bpf_typed_arena *ta, bool s
 
 	scoped_guard(mutex, &arena->lock) {
 		if (success && !r->kept) {
-			r->kept = true;
+			/* Read without the lock by typed_region_of(). */
+			WRITE_ONCE(r->kept, true);
 			return;
 		}
 		if (!refcount_dec_and_test(&r->loads))
@@ -1581,7 +1657,7 @@ static void arena_free_pages(struct bpf_arena *arena, long uaddr, long page_cnt,
 		return;
 
 	s->page_cnt = page_cnt;
-	s->uaddr = uaddr;
+	s->addr = uaddr;
 	arena_defer_free(&arena->raw, &s->node);
 }
 
@@ -1738,20 +1814,203 @@ static int arena_reserve_pages(struct bpf_arena *arena, long uaddr, u32 page_cnt
 	return ret;
 }
 
+/*
+ * The typed arena of @map that holds @ptr, or NULL. Only a typed arena that the
+ * map keeps is returned: it stays until @map is freed, and the program that
+ * called the helper or kfunc holds @map. A typed arena used only by loads in
+ * progress can be destroyed as soon as the RCU read lock is dropped.
+ */
+static struct typed_region *typed_region_of(struct bpf_map *map, const void *ptr)
+{
+	struct arena_base *base;
+	struct typed_region *r;
+
+	guard(rcu)();
+	base = arena_find((unsigned long)ptr);
+	r = base ? arena_typed(base) : NULL;
+	if (!r || &base->arena->map != map || !READ_ONCE(r->kept))
+		return NULL;
+	return r;
+}
+
+static void typed_queue_free(struct typed_region *r, struct arena_free_span *span,
+			     unsigned long start, u32 pages)
+{
+	span->addr = start;
+	span->page_cnt = pages;
+	arena_defer_free(&r->base, &span->node);
+}
+
+/*
+ * Reserve @count chunks, at @addr if it is not 0, map @pages there and mark the
+ * chunks allocated. Return the address of the first chunk, or 0.
+ */
+static unsigned long typed_map_pages(struct typed_region *r, unsigned long addr,
+				     long count, struct llist_head *pages)
+{
+	struct arena_base *base = &r->base;
+	struct apply_range_data data = { .base = base, .pages = pages };
+	long first = (addr - base->start) >> r->ta.chunk_shift;
+	unsigned int chunk_pages = typed_chunk_pages(r);
+	struct arena_free_span *span;
+	unsigned long start, flags;
+	long i, done;
+	int err;
+
+	if (raw_res_spin_lock_irqsave(&base->spinlock, flags))
+		return 0;
+	if (arena_adjust_tree(base, addr != 0, count, &first)) {
+		raw_res_spin_unlock_irqrestore(&base->spinlock, flags);
+		return 0;
+	}
+
+	start = base->start + (first << r->ta.chunk_shift);
+	err = arena_install_pages(&data, start, count * chunk_pages);
+	if (!err) {
+		for (i = first; i < first + count; i++)
+			set_bit(i, r->allocated);
+		raw_res_spin_unlock_irqrestore(&base->spinlock, flags);
+		return start;
+	}
+
+	/*
+	 * Mapping stopped at page data.i, whose PTE already maps a scratch page:
+	 * kernel code touched that address while it was not allocated, and the
+	 * arena page fault handler mapped the scratch page there without the lock.
+	 * For example, with four chunks of two pages asked for and the scratch
+	 * page at page 1 of chunk 2:
+	 *
+	 *   chunk 0    chunk 1    chunk 2                 chunk 3
+	 *   mapped     mapped     page 0 mapped,          not mapped
+	 *                         page 1 scratch
+	 *   freed through the     kept out of the tree    back to the tree
+	 *   free worker
+	 *
+	 * The scratch page stays until the region is destroyed, so chunk 2 is never
+	 * allocated, and its page mapped before the scratch page stays with it. A
+	 * program can already reach chunks 0 and 1 through a cast, so they cannot
+	 * be unmapped here: mark them allocated and queue them for the free worker,
+	 * which waits for the programs that run. If there is no memory to queue
+	 * them, they stay until the map is destroyed or a free covers them.
+	 */
+	done = data.i / chunk_pages;
+	if (done + 1 < count)
+		range_tree_set(&base->rt, first + done + 1, count - done - 1);
+	if (done && (span = kmalloc_nolock(sizeof(*span), __GFP_ACCOUNT, NUMA_NO_NODE))) {
+		for (i = first; i < first + done; i++)
+			set_bit(i, r->allocated);
+		typed_queue_free(r, span, start, done * chunk_pages);
+	}
+	raw_res_spin_unlock_irqrestore(&base->spinlock, flags);
+	return 0;
+}
+
+/*
+ * A chunk of a typed arena is in one of three states, which change only under
+ * base->spinlock:
+ *
+ *   free         in the range tree, its bit in r->allocated clear
+ *   allocated    its bit set, all its pages mapped
+ *   being freed  neither, from typed_claim_range() to typed_free_range()
+ *
+ * A chunk that typed_map_pages() keeps out because it holds scratch looks like
+ * one being freed. A free that covers it frees the pages before scratch and
+ * gives the chunk back to the tree, where it keeps its scratch.
+ *
+ * The free worker frees a range in three steps:
+ *
+ * 1. typed_claim_range() clears the bits of the range: its allocated chunks
+ *    are now being freed. Free chunks stay in the tree.
+ * 2. arena_free_worker() waits for the programs that may still use the chunks.
+ * 3. typed_free_range() unmaps the chunks of the range that are being freed,
+ *    frees their pages and special fields, and gives them back to the tree. A
+ *    chunk that another free in the same batch gave back first, or that was
+ *    allocated again since, is not being freed, so no chunk is freed twice.
+ *    It gives back only the chunks it unmapped, so a chunk that
+ *    typed_map_pages() keeps out while it frees the pages stays out until a
+ *    later free covers it, like any chunk that typed_map_pages() keeps out.
+ */
+static void typed_claim_range(struct typed_region *r, struct arena_free_span *span)
+{
+	struct arena_base *base = &r->base;
+	unsigned long first = (span->addr - base->start) >> r->ta.chunk_shift;
+	unsigned long i, flags, count = span->page_cnt / typed_chunk_pages(r);
+
+	while (raw_res_spin_lock_irqsave(&base->spinlock, flags))
+		cond_resched();
+	for (i = first; i < first + count; i++)
+		clear_bit(i, r->allocated);
+	raw_res_spin_unlock_irqrestore(&base->spinlock, flags);
+}
+
+static bool typed_chunk_being_freed(struct typed_region *r, unsigned long chunk)
+{
+	return !test_bit(chunk, r->allocated) && is_range_tree_set(&r->base.rt, chunk, 1);
+}
+
+static void typed_free_range(struct typed_region *r, struct arena_free_span *span)
+{
+	struct arena_base *base = &r->base;
+	unsigned long first = (span->addr - base->start) >> r->ta.chunk_shift;
+	unsigned long count = span->page_cnt / typed_chunk_pages(r);
+	unsigned long start = span->addr, flags, i;
+	unsigned long end = start + ((unsigned long)span->page_cnt << PAGE_SHIFT);
+	LLIST_HEAD(pages);
+
+	flush_cache_vunmap(start, end);
+	while (raw_res_spin_lock_irqsave(&base->spinlock, flags))
+		cond_resched();
+	for (i = first; i < first + count; i++) {
+		if (!typed_chunk_being_freed(r, i))
+			continue;
+		__set_bit(i, r->unmapped);
+		arena_remove_pages(base, base->start + (i << r->ta.chunk_shift),
+				   typed_chunk_pages(r), &pages);
+	}
+	raw_res_spin_unlock_irqrestore(&base->spinlock, flags);
+	flush_tlb_kernel_range(start, end);
+	typed_free_pages(r, pages.first);
+
+	/* Give back the chunks unmapped above. */
+	while (raw_res_spin_lock_irqsave(&base->spinlock, flags))
+		cond_resched();
+	for (i = first; i < first + count; i++) {
+		if (__test_and_clear_bit(i, r->unmapped))
+			range_tree_set(&base->rt, i, 1);
+	}
+	raw_res_spin_unlock_irqrestore(&base->spinlock, flags);
+}
+
 static void arena_free_worker(struct work_struct *work)
 {
 	struct arena_base *base = container_of(work, struct arena_base, free_work);
 	struct bpf_arena *arena = base->arena;
 	struct mem_cgroup *new_memcg, *old_memcg;
-	struct llist_node *pos, *t;
+	struct typed_region *r = arena_typed(base);
+	struct llist_node *pos, *t, *batch;
 	struct arena_free_span *s;
 
-	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	batch = llist_del_all(&base->free_spans);
+	if (!batch)
+		return;
+	if (r) {
+		llist_for_each_entry(s, batch, node)
+			typed_claim_range(r, s);
+		/*
+		 * Wait for the programs that started before typed_claim_range(),
+		 * sleepable ones too: they can still use the chunks.
+		 */
+		synchronize_rcu_mult(call_rcu_hurry, call_rcu_tasks_trace);
+	}
 
-	llist_for_each_safe(pos, t, llist_del_all(&base->free_spans)) {
+	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);
+	llist_for_each_safe(pos, t, batch) {
 		s = llist_entry(pos, struct arena_free_span, node);
-		while (arena_free_range(arena, s->uaddr, s->page_cnt))
-			cond_resched();
+		if (r)
+			typed_free_range(r, s);
+		else
+			while (arena_free_range(arena, s->addr, s->page_cnt))
+				cond_resched();
 		kfree_nolock(s);
 	}
 
@@ -1765,8 +2024,85 @@ static void arena_free_irq(struct irq_work *iw)
 	schedule_work(&base->free_work);
 }
 
+/*
+ * The number of chunks that @pages pages cover from the start of the chunk that
+ * holds @addr, or 0 if @addr is outside the region or the chunks do not fit.
+ */
+static unsigned long typed_chunk_count(struct typed_region *r, unsigned long addr, u32 pages)
+{
+	unsigned long count = DIV_ROUND_UP((unsigned long)pages, typed_chunk_pages(r));
+	unsigned long off = addr - (unsigned long)r->ta.base;
+
+	if (!pages || off >= bpf_typed_arena_size(&r->ta) ||
+	    count > typed_nr_chunks(r) - (off >> r->ta.chunk_shift))
+		return 0;
+	return count;
+}
+
 __bpf_kfunc_start_defs();
 
+/*
+ * Allocate @page_cnt pages, rounded up to whole chunks, at the chunk that holds
+ * @addr__ign, or anywhere if it is NULL. Return the first object, or NULL. The
+ * verifier replaces local_type_id__k, the program's BTF ID of the struct, with
+ * its typed arena.
+ */
+__bpf_kfunc void *bpf_typed_arena_alloc_pages(void *p__map, u64 local_type_id__k, void *addr__ign,
+					      u32 page_cnt, int node_id)
+{
+	struct bpf_typed_arena *ta = (struct bpf_typed_arena *)local_type_id__k;
+	struct typed_region *r = container_of(ta, struct typed_region, ta);
+	struct mem_cgroup *old_memcg, *new_memcg;
+	unsigned long count, start = 0;
+	LLIST_HEAD(pages);
+
+	if (&r->base.arena->map != p__map)
+		return NULL;
+	if (node_id != NUMA_NO_NODE &&
+	    ((unsigned int)node_id >= nr_node_ids || !node_online(node_id)))
+		return NULL;
+	count = typed_chunk_count(r, (unsigned long)(addr__ign ?: ta->base), page_cnt);
+	if (!count)
+		return NULL;
+	bpf_map_memcg_enter(&r->base.arena->map, &old_memcg, &new_memcg);
+	if (bpf_alloc_pages(node_id, count * typed_chunk_pages(r), &pages, false))
+		goto out;
+	start = typed_map_pages(r, (unsigned long)addr__ign, count, &pages);
+	bpf_free_pages(&pages);
+out:
+	bpf_map_memcg_exit(old_memcg, new_memcg);
+	return (void *)start;
+}
+
+/*
+ * Free the chunks that @page_cnt pages cover from the start of the chunk that
+ * holds @ptr__ign, an address in a typed arena of @p__map. The free worker
+ * frees them, see typed_claim_range(). Like bpf_arena_free_pages(), ignore any
+ * other address or a range past the end, and do nothing if there is no memory
+ * to queue the request.
+ */
+__bpf_kfunc void bpf_typed_arena_free_pages(void *p__map, void *ptr__ign, u32 page_cnt)
+{
+	unsigned long count, addr = (unsigned long)ptr__ign;
+	struct mem_cgroup *old_memcg, *new_memcg;
+	struct arena_free_span *span;
+	struct typed_region *r;
+
+	r = typed_region_of(p__map, ptr__ign);
+	if (!r)
+		return;
+	count = typed_chunk_count(r, addr, page_cnt);
+	if (!count)
+		return;
+	bpf_map_memcg_enter(p__map, &old_memcg, &new_memcg);
+	span = kmalloc_nolock(sizeof(*span), __GFP_ACCOUNT, NUMA_NO_NODE);
+	bpf_map_memcg_exit(old_memcg, new_memcg);
+	if (!span)
+		return;
+	typed_queue_free(r, span, round_down(addr, bpf_typed_arena_chunk(&r->ta)),
+			 count * typed_chunk_pages(r));
+}
+
 __bpf_kfunc void *bpf_arena_alloc_pages(void *p__map, void *addr__ign, u32 page_cnt,
 					int node_id, u64 flags)
 {
@@ -1843,6 +2179,8 @@ BTF_ID_FLAGS(func, bpf_arena_alloc_pages,
 	     KF_ARENA_RET | KF_ARENA_ARG2 | KF_SPINLOCK_SAFE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_arena_free_pages, KF_ARENA_ARG2 | KF_SPINLOCK_SAFE | KF_PERFMON)
 BTF_ID_FLAGS(func, bpf_arena_reserve_pages, KF_ARENA_ARG2 | KF_SPINLOCK_SAFE | KF_PERFMON)
+BTF_ID_FLAGS(func, bpf_typed_arena_alloc_pages, KF_RET_NULL | KF_SPINLOCK_SAFE | KF_PERFMON)
+BTF_ID_FLAGS(func, bpf_typed_arena_free_pages, KF_SPINLOCK_SAFE | KF_PERFMON)
 BTF_KFUNCS_END(arena_kfuncs)
 
 static const struct btf_kfunc_id_set common_kfunc_set = {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 3734701b16ff..822946d7596f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -223,6 +223,7 @@ static bool is_tracing_prog_type(enum bpf_prog_type type);
 static int ref_set_non_owning(struct bpf_verifier_env *env,
 			      struct bpf_reg_state *reg);
 static bool is_trusted_reg(struct bpf_verifier_env *env, const struct bpf_reg_state *reg);
+static struct bpf_typed_arena *typed_arena_register(struct bpf_verifier_env *env, u32 btf_id);
 static inline bool in_sleepable_context(struct bpf_verifier_env *env);
 static bool in_rcu_callback(struct bpf_verifier_env *env);
 static const char *non_sleepable_context_description(struct bpf_verifier_env *env);
@@ -15090,6 +15091,7 @@ enum special_kfunc_type {
 	KF_bpf_call_rcu_tasks_trace,
 	KF_bpf_arena_alloc_pages,
 	KF_bpf_arena_free_pages,
+	KF_bpf_typed_arena_alloc_pages,
 	KF_bpf_session_is_return,
 	KF_bpf_stream_print_stack,
 };
@@ -15184,9 +15186,11 @@ BTF_ID(func, bpf_call_rcu_tasks_trace)
 #if defined(CONFIG_MMU) && defined(CONFIG_64BIT)
 BTF_ID(func, bpf_arena_alloc_pages)
 BTF_ID(func, bpf_arena_free_pages)
+BTF_ID(func, bpf_typed_arena_alloc_pages)
 #else
 BTF_ID_UNUSED
 BTF_ID_UNUSED
+BTF_ID_UNUSED
 #endif
 #ifdef CONFIG_BPF_EVENTS
 BTF_ID(func, bpf_session_is_return)
@@ -16713,6 +16717,11 @@ static int check_special_kfunc(struct bpf_verifier_env *env, struct bpf_call_arg
 		err = record_call_fixup(env, ret_t->size, struct_meta);
 		if (err)
 			return err;
+	} else if (is_kfunc_call(meta, special_kfunc_list[KF_bpf_typed_arena_alloc_pages])) {
+		mark_reg_known_zero(env, regs, BPF_REG_0);
+		regs[BPF_REG_0].type = PTR_TO_BTF_ID | MEM_TYPED_ARENA;
+		regs[BPF_REG_0].btf = env->prog->aux->btf;
+		regs[BPF_REG_0].btf_id = cur_aux(env)->typed_arena->btf_id;
 	} else if (is_bpf_refcount_acquire_kfunc(meta->func_id)) {
 		mark_reg_known_zero(env, regs, BPF_REG_0);
 		regs[BPF_REG_0].type = PTR_TO_BTF_ID | MEM_ALLOC;
@@ -17141,6 +17150,27 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		}
 	}
 
+	if (meta.btf == btf_vmlinux && meta.func_id == special_kfunc_list[KF_bpf_typed_arena_alloc_pages]) {
+		struct bpf_typed_arena *ta;
+
+		if (((u64)(u32)meta.arg_constant.value) != meta.arg_constant.value) {
+			verbose(env, "local type ID argument must be in range [0, U32_MAX]\n");
+			return -EINVAL;
+		}
+		ta = typed_arena_register(env, meta.arg_constant.value);
+		if (IS_ERR(ta))
+			return PTR_ERR(ta);
+		if (!ta) {
+			verbose(env, "kfunc %s needs a struct with special fields, %s has none\n",
+				func_name, btf_type_name(env->prog->aux->btf, meta.arg_constant.value));
+			return -EINVAL;
+		}
+		/* The fixup loads one typed arena per call, so every path must pass the same type. */
+		if (insn_aux->typed_arena && insn_aux->typed_arena != ta)
+			return fixups_differ(env, "same call cannot be used with different types");
+		insn_aux->typed_arena = ta;
+	}
+
 	/* bpf_throw() is never called. The frame is cancelled here, see unwind_frame(). */
 	if (meta.func_id == special_kfunc_list[KF_bpf_throw]) {
 		err = check_unwound_value(env, BPF_REG_1, "R1");
@@ -27802,6 +27832,18 @@ int bpf_fixup_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		insn_buf[2] = addr[1];
 		insn_buf[3] = *insn;
 		*cnt = 4;
+	} else if (desc->func_id == special_kfunc_list[KF_bpf_typed_arena_alloc_pages]) {
+		struct bpf_typed_arena *ta = env->insn_aux_data[insn_idx].typed_arena;
+		struct bpf_insn addr[2] = { BPF_LD_IMM64(BPF_REG_2, (long)ta) };
+
+		if (!ta) {
+			verifier_bug(env, "typed arena kfunc at insn %d has no typed arena", insn_idx);
+			return -EFAULT;
+		}
+		insn_buf[0] = addr[0];
+		insn_buf[1] = addr[1];
+		insn_buf[2] = *insn;
+		*cnt = 3;
 	} else if (is_bpf_obj_drop_kfunc(desc->func_id) ||
 		   is_bpf_percpu_obj_drop_kfunc(desc->func_id) ||
 		   is_bpf_refcount_acquire_kfunc(desc->func_id)) {
-- 
2.53.1-Meta

