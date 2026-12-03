Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269243;
	b=AF62iZziPOUnWroo82XYcLvO26vVUlQ40e5UqqKPb/1epg+WQUuNzL7OxCIl42JDjj2F
	 rWAuh4b2Q76ZNREZ+W8ZZwI1/xwi99WId3BGVfTibJ0xcuNAbNH4iLyoBvDH2uR5NRxr5
	 A9VAENH/rCu7MBx7Lnz+X0YGJOTGa81mPPT5N/gNTBIoWN77hW9xUORszSNSTNSD5PN5O
	 GMd9nQ/QoQ5yGDOVz8AnIa3KQeez2rP1rUlwILn563Wosznq5m4/eCKDMBWCAzqfanKlR
	 5tzDxCSCsnVJKz+v1qganulB+de+utwLKcyWU3XXPbi8bLowpv4IRj9I4BWt4gdXHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=jquPJ/w8RfUDB0myR6zUJoSTqPAosGY2BIKv0JnDbe0=;
	b=A6Iue3Jia8Fjd5lMFNbLt6xgTwm2SK3Pj8+jWxMDBkPo+jCIO8PDX5wqs/yYTpf+w/VQ
	 cz0Wfhc2m3x9wEMX2L1OaY2lhT7jWEyG1IBpCO35z/Ao384kMYkWRw3jTLKp17+gjRJ7e
	 0zQJytGI5Km8yik4OvfrK4dLaUENRpEbYIrU6eGXYhK2dn7iKIm7EnYQssaAKRR2k2ZHq
	 pTVqdwhmwM6f4r/tuIDhffnJbNB3USrI6cbMqeABrsFmd/OG5JoUf72C2btgclzMsXQFq
	 rVyfqwZk5zpRT6KDOB/QglnSJ2D69oIMmqPTu5Bnb/HMUpahsoCe4D3oect0zmhz2rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOzUe6pj;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2431606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 03:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2431606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOzUe6pj
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso8269058a12.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 19:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269242; x=1796874042; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jquPJ/w8RfUDB0myR6zUJoSTqPAosGY2BIKv0JnDbe0=;
        b=YOzUe6pjdHYWGb4hRvpqcKrW9BGSHFRhctpj38iEFhsbpHjNixXjE4vhzi0wOHVy9c
         qgVry78v5LqWL2GXkOVlKTmM1j6+9HXeRLlK6xui+37cNzk+8xCFEbzHz99Uale+2AgF
         ds3BWlQVyRquwCKerNf2+3s5l5BCKA2eBXfopD6A3hLm6L2bgOMiwiKi7r9YGkZa6e47
         mvvna/kDoLBRkTcK3/JQI44lTxPFSOjbK6SM7AzKZ570oIuJtfQUAvPdCU24FoH/sH04
         RsN2hAls5QrN8vUheGcYq0QidoZMbIVVyFig2F5100rQEefYzAKoujLMxXN5/GhX4c9S
         XQpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269242; x=1796874042;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jquPJ/w8RfUDB0myR6zUJoSTqPAosGY2BIKv0JnDbe0=;
        b=0CZVYLVpGN+/Sb9ctncK2I9a0GP+LjXZV6nm+MZ+D6bkQMnFhEkkp1iygquP/8r5pc
         WskDwWd7KR2YSUA6WAKhIaE9GHQYe36g+vwLEn3sFht2HrD3dK/O6xgjOex5lpgFeN4R
         31IJrRUL8qLVsleApN4IdftPUM5VEAVG0hcety/WhVMRwMuew5gvCw6ytspQeKHCp46e
         BDssOb9YS0ApNVntQVFshf8L8QWgAud0Upj5p54WOC8hq5NyeQ4yBdMfqun01z0StGzk
         oUMje+UfTDJ7GsQbgtE0r0bOyRdNyaQsqj4C8f1iwWMeDQcWoSP9/MgBGa/aN7TFp+4a
         +Vuw==
