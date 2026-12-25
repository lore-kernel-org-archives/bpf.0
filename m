Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204223;
	b=u1vYn+QhgWfaOHfhEWy0sq8bxbCDZDfs9WJMZG0tsEeRMGHwujfQGO9yB4YI9PTIi2WU
	 TwaXKwgZpjXYnSXr9TznSA86bot5iOz+L4MDshi/OdsGDhvQMc8I72KovFikGpoAQv3ur
	 DVJKAWhM5QnECOkdshi1JTs6shv+0FPriTfjDdO8H5D1YrTGWIDTUmOBW7AaMDgR4NwJm
	 JCBmNFTR30ErGeKmHxOqLxnevq2r1RnY0Zj1GyTNSs9EdL0ffJQPCa57Q/Pi1XlorZaiY
	 Fk0vHhzBl/LzrjVYpKTZg2LacUChPlojdVk8yQq7jrjTwV6LC5be/YU7XtdjeDblGng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/eAt3ZMa/b2mTqHzi0AZlwVM1nNLHiL/OhjCsoF56dc=;
	b=HOjzn6c/6cr7ys/u5j6T9LOOCn3MkL80ZhH48UkbG5tkhoUFQBxU4NJCKSVHtb0K+Inv
	 wb8m6PTsMD1wGJFlhgxdjZNHql29a7pBTEZMMe7syEa9ztO4gi3Vd8FZ2q8THWM5djV3U
	 p+tA3RPjnAUYHPmmnv07CJVfPnsOV+NQusAU5mpQHaOFdgMyy7YtOArX2IS78VvrtM/G3
	 qgnlfUmfCS6Vdxtow4VExpzAAgEl+LqL62YIP7VytI9mfGksTVcD9K3oAu+oJC1L2kjWv
	 8wVi5LvrJt3GOXy1LNxX0l1I6ad4SMOpwU/gtc0s53W57ygmWzLAzkPlEL6Yi2nqfCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=c5W0wmPl;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C945D606A320
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C945D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=c5W0wmPl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so31984525e9.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204221; x=1798809021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eAt3ZMa/b2mTqHzi0AZlwVM1nNLHiL/OhjCsoF56dc=;
        b=c5W0wmPldWH+whf3mu72mBA8wYyr47w8hNcKPeHg4Kkuky+Y0aM0GMZCsNIEbJOICq
         7D/UgoK81VaogzRoVPxMVJZ/VP9UVczk2PTy+BCWMDZl3uQl11AC4OWtPhIkRIo8Yrel
         m6mCq4cG9EgrquDYGKA3QO2MQqZL4ZBlZb9rtVzXjAAb4r3zZXq68YMcSOEkIxCQzs8L
         NKCFbFI5q3deEpykYuCgsohdcZffCJ8RF0J3uTC+wx8TV0DbgoasoVNAKCkPhdgr/+ei
         tODEnXdhayKWdtvm9rH9mXjU4jjOYXriq3JNhraaG3Do3sorflMNeOkw3oMIW/wrDmSq
         HHoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204221; x=1798809021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/eAt3ZMa/b2mTqHzi0AZlwVM1nNLHiL/OhjCsoF56dc=;
        b=qkUy9UHNHZQ2NuH0tCvSk8zBDASeMz2lsS5Yzoj7RBsarLLM5EN6CB54qBtA1sgN6W
         MCIe3IjsVpZyNzmCe+dRaCTua5OGZeDBVSanL00X7qITQRyESY9HwN3It72f05jsAUXY
         mCHRpsHxjCM9j7iV9zMvQ0LnPUmct0tQnakd2l/BmUUGySnP7uPC0IFsXSA0yGM30/G8
         A+yTr9TitIe47Lm4F30G6z5xY3KyKqGMg4WFs1M2i2Wgd6asnXGqiLhpugQn5AZ1NQ7V
         pXYdPPKHozOpLlcD/x7YmW7ByR1BBxirckN+8YAtsWCWhDMmUykmiebGuc+2Y1NmiRzH
         QF6Q==
X-Gm-Message-State: AB4q+uEh8+jEh+6Lj6iO+sHEBPvSXzd03cwn98xobloABoqy2/53dCus
	/4VFzQLota5T8oY71/o7yyYeMcjsPtTPdKXOI9/p/sTtNcKmyEteI7dBMrxgSQZ1CV/91kd5ThT
	i+mE2y9d9FPo=
