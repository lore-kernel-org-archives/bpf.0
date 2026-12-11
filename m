Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995609;
	b=lyRpbKicHLea29iZtPJuNMey4iej4btX9BvSOlJKN5fnC2LMcBshvSXDTq3aAQocwoC/
	 FNv7JJESh4myAWa9Q3sHUjyp3emVs3p5UfT58ETTt80NQxnyHuTrQbUOxYhN0csb4USzJ
	 uWzPSemtL/Zhe328mC3UjYeLuuvDbsDh4k26ekOAkylyvfwPdrcb4qbRWm2+nEvDJ56X4
	 1Q9DIL9TZekk/5ihK2oJAA8bQLNuosq7bJuRvg944YaPSy5zUAPA7NU+cSBXImqHqeToR
	 mOgwqy4UhqWO0C3RcFYHNuNJqqR35LxktBSyee0oU8GRiiZyH/m6FBClDflFEX/LNlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995609;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=EQ6obpPT5esyRqMNDnV2bDuo07EL4hJTxi26BaTAzYk=;
	b=tUkV12EMcN4YyQTPmu27eBBdqCx32i93l5dAolVJbY7Rhw5HD+0pdU1dur/S+bVRcdvx
	 DEAoOauB857ImnafjodaW+BvZDs9KNNKuJBUlBsVxZIc2ATaP4o2hf1p+Vmp6QhskbwSk
	 ogVDd8moGe3WHGvhnJgpZn3SI6gYPJBw+TiBhDJXlSB/TbdmQ+fAehj0Ps/ge0yLVZY9F
	 kQyLbXQCydd5o/StouUZwvEKe+ZBXsLODrbR9p48SgTdl2aCMUdL8qVFas4cqtys5Bk9a
	 tJFSIVInxDT1k9rE/pJKRt0aQziXTQnFwBRaWZybW1xSIGaiv8psIZ2ykCjbUeKJC5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892A2606A31A;
	Fri, 11 Dec 2026 13:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jm9M25vnWz1rqX6;
	Fri, 11 Dec 2026 21:26:06 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 1387440576;
	Fri, 11 Dec 2026 21:26:39 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgDn0JcN+htrtwytAg--.47950S2;
	Fri, 11 Dec 2026 21:26:38 +0800 (CST)
From: Xu Kuohai <xukuohai@huaweicloud.com>
To: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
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
Subject: [PATCH bpf-next v3] bpf, arm64: Reduce instruction sync IPIs
Date: Fri, 11 Dec 2026 12:59:14 +0000
Message-ID: <20261211125914.3246905-1-xukuohai@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:cCh0CgDn0JcN+htrtwytAg--.47950S2
X-Coremail-Antispam: 1UD129KBjvJXoW3JFWfuFWxtrykXw47Ar1fZwb_yoWfKrWfpF
	nxZryfJr4kWr4jy3s7Jw4UXr1fGwsaqry7GrZrCa40ya4UZryDWrn3KF10vFW5Cry2kr4F
	vr4qqFW3WryUJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kK
	e7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_
	WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvj
	xUIa0PDUUUU
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

On arm64, instruction sync broadcasts IPIs to all online CPUs. A BPF
program with multiple subprograms can trigger this synchronization
once for every subprogram during loading. Populating a struct_ops map
triggers one broadcast per callback. Freeing a BPF image broadcasts
to invalidate text that nothing can execute.

For prog loading, batch the multiple subprog IPIs into one IPI after
all subprogs are JITed

For struct_ops, change the per-callback IPI to a per-page IPI, since
a struct_ops map has at most 8 trampoline image pages.

For the free path, the IPI is not needed since the freed image is not
used by anyone before it is reallocated, and the reallocation path
sends its own IPI, so remove this unnecessary IPI on the free path.

IPI broadcasts before and after:

                                before  after
  ----------------------------  ------  ------
  load a prog with N subprogs   N       1
  free it                       N       0
  struct_ops map with M progs   M       1 per image page
  update of a trampoline        1       1

N counts the main prog.

Benchmarked the following cases on arm64 KVM guests with 16, 32 and 64
vCPUs, latency in usecs,

- prog load: load and close a socket-filter program with 64 subprogs in a
  loop for 20 sec. Measure the bpf_prog_load() syscall latency.

avg (us), lower is better:

              before  after
  ----------  ------  ------
  16 vCPU     10323   5384
  32 vCPU     15433   5457
  64 vCPU     24812   5735

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU     19512   9733
  32 vCPU     25967   13342
  64 vCPU     34967   15382