X-Forwarded-Encrypted: i=1; AL+hErEVelyJUN/krN4ci+aCK68GYYZ12RawDSey9UeZGFjzuWtrRZX/6v5un85idjm48X2O2rQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QjfuewfAw1p2Bx0gCAwWDFDuQZRzUhyxh+hMuvL3RX1/ijp1n
	l7YHRypJbGztRrJj9gH4KEfoJvL3FnwH15EocUKc9LjO2NkXZVRPwLgY
X-Gm-Gg: AZFdTZceVNhhL+HQoDS9PUFDnjnFo/VRaFW3tAbAGhPyOW3BB7M5w35ehJj9rPgxSeI
	cNQ5diA3JTrj9xW+SgQYqoA/zMtXEKocPcbq3GuzL00d7Qe5cHZz9dymEkhrPIKypwf9lz0Jn/V
	PIH8kSW5tgmNgO+T6x1JGkHRdO+nGEch+cs3F2ECcUwBGQV69Hh1t+ii5nY1v4O9TYdY+4Sb5bX
	SgMXDhoWml/o1j35GkRQlInXMMZek4Aibh79o11mUZgUrpgmqundQRiYLpy5dqYDHRVFotrvjnT
	BnxozbsrXQqVlBS3Hfh9hqN4tD8mcpogGBbWBr0UBu9JniMvpqZUfOgHBbyoEvYQsjSkkH9QU6+
	riciH3dM/04ENKq9GqRrebwDoImuPJGS5nPPxvHT8A3bg1hEFu0ywHcMthQ54SYLK/DAy8ftRjV
	xyiegWUCrVtYga79zKg4AjwDshvq86S8rEPbKWn9o5A30qGtjsfGaXcTrjia0btd4tn0u5H7C1R
	oBzkV49RU4BByOapkfSZLZvFouVJfkbKTrjjnF0pOx+bz1/ydbENjAEDFQJtlwlRC3QgyVzP6z7
	j2OyMF+2j0mGTFAFCcQTIXVso5vvST4Ld1V/ZoOEkkOnQbbClx2Sc5JS4qnDUI9+Z5rcx6sbMz4
	wHQPlV/Pm5jIH9/IYXEyFbSx88UJOwO8CtA==
X-Received: by 2002:a17:90b:17cb:b0:3b1:3598:f881 with SMTP id 98e67ed59e1d1-3b41cb20b9amr44375467a91.53.1796269241565;
        Wed, 02 Dec 2026 19:40:41 -0800 (PST)
Received: from localhost ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d02ba46sm22199456a12.21.2026.12.02.19.40.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:40:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 03:40:40 +0000
Message-Id: <DNASAX68PUUX.3L29FR0XD30E4@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "John Fastabend"
 <john.fastabend@gmail.com>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>
Subject: Re: [PATCH bpf-next 3/3] bpf: Move branch predictor flush out of
 pack_mutex
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
In-Reply-To: <26a5c907d23cecb956f46f4bb07d229e85e6b907.1796223449.git.xukuohai@huawei.com>
References: <cover.1796223449.git.xukuohai@huawei.com> <26a5c907d23cecb956f46f4bb07d229e85e6b907.1796223449.git.xukuohai@huawei.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 07:13 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
> With the flush moved out, packs can become dirty while it runs unlocked.
> A flush therefore cannot blindly clear dirty flags. Instead, track a
> global dirty and flush generation pair:

