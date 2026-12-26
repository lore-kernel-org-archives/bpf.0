Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291312;
	b=URfU+hLt4wfskG79z4c5mdbM0rWO8mtMyk0d6R+yIqeYPpQC56z2zx4RS2AejCT+TLqE
	 qfNuF0ynfB/1T68Z5MhZ8K76pVmSsU1bw5Sloe1N7Qx/krdPdgy6g9EdNP+fG1zqWPCjX
	 mUWyrG8uHehd/3uCz+LzUVwBM3+TqT7CR7u+LVqKqoTNUr0WOtvZ/yNIFPx3bz8FLY9B4
	 A8HlH2vX4lAjqPxj9jrGzQVdavtnYP45uyKZE2WEMftsD+DI/fs/x8W1G1J8gSTAXlHxL
	 h387IeEcjBzdQ37INO46d/lCVgIk7lZ1KHCDrs4TzbVRsEd27o6xQdPdGFbFhpHtVmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/4wQjav2olA/arAXCjrfolyGI28i0MeF39H6f/PgizI=;
	b=D+9f9kwzTZ/AaLu9s2a8l5iCRaIpgHn2d1V/mAqpVwdEAtVDVer/4Wi3WFjZGNtZ9ZKN
	 xMKSmgbvHYwLAdwwuIZWG5D0eNOBF2Gz75hzlkmpv7XRnhG+/mwvHd7Af6A5QQH/JFFVl
	 ArOTOFqxRHDp+IGLJ6iv6X76GZO6Bma+mbCOqZ8I6HJdKHvofw1xGGI6UFDaZjPwqrg43
	 l623H1s+zQNb3Qk/kNKMKZOCbngs0+YeqpCzOspCZV2OwFGIL7jAd7c/Gr2L/XgkKbmCf
	 oosqXm1mYBB0kv9bZiKPCOQpl+KAkh53I4qz49xjZkqP5guJKbOXAl9RozWPNA5RI0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=IIaCPjV1;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C70606A324
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C70606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=IIaCPjV1
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2556472f8f.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291310; x=1798896110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4wQjav2olA/arAXCjrfolyGI28i0MeF39H6f/PgizI=;
        b=IIaCPjV1uqpku1OjDjSlzi5N5CIh8Smng14edGKBxhgP395bljGEeU7eX9ya3AIPuY
         Asj/UZcMF0XyFHISXjUV6HkXeXzLGkFGsD/mbAFU21K04uSMsViBs2l1XygaCXkHlh05
         QQ1LCSwJqq0XLx5L6Kh79CnyIvjAZpnRIbSN8kl0CPkIVbsRoOdenWux+YetQIlMsDBZ
         bhJYQDjJc3+1sukm5UIPSlgXQoCNWe09XjpzQb0UvFIHF22oNSuVltm7gY69iB22gxDb
         cWt1qIwQ8EAqX1oFjisFZg/f8TieUN9uQD/7PPE/2R9NIyaxlGAgEnRAKi/bsLRPnU97
         hgUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291310; x=1798896110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/4wQjav2olA/arAXCjrfolyGI28i0MeF39H6f/PgizI=;
        b=lYTYkba293hu4HKGgdcmqN72hWDUGOmMXNBJFk1t+ZwQpwAndfgfvNpnnP+WqKJOOz
         cWwZChMWxcustVai5OIdBEs792qBCGX2lUHWgBlaFOtDjVtCbTT4Xs2d9sf8ZYSkf7f3
         GKmYh+AZEa7f71zdAvxN4lEMgH2hDAKni7Wsqz7IkggtVEW/zQiJ1pA+Eu2kQE1HPSbR
         cpVHIH26qNc0DUk9ftIYomUrncPg7n1VoLfYClsc/N2lostZboZJKzq5yBZub44IJ1w8
         iOt9JR/70dEw+aTBvb33uU7JUTUOathll90JH/Th6t6p7YeAn2eaVsPrzdJePMykcDYw
         d0nw==
X-Gm-Message-State: AB4q+uFwayxKIbdPHWHhEv5MBx6pj5CpTNir2/FpCbl8owbINH+VQgT+
	P6CsqKepBFk8/tL6Iy+kU2cbII3CVfz0NqmRzlhY1n1QQY0xvBW3TW8ZmFCCo2msjVxqRlcDmsk
	ggChVxJpi+js=
