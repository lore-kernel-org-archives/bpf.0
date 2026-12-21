Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895704;
	b=j7cvIyg8tfInic1maz5r23uV0jmyeoh449P9gNca7PvJMPZKKrsTMDXCc0PS8INHvTZs
	 EZVjt+PdMw80nBeoYLqnppoEE9CeERW1WCHoRTEx2XYobOkABLfZC3VMGWP5yabC4hPv7
	 epV6HUGbdjZf1nUMeiedS0S9EbRF6OpTGOvvnmF6NAD16kkzm2FusIcEe7VKB9PGbgH9I
	 AdMpd3unCKlKjuKKqdGIZ42vpXUVNeLxd81ZOP7gKu2JimJyxnW4/Bg5zHuE62Ml/Gydw
	 wzp3nuCLTCVftw5CKqw70MGjxA5IDd9TRS9CsebI0IwZDKGiRVPh/J/4w0X13oZ6z1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YhEtnhpngFxdrvLp6LWPGUbXhHlLDRbEX5piFJgx4fE=;
	b=mOAQc8tsFQJDV7R+1AKAcam3capPuZNDLfUlq7EqYZ0HMravNJy5HOsGbgSgtUV5asIS
	 FmnNw+7VR3dxcnWfmjIncjWfaGP8y6ltkEMMq6RIwjw9IWwvPGX1JITbHEhx3tDB1Hvhx
	 256EpGNdeLaQnJH8IP8ZCGAn7UHSu0v/HCRJM92aYmFUnGMLZdVaBzD0KcWUlFvtMQLnu
	 PJ8Qxa/itSFQjU6H2bteKdU19mUU4k0+7IdNaU+HZvCHU0pJ/95fgYTzA4giP52pu57jP
	 qzEtHYooOfKA6rhbYHbnd3Sqd1ptd/Rb6lGhEse9ZVpufl+vJb9xgYcUu6UiN2Vcf2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7YjKRIE;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF38606A680
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF38606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7YjKRIE
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f2468a852dso104914b3a.3
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 15:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895702; x=1798500502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhEtnhpngFxdrvLp6LWPGUbXhHlLDRbEX5piFJgx4fE=;
        b=y7YjKRIEae3eKrj+GdYrDwzqDxQ0fb/XRKVBgnEs/91qtW6lRxy+zcMKVGwduNjrfM
         7iOatyTdGixIMqECZjZ4mnCr2o3iqWB+3hXiljD8MkKUhe7pLWrIvUjPTeXmZrEfUvoS
         f1RH3v/WU6djjXIIai8C1WhXAvj01+5FBhtjXSLGloMVxTW0o3duYZTmsOApZp1juCX/
         L33xqGCsIKgR646jqvF7/b5JEOXVr7OPdeW3pOLORSfqq/kLt3Cp1OIp6Gn7mAPzP4L3
         yzO8dtAQ8no/MykDsfG894leefiI5ijb0qx1BDiidqpd0wUwkasnIdrW1YWR8IuzLwkg
         Jnog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895702; x=1798500502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhEtnhpngFxdrvLp6LWPGUbXhHlLDRbEX5piFJgx4fE=;
        b=uL/u7mUm6tvS2W+PZCXAsu02wB++1yZrYCdZ7WF+IW7tihVoB0i+KSixQbSos9PXOQ
         8I2ptdInyWA8w79Ul0XxcCB42kskG7dB85SKEr7mBrJT6JbsLjrafyRwbwh+N57hof65
         E3rY6g1RDR6YBgjOvmvq7sPWDZUE5Azz6jCZgcVWiiFk34TkSby4/xQ6InQ1/R5WmHbG
         07jTRBTnKtwqOkwzsZJvSdtjOMoSV8uHYoKcSkKKUhODx9yFWM1B/M8Pl2vXaNWG7iJk
         8iXuQMOe9ruemBEOocT8JA5pRmG1AIui/0zMPtR2VkACCY68FuojahMqyKB/4Hv/9roV
         FJfA==
X-Gm-Message-State: AB4q+uEIo/MQOWBF6USe28+x9YlZNB7+Ld5doW3t8+fd/vV7M2ileZyP
	IigU88uyawI3xw4LWfNzJmGOGORITS9G517ZdnTTDIuyz08xPEC+ejl3MqExh9p8
