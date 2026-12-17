Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527240;
	b=4ti/3B8m+YqBMGdOQUsFw8Znu/zUuU2bidQBMp1jAHpFXL86yT8raB5D4FEvDKuSFpqT
	 UWJ53kREzazhSyEypfrfCWx97WsKfK/1gCSTrV2cOPQizCSMddB1FmfU6A/uRwXGzhqjJ
	 3zIeQJninVdQjJoJrSy0cP6YAd09F1f99fVykrYF2/JBBfAD5fN0Ow9g2zG/ymX0o6vcA
	 Q/u613D3cxkgiaAHrcTbOzi7hdEvqc7KdyLvq5OKjp7eyWEuovH8veZV0YhujXLU1HgLm
	 UGM3GCWuwXOcfIs4zoddcv8vyBy1KCZJ8kwGDiVa88XFm4Nhm5yJyGECEL+tE+Lz3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ve4nPWFK8QCSfIFWha3Xy3xRoKl5QXqdj2SnD7ssB94=;
	b=hIrsYqS0LUE8VF8QTcT2eLvKY57UoDSlmL4J5ZmJncH/U2Q8OdwxTA/qh1uN1X0Umsm0
	 ewDXzYoWrDvPDzciklhOIumfnJb6DvmL+u/nIxJqJ7GoF/mpzm4vZALdwZ3snj6cDQrUC
	 UYLQOxlNioY+2fMBeIRjnQiiY0ZbH7u1r3RT2q8ljV46SUkoBlMd7nj33/MFhAfM3+09a
	 CdvyGgpQiY64T5AyuHxaBM0a+zCC/etsPhRic0BtBJC2jLSisEb4LYw+YY7EAdG4b9gzc
	 VtNzfS58BoYdKbK1fT7B5Qnws4m8cn1fXOZ3DHOV5cG/zLI4CBQyKsYj5lAakd6kkNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+69IqYx;
	arc=none smtp.remote-ip=74.125.230.202
