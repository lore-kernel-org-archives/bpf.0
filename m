Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079091;
	b=RoBF3r/nTJyN7kq2s2eAjHY4jYMXtmTIZqrP4MnGefwXxxsPCjQlEoHFcZFi34LWM94U
	 whBwLaW1hBrcLNPIHgVwrGirYmk4wsBKZKLbYwScesRjYZcBBmX9+paBGaIyKxfFodTbo
	 w7JoZNHbBrBY2C79vPUPhGUIW86uHFyfs1Xb+0zv5dDLR+TTqJRrjvOrUBuqmCzN23eP9
	 0rQHyHZoI0h+Ec7YJv1S0JTRNVBiOOCv7ap5jMkP59xUCnwtIFlNd9nzapZvCf6ovvHy/
	 Y4PHmISptPB2MM2xCxfMQoTisIqVwSbfvY/XfRMr/HY25ZapY/543bVMc7XC9dmb9iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079091;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=lKWgDBjpziD8XKoE6fkouHVwBpqmR6PrOo23ipQhnlo=;
	b=OGyJEm3thSYGJZ089MeJZQCM5c0VJd/7ACrO8ym2zi+1A025BpoDhH7Al4f3ylmySd2F
	 l0kHYIEDAyjCYcO08Rnw4ni4r9Hd05xnFqNIz1vceItP9kuPRJXOHFSRTd9yirZ34AoQ1
	 fBoLFr2BU8IMtWLnK652irSO6CIW2EVnPCq0aWbQsrX99HqAivv/dTEzQirJftzfX5WLH
	 iljaRo4zpk445HSbmFAnCHrgidUfhXwV4mk0HfFJfggUuSnuoFuJrgBHaDhvt8DoYCIF5
	 ZCk8Fmv2Asu0BwdhSVMXDR+kbBYWrhqOolSYI8nB+zntnykqLyXaxW4JmujtSPk4/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dzrVbtT0;
	arc=none smtp.remote-ip=91.218.175.72
