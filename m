Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002723;
	b=nBNSzsY51jeK8z1CPHxSNLiDhrlYZqVM0Fec/vy0MeNlTzbfDct2SS1JIvVdc+0TOkU4
	 AiUqnIo8jOv3hny5HmsE4wxYrs+ZtYfBtyI/j8u4DT9DApOeVOkhnIUcwtJuqpqq1tiVz
	 wyCHwbJq63SSorsVgKYjctkvmIZSoraBCbS4Cv5JrmOha6mzcXCrD8SnM1UQWL6tirrkf
	 Uwh5nttvQPQ9rF5OVVTPEtuVnH5m6VhOxnS4GGC40NMqxyM8d34uB9yW0iG4kfnyl6XH3
	 rt4aZMFT4RttKLCXgzobm+wMe+Z5fWTdtCnQGLJ0OGhpTjNJ7Ji++Je1wjGnXkVG8bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7zerwG8VRmhUyblDOET/vkeNWKe9iz8gsitKmjXYtLs=;
	b=WwsyaJox5aSdXPNYMQKJEdkqoNeK9qc3xICq5e564MLPK3do1XoCHrvzIYANx4z6s58z
	 zd5bKkia8fJaKXvTTaRWLryOSPlp5PIxa0mgBBVOvK9Q/HgGKf/X2C7ZQuss22pakluxD
	 znOETWd87No7bLdm6yMecY41PBLd+BpfYRMOBfTlN/FnzcFt8FqPg+zv/39Xsablrd8i7
	 A0U9fjKaE0yiaYf0u8xO3k0JbfjmWLfXI5BEztPqwklhCLUDRvN8+0AfPZljCvOHa6mu+
	 GPfNaOviW9mVGle5VthBRRbewFl6cdXdn28wc6Cdi3ooedpd8OsCjMjOPsAU3mclGvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StOyihLl;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EB2606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EB2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StOyihLl
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso868458f8f.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002720; x=1798607520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zerwG8VRmhUyblDOET/vkeNWKe9iz8gsitKmjXYtLs=;
        b=StOyihLllYY+0WHmIeMmfR4WVp9J82MTCBLZVmKBd4dJTGAHx3kSl91p1TMtKGDq0E
         HpdpejCxvhfNhBe16fpkAeFKI7KfpYZcT6YCPKegVdcpOEAhPDzpHmECpIJoMzhTljLi
         lxm6xlKTv+cJHOvK6lBU+i0myqjVscSv0ulND5QUaK8bZnUI0D6mm9gp9t/C3EPfzauD
         8dbmSX+i1eyU2FwEBtaI/YWlCZB2/ogDfoSC+bFXoSLnmwUFzAGiFda7K8CU+WWT82Q3
         qQDM0a9HBGuisiGPYhYt1hZXyE8KXJNPPFWdgPDygRs8XehmCxORWKRRWQsuCx2m3KNU
         /21A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002720; x=1798607520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zerwG8VRmhUyblDOET/vkeNWKe9iz8gsitKmjXYtLs=;
        b=21++Sjs9YKqxLK6jPna8sEWp/AzjX/lSemmfK3BUbYtpzyoOXP3Ib2uw4IguWJTUC1
         Dhx00bqjgeQunESOO0CEsIr2Z5ngm5KJYDspb9JHb30jz2CGkaIdAJ0ZEWKpJ8lz/aB3
         xFCDNOme1k9hxr8grTmDpQC9KqKNMs4L7veTpQAFVZ9atICmGtJu+sE9SkrvzbuS3qTJ
         aqyJKNRFhMzdIBKpptp4E+St146ORSK8D7zpSL5xtUdrH5MqbzyEbYDp3YYs4EM4A4Uy
         LYRmsqv8U7qGvDWE3LXTfV/JYg50mQEynbSAZQztvs4xcEt2FwIUBZDRp9wMXZGrgokM
         M5jw==
X-Gm-Message-State: AB4q+uHS6nvNYUfAb32yNuANP244+ySqRht3Zb7oe/eK/sc54npuxDi5
	Z/e6rLnJaorhXuKU9FiFF08Qbt1dBZOo6ewOsSulec0Wd3QyUbfhHp0chaqM12IMw5k=
X-Gm-Gg: AZFdTZcVAm5u7NrYSE37vlQ/AwzoMSijzP9kevHr7YT3vmZjunuPb0FTGK2r5It3U+I
	VNcHDhIQ1XZskRR7M12GMiDui8RVUjrpCSb7mNmlqj8IQ/37D++z7q679qqlHvNEO39KeTukAKh
	PJeNp/s9nu+P/eON9bQOfccUv6PwH8bA5oWBkU7b+xBE4ni4NWClxUKF6rQvbWjKCi78CTdtm+Q
	qz3l8jKJ/UFCN8AoBYV+vEeHwnB1EbAf/g+6cPKmfoQgaNIbc4iZnzidUvMZSD8VyqtowS57z2c
	611vgcxH28oSS1+m8jloYOxCL3Z8YMvri+unFTy2dehRd/MuDXfuUlDakNDZEIzvjLOI0vXxBrR
	LEXA64OAEFza1ckl26HLyZkFAXaLfqxup9vRHPznbLViqYCFsHUKhC0UqvLcuvYz++CUoP1I7eQ
	igZRh48Nh/gPe81tTzvBALjJy9vh0Hal1NDEp3DfaMT1RJlMKSGgzHb1bxkim+Vk1MfsqZT7Wji
	LP1s++IGhmUXr/esPN0zpEuabKJqM+v+CWu6CP3Bd399tjYMZ+j2IpmHKmZBSKIBPQE4NdZii/o
	ybXsIUUIeXdwb6RGM9o89F3hV3tdpBGqyl6MOuSq5i241zFSe8RuJU1rLaqavGwQvJj4dyWy3IT
	N/+2V7s6AMRUOBS13LonMn6p44i+bRTzSBGcyXON2LtWQ32HfewYxSLc6cglu8ch9ktGPKjCWHW
	UG/n8zZ8JhXHG6lKbW2n8yMitvrVi+u2u3mRO3htYBDHRAQYRmWQCpwa/Ki3eTcsFJtWF30YXVO
	A3r4Vf3qb6qzSgySfIMEbYzthkLlhd0B28ekh2gjFDJjb5fKULJiXNa4A68aFW05jxIEgpet4+b
	BT28g7jTbw==
X-Received: by 2002:a5d:5f83:0:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4f00ddf4d7fmr7972438f8f.21.1798002720194;
        Tue, 22 Dec 2026 21:12:00 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:11:59 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 3/6] bpf: Finish instruction fixups before queuing edits
Date: Wed, 23 Dec 2026 07:10:28 +0200
Message-ID: <62ae0aa42ae478d4bfa0eda5c60ba012092c746e.1798001241.git.jorgeekratos@gmail.com>
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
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

Return a const pointer from the patch list for jump bookkeeping. Resolve
each helper call on a local instruction before queuing its prefix and
call. Preserve liveness and stack metadata when only the memory access
mode changes. A speculation barrier requires replacing the queued tail.

Coalesce forward edits, including map and BTF references, CO-RE
relocations, helper calls and dead code. Flush before reading a repeated
or out-of-order relocation. Propagate copy failures to the loader.

