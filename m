Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527244;
	b=v4TOIzDqCFg8mFTfkbzoepCrojNuBjQ+MlIaDdubpZHNHOVjAr6uq8ZdD8xWE2asCDjo
	 1sGahw1WjRHb5kHVvW53iKRzfqBPyJpBWJ7mIkE4jJrBeUn3+2tRI2PeC2LpMiCCH2Pmw
	 1vHxdB3FKRs7tWqZ3WAqgUy9PZY25e7DEZe7GR6/wqfZqAgXx/9YLkGvhTYafJP9C8RwC
	 Su+2iZzBFvWrRF+hjja0NzMSuJLJ8jFqOZunc1cAGOlYVk8WQTUDIwn8jBdKI5jjibXk2
	 q+ClsEDUFUv2914CAsAK63tabieM4bBgsc66de+Wgcc5x3Q9rT7ZEZZwiJBVpVp0/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=KldNsWamU8McwxOsSNlhLAKVmSobqAp9mzrteHywgn4=;
	b=KJvvDgQCb5Wu23uT6A7G0LUR53tcRmyxFkTNcMDmEyPkhWoWJvVO6sKf4XUT87642ty2
	 /GYsO/Asz7yMJvIBba+Ug55XP7+z09+oCkynvfaU71ML9g8w3zJ/N3gKwh+w5k+MlfC3i
	 AT+KvM4ZGEz5LG+KI7ok8bTb94Cp4opWSpLGod/mH2qlLQD3B905TljHqLFAmfKuiRlO5
	 1Stf0eFapBfVCH1OdttIEDeujaVdgr9s0d7TTS736GyR34I9yyPNfRQpXU0+ZXyEGF+wS
	 +iicaJqGkY2e68v8yN2c0qHjROab4vWGcP5S2CkMUPDwFuJ35wp6an8YflUOWbkDOqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQEe4cy3;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A595606A6A8
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A595606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQEe4cy3
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b7caa9f752so2702327b3.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527243; x=1798132043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KldNsWamU8McwxOsSNlhLAKVmSobqAp9mzrteHywgn4=;
        b=aQEe4cy3dEg285881BHldcMUz7ujoIs26bGJtmSZI2ImjtxB684+yt9Ugb3ISdvcv/
         2ZERGiGIqCLwl0FrYjGyvysogyeB9iFM0Zm8RD17mXNHBD8jMzvBTMBaUlIDlZ3PzXor
         t05pBBNMenf9FDYhqh6C6kUE1YHHsnXIQv2mYRUqxiayvgC9aOQ1KciFoI9XOs3Rm2WW
         uYNyYHkh/gghwUfaEv7MzdgsQqzHINX5RmGYueNtqFDyCwSHiTcmhbHPU5orw8BSHZ8r
         9/7iBCo9NoT3ag0ecXT/o7EqL12gAEqjyUt9sqQ6ff2G+8+pUMUCc7I8JLnbZLvUfMJL
         7ysw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527243; x=1798132043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KldNsWamU8McwxOsSNlhLAKVmSobqAp9mzrteHywgn4=;
        b=nK/JVf0p+JSBF1MK2o2wOQJpSpxsD3Ag8ZKGZPqkyBVgWuwHIxz30zVMq9n69t03sM
         tqs8xUQxG3AvVhgPdzXxrgReqZj4DGl3O5j1jmCsCJT9PgBbzxQI3sOAhY3R3Zb9rU9T
         zXz4XPzqKw4ES2pbMNl/T+ysJrM+KTfezhWDiSGqcXZAXi8weVXyNZAgMnSjGPGXvheP
         wOqJbup6qmO749fiXEUm7EIU3UI0ReaY8yau8/f+DPCbvoe3AOpZOYDGX8J2WbMQfJev
         yZ/Nmx9Wr7tfeJM6R7jZR0wxOmCOe9oukjC+GXts/mi16SU7yQ7WmbspZMw4laqvqZm4
         bEqg==
