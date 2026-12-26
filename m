Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291309;
	b=24vSL1Jhhmz26hUfb5j8b8eGYnYWZb9LxmUt1dsfQIsDAnBeaolGVuUFVFF1q9rwxxwc
	 nAY4stC9uzjZbdIaQ5sJG86yAzUBNpuA0NghnEX0rfqk0CEm52TuaxY36xYc35BCvTHzH
	 ouZPgzwjjn4bCukEvZR1w6nFF+hrlNg0lw/v8gfeXVp23iBwbnv2qD46j4zHEmmBrUQfV
	 A9ukNWaiiQrH/bfcQHYFnqcAFve0L7+JPqO3oZIVZOxR88oiOcNAXRIVwX4S1g39TXa7U
	 bmtPE79wXp3RXDgg4K7pZktCH1NoqoIV5Xi0TGDA1U+ET6FeSx4cdT+8rWtHKk0D0Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LSd7Qab/PcS2inAJlKZQVUZbPfuNK04pawV4A89X6dQ=;
	b=CLB0zxmgnj/FOH4/CfBQ98z/Y8sOzAV/0ZPUHVFX/ehRc79JBpeuaG16MS1dRWpFRI2d
	 +HWhUTvSfP0OSurR5bV4HaWjXock8DFYIOgofobgf18/MpBJhK+MwA6qVPV2f6bFi8Dq2
	 o2zZ2RMkyro5VS9Spyj+Km+nwE0a2gOs9nDmeE0JuTUXlQGK0y1Q1Ih6MVo7DUgvm1xC3
	 R0X+x9qbkcehIaSye4xnFlp6UtPOb8Yi1PljnbvCHsndkaVjugbUQx2pQ+rW19H1PWPE5
	 DQ/tMC+LAIf2KeKWEF7TyrLwfKTeKlpkwMgV/ywaljpG6P7t2IBhuN0rhire3V5MPqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=e5NxJZ8O;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D29606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=e5NxJZ8O
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so37726585e9.2
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291307; x=1798896107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSd7Qab/PcS2inAJlKZQVUZbPfuNK04pawV4A89X6dQ=;
        b=e5NxJZ8OBUc45ph9NjUkzp8xkigHXu8LAwbXqU9fpaWjSE4Pz6+mPHWN5M35KeKNnU
         ZGJJr/hqkGf7/ateit+fIGPL6coz2Fb4HC6Kvzpb+13wBBrtMjBVPELnSf82eKqucspw
         u0ccUtjO2iUd5IFpuFsowcv9c/nUxDGcPLw8ZJJ7KW3ipfKR2VsZszFe7C/SFiXaUHIj
         f3N53v9sPer5uGoiiGeVTadOWFLPqrLKqraKJknafwTxHuvBYvmg7J3ZyL+ap1s3ZqWt
         lUuL9EA8ADn0siKnqaP1h2revZ3QSXZBLiBj10bSyb9Eiw4039KwxE0Uzd9VvrHIuZkv
         mHwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291307; x=1798896107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSd7Qab/PcS2inAJlKZQVUZbPfuNK04pawV4A89X6dQ=;
        b=s1HccqmR2hrlZ8HdjWDskvgFyslfVweHgIocy553eYIL+iVpnOSVOuACymfg01EV/y
         mT8oM1MSxItoAFZk8VMl3SZCEl7rqzPnYqtyQb6dhyYX4Jhbi0Vn6/Tm61mAH6TtZjw8
         6yU0DopsxrhZLThTjRp85XCfUFk+4+gz7unOZUC5vEOgTEZpiex9B9M7l//h3k+gKdYe
         02LoBoRax1eNMIXxELz1aBnLtSa5vXYKutiMemVZ+nJHHzDRoCzw2a8I9s5+C5wcifEr
         7LiikzmckfepfoGxiyGu/ZnTI7OgjGwpjgoVhLGs+Q8eZlRrOCRnSlo/+p/6v4zFWHE5
         8sXg==
X-Gm-Message-State: AB4q+uEKxCgjD0nurlhWlR/IgVVLR84TVK27DyNQJagp6FzogOYyx9Jb
	OApgvHAJDlDufThnAqb6FwzDe2Fum0C3yV8pcmF2t2bRA5Z4S7LRxjShKhpwO8sR/TdByuGPSM0
	nyKTEqNw0hL0=