Signed-off-by: nullKratos <jorgeekratos@gmail.com>
---
 include/linux/bpf_verifier.h |  18 +-
 kernel/bpf/check_btf.c       |  23 +-
 kernel/bpf/const_fold.c      |  12 +-
 kernel/bpf/core.c            |   6 +-
 kernel/bpf/fixups.c          | 414 ++++++++++++++++++-----------------
 kernel/bpf/verifier.c        |  76 ++++---
 6 files changed, 300 insertions(+), 249 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 1f0016f84670e3bac664404cd1349c0d6ea63bb9..58dbd22ff70ad72f52ef0582474a96adde05c609 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1896,9 +1896,9 @@ static inline bool bpf_patch_image_deleted(const struct bpf_patch_image *img, u3
 	return off < img->cnt && img->new_off[off] == img->new_off[off + 1];
 }
 
-struct bpf_insn *__bpf_patch_list_add(struct bpf_patch_list *pl,
-				      const struct bpf_prog *prog, u32 off,
-				      const struct bpf_insn *patch, u32 len);
+const struct bpf_insn *__bpf_patch_list_add(struct bpf_patch_list *pl,
+					    const struct bpf_prog *prog, u32 off,
+					    const struct bpf_insn *patch, u32 len);
 int __bpf_patch_list_del(struct bpf_patch_list *pl, const struct bpf_prog *prog,
 			 u32 off);
 int __bpf_patch_list_insert(struct bpf_patch_list *pl, const struct bpf_prog *prog,
@@ -3265,10 +3265,10 @@ int bpf_check_attach_btf_id_multi(struct bpf_verifier_log *log, struct btf *btf,
 void bpf_clear_insn_aux_data(struct bpf_verifier_env *env, int start, int len);
 int bpf_remove_fastcall_spills_fills(struct bpf_verifier_env *env);
 int bpf_optimize_bpf_loop(struct bpf_verifier_env *env);
-void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env);
+int bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env);
 int bpf_opt_remove_dead_code(struct bpf_verifier_env *env);
 int bpf_opt_remove_nops(struct bpf_verifier_env *env);
-void bpf_lower_cast_mov(struct bpf_verifier_env *env);
+int bpf_lower_cast_mov(struct bpf_verifier_env *env);
 int bpf_insert_arena_stack(struct bpf_verifier_env *env);
 int bpf_opt_subreg_zext_lo32_rnd_hi32(struct bpf_verifier_env *env, const union bpf_attr *attr);
 int bpf_convert_ctx_accesses(struct bpf_verifier_env *env);
@@ -3278,13 +3278,13 @@ int bpf_fixup_call_args(struct bpf_verifier_env *env);
 int bpf_do_misc_fixups(struct bpf_verifier_env *env);
 int bpf_insn_def32(struct bpf_prog *prog, struct bpf_insn *insn);
 #ifdef CONFIG_BPF_SYSCALL
-struct bpf_insn *bpf_patch_list_add(struct bpf_verifier_env *env, u32 off,
-				    const struct bpf_insn *patch, u32 len);
+const struct bpf_insn *bpf_patch_list_add(struct bpf_verifier_env *env, u32 off,
+					  const struct bpf_insn *patch, u32 len);
 int bpf_patch_list_commit(struct bpf_verifier_env *env);
 void bpf_patch_list_free(struct bpf_verifier_env *env);
 #else
-static inline struct bpf_insn *bpf_patch_list_add(struct bpf_verifier_env *env, u32 off,
-						  const struct bpf_insn *patch, u32 len)
+static inline const struct bpf_insn *bpf_patch_list_add(struct bpf_verifier_env *env, u32 off,
+							const struct bpf_insn *patch, u32 len)
 {
 	return ERR_PTR(-EOPNOTSUPP);
 }