X-Gm-Message-State: AB4q+uEy6zM4rG6yui6jATxj6WAPWmRDIuyrS5GkkD67UXY5dy7yNR7y
	9B015HXOw2MipdaNap27vK20hP7SMqOl7OBp6+dvr1xqQuuLTDrVxU/Vv3zUrrwDVcU=
X-Gm-Gg: AZFdTZcU57BDz00KrRiIerHO4tnmcWDx8bn37SnknaRrrcw1S51qJtnBI3ofjpZ8Ici
	RmBofpbH1pJ37LEFwg/OSXFMQipxcKqwqxg52pXiZMqQ/Wqm0Eq1SEOrnjb+7XFwAp0oWngBYS8
	8fuRF7aN8kNcvELbHkcmIOIdewbzby5793cbHqjAiZM5fwORwhRYeSNDITyDSwyM150AJeILedg
	ei054cvrWAyayC6HPb8GmgzbNWn15h6xyz343seTmrluyJx+vCStBVcdT9L+R8B8JC29GS2jWaE
	k+MLWWsaXsZ3B4flE9+vFZ9FgrL/obqInIob7jh3c6k/KNW5hjUFzoblOLoVw3qMuZeSvWsPcQf
	X+UspIl0UqofR5D7pXuTNW/B5cnYnKfwMcC6OhOyQKgBXFGSYoLMPGXh3uDYbXXCmOxWh6MVvNu
	hIWT13mA3ISjmO8v28KOG11l1fjGc0+U6MRc66mhmFw0mtQ5WjCd027O7pU7LGDU4oYBQr1KzXU
	EHlpSzzbyMljWc4gH2EooFSFedSOkPBb9r4Bh4FG2wXBW2xdF0KolAbSv+Mzzu6TBFTYQ0w83GK
	EhFAJsApqImHHYJ+RlV6fwltDgI5tezQeRPkaR+d491AWiVll7N0T6vw+hSBEGG1opLvEjBC8Bc
	K+6cMXKXOdNVpsHAiw7bx58Jcsf+wKvIXAiOLIAffSGkl46Yak34PFujyBQ==
X-Received: by 2002:a05:690c:a208:10b0:8b5:6b8d:13fa with SMTP id 00721157ae682-8b7d8a1a1a5mr5481767b3.63.1797527243498;
        Thu, 17 Dec 2026 09:07:23 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8060sm49142011cf.3.2026.12.17.09.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:23 -0800 (PST)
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
Subject: [PATCH bpf-next v1 23/36] bpf: Count typed arenas in the memory usage of an arena map
Date: Thu, 17 Dec 2026 18:06:25 +0100
Message-ID: <619707bf1751ca5fc99284b9c69fa375f3a58b63.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4062; h=from:subject:message-id; bh=WpZrLwmTQ9IvAJPI/eZwqaQjNHLXtBwOrjGkPqG4sa0=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTL1grdGZ/h13mJZe+3uV+/q9Z5+yT7aGflZlPS7dango 1UK0o5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABPp0WH478k2IfrC4xKtmr3iNs9E17 +WjjmgHHk74FqJz6PuVI2jfowMD6ek3n71f/kXg+7SWtMOzaQXb3+GGW/9LaVV1sg3uX4aNwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The memory usage of an arena map counts only the pages of the raw arena.
Count, for each typed arena, its own structure, its scratch pages, the
records of its pages and the PTE tables of its range, which it holds
from its creation on, and the pages that are mapped in its region.

Keep the first four in fixed_mem as each is allocated, and let
arena_map_mem_usage() add up fixed_mem and the page count of each typed
arena. It walks the list under arena->lock, which it can take because it
runs only to show fdinfo, in process context.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 70973a401809..2c89add2745d 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -320,6 +320,7 @@ struct typed_region {
 	bool kept;			/* kept by the map until the map is freed */
 	struct btf_record **page_records;	/* fields of each page, if a chunk has several */
 	struct page **scratch_pages;		/* one chunk */
+	u64 fixed_mem;				/* bytes it holds besides its data pages */
 };
 
 /* The typed arena that @base belongs to, or NULL for the raw arena. */
