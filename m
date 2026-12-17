Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550373;
	b=gcLg8ckbhl0e4arAETwDwJTETPmAWju98ZtiwCdViijzzO5+E+EzAv4hrMqj5GUu9o9h
	 MHmgLiYfJKcE7b26D5yJP+1eTD68rxt+y3E7jrofooYh0o7Jn/+etC9tiU1lRuS62XoFR
	 b8gzH114mqE+SqfE+k8EmxZokJKcOM1e5Elr+v1JEHooPbu3pVyPyUdKMvXUHe5buLiaw
	 QpnBlRVa+t+GZ0lq9tMqarBJvLPUD+yRlm8Da1LhVN4QpMsThsNmYFgQvJTtJ2dbIEAyn
	 sJYsK9YcDTGskJNj8+BEw61aW+Pv/sItOVEKyo60k92+XsvB/T+sv10MJhDA0Ae+e7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4hoswmvrn4Cg2r/BuapSOUUdrWqQ9ozViz1Hx2vcPGk=;
	b=t0PRQfZ/TnP52XkcH1U/XJFE4R47AfTG81QxP3macjJghqnvLEr7oEkCdmgudin4zExT
	 2muwoFCrEa19nUVi2iQpKayPICKyvG3mgG+L5bwjUX70pT1OPfInQL1n8hsHxQ8TT5Fc3
	 tqXMqS55szTc2QIGYk8r9nDq1bEz9ZO7E+0IwjFGYEZFHGkLc8kJR0oeSNxzOs7Co6WPx
	 Mge5rEcvXFUJlBrAH+pj4Yx/aqtO+215bZLLUYQyMUK/r2bQfrldSORFWY4xocNMd113Y
	 RXf/nt8/VY2QLLq38dR4P1l6qYPSCfLlUJom3NXqNBoqDjCIvuoYW5nfeEIusNqdZdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d07ftiHJ;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ACA60A2601
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47ACA60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d07ftiHJ
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cbf700ddccso1309404b6e.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550369; x=1798155169; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hoswmvrn4Cg2r/BuapSOUUdrWqQ9ozViz1Hx2vcPGk=;
        b=d07ftiHJcWIsXAFR6trxwy2E/7xfiyKs+lsB+cMWOAUJeZ3L3k1JAtCMWKQAWg/gjU
         QWsQh9KnBMZLS7JtOir9Dr31WJqzRpY/eInkSmOS3A8A8Dqk7PtrV+b3o7UqTRDsxPCA
         rj9ZJH96uy8cf+EraAIEY4sCcK2WdShfKStpzxonfJHFxohcscvH/NPjglTO80aIYori
         Hlz9Kyt49Ubi5r3PCR4bTKSSzg2qpIaNkcEmNXupLxM1++WG9MHLKEKHLl7nwf6Cj4lq
         16mbs0TUPMpYNYBcQKKvcbDYb8dLLXF5XEz1qEjB4GAiQjqjyixM/y5mzn46dk63b756
         V91w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550369; x=1798155169;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hoswmvrn4Cg2r/BuapSOUUdrWqQ9ozViz1Hx2vcPGk=;
        b=TCvDNtdVHN4s/yKBRPKQAak3A/GzezX5jsutDQsTNDUxqoFM0McVB73k0VJSzbmlHS
         x6OGKwQ8LlPyjx1G0tbvRDfto5EJlkJSPYu4QPkSseJZO1w4OUffjlF8vbMGxhMCkJkp
         TPVBRyN4tackryonrcuY/Sb5F/fowzFu9ifxKz1rdvHr38e1pQn0O6WMiTpIpXAu46d9
         55wAbE7yU/dH7S9h8wqyBPkcQc4jCAWB+gQm/Nv2+VpGnRlfyEq+QRelfjMI+G3sBcyc
         bYPzMrEQ5H4UAzqUaxikuyT/60pBK8NJVCxohzsQOkIHsitvqQV/Yfm3ibl0cqgyYkpv
         xP+g==