X-Gm-Gg: AZFdTZdIZ5rMdic8Hc27j0UvAsphtzhetgllQspx95YymatedefixCZS0nJeb6pYuCs
	184iUVrigSxCTdp65AETbG52LXrZmb+cnGlcB1frUjC0xfC/Z2qdktMZQ+D4/eN0zmSEhNIzTGg
	lXQxJwMhYp9Zv11d68Hwze/eodn0Tn6UO+JeA7LgucN9wlujLTegrRbAO4x0ilqgEXGQAJzbumA
	C7CPI1OdhWEDIlERGNU83IKBWAnonfGBQFL5mxYQZ+UGfvljWHuNyZWki9GOaBVFZ1iyKS8C8qo
	FFbg0gQiUlwcmINhKwHa5FH78spNAEoz6jpjj1Lk6E2u/3EW/Szk8WYnvLCfUFiSBuc1rjuY6pi
	KuGny2GYSYc7Rk2SEepfV+onnjShyXgL0FSw5b1N4uaR7NTAeH8Zv+WNviFzu585V6Sp1M6BFot
	cy1niO/0msQDskNsvUHHdO9YRxzmcLIzgbQgDen08yIaG+3gfmQquh5Fo3VrB76YPNR4GXhIzQn
	r/F/S2zYo1Cr/C9bA9BLuFDSlucWge/X8zrGOcG7FC1nGUlWrafqtfG7FwEju31r0PRMAyO8EfG
	LKz5fax8ux0OTSZdxBf6fkpIB4ZjrfYP+yXenql4a0lOc0g8fpklU10we/bBGraS8XCenD8tece
	FPAVKmr3wkad18vKTCcx2frMFzu4eXn+PJ59v34NdZ7kDc0FsQOBzayNfXvdAWMTJOj5erQWy8o
	2V3gh7Kff7Oe3rXZfCMixuXkc6MnuzEyg0+oLiGRlKsWwLmeqORTp6uR3Yg5Ca6mI=
X-Received: by 2002:a05:600c:4f4e:b0:4bd:c1f8:d00 with SMTP id 5b1f17b1804b1-4bdcf8bcae4mr200109065e9.26.1798204221140;
        Fri, 25 Dec 2026 05:10:21 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:20 -0800 (PST)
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
Subject: [PATCH bpf-next 09/15] bpf: Bound the part that a truncation drops
Date: Fri, 25 Dec 2026 14:09:43 +0100
Message-ID: <20261225130949.55536-10-sebastian@sebastiandrazsky.com>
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

A size is often masked for the verifier, or the program has it in a u16.
The low bits are not above the number, but the verifier does not know that:

  r3 = 8192; r3 -= r2;		r2 = off is 0..8192
  r1 = buf; r1 += r2;
  w3 &= 0xfff;
  read(r1, r3);			refused

The equation for the low bits is "x - 2^bits * (x >> bits)", and x >> bits
is a new sym without a range. Give it the range of x, shifted. It is not
negative, so the equation says that the low bits are at most x.

This holds if the bits above are zero. A sign extension keeps a sym without
a range.

An equation with a range stays in the state longer. So set the range only
if an unproven insn or a jump before it needs the low bits. A pass knows
that from the pass before it. If the search for the bound of a sum meets
such a sym without a range and fails, it asks for another pass. If the
range is always set, eevdf_dispatch of scx_eevdf takes 9.6% more kernel
instructions to load, and the programs of tetragon take 1% more.

Nested loops over 32-bit numbers can cost far more with the range. Take the
three loops in the message of "bpf: Relate two numbers that a jump
compares" with "& 127", a barrier_var(x) behind x++ and a barrier_var(r)
behind both statements of the inner loop. With the same tables they need
24637 insns before this patch and 1277459 with it. Another nest of loops
over numbers, which needs 600453 insns before this patch, is refused after
2077399.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 kernel/bpf/equation.c | 59 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 89a9610472..6dda711713 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -1181,6 +1181,28 @@ static bool sum_next_form(struct bpf_verifier_env *env, const struct bpf_equatio
 	return false;
 }
 
