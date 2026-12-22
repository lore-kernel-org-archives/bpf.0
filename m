Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980885;
	b=ES73d7M01hyLTLoPfppmYy+Lcf4TZN2zt3iiaRvfi669rgj2tb/rREfqY+4KgNlBmn6i
	 Gx3HK/XKq51wMtj2/07nuzhMggktEJIgUZo94+RWwDFlICm7y5leFuwTq7UhvSEJSJjfE
	 7XE2BsanM3bEJe3mL4HKmaPzruqhMNZR5cM0Ypb9FjZbttWC6/FwOvfdkMtcXXBRjg3Nm
	 TI5u76OyIjP87TI0M/kjlrsXxltvNMohaJm6Bijzfblu7l5PvExjf1OoELhcZ+LkUNq+w
	 uDr0MVbYbMt8zw7imhGpzqMWuDHuQlKvrXRcy5rDmJ4zIeoqBuXQTAReXsEMzOTGpdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NWxCk2womA5MSXw5cLTBGrbvn+k88RrQE9+RMtU7TE4=;
	b=URbOUN4X9oIdCOLvn0LJRbZSPNWMV76G4GlDhvfTAQExOWwdbPofL53oP2m2CHMmZmor
	 GEMj/6REQgLKqfuK2tSSqm0WPiJ982+M2xtHj2oyoMkDWp5cRVB+4IfVGfqBfjnarp4gb
	 44n5sQ1v/FbIpHd3MCnaZL6g4Re8b2B9H9CqIvq/ugJKNd7yRK17lZZ9Sc7CJny18IJQa
	 G0midYDUYQK0P2lNTauIHrlpIgbGiQgDkuopZCZJYqQprh3AaDvkQV1PjTtif+lv8CUwl
	 A8hTC8/lhg8UwIz4qmtMOvWyJdDMoYq1diAU0xxuL0nt1h15QVxj+O+34lpVqa5ugaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj+PAhbj;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2445B606A33A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 23:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2445B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj+PAhbj
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f715bcb8fcso8777805ad.0
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 15:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980884; x=1798585684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NWxCk2womA5MSXw5cLTBGrbvn+k88RrQE9+RMtU7TE4=;
        b=tj+PAhbju+Rs2RRR/7r/dY86vDMX6khmGfOlMd+ebC1TuEYRO0x1B7girdyacvwNBD
         RxajTRkbzFMzhxgQBxpZffRg/VllcBB02RjTPenvcmmVDz/AJ3aDpL4hVjeaHlbxWADt
         G5TvlraWr2mDgxfSOaFdfDL7cfqMPPn+r1mhSCy07bCkDTbSfPgU4rmcTDFiX4EybdM8
         Q/T6G1HgYaCrJhBRG11UJj96XMX/UVxul5NlWLREJgTywcQd6Ab826OFhHJq/HnnvSvU
         9ALXaKgcFkGo08wQz5nJT9RhebnARPFFFzsmEsvdgX/Aqk0Xz1OSwta+b2tTur+B5+fe
         Tnng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980884; x=1798585684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NWxCk2womA5MSXw5cLTBGrbvn+k88RrQE9+RMtU7TE4=;
        b=cLPYoP8vR1x9nrVC9LalG4TV2WwxKq+AwyZCu5EbcJC9r1z8IrooN7egha1u3lZdJf
         FQIyY69AVShyYN4g1TQYCT2li7W122Hv6HiJcYqrrH8psK6efTahAcL/Sajfk2W3b45I
         WpiuTfD0ppjlv3SUuhjbEgYEqul9Xm6B6mPCxerHSsTkJC2n78Zfdg4foD/GhiOKNmfB
         xpTA9DShjJDYzcClgeA0XbC610MVbr1a5oO2qJLSwtwxLM8Ps54l6znz2+raFj3yezAr
         N3wu/3+RQc1zXQsZ2KmGR9rWmxgKIIR4kc9aGmQKZfKUPP0411gU2ebVufnWnUuz7nE2
         x58w==