diff --git a/kernel/bpf/check_btf.c b/kernel/bpf/check_btf.c
index 79e079e907c9dae71bf705c60ca0376ddf360a79..3ccedc5752c2020c7e60793bdc3c342759385ebc 100644
--- a/kernel/bpf/check_btf.c
+++ b/kernel/bpf/check_btf.c
@@ -346,6 +346,7 @@ int bpf_check_core_relo(struct bpf_verifier_env *env,
 			bpfptr_t uattr)
 {
 	u32 i, nr_core_relo, ncopy, expected_size, rec_size;
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	struct bpf_core_relo core_relo = {};
 	struct bpf_prog *prog = env->prog;
 	const struct btf *btf = prog->aux->btf;
@@ -376,6 +377,9 @@ int bpf_check_core_relo(struct bpf_verifier_env *env,
 	 * relocation record one at a time.
 	 */
 	for (i = 0; i < nr_core_relo; i++) {
+		struct bpf_insn patch[2];
+		u32 off, cnt;
+
 		/* future proofing when sizeof(bpf_core_relo) changes */
 		err = bpf_check_uarg_tail_zero(u_core_relo, expected_size, rec_size);
 		if (err) {
@@ -401,13 +405,26 @@ int bpf_check_core_relo(struct bpf_verifier_env *env,
 			break;
 		}
 
-		err = bpf_must_abort() ? -EINTR :
-		      bpf_core_apply(&ctx, &core_relo, i, &prog->insnsi[core_relo.insn_off / 8]);
+		/* A relocation can update both halves of a 64-bit load. */
+		off = core_relo.insn_off / sizeof(*patch);
+		/* Relocations can repeat or arrive out of order. Read the latest pair. */
+		if (off < batch.start + batch.cnt) {
+			err = bpf_prog_flush_insns(prog, &batch);
+			if (err)
+				return err;
+		}
+		cnt = prog->insnsi[off].code == (BPF_LD | BPF_IMM | BPF_DW) ? 2 : 1;
+		if (cnt > prog->len - off)
+			return -EINVAL;
+		memcpy(patch, prog->insnsi + off, cnt * sizeof(*patch));
+		err = bpf_must_abort() ? -EINTR : bpf_core_apply(&ctx, &core_relo, i, patch);
+		if (!err)
+			err = bpf_prog_queue_insns(prog, &batch, off, patch, cnt);
 		if (err)
 			break;
 		bpfptr_add(&u_core_relo, rec_size);
 	}
-	return err;
+	return err ?: bpf_prog_flush_insns(prog, &batch);
 }
 
 int bpf_prepare_btf_info(struct bpf_verifier_env *env,
diff --git a/kernel/bpf/const_fold.c b/kernel/bpf/const_fold.c
index 2a5f15d22474bd5027f2aa5ecb347d3abf0b49bf..9000e4b7da777ae5f39eafd9e908b540b4af410b 100644
--- a/kernel/bpf/const_fold.c
+++ b/kernel/bpf/const_fold.c
@@ -365,17 +365,19 @@ static int eval_const_branch(u8 opcode, u64 dst_val, u64 src_val)
  */
 int bpf_prune_dead_branches(struct bpf_verifier_env *env)
 {
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	struct bpf_insn_aux_data *insn_aux = env->insn_aux_data;
 	struct bpf_insn *insns = env->prog->insnsi;
 	int insn_cnt = env->prog->len;
 	bool changed = false;
-	int i;
+	int i, err;
 
 	for (i = 0; i < insn_cnt; i++) {
 		struct bpf_insn_aux_data *aux = &insn_aux[i];
 		struct bpf_insn *insn = &insns[i];
 		u8 class = BPF_CLASS(insn->code);
 		u64 dst_val, src_val;
+		struct bpf_insn jump;
 		int taken;
 
 		if (!bpf_insn_is_cond_jump(insn->code))
@@ -412,12 +414,18 @@ int bpf_prune_dead_branches(struct bpf_verifier_env *env)
 			bpf_log(&env->log, "Unknown conditional jump %x\n", insn->code);
 			return -EFAULT;
 		}
-		*insn = BPF_JMP_A(taken ? insn->off : 0);
+		jump = BPF_JMP_A(taken ? insn->off : 0);
+		err = bpf_prog_queue_insns(env->prog, &batch, i, &jump, 1);
+		if (err)
+			return err;
 		changed = true;
 	}
 
 	if (!changed)
 		return 0;
+	err = bpf_prog_flush_insns(env->prog, &batch);
+	if (err)
+		return err;
 	/* recompute postorder, since CFG has changed */
 	kvfree(env->cfg.insn_postorder);
 	env->cfg.insn_postorder = NULL;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 1f3a9f503f3275e2424779ced6eca07ebc7d601a..0150156061d3dbb420ce21d92ad3d771cd729257 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -698,9 +698,9 @@ static int patch_insn_target(const struct bpf_patch_image *img, const struct bpf
  *
  * The caller sees to the order, to off < prog->len and to len > 0.
  */
-struct bpf_insn *__bpf_patch_list_add(struct bpf_patch_list *pl,
-				      const struct bpf_prog *prog, u32 off,
-				      const struct bpf_insn *patch, u32 len)
+const struct bpf_insn *__bpf_patch_list_add(struct bpf_patch_list *pl,
+					    const struct bpf_prog *prog, u32 off,
+					    const struct bpf_insn *patch, u32 len)
 {
 	struct bpf_insn_patch *p = pl->cnt ? &pl->patches[pl->cnt - 1] : NULL;
 	int err;
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 58c8cd02eb5049af39fe121a575519de6618cb56..9d914929dd12f12e42162c60b6878fa6316a0a3d 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -170,8 +170,8 @@ static int get_callee_stack_depth(struct bpf_verifier_env *env,
  * one moves nothing and is done right away in the program, unless 'off' has a
  * queued patch: the commit takes the insn from there.
  */
-struct bpf_insn *bpf_patch_list_add(struct bpf_verifier_env *env, u32 off,
-				    const struct bpf_insn *patch, u32 len)
+const struct bpf_insn *bpf_patch_list_add(struct bpf_verifier_env *env, u32 off,
+					  const struct bpf_insn *patch, u32 len)
 {
 	struct bpf_patch_list *pl = &env->patch_list;
 	struct bpf_insn_patch *p = pl->cnt ? &pl->patches[pl->cnt - 1] : NULL;
@@ -186,8 +186,11 @@ struct bpf_insn *bpf_patch_list_add(struct bpf_verifier_env *env, u32 off,
 
 	if (len == 1 && (!p || off != p->off)) {
 		struct bpf_insn *insn = &env->prog->insnsi[off];
+		int err;
 
-		*insn = *patch;
+		err = bpf_prog_replace_insn(env->prog, off, *patch);
+		if (err)
+			return ERR_PTR(err);
 		env->insn_aux_data[off].zext_dst = bpf_insn_def32(env->prog, insn) >= 0;
 		/*
 		 * A non-memory accessing insn could have been replaced by a
@@ -849,7 +852,7 @@ static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)
 	const struct bpf_pad_plan *plan, *cancel_plan;
 	const struct bpf_subprog_info *sub;
 	const struct bpf_insn_patch *p;
-	struct bpf_insn *insn;
+	const struct bpf_insn *insn;
 	int i, s, pads, err;
 
 	for (s = 0; s < env->subprog_cnt; s++) {
@@ -918,7 +921,7 @@ static int retarget_may_gotos(struct bpf_verifier_env *env, const int *added)
 	struct bpf_patch_list *pl = &env->patch_list;
 	const struct bpf_subprog_info *sub;
 	const struct bpf_pad_plan *plan;
-	struct bpf_insn *insn;
+	const struct bpf_insn *insn;
 	int i, s;
 
 	for (s = 0; s < env->subprog_cnt; s++) {
@@ -1018,7 +1021,8 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 {
 	struct bpf_insn patch[2] = { BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, 0, 0, 0) };
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
-	struct bpf_insn *pads = NULL, *new, *insn;
+	struct bpf_insn *pads = NULL, *new;
+	const struct bpf_insn *insn;
 	const struct bpf_pad_plan *plan;
 	struct bpf_subprog_info *sub;
 	int i, s, cnt, err = 0;
@@ -1085,16 +1089,26 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 				if (plan->kind == BPF_SITE_FAULT && aux[i].fault_unwinds)
 					sub->fault_pad = cnt;
 				/* no call is made, see check_kfunc_call() */
-				if (plan->kind == BPF_SITE_THROW)
-					env->prog->insnsi[i] = BPF_RAW_INSN(BPF_JMP32 | BPF_JA, 0, 0, 0,
-									    cnt - i - 1);
+				if (plan->kind == BPF_SITE_THROW) {
+					err = bpf_prog_replace_insn(env->prog, i,
+								    BPF_JMP32_A(cnt - i - 1));
+					if (err)
+						goto out;
+				}
 			}
 		}
 		/* a pad calls no subprog but the exception callback, see emit_pad() */
-		for (insn = &env->prog->insnsi[i]; added[s] && i < sub[1].start; i++, insn++)
-			if (bpf_pseudo_call(insn))
-				insn->imm = env->subprog_info[env->exception_callback_subprog].start -
-					    i - 1;
+		for (insn = &env->prog->insnsi[i]; added[s] && i < sub[1].start; i++, insn++) {
+			struct bpf_insn call;
+
+			if (!bpf_pseudo_call(insn))
+				continue;
+			call = *insn;
+			call.imm = env->subprog_info[env->exception_callback_subprog].start - i - 1;
+			err = bpf_prog_replace_insn(env->prog, i, call);
+			if (err)
+				goto out;
+		}
 	}
 	err = insert_slot_stores(env, new, added);
 	err = err ?: insert_unwind_gotos(env, added);
@@ -1168,7 +1182,8 @@ static int emit_stack_check(struct bpf_insn *buf, int off)
 int bpf_insert_recursion_checks(struct bpf_verifier_env *env)
 {
 	struct bpf_subprog_info *si = env->subprog_info;
-	struct bpf_insn buf[24], nop = BPF_JMP_A(0), *insn;
+	struct bpf_insn buf[24], nop = BPF_JMP_A(0);
+	const struct bpf_insn *insn;
 	int s, n, jmp, bail, err;
 	bool found = false;
 
@@ -1257,7 +1272,7 @@ bool bpf_insn_is_cond_jump(u8 code)
 	return op != BPF_JA && op != BPF_EXIT && op != BPF_CALL;
 }
 
-void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
+int bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
 {
 	struct bpf_insn_aux_data *aux_data = env->insn_aux_data;
 	struct bpf_insn ja = BPF_JMP_IMM(BPF_JA, 0, 0, 0);
@@ -1265,7 +1280,7 @@ void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
 	struct bpf_insn *insn = env->prog->insnsi;
 	const int insn_cnt = env->prog->len;
 	bool unwinds, calls;
-	int i;
+	int i, err;
 
 	for (i = 0; i < insn_cnt; i++, insn++) {
 		unwinds = bpf_is_pad_goto(insn) && aux_data[i + 1 + bpf_jmp_offset(insn)].seen;
@@ -1277,7 +1292,9 @@ void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
 		 * Don't let the removal of dead code put something else there.
 		 */
 		if ((unwinds || (calls && !env->bypass_spec_v1)) && !aux_data[i + 1].seen) {
-			memcpy(insn + 1, &trap, sizeof(trap));
+			err = bpf_prog_replace_insn(env->prog, i + 1, trap);
+			if (err)
+				return err;
 			aux_data[i + 1].zext_dst = false;
 			aux_data[i + 1].seen = env->check_cnt;
 		}
@@ -1298,8 +1315,11 @@ void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
 		/* If both edges are dead, no run gets here. The driver keeps the old target. */
 		if (!aux_data[i + 1 + ja.off].seen)
 			ja.off = -1;
-		memcpy(insn, &ja, sizeof(ja));
+		err = bpf_prog_replace_insn(env->prog, i, ja);
+		if (err)
+			return err;
 	}
+	return 0;
 }
 
 /*
@@ -1309,13 +1329,13 @@ void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
  * from the addresses of other functions. Make it a trap like
  * sanitize_dead_code() does.
  */
-static void keep_funcs_with_addr_taken(struct bpf_verifier_env *env)
+static int keep_funcs_with_addr_taken(struct bpf_verifier_env *env)
 {
 	struct bpf_insn_aux_data *aux_data = env->insn_aux_data;
 	struct bpf_insn trap = BPF_JMP_IMM(BPF_JA, 0, 0, -1);
 	struct bpf_insn *insn = env->prog->insnsi;
 	int insn_cnt = env->prog->len;
-	int i, t;
+	int i, t, err;
 
 	for (i = 0; i < insn_cnt; i++) {
 		if (!aux_data[i].seen || !bpf_pseudo_func(insn + i))
@@ -1323,10 +1343,13 @@ static void keep_funcs_with_addr_taken(struct bpf_verifier_env *env)
 		t = i + insn[i].imm + 1;
 		if (aux_data[t].seen)
 			continue;
-		memcpy(insn + t, &trap, sizeof(trap));
+		err = bpf_prog_replace_insn(env->prog, t, trap);
+		if (err)
+			return err;
 		aux_data[t].zext_dst = false;
 		aux_data[t].seen = env->check_cnt;
 	}
+	return 0;
 }
 
 int bpf_opt_remove_dead_code(struct bpf_verifier_env *env)
@@ -1335,7 +1358,9 @@ int bpf_opt_remove_dead_code(struct bpf_verifier_env *env)
 	int insn_cnt = env->prog->len;
 	int i, err;
 
-	keep_funcs_with_addr_taken(env);
+	err = keep_funcs_with_addr_taken(env);
+	if (err)
+		return err;
 
 	for (i = 0; i < insn_cnt; i++) {
 		if (aux_data[i].seen)
@@ -1401,23 +1426,30 @@ void bpf_mark_may_goto_nops(struct bpf_verifier_env *env)
 }
 
 /* addr_space_cast of a pointer that is not in arena is a move, see is_cast_mov() */
-void bpf_lower_cast_mov(struct bpf_verifier_env *env)
+int bpf_lower_cast_mov(struct bpf_verifier_env *env)
 {
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	struct bpf_insn *insn = env->prog->insnsi;
-	int i;
+	int i, err;
 
 	for (i = 0; i < env->prog->len; i++, insn++) {
+		struct bpf_insn mov;
+
 		if (!aux[i].cast_mov)
 			continue;
 		/* an address in arena has 32 bits, this pointer has 64 */
 		aux[i].zext_dst = false;
 		if (insn->dst_reg == insn->src_reg)
 			/* bpf_opt_remove_nops() removes it */
-			*insn = NOP;
+			mov = NOP;
 		else
-			*insn = BPF_MOV64_REG(insn->dst_reg, insn->src_reg);
+			mov = BPF_MOV64_REG(insn->dst_reg, insn->src_reg);
+		err = bpf_prog_queue_insns(env->prog, &batch, i, &mov, 1);
+		if (err)
+			return err;
 	}
+	return bpf_prog_flush_insns(env->prog, &batch);
 }
 
 /*
@@ -1550,13 +1582,23 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env)
 		patch = insn_buf;
 
 		if (is_arena_sp_adj(insn)) {
-			insn->code = BPF_ALU | BPF_ADD | BPF_K;
+			struct bpf_insn add = *insn;
+
+			add.code = BPF_ALU | BPF_ADD | BPF_K;
+			err = bpf_prog_replace_insn(env->prog, i, add);
+			if (err)
+				return err;
 			env->insn_aux_data[i].zext_dst = true;
 		} else if (is_arena_sp_mov(insn)) {
 			/* rX = addr_space_cast(r12, 1, 0) */
 			if (!(arena->map_flags & BPF_F_NO_USER_CONV)) {
-				insn->off = BPF_ADDR_SPACE_CAST;
-				insn->imm = 1 << 16;
+				struct bpf_insn cast = *insn;
+
+				cast.off = BPF_ADDR_SPACE_CAST;
+				cast.imm = 1 << 16;
+				err = bpf_prog_replace_insn(env->prog, i, cast);
+				if (err)
+					return err;
 			}
 		} else if (insn->code == (BPF_JMP | BPF_EXIT)) {
 			if (subprogs[cur].arena_stack_depth)
@@ -1587,9 +1629,11 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env)
 		}
 
 		if (patch != insn_buf) {
-			insn = bpf_patch_list_add(env, i, insn_buf, patch - insn_buf);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
+			u32 len = patch - insn_buf;
+
+			err = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, insn_buf, len));
+			if (err)
+				return err;
 		}
 		/* Not before the insn is rewritten: the list takes a copy of it. */
 		if (subprogs[cur].start == i && subprogs[cur].arena_stack_entry) {
@@ -1731,9 +1775,9 @@ int bpf_opt_subreg_zext_lo32_rnd_hi32(struct bpf_verifier_env *env,
 				return err;
 			continue;
 		}
-		patch = bpf_patch_list_add(env, i, patch, patch_len);
-		if (IS_ERR(patch))
-			return PTR_ERR(patch);
+		err = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, patch, patch_len));
+		if (err)
+			return err;
 	}
 
 	return bpf_patch_list_commit(env);