X-Gm-Gg: AZFdTZc2bVmMvyzwd/K8wnsBA6MWHERvv0ymgdbtfqAbJBAnzxOPFYKbexGNePc/97u
	3EcfENd/arCJSbfqzMEj1PXUP/+KB+NJXfz9nIL9mzSSFSazBHGOz4+NfM7nEcJ8ypCw0okSKSO
	8b1Vec9WzMiMt543bwbmzXubzY7ly7Jts/JJEBX3PMyR7EWMdj3bHxTu7OEJDRN+VEirs0IxInM
	M+4bZganKKCdMqO+EnQjjzQPl9XqOrltrHI/rLqmRyLDUTH4Czgc1YYptiMKCs5Jmx9AM5g9YBW
	8rvnFnfkm4hUZqGihclJwocqqP7BZDujwewv5Z5lqlPTPO77B2MNAyyx663ffxnd3ZR0chh9ldV
	oJYY1dDb27qGFy3QBvi4zVlKH1gvIOSwVNEWoPrrcpQ8lmnwvsaqJxi/umYwD9PqUEK4ej4OiiM
	VWr7PiTuDwNskisjb3FD41TvlDgz5i74Luzob3gca+Vwt2peK7P0mbxvccdwZMDdytT6c9ZhrQL
	Uh/UmJCxxUfLYyLhl+18cQpnrXPrj2wqKYoV+qFrrIKyH1F+Q3rvW8Al/x28lpCDlKxpuT7Altc
	fcUbXpPSClh+VfW/EbNnBgS+3pjIQjS7gL+GFTnPCbn+HxauL49j9dLm7zvajqaKFE7XOhfhz9/
	aIphaOUJ7mxr4s5LzDdIzDRqcOFgqhfrz/Q3JI4Pzbkp/Duqw2KiiJiU0PSTm5iTw9dPOD8b82y
	p7ynMIDQ0zckfyLNSJ/qAqmB8vO0X/mkIloRxZ8LYMEH1SJua2MFW3AnLfsTR+tiDsqLQWO1LtA
	dz5vtl8/0mFcapr7il2QJw1l29JKPdLgssRbTZIOLJqIHQq
X-Received: by 2002:a05:600c:4746:b0:4bd:cc5a:d91 with SMTP id 5b1f17b1804b1-4bdcf8ce812mr253613645e9.24.1798291307144;
        Sat, 26 Dec 2026 05:21:47 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:46 -0800 (PST)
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
Subject: [PATCH bpf-next v2 06/15] bpf: Search the equations for the largest offset of an access
Date: Sat, 26 Dec 2026 14:21:17 +0100
Message-ID: <20261226132126.95296-7-sebastian@sebastiandrazsky.com>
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

For a load from buf[off + i] only the range of the pointer counts: the
largest off plus the largest i. So this is refused, although for __u16
off, len and i the two jumps are a complete check:

  if (off + len > 64) return;		sum = off + len, sum <= 64
  if (i >= len) return;			i = len + d, d < 0
  x = buf[off + i];			off + i = off + len + d = sum + d

bpf_equations_max_sum() adds two numbers and looks for one equation that
has both. This check needs two of them, so add a search.

Keep a sum of up to four terms. An equation says that a sum of three syms
is 0. So a multiple of it can be added to replace one sym by the others.
Each form of the sum is the same number mod 2^64. The smallest bound of all
forms holds, and a search that stops early is only less precise.

Most proofs get shorter with each step. Try those steps first, then allow
one and then two that do not make the sum shorter. The limits are 4 steps
and 64 forms. The selftest index_in_second_part needs all 4 steps.

The search does not start if the ranges show the bound, and it stops at the
bound that the caller needs. The smallest bound counts for the stack, where
the bytes that a call can use are marked, and for a map value with a lock,
a timer or a kptr, which the call must not reach.

If the range of a pointer does not fit, search for its largest offset and
refine the pointer. This works for memory with a known end, see mem_end():
the stack, map values and PTR_TO_MEM. It covers loads and stores, memory
arguments with and without a size, map keys and map values. An access that
fits pays nothing.

The example loads with the next patch, which relates i and len. The
equations of pointers need CAP_PERFMON, so this patch does too. If the
program adds off and i before it adds the pointer, the range of that sum
shows the bound, also without CAP_PERFMON.

