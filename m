Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226067;
	b=uLF/vWRlKH3b54D15SmROZ/Wm3L4g5FU/w68v8hRtgH8Uuh97Fik++Hd9fWsN9DiXq7N
	 pBiO186+XJnVcIqVlm0h0SGWpTE1zxBeNJnkxX6iv7ZyOcFCMXubreqcHiZQKBOB/iP2J
	 /IDZMN7zxhfEI8MU/zhdOc7lOnASY2p8oAUybftWEW7+9ymVu8SJkcl+wWP2I2r03BZeO
	 9yDHUNK9v5pL/ngkK/Xw9Kkb/KqRtDw+uPJ2uJH5gaZeSzuPdFFhPeWd8rXMv7+JthEh2
	 APfQHeJ00YHdQ0CWNsef7yikt0cMN+oJ39Zg6MEaT4g51OkFjlp0Fytm0KVjip7UTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226067;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=qgxrdAJNPhG/szU3ArgHiniaUvSbNdJ9mbx6TypJOZ4=;
	b=WbuyFxbibNoxCB/iBBvX9BBypZ+DHjF10hTxIPLFTcLwwzNVekX8R7NgWkWsc1itGMa4
	 FxFlTlwZTPKuF683hSw6nR9BdHimyCGaQk/tYYpZah3daTPeBEYZA55zxlwKuZ5V7ahl2
	 co7w1fCYkCdzJZRU8VSg2RpbgykjWFTVt0PMol29sR0IyCl96Jt9NyWew/z4nUfzKoTLX
	 Ar13yN/DF07QZuvuSRZIIMZ0/sKSrRRiRAWf9w9Fj+n5HEUH1kdH94W7Xp+EX6pVuffJ2
	 +pqAGGw6YJK0ycasN6uSkhBQ9Kq8F9vxUQnESgF1n0yeTtkHHD3hETqyyuGeaEMltRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE5A606A31A;
	Wed,  2 Dec 2026 15:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jfhmW3hMGz1c0p8;
	Wed,  2 Dec 2026 23:40:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 70AB740561;
	Wed,  2 Dec 2026 23:41:01 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP4 (Coremail) with UTF8SMTPA id gCh0CgCHwvEMPBBrPGq3Gg--.16731S4;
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
Subject: [PATCH bpf-next 2/3] bpf: Change dirty tracking from packs to chunks
Date: Wed,  2 Dec 2026 15:13:48 +0000
Message-ID: <f827fa79d579e2eec234a0ae031ba917f8539f69.1796223449.git.xukuohai@huawei.com>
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
X-CM-TRANSID:gCh0CgCHwvEMPBBrPGq3Gg--.16731S4
X-Coremail-Antispam: 1UD129KBjvJXoW3Jw15tr48CryrZw17Zr4UCFg_yoW7KF4fpF
	4Dtw1jk3yjqa13Krn3Z3y7Gr4aqFs3tF4DXFWfKa4rZ3W3Wr98Kry8KayFyr1Yka45Z3y5
	AryUCFyIgayDWaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPYb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXw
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
	4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UCZXrU
	UUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

Currently, predictor dirty tracking in the pack allocator is per pack.
Even if all chunks allocated for a cBPF program are clean, a flush is
still triggered if they come from a dirty pack.

So switch dirty tracking from packs to chunks by maintaining a dirty
bit for each chunk. The dirty bits are initialized to 1 when the pack
is newly added, and cleared when memory is freed back to the pack while
pack->arch_flush_needed is false.

The pack->arch_flush_needed flag is cleared at flush time, so dirty bits
are not changed during the window between the flush and the next free.
But the stale dirty bits in this window are harmless. Even if a cBPF
filter is allocated a dirty chunk, no flush is triggered as long as
pack->arch_flush_needed is false.

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 kernel/bpf/core.c | 73 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 64 insertions(+), 9 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index f43c512d3cc5..51818dd5ad50 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1153,6 +1153,7 @@ struct bpf_prog_pack {
 	struct list_head list;
 	void *ptr;
 	bool arch_flush_needed;
+	unsigned long *dirty_map;
 	unsigned long bitmap[];
 };
 
