Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291302;
	b=Vo3WWfNdojBYYo+txkORL4MRkZ4mUC2maVBacmOVc5EXdM52nJMOgMAQCVtU4j0BbrCV
	 AL+VlCPRDBvyAWGNWGfsSQJsVqi+gV4cHuAkhjcUosS0psMTzl3Zjr4x29HydfU5/UOpJ
	 ORv2qdZAawglfBCp5Tq3Bm3SLoi+NF3oiB9GBEWH3dY+fimYh2+vqYy1LKnr5xm5BpwjK
	 Y9qr2uAuYFs9Vv50d9+oEvgRIBEnKCFbYm8e8qvEJuwEp8TZupHcjfGLIN5QflyllpkY2
	 oLzNFD68XCKJlRpC0a8FXgvQNCd39rT2wc2mxBmH5IBCzDLHOQ51GacKpRuhssCdUmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvcqEPijSsQ/26BV1IKzqg4d4h3vOzVyWqjTU9aeTWY=;
	b=JZ4iqluB36MKRJsU3G3WtX/8ktobHANu2MPD571Z8G445FnGLPdjXEZmnNO91SteSxvL
	 V83tl/TyeWXDNOa5tK1Cg2y9LB5aymL9q0tVfPgSOhqgkXkmACFNhXw+pkZ34psdwnVbO
	 EOi6S/DFnQ/fR4tsVgWo1L1uX6zzInppptp5YHRu/UItwelGdeBgHqJ25SRMQO/bbPoqe
	 zLaOl7Bap7eVPz5BGSBPxNitE9/AUBYfMJ7fYRJhkgIOWqpetlt/1CY+LppSAvWSW/mZx
	 6vJK64mWry2gacj3eq34n3zhSX1OfW5Nj+VhBCqAltY8lhCMgMpTI5BjCMtjYMGDBTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=QyrABudO;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED0F606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=QyrABudO
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so37739535e9.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291300; x=1798896100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvcqEPijSsQ/26BV1IKzqg4d4h3vOzVyWqjTU9aeTWY=;
        b=QyrABudOeoNxFUgqrvrWD613nzokuo70tonEjGZ46zz8geONglCoDAXtCTZe5ZCFql
         0AW52guQzojtsipyJpJKXR26VK6tNSB5tGMHTaGAGoPl8jUQEYaukR1BWeqr0iXkuR1T
         nljxoz0gD3sqqnA1skYbc43yghef5HAsvLPp15eJeXNBIZWhtK/a5UHFXcoLf7qu6u0d
         XwLjP6gsqlkMWLsIGrm9ZHoC1AXsdeXVUUVjDmbnpPzwLKNWUTz+ezf9rK01Lq5CGYWQ
         S3hCB1LILFzg+AotLGKuPmcvYYQvlK+fbVvv02JE3R8akzTl3RF1007gxyxdiCv0gMjs
         48Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291300; x=1798896100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hvcqEPijSsQ/26BV1IKzqg4d4h3vOzVyWqjTU9aeTWY=;
        b=vHBUFzF57Tt804cy7YvH7xRXi7+ZZJEBxa3fhcef0SIli4VE+2K0grSHnCug0cQZit
         latIO28pWQFIrd6aAFl1dsNH9f3uVO7bFV/YhsycAzbHnpq2i+E5F0tJrNajdlnzyI7X
         U2o9jiXEajLanACAygfqvszQumLFlqFfaEd/Vx74GF5A/3iPYP6fBk/Zy5vB/O3GdC6e
         2dWl4DVo2DC9agSw1CnNiySiO5TJu22agqnYzpzPgr42cMIfrmnMEwwCvKpr9V0+RnHp
         c2oq4owp3qnzCXSw9c0f5YBS2/U0frvdIFTvMBdqVq0IUfZX9HjZuWDCepIlHOpA3tuC
         VVyA==
X-Gm-Message-State: AB4q+uG6Ns9m5ikWRWpX9XJa1+Tz1yn2iWKcx+PtwpK95tBwweT9MWp6
	Lp740Y4/ZB9JK9U7Fz3KEMfWRFjpDNNubcFGXCUHt7pl0PjgiE7PCf7Pj1gzu8akxQyzOHOLGza
	4S+/UUjcVo2o=