X-Gm-Message-State: AB4q+uEQctfs2+cWdWq+AdV+HK0LZ7iLrw9MgoKMexa1zxN2HIUcasM9
	Cq4EMvJuekU6whmFZ3WanDkzXf7LFban69kFKCJuyI7jYzPxWIOtsA85WrlcRs7X
X-Gm-Gg: AZFdTZdhoz7u9noNbinI0nx/gjgPD7ELK+22FDyhatQsuzPCqud4R+QVnnmEFOkGsWW
	b5sr5EUFDWT1TJSL+78kpzH555De7S31bW/RU8eI02cXD1x+2R8YXigiElIRKjAJ4dLf2PaNlS5
	v8xKsBrPfA71TzWf/WkEnwJ/OhyRtVL97u2oMR0BEbNZS319U7WlwCQy3Lpmsx1DgSAtrh+XJoG
	SklHMbwDupVJUMmOOHLvHCsakTgMf4P2F46heBmEx+cvMVPzNnQAmk49zlhIDf6Qk1a8AlByfBj
	M6kOgk4KRl2cluP4aWkXnddoihdBv5T4DbFRlCWBkC3I6jQ2fJS+ywTpkev7K0X8Mrt0LybpVEw
	Eea2yRJNvL/UMYoqHh+xnmGc62EpWGp1J7QUL/J5zSx39UjzSc79on2WoMfSAQs/nYHJ6OpQY6y
	kJKH9ti2GO9h/KxG4iV3j4tJI2hPaW9tKMksjvd2gIoweuegfFXRygw+eEDI5KOlchJA3yx5iVF
	AealrIACtpS5WjjXMIqycbg7PJFdlu1ASYXDTsCSQBexFIMsN+0P64MGkGQjSl7hQrKemVs/M/j
	8uO7z6DHNETnkyp4piRvazlwt6jJ98+6rR3ojHTaS2xh9r1KsfujTj/FmSJccoOFmwZDEEzEhJy
	kGg3zmbnISUQvAw5r8VAfO3EHEY7JRnNBL6BuitXOrTmha14ze0MKsS0hnw==
X-Received: by 2002:a17:903:4405:b0:2e9:734c:5025 with SMTP id d9443c01a7336-2f7722e78d9mr26265705ad.21.1797980884268;
        Tue, 22 Dec 2026 15:08:04 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm77729995ad.59.2026.12.22.15.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:08:03 -0800 (PST)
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
	sdf@fomichev.me,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 1/2] bpf: Keep spilled scalars over a stack write at a variable offset
Date: Tue, 22 Dec 2026 15:07:42 -0800
Message-ID: <20261222230743.19188-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222230743.19188-1-priya13swarn@gmail.com>
References: <20261222230743.19188-1-priya13swarn@gmail.com>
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

A store to the stack at a variable offset turns every byte it may write
into STACK_MISC, so a later read of any of those slots is unknown, even
when the slots held bounded scalars and the stored value is bounded too:

  volatile u64 v[4] = {};        *(u64 *)(r10 - 8) = r3     (r3 = 0) ...
  if (x >= 64)                   if r1 > 0x3f goto out
          return 0;              r2 &= 3
  v[y & 3] = x;                  r2 <<= 3
  return table[v[0]];            r3 = r10
                                 r3 += -32
                                 r3 += r2
                                 *(u64 *)(r3 + 0) = r1
                                 r2 = *(u64 *)(r10 - 32)  r2 = scalar()

where table has 64 entries; the program is rejected on the table read.

