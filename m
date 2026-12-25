Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204219;
	b=1XhryCvtry2UXaqIF1tWw8ZmlECSeRKWfenHvwejdp26NMN+u1wgEyhr7tQMqyvVOtEI
	 B/WMX6cDwatSbE9rQYEKJunCi0pK4Dq6zcdCG2ExDbWetDxByvzKdWlAvNVUi0TEDeHHh
	 Vg6RW7TwezGGP54bqUk+avQJe9HEBffafdcdnunmUeCp/zk1Oil5XGxHVxuAHXEJt+bDf
	 oL15ISIWz02vKINGRpDloqbuB2YQdR5XtlrYZfCP9qAYHPHqjd4QPl209jGqNq/XxMDIP
	 h7tIFh2PDfQeF6nqSVjXBF28yJ5aqpxxfP8Ua953tgFSJHFmFXnJoL8wBIp8U6Mdi4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d/vpOGBZB0WJ4stLeHyGJ6Gd8KGXoXek/f1DpHTuaOA=;
	b=USo/Tk1r47QkaRDtdUE/uYVAJUKWVHm92TVbyDJWleRRseTasGgWX/zEdZtB8ESWzhxJ
	 qXk1lljtjt/ra1MJaafbr7Aba1jjsYgO8B5BwJ7+p5hUAHyKS03rMeT5kKadjO/+RgFuY
	 nnD87SzKu6f9XNcglkgdWG09392rU21Uplkg06guJrCZXGZBgK/VUtROXIMxHK955YWcZ
	 eZ0xDK2vaEhAjwyBwXLY3TZ+okwy1rSi8JYQ5AWhaLX47qdoHrEavaQWSQisrJ1lGGsPd
	 sHjZ0Mrf+cY7tj5reGNjXbEI2rXo7ORgg9ZlXTRtNSoIYjNrHh4yyZpCTG3rHDiJatw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=FE1CcPRB;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE31606A31F
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=FE1CcPRB
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1963891f8f.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204217; x=1798809017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/vpOGBZB0WJ4stLeHyGJ6Gd8KGXoXek/f1DpHTuaOA=;
        b=FE1CcPRBN3tv3Ba7pRnsjyPKVq0rYID8pyBBZcUktV+Vx89rq9y8TmX+zD5gqAzG/N
         J6rwfBqxBhFLm/vtrPg0NgQSfnUnnSSUkLE0SDMj+NezYLVQY9Hq+O38U26Ah19w1uLo
         uIiDK5ri9Snfq8F06+C59wVtmxprtAta5o5kKXZo4+wZO+nJ4cU/7pHu6kSizPu6AiqZ
         4wzXIXHKqYy3+bhatX5/PXR6PEHjyuo57XZNmLO99B2JP//6haWRi8/gLYvZqIQeES+C
         wGiR8CHq2a50quLX0ZfNyYJONjGt5O4+QrP2Qxqm8UEd5p4avNjVEH6zI4Gkqw3wPi9t
         ZVmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204217; x=1798809017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/vpOGBZB0WJ4stLeHyGJ6Gd8KGXoXek/f1DpHTuaOA=;
        b=fyA3c9uFa68T0upYlVb3uRGIqF3fbyfGG1KNtrJW/zsEBobTHHtw9f0y5Xn4G9LX4I
         Z7Gdgun9qCbLP+i9qdTVk9MnNfMpsG97dQqjqVXoo/oDM2TiAaSqIKTxSfWbfWptMG17
         A6XboauC8WPf7zQYf9lWRafG4BgScuZ2Dp3wP2FqRTb3QjcoG2n3S4utyeT1JhFfQtcG
         7uh88h/ACKXIUeMQbdNjy89U5dDB5j2j6d6Z67WHl3atwhUUiuG0EhdNJTorhcLJY+1L
         iMqKmWA60xcNpF9oAagWx68BFiR9FwvZqGnjIXEv6+E0UABZ+GQ/3R5SXGQwOoSnPXCF
         gwSQ==
