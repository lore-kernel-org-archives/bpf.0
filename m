Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204220;
	b=pavoMlSRk7gCx0Jst4DyY0N3bhEKfwCNMpSAxhxI4bdQ1l6BAzG/IG52dozoNmOca99s
	 wgboM4PunMEtW39MPDcG86CmrVRUdhOFd9+5iE/pr7/IL2PZ0exNCafNWPDDZ7KJ0Ui1J
	 EYXLtj4z3ar74dZGl6q9Ia57OKMQElQiYqGZvi9evU6afbGnUvaKdgLH8KhEcd4mYph+y
	 fSVE6M4fvGjlGgf60bQ3g8FcRFrppgCWJKgnxb3AXEbGAI5Jla9NZM0JV/qGDeh8LkyAH
	 NEHPOvnTjXCiGGPomBG45nLI6xvLRbKUMlamkjbRnVuodVi0pQkiFX0ugQzpLk7EogQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=giJYd2FGKQ+0Bx06+A5eZxbtYc67ye4Kk5d+YNCUmoQ=;
	b=GKC7KgQKCjgEK2iLOvgU6IjUNaZuV8QO6TQ0+RLHA6eCc/ASSBJsBwCWZEUCxkt/f/Np
	 UWpfPwSs4pyks/O0e/xtY8rpDsrykz7Vt8pXiVg5BQJIMO8zlMv15luqvdR5KDk/cUWHe
	 ESjsfZhQ/InWAieGGuNwzB2TqRSM2sq5vNeMSuj3M65ik2/SDtWNpLZ6Ydp9Fop5u7wqX
	 CdCwxIKKkcfWCGC/6q9ekGlob8rYogJl+8kEyDbBezCIplZP6Mlw663rizq5yNKeZfpck
	 Ya83QPPjD221NZKtFpFEXrqoYbPyHwJTXlzfKp8U2mOZxZqI1V5K/hbK5zfXAoEL46w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=uGwwMpf3;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580BD606A31F
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=uGwwMpf3
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1304199f8f.3
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204219; x=1798809019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=giJYd2FGKQ+0Bx06+A5eZxbtYc67ye4Kk5d+YNCUmoQ=;
        b=uGwwMpf3YXZel4tiQ/ql+YZQkVijSHE4KG5HUUib0AkqZrysJc22G9CDzN4w5VCDhv
         b9fgx4Ce45oG0BOSxDlsWmBE/zr/YaLyqyRoAMgRxddEmIsyvaRwrKxp/EnuxxTqE8ck
         iKbk497robPK2MWwanBhJKS0fz23QX1GMwGE6nl3TVVnqbTBKN9U1aAwlqrpJCQCy+yj
         Z/2cAkEX4fCpV5Q2T0nXBQQ2tFbP4xe+NVMHScMBTIrYJGy5orU6ZJZDZNuNDXzF+iGr
         1yHb4aFRYw8Chi52LLW/H+8dEPdmIEdcvqlGQwcMgyr+gRptOfRVozyPOSkqTFkFXLmH
         RjfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204219; x=1798809019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=giJYd2FGKQ+0Bx06+A5eZxbtYc67ye4Kk5d+YNCUmoQ=;
        b=DclJeBU5q8NZtl2LRHBls3eIgU83PSYOwXYEP+WtQJ5PHtsO09GX70bYyQ8SfoSlx9
         +wo3wKC6zV3q1JV1reapFNFL5ETpoQKBH8VcWXqnkO7la3P66kbWqyaYqRPxLT45rW/q
         4brfyib+x969Vetphxbczns8Gr0zFvbLzFgYc9pjyZEnVYBZWmMlYuIOdNcaE2eAkPjl
         AS2YJRjue+Mt4C0cDxvWdeva0QGQln/zI+tp5Anglb9HON1UZnDX29j5Vy8jx2TP6dw9
         TjiucfipcFsfdm0Bt03GXOxD9Rx1B+6YYxJ1rxQJRpQww26STaK9gdGqGIkDQvaX7A8Q
         cJxg==