@@ -1811,7 +1855,11 @@ static int insert_prologue(struct bpf_verifier_env *env, int s)
 	struct bpf_insn *insn_buf = env->insn_buf;
 	int i, cnt, ret, epilogue_cnt;
 
-	prog->insnsi[0] = env->prog->insnsi[sub->start];
+	if (prog != env->prog) {
+		ret = bpf_prog_replace_insn(prog, 0, env->prog->insnsi[sub->start]);
+		if (ret)
+			return ret;
+	}
 
 	if (ops->gen_epilogue) {
 		epilogue_cnt = ops->gen_epilogue(epilogue_buf, prog, -(sub->stack_depth + 8));
@@ -1876,13 +1924,13 @@ static int insert_prologue(struct bpf_verifier_env *env, int s)
 
 int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 {
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	struct bpf_subprog_info *subprogs = env->subprog_info;
 	const struct bpf_verifier_ops *ops = env->ops;
 	int i, s, cnt, size, ctx_field_size, ret, epilogue_cnt = 0;
 	struct bpf_insn *epilogue_buf = env->epilogue_buf;
 	struct bpf_insn *insn_buf = env->insn_buf;
 	bool nospec, nospec_next = false;
-	struct bpf_insn *insn;
 	u32 target_size, size_default, off;
 	enum bpf_access_type type;
 	struct bpf_prog *main = NULL;
@@ -1908,6 +1956,7 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 
 	for (i = 0, s = 0; i < env->prog->len; i++) {
 		bpf_convert_ctx_access_t convert_ctx_access;
+		struct bpf_insn edited, *insn = &edited;
 		enum bpf_reg_type ptr_type;
 		u8 mode;
 
@@ -1929,7 +1978,7 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			s++;
 		}
 
-		insn = &env->prog->insnsi[i];
+		edited = env->prog->insnsi[i];
 
 		/* A call or an atomic gets its nospec in front of the next insn */
 		nospec = env->insn_aux_data[i].nospec;
@@ -1943,15 +1992,9 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			*patch++ = BPF_ST_NOSPEC();
 			*patch++ = *insn;
 			cnt = patch - insn_buf;
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			/* This can not be easily merged with the
-			 * nospec_result-case, because an insn may require a
-			 * nospec before and after itself. Therefore also do not
-			 * 'continue' here but potentially apply further
-			 * patching to insn. *insn should equal patch[1] now.
-			 */
+			ret = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, insn_buf, cnt));
+			if (ret)
+				return ret;
 		}
 
 		if (insn->code == (BPF_LDX | BPF_MEM | BPF_B) ||
@@ -1978,7 +2021,7 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			   env->insn_aux_data[i].ptr_type == PTR_TO_ARENA) {
 			insn->code = BPF_STX | BPF_PROBE_ATOMIC | BPF_SIZE(insn->code);
 			env->prog->aux->num_exentries++;
-			continue;
+			goto store_access;
 		} else if (bpf_is_pad_goto(insn)) {
 			/* jit_subprogs() counts them too, but only for a prog with subprogs */
 			env->prog->aux->num_exentries++;
@@ -1988,9 +2031,9 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			   env->insn_aux_data[i].arena_member) {
 			/* an acquire load of an __arena member is rewritten like a plain load */
 			cnt = arena_member_fixup(env, i, insn, insn_buf);
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
+			ret = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, insn_buf, cnt));
+			if (ret)
+				return ret;
 			continue;
 		} else if (insn->code == (BPF_JMP | BPF_EXIT) &&
 			   epilogue_cnt) {
@@ -2019,9 +2062,10 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			cnt = fix_main_arg(main, MAX_BPF_FUNC_REG_ARGS + insn->off / BPF_REG_SIZE - 1,
 					   insn->dst_reg, &insn_buf[1]);
 			if (cnt) {
-				insn = bpf_patch_list_add(env, i, insn_buf, cnt + 1);
-				if (IS_ERR(insn))
-					return PTR_ERR(insn);
+				cnt++;
+				ret = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, insn_buf, cnt));
+				if (ret)
+					return ret;
 			}
 			continue;
 		}
