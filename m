Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204221;
	b=soM9gIPjrnRqZpku0Vs08+eTd2y1B3zGMSzgCB9y08UYl+tN/4joiTJ+PtOsAnSQTUfi
	 OzBLYEOKfOeM8Aw3TfUHon30ifrdBTGKeRwzPdoAuMxsFFKbQWXnAM2GojV0JpJeD/XNr
	 n50XeWoGiO+9w/+awnnpX54FFdrQ9ys6Niq0tRw5Ru/gbd7VQNPNKvRw2a2kMv8uo7Uir
	 Rbqp4HrXJyx5GhFevkCzRPP+CJe4ScYfFd7RDGig7vVAaFwLF/ohRWDq1Wia3qA16B6Ra
	 ga59TUFVrRMQPmDjwL2hrzxLGMS5+OEDdqV41t16cmw4LoDbrlBwIxWjMUXjJLnMjzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+izgsfDNWi6Q7hCbRObV2gr8tEyyRgAVE6HLos4WPAs=;
	b=P+yF4l7r40cuCMPNLQLscJeiMVIYEKSH0rUz3HMj0F9NBqTs4bVPG8dFMXGXbS8PvmAI
	 trxYUBEjmSDDhxYXaJNBnYagc8N3PJXRWVAH+k6XtAOrL/gH4iwp2XrK29Mjtt1Idu5KM
	 I0cuJLVCsXYJ78UDrpK5v+BtFvT32JL8YRWRmItpTnhdoBnBuX7UnZc/phCVlZbtGb2nR
	 fMD1GI/43hlS4yrI85J37s+npTUPGnGaUnV1gpLwwsG9I6IjLcnJehweaavyLYKLGzVsp
	 wzlrbN80FMYU2PX1njB4jC4fWK8hGiFzl2eXG/OUaIHTYJW2yHbBuTYEjqliJDvH3nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=WBCENtWe;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CCC606A322
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88CCC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=WBCENtWe
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2198840f8f.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204220; x=1798809020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+izgsfDNWi6Q7hCbRObV2gr8tEyyRgAVE6HLos4WPAs=;
        b=WBCENtWeLW4+ClE/Eppf/3kGYJveUUV6VbauJl4FAhOKJ77obH/aA/W7yIrlCoWb3Z
         A4i5NnALUtpAMhIIPA3NgDeI3Orv8eDNhrJuFMYTOeoBbZzcSvw85hgK5ffrCLwvd1K0
         hhpC9GG7qQuEOuv3NEESdujifq7gNoLP1iQQlMoHYaWuvzasUCICoMrk0PPd7z2OCz6s
         Adkii2gtVkar/1R32swzlJpG6qwI02iwXXj3Ytvt6lrazCF5piXhat43YmnbQUcRWFxC
         cu0ilfsuLCMQHRQu4GXhVCJNJ8oymhbF+Lerg34fgDk8JyYacBqEv4HjqPGjm/BrYi/Z
         bFgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204220; x=1798809020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+izgsfDNWi6Q7hCbRObV2gr8tEyyRgAVE6HLos4WPAs=;
        b=Mnd+slVeWlxy0GS6M/xKGk1HYgIxP7o3AUIu38IIMZ30kUHXZjTSK6cYDR+z0oIaFG
         RCRxnUWu5/PHQk7mh7KXMDipGxCsVV55Q7Lbee8+2UbCGh2o6AKKuS4Xc3BDJA2Nf0eN
         qlNnd/yrk8gw74ARMoPJXJiSmrQ5d1QjSzXlW38z75nOLuAvd55WY6IGsI/lxCUCwOWe
         zgF7JsFGFVkKW/Oufrt19rw2s2qoqWrHb5FckQPsSfKqai+r9tA6azC7/WyboaVKfc4R
         mc71+xN9V3p89YOK8eaBQieP7yTVimBpxMC2fbXS7SypaENLaoEfrqNou7iQe1P/QWUu
         8rBg==
X-Gm-Message-State: AB4q+uELawR1pS+pN7mEoEM5BuKLR8/lIrAg+7FGpmjfm01ml8SreURL
	RKVGP2QtMr7UIgTDzu0VAu3fZGrYroguY5aXva64opM5enHORkncbJ13Z9XznvCLNw/H+NOkP5Z
	yH2p4nQFMtBM=