X-Gm-Gg: AZFdTZcmPXv02xg67re0IJAZsmuwO1FDQNDzKJHphyuUOOBi+ZryrBBfY6C/TqGaEIz
	NbcidflBw9g0dxElbog77PBxLa6inc3z6KB1sXrCCsnVEjTbYPzyuFV20/dAugqe/FfOyPSG7fP
	SlPYsb873jOgZ1+lod3CyiSNgJtBuk6i58BJ7QjvgGCLJ9F/D6xI/tByYA1k5Wkj4byX5XE4BR/
	dHpkcXvrVXzJa1A4RT7cSkDoNKm7Szs9C5YdwzYiDkPx/1PXMctSF1+zZdNXt1IWyv0tuoFs5Hb
	RnT4vMQ3U9kQVvcVHQyuQmVhPebyeVaoTi4JR4nHCwA/U6aTMG16uoTKOIFn5kbeeiTIZl9bEYb
	PMY3R1AsiDkHNMZvOyTWDZowaUWz/NW8FSZmG5F/vkc5ZSxa9/7f465VyZ+5WGeX+e3Kp/nTn0E
	W0XBwD/f0xmfGD6rIA5IMu80MELq3iz3ohQoFHqXEG5QlbYmmL2hse9xUCfKB3GNoOxP4ZtUJOT
	FUGzo1KNASyG5MvXGJ0V1BGPMe5Q27fQAWwmbN6zQIQ6d6+eoNan2NIBx4x4DwoS1yHdNdJAHyW
	nP6G+FbJVGBXQ0e9i7SSv2hWm15ZdR+cALrrgK1/AyFiUko8D6wMT5YttZ1XIJ7SSurr8/9H5Q7
	5ctWE7bCr7gKI2q8w8WcXQQCfxKmyCqNBT/1kg+ggC3A5YaQH5ahvXO61OQ==
X-Received: by 2002:a05:6a00:2293:b0:8f1:e52:2274 with SMTP id d2e1a72fcca58-8f274daf8cbmr149635b3a.17.1797895702512;
        Mon, 21 Dec 2026 15:28:22 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm6657177b3a.38.2026.12.21.15.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:28:22 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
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
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 1/2] bpf: Keep the difference of two numbers that a jump compares
Date: Mon, 21 Dec 2026 15:28:05 -0800
Message-ID: <20261221232806.4149866-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221232806.4149866-1-priya13swarn@gmail.com>
References: <20261221232806.4149866-1-priya13swarn@gmail.com>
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

A jump that compares two registers refines each with the bounds of the
other, and refines their difference if a sym already holds it. If none
does, the relation that the jump proved is lost: a bound found later for
one register does not reach the other. clang -O2 emits the checks of
"i < len && len <= 64" in that order:

  struct entry { u32 len; u32 idx; u8 table[64]; } *e;
  u32 i = e->idx, len = e->len;          r3 = *(u32 *)(r1 + 0)
                                         r2 = *(u32 *)(r1 + 4)
  if (i < len && len <= 64)              if r2 >= r3 goto out
                                         if r3 > 64 goto out
          return e->table[i];            r1 += r2
                                         r1 = *(u8 *)(r1 + 8)

After the second jump len is at most 64, but i is only known to be below
U32_MAX, and the read is rejected. With the checks the other way round
the program is accepted.

When the jump compares two numbers, "a - b op 0" is exact in 64 bits
(an ordering jump passes the existing no-wrap test, or an equality
compares numbers that fit in 32 bits), and no sym is a - b: give each
operand a sym if it has none, make a sym d in the range that the jump
gives, and add the equation d = a - b. propagate_bounds() then carries a
later bound of either operand to the other. A jump of != gives no range
and adds nothing.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/equation.c | 73 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 66 insertions(+), 7 deletions(-)

diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index c84ebcba948..2003278fe4e 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -931,27 +931,78 @@ static void skip_truncation(struct bpf_verifier_env *env, const struct bpf_equat
 			*expr = expr_scale(rhs_expr(sym_eq, 0), expr->coef, expr->off);
 }
 
