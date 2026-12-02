Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178478;
	b=pRfu7Urv8IWOJp14NsrObc3FMaws3app5Pk916NbDKiwRj93o7XyHodlMuaMbDL2LeLj
	 r/cWvoaxQTQcQwlL4gYEbwkwSfqRRH8OkFDd9c5F3SBjF94OC9VH+SahoJr6lwBnM94j5
	 4HRvzMPnAOl63o1V2m3pJf77YBY23FQ/SU8msvQJgpC8ZjMalbFVFldcdG6xI+qGFrJDv
	 YQdwvPBOmhk8yhxi/vNSJ6asV4fHWk/Z5fehnXS+D27gehXy4lX3KbEGFlgNVcMlz0CVS
	 9zE/ZI7lIO8Vm4EqgkyR917MQuG4i8eqd9CMj70IWLz3JFO5tuLuvFm8ZlbS5cnazhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178478;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=bue1ZScmwT0U1RKsiJTHeIDLoyMcr4RbrUPbQVtKSO4=;
	b=aBqPRq69E6jyDIKhIXa/FPf6rfdn1nGU7zZdIvVu+aEwpKecU/Z/0S7Cx9jwhIsh1dYj
	 +5mncM3hxY7Ecy9NeW2j5sOPXET1rgi8M3RH0yd57bOFIBw1TgbnFjBUnE/cLkaSYnYql
	 9mZPrWZFMIcQV028X2e2digTklgqT4KbklLycFGineWcw0ivyRhpZHO4/m3fNXo8viljn
	 ypz5MO6ctm/mrkeWjrdAl4z5zgrYe5IONJx2/DinaJ7EtQPmhytRGePe3dFbzDKk4vG4U
	 3gTCYAxl07vKMaMJtDfUsnf7+40yaYaqGgZbnrVrWY5dzOc4xMDfkmYieUNJWwxxJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2C9606A322;
	Wed,  2 Dec 2026 02:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jfM9Q0WHzz1ycn;
	Wed,  2 Dec 2026 10:27:38 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.252])
	by mail.maildlp.com (Postfix) with ESMTP id 7A2DF40576;
	Wed,  2 Dec 2026 10:27:53 +0800 (CST)
Received: from ultra.huawei.com (unknown [10.90.53.71])
	by APP3 (Coremail) with UTF8SMTPA id _Ch0CgCHjP8ngg9rQwEQGg--.2592S4;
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
Subject: [PATCH bpf-next v2 2/4] riscv, bpf: Reuse tailcall epilogue across tailcall sites
Date: Wed,  2 Dec 2026 02:32:35 +0000
Message-Id: <20261202023237.3775024-3-pulehui@huaweicloud.com>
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
X-CM-TRANSID:_Ch0CgCHjP8ngg9rQwEQGg--.2592S4
X-Coremail-Antispam: 1UD129KBjvJXoWxuFyUur1fAFWfZw1xWw48WFg_yoWrCrWkpF
	WUKwn3CrZYqF1IgF9rJFWDXr1akw4qva43Gr1UC3yFkanFqrWkW3WFk34Y9ry5ury8WrWr
	XFZ8Kr1fu3WkA37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmY14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS
	0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2
	IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0
	Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kIc2
	xKxwCY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjTRNiSHDUUUU
X-CM-SenderInfo: psxovxtxl6x35dzhxuhorxvhhfrp/

From: Pu Lehui <pulehui@huawei.com>

Currently, the RV64 BPF JIT emits a full tailcall epilogue inline at
every bpf_tail_call() site. For programs with multiple tailcalls,
duplicating the register restoration and stack unwinding sequences
bloats the JIT image.

Emit the tailcall epilogue only at the first bpf_tail_call() site and
record its offset in ctx->tc_epilog_off, then have subsequent tailcall
sites jump to it after loading the target address. Keeping the normal
epilogue separate preserves ret (jr ra) for hardware return address
stack (RAS) prediction and avoids extra instructions on the normal exit
path. Also rename the fixed_addr parameter of emit_jump_and_link() and
emit_call() to can_relax to better reflect its meaning.

Tested with synthetic programs containing 10 and 100 distinct
bpf_tail_call() sites on RV64 (with RVC enabled):

  Program       Before      After       Savings
  tailcall_10   1368 B      1272 B      -96 B   (-7.02%)
  tailcall_100  11816 B     10800 B     -1016 B (-8.60%)

