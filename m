Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921849;
	b=O4S5uVhSWcV9Ub5cCoS4dewQwVgkOkTb8iFnyDa0Rg5/JzpiUHrArOItAkUmTJ1nvKoL
	 7ccj6csAuZL/vVVw0QHmwGQfi35tr/3gObHjKNHQji2pdy280LMOjmcKYl63HCcYk8/Kb
	 y3xMKXPx68y4oAfOcFMO+xfAKSVx5YyEKkNBhgQZDm7rzcLbFo9rxdQHglSHiDeIdobOe
	 Uzl1fh4BAiGEHKsIRzemQf7aWbJuUUTsm1mgPf8VSryXXMP8tv6YCXb2R6ZSB1RrbZQWz
	 Y1Jw1dPPpZ1FH1ZnmkdiWMTs3WvBQRWerpHjSBW1Yj6+DTTLj4L75rlAk4uRZMzPtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921849;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EO2jd5T+CjpPtB2LW+KxOjX+aljMo2MsxZBE5Gin4XQ=;
	b=ExJ70Lwzxn8GjJyTpKXOu1NpB0wtw353DwfRGMbAa0c2kcumx/BpvKs34R6HeAaIulMs
	 Z0qIJR7mgOPoFcX+U7zv/Kso3sXJvC0Ut6NCSwJ7ZZN7/G6hma1xqvnv6yHHhjrAVkD5v
	 h1ri+lBz4pneNxT5A44gVCMzIwYAO4HWG7mGr0WNgQdGKIog9MihpeMmUtYGqldstNWDU
	 BVer0x6MwCmBKMuY/cqVySexPajCDKNy9ZUNIQUo5EMRIsy9fVuimnz8JoA2hx/gYeTBk
	 ph/FeyvSFPXurEz6SI7GB/Zi9UG8TEynFPqyCWbarP1e0x1l8s7Mp6MNa1dqdUu1m0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC522606A33E;
	Thu, 10 Dec 2026 16:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC522606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jlf4Z5FJ8z1c1mB;
	Fri, 11 Dec 2026 00:56:46 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 3ADEA40574;
	Fri, 11 Dec 2026 00:57:19 +0800 (CST)
Received: from localhost.huawei.com (unknown [10.67.174.243])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgD3LZXt2RprosU8Ag--.18013S5;
	Fri, 11 Dec 2026 00:57:18 +0800 (CST)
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
	Mark Rutland <mark.rutland@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Barry Song <baohua@kernel.org>
Subject: [PATCH bpf-next v2 3/3] bpf, arm64: Remove instruction sync when invalidating freed image
Date: Thu, 10 Dec 2026 16:29:59 +0000
Message-ID: <ab1180edf5f7b1292ad730016ad70ad5324e3279.1796919881.git.xukuohai@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgD3LZXt2RprosU8Ag--.18013S5
X-Coremail-Antispam: 1UD129KBjvJXoWxZFykCF1fKF45Wr4fWFyUZFb_yoWrCF1kpF
	nIvwn3Jr48Wr4UJF93Jw4UXr1rtanIgry3XryDWay0yF15Ary5GF1rKF1Iyay5Aryjkr4Y
	vryq9ry3XFyUJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUWw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ew
	Av7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY
	6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14
	v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jx
	CztUUUUU=
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/

From: Xu Kuohai <xukuohai@huawei.com>

bpf_arch_text_invalidate() fills a freed image with break instructions
and broadcasts instruction sync IPIs. The IPI is not needed since the
freed image is not used by anyone before it is reallocated, and the
reallocation path broadcasts its own sync IPI, so remove this
unnecessary IPI on the free path.

IPI broadcasts before and after this patch:

                                before             after
  ----------------------------  -----------------  -----------------
  load a prog with N subprogs   1                  1
  free it                       N                  0
  struct_ops map with M progs   1 per image page   1 per image page
  update of a trampoline        1                  1

N includes the main function.

Benchmarked the following cases on arm64 KVM guests with 16, 32 and 64
vCPUs, latency in usecs,

