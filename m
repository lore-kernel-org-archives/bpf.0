Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527227;
	b=ABx9mE8j5mWlj8kAe/34oc7YmBgj/I3d9nyOtedNIOxh67FyWujrkub91g8EeNVovjLH
	 VGCa4Cq5kYIT44wcMRC0UMWugf9d77d+xDru1gXv+0IqOyfFsWllv7LpiKeHOaj2FmdK+
	 n96YhizAFDcOoXGc0RtXEux0AOGqWz+4OGNfvn5T8xYms3YzE0ydr8ohgbZXtgdoviRKr
	 4MAQI2cwyhWvJCNZeTjZuAfn5JUQhYMo7ikKDtomDqJDgpOugtju+OtC4IGYPWJGw+2AN
	 zJz2EjcNg9RCd+SGII+fhrOqg8HTDWDxWRQO4ZmItpbq2+q0ZPcPQTO1KQ7GoYu3sog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=zEZedE6rjgMdQC5/MJ+RUEUTRcZZOQjhdhOSK1aiCFk=;
	b=B3Enn1yQCCTRk2N5m0AKlwFwdAZd6v/Q1j4MAiV0y8Vj3bH+z8/XFSA4HzpiPHnnQaeN
	 5ZuySmPsqbwj/1Jc1iW0R9+2N5s/NsIfxoTaHAJZBgATI6xYKr/UXRS+TttvcxUkg2iCC
	 2KnxFZpIC6VNtFn8uBkMi1boEIfiMDHjSzDGsIjMAungPhr4rLnetMqB8GK8kAll7aSce
	 unDIz9GIG7TfIZQtD6xaVnK/lVjpImkcSMMXhQzk+pQqcu5CX2BMrgo1FgdA7bJqoVkWe
	 ZbLgcnJIWUPV/2oppMrjIOFKxj4K1uu/ZnnaakAJGYjH8Cfmcokl3whFXCWi8slrl+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtrrXnV9;
	arc=none smtp.remote-ip=74.125.227.5
