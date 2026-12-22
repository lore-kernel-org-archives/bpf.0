Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930851;
	b=G/5oD34KAINA07o2GqQCSHl2kxBbYYhJ3Oy9zkepT43R7VdWqEWsWpVywE84bvo1BQxl
	 wM5nyX0zS8LfqUZP/n/uagUjCIgWJgOIKaUCC2BoKLK9lTb+LEMgk1+b3sW7T8itHJl42
	 9OPD80YsFvJkZZ2xTAHr8uBF6uUq2CKUEj3e2UN7IdH8F/tp9+Pe4n/B1k+4yPE54KsUD
	 qiWYZCjZn3n1jg07HWbj07PWbnp0LFLOlMWI35jW5dN1x58WC5wtaWdb4H6+Svs+9UlUo
	 ZZ7Wss127khYy4oe9p9ChkgZ+2nG9DWf2aijeOImUYtr0UBPYxDIR4C6EAnmcvjRlWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930851;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=yWOGj7Oj+A/iEItYnQ7nCiHSWB0YHbnueTX7V9p/Gzw=;
	b=zG+Fse8XfRxmV1rxvGQI5amA23R4vO+bQ4y79YwbnQuMJOJxUvJOZUMtd2r7nk/8kinP
	 AdxnJM1a+oDv3T4yHHQK138QF/3FFd2nbZepcWClAqqmF7IGBP7Tl7N9zR2NN8AdpBsvs
	 BeRt5dfn1mZs+yLAsaWcvZZQwABABnMYsSN/zmiGGSKwdfSBDiV1sWrihhSiRBG3qXsyd
	 gQLoMIlgo5Wj4svOdtNXObvebQRj1bnONGX9eA6eSDAO5fnvLC9YTBj5eLqLmmwc3QarU
	 6YNBFeAi1IS+YkEHIV2rIB+Z9u0mj+tzCcpkoXF7rqRMw7Svdk3J/b6jVFYz9TRuUkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qj2Q1GHI;
	arc=none smtp.remote-ip=91.218.175.194
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F65606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 09:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qj2Q1GHI
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f73G0WY9Tdhsn/qXJJz2OdZeggckkiNX0KZw2ENBpn8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797930848; v=1; x=1798535648;
 b=Qj2Q1GHIX9o9/b0f4pTdZn+rGpq51gDEEHOAFuQ4wgBqWAZiUZJrIdHSJ5ojZjjF+nHt0qwz
 nDQNYNDC21CRTzsPbDy4skf1/UAUwmTmiD5zfGMkw0VS7ojGlHhVEL4zvTCLxBZzhOpCJRffEc6
 jt7iZoDgzzBbaXO5mROa/Ukg=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3c08bd370888709f;
	Tue, 22 Dec 2026 09:14:07 +0000
X-Mizu-Trace-ID: 3c08bd370888709f
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 22 Dec 2026 04:13:55 -0500
Subject: [PATCH bpf v2] bpf: Charge map allocations made in ->map_alloc()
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
Message-Id: <20261222-fix-bpf-map-alloc-memcg-v2-1-07b87da48434@linux.dev>
X-B4-Tracking: v=1; b=H4sIAFI/KmsC/4WNSQ7CMAxFr1J5jREOiFBW3AN1URK3tdRJCURFV
 e6OlQuw/NP7O0QOwhHu1Q6Bk0RZZhXmUIEb2rlnFK8azMlcyRjCTjZ8rR1O7YrtOC4OJ55cjzd
 2ji5krT170PUaWKuF/AQdQKPmIPG9hG95S1Siv+BESOiMsmtb1579Y5T5sx09J2hyzj+GM0ruw
 wAAAA==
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
Cc: bpf@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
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
and test memcg_bpf_enabled() in bpf_map_get_memcg() instead. Tasks in
the root memcg get the root objcg, so a saved map->objcg is never NULL.
Save it before bpf_map_alloc_id() publishes the map, so that a lookup
by ID cannot charge the looking-up task.

Holding a map with 1M entries of 8-byte values from a fresh cgroup on
a 32-CPU VM, the cgroup's memory.current reads:

  map type          before (MB)  after (MB)   change
  PERCPU_ARRAY              8.5       280.9   +3202%
  PERCPU_HASH              48.5       321.5    +563%
  LRU_PERCPU_HASH          80.8       353.3    +337%

Fixes: 4201d9ab3e42 ("bpf: reparent bpf maps on memcg offlining")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Save the memcg before bpf_map_alloc_id() publishes the map (Sashiko
  review)

v1: https://lore.kernel.org/r/20261221-fix-bpf-map-alloc-memcg-v1-1-c21419799ded@linux.dev

This relies on tasks in the root memcg getting the root objcg, which
came with d5aa8c1d136e ("mm: memcontrol: return root object cgroup for
root memory cgroup") in v7.1. Kernels before v7.1 need a different
backport.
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