@@ -2036,9 +2080,9 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 			*patch++ = *insn;
 			*patch++ = BPF_ST_NOSPEC();
 			cnt = patch - insn_buf;
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
+			ret = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, insn_buf, cnt));
+			if (ret)
+				return ret;
 			nospec_next = false;
 			continue;
 		}
@@ -2071,7 +2115,7 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 				insn->code = BPF_CLASS(insn->code) | BPF_PROBE_MEM32 | BPF_SIZE(insn->code);
 			}
 			env->prog->aux->num_exentries++;
-			continue;
+			goto store_access;
 		default:
 			/*
 			 * A pointer which may fault on a dereference must not
@@ -2098,10 +2142,10 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 
 			cnt = arena_member_fixup(env, i, insn, insn_buf);
 			if (!cnt)
-				continue;
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
+				goto store_access;
+			ret = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, insn_buf, cnt));
+			if (ret)
+				return ret;
 			continue;
 		}
 
@@ -2173,12 +2217,23 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_env *env)
 						       size * 8, 0);
 
 patch_insn_buf:
-		insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-		if (IS_ERR(insn))
-			return PTR_ERR(insn);
+		ret = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, insn_buf, cnt));
+		if (ret)
+			return ret;
+		continue;
+store_access:
+		if (!memcmp(&edited, &env->prog->insnsi[i], sizeof(edited)))
+			continue;
+		/* An in-place mode change preserves the liveness and stack analysis. */
+		if (nospec)
+			ret = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, &edited, 1));
+		else
+			ret = bpf_prog_queue_insns(env->prog, &batch, i, &edited, 1);
+		if (ret)
+			return ret;
 	}
-
-	return bpf_patch_list_commit(env);
+	ret = bpf_prog_flush_insns(env->prog, &batch);
+	return ret ?: bpf_patch_list_commit(env);
 }
 
 static u32 *bpf_dup_subprog_starts(struct bpf_verifier_env *env)