-/* "@a - @b @op 0" holds */
-static void refine_diff(struct bpf_verifier_env *env, struct bpf_verifier_state *st,
+/* "@a - @b @op 0" holds. False if no sym is @a - @b. */
+static bool refine_diff(struct bpf_verifier_env *env, struct bpf_verifier_state *st,
 			const struct expr *a, const struct expr *b, u8 op, bool jmp32)
 {
 	struct equation_pos pos = {};
 	struct scalar bounds, zero;
 	struct expr diff;
+	bool found = false;
 
 	while (bpf_find_next_diff(env, &st->equations, a, b, &pos, &diff)) {
+		found = true;
 		bpf_eval_expr(env, st, &diff, &bounds);
 		scalar_set_const(&zero, 0);
 		scalars_refine_cond_op(&bounds, &zero, op, jmp32);
 		if (!scalar_intersect(&bounds, &bounds, 64)) {
 			st->equations.infeasible = true;
-			return;
+			return true;
 		}
 		if (!var_is_sym(diff.var))
 			continue;
 		refine_sym(env, &st->equations, diff, bounds, 1);
 		propagate_bounds(env, st, false);
 	}
+	return found;
+}
+
+/* Like assign_sym(), in @st: give @xreg a sym if its expr is @xreg itself */
+static bool jump_operand_sym(struct bpf_verifier_env *env, struct bpf_verifier_state *st, u64 xreg,
+			     struct expr *expr, bool is_ptr)
+{
+	if (!expr->coef || var_is_sym(expr->var))
+		return true;
+	if (expr->var != xreg)
+		return false;
+	expr->var = bpf_new_sym(env, &st->equations, bpf_find_var_bounds(env, st, xreg, &is_ptr));
+	if (!var_is_sym(expr->var))
+		return false;
+	bpf_set_xreg_equation(env, &st->equations, xreg, expr, is_ptr);
+	return true;
+}
+
+/*
+ * "@a - @b @op 0" holds and no sym is @a - @b: make one, in the range the jump gives, so that a
+ * bound found later for one of @a and @b reaches the other.
+ *	if (x < y) goto l; if (y > 64) goto l; ... x		d = x - y < 0, so x < 64
+ */
+static void add_diff(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int idx,
+		     const struct expr *a, const struct expr *b, u8 op)
+{
+	struct scalar bounds, zero, sa, sb;
+	u64 d;
+
+	if (op == BPF_JNE || !var_is_sym(a->var) || !var_is_sym(b->var) || a->var == b->var ||
+	    over_limit(env))
+		return;
+	bpf_eval_expr(env, st, a, &sa);
+	bpf_eval_expr(env, st, b, &sb);
+	scalar_add_scaled(&bounds, &sa, &sb, -1);
+	scalar_bounds_sync(&bounds);
+	scalar_set_const(&zero, 0);
+	scalars_refine_cond_op(&bounds, &zero, op, false);
+	if (!scalar_intersect(&bounds, &bounds, 64)) {
+		st->equations.infeasible = true;
+		return;
+	}
+	d = bpf_new_sym(env, &st->equations, &bounds);
+	if (env->no_mem || d == VAR_NONE)
+		return;
+	if (!bpf_add_sym_equation(env, &st->equations, (struct bpf_sym_equation){
+			{ -1, a->coef, -b->coef }, { d, a->var, b->var }, idx, a->off - b->off }))
+		return;
+	propagate_bounds(env, st, false);
 }
 
 /* "@x != @low" holds. If @low is (u32)@x, then @x is above U32_MAX. */
@@ -1008,9 +1059,8 @@ void bpf_equations_jump(struct bpf_verifier_env *env, struct bpf_verifier_state
 	refine_from_reg(env, st, insn->dst_reg);
 	if (src_is_reg)
 		refine_from_reg(env, st, insn->src_reg);
-	if (!st->equations.xreg_equation_cnt)
-		return;
-	propagate_bounds(env, st, false);
+	if (st->equations.xreg_equation_cnt)
+		propagate_bounds(env, st, false);
 	if (!src_is_reg || BPF_OP(insn->code) == BPF_JSET || !compares_numbers(st, insn) ||
 	    !bpf_xreg_expr(env, st, bpf_reg_to_xreg(st, insn->dst_reg), &a, &is_ptr) ||
 	    !bpf_xreg_expr(env, st, bpf_reg_to_xreg(st, insn->src_reg), &b, &is_ptr))
@@ -1030,7 +1080,16 @@ void bpf_equations_jump(struct bpf_verifier_env *env, struct bpf_verifier_state
 		op = bpf_signed_opcode(op);
 		jmp32 = false;
 	}
-	refine_diff(env, st, &a, &b, op, jmp32);
+	/*
+	 * "a - b op 0" is exact in 64 bits: a 64-bit jump, or the difference does not wrap (above),
+	 * or an equality of two numbers that fit in 32 bits
+	 */
+	if (!refine_diff(env, st, &a, &b, op, jmp32) && op != BPF_JNE &&
+	    (BPF_CLASS(insn->code) == BPF_JMP || !jmp32 ||
+	     scalars_fit_in_bits(scalar_of(dst), scalar_of(src), 32)) &&
+	    jump_operand_sym(env, st, bpf_reg_to_xreg(st, insn->dst_reg), &a, is_ptr) &&
+	    jump_operand_sym(env, st, bpf_reg_to_xreg(st, insn->src_reg), &b, is_ptr))
+		add_diff(env, st, idx, &a, &b, op);
 	if (op == BPF_JNE && !jmp32) {
 		refine_carry(env, st, a, b, src);
 		refine_carry(env, st, b, a, dst);
-- 
2.53.0

