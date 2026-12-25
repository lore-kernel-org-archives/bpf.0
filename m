Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204212;
	b=iLOMjar8/duf5idrXX4gV7udAvwLLs7GNpwn+8uktHG80y3ejfFRlQJhjhCj0v8WLsuF
	 XVCsdMXFYQEZt1DKGDqop4E5UPiaUNrrWRwYjUCdW70Ra/xxgCrmLHpGkttVtbsFuQcqJ
	 Yso/dqX0A5hRa/6o0ueHeohTeNrrpK6i37//Gm1PutwCLK6ntY/n3J1OgOZ92JOKul3vc
	 Y7LRVESyT+x7lyOvCaC86noKE8N4COzyOFRjdsiiDr4uPLQ56SWIxknuCVWh8klwzQiXC
	 XCzk8GiCAF+/p4ckgr2RxOKVlL+3ocXvjVIUJ5O0Zbrnby/ZPJnETR/AHuK6iTg9BIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ku5ltjUQuFO0AQEKYcyznKnEFVWyitl6eidhYJG0HoQ=;
	b=aWITvgLFHZnSucbowVJFbLxP4V7gM8RVIJrYxIzSMhNhR3pzx5X58FDVsxgBz0qtUGg0
	 za9ugxXECLVyzy2N6rk4RxDvxgmR4m2my1pryXmHLIQVDn2gJ1HRRR3snwhVF50Zkp9K0
	 sCqAnA0DfMSymy5KOpmiJgqst206Mjb7IisT4Bl8r6tWAXaNAgfwhKMJC5nnNUFtfi6R+
	 9L4g6PyYAKlqPH0Oua14vTPY8TKWxT6S+zjRfGT3eBMakgBPZNd8zX/2FG7X/XMK3Y/E5
	 5kg8iyCDNCA3X8X2gRMLQDYM54n4sfOChqvvLm54kmEp+TtRYpP7HiRwVutUH+e17jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=GOx3dg8q;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC85606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=GOx3dg8q
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso2042394f8f.2
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204211; x=1798809011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ku5ltjUQuFO0AQEKYcyznKnEFVWyitl6eidhYJG0HoQ=;
        b=GOx3dg8qaeCyCtRJc5KD/AbatWNwpJfK++xYMhGkozTiFnEdvbcSmaOfru0QNTKQt+
         edySBI+O3zEK9cbrXwo2TQRTOH3gCV12dHBwo/CA/4fpq6I0fbp6MhHtwqnYC5anPaBR
         JHXjHIz8oB6ilTWGvIGnOhuULMvLf2EUjBj4nwZau89SEeV3LFlEfsVIr+rWgxVEgbj/
         Dnp2qHch5GCQ7u0+I6eelDZbKFefytxkey6FNhPAhvlX47Aw04l7X6aZcash07oIfVTp
         xbcfWwo2Llgoh2rRVMIIVGnSbHn8p0xRnns/6pV+VOdZtLBE8Bz9XUvOEfEjbiZk+Exw
         BzBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204211; x=1798809011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ku5ltjUQuFO0AQEKYcyznKnEFVWyitl6eidhYJG0HoQ=;
        b=puLCXpOMRPVaQwiKxYueAWe2MjWNJKzTmfNXIZG3dnA4Rd0zHScSEA8dWrFhJL9DOZ
         f0nfHNUW3La6qldIuiTcp7fjCl9dFqceCfCGKIFszqCI0TlfMCk5Wxpwe3JmysRcNTkq
         yaqXz1NKzLXp5bfCfLo5RrW+OqYsXfHs8fPDm9XL6tFrkArPBpaocNZYH30nu12bhhNZ
         eqGNC8EvdsygPFMGtJvwmkUp421QnrmOf6c9aXX4kfYtkhJ23dkhLYMaRcxUf3OrL9h0
         4q/soeNP1ppXLOCxcPk+7uUUdTWtpC357bGXYxbWqhz/xx6oPtmuEWYSK9rgjSenO7wa
         x7hw==
X-Gm-Message-State: AB4q+uG+HdHHqhyNEXhEo4ZNxQ5JxntU6xcj3Kj0Ty+6sBQ0c259MDFG
	5DN7FcYlOMhtkVSKH6Yk1rjMheWpN+PEN2DcagsnPk92LFVHiRgjvlNZxcQ2fJf5V+XOjWVXcQi
	LPZFbAnbLC0A=
