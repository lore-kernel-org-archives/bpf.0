Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226074;
	b=zfr7Z+gxScvpw7OUio14E00jUjHZSVIU60gWVVz1EK3EYH0VbukUdZS+QJNkwLpdk10A
	 zJ2G21lL06lRdsA1Fa0k1YCx7uX9GrOimKo+9xK6TRO/FzYie45H++iFjvQAXkTq43QTl
	 I70IDw/WOARABZAcM+PjUmz+vqsxqSmTKiFHTwLJmd4JYggf6YFvUhrR6feSHmzMBOrex
	 CY2lvBP03t+jTgMa/WQGX2Xravwf8AXjSYZ0OL6ghgqYgAn3svGfnn6N0hE+bE0hcW6Pf
	 ePTJsrv6NHlzqJ6swAzEhF0NBFxukXyMfuYlTTnsPdnr0yf1th0hU8EenXFobSteopA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226074;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=gkqFXOnFOodGLy8X0WbXl61TnS/uTI5Phl0eijQy1Hg=;
	b=mKH0eTr8yRhfpbO01euNrme3gYLE9feFG/P5Eh9ayukYAgOteQrT2rekTDqIQeuMNFlW
	 oGWs5hmNsdBhuAHX74FD1+++wAkGdtZ5/Twcn1XefsqD2VxjvzkBzpCmrvtWqz/BmAtn+
	 Ud/w7k64NtQ+01Z32Z9vmTtN+8I6VMQYMC5UBXJZ6+/UT6yxqy8L5yOH6rWE5AVxRJkiX
	 PyUFEXe/0J8DLW207Uk8H7lZhZSmQqyGbzh97xIhDMePnG6RjSxKJjpkKxMfuFpc8zjKi
	 vFaLKkSt1wca049cUbvIw2eX5UYN6MFxNv9fgzFrf49gW8lbR7Yc5LfGIc9AafahgLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6426606A32C;
	Wed,  2 Dec 2026 15:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6426606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jfhmY2kBsz1rrC6;
	Wed,  2 Dec 2026 23:40:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 822D940593;
	Wed,  2 Dec 2026 23:41:01 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP4 (Coremail) with UTF8SMTPA id gCh0CgCHwvEMPBBrPGq3Gg--.16731S5;
	Wed, 02 Dec 2026 23:41:01 +0800 (CST)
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
	Emil Tsalapatis <emil@etsalapatis.com>
Subject: [PATCH bpf-next 3/3] bpf: Move branch predictor flush out of pack_mutex
Date: Wed,  2 Dec 2026 15:13:49 +0000
Message-ID: <26a5c907d23cecb956f46f4bb07d229e85e6b907.1796223449.git.xukuohai@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796223449.git.xukuohai@huawei.com>
References: <cover.1796223449.git.xukuohai@huawei.com>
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
X-CM-TRANSID:gCh0CgCHwvEMPBBrPGq3Gg--.16731S5
X-Coremail-Antispam: 1UD129KBjvJXoW3JFy3ZrW3XFWxKFyfCF13twb_yoW7Aw4UpF
	s8t34jy3y8WF4fGrsxXr1UWrWaqan7uayDXFW3ta4ruF13Wr1DK348uFW0kr1Fk345Cw47
	Xr18Kry2gFWUCFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPYb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUWw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx
	0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWU
	JVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
	WUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UACztU
	UUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

bpf_prog_pack_alloc() flushes the branch predictors under pack_mutex.
On x86 the flush sends IPI to all CPUs to do IBPB, and waits for
each CPU to complete. This is a heavy operation inside a mutex, so
move it out of the pack_mutex.

With the flush moved out, packs can become dirty while it runs unlocked.
A flush therefore cannot blindly clear dirty flags. Instead, track a
global dirty and flush generation pair:

- Each time a pack is marked dirty, increment the dirty generation and
  assign it to the pack.

- When a flush is done, set the flush generation to the dirty generation
  observed before the flush.

This removes the need for the flag arch_flush_needed. A pack is dirty
if its dirty generation is greater than the flush generation.

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 kernel/bpf/core.c | 71 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 61 insertions(+), 10 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 51818dd5ad50..07864d56e050 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1152,7 +1152,7 @@ int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
 struct bpf_prog_pack {
 	struct list_head list;
 	void *ptr;
-	bool arch_flush_needed;
+	u64 dirty_seq;
 	unsigned long *dirty_map;
 	unsigned long bitmap[];
 };
@@ -1176,6 +1176,23 @@ DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
 static DEFINE_MUTEX(pack_mutex);
 static LIST_HEAD(pack_list);
 