- struct_ops: create and destroy a struct_ops map with 4 callbacks in a
  loop for 20 sec. Measure the bpf_map__attach_struct_ops() latency.

avg (us):

              before  after
  ----------  ------  ------
  16 vCPU     343     160
  32 vCPU     636     227
  64 vCPU     1322    381

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU     464     217
  32 vCPU     757     319
  64 vCPU     1769    464

- cbpf filter churn: cpus/2 processes attach a cBPF filter to 256 sockets
  and close them in a loop for 20 sec, while one more process attaches a
  filter every msec. Measure the setsockopt(SO_ATTACH_FILTER) latency of
  this once-per-msec process.

avg (us):

              before  after
  ----------  ------  ------
  16 vCPU     186     140
  32 vCPU     292     232
  64 vCPU     487     415

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU     554     184
  32 vCPU     2945    401
  64 vCPU     6762    988

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---

v3:

- Drop the cacheflush migration-fix patch, switch to Alexei's
  suggested code (Alexei)
- Squash into a single patch to avoid needless churn
- Recollect benchmark numbers

v2: https://lore.kernel.org/bpf/cover.1796919881.git.xukuohai@huaweicloud.com/

- Fix migration between isb and remote cpu synchronization (sashiko)
- Switch per-struct_ops IPI to per-page IPI for struct_ops (Alexei)
- Append benchmark numbers (Alexei)

v1: https://lore.kernel.org/bpf/cover.1796545068.git.xukuohai@huawei.com/

---
 arch/arm64/include/asm/text-patching.h |  3 ++-
 arch/arm64/kernel/patching.c           | 20 +++++++++++++++-----
 arch/arm64/net/bpf_jit_comp.c          | 15 +++++++++++++--
 include/linux/bpf.h                    |  5 +++++
 kernel/bpf/core.c                      |  8 ++++++++
 kernel/bpf/dispatcher.c                |  1 +
 6 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/text-patching.h b/arch/arm64/include/asm/text-patching.h
index 587bdb91ab7a..33d4ebe9686c 100644
--- a/arch/arm64/include/asm/text-patching.h
+++ b/arch/arm64/include/asm/text-patching.h
@@ -8,8 +8,9 @@ int aarch64_insn_read(void *addr, u32 *insnp);
 int aarch64_insn_write(void *addr, u32 insn);
 
 int aarch64_insn_write_literal_u64(void *addr, u64 val);
-void *aarch64_insn_set(void *dst, u32 insn, size_t len);
+void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len);
 void *aarch64_insn_copy(void *dst, void *src, size_t len);
+void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len);
 
 int aarch64_insn_patch_text_nosync(void *addr, u32 insn);
 int aarch64_insn_patch_text(void *addrs[], u32 insns[], int cnt);
diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
index 09f019c6547a..ab49656a808a 100644
--- a/arch/arm64/kernel/patching.c
+++ b/arch/arm64/kernel/patching.c
@@ -126,7 +126,7 @@ static void *__text_poke(text_poke_f func, void *addr, void *src, size_t len)
 	}
 	raw_spin_unlock_irqrestore(&patch_lock, flags);
 
-	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	caches_clean_inval_pou((uintptr_t)addr, (uintptr_t)addr + len);
 
 	return addr;
 }
@@ -144,14 +144,15 @@ static void text_poke_memset(void *dst, void *src, size_t patched, size_t len)
 }
 
 /**
- * aarch64_insn_copy - Copy instructions into (an unused part of) RX memory
+ * aarch64_insn_copy_nosync - Copy instructions into (an unused part of) RX memory
  * @dst: address to modify
  * @src: source of the copy
  * @len: length to copy
  *
  * Useful for JITs to dump new code blocks into unused regions of RX memory.
+ * The caller has to sync all CPUs before the new instructions can run.
  */
-noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
+noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
 {
 	/* A64 instructions must be word aligned */
 	if ((uintptr_t)dst & 0x3)
@@ -160,15 +161,24 @@ noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
 	return __text_poke(text_poke_memcpy, dst, src, len);
 }
 
+noinstr void *aarch64_insn_copy(void *dst, void *src, size_t len)
+{
+	dst = aarch64_insn_copy_nosync(dst, src, len);
+	if (dst)
+		kick_all_cpus_sync();
+	return dst;
+}
+
 /**
- * aarch64_insn_set - memset for RX memory regions.
+ * aarch64_insn_set_nosync - memset for RX memory regions.
  * @dst: address to modify
  * @insn: value to set
  * @len: length of memory region.
  *
  * Useful for JITs to fill regions of RX memory with illegal instructions.
+ * Other CPUs are not forced to refetch. Nothing is supposed to run there.
  */
-noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
+noinstr void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len)
 {
 	if ((uintptr_t)dst & 0x3)
 		return NULL;
diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 0b4c2d5601ea..09bc07f1e8f3 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -355,7 +355,7 @@ static void jit_fill_hole(void *area, unsigned int size)
 
 int bpf_arch_text_invalidate(void *dst, size_t len)
 {
-	if (!aarch64_insn_set(dst, AARCH64_BREAK_FAULT, len))
+	if (!aarch64_insn_set_nosync(dst, AARCH64_BREAK_FAULT, len))
 		return -EINVAL;
 
 	return 0;
@@ -3440,11 +3440,18 @@ bool bpf_jit_supports_arena_args(void)
 
 void *bpf_arch_text_copy(void *dst, void *src, size_t len)
 {
-	if (!aarch64_insn_copy(dst, src, len))
+	if (!aarch64_insn_copy_nosync(dst, src, len))
 		return ERR_PTR(-EINVAL);
 	return dst;
 }
 
+void bpf_arch_text_synchronize(void)
+{
+	/* The task may have migrated since the last text copy */
+	isb();
+	kick_all_cpus_sync();
+}
+
 u64 bpf_jit_alloc_exec_limit(void)
 {
 	return VMALLOC_END - VMALLOC_START;
@@ -4114,6 +4121,8 @@ void arch_free_bpf_trampoline(void *image, unsigned int size)
 
 int arch_protect_bpf_trampoline(void *image, unsigned int size)
 {
+	/* All trampolines of the image are copied and none of them runs yet */
+	bpf_arch_text_synchronize();
 	return 0;
 }
 
@@ -4147,6 +4156,8 @@ int arch_prepare_bpf_trampoline(struct bpf_tramp_image *im, void *ro_image,
 	if (ret)
 		goto out;
 	ret = prepare_trampoline(&ctx, im, tnodes, func_addr, m, &aaux, flags);
+	if (ret < 0)
+		goto out;
 
 	if (ret > 0 && validate_code(&ctx) < 0) {
 		ret = -EINVAL;
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index f475e4fe0aca..20af961a013c 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -4525,7 +4525,12 @@ int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
 void bpf_arch_poke_desc_update(struct bpf_jit_poke_descriptor *poke,
 			       struct bpf_prog *new, struct bpf_prog *old);
 
+/*
+ * Other CPUs may still hold old insns after bpf_arch_text_copy().
+ * Call bpf_arch_text_synchronize() once before the new text can run.
+ */
 void *bpf_arch_text_copy(void *dst, void *src, size_t len);
+void bpf_arch_text_synchronize(void);
 int bpf_arch_text_invalidate(void *dst, size_t len);
 
 struct btf_id_set;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 29a5dc200028..3304c5d622c9 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -194,6 +194,10 @@ void bpf_prog_jit_attempt_done(struct bpf_prog *prog)
 
 	bpf_free_kfunc_tab(prog->aux->kfunc_tab);
 	prog->aux->kfunc_tab = NULL;
+
+	/* Once for the images of all subprogs */
+	if (prog->jited)
+		bpf_arch_text_synchronize();
 }
 
 /* The jit engine is responsible to provide an array
@@ -4099,6 +4103,10 @@ void * __weak bpf_arch_text_copy(void *dst, void *src, size_t len)
 	return ERR_PTR(-ENOTSUPP);
 }
 
+void __weak bpf_arch_text_synchronize(void)
+{
+}
+
 int __weak bpf_arch_text_invalidate(void *dst, size_t len)
 {
 	return -ENOTSUPP;
diff --git a/kernel/bpf/dispatcher.c b/kernel/bpf/dispatcher.c
index 79f0c222c583..a49c3d3a1bcd 100644
--- a/kernel/bpf/dispatcher.c
+++ b/kernel/bpf/dispatcher.c
@@ -121,6 +121,7 @@ static void bpf_dispatcher_update(struct bpf_dispatcher *d, int prev_num_progs)
 			return;
 		if (IS_ERR(bpf_arch_text_copy(new, tmp, PAGE_SIZE / 2)))
 			return;
+		bpf_arch_text_synchronize();
 	}
 
 	__BPF_DISPATCHER_UPDATE(d, new ?: (void *)&bpf_dispatcher_nop_func);
-- 
2.43.0

