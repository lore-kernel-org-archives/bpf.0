Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291314;
	b=wTQEVdDZuXhciW9yh5vyFVtK7wLg3+p6bgCZUdwHtk+WLAPHa+1Kw/eyPcPl+xXI8Y19
	 MOwwtqhNfk6Ks8rZ3Ri9M+RjNxROgCUeb4Sa7rzQFVTxJ2tSWV86WCnSgKf70vyU4289e
	 olUTNeZ3BiR0bLW9WrWYqmRgppZa3lZSuIBo+qCJx1ligzaH9UWoTxrIEsiZFDLK7DMGu
	 TzfEBPnEfRZra1iN8i1TvXI1Vndq06RMOC2mirWcALpow+kXjNaQR6Qb6XlnUvmC5IuIv
	 vg1aGio+3OeW1idAPumhVTSeIN+rl+RB1H2pj7khtElYVRNCjCV52kxYSZR/vuAhWJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cETa1XZfQrwR7uDeG6Ubs9YzbTLIB4yhqf0CmA0d84Q=;
	b=WgnumXyL4+c6UzMGhvgTJAFFntNek0AsJqJAjKZkorvXVdVIwgvruQnwvACTbGPzLrEC
	 3lgfvYW8lIPNfeFN8niM48fVXDN7Qu6y7Hf40MoiYSNr0RbF/LhT5biMNfzHs9hOC6aLB
	 9FN+74hqg+/0tyRuX6z82uoYgIrmag8JJ4x6nXzcYNJSE0jvKjxukEVUvETqScqyNt0Cp
	 59C+vM8QbqesXNrS5pye5aAW1UzNe1LGihbVpFnwai67phGRwCBkzearbhObiBhVTLCsF
	 l29o91TMde7O+maDZuBt6Oix78FytnEP53M/Qo7d9GZ8fcjZCsfi20xh7cG9CD3gIUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=S98h8SUC;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DEF606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50DEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=S98h8SUC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so25177565e9.2
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291313; x=1798896113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cETa1XZfQrwR7uDeG6Ubs9YzbTLIB4yhqf0CmA0d84Q=;
        b=S98h8SUCxjPAJ4u01jz5lxXcWhDRZe2kdBUCPccV0Sis/NtC0zdLPe15kULWFfzroS
         iRY4UDN4Js8iYnGqsK3eLfvWUlDLOksIlSWP4jNkxJDP0UI7FrcAI4MbeF7/t+U7G5/4
         HTz6hQfFxYATSfAISYrcxabaAg/2PqRkySXZlSe8BYT9sa1PwzkIort+TBMC+JgaINGE
         gPnc2YpM/T0fzRO93rofB2vwsbWMMNvSh6q8IiuE0HjNiXOzBWCroRquOOPOz8HAIcz0
         3jeqUBZWYu/fZTf4KHyf/bV81SZ+YiaqAEHgYAQbtp/NP/K2Ql7BBs8SVC0y13qBFN9c
         bIpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291313; x=1798896113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cETa1XZfQrwR7uDeG6Ubs9YzbTLIB4yhqf0CmA0d84Q=;
        b=bL4h4wXU1Z6yYLf/90pckZCLektvgl+QPMp69SAVpqTkqykgNsKTFM3LRfGtzCosv7
         td0T5CnjSh6bqaBoqKu/T2Jfs6114GwTzSJ7b/4LWOtXVmh5tpu10Dqt6ibz4dBSrfCZ
         s95+UWyluvBhO+wAu5jOYpyFm6CTBhRehLwnCZR+9K4yoWOLZbNvZwUULtDs7TDCgeLp
         Zau2Q6V2OkRsDiGJZJ0Pau3e8cJ3XOInP55Lwss2fNi0dCHkLbh8GfeTtq55jZiS6NeQ
         cd6Q5/af3zGTB5fJsN/X8WUcmyrR/R++V86cQiXr4dNTMxQaWEPtgyrRbr3+Ai6EEPRM
         EpQA==
X-Gm-Message-State: AB4q+uHdC5+Oy96r89CtFDc3bHMtdd4WjWrHqk0fP3S2bAZZ8FQKcxp8
	IBZhVuYHjkGCCqZUTgdl129TVHCvYXzU9S+iE5JBSxQRAURwLRQkSrgxKTx5baPXayWbGIdhVWq
	opSb4g0TrGhE=
