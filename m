Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550677;
	b=B9yM3J4bgdUpUaVGDpQlAR7l3d/NIh5m+DqHSHBdwTOzINWw80+/u+mQcVMClSZUPHwd
	 WPIDie9ynxuEYqk6WbEiqGD46rx+4xkrXdOSDvR/U+DYePx/qLyx6RS0CT/UtjdMuXDYO
	 X7Srmqpq4tjGAElCtar20BIPIHaSWgacXlV7OLtVJuaIlRBO2A8WDSt1YRIfnWqt3Shh6
	 CRS44nMDUc2vnkNhtvZUc8YtijVl2egn9VopPuruZFM0Go+6BokoBGgbu0JP/0q6KS/Wg
	 QMNR8te5VfQPogZqDS89SwZrDba0qGa8wbqbfiKCcDyFKW594BLsuDCk+VLfJMAg9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550677;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=en5fUiizWMKGQXTDUolDSMyrBgycDa/2eDPmetcqZ9M=;
	b=5h7BR1T6dxMRDXnc8pMl6uDdTmkmu9w1RRiavK+ZkDyw6NeSZ8IRYgZIqxnYC8IZAItX
	 Ts2ps/w1vKDNuDLZI5sdO/gMuvtngcJjve/Q6eWGcjrYiAZv9HwImC3sUmBT4s1qAM0i8
	 GqPyy84w9kUdI7PThoLu07NsNIy3biEL447fDndjXDuGNvjm0DiU9xr71YRy4zf4ISL6S
	 f/HCZCrQEcsOm5XRNtfXbBn0RDjArs6kM2hFfMhVpMzweLYX9Sa8DaZuWufWdAfwR3w46
	 KfcqS2lA/f7lFIn66PVG0ux58z8yYxHoXMeoEOuRrz/+vNZ2HflCTvplk5pXUdVP1oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2391606A330;
	Sun,  6 Dec 2026 09:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2391606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jj0pq5RM7z1rqry;
	Sun,  6 Dec 2026 17:50:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id AA9E740573;
	Sun,  6 Dec 2026 17:51:06 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgA3IJcJMBVrHN8IAA--.22494S5;
	Sun, 06 Dec 2026 17:51:06 +0800 (CST)
From: Xu Kuohai <xukuohai@huaweicloud.com>
To: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [PATCH bpf-next 3/6] arm64: patching: Add nosync helpers for instruction copy and set
Date: Sun,  6 Dec 2026 09:23:44 +0000
Message-ID: <bbcaf7df94dcdd01625a78ad3038fbe8fc6bac65.1796545068.git.xukuohai@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796545068.git.xukuohai@huawei.com>
References: <cover.1796545068.git.xukuohai@huawei.com>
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
X-CM-TRANSID:cCh0CgA3IJcJMBVrHN8IAA--.22494S5
X-Coremail-Antispam: 1UD129KBjvJXoWxWrW3GF45GFW5Jr4rXw48Crg_yoWrKw18pr
	n09rn5Gr48WFWUJFZ7JrZ8Xr13G393Was3JryDG3W0vr1UZFnxKFn3KFyjvF95CF109FWS
	vr4qvrZ3XF1UJF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPSb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUWw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7
	xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Y
	z7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2
	AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6r
	W5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7I
	U14xRDUUUUU==
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

Add nosync variants of the arm64 instruction copy and set functions.
They will be used by the following patches to remove unnecessary IPIs.

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 arch/arm64/include/asm/text-patching.h |  2 +
 arch/arm64/kernel/patching.c           | 63 +++++++++++++++++++++++---
 2 files changed, 58 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/include/asm/text-patching.h b/arch/arm64/include/asm/text-patching.h
index 587bdb91ab7a..222566b020f2 100644
--- a/arch/arm64/include/asm/text-patching.h
+++ b/arch/arm64/include/asm/text-patching.h
@@ -9,7 +9,9 @@ int aarch64_insn_write(void *addr, u32 insn);
 
 int aarch64_insn_write_literal_u64(void *addr, u64 val);
 void *aarch64_insn_set(void *dst, u32 insn, size_t len);