X-Gm-Message-State: AB4q+uF6dPNAujq5KPBUUY30aO8thOPCcm6MoNW8gBjwRRw/9b6sJ/D2
	HykprN0rR+wr9toUGhT/VuI+0A83uVh+3Rt0rFY5gpaCKsTuJWF/ouSMYk4FA9mr+WGbnGBCRp5
	efBBv9X6s3QI=
X-Gm-Gg: AZFdTZe5Q0F1i9SR/j4S88vZctu9auOS+fBMByeZDkOS8KyyxO2hgLjuZPmtbiWS6dB
	NGnUDdCsfmva0w65v0vUzGRr3y70jtH23eJ04/fo00mugA1Uyup0f28yydpJQKCALel24u/+Yj9
	sU1pXZIxyDwOoU4p1QrGSGsf0cTo4P19p8mahvhxax2lhQXCD55YmIlBaNuG01sqRVmParrAYtv
	Ua46owMMwBPAxHXJgUwCEDjOZlml5nR/pIBQIdKZJpDqSUsjpPReoq7rVRd6xi7ce/7O3YWKJDC
	tUO+2H5P94uB2d87qKqWpLR3kXtzLc6EE/f3RNzKQQb0d55NC7rlgg43ZloxCMzpDTi+m+0Eu3R
	dThRW8l4jFlCPH7KdIpFKATisTToOv6oobuHI2TAGoFdx07sM7peMbCHjyhyv3v9Qx7D7rq7iPd
	y/ooynUYsbOrQOWYGTXN8sQDqL2rCjtBJoefaQVTO3zfvajhTBjdJ428t+x8/AmNZ0vZDpxyeKv
	pgyLr3CATuRD/ypQcv6lcVA4zNFu/SRgaxpZz0wtbuBMRfbN/Q9JNVwrOyPneT+COixi0jD5c5r
	lzLd40ZTZDFV8zg0Wxxy12BGRF1HDAVrIgQls22nGYycec1cjP0zY8D0SLlJucu7SKlxKb3aiYW
	X0rSh422WL/xHZH+OEaThqRLlU/qPtsHbKOl5RUC3SiiqVVMJA5MTR/jBfLyn2vor7dhTbOzAbn
	gZ+ajAbHxnzsVUEdQezuiMFClRk220L74ZpCJoi5N5Zwf50bu9dq66PN4M5jPQifE=
X-Received: by 2002:a05:6000:4283:b0:4f1:384a:aea5 with SMTP id ffacd0b85a97d-4f1384ab018mr16221021f8f.31.1798204218649;
        Fri, 25 Dec 2026 05:10:18 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:18 -0800 (PST)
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
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>,
	priya13swarn@gmail.com
Subject: [PATCH bpf-next 07/15] bpf: Relate two numbers that a jump compares
Date: Fri, 25 Dec 2026 14:09:41 +0100
Message-ID: <20261225130949.55536-8-sebastian@sebastiandrazsky.com>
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

A jump that compares two numbers makes an equation for their difference
only if one of them is "constant - number". So the first of these programs
is refused, and the second is not:

  if (len > 64 || off > len) return;	if (len > 64 - off) return;
  read(buf + off, len - off);		read(buf + off, len);

Drop this condition, and do the same for the offsets of two pointers into
one object.