X-Forwarded-Encrypted: i=1; AL+hErGFmdrnE2NXQC56R2UmYWjCAhoX4CQgMc2fdqUi8+5+rtdcXPnQtgHPDxA33p+2rlo8aS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwYVP6zZ4vZQsXaQi9E2HoPx2QpTjDeKmR2Dx4dR/A/npQMQrK
	MAtjlcHC19FtsQdKpytiu+qymo8tCkADnUubocY/G0qidaL6FBs6aXBjvKKrNdOiTXIzThBlAyL
	IrP8DExbj9Q==
X-Received: from jajv18-n2.prod.google.com ([2002:a05:6639:412:20b0:624:aad3:78d4])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:151f:b0:580:4e95:e939
 with SMTP id 5614622812f47-58271a1bcaemr2610781b6e.26.1797550368843; Thu, 17
 Dec 2026 15:32:48 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:51 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 22/36] bpf, preload, oomd: account for clean file
 cache in threshold policy
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Measuring available memory from NR_FREE_PAGES (global) or raw
memory.max - memory.current (memcg) alone underestimates headroom on
cache-warm hosts and triggers unnecessary proactive OOM kills under
normal file I/O.

Credit clean evictable filesystem page cache in base_free_bytes():
- Global mode (base_cgid == 0 or no capped ancestor):
  NR_FREE_PAGES + max(0, NR_INACTIVE_FILE + NR_ACTIVE_FILE -
                         NR_FILE_DIRTY - NR_WRITEBACK)
  read from vm_zone_stat and vm_node_stat (32/64-bit safe).
- Scoped memcg mode (finite memory.max on self or ancestor):
  min across capped ancestors of
  max(0, limit - max(0, usage - memcg_clean_file_bytes(m)))
  using bpf_mem_cgroup_page_state(), flushing memcg rstat via
  bpf_mem_cgroup_flush_stats() in sleepable reclaim_wq_cb() before
  re-checking headroom.

Summing both active and inactive file LRUs handles MGLRU 2-generation
collapse while excluding tmpfs/shmem (anon LRUs), dirty/writeback
pages, and unevictable pages. Add the clean_file_cache_credited
subtest to test_oomd_threshold.c.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch crediting clean evictable file page cache in oomd_threshold.
---
 kernel/bpf/preload/oomd/oomd_threshold.bpf.c  | 164 ++++++++++++++--
 .../bpf/prog_tests/test_oomd_threshold.c      | 175 ++++++++++++++++++
 2 files changed, 319 insertions(+), 20 deletions(-)

diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
index ca9ceddaffe8..8e2c3289a6cd 100644
--- a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
+++ b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
@@ -2,12 +2,13 @@
 /*
  * BPF OOMd proactive free memory threshold trigger policy.
  *
- * Polls free memory every 1 second in a non-sleepable bpf_timer callback.
- * When free memory drops below free_mem_target (in bytes), schedules a
- * sleepable bpf_wq callback to declare a proactive OOM via
- * bpf_out_of_memory() on the policy's base memcg (or globally when base_cgid
- * is 0). Victim selection and termination are delegated to the attached
- * bpf_oom_ops policy (such as oomd_reactive).
+ * Polls available memory (free memory plus clean evictable file page cache)
+ * every 1 second in a non-sleepable bpf_timer callback. When available memory
+ * drops below free_mem_target (in bytes), schedules a sleepable bpf_wq
+ * callback to flush memcg stats, re-check headroom, and declare a proactive
+ * OOM via bpf_out_of_memory() on the policy's base memcg (or globally when
+ * base_cgid is 0). Victim selection and termination are delegated to the
+ * attached bpf_oom_ops policy (such as oomd_reactive).
  */
 #include <stdint.h>
 #include "oomd_common.bpf.h"