The equations of the arguments of a call are gone before the check, and so
are those of r1 in r1 = *(u8 *)(r1 + 0). The arguments have a copy. Keep
one for the address of such a load too.

For a memory argument with a size, refine the pointer first. The largest
size is then computed for the offset that is left.

The search can also make nested loops over numbers cost far more. This one
loads today with 146586 insns and is refused with this patch, after
4752620. All numbers are __u32, the tables are of char and just large
enough, and there is a barrier_var(r) behind the sum:

  n = skb->hash & 63;
  for (i = 0; i < n; i++)
	for (j = 0; j < n; j++)
		for (k = 0; k < n; k++) {
			if (a[k + j + 2] > b[4 * k + 2 * i + 2]) break;
			for (l = 0; l < n; l++) {
				r += c[i + 2];
				if (d[l + j + 2] > e[l + 16 * i]) break;
			}
		}

It was found by a search for such programs. Of 22400 random loop nests none
is lost with the whole series, and one more loads.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h |   3 +-
 kernel/bpf/equation.c        | 217 ++++++++++++++++++++++++++++++++---
 kernel/bpf/equation.h        |  32 +++++-
 kernel/bpf/verifier.c        |  62 ++++++++--
 4 files changed, 288 insertions(+), 26 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index aa634b9c37..2841989c69 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -3295,7 +3295,8 @@ int bpf_equations_copy(struct bpf_verifier_env *env, struct bpf_equations *dst,
 		       const struct bpf_equations *src);
 void bpf_equations_free(struct bpf_equations *eqs);
 void bpf_equations_clean(struct bpf_verifier_env *env, struct bpf_verifier_state *st);
