Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308601;
	b=oyJGEJ2DXijbWCoSnJSS2MSSVC0v+oh35ZTsmbsWS6qyvOrsGrm3SmnNSXYt9+vM2MKr
	 dswCePGRjLLmWfm5qvSoTN1AlWgGPr4vm+Yw28660CqU5bnR1RE/4R+o/Ry7nnnUBtuOw
	 N6wgJsweArbdeegwHKiPvPMgur95Ey84PfRmRdB76WAeYI9LG70vwi+VU5VVqDJ8eonUy
	 tIKuvUBesy0ETiInJ6wAg0FIhGZ/8RPJxvQwWCZoQaJtWE6sSlQG0fLg0MCtq4dqHTbN7
	 qZzcCo1pyuo3Y3wMrMtYd1GZKkLMyKZ1c6Bc7cMfMEuuSy2j+ScCgr03l8NGXfSkwOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308601;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7ahqY1n5Qq7ZxTj4JHy/CTazg2J5xjDRc8NDZGMxCLc=;
	b=1MeDXrTOs4slGB/rby3pyySRm8wSMmNmpIZ9cIJ/6IlN/0lNE1KC6S/GdmMTZHNvEvi1
	 ZSXbOqHcPW7rD+/NPQ7Pd5pf/ig9blvTzu+tVmo8XyypT/3T+qdbocBTMvk9E+SnXOyZF
	 D0XnygW4LB29YznS2+GVFlizG+ESfqzfLvP0Q8D7mS7jahszNqf0V5X72Z0yUbz7BOCZw
	 F62YKRBaDyIRMdSpOeb06sEa4SolCds4/zRtpz28RpRpLsYegA95mNUFDFKhMLYxaBNnx
	 oc6+cSs6Cy0t5ODiiavjbEvwl0FCChVh8oc2Ltajm+2Lt0YNkOVbOhKY0ntGrSpbiXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29431606A32D;
	Thu,  3 Dec 2026 14:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29431606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jgHHj2kybz1rqlq;
	Thu,  3 Dec 2026 22:36:17 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 3A594406AA;
	Thu,  3 Dec 2026 22:36:35 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP4 (Coremail) with UTF8SMTPA id gCh0CgCX0O9xfhFrfBc2Gw--.61960S4;
	Thu, 03 Dec 2026 22:36:35 +0800 (CST)
From: Xu Kuohai <xukuohai@huaweicloud.com>
To: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
Subject: [PATCH bpf-next v2 2/2] bpf: Reduce branch predictor flush and move it out of pack_mutex
Date: Thu,  3 Dec 2026 14:09:22 +0000
Message-ID: <b9e8f1d2f3f419bd739f8b54ba22ccbd677e0a9e.1796304466.git.xukuohai@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796304466.git.xukuohai@huawei.com>
References: <cover.1796304466.git.xukuohai@huawei.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:gCh0CgCX0O9xfhFrfBc2Gw--.61960S4
X-Coremail-Antispam: 1UD129KBjvJXoW3Jw15tr48CryrZw17CrW3Wrg_yoW3GFWfpF
	n8Aw4UG3yjqa13GrnxX39rWF4ftan3GFWDXFW3Ga4F9F13Xrs0g34IgayFyF1Y9a45Aay5
	Grs0kF9FgFWDWa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPYb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx
	0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWU
	JVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
	WUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UCZXrU
	UUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

Currently, predictor dirty tracking in the pack allocator is per pack.
Even if all chunks allocated for a cBPF program are clean, a flush is
still triggered if they come from a dirty pack.

Switch dirty tracking from packs to chunks by maintaining a dirty bit
for each chunk. The basic idea is that once a chunk has been used, it
remains dirty until it is freed and a subsequent predictor flush
is performed. The dirty bit is set when a new pack is allocated or
when a chunk is allocated to a BPF program. At predictor flush time,
dirty bits are cleared only for free chunks.

Therefore, pack->dirty_map is a superset of pack->bitmap. Every bit
set in pack->bitmap is also set in pack->dirty_map, while bits not
set in pack->dirty_map are also clear in pack->bitmap. Thus, zero
bits in the dirty map indicate clean and free chunks. This makes it
easy to find clean and free chunks for cBPF programs. eBPF allocations
are back to first fit, they no longer steer to dirty packs, as before
commit b72e29e0f7ee ("bpf: Prefer dirty packs for eBPF allocations").