@@ -21,7 +22,18 @@ enum zone_stat_item {
 	NR_FREE_PAGES,
 };
 
+enum node_stat_item {
+	NR_INACTIVE_FILE,
+	NR_ACTIVE_FILE,
+	NR_FILE_DIRTY,
+	NR_WRITEBACK,
+};
+
 extern const char vm_zone_stat __ksym __weak;
+extern const char vm_node_stat __ksym __weak;
+
+unsigned long bpf_mem_cgroup_page_state(struct mem_cgroup *memcg, int idx) __ksym;
+void bpf_mem_cgroup_flush_stats(struct mem_cgroup *memcg) __ksym;
 
 /*
  * Atomic trigger configuration: target free memory in bytes (0 disables
@@ -127,6 +139,116 @@ static __always_inline int oomd_read_memcg_max(struct mem_cgroup *memcg,
 	return err;
 }
 
+static __always_inline int read_vm_stat_pages(const char *arr, __u32 index,
+					      __u32 long_sz, __s64 *out_pages)
+{
+	int err;
+
+	if (long_sz == 4) {
+		__s32 pages32 = 0;
+
+		err = bpf_probe_read_kernel(&pages32, sizeof(pages32),
+					    arr + index * sizeof(pages32));
+		if (!err)
+			*out_pages = pages32;
+	} else {
+		__s64 pages64 = 0;
+
+		err = bpf_probe_read_kernel(&pages64, sizeof(pages64),
+					    arr + index * sizeof(pages64));
+		if (!err)
+			*out_pages = pages64;
+	}
+	return err;
+}
+
+static __always_inline __u64 host_node_stat_bytes(__u32 index, __u64 page_size,
+						  __u32 long_sz)
+{
+	__s64 pages = 0;
+
+	if (read_vm_stat_pages(&vm_node_stat, index, long_sz, &pages) ||
+	    pages <= 0)
+		return 0;
+	return (__u64)pages * page_size;
+}
+
+/*
+ * Host-wide clean evictable file page cache in bytes:
+ *   max(0, NR_INACTIVE_FILE + NR_ACTIVE_FILE - NR_FILE_DIRTY - NR_WRITEBACK)
+ * Summing both active and inactive file LRUs handles MGLRU 2-generation
+ * collapse while excluding tmpfs/shmem (anon LRUs) and unevictable pages.
+ */
+static __always_inline __u64 host_clean_file_bytes(__u64 page_size,
+						   __u32 long_sz)
+{
+	__u64 file_lru = 0, dirty_wb = 0;
+
+	if (!bpf_ksym_exists(&vm_node_stat))
+		return 0;
+
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_INACTIVE_FILE))
+		file_lru += host_node_stat_bytes(
+			bpf_core_enum_value(enum node_stat_item,
+					    NR_INACTIVE_FILE),
+			page_size, long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_ACTIVE_FILE))
+		file_lru += host_node_stat_bytes(
+			bpf_core_enum_value(enum node_stat_item,
+					    NR_ACTIVE_FILE),
+			page_size, long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_FILE_DIRTY))
+		dirty_wb += host_node_stat_bytes(
+			bpf_core_enum_value(enum node_stat_item, NR_FILE_DIRTY),
+			page_size, long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_WRITEBACK))
+		dirty_wb += host_node_stat_bytes(
+			bpf_core_enum_value(enum node_stat_item, NR_WRITEBACK),
+			page_size, long_sz);
+
+	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
+}
+
+static __always_inline __u64 memcg_stat_bytes(struct mem_cgroup *memcg,
+					      __u32 index, __u32 long_sz)
+{
+	__u64 err_sentinel = long_sz == 4 ? (__u64)UINT32_MAX : ~0ULL;
+	__u64 bytes = bpf_mem_cgroup_page_state(memcg, (int)index);
+
+	return bytes == err_sentinel ? 0 : bytes;
+}
+
+static __always_inline __u64 memcg_clean_file_bytes(struct mem_cgroup *memcg,
+						    __u32 long_sz)
+{
+	__u64 file_lru = 0, dirty_wb = 0;
+
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_INACTIVE_FILE))
+		file_lru += memcg_stat_bytes(
+			memcg,
+			bpf_core_enum_value(enum node_stat_item,
+					    NR_INACTIVE_FILE),
+			long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_ACTIVE_FILE))
+		file_lru += memcg_stat_bytes(
+			memcg,
+			bpf_core_enum_value(enum node_stat_item,
+					    NR_ACTIVE_FILE),
+			long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_FILE_DIRTY))
+		dirty_wb += memcg_stat_bytes(
+			memcg,
+			bpf_core_enum_value(enum node_stat_item, NR_FILE_DIRTY),
+			long_sz);
+	if (bpf_core_enum_value_exists(enum node_stat_item, NR_WRITEBACK))
+		dirty_wb += memcg_stat_bytes(
+			memcg,
+			bpf_core_enum_value(enum node_stat_item, NR_WRITEBACK),
+			long_sz);
+
+	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
+}
+
 static __always_inline int base_free_bytes(struct mem_cgroup *memcg,
 					   __u64 *out_free)
 {
@@ -157,8 +279,12 @@ static __always_inline int base_free_bytes(struct mem_cgroup *memcg,
 			if (!oomd_read_memcg_max(m, long_sz, &max) &&
 			    max < pc_max) {
 				__u64 usage = bpf_mem_cgroup_usage(m);
+				__u64 clean = memcg_clean_file_bytes(m, long_sz);
+				__u64 non_reclaimable = usage > clean ?
+							usage - clean : 0;
 				__u64 limit = max * page_size;
-				__u64 avail = limit > usage ? limit - usage : 0;
+				__u64 avail = limit > non_reclaimable ?
+					      limit - non_reclaimable : 0;
 
 				if (!has_limit || avail < min_free) {
 					min_free = avail;
@@ -179,22 +305,12 @@ static __always_inline int base_free_bytes(struct mem_cgroup *memcg,
 		return -ENOENT;
 
 	index = bpf_core_enum_value(enum zone_stat_item, NR_FREE_PAGES);
-	if (long_sz == 4) {
-		__s32 pages32 = 0;
-
-		err = bpf_probe_read_kernel(&pages32, sizeof(pages32),
-					    &vm_zone_stat +
-					    index * sizeof(pages32));
-		pages = pages32;
-	} else {
-		err = bpf_probe_read_kernel(&pages, sizeof(pages),
-					    &vm_zone_stat +
-					    index * sizeof(pages));
-	}
+	err = read_vm_stat_pages(&vm_zone_stat, index, long_sz, &pages);
 	if (err)
 		return err;
 
-	*out_free = pages > 0 ? (__u64)pages * page_size : 0;
+	*out_free = (pages > 0 ? (__u64)pages * page_size : 0) +
+		    host_clean_file_bytes(page_size, long_sz);
 	return 0;
 }
 
@@ -216,6 +332,14 @@ static int reclaim_wq_cb(void *map, int *key, void *value)
 	base = resolve_base_memcg(base_id);
 	if (base_id && !base)
 		goto rearm;
+	if (base) {
+		struct mem_cgroup *root = bpf_get_root_mem_cgroup();
+
+		if (root) {
+			bpf_mem_cgroup_flush_stats(root);
+			bpf_put_mem_cgroup(root);
+		}
+	}
 	if (base_free_bytes(base, &free_bytes) || free_bytes >= target) {
 		if (base)
 			bpf_put_mem_cgroup(base);
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
index af88394cb0ad..b2f8e3457d1e 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
@@ -77,6 +77,37 @@ static unsigned long long read_cg_usage(const char *rel_path)
 	return strtoull(buf, NULL, 10);
 }
 
+static unsigned long long read_cg_stat(const char *rel_path, const char *name)
+{
+	char stat_buf[8192] = {};
+	char needle[64];
+	char *p;
+
+	if (read_cgroup_file(rel_path, "memory.stat", stat_buf,
+			     sizeof(stat_buf) - 1))
+		return 0;
+
+	snprintf(needle, sizeof(needle), "\n%s ", name);
+	p = strstr(stat_buf, needle);
+	if (p)
+		return strtoull(p + strlen(needle), NULL, 10);
+
+	snprintf(needle, sizeof(needle), "%s ", name);
+	if (!strncmp(stat_buf, needle, strlen(needle)))
+		return strtoull(stat_buf + strlen(needle), NULL, 10);
+	return 0;
+}
+
+static unsigned long long read_cg_clean_file(const char *rel_path)
+{
+	unsigned long long file_lru = read_cg_stat(rel_path, "inactive_file") +
+				      read_cg_stat(rel_path, "active_file");
+	unsigned long long dirty_wb = read_cg_stat(rel_path, "file_dirty") +
+				      read_cg_stat(rel_path, "file_writeback");
+
+	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
+}
+
 static unsigned long long base_free_bytes(void)
 {
 	unsigned long long usage = read_cg_usage(TEST_BASE_CG);
@@ -627,6 +658,148 @@ static void test_oom_group_and_reactive_allocation_oom(void)
 	ctx_cleanup(&ctx);
 }
 
+static void test_clean_file_cache_credited(void)
+{
+	struct threshold_ctx ctx;
+	struct holder anon_h;
+	char cache_path[128], pbuf[32], c;
+	int cache_fd = -1, stats_fd, cfg_fd;
+	int start_pipe[2] = { -1, -1 };
+	int ready_pipe[2] = { -1, -1 };
+	pid_t parent_pid = getpid();
+	pid_t cache_pid = -1;
+	unsigned long long raw_free, clean_file, target;
+	__u64 base_ticks;
+
+	if (ctx_setup(&ctx, false))
+		return;
+	holder_init(&anon_h);
+	stats_fd = bpf_map__fd(ctx.skel->maps.stats);
+	cfg_fd = bpf_map__fd(ctx.skel->maps.config);
+
+	if (spawn_holder(&anon_h, "anon_cg", 32 * MB, 0))
+		goto out;
+
+	snprintf(cache_path, sizeof(cache_path), "%s/cache_cg", TEST_BASE_CG);
+	cache_fd = create_and_get_cgroup(cache_path);
+	if (!ASSERT_GE(cache_fd, 0, "create_cache_cg"))
+		goto out;
+
+	if (!ASSERT_OK(pipe(start_pipe), "start_pipe") ||
+	    !ASSERT_OK(pipe(ready_pipe), "ready_pipe"))
+		goto out;
+
+	cache_pid = fork();
+	if (!ASSERT_GE(cache_pid, 0, "fork_cache_holder"))
+		goto out;
+	if (cache_pid == 0) {
+		struct stat st;
+		size_t page_sz = (size_t)getpagesize();
+		size_t len, off;
+		void *map = MAP_FAILED;
+		int fd;
+
+		if (prctl(PR_SET_PDEATHSIG, SIGKILL) < 0 ||
+		    getppid() != parent_pid)
+			_exit(1);
+		close(start_pipe[1]);
+		close(ready_pipe[0]);
+		if (read(start_pipe[0], &c, 1) != 1)
+			_exit(1);
+
+		fd = open("/proc/self/exe", O_RDONLY);
+		if (fd >= 0 && !fstat(fd, &st) && st.st_size > 0) {
+			len = (size_t)st.st_size;
+			if (len > 16UL * MB)
+				len = 16UL * MB;
+			len &= ~(page_sz - 1);
+			if (len > 0) {
+				posix_fadvise(fd, 0, len, POSIX_FADV_DONTNEED);
+				map = mmap(NULL, len, PROT_READ, MAP_PRIVATE,
+					   fd, 0);
+				if (map != MAP_FAILED) {
+					volatile unsigned char *p = map;
+					unsigned char sum = 0;
+
+					for (off = 0; off < len; off += page_sz)
+						sum += p[off];
+					asm volatile("" : : "r"(sum) : "memory");
+				}
+			}
+		}
+		if (write(ready_pipe[1], "r", 1) != 1)
+			_exit(1);
+		for (;;)
+			sleep(1000);
+	}
+
+	close(start_pipe[0]);
+	start_pipe[0] = -1;
+	close(ready_pipe[1]);
+	ready_pipe[1] = -1;
+
+	snprintf(pbuf, sizeof(pbuf), "%d", cache_pid);
+	if (!ASSERT_OK(write_cgroup_file(cache_path, "cgroup.procs", pbuf),
+		       "place_cache_holder") ||
+	    !ASSERT_EQ(write(start_pipe[1], "g", 1), 1, "release_cache_holder") ||
+	    !ASSERT_EQ(read(ready_pipe[0], &c, 1), 1, "wait_cache_holder"))
+		goto out;
+
+	clean_file = read_cg_clean_file(TEST_BASE_CG);
+	if (clean_file < 4 * MB) {
+		printf("%s:SKIP: clean file cache unavailable (%llu bytes)\n",
+		       __func__, clean_file);
+		test__skip();
+		goto out;
+	}
+
+	/*
+	 * Place target strictly between raw (limit - usage) and clean-file
+	 * credited headroom so raw accounting would trigger an OOM while
+	 * clean file cache accounting stays above target.
+	 */
+	raw_free = base_free_bytes();
+	target = raw_free + clean_file / 2;
+	if (!ASSERT_OK(set_threshold_config(cfg_fd, target, ctx.test_base_id),
+		       "set_clean_cache_target"))
+		goto out;
+
+	base_ticks = read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_TIMER_TICKS);
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOM_THRESHOLD_STAT_TIMER_TICKS,
+				    base_ticks + 1),
+		    "clean_cache_ticks");
+	ASSERT_EQ(read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS),
+		  0, "clean_cache_no_below_events");
+	ASSERT_EQ(read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_RECLAIM_RUNS),
+		  0, "clean_cache_no_reclaim_runs");
+	assert_survived(&anon_h, "anon_survived_with_clean_cache");
+out:
+	if (cache_pid > 0) {
+		kill(cache_pid, SIGKILL);
+		waitpid(cache_pid, NULL, 0);
+	}
+	if (start_pipe[0] >= 0)
+		close(start_pipe[0]);
+	if (start_pipe[1] >= 0)
+		close(start_pipe[1]);
+	if (ready_pipe[0] >= 0)
+		close(ready_pipe[0]);
+	if (ready_pipe[1] >= 0)
+		close(ready_pipe[1]);
+	if (cache_fd >= 0)
+		close(cache_fd);
+	{
+		int fd = open("/proc/self/exe", O_RDONLY);
+
+		if (fd >= 0) {
+			posix_fadvise(fd, 0, 0, POSIX_FADV_DONTNEED);
+			close(fd);
+		}
+	}
+	holder_cleanup(&anon_h);
+	ctx_cleanup(&ctx);
+}
+
 void serial_test_oomd_threshold(void)
 {
 	if (test__start_subtest("no_reclaim_above_target"))
@@ -639,4 +812,6 @@ void serial_test_oomd_threshold(void)
 		test_pgscan_delta_ranking();
 	if (test__start_subtest("oom_group_and_reactive_allocation_oom"))
 		test_oom_group_and_reactive_allocation_oom();
+	if (test__start_subtest("clean_file_cache_credited"))
+		test_clean_file_cache_credited();
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

