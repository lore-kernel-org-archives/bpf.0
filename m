Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844433;
	b=MOqDsLY7KV5UcgEefbCr9jVZsWCiFTQza0npF8dqiiP6320D00d4RGI2e++4KwOT5XHY
	 0ehE+1We4HGlS1mOyn3z1AQCmyg0xt+mLz1P1JQR389eglKyP3plS22vf8Gv19GKdgoyO
	 NBgkwAmxZSiiU+Rr+qjlO6McdoAHs+jOogCaFantuhQ5Zy/ge4K6fpdaFTb0mkZj5UB9i
	 BsWy/s8GPIkWbDYSbEtC92qxW+k+R6uwxGogMn7QSoZ4kxbtqzHCDln11PMuNk39yjff8
	 aK+4KTFRcu131GFArrIDIYvgC5ntNo52lEfI1G24qyofDTZhavpWIuAWV40L8tC2kNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844433;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=T/Q7haTLp7tG5i9Kpc7phZKVeXNQ8ZBYm+E0Gi+cu+g=;
	b=mVjS+a/5oF6io8eY9p2pg3V5RD0dr+mwxnfNdvuIq3lR0pr1EBu8Rz20/UxNRqiXii8p
	 Bc8SDrwvjCn8MHH9MB08RbNPTnOD9CdXcscg0zOrjq/PKggPvxwZ3bfYeCZLiGuP5o9a+
	 BRLyAtTFS4/qIDLYlBlR3yD3LmTVX/iqJUJ2crnPyNvXi7/BPl6rKjDQiLlsUdw21plZL
	 5kZh9IKHOP7IvdL5dJqa3fSvajny99JwEa5+U3Fvt5he/jTM/YvoiyGrEZHbcWk+Pkxms
	 cTO8AO1+ofOHQkhvHbLOMVgtyG3xtGlUOT2fXDPwnnoC0layHtl8fEEqIqb2JujsQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MgW1++aD;
	arc=none smtp.remote-ip=91.218.175.225
Received: from mta0.migadu.com (out-225.mta0.migadu.com [91.218.175.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02FD606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 09:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MgW1++aD
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pNGw1R/JkcFQBGlaO7s6+An1oqScRqdORavYPhZ12kc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797844430; v=1; x=1798449230;
 b=MgW1++aDDIkysfqMNVP/m1ipiQOnj2HKP3kHYa7Qikpzf6Fa73TjF14WTnHVWUwYrkaWHX2c
 c6NMCFab+4rzmN5AWyxB2zmo9pDTpIMWg4F6o5jds15Ho3mhUyOW29r2MUyjw2EkKNOxgl7n19a
 v7NrjXQVKCeSZYsvcRvbEPTg=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1ba569dc614dfbb6;
	Mon, 21 Dec 2026 09:13:50 +0000
X-Mizu-Trace-ID: 1ba569dc614dfbb6
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 21 Dec 2026 04:13:42 -0500
Subject: [PATCH bpf] bpf: Charge map allocations made in ->map_alloc() to
 the creator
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
Message-Id: <20261221-fix-bpf-map-alloc-memcg-v1-1-c21419799ded@linux.dev>
X-B4-Tracking: v=1; b=H4sIAMXtKGsC/x2M0QqDMAwAf0XybGDpZB3+ivjQpakLWC0tyED89
 wUfD+7uhCZVpcHYnVDl0Kb7ZkB9B/wN2yKo0Rjcw73IOcKkP/yUhDkUDOu6M2bJvOBbmGkg7/0
 zgtWliqn3eQILYL6uP9vRXJRuAAAA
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

Holding a map with 1M entries of 8-byte values from a fresh cgroup on
a 32-CPU VM, the cgroup's memory.current reads:

  map type          before (MB)  after (MB)   change
  PERCPU_ARRAY              8.5       280.9   +3202%
  PERCPU_HASH              48.5       321.5    +563%
  LRU_PERCPU_HASH          80.8       353.3    +337%

Fixes: 4201d9ab3e42 ("bpf: reparent bpf maps on memcg offlining")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
This relies on tasks in the root memcg getting the root objcg, which
came with d5aa8c1d136e ("mm: memcontrol: return root object cgroup for
root memory cgroup") in v7.1. Kernels before v7.1 need a different
backport.
---
 kernel/bpf/syscall.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 91d078bb13d2d..c1ad8cfb5e8d9 100644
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

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261221-fix-bpf-map-alloc-memcg-8ecc1417773d

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

