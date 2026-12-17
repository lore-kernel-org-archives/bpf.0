Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527261;
	b=u1lJOVMbsXLX6gKk16f5k8zod3s9YQvrkJVEdzs9PIYuOZyihwqUfel5Ycx6DAm/3MC0
	 boiHeYjMqmz1TKj5qzEys6HS25mJofqxQCpPXJeRnJXf4zlAJp1iv36ond/RkxkuJESLb
	 VuLLxO+wJW1IQrSqRgY5zx3kDEmQUiHV+MKaCF9vAOffvqYLtWr5M7tiZBh9+RXhpXDlW
	 qfCd5h0s2I8yzMmHGejZpnXDITCfPo/w9vq2FH1C6Nplf8BoTIWskSluz21hTEObCEws+
	 b0Mc6Fq5eoCWIOjhzAtFHP6enrsdUqPCCou+w0FGA2+FP8FOh/mKykVeNDJSW0JOtFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=3AxqA4MBKASlbkHtk6NsDKEMl7N5A6XMH/QhWt6vUOQ=;
	b=YKB5xefB4hfO0lyTr8HNo+/s/z0ZKCPtxExFCK9c6h2uKqgwboe8D5CTtQJEIzHf8rnQ
	 AkEXb1omqBk7bF0tw1dI05L6kt+dwJq4jq+pP9cUk3cha44IEj4tjx2I8A2Oq2KKSS1xi
	 assi9VOwc8OrppmFjVmPB8DgHZAxPdaQCu7K665DTC4HuihVuV8KisXO9NRvsIM9nqhik
	 ocEW1H1vJENTSJjV3zYRfWQj0TW4t42hPT0jB+1w0QRvYJMCzJVq3tvLdfT8lmiEEfLTe
	 VrOu0BuTWP5MunkvgUh9U9gxA13VFY0nz//FyqLp3E11ChR/2wpHnVDh2QRSZUxNc+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSTX6RdZ;
	arc=none smtp.remote-ip=74.125.230.136