X-Gm-Gg: AZFdTZf1QTMl13L6wFkQ8yINwvX/VjsNGcpAxFRehMCfsHlJMp9qskyXTdHnE5/YP/h
	xDdv6fP5iRWVee5Q7YzCWYCvdMZbhSp/PL4g+80omVUz+L8LLBKH0c1PK+PWMibrbKGtL5aanjd
	W+0LiX5VqK6njTdg+P0JyMf42VMj0bdiMPLxlZl9yvEEnyO0KVVZAXlbJsgknP8e+tTZiQbxQ55
	jW7faaydV0mD9LbBg1Ke6FdeGgzeofyUfkEFa1GxiW4GtuAbCbPPeTZNtz2RPBxldfX8AJ3VGSG
	BNidUFzGLTh1RGRb4/9jTNMn8alRUE0DJKK+Cr08LzdsZLcQ2zsbjYg5TBVa6AQwOTkb9U4+rWe
	8z4BXomObfKNSh8XYkjcLysHxxF4hA5pwFYYJ+6RvL7UPBEC2i39yxkZKjbBMrai/a7PdO91b34
	Jvaqa65azCVGEFyLlfdYnB8HVBO34imqrb7tGNMAPAlujPRKeGWdEaKiGByRx8s7ip27L945aRM
	pQSIiQeV4Tqsp9/1iPafnLYbqeCPwrtMImx5dWQbwjdVoZnWqiVE5zgmPQsxru5wYkiHlQUOBaX
	2kCXVu2vh68SU6W6MMosEqovH2fkbQv6tu5tDoj9KM+kXLPYnpy+ZsyLf8hHRBpAgXHWQ5EKJqC
	XA/y3tmpG4g8G59A3COFMVmaxE3+/PrH2nifeoJzG/DtFlwOWxbg94J0+Lb99G/3O9awF+gHjl8
	hz3Oa/EFf87J4dvxF+VEY3SY5X51bCeEdQDHUzjrIrj/ZSI7mxh48zhpIt5G0dsl+JHXdbRDG9X
	IZOzKNpCOve
X-Received: by 2002:a5d:59c9:0:b0:4f1:5800:1d13 with SMTP id ffacd0b85a97d-4f158001fe2mr2702443f8f.31.1798204219875;
        Fri, 25 Dec 2026 05:10:19 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:19 -0800 (PST)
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
Subject: [PATCH bpf-next 08/15] bpf: Keep the difference of two pointers into one object
Date: Fri, 25 Dec 2026 14:09:42 +0100
Message-ID: <20261225130949.55536-9-sebastian@sebastiandrazsky.com>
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
values, up to 64k. Today the range cannot fall like this: p - data says
nothing about p, and a pointer without a limit has no range. The loop is
refused today and with this patch, after 4.1 million insns if x is a u8. It
loads with the patches that add the length.

A range that gets smaller is no reason to give up at once: the paths of the
body can leave a different number of bytes in the first trips. If it still
gets smaller after 16 trips, set it to 0.