Additionally, bpf_prog_pack_alloc() flushes branch predictors under
pack_mutex. On x86, this involves sending IPIs to all CPUs to perform
IBPB and waiting for them to complete. This is expensive, so move the
flush out of the global pack_mutex.

Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 kernel/bpf/core.c | 90 ++++++++++++++++++++++++++---------------------
 1 file changed, 50 insertions(+), 40 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 4c908133011d..143fa134fea5 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1186,7 +1186,8 @@ int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
 struct bpf_prog_pack {
 	struct list_head list;
 	void *ptr;
-	bool arch_flush_needed;
+	/* Chunks that were in use since the last predictor flush */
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
@@ -1264,11 +1271,18 @@ static struct bpf_prog_pack *alloc_new_pack(bpf_jit_fill_hole_t bpf_fill_ill_ins
 
 void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool was_classic)
 {
+	bool need_clean;
 	unsigned int nbits = BPF_PROG_SIZE_TO_NBITS(size);
-	struct bpf_prog_pack *pack, *fallback_pack = NULL;
-	unsigned long pos, fallback_pos = 0;
+	struct bpf_prog_pack *pack, *p;
+	bool flush = false;
+	unsigned long pos;
 	void *ptr = NULL;
 
+	/* Flush only for cBPF as it may contain a crafted gadget */
+	need_clean = was_classic && static_branch_unlikely(&bpf_pred_flush_enabled);
+	if (need_clean)
+		mutex_lock(&pack_flush_mutex);
+
 	mutex_lock(&pack_mutex);
 	if (size > BPF_PROG_PACK_SIZE) {
 		/*
@@ -1277,7 +1291,7 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		 * safe because cBPF programs (the unprivileged attack surface)
 		 * are bounded well below a pack size.
 		 */
-		if (was_classic && static_branch_unlikely(&bpf_pred_flush_enabled))
+		if (need_clean)
 			pr_warn_once("BPF: Predictors not flushed for allocations greater than BPF_PROG_PACK_SIZE\n");
 		size = round_up(size, PAGE_SIZE);
 		ptr = bpf_jit_alloc_exec(size);
@@ -1295,32 +1309,21 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		}
 		goto out;
 	}
-	list_for_each_entry(pack, &pack_list, list) {
-		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
-						 nbits, 0);
-		if (pos >= BPF_PROG_CHUNK_COUNT)
-			continue;
-		/* Flush not enabled, use any pack */
-		if (!static_branch_unlikely(&bpf_pred_flush_enabled))
-			goto found_free_area;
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
+
+	if (need_clean) {
+		/* Prefer a clean area over a flush */
+		list_for_each_entry(pack, &pack_list, list) {
+			pos = bitmap_find_next_zero_area(pack->dirty_map, BPF_PROG_CHUNK_COUNT, 0,
+							 nbits, 0);
+			if (pos < BPF_PROG_CHUNK_COUNT)
+				goto found_clean_area;
 		}
 	}
 
-	/* No preferred pack found */
-	if (fallback_pack) {
-		pack = fallback_pack;
-		pos = fallback_pos;
-		goto found_free_area;
+	list_for_each_entry(pack, &pack_list, list) {
+		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0, nbits, 0);
+		if (pos < BPF_PROG_CHUNK_COUNT)
+			goto found_free_area;
 	}
 
 	pack = alloc_new_pack(bpf_fill_ill_insns);
@@ -1330,21 +1333,30 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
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
+		/*
+		 * The flush below covers all chunks that are free now. Chunks in
+		 * use stay dirty, the rest become clean.
+		 */
 		list_for_each_entry(p, &pack_list, list)
-			p->arch_flush_needed = false;
+			bitmap_copy(p->dirty_map, p->bitmap, BPF_PROG_CHUNK_COUNT);
+		flush = true;
 	}
+
+found_clean_area:
+	bitmap_set(pack->dirty_map, pos, nbits);
 	bitmap_set(pack->bitmap, pos, nbits);
 	ptr = (void *)(pack->ptr) + (pos << BPF_PROG_CHUNK_SHIFT);
 
 out:
 	mutex_unlock(&pack_mutex);
+
+	if (flush)
+		static_call_cond(bpf_arch_pred_flush)();
+
+	if (need_clean)
+		mutex_unlock(&pack_flush_mutex);
+
 	return ptr;
 }
 
@@ -1379,8 +1391,6 @@ void bpf_prog_pack_free(void *ptr, u32 size)
 
 	bitmap_clear(pack->bitmap, pos, nbits);
 
-	if (static_branch_unlikely(&bpf_pred_flush_enabled))
-		pack->arch_flush_needed = true;
 	if (bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
 				       BPF_PROG_CHUNK_COUNT, 0) == 0) {
 		list_del(&pack->list);
-- 
2.47.3