> -		if (!pack->arch_flush_needed) {
> +		if (!bpf_prog_pack_is_dirty(pack)) {
>  			/* Clean the stale dirty_map if the pack is clean */
>  			bitmap_zero(pack->dirty_map, BPF_PROG_CHUNK_COUNT);

This is quite heavy and it takes back what patch 2 gains.
One free during the flush keeps the whole dirty_map of the pack.
Say pack_flush_seq is 4:

  cBPF alloc                     free in the same pack
  count = pack->dirty_seq = 5
  seq = pack_dirty_seq = 5
  IBPB on all CPUs               is_dirty: 5 > 4, no bitmap_zero()
                                 pack->dirty_seq = 6
  pack_flush_seq = 5
                                 is_dirty: 6 > 5, no bitmap_zero()
                                 pack->dirty_seq = 7
  next alloc, no clean area
  count = 7, IBPB again

The wait for IPIs is preemptible, so the window can be long.

can we set dirty bits in alloc and clear them before IBPB ?
cBPF allocs hold pack_flush_mutex, so they see clean bits only after IBPB.
Frees and eBPF allocs don't wait for it.
No need for generations, barriers, bpf_pack_find_area(), fallback_pack.
A small cBPF alloc has to wait for a flush in flight though.
eBPF is back to first fit, as before commit b72e29e0f7ee.

Against bpf-next, in place of patches 2 and 3. core.c builds, not booted:

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 3653a2e..27cf96c 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1186,7 +1186,8 @@ int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
 struct bpf_prog_pack {
 	struct list_head list;
 	void *ptr;
-	bool arch_flush_needed;
+	/* chunks that were in use since the last predictor flush */
+	unsigned long *dirty_map;
 	unsigned long bitmap[];
 };
 
@@ -1209,6 +1210,12 @@ DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
 static DEFINE_MUTEX(pack_mutex);
 static LIST_HEAD(pack_list);
 
+/*
+ * Held by the readers of dirty_map. The map is cleaned before the flush,
+ * so they have to wait until the flush is done. Nests outside of pack_mutex.
+ */
+static DEFINE_MUTEX(pack_flush_mutex);
+
 /* PMD_SIZE is not available in some special config, e.g. ARCH=arm with
  * CONFIG_MMU=n. Use PAGE_SIZE in these cases.
  */
@@ -1235,16 +1242,16 @@ static struct bpf_prog_pack *alloc_new_pack(bpf_jit_fill_hole_t bpf_fill_ill_ins
 	struct bpf_prog_pack *pack;
 	int err;
 
-	pack = kzalloc_flex(*pack, bitmap, BITS_TO_LONGS(BPF_PROG_CHUNK_COUNT));
+	pack = kzalloc_flex(*pack, bitmap, 2 * BITS_TO_LONGS(BPF_PROG_CHUNK_COUNT));
 	if (!pack)
 		return NULL;
+	pack->dirty_map = pack->bitmap + BITS_TO_LONGS(BPF_PROG_CHUNK_COUNT);
 	pack->ptr = bpf_jit_alloc_exec(BPF_PROG_PACK_SIZE);
 	if (!pack->ptr)
 		goto out;
 	bitmap_zero(pack->bitmap, BPF_PROG_PACK_SIZE / BPF_PROG_CHUNK_SIZE);
+	bitmap_fill(pack->dirty_map, BPF_PROG_CHUNK_COUNT);
 
-	if (static_branch_unlikely(&bpf_pred_flush_enabled))
-		pack->arch_flush_needed = true;
 	if (!bpf_jit_mem_is_rox()) {
 		bpf_fill_ill_insns(pack->ptr, BPF_PROG_PACK_SIZE);
 		set_vm_flush_reset_perms(pack->ptr);
@@ -1264,11 +1271,16 @@ out:
 
 void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool was_classic)
 {
+	/* Flush only for cBPF as it may contain a crafted gadget */
+	bool need_clean = was_classic && static_branch_unlikely(&bpf_pred_flush_enabled);
 	unsigned int nbits = BPF_PROG_SIZE_TO_NBITS(size);
-	struct bpf_prog_pack *pack, *fallback_pack = NULL;
-	unsigned long pos, fallback_pos = 0;
+	struct bpf_prog_pack *pack, *p;
+	bool flush = false;
+	unsigned long pos;
 	void *ptr = NULL;
 
+	if (need_clean)
+		mutex_lock(&pack_flush_mutex);
 	mutex_lock(&pack_mutex);
 	if (size > BPF_PROG_PACK_SIZE) {
 		/*
@@ -1277,7 +1289,7 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		 * safe because cBPF programs (the unprivileged attack surface)
 		 * are bounded well below a pack size.
 		 */
-		if (was_classic && static_branch_unlikely(&bpf_pred_flush_enabled))
+		if (need_clean)
 			pr_warn_once("BPF: Predictors not flushed for allocations greater than BPF_PROG_PACK_SIZE\n");
 		size = round_up(size, PAGE_SIZE);
 		ptr = bpf_jit_alloc_exec(size);
@@ -1295,32 +1307,20 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		}
 		goto out;
 	}
+	if (need_clean) {
+		list_for_each_entry(pack, &pack_list, list) {
+			pos = bitmap_find_next_zero_area(pack->dirty_map, BPF_PROG_CHUNK_COUNT,
+							 0, nbits, 0);
+			if (pos < BPF_PROG_CHUNK_COUNT)
+				goto found_clean_area;
+		}
+	}
+
 	list_for_each_entry(pack, &pack_list, list) {
 		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
 						 nbits, 0);
-		if (pos >= BPF_PROG_CHUNK_COUNT)
-			continue;
-		/* Flush not enabled, use any pack */
-		if (!static_branch_unlikely(&bpf_pred_flush_enabled))
+		if (pos < BPF_PROG_CHUNK_COUNT)
 			goto found_free_area;
-		/*
-		 * cBPF reuse of a dirty pack triggers a flush, so prefer a
-		 * clean pack for cBPF. eBPF never flushes, so steer it to a
-		 * dirty pack and keep clean packs free for cBPF.
-		 */
-		if (was_classic ^ pack->arch_flush_needed)
-			goto found_free_area;
-		if (!fallback_pack) {
-			fallback_pack = pack;
-			fallback_pos = pos;
-		}
-	}
-
-	/* No preferred pack found */
-	if (fallback_pack) {
-		pack = fallback_pack;
-		pos = fallback_pos;
-		goto found_free_area;
 	}
 
 	pack = alloc_new_pack(bpf_fill_ill_insns);
@@ -1330,21 +1330,23 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	pos = 0;
 
 found_free_area:
-	/* Flush only for cBPF as it may contain a crafted gadget */
-	if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
-	    pack->arch_flush_needed &&
-	    was_classic) {
-		struct bpf_prog_pack *p;
-
-		static_call_cond(bpf_arch_pred_flush)();
+	if (need_clean) {
+		/* The flush below covers all chunks that are free now */
 		list_for_each_entry(p, &pack_list, list)
-			p->arch_flush_needed = false;
+			bitmap_copy(p->dirty_map, p->bitmap, BPF_PROG_CHUNK_COUNT);
+		flush = true;
 	}
+found_clean_area:
+	bitmap_set(pack->dirty_map, pos, nbits);
 	bitmap_set(pack->bitmap, pos, nbits);
 	ptr = (void *)(pack->ptr) + (pos << BPF_PROG_CHUNK_SHIFT);
 
 out:
 	mutex_unlock(&pack_mutex);
+	if (flush)
+		static_call_cond(bpf_arch_pred_flush)();
+	if (need_clean)
+		mutex_unlock(&pack_flush_mutex);
 	return ptr;
 }
 
@@ -1378,8 +1380,6 @@ void bpf_prog_pack_free(void *ptr, u32 size)
 
 	bitmap_clear(pack->bitmap, pos, nbits);
 
-	if (static_branch_unlikely(&bpf_pred_flush_enabled))
-		pack->arch_flush_needed = true;
 	if (bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
 				       BPF_PROG_CHUNK_COUNT, 0) == 0) {
 		list_del(&pack->list);

pw-bot: cr