- prog load: load and close a socket-filter program with 64 subprogs in a
  in a loop for 20 sec. Measure the bpf_prog_load() syscall latency.

avg (us), lower is better:

              before  after
  ----------  ------  ------
  16 vCPU       6702    5449
  32 vCPU       7328    5474
  64 vCPU       7454    5657

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU      15964   10040
  32 vCPU      17398   13745
  64 vCPU      17317   14333

- struct_ops: create and destroy a struct_ops map with 4 callbacks in a
  loop for 20 sec. Measure the bpf_map__attach_struct_ops() latency.

avg (us):

              before  after
  ----------  ------  ------
  16 vCPU        168     158
  32 vCPU        231     236
  64 vCPU        395     395

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU        260     216
  32 vCPU        319     326
  64 vCPU        493     480

Removing the free-path IPI does not affect the struct_ops test latency,
since the progs are freed after the detach, outside the timed region. The
numbers are unchanged, as expected.

- cbpf filter churn: cpus/2 processes attach a cBPF filter to 256 sockets
  and close them in a loop for 20 sec, while one more process attaches a
  filter every msec. Measure the setsockopt(SO_ATTACH_FILTER) latency of
  this once-per-msec process.

avg (us):

              before  after
  ----------  ------  ------
  16 vCPU        187     143
  32 vCPU        294     242
  64 vCPU        446     415

p99 (us):

              before  after
  ----------  ------  ------
  16 vCPU        498     207
  32 vCPU       3292     679
  64 vCPU       4618    1102

Signed-off-by: Xu Kuohai <xukuohai@huawei.com>
---
 arch/arm64/include/asm/text-patching.h | 2 +-
 arch/arm64/kernel/patching.c           | 4 ++--
 arch/arm64/net/bpf_jit_comp.c          | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/text-patching.h b/arch/arm64/include/asm/text-patching.h
index cdec93e57377..33d4ebe9686c 100644
--- a/arch/arm64/include/asm/text-patching.h
+++ b/arch/arm64/include/asm/text-patching.h
@@ -8,7 +8,7 @@ int aarch64_insn_read(void *addr, u32 *insnp);
 int aarch64_insn_write(void *addr, u32 insn);
 
 int aarch64_insn_write_literal_u64(void *addr, u64 val);
-void *aarch64_insn_set(void *dst, u32 insn, size_t len);
+void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len);
 void *aarch64_insn_copy(void *dst, void *src, size_t len);
 void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len);
 
diff --git a/arch/arm64/kernel/patching.c b/arch/arm64/kernel/patching.c
index 82706c6e4b3a..8a12204d9ffe 100644
--- a/arch/arm64/kernel/patching.c
+++ b/arch/arm64/kernel/patching.c
@@ -190,12 +190,12 @@ noinstr void *aarch64_insn_copy_nosync(void *dst, void *src, size_t len)
  *
  * Useful for JITs to fill regions of RX memory with illegal instructions.
  */
-noinstr void *aarch64_insn_set(void *dst, u32 insn, size_t len)
+noinstr void *aarch64_insn_set_nosync(void *dst, u32 insn, size_t len)
 {
 	if ((uintptr_t)dst & 0x3)
 		return NULL;
 
-	return __text_poke(text_poke_memset, dst, &insn, len, true);
+	return __text_poke(text_poke_memset, dst, &insn, len, false);
 }
 
 int __kprobes aarch64_insn_patch_text_nosync(void *addr, u32 insn)
diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index cf95f6e74411..4082e092b1fd 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -356,7 +356,7 @@ static void jit_fill_hole(void *area, unsigned int size)
 
 int bpf_arch_text_invalidate(void *dst, size_t len)
 {
-	if (!aarch64_insn_set(dst, AARCH64_BREAK_FAULT, len))
+	if (!aarch64_insn_set_nosync(dst, AARCH64_BREAK_FAULT, len))
 		return -EINVAL;
 
 	return 0;
-- 
2.43.0

