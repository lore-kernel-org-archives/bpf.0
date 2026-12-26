Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291310;
	b=08y4H2cuALnGZ0VcW8oJ86lofA+x0775U02nM7qNGXUZIv+q1apz4GJzT5lVzyAU2/Ug
	 gury1hpZY9T8CDm4CJt22rl9LRMjP0MQfP4BtFmoQaVF56p788arbIelUWijbFY813EtL
	 IsjUsMduJSokqlFQo8cGhtsyTFF/BOzl9o7jxXQiEHO1r3nBNFD0e9YVtdzFXkQZW+FEi
	 hlaMGHN2NDYdCXtSrFVO9XG1y6jGJz4GW+8DK2QY1enSTg4OzT47TiMsCV80zeX+y0Apd
	 JaHUJXRl99QrGfyKgIguA2VIeZRLugBDWDp0DWJb75+b9pZtcA/4El8Io4bZJJ5/e9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5EosP3YokRVYQj+otAJaVBMeaZhwYp1YCwSfKQjZFOY=;
	b=vUKSO3ZS9MsgcPuYqlepRmcFBl3sId0X/n3MgS8+Uf6+NM3x33ocn2XzpDJDV5Q4hcEF
	 u+qMIr27U47VJT4OKddRAcuZ6R+9yBSG8YHyDFKenCAi4nFcDKzanTgrZnr4+1pAngccw
	 meMKBpWB98qoExHqdeZ1wt73yK7DtGc5GsLPHyM4VqTM+4hRq2Jot2fRBD5sblAHzzsff
	 syZLHUrkIcIPtKQH3rUWs5mt8NwcvM1fBclQMucPNsPawJ6tFqaOi/uwbvcEofYBNtK3/
	 ZxmJeCNODFTMgIC9QnPw50ySgbEpZI/oRCXY5ld3eRGlOwHotvkvxGVkXivzWt0gusA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=0lqCFIXt;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C15606A324
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C15606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=0lqCFIXt
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so36725775e9.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291309; x=1798896109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5EosP3YokRVYQj+otAJaVBMeaZhwYp1YCwSfKQjZFOY=;
        b=0lqCFIXtxcx+Yy4xHoR6sGanu8q4fzb6nEAdj73B97uibMKlQW3NOLiGmxEaSaJuhE
         wtdzP1fjRYSHpT+gDnV6jV+K8e7cJNiuG/ifqTGEaPzvsdyP6xMFRVJCbe4Bapi3DIr6
         GwTIWVeFbVJYq8wa5ulVHJMtWyytCiIPs86r73cBqXa+b4VMZlVOG199O6pxv7QL/z09
         K1W2/yd9qJADrizxFNXQXjQ77TcLkzS8heS/EqyGp7KCQ0qmKbgIBl7jQQGHrpbobNC+
         thobyqTpA/nYg5wqOiee25yB0uA5vBf6gu6JGg6Ssgz2ATLGCqMWBJQmqrC82ggLZf6A
         4Low==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291309; x=1798896109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5EosP3YokRVYQj+otAJaVBMeaZhwYp1YCwSfKQjZFOY=;
        b=PlQWnMvau44jHJvtG+Dz1RfT5JKaflljKwJ/ZuN/JaRHLIbd7k9cTMs+9jLquJ2sX5
         bCwtBGWVEvcy9z2KNj7ItYvZ8BmCZTWR5D1PlfXnYs+djaTw3oOpazp7R4swHqhBCBl6
         GDdjj6gHCKa8TuvSwhDvwLgJ9T9cJuFl06GFY+LuBIxNjq8QtqKUma7XvdvPYPRsR5lF
         GEUDj2oEoIvrqcYNS1b4eq0B2HHGrjdQSDnRzrp9TPr70qIbQj5NC7IHHZJWaN0FA+uC
         8cJUtDuRfiNAaVR+a2I67WRPuZz6TFCmNwNM+fYgw6G02XkNRPVhUl2Ar2JBD+aCx1V0
         rsDw==
X-Gm-Message-State: AB4q+uGTpcfPpzIHlxnAaN31aRCWyddarWmdGkzqtu+dTB/PNIZymdGY
	eJ2taAD5lWsBS3UZUA4Fg6f3yWsQ3F6lBIq/MdJL17VV10RPvBR7/1oR6NpQ2olyOoQxpc0M7NU
	wJfm2FjimvRc=
