Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527231;
	b=5HLPQmc28UiKM0ac6jmWKe//IydnCmtNgoX9aNPjCHbXMFkxmG5h97VU2cGSSzWGADAw
	 2fJtS3NZodoaBX6LPG2Vq/WsZFVAC8qX30Hk2L9YT1uJxoo9fsPU1/HkSpn4q1mlWTXwX
	 K1wMhAJImL0ll9TxknU53X85o/hmJtbrN5btaaIbGma5mU9AdI8PZrWwZ558ymZjf03yT
	 RjRprcYsmdS1nS0IQCJBl9ZRbl0euPmWGEDKPZKrpaA50IkuprijUSEeuatYbyDEhyJcv
	 Nx5AW0DszHtAwkIWzowXjFZymsRB+t2hXIiI9AO9+Wpu6g9hK64HT2iK/9FGyT/FRgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ddfdHnVZPDqAPQGdmYSIe4wSBC+3tOXdkSh09R3FoAA=;
	b=Rbwts7isLYb9lxqr8yyorZfV/VnmR+mbbtUAa4KLOpdYUo27MqLAJMKNqcjju5QSBJju
	 x297/GvnDIc8yFF3GcDRBLbczk7caKdK4Y0mOPwdCEJVlV9YKbyK0rF2yE1IbHoOKUFsQ
	 IqmHaIhLgT1yvPM03sopatD2ie/0DBXa20ABxyg6JnDG6DKvhVHQFDVnAkT2O9KvSr6Og
	 blZboLKp231pFSYRTHshQdrMHTXyfyMYMhhxDmwXACDmK0+llDTBZ1BfHmmpPVxnU222h
	 W0nay2pWnc2XcYfyy8dwUyXswodOM51fEHJG0L6fbcJjNZ1D08U0Km6QPcKos2Wa+Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdhy3DVa;
	arc=none smtp.remote-ip=209.85.222.196