@@ -2683,8 +2738,9 @@ int bpf_check_unwind_gotos(struct bpf_verifier_env *env)
 int bpf_fixup_call_args(struct bpf_verifier_env *env)
 {
 #ifndef CONFIG_BPF_JIT_ALWAYS_ON
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	struct bpf_prog *prog = env->prog;
-	struct bpf_insn *insn = prog->insnsi;
+	const struct bpf_insn *insn = prog->insnsi;
 	int i, depth;
 #endif
 	int err = 0;
@@ -2716,6 +2772,8 @@ int bpf_fixup_call_args(struct bpf_verifier_env *env)
 		return -EINVAL;
 	}
 	for (i = 0; i < prog->len; i++, insn++) {
+		struct bpf_insn call;
+
 		if (bpf_pseudo_func(insn)) {
 			/* When JIT fails the progs with callback calls
 			 * have to be rejected, since interpreter doesn't support them yet.
@@ -2729,14 +2787,18 @@ int bpf_fixup_call_args(struct bpf_verifier_env *env)
 		depth = get_callee_stack_depth(env, insn, i);
 		if (depth < 0)
 			return depth;
-		err = bpf_patch_call_args(insn, depth);
+		call = *insn;
+		err = bpf_patch_call_args(&call, depth);
 		if (err) {
 			verbose(env, "stack depth %d exceeds interpreter stack depth limit\n",
 				depth);
 			return err;
 		}
+		err = bpf_prog_queue_insns(prog, &batch, i, &call, 1);
+		if (err)
+			return err;
 	}
-	err = 0;
+	err = bpf_prog_flush_insns(prog, &batch);
 #endif
 	return err;
 }
@@ -3189,7 +3251,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 	struct bpf_prog *prog = env->prog;
 	enum bpf_attach_type eatype = prog->expected_attach_type;
 	enum bpf_prog_type prog_type = resolve_prog_type(prog);
-	struct bpf_insn *insn = prog->insnsi;
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	const struct bpf_func_proto *fn;
 	const int insn_cnt = prog->len;
 	const struct bpf_map_ops *ops;
@@ -3205,6 +3267,11 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 	bool may_goto_insn = timed_may_goto && bpf_jit_supports_may_goto_insn();
 
 	for (i = 0; i < insn_cnt;) {
+		struct bpf_insn edited = prog->insnsi[i];
+		struct bpf_insn *insn = &edited;
+		const struct bpf_insn *last = NULL;
+		u32 prefix = 0;
+
 		env->insn_aux_data[i].calls_sync_cb = bpf_is_sync_callback_calling_insn(insn);
 		env->insn_aux_data[i].may_dump_stack = bpf_kfunc_may_dump_stack(insn);
 
@@ -3239,11 +3306,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 				*patch++ = BPF_MOV32_IMM(insn->dst_reg, 0);
 
 			cnt = patch - insn_buf;
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Divide by a constant via uhmul or shmul, LLVM does the 32-bit ones */
@@ -3252,12 +3315,8 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 		    prog->jit_requested && !prog->blinding_requested &&
 		    !bpf_prog_is_offloaded(prog->aux) && bpf_jit_supports_hmul()) {
 			cnt = div_by_const(insn, insn_buf);
-			if (cnt) {
-				insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-				if (IS_ERR(insn))
-					return PTR_ERR(insn);
-				goto next_insn;
-			}
+			if (cnt)
+				goto patch_insn;
 		}
 
 		/* Make divide-by-zero and divide-by-minus-one exceptions impossible. */
@@ -3340,11 +3399,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 				}
 				cnt = patch - insn_buf;
 			}
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Make it impossible to de-reference a userspace address */
@@ -3367,10 +3422,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			*patch++ = BPF_MOV64_IMM(insn->dst_reg, 0);
 
 			cnt = patch - insn_buf;
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Implement LD_ABS and LD_IND with a rewrite, if supported by the program type. */
@@ -3382,11 +3434,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 				verifier_bug(env, "%d insns generated for ld_abs", cnt);
 				return -EFAULT;
 			}
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Rewrite pointer arithmetic to mitigate speculation attacks. */
@@ -3431,11 +3479,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			if (issrc && isneg && !isimm)
 				*patch++ = BPF_ALU64_IMM(BPF_MUL, off_reg, -1);
 			cnt = patch - insn_buf;
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		if (bpf_is_may_goto_insn(insn) && may_goto_insn) {
@@ -3466,10 +3510,10 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			prog->jit_required = 1;
 			prog->aux->has_may_goto = true;
 
-			insn = bpf_patch_list_add(env, i, insn_buf, 11);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			bpf_patch_list_jump(&env->patch_list, insn, to, 0);
+			last = bpf_patch_list_add(env, i, insn_buf, 11);
+			if (IS_ERR(last))
+				return PTR_ERR(last);
+			bpf_patch_list_jump(&env->patch_list, last, to, 0);
 			goto next_insn;
 		} else if (bpf_is_may_goto_insn(insn)) {
 			int stack_off = -stack_depth - 8, to = i + insn->off + 1;
@@ -3480,10 +3524,10 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			insn_buf[2] = BPF_ALU64_IMM(BPF_SUB, BPF_REG_AX, 1);
 			insn_buf[3] = BPF_STX_MEM(BPF_DW, BPF_REG_10, BPF_REG_AX, stack_off);
 
-			insn = bpf_patch_list_add(env, i, insn_buf, 4);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			bpf_patch_list_jump(&env->patch_list, insn - 2, to, 0);
+			last = bpf_patch_list_add(env, i, insn_buf, 4);
+			if (IS_ERR(last))
+				return PTR_ERR(last);
+			bpf_patch_list_jump(&env->patch_list, last - 2, to, 0);
 			goto next_insn;
 		}
 
@@ -3509,15 +3553,12 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			 * well for ld_imm64 insn.
 			 */
 
-			insn_buf[0] = insn[1];
+			insn_buf[0] = prog->insnsi[i + 1];
 			insn_buf[1] = BPF_MOV64_PERCPU_REG(insn->dst_reg, insn->dst_reg);
 			cnt = 2;
 
 			i++;
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		if (insn->code != (BPF_JMP | BPF_CALL))
@@ -3538,11 +3579,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 				return ret;
 			if (cnt == 0)
 				goto next_insn;
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Skip inlining the helper call if the JIT does it. */
@@ -3617,10 +3654,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 								 map)->index_mask);
 			insn_buf[2] = *insn;
 			cnt = 3;
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		aux = &env->insn_aux_data[i];
@@ -3644,12 +3678,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 
 			insn_buf[0] = ld_addrs[0];
 			insn_buf[1] = ld_addrs[1];
-			insn_buf[2] = *insn;
-			cnt = 3;
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
+			prefix = 2;
 			goto patch_call_imm;
 		}
 
@@ -3659,12 +3688,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			 * bpf_mem_alloc() returns a ptr to the percpu data ptr.
 			 */
 			insn_buf[0] = BPF_LDX_MEM(BPF_DW, BPF_REG_1, BPF_REG_1, 0);
-			insn_buf[1] = *insn;
-			cnt = 2;
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
+			prefix = 1;
 			goto patch_call_imm;
 		}
 
@@ -3701,10 +3725,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 				if (bpf_map_is_percpu_map(map_ptr->map_type))
 					prog->jit_required = true;
 
-				insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-				if (IS_ERR(insn))
-					return PTR_ERR(insn);
-				goto next_insn;
+				goto patch_insn;
 			}
 
 			BUILD_BUG_ON(!__same_type(ops->map_lookup_elem,
@@ -3778,11 +3799,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			insn_buf[2] = BPF_LDX_MEM(BPF_DW, BPF_REG_0,
 						  BPF_REG_0, 0);
 			cnt = 3;
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 #if defined(CONFIG_X86_64) && !defined(CONFIG_UML)
@@ -3804,10 +3821,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			insn_buf[0] = BPF_ALU32_REG(BPF_XOR, BPF_REG_0, BPF_REG_0);
 			cnt = 1;
 #endif
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Implement bpf_get_current_task() and bpf_get_current_task_btf() inline. */
@@ -3818,11 +3832,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			insn_buf[1] = BPF_MOV64_PERCPU_REG(BPF_REG_0, BPF_REG_0);
 			insn_buf[2] = BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_0, 0);
 			cnt = 3;
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 #endif
 		/* Implement bpf_get_func_arg inline. */
@@ -3848,11 +3858,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			insn_buf[cnt++] = BPF_MOV64_IMM(BPF_REG_0, 0);
 			insn_buf[cnt++] = BPF_JMP_A(1);
 			insn_buf[cnt++] = BPF_MOV64_IMM(BPF_REG_0, -EINVAL);
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Implement bpf_get_func_ret inline. */
@@ -3876,11 +3882,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 				insn_buf[0] = BPF_MOV64_IMM(BPF_REG_0, -EOPNOTSUPP);
 				cnt = 1;
 			}
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Implement get_func_arg_cnt inline. */
@@ -3898,11 +3900,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 				insn_buf[1] = BPF_ALU64_IMM(BPF_AND, BPF_REG_0, 0xFF);
 				cnt = 2;
 			}
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Implement bpf_get_func_ip inline. */
@@ -3911,10 +3909,8 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			/* Load IP address from ctx - 16 */
 			insn_buf[0] = BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_1, -16);
 