X-Gm-Gg: AZFdTZdnT+Z9K9kwxZYqbwsoBpfO0RPO2Tf+uYj9Xf5Uw2jKGYNuruWxNErcO46n+f4
	DoosoSp2DLT1XgMyqIJjM78DLyu7rQjJ8Dl0zcSb0QRT5UEpId3fflPPQCdp2HAJntFRDfoJrDn
	tUFuQdWKDESVt1oE4mZHY2zPrVSZoGdrHiZE8rvMhvu9BHO++pA41Yiv4wu+EKVAobBmrAmcz7d
	ewRI64aCTmbilfJfGg0+OSOfwKjzTJyh2qRuzNLyeTBdz+fOQIx3ElyKBbnqqRMLh8PSbE7rLW4
	UrC7wyqrv6k+ErtmO9FyJYFxyRX50adwdRnoWR+pYIXyE4uwCN00ZYDI8LtrL83qTHCSG94j6Xn
	niUZTEBFH4VrgF6HchTfCk+D4jvuap1N2VLd5isuDIkfhq6DmnQim634o1iyg7hvyLLp5F/qWbK
	40VSkDkvR1+epxv9fvl/ZYpJ2uTfthWTjTsOcxnJoYtz3QgKaxJPXbgAwKGwMJm5MDlswi3t8Mj
	LMstHYPvuDTSgaIDI+AVfHlarHoHrZ9kX1dKaCZzTMEBQgfz8IQYCnl5NclEjd96KeIXrObA6rA
	cyDxPUeDGcz2E2d6cuR6dFiwfIZfTVYuOpFYvG0eE3TSXw7cQwHdPvlbPoI+4gI8XN39FE22GNl
	vhnB41yNM3WyYy97giTXOb+44TzHJgOv3SUQUN4DAVC8hZMyGcjVbe8tmYWghfE09lvUsLSI097
	Jm34/3x9yv6Y71kwUIAtp3ivxqZ+MPBd/nE9lulQ89XKBR+6Tfdd10Fqp+j7h+sgTyptdq9dbnW
	cDIEnd6FPjV
X-Received: by 2002:a05:6000:2381:b0:4a2:ee0f:4fa3 with SMTP id ffacd0b85a97d-4effb7a5b37mr19903964f8f.8.1798204210832;
        Fri, 25 Dec 2026 05:10:10 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:10 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>
Subject: [PATCH bpf-next 03/15] bpf: Compare packet pointers with a 64-bit jump
Date: Fri, 25 Dec 2026 14:09:37 +0100
Message-ID: <20261225130949.55536-4-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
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

__sk_buff->data and data_end are __u32 in the uapi header, so clang knows
that the upper halves are zero. With -mcpu=v3 it can compare the values as
they come from the context with a 32-bit jump:

  void *p = (void *)(long)skb->data;
  if (p >= (void *)(long)skb->data_end)		if w1 >= w2 goto ...

The registers have 64-bit pointers. The verifier takes nothing from this
jump, so the access behind it is refused. And the jump compares the low
halves of two addresses, which is wrong if the packet crosses a 4 GB
boundary.

If both operands of a 32-bit jump are packet pointers, make it a 64-bit
jump. That is what the source says, and with the patch before this one it
proves a byte. BPF_JSET stays as it is.