+/*
+ * The dirty generation counter. Every event that makes a pack dirty counts
+ * itself here.
+ */
+static atomic64_t pack_dirty_seq;
+
+/*
+ * The flush generation counter, published without a lock. It is set at
+ * flush time, to the dirty generation right before the flush.
+ */
+static atomic64_t pack_flush_seq;
+
+static bool bpf_prog_pack_is_dirty(const struct bpf_prog_pack *pack)
+{
+	return (s64)(pack->dirty_seq - atomic64_read(&pack_flush_seq)) > 0;
+}
+
 /* PMD_SIZE is not available in some special config, e.g. ARCH=arm with
  * CONFIG_MMU=n. Use PAGE_SIZE in these cases.
  */
@@ -1212,7 +1229,7 @@ static struct bpf_prog_pack *alloc_new_pack(bpf_jit_fill_hole_t bpf_fill_ill_ins
 	bitmap_zero(pack->bitmap, BPF_PROG_PACK_SIZE / BPF_PROG_CHUNK_SIZE);
 
 	if (static_branch_unlikely(&bpf_pred_flush_enabled)) {
-		pack->arch_flush_needed = true;
+		pack->dirty_seq = atomic64_inc_return(&pack_dirty_seq);
 		bitmap_fill(pack->dirty_map, BPF_PROG_CHUNK_COUNT);
 	}
 	if (!bpf_jit_mem_is_rox()) {
@@ -1232,6 +1249,40 @@ static struct bpf_prog_pack *alloc_new_pack(bpf_jit_fill_hole_t bpf_fill_ill_ins
 	return NULL;
 }
 
+static DEFINE_MUTEX(pack_flush_mutex);
+
+static void bpf_prog_pack_flush(u64 count)
+{
+	u64 seq;
+
+	/*
+	 * Before getting the lock, check if someone else already performed
+	 * the flush. The acquire pairs with the xchg barrier of the publish.
+	 */
+	if ((s64)(atomic64_read(&pack_flush_seq) - count) >= 0) {
+		smp_acquire__after_ctrl_dep();
+		return;
+	}
+
+	mutex_lock(&pack_flush_mutex);
+
+	/* A flush may have run before we got the mutex */
+	if ((s64)(atomic64_read(&pack_flush_seq) - count) >= 0)
+		goto out;
+
+	seq = atomic64_read(&pack_dirty_seq);
+
+	/* Read the dirty generation before the broadcast starts */
+	smp_mb();
+
+	static_call_cond(bpf_arch_pred_flush)();
+
+	/* xchg is a full barrier. It orders the flush before the publish. */
+	atomic64_xchg(&pack_flush_seq, seq);
+out:
+	mutex_unlock(&pack_flush_mutex);
+}
+
 static bool bpf_pack_chunks_are_dirty(struct bpf_prog_pack *pack, unsigned long pos,
 				      unsigned int nbits)
 {
@@ -1274,6 +1325,8 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	unsigned int nbits = BPF_PROG_SIZE_TO_NBITS(size);
 	struct bpf_prog_pack *pack, *fallback_pack = NULL;
 	unsigned long pos, dirty_pos, fallback_pos = 0;
+	bool flush = false;
+	u64 count = 0;
 	void *ptr = NULL;
 
 	mutex_lock(&pack_mutex);
@@ -1346,20 +1399,18 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 found_free_area:
 	/* Flush only for cBPF as it may contain a crafted gadget */
 	if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
-	    pack->arch_flush_needed &&
 	    bpf_pack_chunks_are_dirty(pack, pos, nbits) &&
 	    was_classic) {
-		struct bpf_prog_pack *p;
-
-		static_call_cond(bpf_arch_pred_flush)();
-		list_for_each_entry(p, &pack_list, list)
-			p->arch_flush_needed = false;
+		flush = true;
+		count = pack->dirty_seq;
 	}
 	bitmap_set(pack->bitmap, pos, nbits);
 	ptr = (void *)(pack->ptr) + (pos << BPF_PROG_CHUNK_SHIFT);
 
 out:
 	mutex_unlock(&pack_mutex);
+	if (flush)
+		bpf_prog_pack_flush(count);
 	return ptr;
 }
 
@@ -1401,12 +1452,12 @@ void bpf_prog_pack_free(void *ptr, u32 size)
 	bitmap_clear(pack->bitmap, pos, nbits);
 
 	if (static_branch_unlikely(&bpf_pred_flush_enabled)) {
-		if (!pack->arch_flush_needed) {
+		if (!bpf_prog_pack_is_dirty(pack)) {
 			/* Clean the stale dirty_map if the pack is clean */
 			bitmap_zero(pack->dirty_map, BPF_PROG_CHUNK_COUNT);
-			pack->arch_flush_needed = true;
 		}
 		bitmap_set(pack->dirty_map, pos, nbits);
+		pack->dirty_seq = atomic64_inc_return(&pack_dirty_seq);
 	}
 	if (bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
 				       BPF_PROG_CHUNK_COUNT, 0) == 0) {
-- 
2.47.3