+/* The sum has a quotient whose range expr_low_bits() left out */
+static bool sum_lacks_range(struct bpf_verifier_env *env, const struct bpf_equations *eqs,
+			    const struct sum *sum)
+{
+	struct bpf_equation_env *eq_env = env->eq_env;
+	u32 i, link;
+	u64 var;
+
+	for (i = 0; i < sum->cnt; i++) {
+		var = sum->term[i].var;
+		if (!var_is_sym(var) || !scalar_is_unknown(&eqs->syms[var_symno(var)]))
+			continue;
+		for (link = eq_env->scratch[var_symno(var)].first_use; link;
+		     link = eq_env->use_links[link - 1]) {
+			bpf_add_cost(env, 1, BPF_COST_COPY);
+			if (abs64(eqs->sym_equations[(link - 1) / 3].coef[(link - 1) % 3]) > 1)
+				return true;
+		}
+	}
+	return false;
+}
+
 /*
  * The largest value of the sum in forms[0]. An equation can replace some of its terms:
  *
@@ -1199,10 +1221,12 @@ static s64 max_of_sum(struct bpf_verifier_env *env, const struct bpf_verifier_st
 	struct sum_form *forms = env->eq_env->forms;
 	s64 max = sum_max(env, st, &forms[0].sum);
 	int depth, cnt = 0, longer;
+	bool lacks_range;
 
 	if (max <= enough || !forms[0].sum.cnt || !st->equations.sym_equation_cnt ||
 	    !link_sym_equations(env, &st->equations))
 		return max;
+	lacks_range = sum_lacks_range(env, &st->equations, &forms[0].sum);
 	/* Few steps make a sum shorter, and each proof ends with them: the others are rare */
 	for (longer = 0; longer <= MAX_LONGER; longer++) {
 		forms[0].longer = longer;
@@ -1216,8 +1240,13 @@ static s64 max_of_sum(struct bpf_verifier_env *env, const struct bpf_verifier_st
 			depth++;
 			cnt++;
 			max = min(max, sum_max(env, st, &forms[depth].sum));
+			lacks_range = lacks_range ||
+				      sum_lacks_range(env, &st->equations, &forms[depth].sum);
 		}
 	}
+	/* The next pass knows which numbers this check needs */
+	if (max > enough && lacks_range)
+		env->imprecise |= !env->err;
 	return max;
 }
 
@@ -1707,6 +1736,22 @@ static bool take_expr_if_fits(struct bpf_verifier_env *env, const struct scalar
 	return true;
 }
 
+/*
+ * An unproven insn needs the number that this insn makes, or a jump before it does. Then it needs
+ * the source too, and the deps are those before the insn.
+ */
+static bool result_is_needed(struct bpf_verifier_env *env)
+{
+	const struct bpf_insn *insn = &env->prog->insnsi[env->insn_idx];
+	const struct bpf_verifier_state *st = env->cur_state;
+	u64 xreg = env->eq_env->fill_xreg;
+
+	if (xreg == VAR_NONE)
+		xreg = bpf_xreg(st->curframe, BPF_OP(insn->code) == BPF_MOV &&
+				BPF_SRC(insn->code) == BPF_X ? insn->src_reg : insn->dst_reg);
+	return env->path_sensitive || bpf_xreg_in_deps(env, st, xreg >> 32, xreg);
+}
+
 /* @res is an extension of the low @bits bits of @expr. Make @expr the value of @res. */
 static bool expr_low_bits(struct bpf_verifier_env *env, struct scalar *res,
 			  struct expr *expr, u32 bits)
@@ -1734,6 +1779,20 @@ static bool expr_low_bits(struct bpf_verifier_env *env, struct scalar *res,
 			return true;
 	}
 	scalar_set_unknown(&bounds);
+	/*
+	 * The low bits are @expr - 2^bits * (@expr >> bits). With zeros above them the quotient is
+	 * not negative, so they are not above @expr. A sign extension has another quotient.
+	 * An equation with a range stays in the state longer, so do it only if a check needs it,
+	 * see sum_lacks_range().
+	 */
+	if (cnum64_umax(res->r64) <= low_bits(bits) && result_is_needed(env)) {
+		struct scalar whole;
+
+		bpf_eval_expr(env, st, expr, &whole);
+		bounds.r64 = cnum64_from_urange(cnum64_umin(whole.r64) >> bits,
+						cnum64_umax(whole.r64) >> bits);
+		scalar_bounds_sync(&bounds);
+	}
 	if (!add_divmod_equation(env, expr, BIT_ULL(bits), &bounds, res, false))
 		return false;
 	/* a number has a range for 32 bits */