X-Gm-Gg: AZFdTZfEKW3mTt5f1RQxzfK8ohoI3ZHEBPOJzPXD+UD8gxSZN0F1pJOgEGMELLepBCh
	X/y5INTvPaGNtb4K4xHzaZpBdD0B7oI7QiyGemlq4Bw0SlJI2oJ8JWpkkOLpDpJqh4n8it47NUz
	LRiilKHiaN22kp6AxgUwDsSrjFMykkMF/jbyzFV6Gojc8NMo8P2YC2r18iUjaaR1KBkt9QvLBDZ
	8clcaWuoQn9n/oeERTjfOWTX9CbNrrnfNbHx1/09idm/YQ37iSy/u7Of05ThVygnug5vLYgAa9b
	gNroyBXsOXFglM8g3+V8RM0IvyOYZU24y+SHxVQOrNMGhJWUTzABOfF10/ExmQl5tmwhG/6CqOr
	m1yq/Hle1kKB2vYOnAlMR36noLqccq3X/rmijC4MZkIpQD9Y0FIrVlDQjbcJR4sGNAiP3IcNAdx
	NtY12HC4LExJarY+9lSc3Ay5evl1BTDweadW110dunUtmpQ9bMGa+jCS/0h8v17UPcM7KfyIepv
	mEDCE2J09LFfy+2eH6OQccoWev+FYhIKaEB0VZGixyGt3COBALl0Ifs3ihCspTQjvJRE4/g+t1G
	YyfTwV7qDu0YXA89mvzlOHcl8EkDgK415CA4jz06bjApbQo51PLJy/YeiW+fw0efjl6p+RV3zN5
	272Fx2jbqxOYWpKigVin6HAo3HQl6YOXON3kgfO95iFqPquxTTdmgZLXA9k6O7eDGWEEM+UsRpl
	m++UbypbPG+YLB0FCXCYSUSHXLjI0S86abzbbPLb2o874GMzrFBYuSLJUR/oogC3ng+gQyy9zF7
	P+7t7OsZKMCRipUm8sHhT1Y5mkoULv+QiIZYSJqdljX8tS7
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr235039845e9.29.1798291312631;
        Sat, 26 Dec 2026 05:21:52 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:51 -0800 (PST)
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
Subject: [PATCH bpf-next v2 09/15] bpf: Bound the part that a truncation drops
Date: Sat, 26 Dec 2026 14:21:20 +0100
Message-ID: <20261226132126.95296-10-sebastian@sebastiandrazsky.com>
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
range is always set, eevdf_dispatch of scx_eevdf takes 9.5% more kernel
instructions to load, and the programs of tetragon take 1% more.

Nested loops over 32-bit numbers can cost far more with the range. Take the
three loops in the message of "bpf: Relate two numbers that a jump
compares" with "& 127", a barrier_var(x) behind x++ and a barrier_var(r)
behind both statements of the inner loop. With the same tables they need
24637 insns before this patch and 1276611 with it. Another nest of loops
over numbers, which needs 600463 insns before this patch, is refused after
2077455.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 kernel/bpf/equation.c | 70 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 0db500e225..6784e27706 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -1181,6 +1181,39 @@ static bool sum_next_form(struct bpf_verifier_env *env, const struct bpf_equatio
 	return false;
 }
 
+/*
+ * Is the sym at @pos the quotient in 'low bits = x - 2^n * quotient'? With zeros above the low
+ * bits it gets a range, but only if a check needs it, see expr_low_bits().
+ */
+static bool is_quotient(const struct bpf_equations *eqs, const struct bpf_sym_equation *sym_eq,
+			int pos)
+{
+	return pos == 2 && !is_op(sym_eq) && sym_eq->coef[2] < -1 &&
+	       cnum64_umax(eqs->syms[sym_eq->sym[0]].r64) < -(u64)sym_eq->coef[2];
+}
+
+/* The sum has a quotient without a range */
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
+			if (is_quotient(eqs, &eqs->sym_equations[(link - 1) / 3], (link - 1) % 3))
+				return true;
+		}
+	}
+	return false;
+}
+
 static bool sum_has_sym(const struct sum *sum)
 {
 	u32 i;
@@ -1209,10 +1242,12 @@ static s64 max_of_sum(struct bpf_verifier_env *env, const struct bpf_verifier_st
 	struct sum_form *forms = env->eq_env->forms;
 	s64 max = sum_max(env, st, &forms[0].sum);
 	int depth, cnt = 0, longer;
+	bool lacks_range;
 
 	if (max <= enough || !sum_has_sym(&forms[0].sum) || !st->equations.sym_equation_cnt ||
 	    !link_sym_equations(env, &st->equations))
 		return max;
+	lacks_range = sum_lacks_range(env, &st->equations, &forms[0].sum);
 	/* Few steps make a sum shorter, and each proof ends with them: the others are rare */
 	for (longer = 0; longer <= MAX_LONGER; longer++) {
 		forms[0].longer = longer;
@@ -1229,8 +1264,13 @@ static s64 max_of_sum(struct bpf_verifier_env *env, const struct bpf_verifier_st
 				continue;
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
 
@@ -1724,6 +1764,22 @@ static bool take_expr_if_fits(struct bpf_verifier_env *env, const struct scalar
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
@@ -1751,6 +1807,20 @@ static bool expr_low_bits(struct bpf_verifier_env *env, struct scalar *res,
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