Received: from out-72.mta0.migadu.com (out-72.mta0.migadu.com [91.218.175.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3613E606A31F
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 02:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3613E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dzrVbtT0
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=b6A/TzAZI8BVDqEpyKLNabiJlXitq+bquuQbYON7nzw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798079089; v=1; x=1798683889;
 b=dzrVbtT0VUZDw1KsaBJI/ksZzHHMJ7wZ3DxW8AENaT6pJWUQQt1E9vl7M5bABGY8rltOcobj
 dTzybve5ZCvSSO0hv9Oz2CcorGHnGewWvoiZainkfWQVZbxQ3dn936QUGhNCihJtkoXr95aJucS
 QsrczA17/J+L+OiK9VpaWFaQ=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2643d1eaa22118bf;
	Thu, 24 Dec 2026 02:24:49 +0000
X-Mizu-Trace-ID: 2643d1eaa22118bf
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Wed, 23 Dec 2026 21:24:39 -0500
Subject: [PATCH bpf v3] bpf: Charge map allocations made in ->map_alloc()
 to the creator
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-fix-bpf-map-alloc-memcg-v3-1-1c5c20c1e9cc@linux.dev>
X-B4-Tracking: v=1; b=H4sIAGeCLGsC/4XNPQ7CMAwF4Ksgzxg1bkRaJu6BGNLEbSP1TwlER
 VXvTpSpC2J8tt/nDQJ7xwFupw08RxfcPKVQnk9gej11jM6mDFTQVRAJbN2KzdLiqBfUwzAbHHk
 0HVZsjJBCKVVaSO3FczrN8gNSAZ5p2Lvwmv0nf4sir/7CUaBAQ8muVV1btvfBTe/1YjlmM9LRo
 d8OJadQTaWslpUs5dHZ9/0LG+U/PwsBAAA=
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>
Cc: bpf@vger.kernel.org, stable@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>, Roman Gushchin <roman@kernel.org>
X-Mailer: b4 0.13.0

Since BPF maps are reparented on memcg offlining, bpf_map_kmalloc_node(),
bpf_map_alloc_percpu() and the other map allocation helpers switch to
the memcg saved in map->objcg, and use the root memcg when it is NULL.
map_create() saves map->objcg only after ->map_alloc() has returned.

Everything ->map_alloc() allocates through these helpers is therefore
charged to the root memcg instead of the creator's memcg. That includes
the per-CPU values of preallocated per-CPU arrays and hash maps, which
make up most of such a map. A cgroup can create per-CPU maps many times
larger than its memory.max, and memory.stat shows no percpu usage for
them. This was found while trying to hit the ENOMEM path of per-CPU
array creation with a memcg limit.

Charge the current task while map->objcg has not been saved yet, as
before the reparenting. To tell that case apart from a map created
while BPF accounting was off, save the objcg whenever memcg is enabled
and test memcg_bpf_enabled() in bpf_map_get_memcg() instead. Save it
before bpf_map_alloc_id() publishes the map, so that a lookup by ID
cannot charge the looking-up task.

A saved map->objcg is never NULL, as tasks in the root memcg get the root
objcg since commit d5aa8c1d136e ("mm: memcontrol: return root object
cgroup for root memory cgroup") in v7.1. Older kernels lack that commit
and need a different backport.

Holding a map with 1M entries of 8-byte values from a fresh cgroup on
a 32-CPU VM, the cgroup's memory.current reads:

  map type          before (MB)  after (MB)   change
  PERCPU_ARRAY              8.5       280.9   +3202%
  PERCPU_HASH              48.5       321.5    +563%
  LRU_PERCPU_HASH          80.8       353.3    +337%

Fixes: 4201d9ab3e42 ("bpf: reparent bpf maps on memcg offlining")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
Reviewed-by: Roman Gushchin <roman@kernel.org>
---
V2 -> V3:
- Move the dependency on d5aa8c1d136e into the commit message and add
  Cc: stable for v7.1+ (Roman Gushchin)
- Add Reviewed-by from Roman Gushchin

V1 -> V2:
- Save the memcg before bpf_map_alloc_id() publishes the map (Sashiko
  review)

v2: https://lore.kernel.org/r/20261222-fix-bpf-map-alloc-memcg-v2-1-07b87da48434@linux.dev
v1: https://lore.kernel.org/r/20261221-fix-bpf-map-alloc-memcg-v1-1-c21419799ded@linux.dev
---
 kernel/bpf/syscall.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 91d078bb13d2d..5841b86fdb6fd 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -485,12 +485,7 @@ void bpf_map_free_id(struct bpf_map *map)
 #ifdef CONFIG_MEMCG
 static void bpf_map_save_memcg(struct bpf_map *map)
 {
-	/* Currently if a map is created by a process belonging to the root
-	 * memory cgroup, get_obj_cgroup_from_current() will return NULL.
-	 * So we have to check map->objcg for being NULL each time it's
-	 * being used.
-	 */
-	if (memcg_bpf_enabled())
+	if (!mem_cgroup_disabled())
 		map->objcg = get_obj_cgroup_from_current();
 }
 
@@ -502,10 +497,17 @@ static void bpf_map_release_memcg(struct bpf_map *map)
 
 static struct mem_cgroup *bpf_map_get_memcg(const struct bpf_map *map)
 {
+	if (!memcg_bpf_enabled())
+		return root_mem_cgroup;
+
 	if (map->objcg)
 		return get_mem_cgroup_from_objcg(map->objcg);
 
-	return root_mem_cgroup;
+	/*
+	 * Charge what ->map_alloc() allocates to the task creating the map,
+	 * as map_create() saves the memcg only after ->map_alloc() returns.
+	 */
+	return get_mem_cgroup_from_current();
 }
 
 void bpf_map_memcg_enter(const struct bpf_map *map, struct mem_cgroup **old_memcg,
@@ -1682,11 +1684,13 @@ static int map_create(union bpf_attr *attr, bpfptr_t uattr, struct bpf_common_at
 	if (err)
 		goto free_map;
 
+	bpf_map_save_memcg(map);
 	err = bpf_map_alloc_id(map);
-	if (err)
+	if (err) {
+		bpf_map_release_memcg(map);
 		goto free_map_sec;
+	}
 
-	bpf_map_save_memcg(map);
 	bpf_token_put(token);
 
 	err = bpf_map_new_fd(map, f_flags);

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261221-fix-bpf-map-alloc-memcg-8ecc1417773d

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