Received: from mail-qk2-f10.google.com (mail-qk2-f10.google.com [74.125.230.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A69A606A68A
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A69A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+69IqYx
Received: by mail-qk2-f10.google.com with SMTP id af79cd13be357-94cb36332c0so102177885a.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527239; x=1798132039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ve4nPWFK8QCSfIFWha3Xy3xRoKl5QXqdj2SnD7ssB94=;
        b=L+69IqYxYVOsbEMdwv2QPsP392BsNPYedj+oT+J/WzpVqLkCdkw9XEt6emTbMcR6LX
         8ULOaGvFVYu+hiiJN8651HUAvqbMaLerQNRP+Db1TMLDgjXD4lpzHN8FuE4XJM9N/Mg0
         C6D3gj5PYbuao4P5QggIDfyP8ojHlnsOtMrPPqArRuGoaeS/m/T0QQAF/Fu6+aZlltjd
         pYmfumMcj1q0MstJhmgWdMEA6HvbPAKwkiAXdlK1lCdtdaO7osyi+UcCFglNJ3IdBwto
         ph2aPh8e4by2H/l1hLGKijBb91flSmViYetc2u32yAj77zkF28o9JakVQXvxhwZsEl+O
         h1JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527239; x=1798132039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ve4nPWFK8QCSfIFWha3Xy3xRoKl5QXqdj2SnD7ssB94=;
        b=dgESRf7cjg3cefI5mG8VV2HENgwH/LDlLiTpb5CM9ya6hUBs+krDgY3c6gra6dfucL
         lY/2zV9Zgvm1/dOmtY6MNv2gTHFu2wpAEIHF964wFMERjrJoxxJudmNEMfNnySTuJGxD
         vHg870St+WYHwE5MRe8o/yRnMNEt+/z7HmAyERMhtqVo2fVnR+oOKAtCP7rx0U4QWCIY
         PGJ+VXCik3Islvj6kFwMJVjheEifznQgR9E4M1CKeszpONKDZCzBn2+yuClzdU/6bE1O
         Cb8A97jj90KI9LdFvUE/x/MwXjwp0tqLsOnhXE3+E8UjBPgz/tqKVZNjxPDx+HKP8Vjw
         bjkg==
X-Gm-Message-State: AB4q+uE5WQQgUkPPdQmbz1+fmxTcMdAy7qru7AivqIieon1SO5BDZjtL
	xfWdm/M0Vbum1FDBAMBJWdneZEtTSyeRcfjUvzDGjbTyVKjydMC4MrFqaNSSMmRzBpo=
X-Gm-Gg: AZFdTZdXe00gVBGj0HbB0m3spkAM4JOEVQRw6O+MRlRtanXFtfVsqIfwozLyArzwf6C
	SA1iszMCQRl2reHVR7/sK4nNw7dO7w3C6xQxApCLb3uUhe3rEemeeDJFgpKLEdMqGT4I8kbphLJ
	mgPoqOM6bUlcjhSYn/U651Fmjt9v/EPhLJjNLzm9USNCSuuQFv1sF/tSkoRp9KBNo/mfwO7jJfz
	ly/sRLrk83weOGK+kWlmegqRqf1KTX704qrGDlvsGD3mQlxqgPmn1eYbHi2y+2uiLydMr0Fr6AQ
	N8R6IXYuNWpyVx4NQSVkkt1tzQe6/HCGGbqCLoXHrpuIoak8pmkp4bBOl0H+B4oR4WyNS7H5C9P
	mAqewVqRRj3ZsAKrR6C2g6ZbFymDY+Ox1mOkPCPV6fLCMStp70dlKEnTHQUhanPl6llQjuvOxtJ
	BP7PEE/tV78j15zOFuIGeVSwFI0OYj1eU8pGg6f6IS6G6l0mVmD6+DUAO0eV7N04pHyXgycQGtE
	9NL+6JOLAzHt3btsp2EQZQ3MgOIQKRNAJxnd8T5bNIa/APhqMYFp7f/Al7lJjGPYiLyeHzluzsC
	cQAd8/w2XkobOZNxTQk8ClgTJNunlYugCojGXWzVsfXkbZtMsF97BWd0PYSwYyqNTKnux7pM9Bw
	pbOG6j1ccfwc06/3FfhDtw12sRaF5fuE2foZYTCmkKUQJSDEIZboV+eSutg==
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr437550985a.75.1797527239026;
        Thu, 17 Dec 2026 09:07:19 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4b::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f985sm462335285a.22.2026.12.17.09.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:18 -0800 (PST)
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
Subject: [PATCH bpf-next v1 20/36] bpf: Free a typed arena that only failed loads have used
Date: Thu, 17 Dec 2026 18:06:22 +0100
Message-ID: <bebff9edee9e073597fbca4bf1f743e0b5682e8c.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5442; h=from:subject:message-id; bh=tL+JUB9ssSXM01SqHxIypJ8Nx3gEkIuFPtnNYMmW9FA=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTO1DrMik3zbyj+0MMq5+Nz94L6qm9GJXtMn8C3H9Yq9L nEM7SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMJG4LQz/q1gnvX77Mc1TTvpAa/A53n NaJ5f26sg6nN0daj7v7CORYEaGR/Mf9vFzzjgr5vjGN2o2+7xlQjvP+B17ZPRtFt+vdOdTXAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Typed arenas are registered for a program load, and the load can still
fail. A typed arena that no loaded program uses should not stay with
the map until the map is freed.

Count the loads that use a typed arena, and add bpf_typed_arena_put()
for the end of a load. The first load that succeeds hands its reference
to the map and marks the typed arena as kept by the map, which then
keeps it until the map is freed. When the last reference to a typed
arena that the map does not keep goes away, remove it from fault lookup,
wait for RCU readers and destroy it.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf.h |  6 ++++++
 kernel/bpf/arena.c  | 42 ++++++++++++++++++++++++++++++++++++------
 2 files changed, 42 insertions(+), 6 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index edf6b9e9a46b..1cdea18cd4fa 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -807,6 +807,7 @@ int bpf_dynptr_from_file_sleepable(struct file *file, u32 flags,
 #if defined(CONFIG_MMU) && defined(CONFIG_64BIT)
 struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, struct btf *btf, u32 btf_id,
 					    const struct btf_record *record);
+void bpf_typed_arena_put(struct bpf_map *map, struct bpf_typed_arena *ta, bool success);
 void *bpf_arena_alloc_pages_non_sleepable(void *p__map, void *addr__ign, u32 page_cnt, int node_id,
 					  u64 flags);
 void bpf_arena_free_pages_non_sleepable(void *p__map, void *ptr__ign, u32 page_cnt);
@@ -820,6 +821,11 @@ static inline struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, s
 	return ERR_PTR(-EOPNOTSUPP);
 }
 
+static inline void bpf_typed_arena_put(struct bpf_map *map, struct bpf_typed_arena *ta,
+				       bool success)
+{
+}
+
 static inline void *bpf_arena_alloc_pages_non_sleepable(void *p__map, void *addr__ign, u32 page_cnt,
 							int node_id, u64 flags)
 {
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index d22fcc431ce2..c4a8f5a74d59 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -302,6 +302,9 @@ struct typed_region {
 	struct arena_base base;
 	struct bpf_typed_arena ta;	/* what the verifier and the JITs use */
 	struct list_head node;		/* in bpf_arena.typed_arenas */
+	/* Protected by arena->lock, see bpf_typed_arena_get(). */
+	refcount_t loads;
+	bool kept;			/* kept by the map until the map is freed */
 };
 
 static unsigned long typed_nr_chunks(const struct typed_region *r)
@@ -604,28 +607,35 @@ static int typed_init(struct typed_region *r, u32 size)
 	return populate_pgtable_except_pte(base);
 }
 
-/* The typed arena of (@btf, @btf_id), or NULL */
+/* The typed arena of (@btf, @btf_id), with a reference for the caller, or NULL */
 static struct typed_region *typed_find(struct bpf_arena *arena, struct btf *btf, u32 btf_id)
 {
 	struct typed_region *r;
 
 	lockdep_assert_held(&arena->lock);
 	list_for_each_entry(r, &arena->typed_arenas, node) {
-		if (r->ta.btf == btf && r->ta.btf_id == btf_id)
+		if (r->ta.btf == btf && r->ta.btf_id == btf_id) {
+			refcount_inc(&r->loads);
 			return r;
+		}
 	}
 	return NULL;
 }
 
 /*
  * The verifier calls bpf_typed_arena_get() for each struct with special fields
- * that a program uses. A typed arena is looked up by BTF object and type ID, so
- * programs loaded with the same BTF object share it. It holds a reference to
- * the BTF.
+ * that a program uses, and bpf_typed_arena_put() for each of them when the load
+ * ends. A typed arena is looked up by BTF object and type ID, so programs
+ * loaded with the same BTF object share it. It holds a reference to the BTF.
+ *
+ * Each load holds a reference until it ends. The first load that succeeds
+ * hands its reference to the map and sets r->kept, and the typed arena then
+ * lives until the map is freed. A typed arena that only failed loads have used
+ * is destroyed when the last of them ends.
  *
  * arena_map_mmap() and arena_vm_close() take arena->lock under mmap_lock, so
  * a typed arena is created and destroyed without arena->lock, which only
- * covers the list.
+ * covers the list and the references.
  */
 struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, struct btf *btf, u32 btf_id,
 					    const struct btf_record *record)
@@ -655,6 +665,7 @@ struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, struct btf *btf
 		r->ta.btf = btf;
 		r->ta.btf_id = btf_id;
 		r->ta.record = btf_record_dup(record);
+		refcount_set(&r->loads, 1);
 		err = PTR_ERR_OR_ZERO(r->ta.record) ?: typed_init(r, t->size);
 	}
 	bpf_map_memcg_exit(old_memcg, new_memcg);
@@ -678,6 +689,25 @@ struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, struct btf *btf
 	return &found->ta;
 }
 
+void bpf_typed_arena_put(struct bpf_map *map, struct bpf_typed_arena *ta, bool success)
+{
+	struct typed_region *r = container_of(ta, struct typed_region, ta);
+	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
+
+	scoped_guard(mutex, &arena->lock) {
+		if (success && !r->kept) {
+			r->kept = true;
+			return;
+		}
+		if (!refcount_dec_and_test(&r->loads))
+			return;
+		list_del(&r->node);
+	}
+	arena_unpublish(&r->base);
+	synchronize_rcu();
+	typed_destroy(r);
+}
+
 static void typed_arenas_free(struct bpf_arena *arena)
 {
 	struct typed_region *r, *tmp;
-- 
2.53.1-Meta