+void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len);
 void *aarch64_insn_copy(void *dst, void *src, size_t len);
+void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len);
 
 int aarch64_insn_patch_text_nosync(void *addr, u32 insn);
 int aarch64_insn_patch_text(void *addrs[], u32 insns[], int cnt);
diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
index 09f019c6547a..5e28476db046 100644
--- a/arch/arm64/kernel/patching.c
+++ b/arch/arm64/kernel/patching.c
@@ -104,7 +104,8 @@ noinstr int aarch64_insn_write_literal_u64(void *addr, u64 val)
 
 typedef void text_poke_f(void *dst, void *src, size_t patched, size_t len);
 
-static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
+static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len,
+			 bool sync)
 {
 	unsigned long flags;
 	size_t patched = 0;
@@ -126,7 +127,15 @@ static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
 	}
 	raw_spin_unlock_irqrestore(&patch_lock, flags);
 
-	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	caches_clean_inval_pou((uintptr_t)addr, (uintptr_t)addr + len);
+	/*
+	 * IPI all online CPUs to force them to refetch the new instructions.
+	 * KGDB uses IPIs to round-up the secondary CPUs during the patching
+	 * operation, so we don't need extra IPIs here. See the comments in
+	 * flush_icache_range() in arch/arm64/include/asm/cacheflush.h.
+	 */
+	if (sync && !in_dbg_master())
+		kick_all_cpus_sync();
 
 	return addr;
 }
@@ -143,6 +152,15 @@ static void text_poke_memset(void *dst, void *src, size_t patched, size_t len)
 	memset32(dst, c, len / 4);
 }
 
+static void *__aarch64_insn_copy(void *dst, void *src, size_t len, bool sync)
+{
+	/* A64 instructions must be word aligned */
+	if ((uintptr_t)dst & 0x3)
+		return NULL;
+
+	return __text_poke(text_poke_memcpy, dst, src, len, sync);
+}
+
 /**
  * aarch64_insn_copy - Copy instructions into (an unused part of) RX memory
  * @dst: address to modify
@@ -153,11 +171,30 @@ static void text_poke_memset(void *dst, void *src, size_t patched, size_t len)
  */
 noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
 {
-	/* A64 instructions must be word aligned */
+	return __aarch64_insn_copy(dst, src, len, true);
+}
+
+/**
+ * aarch64_insn_copy_nosync - Copy instructions into RX memory, no sync
+ * @dst: address to modify
+ * @src: source of the copy
+ * @len: length to copy
+ *
+ * Same as aarch64_insn_copy(), but does not IPI other CPUs to refetch
+ * the new instructions. The caller must do the synchronization before
+ * the text is executed.
+ */
+noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
+{
+	return __aarch64_insn_copy(dst, src, len, false);
+}
+
+static void *__aarch64_insn_set(void *dst, u32 insn, size_t len, bool sync)
+{
 	if ((uintptr_t)dst & 0x3)
 		return NULL;
 
-	return __text_poke(text_poke_memcpy, dst, src, len);
+	return __text_poke(text_poke_memset, dst, &insn, len, sync);
 }
 
 /**
@@ -170,10 +207,22 @@ noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
  */
 noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
 {
-	if ((uintptr_t)dst & 0x3)
-		return NULL;
+	return __aarch64_insn_set(dst, insn, len, true);
+}
 
-	return __text_poke(text_poke_memset, dst, &insn, len);
+/**
+ * aarch64_insn_set_nosync - memset for RX memory regions, no sync
+ * @dst: address to modify
+ * @insn: value to set
+ * @len: length of memory region.
+ *
+ * Same as aarch64_insn_set(), but does not IPI other CPUs to refetch
+ * the new instructions. The caller must do the synchronization before
+ * the text is executed.
+ */
+noinstr void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len)
+{
+	return __aarch64_insn_set(dst, insn, len, false);
 }
 
 int __kprobes aarch64_insn_patch_text_nosync(void *addr, u32 insn)
-- 
2.47.3