-s64 bpf_equations_max_sum(struct bpf_verifier_env *env, int regno1, int regno2);
+s64 bpf_equations_max_sum(struct bpf_verifier_env *env, int regno1, int regno2, s64 enough);
+void bpf_equations_refine_ptr(struct bpf_verifier_env *env, int regno, s64 max);
 void bpf_equations_before_insn(struct bpf_verifier_env *env);
 int bpf_equations_after_insn(struct bpf_verifier_env *env);
 void bpf_equations_forget_xreg(struct bpf_verifier_env *env, struct bpf_verifier_state *st,
diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 7e08e91065..fce9cf09c4 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -1083,26 +1083,211 @@ void bpf_equations_fork(struct bpf_verifier_env *env, struct bpf_verifier_state
 	propagate_bounds(env, st, false);
 }
 
-/* The largest sum of two arguments of a call: numbers, or offsets of pointers. Modulo 2^64. */
-s64 bpf_equations_max_sum(struct bpf_verifier_env *env, int regno1, int regno2)
+/* @sum += @factor * @expr. False if it has too many terms. */
+static bool sum_add(struct sum *sum, struct expr expr, s64 factor)
+{
+	u32 i;
+
+	expr = expr_scale(expr, factor, 0);
+	sum->off += expr.off;
+	if (!expr.coef)
+		return true;
+	for (i = 0; i < sum->cnt && sum->term[i].var != expr.var; i++)
+		;
+	if (i == MAX_TERMS)
+		return false;
+	if (i == sum->cnt)
+		sum->term[sum->cnt++] = make_expr(expr.coef, expr.var, 0);
+	else if (sum->term[i].coef == -expr.coef)
+		sum->term[i] = sum->term[--sum->cnt];
+	else
+		sum->term[i].coef += expr.coef;
+	return true;
+}
+
+/* The sum stays the same: @sym_eq says that a sum of three syms is 0. Take out the sym at @pos. */
+static bool sum_rewrite(struct sum *sum, const struct bpf_sym_equation *sym_eq, int pos)
+{
+	struct expr factor;
+	u32 i, k;
+
+	for (i = 0; i < sum->cnt && sum->term[i].var != (VAR_SYM | sym_eq->sym[pos]); i++)
+		;
+	if (i == sum->cnt)
+		return false;
+	factor = make_expr(0, 0, sum->term[i].coef);
+	if (!bpf_expr_div_exact(&factor, 0, sym_eq->coef[pos]))
+		return false;
+	sum->off -= factor.off * sym_eq->off;
+	for (k = 0; k < 3; k++)
+		if (!sum_add(sum, sym_expr(sym_eq->coef[(pos + k) % 3],
+					   sym_eq->sym[(pos + k) % 3], 0), -factor.off))
+			return false;
+	return true;
+}
+
+static s64 sum_max(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
+		   const struct sum *sum)
+{
+	struct scalar bounds, term;
+	u32 i;
+
+	bpf_add_cost(env, sum->cnt + 1, BPF_COST_COPY);
+	scalar_set_const(&bounds, sum->off);
+	for (i = 0; i < sum->cnt; i++) {
+		eval_expr_nosync(env, st, &sum->term[i], &term);
+		scalar_add_scaled(&bounds, &bounds, &term, 1);
+	}
+	scalar_bounds_sync(&bounds);
+	return cnum64_smax(bounds.r64);
+}
+
+/*
+ * Make the next form of the sum at @depth, with an equation that has one of its syms: first the
+ * forms with fewer terms, and then the others, if this form can still get longer.
+ */
+static bool sum_next_form(struct bpf_verifier_env *env, const struct bpf_equations *eqs, u32 depth)
 {
 	struct bpf_equation_env *eq_env = env->eq_env;
+	struct sum_form *form = &eq_env->forms[depth], *next = form + 1;
+	u32 cnt = form->sum.cnt, link, i;
+	u64 var;
+
+	while (form->link || form->term < (form->longer ? 2 * cnt : cnt)) {
+		bpf_add_cost(env, 1, BPF_COST_COPY);
+		if (!form->link) {
+			var = form->sum.term[form->term++ % cnt].var;
+			if (var_is_sym(var))
+				form->link = eq_env->scratch[var_symno(var)].first_use;
+			continue;
+		}
+		link = form->link - 1;
+		form->link = eq_env->use_links[link];
+		/* no equation is good for two steps */
+		for (i = 1; i <= depth && eq_env->forms[i].equation != link / 3; i++)
+			;
+		if (i <= depth || is_op(&eqs->sym_equations[link / 3]))
+			continue;
+		bpf_add_cost(env, 1, BPF_COST_XREG);
+		next->sum = form->sum;
+		if (!sum_rewrite(&next->sum, &eqs->sym_equations[link / 3], link % 3) ||
+		    (next->sum.cnt >= cnt) != (form->term > cnt))
+			continue;
+		next->equation = link / 3;
+		next->longer = form->longer - (next->sum.cnt >= cnt);
+		next->term = next->link = 0;
+		return true;
+	}
+	return false;
+}
+
+static bool sum_has_sym(const struct sum *sum)
+{
+	u32 i;
+
+	for (i = 0; i < sum->cnt; i++)
+		if (var_is_sym(sum->term[i].var))
+			return true;
+	return false;
+}
+
+/*
+ * The largest value of the sum in forms[0]. An equation can replace some of its terms:
+ *
+ *	sum = off + len; if (sum > 64) return; if (i >= len) return; buf[off + i];
+ *
+ *	off + i			one term for two:	i = len + sym0		sym0 < 0
+ *	off + len + sym0				off + len = sum		sum <= 64
+ *	sum + sym0		< 64
+ *
+ * Each form is the same number mod 2^64. So the smallest bound holds, whatever the search finds.
+ * It stops at @enough. An access that the ranges prove does not get here, unless it is a call that
+ * uses the stack or a map value with a lock, a timer or a kptr.
+ */
+static s64 max_of_sum(struct bpf_verifier_env *env, const struct bpf_verifier_state *st, s64 enough)
+{
+	struct sum_form *forms = env->eq_env->forms;
+	s64 max = sum_max(env, st, &forms[0].sum);
+	int depth, cnt = 0, longer;
+
+	if (max <= enough || !sum_has_sym(&forms[0].sum) || !st->equations.sym_equation_cnt ||
+	    !link_sym_equations(env, &st->equations))
+		return max;
+	/* Few steps make a sum shorter, and each proof ends with them: the others are rare */
+	for (longer = 0; longer <= MAX_LONGER; longer++) {
+		forms[0].longer = longer;
+		forms[0].term = forms[0].link = 0;
+		depth = 0;
+		while (cnt < MAX_FORMS && depth >= 0 && max > enough && !over_limit(env)) {
+			if (depth == MAX_REWRITES || !sum_next_form(env, &st->equations, depth)) {
+				depth--;
+				continue;
+			}
+			depth++;
+			/* a round before this one had the forms with fewer long steps */
+			if (forms[depth].longer)
+				continue;
+			cnt++;
+			max = min(max, sum_max(env, st, &forms[depth].sum));
+		}
+	}
+	return max;
+}
+
+/* The number in @regno before the insn deleted its equation */
+static bool operand_number(struct bpf_verifier_env *env, int regno, struct expr *expr)
+{
 	struct bpf_verifier_state *st = env->cur_state;
-	struct equation_pos pos = {};
-	struct expr neg, sum;
+	bool is_ptr;
+
+	if (regno < 0 || regno >= MAX_BPF_REG)
+		return false;
+	if (!(env->eq_env->has_arg_expr & BIT(regno)))
+		return bpf_xreg_expr(env, st, bpf_reg_to_xreg(st, regno), expr, &is_ptr);
+	*expr = env->eq_env->arg_expr[regno];
+	return true;
+}
+
+/*
+ * An access needs that the pointer in @regno is not above @max, but its range is larger:
+ *	if (off + len > 64) return; if (i >= len) return; buf[off + i]
+ */
+void bpf_equations_refine_ptr(struct bpf_verifier_env *env, int regno, s64 max)
+{
+	struct bpf_verifier_state *st = env->cur_state;
+	struct sum *sum;
 	struct scalar bounds;
-	s64 max = S64_MAX;
+	struct expr expr;
+
+	if (!env->eq_env || !env->bypass_spec_v1 || st->speculative ||
+	    !operand_number(env, regno, &expr) || !expr.coef)
+		return;
+	sum = &env->eq_env->forms[0].sum;
+	*sum = (struct sum){};
+	sum_add(sum, expr, 1);
+	scalar_set_unknown(&bounds);
+	bounds.r64 = cnum64_from_srange(S64_MIN, max_of_sum(env, st, max));
+	scalar_bounds_sync(&bounds);
+	refine_ptr(env, st, scalar_of(&cur_regs(env)[regno]), &bounds);
+}
+
+/*
+ * The largest sum of two arguments of a call: numbers, or offsets of pointers. Modulo 2^64.
+ * The caller does not need less than @enough.
+ */
+s64 bpf_equations_max_sum(struct bpf_verifier_env *env, int regno1, int regno2, s64 enough)
+{
+	struct bpf_equation_env *eq_env = env->eq_env;
+	struct sum *sum;
 
 	if (!eq_env || regno1 < 0 || regno2 < 0 ||
 	    (~eq_env->has_arg_expr & (BIT(regno1) | BIT(regno2))))
-		return max;
-	neg = expr_scale(eq_env->arg_expr[regno2], -1, 0);
-	while (bpf_find_next_diff(env, &st->equations, &eq_env->arg_expr[regno1], &neg, &pos,
-				  &sum)) {
-		bpf_eval_expr(env, st, &sum, &bounds);
-		max = min(max, cnum64_smax(bounds.r64));
-	}
-	return max;
+		return S64_MAX;
+	sum = &eq_env->forms[0].sum;
+	*sum = (struct sum){};
+	sum_add(sum, eq_env->arg_expr[regno1], 1);
+	sum_add(sum, eq_env->arg_expr[regno2], 1);
+	return max_of_sum(env, env->cur_state, enough);
 }
 
 /* Insns write */
@@ -1322,6 +1507,12 @@ void bpf_equations_before_insn(struct bpf_verifier_env *env)
 			if (bpf_xreg_expr(env, st, bpf_xreg(fr, r), &eq_env->arg_expr[r], &is_ptr))
 				eq_env->has_arg_expr |= BIT(r);
 	}
