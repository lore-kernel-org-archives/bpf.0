Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527243;
	b=NeIIWYF4nrVuhSGCGclbwtETIT6CjPpTUywwNSuJ7DJ1KdFsxM2L70ELTqjP9tVbr1ZF
	 7sHAmSSOzqafKoPMCHuEO3HaHBmRBr1XJSDOarnVp30E+UVw2uc7WhDOWGIjFzkep8f7i
	 Jr4yxbw/97reJ8bJyLcyuf7/oB8ydcJkYkdPKK2mj6tIvtTjoEyLhFE33Tzy3BXNVQCb6
	 Bea/EKxkTP6z0FZimgn1YU9PpiIVQw1g4kwmOgWtHIBx1eGKNmg9LhsiCgPcUIJLG53QF
	 AJcmR0kHHSeclrsZw4hmVB/HNoqaUx5YEemZS7x60/EBBUAvRx6un7x1f6GedfgT68Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=jnaQttodQatKIGg+Cp2qxkSaqkbdAZi+mt5vL0Is3EA=;
	b=CMeMPH6QJRQBsEp713z3AlgEZtJnTSNSEgHLhUwvaxdmU0SqB1r7O8iObyupcN6MLsH2
	 txhJmaWoaMrTD/a0OHigZ1moATtXNFKCxwKDCBzxIZCV6ztRunhWFFa4fGb4+L5/+AffG
	 kPqfVFqmQ0A1XtYPHOwbu7to5/Mcvwbm7OOpjdrBkWwt7OnWM4eHhKrks7P6Q3g5RCiZk
	 +oYI5c+42cbcIODBPcmFsb8kdRpWV9/d1ZnvNxyPjFQu/FXi0UO+t3mbOvh3photmuqzp
	 Zeou8Pi0gHUU+tD9jfngGspz+Ln6RxOYHW/C+x/fbdos4aLvsi7uOqRrEviAJQjHEXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsHNzJEs;
	arc=none smtp.remote-ip=74.125.230.202
