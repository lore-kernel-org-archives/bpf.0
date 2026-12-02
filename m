Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178478;
	b=q+l/W5Z28k8FoXjpJNwD/bufDY6J+fqKVZJ0VFc3uukpLrA4txxe7MykkYECTqQZjFK8
	 Wh1NxY24YZa5xLXZOIKSkG7/qUH8Iy3euCCIStjpTaP0ybXTeMgMUN7LiC8DTZxFZBxwA
	 4Pqk8J72nLfeZcrWHs3AczFoY9H+7+5+sf06/L3sIUtn1lwBm3EQuuqzPQVi4Igdhceea
	 umfOdBwn5SyWqXrpKpkd7Ci1QmRT0LI2aZirNsNE+zBJDDMkWTrlCngo+cKK3jyhR7MTn
	 Sa99KM0eDINreoSHOqu05xUTesF3qh/X4k45hDBcaffpvdeynUbh2Oj5qXCCv4Ivo1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178478;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=tKKNIyDSiFau8VC98C+uKdhJq0oq7FXB9lBhOSizcn4=;
	b=O40m8XVTnkaApMi9ig+mSdHr/slBc/7bNK04KU0T2+EKwvPcGWytjss+icgfSnB3oicu
	 5kQTOz9lkSjnBT+GuOjn6BDzQPrD3NJifvXXvO1oA3G0QpNVvM6hWkXIfqeruwngXeI4s
	 ZlR4NBbsXIGab659cQX4lv5ao6AN99NMZRjExL/em23zoqOoOPw3fV/MWtQv3ePyd5aPz
	 SI8vnke3c7yyMWzDDhRCQ430mxs3MBFc/jQcTIcA6h0SsUCqNpYxK7iRFIDbNUMIC9PXb
	 BITK7wYVmzMTjlzoSj//1CRFfRNIgPZdnqWeW4yG8TMN49+HwLNKtxsKiAa0Yduh2Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3066C606A327;
	Wed,  2 Dec 2026 02:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3066C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jfM9N5B73z1c1Jc;
	Wed,  2 Dec 2026 10:27:36 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.252])
	by mail.maildlp.com (Postfix) with ESMTP id A88A64056E;
	Wed,  2 Dec 2026 10:27:53 +0800 (CST)
Received: from ultra.huawei.com (unknown [10.90.53.71])
	by APP3 (Coremail) with UTF8SMTPA id _Ch0CgCHjP8ngg9rQwEQGg--.2592S6;
	Wed, 02 Dec 2026 10:27:53 +0800 (CST)
From: Pu Lehui <pulehui@huaweicloud.com>
To: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Pu Lehui <pulehui@huawei.com>,
	Pu Lehui <pulehui@huaweicloud.com>
Subject: [PATCH bpf-next v2 4/4] riscv, bpf: Remove arch_bpf_trampoline_skip
Date: Wed,  2 Dec 2026 02:32:37 +0000
Message-Id: <20261202023237.3775024-5-pulehui@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202023237.3775024-1-pulehui@huaweicloud.com>
References: <20261202023237.3775024-1-pulehui@huaweicloud.com>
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
X-CM-TRANSID:_Ch0CgCHjP8ngg9rQwEQGg--.2592S6
X-Coremail-Antispam: 1UD129KBjvJXoW7Zw4Uur48GFy8Jr1fZrWkJFb_yoW8KrWkpF
	sxCrsxArWDXr48XFn2qa18Xr15t3yvgF17JrWvkay0yay2vr98tFWvkwn0vr9YkFW8Cr1a
	vFZ09asxZw1DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmq14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F
	4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE
	3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2I
	x0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8
	JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2Y2
	ka0xkIwI1lc7CjxVAaw2AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIY
	CTnIWIevJa73UjIFyTuYvjTRNdb1DUUUU
X-CM-SenderInfo: psxovxtxl6x35dzhxuhorxvhhfrp/

From: Pu Lehui <pulehui@huawei.com>

Now that the preceding commit extends bpf_arch_text_poke() to cover the
functionality of arch_bpf_trampoline_skip(), the RV64-specific
implementation is redundant. Remove it in favor of the generic weak
implementation which calls bpf_arch_text_poke().

Also align the skip nop in invoke_bpf_prog() to 4 bytes with c.nop when
RVC is enabled, as bpf_arch_text_poke() requires 4-byte alignment for
atomic single-instruction patching.

Signed-off-by: Pu Lehui <pulehui@huawei.com>
---
 arch/riscv/net/bpf_jit_comp64.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index ac655db5239f..7d15617aee1b 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -10,7 +10,6 @@
 #include <linux/filter.h>
 #include <linux/memory.h>
 #include <linux/smp.h>
-#include <linux/stop_machine.h>
 #include <asm/text-patching.h>
 #include <asm/cfi.h>
 #include <asm/percpu.h>
@@ -918,24 +917,6 @@ static int gen_poke_insn(void *target, void *ip, void *plt_slot, u32 *insn,
 	return 0;
 }
 
-int arch_bpf_trampoline_skip(void *nop, void *target)
-{
-	u32 old_insn = rv_nop();
-	u32 new_insn = rv_jal(RV_REG_ZERO, (target - nop) >> 1);
-	int ret;
-
-	if (memcmp(nop, &old_insn, sizeof(old_insn)))
-		return -EFAULT;
-
-	cpus_read_lock();
-	mutex_lock(&text_mutex);
-	ret = patch_text(nop, &new_insn, sizeof(new_insn));
-	mutex_unlock(&text_mutex);
-	cpus_read_unlock();
-
-	return ret;
-}
-
 int bpf_arch_text_poke(void *ip, enum bpf_text_poke_type old_t,
 		       enum bpf_text_poke_type new_t, void *old_addr,
 		       void *new_addr)
@@ -1083,8 +1064,12 @@ static int invoke_bpf_prog(struct bpf_tramp_image *im, struct bpf_tramp_node *no
 	int ret, branch_off;
 	struct bpf_prog *p = node->link->prog;
 	int cookie_off = offsetof(struct bpf_tramp_run_ctx, bpf_cookie);
-	void *skip = ctx->ro_insns + ctx->ninsns;
+	void *skip;
 
+	/* make sure skip address is 4-byte aligned */
+	if (rvc_enabled() && (ninsns_rvoff(ctx->ninsns) & 2))
+		emitc(rvc_nop(), ctx);
+	skip = ctx->ro_insns + ctx->ninsns;
 	/* nop, patched to a jal over this prog when it is detached */
 	emit(rv_nop(), ctx);
 
-- 
2.34.1