Received: from mail-qv2-f8.google.com (mail-qv2-f8.google.com [74.125.230.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6278F606A69C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6278F606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSTX6RdZ
Received: by mail-qv2-f8.google.com with SMTP id 6a1803df08f44-920fb2f0db0so4930946d6.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527259; x=1798132059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AxqA4MBKASlbkHtk6NsDKEMl7N5A6XMH/QhWt6vUOQ=;
        b=sSTX6RdZVydNIlz65mXuGChLGldLDoo2OVxG6v6BBX3txNAobqCvWDxWsjayQqZ0mz
         6UTJqfrh2iUrIFLVQYpLSdvVn+RWPJNOuaRw2swNUMJ+yYJuhcY/d+uQyUxcc3Vtrn6i
         s1/UIDSrqUH+W/3Y6JX16GA/NHeOghv/kWCreyX0KuOn/IlkoQ0UBmfESAJxdjh0NQFD
         a57PO+s4DSd4w5tDaU8A3fhV09FLl6G8vw011Lu1il4E+psscHElDrAf/q0iWfWn/HZN
         5AifBaNk+PNhNDAo0Ssai3uVCiJMb9ODbmkFqLnVPMSk3viUDErJHTD0w7fqTxaGcMSt
         1d6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527259; x=1798132059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3AxqA4MBKASlbkHtk6NsDKEMl7N5A6XMH/QhWt6vUOQ=;
        b=2ys1tcKIXcMSts+QAkxEvRFIuiZ1Z3JavF8HwL34aOTyDEu0JVf3bxfaWOnHTfrz/p
         s5Mav+XZ8uLDunKMeh2FnEtVyIouaIko6+gykdNKUzKAwF1QlSS8gWVYkEqlA8hq3O5Y
         K1ssMyCGZPKtgYvoT9xNW6hCt/uzceh/Zf9Ab9OspzjLVXl3q77Eox5X73mIp/RAksuZ
         Us/mJu1hTeSu62O2I57MaWZFH+KqBSgNWFE73DgvbtkyyfgZQlGOg19ufqJeC8xcleei
         Qt2szOVpqWI4KnXRGTLmRiYTKpgJG5RJEGmcecNSdKn5yMQ0Z5m1E4R7XLBctvVRuYwk
         sH4g==
X-Gm-Message-State: AB4q+uEY+bAAhkxZtWsZz8LDdrjjSHZZ/fCdHeT/qe/2eZGDbg0IphhI
	9HBDhWYpooF0bFPpVeKhNMrFHgnLBgbtYHu8J1THxOWpASKrhQ6MHcWfLlQDWQehngo=
X-Gm-Gg: AZFdTZdXvcp56zYKIdR/AZT+/sUiNu3E7oUiRBFHkL2bQ+yQHAMFQTaNZJbRdxzkoFN
	mlfWdY7QB1lUFAfahLdbrg3L2xqaNJWx3RLNO/zrQ+wHp6RtZHOCadQ/aUefd2fzUk2DrhCwS6I
	XHFD43BVpLdL628izRq532rB285RTsEJYj4za3fnN0paRnA0XqeMu9LvjVkui0V8QgG4O/5Odr1
	hyHavmgJuF5v4OSNcfAQPWG8pG1zflNfVj1q0zwjmPwU3jq/o/zvlXkq6PNcj2Q5oVZVoesJ/G7
	amjchuhpKXaZ1VpCQfw4ONTcsyky8hE/kd10jLyrsbZQwkMmoZtZMnQUIwY5Tc/huJ2CE7qa1cg
	EIzOaLmtFk0XrF/L+YivKaH0kmFp9XsrTUCJMsf3B1WdV+EVd8I3sNncpDrqj9+U5SD7bOvG98b
	Iet6tSn7/AQBBPWixdnj6Rv4I/bL6J0iqQP60DdJa3M34vZ0Is+KCURhDL3KZmbmUxypuWFUIcV
	UTOdR2eSZ4MyvNyykibKGl/bGQm0BsX2BFROtR6SvTNIPP4Q0ef9HLzsE1kZ1KeAfa9p0StL6uj
	VMA8o4jMJfrA7GsqG+Lwmc9hEljJ6yDiNDdjCdI53is/FB8kLM7CCZvvRx+CYUVC9aEPhfCDqXq
	Z3WF0z5rzxN3qvN62awKc7hxigVKL1IpqwpKf0ROxvV7cHcYH0cX2Mu6FdWM=
X-Received: by 2002:a05:620a:a218:b0:93f:1dbf:6cfc with SMTP id af79cd13be357-94f1162182cmr334666385a.36.1797527259132;
        Thu, 17 Dec 2026 09:07:39 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:41::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aeabsm458501485a.7.2026.12.17.09.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:38 -0800 (PST)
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
Subject: [PATCH bpf-next v1 33/36] bpf: Allow timers, workqueues and task work in typed arena objects
Date: Thu, 17 Dec 2026 18:06:35 +0100
Message-ID: <b3254f187e16f836c2b3840a8f299b3a48f7d292.1797527076.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=24394; h=from:subject:message-id; bh=skRA3eIRihYoTsIAFledM6QsajgYSF3kGRRUyD67fyY=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTKOQgVFYQYdZXv6Id7mbpu2TK1NlJa6br/6nqRs2y7Ts 3uSOUhYGMS4GWTFFlpL/+5iMT1T+DrRdxg0zh5UJZAgDF6cATOTJQ0aGFhY52/+J+TL8NZVmVzLtXp gFi+lwROrZ8qh3L39ikHSY4Z+Bn8/d1y+ybyR/j496cMM5fPKJc5UF5Taqa3WifVYHJHMAAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A typed arena object has a fixed layout, so like a map value it can hold
a bpf_timer, a bpf_wq or a bpf_task_work. Accept these fields in a typed
arena struct. Accept a pointer to such a field in the helpers and kfuncs
that take one: bpf_timer_*(), bpf_wq_*() and bpf_task_work_schedule_*().
The map argument must be the program's arena. A field must not cross a
page boundary, because the kernel frees the fields of an object through
the direct mapping of each of its pages.

The helpers find the object that holds a field with
bpf_typed_arena_obj(), which rounds the field's address down to the
start of its slot. A callback gets the arena as the map, a NULL key, and
the object as the value.

An object is in the map while its chunk is allocated, which
bpf_typed_arena_allocated() checks. bpf_map_value_is_linked() checks
this before a callback is installed or task work is scheduled, just as
it checks that a hash element is still in its map. So no callback is set
on an object that was freed, whose fields are about to be cancelled.

No callback is set in scratch memory either. bpf_timer_init() on a slot
without a page sets up the timer in scratch memory, and any other slot
that maps the same scratch page reaches that timer. The value that
bpf_timer_init() records is the object at the slot it was called on,
and the scratch page stays in the chunk of that object until the region
is destroyed, so the chunk is never allocated and
bpf_timer_set_callback() always fails for this timer. This relies on the
free worker leaving scratch pages in place when it unmaps a range.

The fields are torn down in three places:

- When an object is freed, the free worker cancels them after the grace
  period and the unmap, so no program can reach them any more. A helper
  that found the chunk allocated just before the free has finished by
  then.
- When the last user reference to the arena goes away,
  arena_release_uref() walks the bitmap of allocated chunks and cancels
  the fields of their objects, as other maps do, so that a callback
  cannot keep its program, and with it the arena, alive.
- When the map is destroyed, the fields left in data pages and in
  scratch pages are freed with those pages.

As with other maps, a callback can be set only while user space holds
the arena or it is pinned in bpffs.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf.h   |  12 +++++
 kernel/bpf/arena.c    | 101 +++++++++++++++++++++++++++++++++++++-----
 kernel/bpf/helpers.c  |  47 +++++++++++++++-----
 kernel/bpf/verifier.c |  95 +++++++++++++++++++++++++++++----------
 4 files changed, 209 insertions(+), 46 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index ca4750421a25..b711c2bf4f80 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -816,6 +816,8 @@ int bpf_dynptr_from_file_sleepable(struct file *file, u32 flags,
 struct bpf_typed_arena *bpf_typed_arena_get(struct bpf_map *map, struct btf *btf, u32 btf_id,
 					    const struct btf_record *record);
 void bpf_typed_arena_put(struct bpf_map *map, struct bpf_typed_arena *ta, bool success);
+void *bpf_typed_arena_obj(struct bpf_map *map, const void *ptr);
+bool bpf_typed_arena_allocated(struct bpf_map *map, const void *obj);
 void *bpf_arena_alloc_pages_non_sleepable(void *p__map, void *addr__ign, u32 page_cnt, int node_id,
 					  u64 flags);
 void bpf_arena_free_pages_non_sleepable(void *p__map, void *ptr__ign, u32 page_cnt);
@@ -834,6 +836,16 @@ static inline void bpf_typed_arena_put(struct bpf_map *map, struct bpf_typed_are
 {
 }
 
+static inline void *bpf_typed_arena_obj(struct bpf_map *map, const void *ptr)
+{
+	return NULL;
+}
+
+static inline bool bpf_typed_arena_allocated(struct bpf_map *map, const void *obj)
+{
+	return false;
+}
+
 static inline void *bpf_arena_alloc_pages_non_sleepable(void *p__map, void *addr__ign, u32 page_cnt,
 							int node_id, u64 flags)
 {
diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
index abcce48ee2a6..f546c0b1ffa1 100644
--- a/kernel/bpf/arena.c
+++ b/kernel/bpf/arena.c
@@ -269,11 +269,11 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
  *
  * A typed arena holds objects of one struct type from a program's BTF, so that
  * the verifier can check accesses to them against the struct's special fields,
- * such as kptrs, as it does for a map value. Programs and user space can write
- * any value at any address of the raw arena, so these fields cannot live there.
- * A typed arena is a separate 4 GiB region of kernel address space, which user
- * space does not map. An arena map gets one for each struct with special fields
- * that its programs use, see bpf_typed_arena_get().
+ * such as kptrs and timers, as it does for a map value. Programs and user space
+ * can write any value at any address of the raw arena, so these fields cannot
+ * live there. A typed arena is a separate 4 GiB region of kernel address space,
+ * which user space does not map. An arena map gets one for each struct with
+ * special fields that its programs use, see bpf_typed_arena_get().
  *
  * The region is an array of slots, each the size of the struct rounded up to a
  * power of two. Pages are allocated and freed in chunks, each the larger of a
@@ -310,10 +310,10 @@ static long compute_pgoff(struct bpf_arena *arena, long uaddr)
  * the arena page fault handler then maps a scratch page at the faulting
  * address. The scratch memory of a typed arena is one chunk of pages, and page
  * i of any chunk gets scratch page i, so a field in scratch memory has the same
- * offset and type as in an object. A helper can leave a kptr there, so scratch
- * memory stays mapped, and the chunk that holds it is never allocated, until
- * the region is destroyed. Its fields are freed then. The other pages mapped
- * in the region are called data pages.
+ * offset and type as in an object. A helper can leave a kptr or a timer there,
+ * so scratch memory stays mapped, and the chunk that holds it is never
+ * allocated, until the region is destroyed. Its fields are freed then. The
+ * other pages mapped in the region are called data pages.
  */
 struct typed_region {
 	struct arena_base base;
@@ -1340,7 +1340,11 @@ static int arena_map_direct_value_addr(const struct bpf_map *map, u64 *imm, u32
 }
 
 BTF_ID_LIST_SINGLE(bpf_arena_map_btf_ids, struct, bpf_arena)
+
+static void arena_release_uref(struct bpf_map *map);
+
 const struct bpf_map_ops arena_map_ops = {
+	.map_release_uref = arena_release_uref,
 	.map_meta_equal = bpf_map_meta_equal,
 	.map_alloc = arena_map_alloc,
 	.map_free = arena_map_free,
@@ -1833,6 +1837,76 @@ static struct typed_region *typed_region_of(struct bpf_map *map, const void *ptr
 	return r;
 }
 
+/* The start of the object in a typed arena of @map that holds @ptr. */
+void *bpf_typed_arena_obj(struct bpf_map *map, const void *ptr)
+{
+	struct typed_region *r = typed_region_of(map, ptr);
+
+	/* The verifier passes only pointers into typed arena objects. */
+	if (WARN_ON_ONCE(!r))
+		return NULL;
+	return (void *)round_down((unsigned long)ptr, bpf_typed_arena_slot(&r->ta));
+}
+
+/*
+ * Is the object at @obj in a typed arena of @map allocated? The helpers of
+ * timers, workqueues and task work call this in an RCU or RCU Tasks Trace
+ * read-side section. A free can clear the bit right after the test. The object
+ * then stays mapped until the free worker's grace period has waited for the
+ * caller, and the worker cancels whatever the caller set up in it.
+ */
+bool bpf_typed_arena_allocated(struct bpf_map *map, const void *obj)
+{
+	struct typed_region *r = typed_region_of(map, obj);
+
+	return r && test_bit((obj - r->ta.base) >> r->ta.chunk_shift, r->allocated);
+}
+
+static bool typed_has_async(struct typed_region *r)
+{
+	return btf_record_has_field(r->ta.record, BPF_TIMER | BPF_WORKQUEUE | BPF_TASK_WORK);
+}
+
+/*
+ * Cancel the timers, workqueues and task work of all allocated objects when the
+ * last user reference goes away, as other maps do: a callback holds its program
+ * and the program holds the arena, so the arena would never be freed. The
+ * helpers set up nothing new once usercnt is zero.
+ */
+static void arena_release_uref(struct bpf_map *map)
+{
+	struct bpf_arena *arena = container_of(map, struct bpf_arena, map);
+	unsigned long chunk, nr;
+	struct typed_region *r;
+	void *obj, *end;
+
+	guard(mutex)(&arena->lock);
+	list_for_each_entry(r, &arena->typed_arenas, node) {
+		if (!typed_has_async(r))
+			continue;
+		nr = typed_nr_chunks(r);
+		for (chunk = 0; ; chunk++) {
+			/* An outdated answer is fine, test_bit() below decides. */
+			chunk = data_race(find_next_bit(r->allocated, nr, chunk));
+			if (chunk >= nr)
+				break;
+			/*
+			 * A free that clears the bit after the test leaves the chunk
+			 * mapped until its worker's grace period has waited for us.
+			 */
+			rcu_read_lock();
+			if (test_bit(chunk, r->allocated)) {
+				obj = r->ta.base + (chunk << r->ta.chunk_shift);
+				for (end = obj + bpf_typed_arena_chunk(&r->ta); obj < end;
+				     obj += bpf_typed_arena_slot(&r->ta))
+					bpf_obj_free_internal_structs(r->ta.record, obj);
+			}
+			rcu_read_unlock();
+			cond_resched();
+		}
+	}
+}
+
 static void typed_queue_free(struct typed_region *r, struct arena_free_span *span,
 			     unsigned long start, u32 pages)
 {
@@ -1919,8 +1993,8 @@ static unsigned long typed_map_pages(struct typed_region *r, unsigned long addr,
  *
  * The free worker frees a range in three steps:
  *
- * 1. typed_claim_range() clears the bits of the range: its allocated chunks
- *    are now being freed. Free chunks stay in the tree.
+ * 1. typed_claim_range() clears the bits of the range, so that the helpers set
+ *    up nothing new in its chunks. Free chunks stay in the tree.
  * 2. arena_free_worker() waits for the programs that may still use the chunks.
  * 3. typed_free_range() unmaps the chunks of the range that are being freed,
  *    frees their pages and special fields, and gives them back to the tree. A
@@ -1998,7 +2072,10 @@ static void arena_free_worker(struct work_struct *work)
 			typed_claim_range(r, s);
 		/*
 		 * Wait for the programs that started before typed_claim_range(),
-		 * sleepable ones too: they can still use the chunks.
+		 * sleepable ones too. They can still use the chunks, and a helper
+		 * they called may have found a chunk allocated and still be setting
+		 * up a timer, workqueue or task work in it. Once they finish,
+		 * typed_free_range() cancels what they set up.
 		 */
 		synchronize_rcu_mult(call_rcu_hurry, call_rcu_tasks_trace);
 	}
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index ff2c9ed37b4c..e53cbf03ea61 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -1142,6 +1142,8 @@ const struct bpf_func_proto bpf_snprintf_proto = {
 
 static void *map_key_from_value(struct bpf_map *map, void *value, u32 *arr_idx)
 {
+	if (map->map_type == BPF_MAP_TYPE_ARENA)
+		return NULL;
 	if (map->map_type == BPF_MAP_TYPE_ARRAY) {
 		struct bpf_array *array = container_of(map, struct bpf_array, map);
 
@@ -1154,9 +1156,21 @@ static void *map_key_from_value(struct bpf_map *map, void *value, u32 *arr_idx)
 /* Is the element that holds this value still in the map? */
 static bool bpf_map_value_is_linked(struct bpf_map *map, void *value)
 {
+	void *key;
 	u32 idx;
-	void *key = map_key_from_value(map, value, &idx);
 
+	/*
+	 * An object in a typed arena has no key. It is in the map while its chunk
+	 * is allocated. A timer or workqueue set up in scratch memory can be
+	 * reached through any address that maps the same scratch page, but its
+	 * value is the object it was set up at. The scratch page stays mapped in
+	 * the chunk of that object until the region is destroyed, so the chunk is
+	 * never allocated and no callback is set.
+	 */
+	if (map->map_type == BPF_MAP_TYPE_ARENA)
+		return bpf_typed_arena_allocated(map, value);
+
+	key = map_key_from_value(map, value, &idx);
 	/* It's not a use of the element. Don't set the ref bit of LRU node. */
 	if (map->ops->map_lookup_elem_sys_only)
 		return map->ops->map_lookup_elem_sys_only(map, key) == value;
@@ -1422,15 +1436,20 @@ static int __bpf_async_init(struct bpf_async_kern *async, struct bpf_map *map, u
 
 		atomic_set(&t->cancelling, 0);
 		hrtimer_setup(&t->timer, bpf_timer_cb, clockid, HRTIMER_MODE_REL_SOFT);
-		cb->value = (void *)async - map->record->timer_off;
 		break;
 	case BPF_ASYNC_TYPE_WQ:
 		w = (struct bpf_work *)cb;
 
 		INIT_WORK(&w->work, bpf_wq_work);
-		cb->value = (void *)async - map->record->wq_off;
 		break;
 	}
+	/* An arena map has no btf_record for typed arena objects: take the start of the slot. */
+	if (map->map_type == BPF_MAP_TYPE_ARENA)
+		cb->value = bpf_typed_arena_obj(map, async);
+	else if (type == BPF_ASYNC_TYPE_TIMER)
+		cb->value = (void *)async - map->record->timer_off;
+	else
+		cb->value = (void *)async - map->record->wq_off;
 	cb->map = map;
 	cb->prog = NULL;
 	cb->flags = flags;
@@ -4877,7 +4896,7 @@ static struct bpf_task_work_ctx *bpf_task_work_fetch_ctx(struct bpf_task_work *t
 }
 
 static struct bpf_task_work_ctx *bpf_task_work_acquire_ctx(struct bpf_task_work *tw,
-							   struct bpf_map *map)
+							   struct bpf_map *map, void *value)
 {
 	struct bpf_task_work_ctx *ctx;
 
@@ -4924,7 +4943,7 @@ static struct bpf_task_work_ctx *bpf_task_work_acquire_ctx(struct bpf_task_work
 	 * the lookup doesn't find the element or bpf_task_work_cancel_and_free() finds the ctx.
 	 * An idle ctx stays in the element until the element is reused or freed.
 	 */
-	if (!bpf_map_value_is_linked(map, (void *)tw - map->record->task_work_off)) {
+	if (!bpf_map_value_is_linked(map, value)) {
 		(void)cmpxchg(&ctx->state, BPF_TW_PENDING, BPF_TW_STANDBY);
 		bpf_task_work_ctx_put(ctx);
 		return ERR_PTR(-ENOENT);
@@ -4956,6 +4975,7 @@ static int bpf_task_work_schedule(struct task_struct *task, struct bpf_task_work
 {
 	struct bpf_prog *prog;
 	struct bpf_task_work_ctx *ctx;
+	void *value;
 	int err;
 
 	BTF_TYPE_EMIT(struct bpf_task_work);
@@ -4963,6 +4983,11 @@ static int bpf_task_work_schedule(struct task_struct *task, struct bpf_task_work
 	if (task->flags & PF_KTHREAD)
 		return -EPERM;
 
+	if (map->map_type == BPF_MAP_TYPE_ARENA)
+		value = bpf_typed_arena_obj(map, tw);
+	else
+		value = (void *)tw - map->record->task_work_off;
+
 	prog = bpf_prog_inc_not_zero(aux->prog);
 	if (IS_ERR(prog))
 		return -EBADF;
@@ -4972,7 +4997,7 @@ static int bpf_task_work_schedule(struct task_struct *task, struct bpf_task_work
 		goto release_prog;
 	}
 
-	ctx = bpf_task_work_acquire_ctx(tw, map);
+	ctx = bpf_task_work_acquire_ctx(tw, map, value);
 	if (IS_ERR(ctx)) {
 		err = PTR_ERR(ctx);
 		goto release_all;
@@ -4983,7 +5008,7 @@ static int bpf_task_work_schedule(struct task_struct *task, struct bpf_task_work
 	ctx->prog = prog;
 	ctx->mode = mode;
 	ctx->map = map;
-	ctx->map_val = (void *)tw - map->record->task_work_off;
+	ctx->map_val = value;
 	init_task_work(&ctx->work, bpf_task_work_callback);
 
 	irq_work_queue(&ctx->irq_work);
@@ -5000,8 +5025,8 @@ static int bpf_task_work_schedule(struct task_struct *task, struct bpf_task_work
  * bpf_task_work_schedule_signal - Schedule BPF callback using task_work_add with TWA_SIGNAL
  * mode
  * @task: Task struct for which callback should be scheduled
- * @tw: Pointer to struct bpf_task_work in BPF map value for internal bookkeeping
- * @map__const_map: bpf_map that embeds struct bpf_task_work in the values
+ * @tw: Pointer to struct bpf_task_work in a map value or typed arena object
+ * @map__const_map: Map owning the task work field
  * @callback: pointer to BPF subprogram to call
  * @aux: pointer to bpf_prog_aux of the caller BPF program, implicitly set by the verifier
  *
@@ -5020,8 +5045,8 @@ __bpf_kfunc int bpf_task_work_schedule_signal(struct task_struct *task, struct b
  * bpf_task_work_schedule_resume - Schedule BPF callback using task_work_add with TWA_RESUME
  * mode
  * @task: Task struct for which callback should be scheduled
- * @tw: Pointer to struct bpf_task_work in BPF map value for internal bookkeeping
- * @map__const_map: bpf_map that embeds struct bpf_task_work in the values
+ * @tw: Pointer to struct bpf_task_work in a map value or typed arena object
+ * @map__const_map: Map owning the task work field
  * @callback: pointer to BPF subprogram to call
  * @aux: pointer to bpf_prog_aux of the caller BPF program, implicitly set by the verifier
  *
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 6dfade81d2d0..1e4c7f9541d1 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -9100,16 +9100,24 @@ static int process_spin_lock(struct bpf_verifier_env *env, struct bpf_reg_state
 	return 0;
 }
 
-/* Check if @regno is a pointer to a specific field in a map value */
+/*
+ * Check that @reg points to the field of type @field_type in a map value or in
+ * a typed arena object, and record the map that holds it. For a typed arena
+ * object, the record is that of its typed arena and the map is the program's
+ * arena.
+ */
 static int check_map_field_pointer(struct bpf_verifier_env *env, struct bpf_reg_state *reg, argno_t argno,
 				   enum btf_field_type field_type,
 				   struct bpf_map_desc *map_desc)
 {
 	bool is_const = tnum_is_const(reg->var_off);
-	struct bpf_map *map = reg->map_ptr;
+	bool typed = type_is_typed_arena_obj(reg->type);
+	const struct btf_record *rec;
 	u64 val = reg->var_off.value;
 	const char *struct_name = btf_field_type_name(field_type);
+	struct bpf_map *map;
 	int field_off = -1;
+	u32 uid;
 
 	if (!is_const) {
 		verbose(env,
@@ -9117,27 +9125,40 @@ static int check_map_field_pointer(struct bpf_verifier_env *env, struct bpf_reg_
 			reg_arg_name(env, argno), struct_name);
 		return -EINVAL;
 	}
-	if (!map->btf) {
-		verbose(env, "map '%s' has to have BTF in order to use %s\n", map->name,
-			struct_name);
-		return -EINVAL;
+	if (typed) {
+		map = bpf_prog_arena(env->prog);
+		rec = reg_btf_record(env, reg);
+		uid = 0;
+	} else {
+		map = reg->map_ptr;
+		if (!map->btf) {
+			verbose(env, "map '%s' has to have BTF in order to use %s\n", map->name,
+				struct_name);
+			return -EINVAL;
+		}
+		rec = map->record;
+		uid = reg->map_uid;
 	}
-	if (!btf_record_has_field(map->record, field_type)) {
-		verbose(env, "map '%s' has no valid %s\n", map->name, struct_name);
+	if (!btf_record_has_field(rec, field_type)) {
+		if (typed)
+			verbose(env, "struct %s has no valid %s\n",
+				btf_type_name(reg->btf, reg->btf_id), struct_name);
+		else
+			verbose(env, "map '%s' has no valid %s\n", map->name, struct_name);
 		return -EINVAL;
 	}
 	switch (field_type) {
 	case BPF_TIMER:
-		field_off = map->record->timer_off;
+		field_off = rec->timer_off;
 		break;
 	case BPF_TASK_WORK:
-		field_off = map->record->task_work_off;
+		field_off = rec->task_work_off;
 		break;
 	case BPF_RCU_HEAD:
-		field_off = map->record->rcu_head_off;
+		field_off = rec->rcu_head_off;
 		break;
 	case BPF_WORKQUEUE:
-		field_off = map->record->wq_off;
+		field_off = rec->wq_off;
 		break;
 	default:
 		verifier_bug(env, "unsupported BTF field type: %s\n", struct_name);
@@ -9152,7 +9173,7 @@ static int check_map_field_pointer(struct bpf_verifier_env *env, struct bpf_reg_
 		verifier_bug(env, "Two map pointers in a %s helper", struct_name);
 		return -EFAULT;
 	}
-	map_desc->uid = reg->map_uid;
+	map_desc->uid = uid;
 	map_desc->ptr = map;
 	return 0;
 }
@@ -9815,6 +9836,12 @@ static const struct bpf_reg_types func_ptr_types = { .types = { PTR_TO_FUNC } };
 static const struct bpf_reg_types stack_ptr_types = { .types = { PTR_TO_STACK } };
 static const struct bpf_reg_types const_str_ptr_types = { .types = { PTR_TO_MAP_VALUE } };
 static const struct bpf_reg_types map_value_types = { .types = { PTR_TO_MAP_VALUE } };
+static const struct bpf_reg_types async_field_types = {
+	.types = {
+		PTR_TO_MAP_VALUE,
+		PTR_TO_BTF_ID | MEM_TYPED_ARENA,
+	}
+};
 static const struct bpf_reg_types arena_types = {
 	.types = {
 		PTR_TO_ARENA,
@@ -9879,7 +9906,7 @@ static const struct bpf_reg_types *compatible_reg_types[__BPF_ARG_TYPE_MAX] = {
 	[ARG_PTR_TO_FUNC]		= &func_ptr_types,
 	[ARG_PTR_TO_STACK]		= &stack_ptr_types,
 	[ARG_PTR_TO_CONST_STR]		= &const_str_ptr_types,
-	[ARG_PTR_TO_TIMER]		= &map_value_types,
+	[ARG_PTR_TO_TIMER]		= &async_field_types,
 	[ARG_KPTR_XCHG_DEST]		= &kptr_xchg_dest_types,
 	[ARG_PTR_TO_DYNPTR]		= &dynptr_types,
 	[ARG_CONST_SCALAR]		= &scalar_types,
@@ -9892,8 +9919,8 @@ static const struct bpf_reg_types *compatible_reg_types[__BPF_ARG_TYPE_MAX] = {
 	[ARG_PTR_TO_RB_ROOT]		= &map_value_or_alloc_obj_types,
 	[ARG_PTR_TO_RB_NODE]		= &alloc_obj_types,
 	[ARG_PTR_TO_RES_SPIN_LOCK]	= &map_value_or_alloc_obj_types,
-	[ARG_PTR_TO_WORKQUEUE]		= &map_value_types,
-	[ARG_PTR_TO_TASK_WORK]		= &map_value_types,
+	[ARG_PTR_TO_WORKQUEUE]		= &async_field_types,
+	[ARG_PTR_TO_TASK_WORK]		= &async_field_types,
 	[ARG_PTR_TO_RCU_HEAD]		= &map_value_types,
 	[ARG_PTR_TO_IRQ_FLAG]		= &stack_ptr_types,
 	[ARG_PTR_TO_ARENA]		= &arena_types,
@@ -10364,6 +10391,11 @@ static int process_map_ptr_arg(struct bpf_verifier_env *env, struct bpf_reg_stat
 		struct btf_record *rec = meta->map.ptr->record;
 		const char *obj_name = "workqueue";
 
+		if (meta->map.ptr->map_type == BPF_MAP_TYPE_ARENA) {
+			verbose(env, "%s doesn't match map pointer: a field in a typed arena object needs the program's arena\n",
+				reg_arg_name(env, argno));
+			return -EINVAL;
+		}
 		if (rec->timer_off >= 0)
 			obj_name = "timer";
 		else if (rec->task_work_off >= 0)
@@ -13176,18 +13208,29 @@ static int set_loop_callback_state(struct bpf_verifier_env *env,
 }
 
 /*
- * An async callback gets (map, key, value): those of the map value that holds
- * the timer, workqueue or task work.
+ * An async callback gets (map, key, value). For a field in a typed arena
+ * object, map is the program's arena, key is 0 and value is the object.
  */
 static void set_async_callback_regs(struct bpf_verifier_env *env, struct bpf_func_state *callee,
 				    const struct bpf_reg_state *field)
 {
 	struct bpf_reg_state *regs = callee->regs;
 
-	mark_map_callback_reg(&regs[BPF_REG_1], field, CONST_PTR_TO_MAP);
-	mark_map_callback_reg(&regs[BPF_REG_2], field, PTR_TO_MAP_KEY);
-	mark_map_callback_reg(&regs[BPF_REG_3], field, PTR_TO_MAP_VALUE);
-	regs[BPF_REG_3].id = bpf_new_id(env);
+	if (type_is_typed_arena_obj(field->type)) {
+		__mark_reg_known_zero(&regs[BPF_REG_1]);
+		regs[BPF_REG_1].type = CONST_PTR_TO_MAP;
+		regs[BPF_REG_1].map_ptr = bpf_prog_arena(env->prog);
+		__mark_reg_const_zero(&regs[BPF_REG_2]);
+		__mark_reg_known_zero(&regs[BPF_REG_3]);
+		regs[BPF_REG_3].type = PTR_TO_BTF_ID | MEM_TYPED_ARENA;
+		regs[BPF_REG_3].btf = field->btf;
+		regs[BPF_REG_3].btf_id = field->btf_id;
+	} else {
+		mark_map_callback_reg(&regs[BPF_REG_1], field, CONST_PTR_TO_MAP);
+		mark_map_callback_reg(&regs[BPF_REG_2], field, PTR_TO_MAP_KEY);
+		mark_map_callback_reg(&regs[BPF_REG_3], field, PTR_TO_MAP_VALUE);
+		regs[BPF_REG_3].id = bpf_new_id(env);
+	}
 	callee->in_async_callback_fn = true;
 }
 
@@ -19352,11 +19395,17 @@ static int check_typed_arena_fields(struct bpf_verifier_env *env, const char *tn
 				tname, field->offset);
 			return -EINVAL;
 		}
-		if (!(field->type & BPF_KPTR)) {
+		if (!(field->type & (BPF_KPTR | BPF_TIMER | BPF_WORKQUEUE | BPF_TASK_WORK))) {
 			verbose(env, "%s in struct %s is not supported in a typed arena\n",
 				btf_field_type_name(field->type), tname);
 			return -EOPNOTSUPP;
 		}
+		/* The kernel frees a field through the direct mapping of its page. */
+		if (offset_in_page(field->offset) + field->size > PAGE_SIZE) {
+			verbose(env, "%s in struct %s crosses a page boundary\n",
+				btf_field_type_name(field->type), tname);
+			return -EINVAL;
+		}
 	}
 	return 0;
 }
-- 
2.53.1-Meta