Signed-off-by: Pu Lehui <pulehui@huawei.com>
---
 arch/riscv/net/bpf_jit.h        |  1 +
 arch/riscv/net/bpf_jit_comp64.c | 19 +++++++++++++++----
 arch/riscv/net/bpf_jit_core.c   |  2 ++
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/net/bpf_jit.h b/arch/riscv/net/bpf_jit.h
index 3603bbfcb120..28f024b5f722 100644
--- a/arch/riscv/net/bpf_jit.h
+++ b/arch/riscv/net/bpf_jit.h
@@ -86,6 +86,7 @@ struct rv_jit_context {
 	int stack_size;
 	int tcc_offset;
 	int stack_arg_sz;
+	int tc_epilog_off;
 	u64 arena_vm_start;
 	u64 user_vm_start;
 };
diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index dfea7d24155e..1846d0a6e030 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -25,6 +25,9 @@
 #define RV_REG_TCC RV_REG_T5
 #define RV_REG_ARENA RV_REG_S7 /* For storing arena_vm_start */
 
+static int emit_jump_and_link(u8 rd, s64 rvoff, bool can_relax,
+			      struct rv_jit_context *ctx);
+
 static const int regmap[] = {
 	[BPF_REG_0] =	RV_REG_T6,
 	[BPF_REG_1] =	RV_REG_A0,
@@ -380,6 +383,14 @@ static int emit_bpf_tail_call(int insn, struct rv_jit_context *ctx)
 	if (is_12b_check(off, insn))
 		return -1;
 	emit_ld(RV_REG_T3, off, RV_REG_T2, ctx);
+
+	/* reuse the tailcall epilogue emitted at the first site */
+	if (ctx->tc_epilog_off) {
+		off = ninsns_rvoff(ctx->tc_epilog_off - ctx->ninsns);
+		return emit_jump_and_link(RV_REG_ZERO, off, true, ctx);
+	}
+
+	ctx->tc_epilog_off = ctx->ninsns;
 	__build_epilogue(true, ctx);
 	return 0;
 }
@@ -405,12 +416,12 @@ static void init_regs(u8 *rd, u8 *rs, const struct bpf_insn *insn,
 		*rs = bpf_to_rv_reg(insn->src_reg, ctx);
 }
 
-static int emit_jump_and_link(u8 rd, s64 rvoff, bool fixed_addr,
+static int emit_jump_and_link(u8 rd, s64 rvoff, bool can_relax,
 			      struct rv_jit_context *ctx)
 {
 	s64 upper, lower;
 
-	if (rvoff && fixed_addr && is_21b_int(rvoff)) {
+	if (can_relax && rvoff && is_21b_int(rvoff)) {
 		emit(rv_jal(rd, rvoff >> 1), ctx);
 		return 0;
 	} else if (in_auipc_jalr_range(rvoff)) {
@@ -431,7 +442,7 @@ static bool is_signed_bpf_cond(u8 cond)
 		cond == BPF_JSGE || cond == BPF_JSLE;
 }
 
-static int emit_call(u64 addr, bool fixed_addr, struct rv_jit_context *ctx)
+static int emit_call(u64 addr, bool can_relax, struct rv_jit_context *ctx)
 {
 	s64 off = 0;
 	u64 ip;
@@ -445,7 +456,7 @@ static int emit_call(u64 addr, bool fixed_addr, struct rv_jit_context *ctx)
 		off = addr - ip;
 	}
 
-	return emit_jump_and_link(RV_REG_RA, off, fixed_addr, ctx);
+	return emit_jump_and_link(RV_REG_RA, off, can_relax, ctx);
 }
 
 static inline void emit_kcfi(u32 hash, struct rv_jit_context *ctx)
diff --git a/arch/riscv/net/bpf_jit_core.c b/arch/riscv/net/bpf_jit_core.c
index 91b14945d3f2..5efada7b081a 100644
--- a/arch/riscv/net/bpf_jit_core.c
+++ b/arch/riscv/net/bpf_jit_core.c
@@ -22,6 +22,8 @@ static int build_body(struct rv_jit_context *ctx, bool extra_pass, int *offset)
 	const struct bpf_prog *prog = ctx->prog;
 	int i;
 
+	/* reset per-pass tailcall epilogue offset */
+	ctx->tc_epilog_off = 0;
 	for (i = 0; i < prog->len; i++) {
 		const struct bpf_insn *insn = &prog->insnsi[i];
 		int start_ninsns = ctx->ninsns;
-- 
2.34.1