@@ -621,6 +622,7 @@ static int typed_split_record(struct typed_region *r)
 	r->page_records = kvcalloc(nr, sizeof(*r->page_records), GFP_KERNEL_ACCOUNT);
 	if (!r->page_records)
 		return -ENOMEM;
+	r->fixed_mem += nr * sizeof(*r->page_records);
 	while (i < rec->cnt) {
 		u32 index = rec->fields[i].offset >> PAGE_SHIFT;
 		struct btf_record *sub;
@@ -638,6 +640,7 @@ static int typed_split_record(struct typed_region *r)
 		if (!sub)
 			return -ENOMEM;
 		r->page_records[index] = sub;
+		r->fixed_mem += size;
 		sub->spin_lock_off = typed_page_off(rec->spin_lock_off, index);
 		sub->res_spin_lock_off = typed_page_off(rec->res_spin_lock_off, index);
 		sub->timer_off = typed_page_off(rec->timer_off, index);
@@ -708,6 +711,7 @@ static int typed_alloc_scratch(struct typed_region *r)
 	r->scratch_pages = kvcalloc(nr, sizeof(*r->scratch_pages), GFP_KERNEL_ACCOUNT);
 	if (!r->scratch_pages)
 		return -ENOMEM;
+	r->fixed_mem += nr * (sizeof(*r->scratch_pages) + PAGE_SIZE);
 	for (i = 0; i < nr; i++) {
 		r->scratch_pages[i] = bpf_alloc_page(r->base.arena->map.numa_node, true);
 		if (!r->scratch_pages[i])
@@ -749,6 +753,7 @@ static int typed_init(struct typed_region *r, u32 size)
 
 	r->ta.slot_shift = order_base_2(size);
 	r->ta.chunk_shift = max_t(u8, r->ta.slot_shift, PAGE_SHIFT);
+	r->fixed_mem = sizeof(*r);
 	err = arena_base_init(base, typed_nr_chunks(r));
 	if (err)
 		return err;
@@ -771,7 +776,16 @@ static int typed_init(struct typed_region *r, u32 size)
 	 * it cannot allocate page tables. Allocate every level down to the PTE
 	 * tables before bpf_typed_arena_get() publishes the region.
 	 */
-	return populate_pgtable_except_pte(base);
+	err = populate_pgtable_except_pte(base);
+	if (err)
+		return err;
+	/*
+	 * The PTE tables of the range, 8 MiB with 4 KiB pages. They are not
+	 * charged to the map, and stay for the next user of the addresses when the
+	 * region goes away. The few tables above them are not counted.
+	 */
+	r->fixed_mem += (SZ_4G >> PMD_SHIFT) * PTRS_PER_PTE * sizeof(pte_t);
+	return 0;
 }
 
 /* The typed arena of (@btf, @btf_id), with a reference for the caller, or NULL */
@@ -950,8 +964,15 @@ static int arena_map_check_btf(struct bpf_map *map, const struct btf *btf,
 static u64 arena_map_mem_usage(const struct bpf_map *map)
 {
 	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
+	u64 pages = READ_ONCE(arena->raw.nr_pages), bytes = 0;
+	struct typed_region *r;
 
-	return (u64)READ_ONCE(arena->raw.nr_pages) << PAGE_SHIFT;
+	guard(mutex)(&arena->lock);
+	list_for_each_entry(r, &arena->typed_arenas, node) {
+		pages += READ_ONCE(r->base.nr_pages);
+		bytes += r->fixed_mem;
+	}
+	return (pages << PAGE_SHIFT) + bytes;
 }
 
 struct vma_list {
-- 
2.53.1-Meta