X-Gm-Gg: AZFdTZdJTbj+nW/lWRRpAcD8s4RgnjkEGwRB9S+f6MDr/qDe+Z5tu2aaA1FP037grIf
	Q17REmAAXYAAmTP44CGCS/HcZAFwA1IpquXluh4yaL21/WRfMEKoWeMINNgRJHbFot/Brd6stRv
	rebBvNCA5Rf7LPNC8Wg7zu/c+vMb3uzjFnZ4rmSXUL96fzpImKmN6eJEya2u+mgKqr10dmR8668
	sEAozq2Rkwj+Zv3EvrHKtoNvrm6wdP2hvmYGTz21aJIXf8uSwHtvfXxk4l1bLEsUoVGlab+Vnn2
	U/8TenVtHqdJy/CipOZuvqHoufUscTvfiDDfocKYPLydBYyeShEtWYJAsBaIcnd+vd5JUPoaPvp
	JhjVOcEqqXVlKN9XXee18t1QPrOkmZCel+miaq/onCHOHVbpuCLIBIG2nE60oUZgofsmFPS/6x7
	wmTm0/ER5Vr0P5wNH3CgHUKLAvC5Gb0/FIRvY2eGnhf5t/mQZwvno+a4lhOHYQXo3n+5oxPHxPf
	MgQmB8PzhuYYmvOd+fX2vYKo5isD10A02E4BKM2OvcDIdlbvK4D+QciqrZGo+5tWt4B5Voew4Kb
	jVEew5NzVbV1E5pL1r0i6fwiWQOhpmhMv7FXgkukIGeFthljYp/Rt0oSsC3wzGwdcf80aByoiD2
	7qdrqmbc1PBUy7ilL8f7zzjQqJEaeh7ycy+1j2E4oytwdn7FDTxCjO5e76L0nAszIIpKt64g0+j
	ZHQ+j5HoSAr57MyQ5tRrYbRhuPNPcLziXf7x0AIRdPtENfXNhs+t9xE0jevX3OSaNZPXlF8USeb
	/FXWrnN8KZX9C0nKj6zKMuBGnQWlyFqXZ/UH/jTvdk5Q6xE
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr216963905e9.11.1798291310001;
        Sat, 26 Dec 2026 05:21:50 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:49 -0800 (PST)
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
Subject: [PATCH bpf-next v2 08/15] bpf: Keep the difference of two pointers into one object
Date: Sat, 26 Dec 2026 14:21:19 +0100
Message-ID: <20261226132126.95296-9-sebastian@sebastiandrazsky.com>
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

A pointer minus a pointer gives a number without bounds. If both point into
the same object the base cancels out:

  p = buf + off;
  read(buf, p - buf);		p - buf = off
  read(p, buf + 64 - p);	64 - off

Give the result the equation "offset - offset".

The first pass does not do that. The equation is made only if an insn is
not proven and needs the number. Many programs subtract pointers only to
count bytes, and in a loop the bounds of the number can cost more trips.

The difference can also give a packet pointer a limit, as in this loop:

  loop {
	if (p - data > 4000) break;
	q = p + x; if (q + 1 > data_end) break;		x is not a constant
	*q;
	if (...) p++;
  }

The range of a packet pointer says how many bytes after it are checked. The
check gives a range to q, and q has another id than p. So the range of p
gets smaller by one in each trip, down to 0. A join widens the offset but
not the range, so the verifier can need as many trips as the offset has
values, up to 64k. Today p - data says nothing about p, and a pointer
without a limit has no range. The loop is refused today and with this
patch, after 4.1 million insns if x is a u8. It loads with the patches that
add the length.

A range that gets smaller is no reason to give up at once: the paths of the
body can leave a different number of bytes in the first trips. After 16
joins that made a range smaller, each one takes half of the bytes that are
left. The last 64 go one by one, as they do today, because a check in the
loop, mostly for a few bytes, can keep them. If none is left after the
pointer, only the bytes that are checked from the start of the packet stay.
Counting trips would be wrong: many can be peeled, or widen only a number,
before a range gets smaller once.

A loop can be lost if it needs more than 64 checked bytes in each trip and
moves its pointer only once in many trips. With 300 bytes checked before
the loop, 100 in it and a move in every 1000th trip it needs 5225 insns
today, and with the whole series the verifier gives up after 1912011. So
can a loop that seldom moves its pointer and reads only in front of it. One
needs 3664 insns today, and with the whole series the verifier gives up
after 1895311.