X-Gm-Gg: AZFdTZcChEtkVqEfczOZVrRNDZE1YNegL4+kTfVGC5XV4DXb8oi4Bi4qnmhOGRsoxu6
	envWhXxwbwtQrrYFjMBUdkrhQhI/uePx/luAw59crRiPqJDsjbgLrw5lqqYgb4IAK/Yld0Ovo77
	kTU7FON/sMF+VVMtgiW1w3cKflFe21LWm88qHxoe0+b+OPo9OhMTiEzWEXVsx+fTkj/HG3/cFwM
	f4kG6pmwKFOVwbi03GvNqKkcbGkAWQDWVPXggzAnOnd/sUcoIOtfp52uBOKkojWW/VT3QYzvkFg
	8YZA0agvf/QKhYgyuaeJFHo/FSha1N8GqZ1kQebd0jUzyIkgg+maJav4uFVo8WcsK0PfWb8tyVj
	08dHa8Y6IMEseusZXbNKpMuL0RcLMFlUSKZNGKf7IxLjGsW5AgVNmQyn3Q6fVbwBN9YiO3La9fZ
	Ct4+l4l1Y2/MjHjNnlYWhdhMlEt+IIt+r3MDGl93e9BGP+PoFWHurp88JeM9mJCyvsiV/fhqHAv
	4B03iI5q8o/x9vpBYUWWOSDIzCEKOY1SXvE7j6B3S43cJadyDpYP5JZR/4U13FK0qAy0+SGE0IG
	86BubBWIcV9u7Sc5J/CVNa7MFmMQzu/rLvmNOALbFlE3HTXNch6ejGDjX8XGPYuXFIZ4cBQupZC
	QHrUlTuX6oQWc906BJ/lAZ2M1b8EbYd7qcoHxHt8Weq94wvL4PVbzvN2uR58sonDj2vViEy9YL6
	vAQTEYuvynDX0VrJq/YdFcaTBzX7xLnGzNKnv+iyNG9DPOiZkqbwFO5fK5cTlItWKca237vSzip
	ParQJn6Romt43MTCO1kliWgkpLy7bWqzvZnyeh1Mcl/FqoF
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr234170565e9.28.1798291299938;
        Sat, 26 Dec 2026 05:21:39 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:39 -0800 (PST)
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
Subject: [PATCH bpf-next v2 03/15] bpf: Compare packet pointers with a 64-bit jump
Date: Sat, 26 Dec 2026 14:21:14 +0100
Message-ID: <20261226132126.95296-4-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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
repeated. The next pass looks again, because a join or a load that it does
not make can have made the number. Only states that a run can have decide:
no speculative state, and not the path-sensitive run after a pass, which
can follow a path that does not exist.