X-Gm-Message-State: AB4q+uHo9z+4ok88YyE/RTdFykXMk8TGS1occRx9mnDzzTLXl3oEVSwe
	Q5lu1sjooSw8KC1WBdjMlGz1N+lnEjJHcerRYAxSMd8QLqzEJk8H4Xvc2O/vC7N0E+1TpCdqNn0
	oYm+6Zgtgvk8=
X-Gm-Gg: AZFdTZcHeOtfJWgg6SwEbLdwllwCVIYvKIyEBi+Gb0N5S1J/okegiP4VbacfXaCzQi+
	Xjd/s1XDP9YLIZ5yYaxuWYeuHWf46Xf57weUxQKUi6zLIC48qz6TcLn3zCb6t9RsEfadpRQMvPC
	Lk8hG0qq0Ar28W6qh+nmkzcjUq/5o23Ju0IhPUUmKenL6UGi2Pk4Q6QOmgFuVYPM2B/Cy6fi/xp
	p2TARnQeYumGAOLlu0K8cDKfupHf8RSoh0F2KCdF0XVGHQcHuxtOHOUvsDi4I6Q5/SYkELDnrEv
	GsFwnsy9NhR8cmoJmeQ9aNTb3g8JP1dpkv7pBmMrgD767WFoCziePe3GMCwXZOmEu9JOYQRtSYN
	pKFTKfYmfTurZkwNVaVbU0L5GuWu3iBQTvNgrJMQdcZxPUnDJZrHve5dJqrbSGo3d3mDyZx5UuX
	1NpUfW9riAi3QFmg8cjjCUHzWVkJdAFp82VEzL/6CZYRv5PFFkO47Y+2mUFtLQVZ5J1+9ksRaoZ
	9IM6Kwwo56FPXKDawFktA1VrOS6NpWYy/Fg0tXr+ebF6HEPfQTH+s+yknX3JTKk4KupdvGt/xbV
	M7XcNM898vHdEmj5D1Qt6IKPkPEHrRUDD6UTC++ADdDOaU9YfGohvOJ85ZeBwkf5gg4RBx7j2Be
	v7n4QITAf6U9nygu7LHOadd6gcqm6DNo6UGHtROnqOaCY4mPXCihA0GoZPaIlMRsfGky3YtBexT
	GrF70yTyq0k+UmmTLYbB/TvveNRE1PSSJE+vxs1oYRIRkEs4S+WLerRae7kpeZv1T6yrE2FpZnD
	TDoPh6JpEgm