Received: from mail-qk1-f196.google.com (mail-qk1-f196.google.com [209.85.222.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79202606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79202606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdhy3DVa
Received: by mail-qk1-f196.google.com with SMTP id af79cd13be357-94c3441515fso109085885a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527230; x=1798132030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddfdHnVZPDqAPQGdmYSIe4wSBC+3tOXdkSh09R3FoAA=;
        b=cdhy3DVarnOTvKQm1NZnSeZSyHOtmTGNIFHZnkghtfAVzx1CI9F02WmJXyC4xuh4ym
         fduMshD1SQ72f92+fwBOq5WXqUoCapU6/wRKX6UlsOWtetKMPo2JETxgVKW/doLk/Gai
         6bXy1WfACEXtb/1PgGsYT+YvIaIAmCHV3vA9+JK96Fe5SXyb5wHeV2dpvZJcyp7apClM
         hZM7R68GkbX/lTlBxx56wzhLHK/iQFKjpLgp1ACAzd1o5U9ooympVxorRv4LNfpJi776
         d8FGoZ3Y8U2qb43AobynDgk7z2Xv42fb8xaxhWkKNiNDEnbvmXA3hRYWIwQW2+ubVVDh
         qaOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527230; x=1798132030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddfdHnVZPDqAPQGdmYSIe4wSBC+3tOXdkSh09R3FoAA=;
        b=j3Z3s4LKNpttKHmNR8TQ8XeHpxn/W5VE7qUGGqC1rYZ8DhkmKESdsMRzgSysnbsVh1
         6cXuH1G7OxoIN+qYUnerdcT3scvvcULGY5KQsykWbRmTbHZ3oOnIyaCqALoimaG9FWcu
         1xKyfAQjndLNOCdywUJJg4rZOHjoZsTjlcfAx1/mnT4jKzsajfAmdfVTIv4jo778dYOV
         YJgFsxUvnGNRBe0DvUlDxBBPT4B4BwWQnkfj2FBd1Z3GxfAvkHpITCLK83ZdIs2fevRQ
         buI7JtbzOg9QbxCRCe/G+9YGg+gEDyE3btPiWceMQEUO3b5YLUHH2//CTasFGTduWzzq
         3zlw==
X-Gm-Message-State: AB4q+uFvzUXSV7VVll9jmLeA47fU4xb4P2mUaKcd2G0IhsiUhJmrZMv/
	2ihLkB4+/o084AaMzadyvKB/qesDW3g7btrx9fTSWIzt2GTTOBIPGySxqzrH0fFk9hE=
X-Gm-Gg: AZFdTZeAICYdVwuP1aNPdvuqM8ufB12iHBMi3XpyFLxc5I9pWs4RYiAewE46i3Xt3U3
	xcld9m41qZSGi7pTar83gYAwdb316RyggEjt9dLVX680iTsPlNPVWLmNhdibZu/oYolLtcipnlK
	uclEuxtadQWTapr0AxHnOrtJlfX8aUVvAHmGNhnGifyjjUt1Yt1g94MWrzcUBVBXnsxebBX2o0G
	X3vcC0OkeRNzBnO+elbbs8b5QBPpphdEcNEnZ61n2U0fWN6ES0DhiNVwYxudH+CRgnjlB4Z5uxj
	kQYmBMXWneTuH0pF77PPu03JlZxeLa7HeEjQTqBDB5Bp9FNWq0n6svdZc2Xt4klZ4pFCsc+9jC9
	hpQt8BdbY2hev7iF1JYbFP5Q8zd591+EJ2UrVgdfT4ZWzQ7IMz4gXg3Zxb07F+6ASny82tvYABr
	j89taAv/wi13khl2BD7lp0LYz7IWznXVuz36gK4MIfI/E7gVr3ktAazKOy6bFisKnJI7Yg60J/J
	XfPSpdGh3LAZoWf95+RI+PtZjL41oKVVdRmnpvOwe5o4sWZxZQnmR04AlwvkACZZZJeJZ3sfU12
	glQAXblT4hC7yX3J/CPFlyqNGD30XGyoiWYddkBZodN23iyuyHqWQYabmOe345KwizX6MxIEGGV
	0dUmmIci3fKVijaw00OXxwj8V4XDRnHZ8a8jj5YBfKJrxYsdXF3GwrVsNPQ==
X-Received: by 2002:a05:620a:9345:b0:94f:9bbd:3f7 with SMTP id af79cd13be357-94f9bccc82emr179066585a.42.1797527230406;
        Thu, 17 Dec 2026 09:07:10 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4e::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb7718fsm457261285a.29.2026.12.17.09.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:10 -0800 (PST)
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
Subject: [PATCH bpf-next v1 15/36] bpf: Factor out the PTE walks that map and unmap arena pages
Date: Thu, 17 Dec 2026 18:06:17 +0100
Message-ID: <f4ff5488e5e44b924ea92c5eac68d0fb6e7aa5c5.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4229; h=from:subject:message-id; bh=NtMbUW8nGE1/LcRfaFHM4ujImMh8NOXpcAicXfwUs6Y=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTE3Rpm1JavKBNxPWVxRELT4zbWrv17ftXZIhN2cF7wub sKmlo5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABNxfMbI0CArN++K7P2rS7fU7GTYE3 BaZ9c7pSl6N3nvXu0XjeUIvMHIsCKx4P83ju0m79bOD2QQc9sh75Dfv+dLoJHU/I1LlX5f5gEA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

arena_vm_fault() and arena_alloc_pages() map pages with
apply_range_set_cb() and then flush the vmap cache for what they mapped.
arena_free_range() clears PTEs with apply_range_clear_cb(). Wrap the
walks in arena_install_pages() and arena_remove_pages(), which take the
arena_base to work on, so that other kernel ranges can use them. When
nothing was mapped, the flush is skipped; otherwise no functional
change.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/arena.c | 35 +++++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index 93bbb2faf3ab..dbf3d79720a0 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -386,6 +386,26 @@ static int apply_range_set_scratch_cb(pte_t *pte, unsigned long addr, void *data
 	return 0;
 }
 
+static int arena_install_pages(struct apply_range_data *data, unsigned long start, u32 nr)
+{
+	int err;
+
+	err = apply_to_page_range(&init_mm, start, (unsigned long)nr << PAGE_SHIFT,
+				  apply_range_set_cb, data);
+	if (data->i)
+		flush_vmap_cache(start, (unsigned long)data->i << PAGE_SHIFT);
+	return err;
+}
+
+static void arena_remove_pages(struct arena_base *base, unsigned long addr, u32 nr,
+			       struct llist_head *pages)
+{
+	struct clear_range_data data = { .base = base, .free_pages = pages };
+
+	apply_to_existing_page_range(&init_mm, addr, (unsigned long)nr << PAGE_SHIFT,
+				     apply_range_clear_cb, &data);
+}
+
 static int populate_pgtable_except_pte(struct arena_base *base)
 {
 	return apply_to_page_range(&init_mm, base->start, base->end - base->start,
@@ -704,14 +724,13 @@ static vm_fault_t arena_vm_fault(struct vm_fault *vmf)
 	data.pages = &pages;
 	data.i = 0;
 
-	ret = apply_to_page_range(&init_mm, kaddr, PAGE_SIZE, apply_range_set_cb, &data);
+	ret = arena_install_pages(&data, kaddr, 1);
 	if (ret) {
 		llist_del_first(&pages);
 		range_tree_set(&arena->raw.rt, vmf->pgoff, 1);
 		fault_ret = VM_FAULT_SIGBUS;
 		goto out_err_locked_memcg;
 	}
-	flush_vmap_cache(kaddr, PAGE_SIZE);
 	bpf_map_memcg_exit(old_memcg, new_memcg);
 	/* new_page was consumed */
 	page = new_page;
@@ -957,13 +976,11 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 	 * kern_vm_start + uaddr32 + page_cnt * PAGE_SIZE - 1 can overflow
 	 * lower 32-bit and it's ok.
 	 */
-	ret = apply_to_page_range(&init_mm, kern_vm_start + uaddr32,
-				  page_cnt << PAGE_SHIFT, apply_range_set_cb, &data);
+	ret = arena_install_pages(&data, kern_vm_start + uaddr32, page_cnt);
 	mapped = data.i;
 	if (ret)
 		goto out_unmap;
 
-	flush_vmap_cache(kern_vm_start + uaddr32, mapped << PAGE_SHIFT);
 	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 	if (data.flush)
 		flush_tlb_kernel_range(kern_vm_start + uaddr32,
@@ -974,7 +991,6 @@ static long arena_alloc_pages(struct bpf_arena *arena, long uaddr, long page_cnt
 
 out_unmap:
 	/* Error handling: Undo partial mappings, unmap the scratch page. */
-	flush_vmap_cache(kern_vm_start + uaddr32, mapped << PAGE_SHIFT);
 	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
 	arena_free_pages(arena, uaddr32, page_cnt, sleepable);
 
@@ -1060,7 +1076,6 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 	u64 full_uaddr = clear_lo32(arena->user_vm_start) + uaddr;
 	long kaddr = bpf_arena_get_kern_vm_start(arena) + uaddr;
 	long pgoff = compute_pgoff(arena, uaddr);
-	struct clear_range_data cdata;
 	struct llist_node *pos, *t;
 	LLIST_HEAD(free_pages);
 	unsigned long flags;
@@ -1083,11 +1098,7 @@ static int arena_free_range(struct bpf_arena *arena, long uaddr, long page_cnt)
 		return 0;
 	}
 
-	cdata.base = &arena->raw;
-	cdata.free_pages = &free_pages;
-	/* clear ptes and collect struct pages */
-	apply_to_existing_page_range(&init_mm, kaddr, page_cnt << PAGE_SHIFT,
-				     apply_range_clear_cb, &cdata);
+	arena_remove_pages(&arena->raw, kaddr, page_cnt, &free_pages);
 
 	/* drop the lock to do the tlb flush and zap pages */
 	raw_res_spin_unlock_irqrestore(&arena->raw.spinlock, flags);
-- 
2.53.1-Meta