+	/* r1 = *(u8 *)(r1 + 0): the check of the access needs the address */
+	r = insn->src_reg;
+	if (class == BPF_LDX && r < BPF_REG_FP && (def & BIT(r)) &&
+	    !tnum_is_const(cur_regs(env)[r].var_off) && eqs->xreg_equation_cnt &&
+	    bpf_xreg_expr(env, st, bpf_xreg(fr, r), &eq_env->arg_expr[r], &is_ptr))
+		eq_env->has_arg_expr |= BIT(r);
 	for (r = 0; r < BPF_REG_FP && def >> r && eqs->xreg_equation_cnt; r++) {
 		if (!(def & BIT(r)))
 			continue;
diff --git a/kernel/bpf/equation.h b/kernel/bpf/equation.h
index 2142869092..0b44599020 100644
--- a/kernel/bpf/equation.h
+++ b/kernel/bpf/equation.h
@@ -44,6 +44,31 @@ struct equation_pos {
 	u32 next, seen_cnt;
 };
 
+/*
+ * The limits of max_of_sum(). A sum starts with three terms at most, a rewrite can need one more
+ * for a while. The longest known proof needs all four rewrites.
+ */
+#define MAX_TERMS	4
+#define MAX_REWRITES	4
+#define MAX_LONGER	2	/* rewrites that do not make the sum shorter */
+#define MAX_FORMS	64
+
+/* A sum of numbers */
+struct sum {
+	struct expr term[MAX_TERMS];	/* they have no off */
+	u32 cnt;
+	u64 off;
+};
+
+/* The sum after some rewrites, and where the search for the next one is */
+struct sum_form {
+	struct sum sum;
+	u32 equation;	/* the last rewrite used it */
+	u32 longer;	/* so many of the next rewrites may keep or raise the term count */
+	u32 term;	/* the terms that were tried: first to shorten the sum, then all */
+	u32 link;	/* the next use of the sym in the last of them, see link_sym_equations() */
+};
+
 /* Scratch data of a function about a sym */
 struct sym_scratch {
 	u32 use_cnt;		/* equations that use it */
@@ -68,14 +93,15 @@ struct bpf_equation_env {
 	struct expr operand_expr[2];
 	struct scalar operand_bounds[2];
 	bool has_expr[2], is_ptr[2], equation_added, divided;
-	/* the arguments of a call */
-	struct expr arg_expr[BPF_REG_5 + 1];
-	u8 has_arg_expr;
+	/* the arguments of a call, or the address of a load that overwrites it */
+	struct expr arg_expr[MAX_BPF_REG];
+	u16 has_arg_expr;
 	u64 fill_xreg;
 	u32 fill_bits;
 	/* the operand of a jump and its bounds, see refine_from_reg() */
 	struct expr jump_expr;
 	struct scalar jump_bounds;
+	struct sum_form forms[MAX_REWRITES + 1];	/* each is made of the one before it */
 	/* equation_join.c */
 	struct bpf_verifier_state join_state;	/* it has equations and no frames */
 	struct join_phi *phis;
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 3d6da088c5..cbb9f7fe0d 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -5336,6 +5336,21 @@ static bool may_access_direct_pkt_data(struct bpf_verifier_env *env,
 	}
 }
 
+/* Where the memory of the pointer ends, S64_MAX if that is not known here */
+static s64 mem_end(const struct bpf_reg_state *reg)
+{
+	switch (base_type(reg->type)) {
+	case PTR_TO_STACK:
+		return 0;
+	case PTR_TO_MAP_VALUE:
+		return map_mem_size(reg->map_ptr);
+	case PTR_TO_MEM:
+		return reg->mem_size;
+	default:
+		return S64_MAX;
+	}
+}
+
 static int check_packet_access(struct bpf_verifier_env *env, struct bpf_reg_state *reg, argno_t argno, int off,
 			       int size, bool zero_size_allowed)
 {
@@ -7804,6 +7819,20 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 	return 0;
 }
 
+/*
+ * The access ends @end bytes after the pointer. If that can be too far, ask the equations.
+ */
+static void refine_far_ptr(struct bpf_verifier_env *env, const struct bpf_reg_state *reg,
+			   argno_t argno, s64 end)
+{
+	s64 size = mem_end(reg);
+	int regno = reg_from_argno(argno);
+
+	if (size != S64_MAX && reg_smax(reg) > size - end && regno >= 0 &&
+	    reg == &cur_regs(env)[regno] && !tnum_is_const(reg->var_off))
+		bpf_equations_refine_ptr(env, regno, size - end);
+}
+
 /* check whether memory at (regno + off) is accessible for t = (read | write)
  * if t==write, value_regno is a register which value is stored into memory
  * if t==read, value_regno is a register which will receive the value from memory
@@ -7827,6 +7856,7 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 		bpf_note_needs_ptr(env, reg);
 		return err;
 	}
+	refine_far_ptr(env, reg, argno, (s64)off + size);
 
 	if (reg->type == PTR_TO_MAP_KEY) {
 		if (t == BPF_WRITE) {
@@ -8594,16 +8624,25 @@ enum bpf_mem_size_failure {
 static u32 size_at_max_offset(struct bpf_verifier_env *env, struct bpf_reg_state *mem_reg,
 			      struct bpf_reg_state *size_reg, argno_t mem_argno, argno_t size_argno)
 {
-	u32 type = base_type(mem_reg->type);
-	s64 end;
+	u32 min_size = reg_umin(size_reg), max_size = reg_umax(size_reg);
+	s64 end = mem_end(mem_reg), max_off = reg_smax(mem_reg);
 
-	if ((type != PTR_TO_MAP_VALUE && type != PTR_TO_MEM && type != PTR_TO_STACK) ||
-	    reg_smin(mem_reg) <= -BPF_MAX_VAR_OFF || reg_smax(mem_reg) >= BPF_MAX_VAR_OFF)
-		return reg_umax(size_reg);
-	end = bpf_equations_max_sum(env, reg_from_argno(mem_argno), reg_from_argno(size_argno));
-	end = clamp(end, reg_smax(mem_reg) + (s64)reg_umin(size_reg),
-		    reg_smax(mem_reg) + (s64)reg_umax(size_reg));
-	return end - reg_smax(mem_reg);
+	if (end == S64_MAX || reg_smin(mem_reg) <= -BPF_MAX_VAR_OFF ||
+	    max_off >= BPF_MAX_VAR_OFF || min_size == max_size)
+		return max_size;
+	/*
+	 * The bytes of the stack that the call can use are marked, and a map value can have a lock
+	 * or a kptr behind the buffer. So there the smallest bound counts.
+	 */
+	if (base_type(mem_reg->type) == PTR_TO_STACK ||
+	    (base_type(mem_reg->type) == PTR_TO_MAP_VALUE &&
+	     !IS_ERR_OR_NULL(mem_reg->map_ptr->record)))
+		end = max_off + min_size;
+	else if (max_off + max_size <= end)
+		return max_size;
+	end = bpf_equations_max_sum(env, reg_from_argno(mem_argno), reg_from_argno(size_argno),
+				    end);
+	return clamp(end, max_off + min_size, max_off + max_size) - max_off;
 }
 
 /* verify arguments to helpers or kfuncs consisting of a pointer and an access
@@ -8664,6 +8703,8 @@ static int check_mem_size_reg(struct bpf_verifier_env *env,
 		goto size_error;
 	}
 
+	/* This can lower the maximum offset, so it goes first */
+	refine_far_ptr(env, mem_reg, mem_argno, reg_umin(size_reg));
 	size = size_at_max_offset(env, mem_reg, size_reg, mem_argno, size_argno);
 	if (access_type & BPF_READ)
 		err = check_helper_mem_access(env, mem_reg, mem_argno, size,
@@ -8711,6 +8752,7 @@ static int check_mem_reg(struct bpf_verifier_env *env, struct bpf_reg_state *reg
 	size = (is_subprog(meta) &&
 		base_type(reg->type) == PTR_TO_STACK) ? -(int)mem_size : mem_size;
 
+	refine_far_ptr(env, reg, argno, mem_size);
 	if (access_type & BPF_READ)
 		err = check_helper_mem_access(env, reg, argno, size, BPF_READ, true, meta,
 					      known_memory);
@@ -10341,6 +10383,7 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 			return -EFAULT;
 		}
 		key_size = meta->map.ptr->key_size;
+		refine_far_ptr(env, reg, argno, key_size);
 		err = check_helper_mem_access(env, reg, argno, key_size, BPF_READ, false, meta,
 					      NULL);
 		if (err)
@@ -10370,6 +10413,7 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 			return -EFAULT;
 		}
 
+		refine_far_ptr(env, reg, argno, meta->map.ptr->value_size);
 		err = check_helper_mem_access(env, reg, argno, meta->map.ptr->value_size,
 					      arg_type & MEM_WRITE ? BPF_WRITE : BPF_READ,
 					      false, meta, NULL);