An equation costs memory and time, and it keeps the two paths of the jump
apart. These rules limit that:

 - As before, it is made in a later pass, and only if an unproven insn
   needs one of the operands.
 - If one of two numbers has only one value there is no equation. The range
   of the other one shows the same.
 - If nothing can use one of the two numbers after the jump, how far they
   are from each other shows nothing. Without this rule tcppktlat of bcc,
   which this kernel refuses because of a helper, needs 244 insns instead
   of 106.
 - In a loop one of two numbers must have an equation already, for example
   with the trip index. Pointers do not need that.
 - If each trip gets both numbers from the trip before and changes them, as
   a binary search does with low and high, no trip index gives them a
   bound, and each trip would pay for two paths. There is no equation
   unless the loop subtracts a register from one of the two or one of them
   from a register, or one is "constant - number":
	if (len > rest) break; read(buf + off, len); off += len; rest -= len;
   Without this rule a selftest that must be refused, second_choice_bad,
   needs 15% more insns.
 - If the loop writes neither number, all trips go the same way at this
   jump. Then another register or slot must have a copy of one of them.
   bpf_compute_live_registers() collects the registers that a loop writes.
   Without this rule the selftest many_trips, a loop of 2100 trips that is
   proven trip by trip, needs 296440 insns instead of 270253.

"==" and "!=" make an equation only in a loop, as before.

The rules do not help three or more nested loops over numbers if the limits
are large. This one needs 3001 insns today and 476489 with this patch. With
"& 127" it needs no more than today. All numbers are __u32, x and r start
at 0, and the tables are char a[64], b[512], c[1024]. With c[1017], which
is large enough too, the insns do not grow.

  n = skb->mark & 255;
  for (i = 0; i < n; i++) {
	if (x >= 8) break;
	if (r & 1) a[x++] = r;
	for (j = 0; j < n; j++)
		for (k = 0; k < n; k++) { b[j + k] = r; r += c[4 * i]; }
  }