X-Gm-Gg: AZFdTZeZPM5iTP0AQk5CyRC65CjfGyrflVs1lxiAkUHTXFmzUPVb22KR3RspSLM/pcC
	+Tpv1cSxMFxhY/1xnv2sX4RHOu0FA1SG/r9C6eAWNZdxNbIEh7MR9kfH6JIkp8TyujBYw+d6lkZ
	vvKrOriplIqWSMpwW6j0G+9j5o60CaDf39E8OUqA2R5hlCx7l6yGhHIiA7tLjxBivO2YduTKvfa
	rCcPKUyIqlE1roxuVeMj1pAFZRBCqwvV6qQmAR/7W8V4NkT3z/2gJfjJ1+4BJfxLVQfPnSPC8L4
	u0Wabm8y2WGrW9aLLBjYyAwytJyIDAN//V6qNnltdSDfEOcPWcdMJQPGMwPWBO6JqiFXoZ0Ra90
	dlxJjLKdtBl9ZYSgTH/mpasQ6Y5G03ueaJSMoi9Jb+2CSx2T6vOdxGtDoGXWngjgagA3ZRIDku5
	/YJ8OQp9iUiS9ZVoRYABuipTj+8iZprJ+tARdVr8DsDGSsgUDHGiefYGEvI3cEDOvUn7kzUQ+EP
	EC8qvtpsTEjIMq29ohASEAJgIkKy3c38so8/FzoSJL99e1956g9HLCwgBq6QJnPeMOi8zQyiAhV
	Np0HoJE5Ms0VVlw1dQlEQZvlc2Km6DnrSwpsOebfnCxJZKuE07Py0hLaxX5SNl8CRhJWJkFHOC9
	bFlTTCslKEWdD84QITTMQ/uGIuN58ys5FbLOekB9fFXK9O0nDWm38RJ2IL+6ndf7qzt5L/OReM3
	Dab9JfONw1RIoBeDL4E/DJ87tJMJEXQ6gtWd21eA+/hY9BmUKKh9mhOqFjR2nTCaddoxUipd30n
	L6IiaXnry87Zkwxjc73iNTCrbL8ZlInKk46eLa7X5x25fut
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bdcf8b5779mr248565865e9.20.1798291308616;
        Sat, 26 Dec 2026 05:21:48 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:48 -0800 (PST)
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
Subject: [PATCH bpf-next v2 07/15] bpf: Relate two numbers that a jump compares
Date: Sat, 26 Dec 2026 14:21:18 +0100
Message-ID: <20261226132126.95296-8-sebastian@sebastiandrazsky.com>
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
   jump. Then another register or slot must have a copy of one of them, or
   one is "constant - number". After rest = 64 - (a + b) there may be no
   copy of the sum, but the equations relate rest to a and b.
   bpf_compute_live_registers() collects the registers that a loop writes.
   Without this rule the selftest many_trips, a loop of 2100 trips that is
   proven trip by trip, needs 290911 insns with the whole series instead of
   267096.

"==" and "!=" make an equation only in a loop, as before.

The rules do not help three or more nested loops over numbers if the limits
are large. This one needs 3001 insns today and 476314 with this patch. With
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
after 2197741. 10 nests like those in real code, for example a string
search, hash buckets, a matrix product and a sort, need the same insns as
today with the whole series, each with limits from 7 to 127 and in two
forms.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h |   4 +-
 kernel/bpf/equation.c        | 109 +++++++++++++++++++++++++++++------
 kernel/bpf/liveness.c        |  13 +++++
 3 files changed, 106 insertions(+), 20 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 2841989c69..5d80b4c604 100644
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
index fce9cf09c4..082e0b92e5 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -1382,27 +1382,98 @@ void bpf_equations_next_trip(struct bpf_verifier_env *env, struct bpf_verifier_s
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
+	bool has_rest = is_rest(st, insn->dst_reg) || is_rest(st, insn->src_reg);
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
+	    !has_rest &&
+	    !(operands & ~(e->loop->def_regs &
+			   env->insn_aux_data[e->loop->header].live_regs_before)))
+		return false;
+	/*
+	 * The loop does not write the numbers: all trips go the same way, and no copy needs it.
+	 * With rest = 64 - (a + b) there can be a and b and no copy.
+	 */
+	if (e && e->loop->kind == BPF_LOOP_JUMPS &&
+	    !(e->loop->def_regs & operands) && !has_rest &&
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
@@ -1411,6 +1482,7 @@ static bool tests_rest(struct bpf_verifier_env *env, u32 len, u32 rest)
  * The ranges of two numbers do not show how far they are from each other:
  *	for (i = 0..3; i != n; i++)		for (p = t + 0..3; p != t + n; p++)
  *	if (len > 64 - off) return; read(buf + off, len);
+ *	if (off > len) return; read(buf + off, len - off);
  * Give the difference a sym. bpf_equations_jump() refines it if it does not wrap.
  * For an iv and its bound the first trip makes the equation. The other trips find it.
  */
@@ -1423,13 +1495,12 @@ static void add_distance_equation(struct bpf_verifier_env *env, const struct bpf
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