This is also done for the metadata in front of a packet, which gets no
length later. Loops over metadata need up to 4.5 times the insns, 17945 for
4013. None of those that I tried is lost.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 kernel/bpf/equation.c | 30 +++++++++++++++++++++++++++++-
 kernel/bpf/equation.h |  2 +-
 kernel/bpf/join.c     | 22 ++++++++++++++++++++--
 3 files changed, 50 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index 37afcd770a..89a9610472 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -1511,6 +1511,31 @@ u16 bpf_args_with_equation(const struct bpf_verifier_state *st)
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
+	if (st->speculative || insn->dst_reg > BPF_REG_FP || insn->src_reg > BPF_REG_FP)
+		return false;
+	dst = &cur_regs(env)[insn->dst_reg];
+	src = &cur_regs(env)[insn->src_reg];
+	if (dst->type == SCALAR_VALUE ||
+	    !ptr_off_is_tracked(env, dst) || !ptr_off_is_tracked(env, src) ||
+	    !bpf_same_memory_origin(dst, src))
+		return false;
+	if (env->path_sensitive ||
+	    (bpf_xreg_in_data_deps(env, st, st->curframe, insn->dst_reg) &&
+	     bpf_xreg_in_data_deps(env, st, st->curframe, insn->src_reg)))
+		return true;
+	env->imprecise |= !env->err;
+	return false;
+}
+
 /* Note the operands. Delete the equations of the registers that the insn writes. */
 void bpf_equations_before_insn(struct bpf_verifier_env *env)
 {
@@ -1532,6 +1557,7 @@ void bpf_equations_before_insn(struct bpf_verifier_env *env)
 	eq_env->fill_xreg = VAR_NONE;
 	eq_env->has_arg_expr = 0;
 	eq_env->equation_added = eq_env->divided = false;
+	eq_env->subs_ptrs = alu && src_is_reg && op == BPF_SUB && subs_ptrs(env, insn);
 	for (i = 0; i < 2; i++) {
 		r = i ? insn->src_reg : insn->dst_reg;
 		eq_env->has_expr[i] = eq_env->is_ptr[i] = false;
@@ -1544,7 +1570,7 @@ void bpf_equations_before_insn(struct bpf_verifier_env *env)
 		} else if (r <= BPF_REG_FP && cur_regs(env)[r].type != NOT_INIT) {
 			eq_env->operand_bounds[i] = *scalar_of(&cur_regs(env)[r]);
 			eq_env->has_expr[i] =
-				assign_sym(env, bpf_reg_to_xreg(st, r), false,
+				assign_sym(env, bpf_reg_to_xreg(st, r), eq_env->subs_ptrs,
 					   &eq_env->operand_expr[i], &eq_env->is_ptr[i]);
 		}
 	}
@@ -1946,6 +1972,8 @@ int bpf_equations_after_insn(struct bpf_verifier_env *env)
 		ok = eq_env->fill_xreg != VAR_NONE &&
 		     assign_sym(env, eq_env->fill_xreg, true, &expr, &was_ptr) &&
 		     was_ptr == is_ptr && expr_low_bits(env, res, &expr, eq_env->fill_bits);
+	else if (eq_env->subs_ptrs)
+		ok = !is_ptr && alu_linear(env, insn, res, &expr);
 	else if (op == BPF_MOV ? is_ptr != eq_env->is_ptr[1] :
 		 is_ptr != eq_env->is_ptr[0] + eq_env->is_ptr[1])
 		ok = false;
diff --git a/kernel/bpf/equation.h b/kernel/bpf/equation.h
index 27e01b8a52..ca32560b6d 100644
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
index 1383eb5315..8c388cd556 100644
--- a/kernel/bpf/join.c
+++ b/kernel/bpf/join.c
@@ -107,21 +107,39 @@ static u32 join_pkt_id(struct bpf_verifier_env *env, const struct bpf_reg_state
 	return new.id;
 }
 
+/*
+ * A loop can take from the bytes that are left in each trip, for as long as the pointer has a
+ * limit. No check in the loop is for this pointer, so there is no other end:
+ *	loop { if (p - data > 4000) break; p++; }
+ * The first trips can show what the paths of the body leave. Then do not follow it further.
+ */
+static bool pkt_range_falls(const struct join *j, const struct bpf_reg_state *old,
+			    const struct bpf_reg_state *src)
+{
+	const struct loop_stack_entry *top = bpf_top_loop(j->dst->frame[j->dst->curframe]);
+
+	/* a join at the entry of a function has call_loop, that is not on the stack */
+	return top && top->loop == j->leftover_loop && j->widen &&
+	       pkt_bytes_left(src) < pkt_bytes_left(old) && top->trip > top->loop->peel_cnt + 16;
+}
+
 /* The bytes that are left after the pointer in both states are left in the join */
 static void join_pkt(struct join *j, struct bpf_reg_state *dst, const struct bpf_reg_state *src)
 {
 	struct bpf_reg_state old = *dst;
 	struct cnum64 both = cnum64_union(old.r64, src->r64);
+	bool falls = pkt_range_falls(j, &old, src);
 
 	dst->id = join_pkt_id(j->env, &old, src);
 	join_range(j, dst, src);
 	dst->pkt_min_len = min(pkt_min_len(&old), pkt_min_len(src));
 	if (old.r64.size == dst->r64.size && src->r64.size == dst->r64.size) {
 		if (old.range != src->range)
-			dst->range = max(min(old.range, src->range), 0);
+			dst->range = falls ? 0 : max(min(old.range, src->range), 0);
 		return;
 	}
-	if (pkt_has_bytes_left(&old) && pkt_has_bytes_left(src) && pkt_has_bytes_left(dst))
+	if (!falls && pkt_has_bytes_left(&old) && pkt_has_bytes_left(src) &&
+	    pkt_has_bytes_left(dst))
 		dst->range = reg_smax(dst) + min(pkt_bytes_left(&old), pkt_bytes_left(src));
 	else
 		dst->range = 0;