A nest of four loops to 63 that loads today with 419721 insns is refused
after 2197692. 10 nests like those in real code, for example a string
search, hash buckets, a matrix product and a sort, need the same insns as
today with the whole series, each with limits from 7 to 127 and in two
forms.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h |   4 +-
 kernel/bpf/equation.c        | 105 ++++++++++++++++++++++++++++-------
 kernel/bpf/liveness.c        |  13 +++++
 3 files changed, 102 insertions(+), 20 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 18a1025d10..ef7951ac6c 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1221,7 +1221,9 @@ struct bpf_loop {
 	bool backedges_overflow;
 	/* every trip goes through an insn that stops the loop, see flow_is_bound() */
 	bool rt_bounded;
-	/* insns in the loop, nested loops included */
+	/* registers that the loop writes, and its insns. Nested loops included. */
+	u16 def_regs;
+	u16 sub_regs;		/* operands of its "r1 -= r2" */
 	u32 nr_insns;
 
 	/* What one pass gives to the next pass. Up to @steps: see flow_reset_loop() */
diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index ed26dec1c5..37afcd770a 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -1369,27 +1369,94 @@ void bpf_equations_next_trip(struct bpf_verifier_env *env, struct bpf_verifier_s
 	bpf_equations_clean(env, st);
 }
 
+/* Another xreg has the number in @regno, or a number that is made of it */
+static bool reg_has_copy(struct bpf_verifier_env *env, u32 regno)
+{
+	const struct bpf_equations *eqs = &env->cur_state->equations;
+	const struct bpf_xreg_equation *xreg_eq, *own;
+
+	own = bpf_find_xreg_equation(eqs, bpf_reg_to_xreg(env->cur_state, regno));
+	if (!own)
+		return false;
+	for_each_xreg_equation(env, eqs, xreg_eq)
+		if (xreg_eq != own && xreg_eq->sym == own->sym)
+			return true;
+	return false;
+}
+
+/* After the jump @insn, can the program use the number in @regno, or one that is tied to it? */
+static bool number_is_used(struct bpf_verifier_env *env, const struct bpf_insn *insn, u32 regno)
+{
+	const struct bpf_insn_aux_data *next = &env->insn_aux_data[env->insn_idx + 1];
+	const struct bpf_equations *eqs = &env->cur_state->equations;
+	const struct bpf_xreg_equation *own;
+	const struct bpf_sym_equation *sym_eq;
+	int i;
+
+	if (((next[0].live_regs_before | next[insn->off].live_regs_before) & BIT(regno)) ||
+	    reg_has_copy(env, regno))
+		return true;
+	own = bpf_find_xreg_equation(eqs, bpf_reg_to_xreg(env->cur_state, regno));
+	if (!own)
+		return false;
+	for_each_sym_equation(env, eqs, sym_eq)
+		for (i = 0; i < 3; i++)
+			if (sym_eq->coef[i] && sym_eq->sym[i] == own->sym)
+				return true;
+	return false;
+}
+
+/* len <= rest with rest = 64 - off: the distance of the two is what is left behind off + len */
+static bool is_rest(const struct bpf_verifier_state *st, u32 regno)
+{
+	const struct bpf_xreg_equation *xreg_eq;
+
+	xreg_eq = bpf_find_xreg_equation(&st->equations, bpf_reg_to_xreg(st, regno));
+	return xreg_eq && !xreg_eq->is_ptr && xreg_eq->coef < 0;
+}
+
 /*
- * @rest is a constant minus a number, and not an iv that counts down. An equation has a cost,
- * so wait until an unproven insn needs @len.
+ * An equation has a cost, so wait until an unproven insn needs one of the operands. It also keeps
+ * the two paths apart. In a loop each trip has two paths, so one of the numbers has to be tied to
+ * something: to a trip index, or to the number it was made of.
  */
-static bool tests_rest(struct bpf_verifier_env *env, u32 len, u32 rest)
+static bool needs_distance(struct bpf_verifier_env *env, const struct bpf_insn *insn)
 {
 	const struct bpf_verifier_state *st = env->cur_state;
-	const struct bpf_xreg_equation *xreg_eq, *trip;
-	u32 i;
+	const struct bpf_reg_state *regs = st->frame[st->curframe]->regs;
+	const struct bpf_reg_state *dst = &regs[insn->dst_reg], *src = &regs[insn->src_reg];
+	const struct loop_stack_entry *e = bpf_top_loop(st->frame[st->curframe]);
+	u16 operands = BIT(insn->dst_reg) | BIT(insn->src_reg);
 
-	xreg_eq = bpf_find_xreg_equation(&st->equations, bpf_reg_to_xreg(st, rest));
-	if (!xreg_eq || xreg_eq->is_ptr || xreg_eq->coef > 0)
+	/* the range of the other operand shows it all */
+	if (tnum_is_const(dst->var_off) || tnum_is_const(src->var_off))
 		return false;
-	for (i = 0; i < st->frame[st->curframe]->loop_stack_cnt; i++) {
-		trip = bpf_find_xreg_equation(&st->equations,
-					      bpf_xreg(st->curframe, BPF_XREG_TRIP + i));
-		if (trip && trip->sym == xreg_eq->sym)
-			return false;
-	}
-	if (env->path_sensitive || bpf_xreg_in_data_deps(env, st, st->curframe, len))
-		return true;
+	/* a distance to a number that is gone shows nothing */
+	if (!(number_is_used(env, insn, insn->dst_reg) &&
+	      number_is_used(env, insn, insn->src_reg)))
+		return false;
+	/*
+	 * low and high of a binary search: each trip gets both and changes them, so no trip
+	 * index bounds them, and nothing uses how far they are from each other.
+	 */
+	if (dst->type == SCALAR_VALUE && e && !(operands & e->loop->sub_regs) &&
+	    !is_rest(st, insn->dst_reg) && !is_rest(st, insn->src_reg) &&
+	    !(operands & ~(e->loop->def_regs &
+			   env->insn_aux_data[e->loop->header].live_regs_before)))
+		return false;
+	/* the loop does not write the numbers: all trips go the same way, and no copy needs it */
+	if (e && e->loop->kind == BPF_LOOP_JUMPS &&
+	    !(e->loop->def_regs & operands) &&
+	    !reg_has_copy(env, insn->dst_reg) && !reg_has_copy(env, insn->src_reg))
+		return false;
+	if (env->path_sensitive ||
+	    bpf_xreg_in_data_deps(env, st, st->curframe, insn->dst_reg) ||
+	    bpf_xreg_in_data_deps(env, st, st->curframe, insn->src_reg))
+		return dst->type != SCALAR_VALUE || !st->frame[st->curframe]->loop_stack_cnt ||
+		       bpf_find_xreg_equation(&st->equations,
+					      bpf_reg_to_xreg(st, insn->dst_reg)) ||
+		       bpf_find_xreg_equation(&st->equations,
+					      bpf_reg_to_xreg(st, insn->src_reg));
 	env->imprecise |= !env->err;
 	return false;
 }
@@ -1398,6 +1465,7 @@ static bool tests_rest(struct bpf_verifier_env *env, u32 len, u32 rest)
  * The ranges of two numbers do not show how far they are from each other:
  *	for (i = 0..3; i != n; i++)		for (p = t + 0..3; p != t + n; p++)
  *	if (len > 64 - off) return; read(buf + off, len);
+ *	if (off > len) return; read(buf + off, len - off);
  * Give the difference a sym. bpf_equations_jump() refines it if it does not wrap.
  * For an iv and its bound the first trip makes the equation. The other trips find it.
  */
@@ -1410,13 +1478,12 @@ static void add_distance_equation(struct bpf_verifier_env *env, const struct bpf
 	struct equation_pos pos = {};
 	u8 op = BPF_OP(insn->code);
 	bool is_ptr, is_eq = op == BPF_JEQ || op == BPF_JNE;
+	/* the first trip, or a trip that stands for all */
+	bool eq_in_loop = is_eq && e && !(e->peeled && e->trip);
 
 	if (op == BPF_JSET || !compares_numbers(st, insn))
 		return;
-	if (is_eq && (!e || (e->peeled && e->trip)))
-		return;
-	if (!is_eq && !tests_rest(env, insn->dst_reg, insn->src_reg) &&
-	    !tests_rest(env, insn->src_reg, insn->dst_reg))
+	if (!eq_in_loop && (is_eq || !needs_distance(env, insn)))
 		return;
 	bpf_equations_clean(env, st);
 	if (!assign_sym(env, bpf_reg_to_xreg(st, insn->dst_reg), true, &a, &is_ptr) ||
diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index 948f19eefd..14ec486034 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -2681,6 +2681,14 @@ static int callee_subprog(struct bpf_verifier_env *env, const struct bpf_insn *i
 	return bpf_find_subprog(env, insn - env->prog->insnsi + insn->imm + 1);
 }
 
+static bool is_sub_of_regs(const struct bpf_insn *insn)
+{
+	u8 class = BPF_CLASS(insn->code);
+
+	return (class == BPF_ALU || class == BPF_ALU64) && BPF_OP(insn->code) == BPF_SUB &&
+	       BPF_SRC(insn->code) == BPF_X;
+}
+
 /* Compute info->{use,def} fields for the instruction */
 static void compute_insn_live_regs(struct bpf_verifier_env *env,
 				   struct bpf_insn *insn,
@@ -2998,6 +3006,11 @@ int bpf_compute_live_registers(struct bpf_verifier_env *env)
 		insn_aux[i].live_regs_before = mask_lo(in) | mask_hi(in);
 		insn_aux[i].use_regs = mask_lo(state[i].use) | mask_hi(state[i].use);
 		insn_aux[i].def_regs = mask_lo(state[i].def);
+		for (int h = bpf_loop_at_index(env, i); h >= 0; h = insn_aux[h].loop_header) {
+			insn_aux[h].loop->def_regs |= insn_aux[i].def_regs;
+			if (is_sub_of_regs(&insns[i]))
+				insn_aux[h].loop->sub_regs |= insn_aux[i].use_regs;
+		}
 		insn_aux[i].live_hi32_before = mask_hi(in);
 		/*
 		 * On architectures where 32-bit operations do not reset upper halves