An insn has one code for all paths. If one of the registers has something
else on another path, the jump stays a 32-bit jump, and the pass is
repeated. This must be known before something is proven with the 64-bit
jump. Programs that are loaded together can share a function, and what is
proven for one is not checked again for the next. If an earlier program,
or an earlier pass, is proven with the 64-bit jump, refuse the program that
needs 32 bits. libbpf then loads the programs one by one.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h |  4 +++
 kernel/bpf/verifier.c        | 48 +++++++++++++++++++++++++++++++++++-
 2 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 7a59e737e0..437287a640 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1366,6 +1366,9 @@ struct bpf_insn_aux_data {
 	u32 acquires:1; /* a reference or a lock */
 	u32 releases:1;
 	u32 fault_full:1; /* an access to arena: its plan records every state */
+	/* for widen_pkt_jmp32() */
+	u32 pkt_jmp:1; /* a 32-bit jump that is a 64-bit jump now */
+	u32 number_jmp32:1; /* a 32-bit jump that has to stay one */
 
 	/* below flags are initialized once */
 	u32 bb_end:1; /* last instruction of a basic block */
@@ -1943,6 +1946,7 @@ struct bpf_verifier_env {
 	bool pass_again;		/* the pass is repeated, see pass_needs_restart() */
 	bool fallthrough_first;		/* see find_failing_path() */
 	bool run_has_guess;		/* see run_path_sensitive() */
+	bool has_good_pass;		/* this main prog has a pass without errors */
 	u32 failing_path_budget_shift;	/* see func_failing_path_budget() */
 	u32 failing_path_max_trips;	/* see failing_path_trip() */
 	u32 pass;			/* number of the pass, see do_check_all() */
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 410131e5ee..b84cd6b3b1 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -20194,6 +20194,48 @@ static int cut_range(struct bpf_verifier_env *env, const struct bpf_insn *insn,
 	return 1;
 }
 
+/*
+ * __sk_buff->data is a u32 for the compiler. It knows that the upper half is 0 and can use a
+ * 32-bit jump for
+ *	if (data < data_end)
+ * The registers have pointers, so make it the 64-bit jump that the program means.
+ */
+static int widen_pkt_jmp32(struct bpf_verifier_env *env, struct bpf_insn *insn)
+{
+	const struct bpf_subprog_info *sub = &env->subprog_info[cur_func(env)->subprogno];
+	const struct bpf_reg_state *regs = cur_regs(env);
+	struct bpf_insn_aux_data *aux = cur_aux(env);
+	bool pkt = BPF_SRC(insn->code) == BPF_X && BPF_OP(insn->code) != BPF_JSET &&
+		   reg_is_pkt_pointer_any(&regs[insn->dst_reg]) &&
+		   reg_is_pkt_pointer_any(&regs[insn->src_reg]);
+
+	/* An unproven insn can have made the operand. The pass fails, the next one looks again. */
+	if (!pkt && env->err)
+		return 0;
+	if (aux->pkt_jmp && !pkt) {
+		/* the 64-bit jump is what an earlier pass or main prog is proven with */
+		if (env->has_good_pass || sub->proven) {
+			verbose(env, "jump at insn %d compares packet pointers for some programs only\n",
+				env->insn_idx);
+			return -EINVAL;
+		}
+		/* A path has numbers here. Repeat the pass, and leave the jump as it is. */
+		aux->pkt_jmp = false;
+		aux->number_jmp32 = true;
+		insn->code = BPF_JMP32 | BPF_OP(insn->code) | BPF_X;
+		env->faults_late = true;
+		return 0;
+	}
+	if (BPF_CLASS(insn->code) != BPF_JMP32)
+		return 0;
+	aux->number_jmp32 |= !pkt;
+	if (aux->number_jmp32)
+		return 0;
+	aux->pkt_jmp = true;
+	insn->code = BPF_JMP | BPF_OP(insn->code) | BPF_X;
+	return 0;
+}
+
 static int check_cond_jmp_op(struct bpf_verifier_env *env,
 			     struct bpf_insn *insn, int *insn_idx)
 {
@@ -23292,13 +23334,15 @@ static int do_check_block(struct bpf_verifier_env *env, int prev_insn_idx)
 		if (err)
 			return err;
 
+		if (bpf_insn_is_cond_jump(insn->code))
+			err = widen_pkt_jmp32(env, insn);
 		bpf_equations_before_insn(env);
 		held = held_cnt(state);
 		from_unproven = reads_from_unproven(env);
 		fixups = insn_aux->fixups;
 		prog_requirements = get_prog_requirements(env);
 		env->no_report = state->speculative;
-		err = do_check_insn(env, &do_print_state) ?: bpf_equations_after_insn(env);
+		err = err ?: do_check_insn(env, &do_print_state) ?: bpf_equations_after_insn(env);
 		env->no_report = false;
 		new_requirements = get_prog_requirements(env);
 		/* a join adds values only to a range */
@@ -25448,6 +25492,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 	bool guess = false, real;
 	u64 max_cost = 0, load_max_cost = env->max_cost;
 
+	env->has_good_pass = false;
 	initial = save_snapshot(env, NULL);
 	if (!initial || bpf_precision_init(env)) {
 		bpf_precision_free(env);
@@ -25504,6 +25549,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 			if (!replayed && !env->for_log && bpf_partition_for_pessimized(env) > 0) {
 				env->max_cost = min(env->max_cost, env->cost + BPF_MIN_BUDGET);
 				good_pass = save_snapshot(env, good_pass);
+				env->has_good_pass = good_pass;
 				if (good_pass)
 					continue;
 			}