-			insn = bpf_patch_list_add(env, i, insn_buf, 1);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			cnt = 1;
+			goto patch_insn;
 		}
 
 		/* Implement bpf_get_branch_snapshot inline. */
@@ -3962,11 +3958,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			/* return -ENOENT; */
 			insn_buf[10] = BPF_MOV64_IMM(BPF_REG_0, -ENOENT);
 			cnt = 11;
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 
 		/* Implement bpf_kptr_xchg inline */
@@ -3976,11 +3968,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			insn_buf[0] = BPF_MOV64_REG(BPF_REG_0, BPF_REG_2);
 			insn_buf[1] = BPF_ATOMIC_OP(BPF_DW, BPF_XCHG, BPF_REG_1, BPF_REG_0, 0);
 			cnt = 2;
-
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
-			if (IS_ERR(insn))
-				return PTR_ERR(insn);
-			goto next_insn;
+			goto patch_insn;
 		}
 patch_call_imm:
 		fn = env->ops->get_func_proto(insn->imm, env->prog);
@@ -3993,8 +3981,22 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 				     func_id_name(insn->imm), insn->imm);
 			return -EFAULT;
 		}
-		insn->imm = BPF_CALL_IMM(fn->func);
+		/* Resolve the call while the instruction is still private. */
+		edited.imm = BPF_CALL_IMM(fn->func);
+		if (!prefix)
+			goto next_insn;
+		insn_buf[prefix] = edited;
+		cnt = prefix + 1;
+patch_insn:
+		last = bpf_patch_list_add(env, i, insn_buf, cnt);
+		if (IS_ERR(last))
+			return PTR_ERR(last);
 next_insn:
+		if (!last && memcmp(&edited, &prog->insnsi[i], sizeof(edited))) {
+			ret = bpf_prog_queue_insns(prog, &batch, i, &edited, 1);
+			if (ret)
+				return ret;
+		}
 		if (subprogs[cur_subprog + 1].start == i + 1) {
 			subprogs[cur_subprog].stack_depth += stack_depth_extra;
 			subprogs[cur_subprog].stack_extra = stack_depth_extra;
@@ -4010,8 +4012,10 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			stack_depth_extra = 0;
 		}
 		i++;
-		insn = &prog->insnsi[i];
 	}
+	ret = bpf_prog_flush_insns(prog, &batch);
+	if (ret)
+		return ret;
 
 	ret = bpf_patch_list_commit(env);
 	if (ret)
@@ -4129,7 +4133,7 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	int reg_loop_max = BPF_REG_6;
 	int reg_loop_cnt = BPF_REG_7;
 	int reg_loop_ctx = BPF_REG_8;
-	struct bpf_insn *unwind_goto = &env->prog->insnsi[position + 1], *cancel_goto;
+	const struct bpf_insn *unwind_goto = &env->prog->insnsi[position + 1], *cancel_goto;
 	bool has_unwind_goto = bpf_is_unwind_goto(unwind_goto);
 	int pad_off = bpf_jmp_offset(unwind_goto);
 	bool pad = has_unwind_goto && cb->can_unwind &&
@@ -4139,7 +4143,7 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	int to[2], npads = 0, i, off;
 
 	struct bpf_insn *insn_buf = env->insn_buf;
-	struct bpf_insn *last;
+	const struct bpf_insn *last;
 	u32 cnt = 0, call;
 
 	cancel_goto = unwind_goto + has_unwind_goto;
@@ -4220,10 +4224,12 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	for (i = 0; i < npads; i++)
 		bpf_patch_list_jump(&env->patch_list, last - (cnt - 1 - (6 + 4 * i)), to[i], 0);
 	/* The unwind_goto and the cancel_goto after the call of bpf_loop follow no call anymore. */
-	if (has_unwind_goto)
-		*unwind_goto = BPF_JMP_A(0);
-	if (has_cancel_goto)
-		*cancel_goto = BPF_JMP_A(0);
+	if (has_unwind_goto || has_cancel_goto) {
+		const struct bpf_insn nops[] = { BPF_JMP_A(0), BPF_JMP_A(0) };
+
+		return bpf_prog_replace_insns(env->prog, position + 1, nops,
+					      has_unwind_goto + has_cancel_goto);
+	}
 	return 0;
 }
 