X-Received: by 2002:a05:6000:470c:b0:4ed:d73d:654c with SMTP id ffacd0b85a97d-4effb7b54cemr20134745f8f.8.1798204216749;
        Fri, 25 Dec 2026 05:10:16 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:16 -0800 (PST)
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
Subject: [PATCH bpf-next 06/15] bpf: Search the equations for the largest offset of an access
Date: Fri, 25 Dec 2026 14:09:40 +0100
Message-ID: <20261225130949.55536-7-sebastian@sebastiandrazsky.com>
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
and 64 forms. The longest known proof has 3 steps.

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
4752382. All numbers are __u32, the tables are of char and just large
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
 kernel/bpf/equation.c        | 204 ++++++++++++++++++++++++++++++++---
 kernel/bpf/equation.h        |  32 +++++-
 kernel/bpf/verifier.c        |  55 +++++++++-
 4 files changed, 272 insertions(+), 22 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 437287a640..18a1025d10 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -3294,7 +3294,8 @@ int bpf_equations_copy(struct bpf_verifier_env *env, struct bpf_equations *dst,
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
index 7e08e91065..ed26dec1c5 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -1083,26 +1083,198 @@ void bpf_equations_fork(struct bpf_verifier_env *env, struct bpf_verifier_state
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
+	if (max <= enough || !forms[0].sum.cnt || !st->equations.sym_equation_cnt ||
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
@@ -1322,6 +1494,12 @@ void bpf_equations_before_insn(struct bpf_verifier_env *env)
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
index 2142869092..27e01b8a52 100644
--- a/kernel/bpf/equation.h
+++ b/kernel/bpf/equation.h
@@ -44,6 +44,31 @@ struct equation_pos {
 	u32 next, seen_cnt;
 };
 
+/*
+ * The limits of max_of_sum(). A sum starts with three terms at most, a rewrite can need one more
+ * for a while. The longest known proofs need three rewrites.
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
index b84cd6b3b1..8d455bca89 100644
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
+		return reg->map_ptr->value_size;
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
@@ -8594,13 +8624,23 @@ enum bpf_mem_size_failure {
 static u32 size_at_max_offset(struct bpf_verifier_env *env, struct bpf_reg_state *mem_reg,
 			      struct bpf_reg_state *size_reg, argno_t mem_argno, argno_t size_argno)
 {
-	u32 type = base_type(mem_reg->type);
-	s64 end;
+	s64 end = mem_end(mem_reg);
 
-	if ((type != PTR_TO_MAP_VALUE && type != PTR_TO_MEM && type != PTR_TO_STACK) ||
-	    reg_smin(mem_reg) <= -BPF_MAX_VAR_OFF || reg_smax(mem_reg) >= BPF_MAX_VAR_OFF)
+	if (end == S64_MAX || reg_smin(mem_reg) <= -BPF_MAX_VAR_OFF ||
+	    reg_smax(mem_reg) >= BPF_MAX_VAR_OFF)
+		return reg_umax(size_reg);
+	/*
+	 * The bytes of the stack that the call can use are marked, and a map value can have a lock
+	 * or a kptr behind the buffer. So there the smallest bound counts.
+	 */
+	if (base_type(mem_reg->type) == PTR_TO_STACK ||
+	    (base_type(mem_reg->type) == PTR_TO_MAP_VALUE &&
+	     !IS_ERR_OR_NULL(mem_reg->map_ptr->record)))
+		end = S64_MIN;
+	else if (reg_smax(mem_reg) + (s64)reg_umax(size_reg) <= end)
 		return reg_umax(size_reg);
-	end = bpf_equations_max_sum(env, reg_from_argno(mem_argno), reg_from_argno(size_argno));
+	end = bpf_equations_max_sum(env, reg_from_argno(mem_argno), reg_from_argno(size_argno),
+				    end);
 	end = clamp(end, reg_smax(mem_reg) + (s64)reg_umin(size_reg),
 		    reg_smax(mem_reg) + (s64)reg_umax(size_reg));
 	return end - reg_smax(mem_reg);
@@ -8664,6 +8704,8 @@ static int check_mem_size_reg(struct bpf_verifier_env *env,
 		goto size_error;
 	}
 
+	/* This can lower the maximum offset, so it goes first */
+	refine_far_ptr(env, mem_reg, mem_argno, reg_umin(size_reg));
 	size = size_at_max_offset(env, mem_reg, size_reg, mem_argno, size_argno);
 	if (access_type & BPF_READ)
 		err = check_helper_mem_access(env, mem_reg, mem_argno, size,
@@ -8711,6 +8753,7 @@ static int check_mem_reg(struct bpf_verifier_env *env, struct bpf_reg_state *reg
 	size = (is_subprog(meta) &&
 		base_type(reg->type) == PTR_TO_STACK) ? -(int)mem_size : mem_size;
 
+	refine_far_ptr(env, reg, argno, mem_size);
 	if (access_type & BPF_READ)
 		err = check_helper_mem_access(env, reg, argno, size, BPF_READ, true, meta,
 					      known_memory);
@@ -10341,6 +10384,7 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 			return -EFAULT;
 		}
 		key_size = meta->map.ptr->key_size;
+		refine_far_ptr(env, reg, argno, key_size);
 		err = check_helper_mem_access(env, reg, argno, key_size, BPF_READ, false, meta,
 					      NULL);
 		if (err)
@@ -10370,6 +10414,7 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 			return -EFAULT;
 		}
 
+		refine_far_ptr(env, reg, argno, meta->map.ptr->value_size);
 		err = check_helper_mem_access(env, reg, argno, meta->map.ptr->value_size,
 					      arg_type & MEM_WRITE ? BPF_WRITE : BPF_READ,
 					      false, meta, NULL);