Received: from mail-vs2-f5.google.com (mail-vs2-f5.google.com [74.125.227.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08AA606A332
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08AA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtrrXnV9
Received: by mail-vs2-f5.google.com with SMTP id ada2fe7eead31-744b7f44933so147712137.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527226; x=1798132026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zEZedE6rjgMdQC5/MJ+RUEUTRcZZOQjhdhOSK1aiCFk=;
        b=xtrrXnV9ZL+rQzITWEH2cutAdGd493Xz+Rn++PFWrcsvO3+9Sc0hK0Q06GCAA96gvv
         ZZSIHF0gII8HTxPaY5vbT5K3i+fqg5DyWhACNnO6lC+OYBNTrjGozCTas+RQWR/7MuMS
         Th+/hKQL0I3PJKhXfm+KA1IMg26p4EEjCA8RXl06z/hkUKESFn1crmrFhH/57+CuNSQx
         cB5KVCtOTQgY32JNbai59tFL41tbuIDHpZg2a1KkbdlUC4n4cVb+yxQ/cNWIp5gs3lDy
         7KqwF6uTFkV7CTSayK+i0Dgku1Zrt+x53utY+WYubj9Wm6k6C5R0eqmBCQYnQWnq6smC
         36yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527226; x=1798132026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zEZedE6rjgMdQC5/MJ+RUEUTRcZZOQjhdhOSK1aiCFk=;
        b=dZEFbkfB5jFfr4AhRHEEYbAsrzyTidIsr9xQo+jmLMB4OUdJnwHCdxEFIzBWdWvEbn
         pD+hOcg5Q+0cPfiCArKn5VrdBBXh7foMH/pyeSp94Mz9h8M6S5NcKTdPZEcb6t8iU338
         tIeihXA+bqneQB+kE+4FK3KmhCnydazm+EXaqU2lCGh1I8dJL9sdJRLSVScrqTYAaz2O
         ZSoaDJNGiuip8fcmT+H2NBc2cz6nmqgHgdg7Ieimi9+6b4nMHt7mgEh3l2axbsttog6B
         SWhIb7zem1+WX/lQSvvcevgOoQlGTbVQvsD6dANLHjDC9d0m2toZXtMaMEp9ukQ1daCH
         k5dw==
X-Gm-Message-State: AB4q+uEz2+hsl0gyKcf9hYQra1S28BJns2VslQkCpGDeGoXlLXF80GmG
	WhgBXY3jGTacToy+4h7kQGaPKPFl4T8CL+QvA+Y4oJrZ9/qJNvdxv33xjaBD8YmPfbc=
X-Gm-Gg: AZFdTZdNz7hrKA1eg/5J1NH+GSGpHwVu9/6d50bVqBogWuSjW0nVgkjWNRkBhqjk4HM
	kb8zP9Qril2CSbYXZ2WQ7aSQUnZMbsbghAwZ7+Qt4rEOPjzFt7WmuMNdv/Gxh2bv7pSRgCfbvJQ
	QfRtZzk63hDDZPYKe8EG3M570NgdrB4UVRIYUWaTzwSZsH7cJu3izFzwsZuIdzg466SpvkWubFo
	AMT/pHXnFlvK4RyCTEfKFTqz6KerNoOFh3pn3tS8um0s7zhrZvuRXvK6MXvrrj79+0y3m/LjL7s
	Bi2Y2K7iauChE/J1XbuuaDuE7UBPw8shrFx4K3SrEZ6tLxfuZ6TJIx0Us/IGaeaPhiUCe57fvpK
	CtuAp6Nb9f7UCzD5DSYhtXtu23hRYVaz+sNrnKCwIZkYwgqsMPSDRVpVXFOvMR8eNvzjzVDuuYB
	C+rmkFQxRYKGcDsnZqRNVkIHag62SwazWFDoqFS/RoNOEHsN4nXT5MQ3Mfz0eyKMPd1QTXyd5d9
	oowPR7MNkDIBE882+xzSi7qDW9YrqbSeY0jVURJAVejYlXeYZuVvxhaE0xtMz79gM//AUCapvlv
	ko/wph0iHTWoQrLlPucrcZVGL+EYKuwh5aEhtx/GnrUcKJmddzH/F6WEhVvuUgERleNJSLBsrBH
	5D+DKgzxvLfMzjyNaTFj5MwVgx6hqhahe1C0W23IZoNQ=
X-Received: by 2002:a05:6122:3481:b0:5e5:29f7:489 with SMTP id 71dfb90a1353d-5f1bfb8dc2emr1196858e0c.22.1797527225699;
        Thu, 17 Dec 2026 09:07:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:51::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d190fsm48692596d6.9.2026.12.17.09.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:05 -0800 (PST)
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
Subject: [PATCH bpf-next v1 12/36] bpf: Store the start and end of an arena's kernel range
Date: Thu, 17 Dec 2026 18:06:14 +0100
Message-ID: <1e20084a591554b9e15dcd0961e5296bc6482687.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4915; h=from:subject:message-id; bh=4SKU9Dm60aT/pDuRjOt53BCCnDE7ha8gY+c0p0cRYrg=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTHXm0d73H3mM/n7y1Njp7pf9NGWO5MqU/6yBL7OM59sU fZ3QUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgInMKWf4w7viQtGv+1s3nmvs/bXsWX 76Fd9gY6Yu5m615GJHFZdb6xgZni7/WMdtPDlF8M6P9RO/f+Jb3KM2c7Jm2MOzF37evzZpFTsA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The fault lookup, the page table population and the teardown walk derive
the raw arena's range from its vm area: it starts GUARD_SZ / 2 into the
area, and faults are handled up to 4 GiB plus half a guard past that
start. A kernel range of another layout cannot derive its bounds that
way.

Store them in struct arena_base when the map is created, and let these
paths, and bpf_arena_get_kern_vm_start(), use them. No functional
change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 9c270dbd1740..6a9bf82e6af6 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -65,6 +65,8 @@ struct arena_base {
 	struct bpf_arena *arena;
 	struct latch_tree_node tnode;	/* in arena_tree, looked up by address on a fault */
 	struct vm_struct *vm;
+	unsigned long start;		/* address of offset 0 */
+	unsigned long end;		/* end of the addresses that the fault handler covers */
 	struct page *scratch_page;
 
 	/* Protects the range tree and nr_pages. */
@@ -129,7 +131,7 @@ struct arena_free_span {
 
 u64 bpf_arena_get_kern_vm_start(struct bpf_arena *arena)
 {
-	return arena ? (u64) (long) arena->raw.vm->addr + GUARD_SZ / 2 : 0;
+	return arena ? arena->raw.start : 0;
 }
 
 u64 bpf_arena_get_user_vm_start(struct bpf_arena *arena)
@@ -169,18 +171,17 @@ static __always_inline bool arena_tree_less(struct latch_tree_node *a,
 	struct arena_base *left = container_of(a, struct arena_base, tnode);
 	struct arena_base *right = container_of(b, struct arena_base, tnode);
 
-	return bpf_arena_get_kern_vm_start(left->arena) < bpf_arena_get_kern_vm_start(right->arena);
+	return left->start < right->start;
 }
 
 static __always_inline int arena_tree_comp(void *key, struct latch_tree_node *node)
 {
 	struct arena_base *base = container_of(node, struct arena_base, tnode);
-	unsigned long kbase = bpf_arena_get_kern_vm_start(base->arena);
 	unsigned long addr = (unsigned long)key;
 
-	if (addr < kbase)
+	if (addr < base->start)
 		return -1;
-	if (addr >= kbase + SZ_4G + GUARD_SZ / 2)
+	if (addr >= base->end)
 		return 1;
 	return 0;
 }
@@ -345,11 +346,10 @@ static int apply_range_set_scratch_cb(pte_t *pte, unsigned long addr, void *data
 	return 0;
 }
 
-static int populate_pgtable_except_pte(struct bpf_arena *arena)
+static int populate_pgtable_except_pte(struct arena_base *base)
 {
-	/* Populate intermediates for the recovery range (4 GiB + upper half-guard). */
-	return apply_to_page_range(&init_mm, bpf_arena_get_kern_vm_start(arena),
-				   SZ_4G + GUARD_SZ / 2, apply_range_set_cb, NULL);
+	return apply_to_page_range(&init_mm, base->start, base->end - base->start,
+				   apply_range_set_cb, NULL);
 }
 
 static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
@@ -392,6 +392,8 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 
 	arena->raw.arena = arena;
 	arena->raw.vm = kern_vm;
+	arena->raw.start = (unsigned long)kern_vm->addr + GUARD_SZ / 2;
+	arena->raw.end = arena->raw.start + SZ_4G + GUARD_SZ / 2;
 	arena->user_vm_start = attr->map_extra;
 	if (arena->user_vm_start)
 		arena->user_vm_end = arena->user_vm_start + vm_range;
@@ -413,7 +415,7 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 	mutex_init(&arena->lock);
 	mutex_init(&arena->zap_mutex);
 	raw_res_spin_lock_init(&arena->raw.spinlock);
-	err = populate_pgtable_except_pte(arena);
+	err = populate_pgtable_except_pte(&arena->raw);
 	if (err)
 		goto err_destroy_rt;
 
@@ -436,7 +438,7 @@ static struct bpf_map *arena_map_alloc(union bpf_attr *attr)
 
 static int existing_page_cb(pte_t *ptep, unsigned long addr, void *data)
 {
-	struct bpf_arena *arena = data;
+	struct arena_base *base = data;
 	struct page *page;
 	pte_t pte;
 
@@ -448,7 +450,7 @@ static int existing_page_cb(pte_t *ptep, unsigned long addr, void *data)
 	 * Skip the scratch page. The walk is page-table-driven, not range-tree-driven,
 	 * so it can visit scratch PTEs at uaddrs the BPF program never allocated.
 	 */
-	if (page == arena->raw.scratch_page)
+	if (page == base->scratch_page)
 		return 0;
 	/*
 	 * We do not update pte here:
@@ -472,8 +474,8 @@ static void arena_map_destroy(struct work_struct *work)
 	 * Call apply_to_existing_page_range() first to find populated ptes and
 	 * free those pages.
 	 */
-	apply_to_existing_page_range(&init_mm, bpf_arena_get_kern_vm_start(arena),
-				     SZ_4G + GUARD_SZ / 2, existing_page_cb, arena);
+	apply_to_existing_page_range(&init_mm, arena->raw.start, arena->raw.end - arena->raw.start,
+				     existing_page_cb, &arena->raw);
 	free_vm_area(arena->raw.vm);
 	range_tree_destroy(&arena->raw.rt);
 	__free_page(arena->raw.scratch_page);
-- 
2.53.1-Meta