@@ -4295,22 +4301,22 @@ int bpf_optimize_bpf_loop(struct bpf_verifier_env *env)
  */
 int bpf_remove_fastcall_spills_fills(struct bpf_verifier_env *env)
 {
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
-	struct bpf_insn *insn = env->prog->insnsi;
-	int insn_cnt = env->prog->len;
-	u32 spills_num;
-	int i, j;
+	const struct bpf_insn nop = NOP;
+	int i, j, err;
 
-	for (i = 0; i < insn_cnt; i++, insn++) {
-		if (aux[i].fastcall_spills_num > 0) {
-			spills_num = aux[i].fastcall_spills_num;
-			/* NOPs would be removed by opt_remove_nops() */
-			for (j = 1; j <= spills_num; ++j) {
-				*(insn - j) = NOP;
-				*(insn + j) = NOP;
-			}
+	for (i = 0; i < env->prog->len; i++) {
+		int spills = aux[i].fastcall_spills_num;
+
+		/* Visit both sides in order, preserving the call in the gap. */
+		for (j = -spills; j <= spills; j++) {
+			if (!j)
+				continue;
+			err = bpf_prog_queue_insns(env->prog, &batch, i + j, &nop, 1);
+			if (err)
+				return err;
 		}
 	}
-
-	return 0;
+	return bpf_prog_flush_insns(env->prog, &batch);
 }
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab4cc85f5828c98c76e7889a865e349..9dfaeb60fc98a0f8c9be3a1a96142a7581caf8a8 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -23516,11 +23516,11 @@ static int __add_used_btf(struct bpf_verifier_env *env, struct btf *btf)
 	return ret;
 }
 
-/* replace pseudo btf_id with kernel symbol address */
+/* Resolve a pseudo BTF ID for the caller to apply with other relocations. */
 static int __check_pseudo_btf_id(struct bpf_verifier_env *env,
-				 struct bpf_insn *insn,
+				 const struct bpf_insn *insn,
 				 struct bpf_insn_aux_data *aux,
-				 struct btf *btf)
+				 struct btf *btf, u64 *addr)
 {
 	const struct btf_var_secinfo *vsi;
 	const struct btf_type *datasec;
@@ -23529,7 +23529,6 @@ static int __check_pseudo_btf_id(struct bpf_verifier_env *env,
 	bool percpu = false;
 	u32 type, id = insn->imm;
 	s32 datasec_id;
-	u64 addr;
 	int i;
 
 	t = btf_type_by_id(btf, id);
@@ -23544,14 +23543,12 @@ static int __check_pseudo_btf_id(struct bpf_verifier_env *env,
 	}
 
 	sym_name = btf_name_by_offset(btf, t->name_off);
-	addr = kallsyms_lookup_name(sym_name);
-	if (!addr) {
+	*addr = kallsyms_lookup_name(sym_name);
+	if (!*addr) {
 		verbose(env, "ldimm64 failed to find the address for kernel symbol '%s'.\n",
 			sym_name);
 		return -ENOENT;
 	}
-	insn[0].imm = (u32)addr;
-	insn[1].imm = addr >> 32;
 
 	if (btf_type_is_func(t)) {
 		aux->btf_var.reg_type = PTR_TO_MEM | MEM_RDONLY;
@@ -23607,8 +23604,8 @@ static int __check_pseudo_btf_id(struct bpf_verifier_env *env,
 }
 
 static int check_pseudo_btf_id(struct bpf_verifier_env *env,
-			       struct bpf_insn *insn,
-			       struct bpf_insn_aux_data *aux)
+			       const struct bpf_insn *insn,
+			       struct bpf_insn_aux_data *aux, u64 *addr)
 {
 	struct btf *btf;
 	int btf_fd;
@@ -23635,7 +23632,7 @@ static int check_pseudo_btf_id(struct bpf_verifier_env *env,
 		btf = btf_vmlinux;
 	}
 
-	err = __check_pseudo_btf_id(env, insn, aux, btf);
+	err = __check_pseudo_btf_id(env, insn, aux, btf, addr);
 	if (err) {
 		btf_put(btf);
 		return err;
@@ -24249,6 +24246,7 @@ static int check_arena_stack(struct bpf_verifier_env *env)
  */
 static int check_and_resolve_insns(struct bpf_verifier_env *env)
 {
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	struct bpf_insn *insn = env->prog->insnsi;
 	int insn_cnt = env->prog->len;
 	int i, err;
@@ -24293,10 +24291,10 @@ static int check_and_resolve_insns(struct bpf_verifier_env *env)
 
 			if (insn[0].src_reg == BPF_PSEUDO_BTF_ID) {
 				aux = &env->insn_aux_data[i];
-				err = check_pseudo_btf_id(env, insn, aux);
+				err = check_pseudo_btf_id(env, insn, aux, &addr);
 				if (err)
 					return err;
-				goto next_insn;
+				goto store_addr;
 			}
 
 			if (insn[0].src_reg == BPF_PSEUDO_FUNC) {
@@ -24365,8 +24363,10 @@ static int check_and_resolve_insns(struct bpf_verifier_env *env)
 				addr += off;
 			}
 
-			insn[0].imm = (u32)addr;
-			insn[1].imm = addr >> 32;
+store_addr:
+			err = bpf_prog_queue_imm64(env->prog, &batch, i, addr);
+			if (err)
+				return err;
 
 next_insn:
 			insn++;
@@ -24385,6 +24385,10 @@ static int check_and_resolve_insns(struct bpf_verifier_env *env)
 			return err;
 	}
 
+	err = bpf_prog_flush_insns(env->prog, &batch);
+	if (err)
+		return err;
+
 	/* now all pseudo BPF_LD_IMM64 instructions load valid
 	 * 'struct bpf_map *' into a register instead of user map_fd.
 	 * These pointers will be used later by verifier to validate map access.
@@ -24502,19 +24506,27 @@ static void release_btfs(struct bpf_verifier_env *env)
 }
 
 /* convert pseudo BPF_LD_IMM64 into generic BPF_LD_IMM64 */
-static void convert_pseudo_ld_imm64(struct bpf_verifier_env *env)
+static int convert_pseudo_ld_imm64(struct bpf_verifier_env *env)
 {
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	struct bpf_insn *insn = env->prog->insnsi;
 	int insn_cnt = env->prog->len;
-	int i;
+	int i, err;
 
 	for (i = 0; i < insn_cnt; i++, insn++) {
+		struct bpf_insn load;
+
 		if (insn->code != (BPF_LD | BPF_IMM | BPF_DW))
 			continue;
-		if (insn->src_reg == BPF_PSEUDO_FUNC)
+		if (!insn->src_reg || insn->src_reg == BPF_PSEUDO_FUNC)
 			continue;
-		insn->src_reg = 0;
+		load = *insn;
+		load.src_reg = 0;
+		err = bpf_prog_queue_insns(env->prog, &batch, i, &load, 1);
+		if (err)
+			return err;
 	}
+	return bpf_prog_flush_insns(env->prog, &batch);
 }
 
 static void release_insn_arrays(struct bpf_verifier_env *env)
@@ -24536,20 +24548,23 @@ static void release_insn_arrays(struct bpf_verifier_env *env)
  * code also wouldn't work since we can have subprogs where the dead
  * code could be located.
  */
-static void sanitize_dead_code(struct bpf_verifier_env *env)
+static int sanitize_dead_code(struct bpf_verifier_env *env)
 {
+	struct bpf_insn_batch batch __free(bpf_insn_batch) = {};
 	struct bpf_insn_aux_data *aux_data = env->insn_aux_data;
 	struct bpf_insn trap = BPF_JMP_IMM(BPF_JA, 0, 0, -1);
-	struct bpf_insn *insn = env->prog->insnsi;
 	const int insn_cnt = env->prog->len;
-	int i;
+	int i, err;
 
 	for (i = 0; i < insn_cnt; i++) {
 		if (aux_data[i].seen)
 			continue;
-		memcpy(insn + i, &trap, sizeof(trap));
+		err = bpf_prog_queue_insns(env->prog, &batch, i, &trap, 1);
+		if (err)
+			return err;
 		aux_data[i].zext_dst = false;
 	}
+	return bpf_prog_flush_insns(env->prog, &batch);
 }
 
 static void free_states(struct bpf_verifier_env *env)
@@ -26958,6 +26973,7 @@ static int finish_entry(struct bpf_verifier_env *env, int s)
 	struct bpf_prog *prog = env->prog, *entry, *func = prog->aux->func[s];
 	struct bpf_prog_aux *aux, *from = prog->aux;
 	u32 i, start = func->aux->subprog_start;
+	int err;
 
 	if (bpf_must_abort())
 		return -EINTR;
@@ -26970,7 +26986,9 @@ static int finish_entry(struct bpf_verifier_env *env, int s)
 	aux = entry->aux;
 
 	entry->len = func->len;
-	memcpy(entry->insnsi, prog->insnsi + start, bpf_prog_insn_size(entry));
+	err = bpf_prog_replace_insns(entry, 0, prog->insnsi + start, entry->len);
+	if (err)
+		return err;
 	entry->jited = entry->jit_requested = entry->jit_required = 1;
 	entry->blinded = prog->blinded;
 	entry->bpf_func = func->bpf_func;
@@ -28019,18 +28037,18 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 		ret = bpf_insert_recursion_checks(env);
 
 	if (ret == 0)
-		bpf_lower_cast_mov(env);
+		ret = bpf_lower_cast_mov(env);
 
 	if (is_priv) {
 		if (ret == 0)
-			bpf_opt_hard_wire_dead_code_branches(env);
+			ret = bpf_opt_hard_wire_dead_code_branches(env);
 		if (ret == 0)
 			ret = bpf_opt_remove_dead_code(env);
 		if (ret == 0)
 			ret = bpf_opt_remove_nops(env);
 	} else {
 		if (ret == 0)
-			sanitize_dead_code(env);
+			ret = sanitize_dead_code(env);
 	}
 
 	if (ret == 0)
@@ -28074,7 +28092,9 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 		/* program is valid. Convert pseudo bpf_ld_imm64 into generic
 		 * bpf_ld_imm64 instructions
 		 */
-		convert_pseudo_ld_imm64(env);
+		ret = convert_pseudo_ld_imm64(env);
+		if (ret)
+			goto err_release_maps;
 	}
 
 	adjust_btf_func(env);