Programs that are loaded together can share a function, and what is proven
for one is not checked again for the next. So a jump that an earlier
program came to keeps its code, also if only a speculative state came to
it. The same holds after a pass without errors, also when that pass is
repeated for the driver of an offloaded program. If the jump has 64 bits
then, refuse the program that needs 32 bits. libbpf then loads the programs
one by one.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h |  5 ++++
 kernel/bpf/verifier.c        | 57 ++++++++++++++++++++++++++++++++++--
 2 files changed, 60 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 7a59e737e0..aa634b9c37 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1366,6 +1366,10 @@ struct bpf_insn_aux_data {
 	u32 acquires:1; /* a reference or a lock */
 	u32 releases:1;
 	u32 fault_full:1; /* an access to arena: its plan records every state */
+	/* for widen_pkt_jmp32() */
+	u32 pkt_jmp:1; /* a 32-bit jump that is a 64-bit jump now */
+	u32 number_jmp32:1; /* it has to be a 32-bit jump in this pass */
+	u32 jmp_proven:1; /* a main prog that is not checked again came to it */
 
 	/* below flags are initialized once */
 	u32 bb_end:1; /* last instruction of a basic block */
@@ -1943,6 +1947,7 @@ struct bpf_verifier_env {
 	bool pass_again;		/* the pass is repeated, see pass_needs_restart() */
 	bool fallthrough_first;		/* see find_failing_path() */
 	bool run_has_guess;		/* see run_path_sensitive() */
+	bool has_good_pass;		/* this main prog has a pass without errors */
 	u32 failing_path_budget_shift;	/* see func_failing_path_budget() */
 	u32 failing_path_max_trips;	/* see failing_path_trip() */
 	u32 pass;			/* number of the pass, see do_check_all() */
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 410131e5ee..3d6da088c5 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -20194,6 +20194,50 @@ static int cut_range(struct bpf_verifier_env *env, const struct bpf_insn *insn,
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
+	const struct bpf_reg_state *regs = cur_regs(env);
+	struct bpf_insn_aux_data *aux = cur_aux(env);
+	bool is_jmp32 = BPF_CLASS(insn->code) == BPF_JMP32;
+	bool pkt = BPF_SRC(insn->code) == BPF_X && BPF_OP(insn->code) != BPF_JSET &&
+		   reg_is_pkt_pointer_any(&regs[insn->dst_reg]) &&
+		   reg_is_pkt_pointer_any(&regs[insn->src_reg]);
+
+	/* a speculative state has registers that no run has here */
+	if ((!is_jmp32 && !aux->pkt_jmp) || env->cur_state->speculative)
+		return 0;
+	if (env->path_sensitive) {
+		/* The path can be false, so it changes nothing. A pass can have the other jump. */
+		env->run_has_guess |= pkt == is_jmp32;
+		return 0;
+	}
+	/* An unproven insn can have made the operand. The pass fails, the next one looks again. */
+	if (!pkt && env->err)
+		return 0;
+	aux->number_jmp32 |= !pkt;
+	if (pkt != is_jmp32 || (pkt && aux->number_jmp32))
+		return 0;
+	/* an earlier pass or main prog is proven with the jump as it is */
+	if (env->has_good_pass || aux->jmp_proven) {
+		if (pkt)
+			return 0;
+		verbose(env, "jump at insn %d compares packet pointers for some programs only\n",
+			env->insn_idx);
+		return -EINVAL;
+	}
+	/* If a path has numbers here, repeat the pass and leave the jump as it is. */
+	env->faults_late |= !pkt;
+	aux->pkt_jmp = pkt;
+	insn->code = (pkt ? BPF_JMP : BPF_JMP32) | BPF_OP(insn->code) | BPF_X;
+	return 0;
+}
+
 static int check_cond_jmp_op(struct bpf_verifier_env *env,
 			     struct bpf_insn *insn, int *insn_idx)
 {
@@ -23292,13 +23336,15 @@ static int do_check_block(struct bpf_verifier_env *env, int prev_insn_idx)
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
@@ -25184,10 +25230,14 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
 {
 	bool last = env->pass_main + 1 == env->main_cnt;
-	int ret;
+	int i, ret;
 
 	if (env->pass && (env->log.level & BPF_LOG_LEVEL2))
 		verbose(env, "pass %u\n", env->pass);
+	/* a join or a load that this pass does not make can have made the number */
+	if (!env->pass_again && !env->for_log && !env->replay)
+		bpf_for_each_pass_insn(env, i)
+			env->insn_aux_data[i].number_jmp32 = false;
 	bpf_precision_new_pass(env);
 	ret = check_funcs(env, initial);
 	/* Record why callees were cancelled, so that the next pass can keep their calls apart. */
@@ -25448,6 +25498,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 	bool guess = false, real;
 	u64 max_cost = 0, load_max_cost = env->max_cost;
 
+	env->has_good_pass = false;
 	initial = save_snapshot(env, NULL);
 	if (!initial || bpf_precision_init(env)) {
 		bpf_precision_free(env);
@@ -25504,6 +25555,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 			if (!replayed && !env->for_log && bpf_partition_for_pessimized(env) > 0) {
 				env->max_cost = min(env->max_cost, env->cost + BPF_MIN_BUDGET);
 				good_pass = save_snapshot(env, good_pass);
+				env->has_good_pass = good_pass;
 				if (good_pass)
 					continue;
 			}
@@ -25608,6 +25660,7 @@ static int check_proven_mains(struct bpf_verifier_env *env)
 		return -EINVAL;
 	}
 	bpf_for_each_pass_insn(env, i) {
+		aux[i].jmp_proven |= aux[i].seen || aux[i].speculative_first;
 		if (aux[i].needs_guard && aux[i].no_guard_edges) {
 			verbose(env, "loop at insn %d needs may_goto for some programs only\n", i);
 			return -EINVAL;