The metadata in front of a packet gets no length later, so nothing else
could prove the access there. Its pointers keep the range. The length also
needs CAP_PERFMON, so without it all packet pointers keep the range.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h |  1 +
 kernel/bpf/equation.c        | 30 +++++++++++++++++++++++++-
 kernel/bpf/equation.h        |  2 +-
 kernel/bpf/join.c            | 42 +++++++++++++++++++++++++++++++-----
 4 files changed, 68 insertions(+), 7 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 5d80b4c604..340da56f4b 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -726,6 +726,7 @@ struct loop_stack_entry {
 	/* an xreg: how many times the program came back to the header */
 	struct scalar trip_index;
 	bool trip_widened;	/* it was moved to a threshold, or it does not grow */
+	u32 pkt_falls;		/* joins that left fewer checked bytes, see pkt_range_falls() */
 	/*
 	 * The trip index at which a jump that the state passed leaves the loop.
 	 * Path-sensitive run: the bound that the jump on the iv saw.
diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 082e0b92e5..0db500e225 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -1528,6 +1528,31 @@ u16 bpf_args_with_equation(const struct bpf_verifier_state *st)
 	return args;
 }
 
+/*
+ * A pointer minus a pointer to the same object: the result is a number, 'off - off'. A loop can
+ * need more trips to find its range, so wait until an unproven insn needs it. @insn is "r1 -= r2".
+ */
+static bool subs_ptrs(struct bpf_verifier_env *env, const struct bpf_insn *insn)
+{
+	const struct bpf_verifier_state *st = env->cur_state;
+	const struct bpf_reg_state *dst, *src;
+
+	if (st->speculative || insn->dst_reg >= BPF_REG_FP || insn->src_reg > BPF_REG_FP)
+		return false;
+	dst = &cur_regs(env)[insn->dst_reg];
+	src = &cur_regs(env)[insn->src_reg];
+	if (dst->type == SCALAR_VALUE ||
+	    !ptr_off_is_tracked(env, dst) || !ptr_off_is_tracked(env, src) ||
+	    !bpf_same_memory_origin(dst, src))
+		return false;
+	/* the insn writes r1, so before it r1 is needed only for the result */
+	if (env->path_sensitive ||
+	    bpf_xreg_in_data_deps(env, st, st->curframe, insn->dst_reg))
+		return true;
+	env->imprecise |= !env->err;
+	return false;
+}
+
 /* Note the operands. Delete the equations of the registers that the insn writes. */
 void bpf_equations_before_insn(struct bpf_verifier_env *env)
 {
@@ -1549,6 +1574,7 @@ void bpf_equations_before_insn(struct bpf_verifier_env *env)
 	eq_env->fill_xreg = VAR_NONE;
 	eq_env->has_arg_expr = 0;
 	eq_env->equation_added = eq_env->divided = false;
+	eq_env->subs_ptrs = alu && src_is_reg && op == BPF_SUB && subs_ptrs(env, insn);
 	for (i = 0; i < 2; i++) {
 		r = i ? insn->src_reg : insn->dst_reg;
 		eq_env->has_expr[i] = eq_env->is_ptr[i] = false;
@@ -1561,7 +1587,7 @@ void bpf_equations_before_insn(struct bpf_verifier_env *env)
 		} else if (r <= BPF_REG_FP && cur_regs(env)[r].type != NOT_INIT) {
 			eq_env->operand_bounds[i] = *scalar_of(&cur_regs(env)[r]);
 			eq_env->has_expr[i] =
-				assign_sym(env, bpf_reg_to_xreg(st, r), false,
+				assign_sym(env, bpf_reg_to_xreg(st, r), eq_env->subs_ptrs,
 					   &eq_env->operand_expr[i], &eq_env->is_ptr[i]);
 		}
 	}
@@ -1963,6 +1989,8 @@ int bpf_equations_after_insn(struct bpf_verifier_env *env)
 		ok = eq_env->fill_xreg != VAR_NONE &&
 		     assign_sym(env, eq_env->fill_xreg, true, &expr, &was_ptr) &&
 		     was_ptr == is_ptr && expr_low_bits(env, res, &expr, eq_env->fill_bits);
+	else if (eq_env->subs_ptrs)
+		ok = !is_ptr && alu_linear(env, insn, res, &expr);
 	else if (op == BPF_MOV ? is_ptr != eq_env->is_ptr[1] :
 		 is_ptr != eq_env->is_ptr[0] + eq_env->is_ptr[1])
 		ok = false;
diff --git a/kernel/bpf/equation.h b/kernel/bpf/equation.h
index 0b44599020..f98ad86a21 100644
--- a/kernel/bpf/equation.h
+++ b/kernel/bpf/equation.h
@@ -92,7 +92,7 @@ struct bpf_equation_env {
 	s32 insn_idx;
 	struct expr operand_expr[2];
 	struct scalar operand_bounds[2];
-	bool has_expr[2], is_ptr[2], equation_added, divided;
+	bool has_expr[2], is_ptr[2], equation_added, divided, subs_ptrs;
 	/* the arguments of a call, or the address of a load that overwrites it */
 	struct expr arg_expr[MAX_BPF_REG];
 	u16 has_arg_expr;
diff --git a/kernel/bpf/join.c b/kernel/bpf/join.c
index 1383eb5315..9b393c70e0 100644
--- a/kernel/bpf/join.c
+++ b/kernel/bpf/join.c
@@ -26,6 +26,7 @@ struct join {
 	bool widen;
 	u32 fr;
 	u32 xregno;		/* see MAX_BPF_XREG, BPF_REG_FP for stack args */
+	bool pkt_fell;		/* a packet pointer has fewer checked bytes left */
 	int err;
 };
 
@@ -107,25 +108,53 @@ static u32 join_pkt_id(struct bpf_verifier_env *env, const struct bpf_reg_state
 	return new.id;
 }
 
+/*
+ * A loop can take from the bytes that are left in each trip, for as long as the pointer has a
+ * limit. No check in the loop is for this pointer, so there is no other end:
+ *	loop { if (p - data > 4000) break; p++; }
+ * The first joins can show what the paths of the body leave. Then give up half of the bytes each
+ * time. The last ones go one by one, because a check in a loop, mostly for a few bytes, can keep
+ * them. Trips do not count: some are peeled, or widen only a number. Metadata keeps all bytes, it
+ * has no length that can prove the access instead.
+ *
+ * @return how many bytes to give up that are left in both states
+ */
+static s64 pkt_range_falls(struct join *j, const struct bpf_reg_state *old,
+			   const struct bpf_reg_state *src)
+{
+	const struct loop_stack_entry *top = bpf_top_loop(j->dst->frame[j->dst->curframe]);
+	s64 left = pkt_bytes_left(src);
+
+	/* a join at the entry of a function has call_loop, that is not on the stack */
+	if (!j->env->bypass_spec_v1 || src->type != PTR_TO_PACKET || !top ||
+	    top->loop != j->leftover_loop || !j->widen || old->range < 0 || src->range < 0 ||
+	    left >= pkt_bytes_left(old))
+		return 0;
+	j->pkt_fell = true;
+	if (top->pkt_falls < 16 || (left > 0 && left <= 64))
+		return 0;
+	return left > 0 ? min(left / 2, left - 64) : S32_MAX;
+}
+
 /* The bytes that are left after the pointer in both states are left in the join */
 static void join_pkt(struct join *j, struct bpf_reg_state *dst, const struct bpf_reg_state *src)
 {
 	struct bpf_reg_state old = *dst;
 	struct cnum64 both = cnum64_union(old.r64, src->r64);
+	s64 falls = pkt_range_falls(j, &old, src), range = 0;
 
 	dst->id = join_pkt_id(j->env, &old, src);
 	join_range(j, dst, src);
 	dst->pkt_min_len = min(pkt_min_len(&old), pkt_min_len(src));
 	if (old.r64.size == dst->r64.size && src->r64.size == dst->r64.size) {
 		if (old.range != src->range)
-			dst->range = max(min(old.range, src->range), 0);
+			dst->range = max(min(old.range, src->range) - falls,
+					 falls ? dst->pkt_min_len : 0);
 		return;
 	}
 	if (pkt_has_bytes_left(&old) && pkt_has_bytes_left(src) && pkt_has_bytes_left(dst))
-		dst->range = reg_smax(dst) + min(pkt_bytes_left(&old), pkt_bytes_left(src));
-	else
-		dst->range = 0;
-	dst->range = max(dst->range, dst->pkt_min_len);
+		range = reg_smax(dst) + min(pkt_bytes_left(&old), pkt_bytes_left(src)) - falls;
+	dst->range = max(range, dst->pkt_min_len);
 	/* pointers that share an id have ranges of the same size */
 	if (cnum64_umax(dst->r64) > MAX_PACKET_OFF || dst->r64.size != both.size)
 		dst->id = bpf_new_id(j->env);
@@ -216,6 +245,7 @@ static void join_func(struct join *j, struct bpf_func_state *dst, struct bpf_fun
 		s = &src->loop_stack[i];
 		d->trip = max(d->trip, s->trip);
 		d->held_cnt = min(d->held_cnt, s->held_cnt);
+		d->pkt_falls = max(d->pkt_falls, s->pkt_falls);
 	}
 	for (i = 0; i < BPF_REG_FP; i++) {
 		j->xregno = i;
@@ -264,6 +294,8 @@ int bpf_states_join(struct bpf_verifier_env *env, struct bpf_verifier_state *dst
 	for (j.fr = 0; j.fr <= dst->curframe; j.fr++)
 		join_func(&j, dst->frame[j.fr], src->frame[j.fr],
 			  bpf_frame_live_regs(env, dst, j.fr));
+	if (j.pkt_fell)
+		bpf_top_loop(dst->frame[dst->curframe])->pkt_falls++;
 	bpf_equations_post_join(env, dst, src);
 	dst->max_held_cnt = max(dst->max_held_cnt, src->max_held_cnt);
 	/*