When the store is 8 bytes of a scalar register, and every offset it may
have is the start of a slot, handle each slot on its own. A slot that
holds an 8-byte spilled scalar or zeros gets the union of its scalar and
the stored one, as an 8-byte spill. Zeros are STACK_ZERO bytes or spills
of 0, the same bytes a read already takes as zero. A slot of data bytes
(STACK_MISC, STACK_ZERO, or bytes not written yet or no longer live)
gets STACK_MISC bytes, as in the existing path. If any slot holds
something else, such as a spilled pointer or a dynptr, the store takes
the existing path. The union is from_unproven if either is, and no
longer shares an id or an equation with another register. The scan over
the offsets is charged to the verifier's cost.

Slots are handled one by one because state cleaning where two paths meet
marks slots that are not read again as STACK_POISON: in the example,
v[1] to v[3] are never read, so if two paths meet between the stores of
0 and v[y & 3] = x, only v[0] is still a spill there.

scalar_is_unknown() moves from equation.c to bpf_verifier.h to be used
here.

When the stored value is unknown, the union is unknown, and the store
takes the existing path, which marks the bytes STACK_MISC: keeping the
spills there would only cost states (one bpf-corpus program verified
37% more instructions when they were kept). When the stored value is 0,
zero bytes stay STACK_ZERO, as in the existing path.

Only with CAP_BPF, which spilling a scalar needs (see
check_stack_write_fixed_off()), and allow_ptr_leaks, without which the
existing path rejects a write over spills. A stack pointer has a
variable offset only with bypass_spec_v1 (see sanitize_check_bounds()).

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 include/linux/bpf_verifier.h |   7 ++
 kernel/bpf/equation.c        |   6 --
 kernel/bpf/verifier.c        | 170 ++++++++++++++++++++++++++++++++++-
 3 files changed, 176 insertions(+), 7 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 7a59e737e0c..61f00dae9e1 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -100,6 +100,13 @@ struct scalar {
 	bool from_unproven;
 };
 
+/* Any number, as scalar_set_unknown() leaves it */
+static inline bool scalar_is_unknown(const struct scalar *s)
+{
+	return s->r64.size == U64_MAX && s->r32.size == U32_MAX && tnum_is_unknown(s->var_off) &&
+	       s->step == 1;
+}
+
 /* The struct scalar that is an anonymous member of *@p */
 #define scalar_of(p) container_of_const(&(p)->var_off, struct scalar, var_off)
 
diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index c84ebcba948..27268c40e93 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -30,12 +30,6 @@ static u64 low_bits(u32 bits)
 
 /* Arithmetic */
 