@@ -1201,16 +1202,19 @@ static struct bpf_prog_pack *alloc_new_pack(bpf_jit_fill_hole_t bpf_fill_ill_ins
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
 
-	if (static_branch_unlikely(&bpf_pred_flush_enabled))
+	if (static_branch_unlikely(&bpf_pred_flush_enabled)) {
 		pack->arch_flush_needed = true;
+		bitmap_fill(pack->dirty_map, BPF_PROG_CHUNK_COUNT);
+	}
 	if (!bpf_jit_mem_is_rox()) {
 		bpf_fill_ill_insns(pack->ptr, BPF_PROG_PACK_SIZE);
 		set_vm_flush_reset_perms(pack->ptr);
@@ -1228,11 +1232,48 @@ static struct bpf_prog_pack *alloc_new_pack(bpf_jit_fill_hole_t bpf_fill_ill_ins
 	return NULL;
 }
 
+static bool bpf_pack_chunks_are_dirty(struct bpf_prog_pack *pack, unsigned long pos,
+				      unsigned int nbits)
+{
+	return find_next_bit(pack->dirty_map, pos + nbits, pos) < pos + nbits;
+}
+
+static unsigned long
+bpf_pack_find_area(struct bpf_prog_pack *pack, unsigned long pos, u32 nbits, bool clean)
+{
+	unsigned long dirty_pos;
+
+	while (pos < BPF_PROG_CHUNK_COUNT) {
+		if (clean) {
+			/* Find the next window that starts at a clean chunk */
+			pos = find_next_zero_bit(pack->dirty_map, BPF_PROG_CHUNK_COUNT, pos);
+		} else {
+			/* Find the next window that holds a dirty chunk */
+			dirty_pos = find_next_bit(pack->dirty_map, BPF_PROG_CHUNK_COUNT, pos);
+			if (dirty_pos >= BPF_PROG_CHUNK_COUNT)
+				return BPF_PROG_CHUNK_COUNT;
+			pos = dirty_pos - nbits + 1;
+		}
+
+		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, pos, nbits, 0);
+		if (pos >= BPF_PROG_CHUNK_COUNT)
+			return BPF_PROG_CHUNK_COUNT;
+
+		dirty_pos = find_next_bit(pack->dirty_map, pos + nbits, pos);
+		if (clean == (dirty_pos >= pos + nbits))
+			return pos;
+
+		/* Resume at the first dirty chunk, or move to the following window */
+		pos = clean ? dirty_pos + 1 : pos + nbits;
+	}
+	return BPF_PROG_CHUNK_COUNT;
+}
+
 void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool was_classic)
 {
 	unsigned int nbits = BPF_PROG_SIZE_TO_NBITS(size);
 	struct bpf_prog_pack *pack, *fallback_pack = NULL;
-	unsigned long pos, fallback_pos = 0;
+	unsigned long pos, dirty_pos, fallback_pos = 0;
 	void *ptr = NULL;
 
 	mutex_lock(&pack_mutex);
@@ -1270,16 +1311,23 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 		if (!static_branch_unlikely(&bpf_pred_flush_enabled))
 			goto found_free_area;
 		/*
-		 * cBPF reuse of a dirty pack triggers a flush, so prefer a
-		 * clean pack for cBPF. eBPF never flushes, so steer it to a
-		 * dirty pack and keep clean packs free for cBPF.
+		 * cBPF reuse of a dirty chunk triggers a flush, so prefer
+		 * clean chunks for cBPF. eBPF never flushes, so steer it to
+		 * dirty chunks and keep clean chunks free for cBPF.
 		 */
-		if (was_classic ^ pack->arch_flush_needed)
+		dirty_pos = find_next_bit(pack->dirty_map, pos + nbits, pos);
+		if (was_classic ^ (dirty_pos < pos + nbits))
 			goto found_free_area;
+
 		if (!fallback_pack) {
 			fallback_pack = pack;
 			fallback_pos = pos;
 		}
+
+		/* Find clean chunks for cBPF or dirty chunks for eBPF */
+		pos = bpf_pack_find_area(pack, dirty_pos, nbits, was_classic);
+		if (pos < BPF_PROG_CHUNK_COUNT)
+			goto found_free_area;
 	}
 
 	/* No preferred pack found */
@@ -1299,6 +1347,7 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
 	/* Flush only for cBPF as it may contain a crafted gadget */
 	if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
 	    pack->arch_flush_needed &&
+	    bpf_pack_chunks_are_dirty(pack, pos, nbits) &&
 	    was_classic) {
 		struct bpf_prog_pack *p;
 
@@ -1351,8 +1400,14 @@ void bpf_prog_pack_free(void *ptr, u32 size)
 
 	bitmap_clear(pack->bitmap, pos, nbits);
 
-	if (static_branch_unlikely(&bpf_pred_flush_enabled))
-		pack->arch_flush_needed = true;
+	if (static_branch_unlikely(&bpf_pred_flush_enabled)) {
+		if (!pack->arch_flush_needed) {
+			/* Clean the stale dirty_map if the pack is clean */
+			bitmap_zero(pack->dirty_map, BPF_PROG_CHUNK_COUNT);
+			pack->arch_flush_needed = true;
+		}
+		bitmap_set(pack->dirty_map, pos, nbits);
+	}
 	if (bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0,
 				       BPF_PROG_CHUNK_COUNT, 0) == 0) {
 		list_del(&pack->list);
-- 
2.47.3