Received: from mail-qk2-f10.google.com (mail-qk2-f10.google.com [74.125.230.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498DA606A6A3
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498DA606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsHNzJEs
Received: by mail-qk2-f10.google.com with SMTP id af79cd13be357-94d596d59d9so57271285a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527242; x=1798132042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jnaQttodQatKIGg+Cp2qxkSaqkbdAZi+mt5vL0Is3EA=;
        b=dsHNzJEs8S4WOMQ6azMVq6hV1hzrWX7ByNvXk9Vm0Xdm2IyEF4wOFmThZQ96eEWJuq
         tVmKnewSFX9gIM0zwPmnrMXaWe8800JRR0YLMWNTYbFn/8dZl97x9dfddNZFO+CkeyR0
         cVprdAXFqlwnI3iJk4L2yA+jMwaCDJgHlRak/avboiyf6iPbMG7QajOT/jMhBI5RvBdY
         yfnaZtLBNXSe4vk80UiDM/vmGMSI7usbrw40ZvUNhbTEFna5MiHqa4rKG3k4EInzDZfS
         FfU7El2DDrYYw1QBXzIbU93kfnDE8xQWGUqbr9F2a25TAexMBV6G2kl+yzIJGGEKYofl
         OUfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527242; x=1798132042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jnaQttodQatKIGg+Cp2qxkSaqkbdAZi+mt5vL0Is3EA=;
        b=ElndDrU6nE28upyAteH+yoJ0QMPm9+nNr8dt55Tt00kK/YNLTsa7yrWxiuADUbpeIj
         QkVNwORFODp/ecdYOFgrvnzRKDNuHsAc3/9RtSKxo4HYoJ2CjFRCrzC98dps8A8VUhrt
         bnN9Su5Vmp9qvSGK2MWqVE8ZTnLcBlHRZb7AwF8ben9XRy1Nh2BWFdSRZrt/VwVBsV7A
         AQKl9a/vSgBdkTCvOEHBdU3dGHJN4AUuesC1vmkKIzdMx6xw1FG53Mz5yBGAl9eA729+
         Ulr9Zd+40mjeTPnYEhRVgPmQFPCcHP2my/DW1l88w8tplPqCjubbH2l3adKvj76czyUT
         oOzg==
X-Gm-Message-State: AB4q+uEtg3fvuJMSuvUno1XbK6w+Ge1RRltYza/UTTA/xvTzYS3qfjCz
	WmHcwmWkRlAGIq9ZFU0b+acjQ94F+fUG9ksjUP1yzjOsUX9Jg+/+wdHnhr94M9t8+d0=
X-Gm-Gg: AZFdTZcFLLBGtC4XDl51nKC2u9ig4MpccF0vll+jRolDr77k/Bf26PJ4/5q1X81Dl4A
	gKdyMZ1BNDKmlTe0ldO74f0m3mFHN7/TP6ZsWDAbcN110TTv4kjSSsWKIZ0PixSwkC4mqfX2oys
	5NX7nELZcOT0ikLu1B8dj/7PKQsXs2jyMRnyAT+WBGqSIAXmDb6e/cCCsJAZ233+gBPCthhCdnq
	HaMEDSgOCSmV3JEJqoN/Tscm0KOfYUrOu0RJFahFieE6Lgi5i2tyz8gb6F3m3T94HRMyEja7F+m
	0CYye3cnGraym9r06HMvfiKqmze47BOhijgSyNqoWmdvPp3RUwSv+r+a5IWP2kf069rU0bKsgvI
	eEpbSRZGuVIcQrxqTX4RD/0WagP3lCzOqAS4QSFOC3tSvyXPtQn0naQ/RvZviG6MXpwdtC51YR7
	1wCvGiaoM4zSOJGBwXiyqtKb7TlpERIB0MkzDi8dha8RAE+b/z70Y6rRmNRr88qlW8U8tMldMb/
	FsQ8VW8aHXoyzYnUN+IjmoiI4HnrdoeZKPgGb7a91gqIpsTeAlGGuaexqtsqac+dVNcJ9ecotD0
	PIzC6EWKIrTMVM4SM2Bu/znjyrKrStbibVWIWE/iQO7eYvXDeDJl6tMaqfmSSMh7JzYMr3X6Y0Y
	Jk1QI2vkC7Pm0ras/8gg+e8dm0cyo9p7DRiZ2tAQoWLEH4Xl8j05sfw5k/A==
X-Received: by 2002:a05:620a:a903:b0:94f:2cf:74f1 with SMTP id af79cd13be357-94f11d04f2dmr347628385a.25.1797527241963;
        Thu, 17 Dec 2026 09:07:21 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:19::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94df6075427sm349898885a.17.2026.12.17.09.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:21 -0800 (PST)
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
Subject: [PATCH bpf-next v1 22/36] bpf: Map scratch memory at a typed arena slot without a page
Date: Thu, 17 Dec 2026 18:06:24 +0100
Message-ID: <75a44fb901516ef6fccd3a81ed62571ac15088a1.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8017; h=from:subject:message-id; bh=URR4ti30ZWyY6dxm5SCI9lcrB7MybGURJ5N4SCCFmwg=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTJ397TtBr9uH7+hZMz0pWVCzYtkKf19GPrHVE3fcmrz+ rx1fRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACaS9J7hr3h02d2nWvH5/74zN/1RXy Uu2f3XV67QTDp8avLfb4vjHjAy3BM6uFrhiwaLxsrAVc/PGJvd40iuvmFZVMZ0uHBv/eIZLAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A helper or kfunc, possibly running in NMI, can be passed the address
of a typed arena slot that has no page. As in the raw arena, the arena
page fault handler then maps a scratch page there instead of failing
the access, and the program is cancelled when the call returns. In a
typed arena, scratch memory must have the layout of an object, so that
every field in it has the type that the helper expects at that offset.

Give each typed arena one chunk of scratch pages, and map scratch page i
at page i of a chunk; a chunk divides a PMD, so the index of the PTE
selects the page. A helper can leave a kptr in scratch memory, so it
stays mapped until the typed arena is destroyed, and then its pages are
freed with their fields, through typed_free_page(). Only x86-64 and
arm64 call the arena page fault handler on kernel faults and have the
lockless PTE install that it needs, so refuse typed arenas elsewhere.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 99 ++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 95 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 5ceaca5841cc..70973a401809 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -68,7 +68,7 @@ struct arena_base {
 	struct vm_struct *vm;
 	unsigned long start;		/* address of offset 0 */
 	unsigned long end;		/* end of the addresses that the fault handler covers */
-	struct page *scratch_page;
+	struct page *scratch_page;	/* raw arena only, see typed_region.scratch_pages */
 
 	/* Protects the range tree and nr_pages. */
 	rqspinlock_t spinlock;
@@ -302,6 +302,14 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
  * page is contiguous only in the region, not in the direct mapping. The
  * kernel frees the special fields of such a page through the page's direct
  * mapping, with a btf_record for that page; see typed_split_record().
+ *
+ * A helper or kfunc can be passed a slot that has no page. As in the raw arena,
+ * the arena page fault handler then maps a scratch page at the faulting
+ * address. The scratch memory of a typed arena is one chunk of pages, and page
+ * i of any chunk gets scratch page i, so a field in scratch memory has the same
+ * offset and type as in an object. A helper can leave a kptr there, so scratch
+ * memory stays mapped until the region is destroyed. Its fields are freed
+ * then. The other pages mapped in the region are called data pages.
  */
 struct typed_region {
 	struct arena_base base;
@@ -311,8 +319,17 @@ struct typed_region {
 	refcount_t loads;
 	bool kept;			/* kept by the map until the map is freed */
 	struct btf_record **page_records;	/* fields of each page, if a chunk has several */
+	struct page **scratch_pages;		/* one chunk */
 };
 
+/* The typed arena that @base belongs to, or NULL for the raw arena. */
+static inline struct typed_region *arena_typed(struct arena_base *base)
+{
+	if (base == &base->arena->raw)
+		return NULL;
+	return container_of(base, struct typed_region, base);
+}
+
 static unsigned long typed_nr_chunks(const struct typed_region *r)
 {
 	return bpf_typed_arena_size(&r->ta) >> r->ta.chunk_shift;
@@ -323,6 +340,35 @@ static unsigned int typed_chunk_pages(const struct typed_region *r)
 	return bpf_typed_arena_chunk(&r->ta) >> PAGE_SHIFT;
 }
 
+/*
+ * The scratch page for page @index of a chunk. Chunks are aligned to their size,
+ * which divides PMD_SIZE, so pte_index() of the address works as @index too.
+ */
+static struct page *arena_scratch_page(struct arena_base *base, unsigned int index)
+{
+	struct typed_region *r = arena_typed(base);
+
+	if (r)
+		return r->scratch_pages[index & (typed_chunk_pages(r) - 1)];
+	return base->scratch_page;
+}
+
+/*
+ * A helper that touches a slot with no page relies on the arena page fault
+ * handler to map a scratch page there with ptep_try_set(). Only x86-64 and
+ * arm64 call bpf_arena_handle_page_fault() from their fault handler. A chunk
+ * must fit in a PMD, see arena_scratch_page().
+ */
+static bool typed_arena_supported(void)
+{
+#ifdef ptep_try_set
+	return (IS_ENABLED(CONFIG_X86_64) || IS_ENABLED(CONFIG_ARM64)) &&
+	       BPF_TYPED_ARENA_MAX_SLOT <= PMD_SIZE;
+#else
+	return false;
+#endif
+}
+
 struct apply_range_data {
 	struct arena_base *base;
 	struct llist_head *pages;
@@ -432,7 +478,7 @@ static int apply_range_clear_cb(pte_t *pte, unsigned long addr, void *data)
 
 static int apply_range_set_scratch_cb(pte_t *pte, unsigned long addr, void *data)
 {
-	struct page *scratch_page = data;
+	struct arena_base *base = data;
 
 	if (!pte_none(ptep_get(pte)))
 		return 0;
@@ -444,7 +490,7 @@ static int apply_range_set_scratch_cb(pte_t *pte, unsigned long addr, void *data
 	 * No flush_tlb_kernel_range() needed. Stale "not mapped" entries just
 	 * cause one extra re-fault through this same path.
 	 */
-	ptep_try_set(pte, mk_pte(scratch_page, PAGE_KERNEL));
+	ptep_try_set(pte, mk_pte(arena_scratch_page(base, pte_index(addr)), PAGE_KERNEL));
 	return 0;
 }
 
@@ -610,6 +656,23 @@ static int typed_split_record(struct typed_region *r)
 	return 0;
 }
 
+/* Free page @index of a chunk with the special fields in it. */
+static void typed_free_page(struct typed_region *r, struct page *page, unsigned int index)
+{
+	u32 off;
+
+	/* bpf_obj_free_fields() can free to the BPF memory allocator, which needs this. */
+	migrate_disable();
+	if (r->page_records) {
+		bpf_obj_free_fields(r->page_records[index], page_address(page));
+	} else {
+		for (off = 0; off < PAGE_SIZE; off += bpf_typed_arena_slot(&r->ta))
+			bpf_obj_free_fields(r->ta.record, page_address(page) + off);
+	}
+	migrate_enable();
+	__free_page(page);
+}
+
 static int existing_page_cb(pte_t *ptep, unsigned long addr, void *data)
 {
 	struct arena_base *base = data;
@@ -637,6 +700,22 @@ static int existing_page_cb(pte_t *ptep, unsigned long addr, void *data)
 	return 0;
 }
 
+static int typed_alloc_scratch(struct typed_region *r)
+{
+	unsigned int nr = typed_chunk_pages(r);
+	unsigned int i;
+
+	r->scratch_pages = kvcalloc(nr, sizeof(*r->scratch_pages), GFP_KERNEL_ACCOUNT);
+	if (!r->scratch_pages)
+		return -ENOMEM;
+	for (i = 0; i < nr; i++) {
+		r->scratch_pages[i] = bpf_alloc_page(r->base.arena->map.numa_node, true);
+		if (!r->scratch_pages[i])
+			return -ENOMEM;
+	}
+	return 0;
+}
+
 /* Free a region that nothing can reach, including one typed_init() did not finish. */
 static void typed_destroy(struct typed_region *r)
 {
@@ -646,6 +725,13 @@ static void typed_destroy(struct typed_region *r)
 	if (base->vm)
 		free_vm_area(base->vm);
 	range_tree_destroy(&base->rt);
+	if (r->scratch_pages) {
+		for (i = 0; i < typed_chunk_pages(r); i++) {
+			if (r->scratch_pages[i])
+				typed_free_page(r, r->scratch_pages[i], i);
+		}
+		kvfree(r->scratch_pages);
+	}
 	if (r->page_records) {
 		for (i = 0; i < typed_chunk_pages(r); i++)
 			kvfree(r->page_records[i]);
@@ -667,6 +753,9 @@ static int typed_init(struct typed_region *r, u32 size)
 	if (err)
 		return err;
 	err = typed_split_record(r);
+	if (err)
+		return err;
+	err = typed_alloc_scratch(r);
 	if (err)
 		return err;
 
@@ -724,6 +813,8 @@ struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, struct btf *btf
 	struct typed_region *r, *found;
 	int err = -ENOMEM;
 
+	if (!typed_arena_supported())
+		return ERR_PTR(-EOPNOTSUPP);
 	if (!t || !t->size || !record)
 		return ERR_PTR(-EINVAL);
 	if (t->size > BPF_TYPED_ARENA_MAX_SLOT)
@@ -1793,7 +1884,7 @@ bool bpf_arena_handle_page_fault(unsigned long addr, bool is_write, unsigned lon
 	kbase = base->start;
 
 	apply_to_page_range(&init_mm, page_addr, PAGE_SIZE,
-			    apply_range_set_scratch_cb, base->scratch_page);
+			    apply_range_set_scratch_cb, base);
 	flush_vmap_cache(page_addr, PAGE_SIZE);
 
 	/*
-- 
2.53.1-Meta