-static bool scalar_is_unknown(const struct scalar *s)
-{
-	return s->r64.size == U64_MAX && s->r32.size == U32_MAX && tnum_is_unknown(s->var_off) &&
-	       s->step == 1;
-}
-
 static void scalar_scale(struct scalar *dst, const struct scalar *src, s64 coef)
 {
 	struct cnum64 r64 = src->r64;
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab..475824943b5 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4104,11 +4104,171 @@ static int check_stack_write_fixed_off(struct bpf_verifier_env *env,
 	return 0;
 }
 
+/* An 8-byte spilled scalar fills the slot */
+static bool stack_slot_is_full_spill(const struct bpf_stack_state *ss)
+{
+	return bpf_is_spilled_scalar_reg(ss) && bpf_spill_size(ss) == BPF_REG_SIZE;
+}
+
+static bool spill_is_zero(const struct bpf_stack_state *ss)
+{
+	return ss->spilled_ptr.type == SCALAR_VALUE &&
+	       tnum_equals_const(ss->spilled_ptr.var_off, 0);
+}
+
+/*
+ * All 8 bytes of the slot are known: an 8-byte spilled scalar, or zeros, from
+ * STACK_ZERO bytes or a spill of 0, as in mark_reg_stack_read()
+ */
+static bool stack_slot_is_scalar(const struct bpf_stack_state *ss)
+{
+	int i;
+
+	if (stack_slot_is_full_spill(ss))
+		return true;
+	for (i = 0; i < BPF_REG_SIZE; i++) {
+		if (ss->slot_type[i] == STACK_ZERO)
+			continue;
+		if (ss->slot_type[i] == STACK_SPILL && spill_is_zero(ss))
+			continue;
+		return false;
+	}
+	return true;
+}
+
+/*
+ * No byte of the slot holds a register or a special object: data, zeros, or
+ * bytes not written yet or no longer live
+ */
+static bool stack_slot_is_data(struct bpf_verifier_env *env, const struct bpf_stack_state *ss)
+{
+	int i;
+
+	for (i = 0; i < BPF_REG_SIZE; i++) {
+		switch (ss->slot_type[i]) {
+		case STACK_MISC:
+		case STACK_ZERO:
+			break;
+		case STACK_INVALID:
+		case STACK_POISON:
+			if (!env->allow_uninit_stack)
+				return false;
+			break;
+		default:
+			return false;
+		}
+	}
+	return true;
+}
+
+/* The slot gets the union of its scalar and @value_reg, as an 8-byte spill */
+static void stack_slot_union(struct bpf_verifier_env *env, struct bpf_func_state *state,
+			     int spi, const struct bpf_reg_state *value_reg)
+{
+	struct bpf_stack_state *ss = bpf_stack_slot(state, spi);
+	struct bpf_reg_state *spill = &ss->spilled_ptr;
+	int i;
+
+	/* zeros stay zeros, as in the generic path */
+	if (!stack_slot_is_full_spill(ss) && tnum_equals_const(value_reg->var_off, 0))
+		return;
+	if (!stack_slot_is_full_spill(ss)) {
+		bool from_unproven = ss->slot_type[BPF_REG_SIZE - 1] == STACK_SPILL &&
+				     spill->from_unproven;
+
+		/* zeros: a spill of 0 */
+		bpf_mark_reg_unknown(spill);
+		bpf_mark_reg_known_scalar(spill, 0);
+		spill->from_unproven = from_unproven;
+		for (i = 0; i < BPF_REG_SIZE; i++)
+			ss->slot_type[i] = STACK_SPILL;
+	}
+	bpf_diag_mod_begin(env, spill, value_reg, BPF_DIAG_MOD_VAR_WRITE);
+	/* grew_once stays the slot's: the slot's value at a loop header, see join_range() */
+	scalar_union(scalar_of(spill), scalar_of(value_reg));
+	scalar_of(spill)->from_unproven |= scalar_of(value_reg)->from_unproven;
+	reg_bounds_sync(spill);
+	/* no longer a copy of another register */
+	spill->id = 0;
+	spill->parent_id = 0;
+	bpf_diag_mod_end(env);
+	bpf_equations_forget_xreg(env, env->cur_state,
+				  bpf_xreg(state->frameno, bpf_spi_to_xreg(spi)));
+}
+
+/*
+ * An 8-byte scalar written at a variable offset where every offset the
+ * pointer may have is the start of a slot: a slot that holds an 8-byte
+ * spilled scalar or zeros gets the union of its scalar and the written one,
+ * as a spill; a slot of data bytes gets STACK_MISC bytes, as in the generic
+ * path (STACK_ZERO bytes stay when 0 is written). Any other slot, such as a
+ * spilled pointer or a dynptr, leaves the write to the generic path.
+ * Example: every v[k] of a u64 v[4] holds a number below 64, and so does x:
+ * after v[y & 3] = x, every v[k] still does.
+ */
+static bool stack_write_var_off_union(struct bpf_verifier_env *env,
+				      struct bpf_func_state *state,
+				      const struct bpf_reg_state *ptr_reg, int off,
+				      int size, const struct bpf_reg_state *value_reg)
+{
+	bool writing_zero;
+	s64 o;
+	int i;
+
+	/*
+	 * As in check_stack_write_fixed_off(), scalars are spilled with
+	 * CAP_BPF; without allow_ptr_leaks the generic path rejects a write
+	 * over spills.
+	 */
+	if (!env->bpf_capable || !env->allow_ptr_leaks || size != BPF_REG_SIZE ||
+	    !value_reg || value_reg->type != SCALAR_VALUE)
+		return false;
+	/* an unknown value makes every slot unknown, as the generic path does */
+	if (scalar_is_unknown(scalar_of(value_reg)))
+		return false;
+	/* both scans below are charged here, also when the first one fails */
+	bpf_add_cost(env, 2 * (reg_smax(ptr_reg) - reg_smin(ptr_reg) + 1), BPF_COST_SCAN);
+	for (o = reg_smin(ptr_reg); o <= reg_smax(ptr_reg); o++) {
+		struct bpf_stack_state *ss;
+
+		if (!tnum_in(ptr_reg->var_off, tnum_const(o)))
+			continue;
+		if ((o + off) % BPF_REG_SIZE)
+			return false;
+		ss = bpf_stack_slot(state, (-(o + off) - 1) / BPF_REG_SIZE);
+		if (!stack_slot_is_scalar(ss) && !stack_slot_is_data(env, ss))
+			return false;
+	}
+	writing_zero = tnum_equals_const(value_reg->var_off, 0);
+	for (o = reg_smin(ptr_reg); o <= reg_smax(ptr_reg); o++) {
+		struct bpf_stack_state *ss;
+		int spi;
+
+		if (!tnum_in(ptr_reg->var_off, tnum_const(o)))
+			continue;
+		spi = (-(o + off) - 1) / BPF_REG_SIZE;
+		mark_stack_slot_scratched(env, spi);
+		ss = bpf_stack_slot(state, spi);
+		if (stack_slot_is_scalar(ss)) {
+			stack_slot_union(env, state, spi, value_reg);
+			continue;
+		}
+		scrub_special_slot(state, spi);
+		for (i = 0; i < BPF_REG_SIZE; i++)
+			if (!writing_zero || ss->slot_type[i] != STACK_ZERO)
+				ss->slot_type[i] = STACK_MISC;
+		bpf_diag_record_scrub_stack(env, state, o + off, o + off + BPF_REG_SIZE,
+					    BPF_DIAG_MOD_VAR_WRITE);
+	}
+	return true;
+}
+
 /* Write the stack: 'stack[ptr_reg + off] = value_regno'. 'ptr_reg' is
  * known to contain a variable offset.
  * This function checks whether the write is permitted and conservatively
  * tracks the effects of the write, considering that each stack slot in the
- * dynamic range is potentially written to.
+ * dynamic range is potentially written to (or, in
+ * stack_write_var_off_union(), each slot at an offset the pointer may have).
  *
  * 'value_regno' can be -1, meaning that an unknown value is being written to
  * the stack.
@@ -4121,6 +4281,11 @@ static int check_stack_write_fixed_off(struct bpf_verifier_env *env,
  * initialized by this write (even though we don't know exactly what offsets
  * are going to be written to). The idea is that we don't want the verifier to
  * reject future reads that access slots written to through variable offsets.
+ *
+ * An 8-byte scalar written where every offset is the start of a slot that
+ * holds a spilled scalar, zeros or data bytes leaves each slot of a scalar
+ * or zeros a spill of the union of its value and the written one, see
+ * stack_write_var_off_union().
  */
 static int check_stack_write_var_off(struct bpf_verifier_env *env,
 				     /* func where register points to */
@@ -4149,6 +4314,9 @@ static int check_stack_write_var_off(struct bpf_verifier_env *env,
 	    (!value_reg && is_bpf_st_mem(insn) && insn->imm == 0))
 		writing_zero = true;
 
+	if (stack_write_var_off_union(env, state, ptr_reg, off, size, value_reg))
+		return 0;
+
 	err = destroy_dynptrs_in_stack_slots(env, state, bpf_get_spi(max_off - 1),
 					     bpf_get_spi(min_off));
 	if (err)
-- 
2.53.0

