Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204228;
	b=hBHFp71lQUBHgZG503DmatffitWht114Tl5DEvg0e8QdUdFq83pTKZ2APqNG239zlTK7
	 +Zka04m7tMIXXnug2neK5l38Ha0mZdL2grjMwtJ9zKGJKLmvni2ebXZWpHh0uClWL/cni
	 3/83ntjgTGonTKW3C0UV9q33VimSrDQoXHG2+u7XlZUqluRQBn0J3p0pv6cyWX/D2VTWl
	 zEvPS13JdNo07kQ4gUtGu7dK53o/SrHA8ZNPyzPvaygxV/1JkGpYuizw9CjT/+/awqK7U
	 4aQIC7eSVrarbn7YWFS8M4M48udekRXJESfZrKn8MkWT1dVZCmNkupVaj3xyUynwB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YKJg3+du67I2DWGfgA2WrQWZptEMjkAX+0aNqz9jIdk=;
	b=FeBHVw89+/NWRWkxYw3iI4Nus2OnnPIgfgRerbEEz9t5FbfTKNyGSedJf8AqNqkzhW7r
	 ecrV8Tv9jx9cwaAg5MbeP9sPiHH9PEwv7xRxAhKvYkg0Zx6z8HPKF2O/pO8BnBBar0XAU
	 YLEJ1xstDJ4+wH24tLkKxtQ50suBG++ExLuvF+m2NH1RNaPsUk2oY2cZ1u41I7VDELfRk
	 MYdrIS2SnQ/2W+x/lOrkDZIeU/OmNkW9kCsWvuwgwzSPdDE/h42iylKm90gc/rc31CeFl
	 a1RPbBGuxauM8p6EGyVHh4e+KKCpaX1x4BPLFq919s7I0qqxToeHinEKMAhm1wLooAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=LAdwgPhg;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99EC606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=LAdwgPhg
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2417645f8f.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204226; x=1798809026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YKJg3+du67I2DWGfgA2WrQWZptEMjkAX+0aNqz9jIdk=;
        b=LAdwgPhgSxkbcKcVqzO7N2sZGCV1BhtCohAU9Qy7w5tXVo5yjDJspuiAx99SEKq3e1
         t1C8scCJR6j9fXgFfPy/UBeyMVHtMeW/RDaimxxQCIruL66cO1u7MJm3cjdbKR5/Wj6+
         OOrcl5v634UMqYUolAVU1b/Fp3pbk+KSp9VtwxvnTCNA9m4cQfy06Pe563xPbh0yTWos
         H9EP8/S9505dnMRbzVAhcXxfwHi5UyY5X1NZkmMXMPLhxyxWvGyWWXVcJ+ieibPPgtNT
         FawdYZLdEv2jm/LAPnsZKZpis00rJwoJt3GLa08qbEHi4AtkCMz5cCgwnjNl4S1/hBlN
         z96Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204226; x=1798809026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YKJg3+du67I2DWGfgA2WrQWZptEMjkAX+0aNqz9jIdk=;
        b=W9L0rD9lQ/2prPOFsyzAfhcyCXjnm8TBpgfM7pT0b8pb+Sz1glrfbhHQibZlgY6+b4
         6alW9LbPX6Eqsii0mDEJekOoOizPAEpemXKc24Rr+9WvE94Wgw65TPAObSkdggfVAfQ1
         6gQAFzTTss4G/IikuPoN7R8fUhtn3qmy36e5zT6lmN+YhX+vy1tlVh91p/1X3oEW7arR
         Wgfr+Ty/wfI+w0drsvYNCbCq+Vg9o/ZNXVXtnrhuaXnNx8I8xFLwRrlFiFq4pVNRedoI
         Da1Owu2/3BiGe+FUvKSVjr+7bXqhwYjx/sim3hT6A0KC+0c/9O7PbKN0yExqs/85UOTR
         5Alg==
X-Gm-Message-State: AB4q+uGkAO6BDSkeObhEmYlUJOUxvQuyU2ibrK/wRSzyUDiafk1Xef3S
	N7rxjqBBsxB/4EyCivLgT1us7L74+I766Bbdba6TS4lvH4+Tyv4h5tS/IOQflmVf0r10pfZ6omx
	6w7WRZDAT0ss=
X-Gm-Gg: AZFdTZexmCdQsdbxB9Xj7kLvEnQ+Nosa+yfRJv8M5CvX5zPeNsxQWNrQ6M4XD5nXHOn
	FRgeWUgmLv6nKvGABBcdXTAowNyZIBBBvQW47syZxlaxes3Mcsfo9DbNC8oJ2nH7q1CGykJpKQq
	TGCeD+8Ayc08GmaWX7uzbtxMGWPsGH0SQiNfcFXBGBuoMCqgnqhDqPkyRDWkK70XPOKsmgW3s1M
	eVxYe078pDehKAk54ImvoY/Olzew0PKYrbdu9A7eJjDWC8mlgsBJElSjMhQoiGR32rlaHPBw6VC
	calE0RiXszDgzAWxd4YyKIBqT675/ne/G5wXLGEySEqDXT3Ni3hX185tHxO5aS1TmVg6IEvYkTY
	OpS9wHmsMvoMzvo8Dy0QTGqtlLzXfqDq2F/am5fww4Kcl9tXmGsA2ykdroJyWixhKNhNnJ6su2D
	MyA72TXpYegzapHKeamtORRJkcyogwKSO8BSG+V0wrZ4c5vhRbP6/m8tHUyV7w2dioftWSz9cXk
	ogAQlRtv0Owwkzh/Y96QeC0NnNJzceyjU6wf/5Tfrc+195oV8kOCmkilVoT829U1M+tXYDeDMGk
	oCcfeLlthDidfkI8sQgeEJm5TMMne3Qc03sfF65BW5/K4L9qPgVmIkYrAU+QUQF5tO703ywPLWJ
	SsemBR4jK5Tv3+1lcuZ3Z6ANl0niXDQtKZZzfgDYIktv4D2QClPWtgWDxar6+gCs9sHboX3ANQB
	NDnRtPtXfuVDTyOr5bOWuLjN5rNGKkeIfhhqPKS/uu3baEbIJDJ2H5sdWSgjjQJQc=
X-Received: by 2002:a05:6000:4383:b0:4f1:4fae:973e with SMTP id ffacd0b85a97d-4f14fae986fmr8689496f8f.20.1798204226214;
        Fri, 25 Dec 2026 05:10:26 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:25 -0800 (PST)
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
Subject: [PATCH bpf-next 12/15] bpf: Check packet accesses against the length of the packet
Date: Fri, 25 Dec 2026 14:09:46 +0100
Message-ID: <20261225130949.55536-13-sebastian@sebastiandrazsky.com>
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

An access to the packet is safe if offset + size - length is not above 0.
If the range of the pointer does not show that, search the equations for
the bound of this sum. The size of a memory argument is a register in it,
here with a __u16 len:

  if (p + len > data_end) return;
  bpf_csum_diff(0, 0, p, len, 0);

  bpf_csum_diff(0, 0, data, data_end - data, 0);

The range goes first, so an access that is accepted today does not pay for
the search.

The access must not start before the packet, and its offset must be below
BPF_MAX_VAR_OFF. The pointer itself can be above that if the access goes
back from it, as in "p += 4; x = p[-4];". A size in a register is below
BPF_MAX_VAR_SIZ. So the sum does not wrap. If the range of the pointer is
too large for this, the equations refine it first, as for other memory.

Loops like this one load now, and the number of trips does not matter:

  for (p = data; p + 8 <= data_end; p += 8)
	sum += *(u64 *)p;

Today this is refused after 292807 insns. With the series it takes 88.

Such a loop ends: it makes at most as many trips as the packet has bytes,
divided by the step. The verifier does not find that number yet if the step
is above 2 bytes, and adds may_goto. The next patch gives it a trip count.

Two selftests in verifier_direct_packet_access.c read bytes that are in the
packet and had to fail. They read too far now and still fail.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h                  |  3 ++
 kernel/bpf/equation.c                         | 24 ++++++++++
 kernel/bpf/verifier.c                         | 46 +++++++++++++++----
 .../bpf/progs/verifier_direct_packet_access.c |  8 ++--
 4 files changed, 68 insertions(+), 13 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index f4a6b1caaf..f904339e62 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -3084,6 +3084,8 @@ struct bpf_call_arg_meta {
 
 	/* Only set by helper */
 	u64 msize_max_value;
+	/* the register with the size of the memory that is checked, 0 if there is none */
+	u8 size_regno;
 	u64 max_map_key;
 	struct btf *ret_btf;
 	struct btf_field *kptr_field;
@@ -3316,6 +3318,7 @@ int bpf_equations_copy(struct bpf_verifier_env *env, struct bpf_equations *dst,
 void bpf_equations_free(struct bpf_equations *eqs);
 void bpf_equations_clean(struct bpf_verifier_env *env, struct bpf_verifier_state *st);
 s64 bpf_equations_max_sum(struct bpf_verifier_env *env, int regno1, int regno2, s64 enough);
+bool bpf_equations_in_pkt(struct bpf_verifier_env *env, int regno, int size_regno, s64 off);
 void bpf_equations_refine_ptr(struct bpf_verifier_env *env, int regno, s64 max);
 void bpf_equations_before_insn(struct bpf_verifier_env *env);
 int bpf_equations_after_insn(struct bpf_verifier_env *env);
diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index cb1afe5075..19dfb4b3d5 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -1334,6 +1334,30 @@ static bool operand_number(struct bpf_verifier_env *env, int regno, struct expr
 	return true;
 }
 
+/*
+ * Is the pointer in @regno, plus @off, plus the size in @size_regno if that is not 0, always at
+ * or before the end of the packet?
+ */
+bool bpf_equations_in_pkt(struct bpf_verifier_env *env, int regno, int size_regno, s64 off)
+{
+	struct bpf_equation_env *eq_env = env->eq_env;
+	struct expr ptr, size = make_expr(0, 0, 0), len;
+	struct sum *sum;
+	bool is_ptr;
+
+	if (!eq_env || !bpf_find_xreg_equation(&env->cur_state->equations, BPF_XREG_PKT_LEN) ||
+	    !operand_number(env, regno, &ptr) ||
+	    (size_regno && !operand_number(env, size_regno, &size)) ||
+	    !bpf_xreg_expr(env, env->cur_state, BPF_XREG_PKT_LEN, &len, &is_ptr))
+		return false;
+	sum = &eq_env->forms[0].sum;
+	*sum = (struct sum){ .off = off };
+	sum_add(sum, ptr, 1);
+	sum_add(sum, size, 1);
+	sum_add(sum, len, -1);
+	return max_of_sum(env, env->cur_state, 0) <= 0;
+}
+
 /*
  * An access needs that the pointer in @regno is not above @max, but its range is larger:
  *	if (off + len > 64) return; if (i >= len) return; buf[off + i]
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 37c0074817..61d7dbefdc 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -5351,8 +5351,27 @@ static s64 mem_end(const struct bpf_reg_state *reg)
 	}
 }
 
+/*
+ * The program compared a sum with the end of the packet, or it computed the size from the end:
+ *	if (p + len > data_end) return; read(p, len);		read(p, data_end - p);
+ * The range has only the bytes that are there for all values of the sum. The equations have more.
+ */
+static bool pkt_access_has_proof(struct bpf_verifier_env *env, const struct bpf_reg_state *reg,
+				 argno_t argno, int off, int size, u8 size_regno,
+				 bool zero_size_allowed)
+{
+	/* p[-4]: only "p - 4" is in the packet, p can be behind it */
+	if (reg_smin(reg) < -(s64)off || reg_umax(reg) >= BPF_MAX_VAR_OFF - min_t(s64, off, 0) ||
+	    size < 0 || (!size && !zero_size_allowed) || reg->type != PTR_TO_PACKET ||
+	    reg_umax(reg) + off + size <= reg->range)
+		return false;
+	return bpf_equations_in_pkt(env, reg_from_argno(argno), size_regno,
+				    off + (s64)(size_regno ? 0 : size));
+}
+
+/* @size_regno: the register that has the size, @size is its maximum. 0: the size is a constant. */
 static int check_packet_access(struct bpf_verifier_env *env, struct bpf_reg_state *reg, argno_t argno, int off,
-			       int size, bool zero_size_allowed)
+			       int size, u8 size_regno, bool zero_size_allowed)
 {
 	int err;
 
@@ -5361,14 +5380,19 @@ static int check_packet_access(struct bpf_verifier_env *env, struct bpf_reg_stat
 		return -EINVAL;
 	}
 
-	err = check_mem_region_access(env, reg, argno, off, size, reg->range, zero_size_allowed);
-	if (err)
-		return err;
+	if (!pkt_access_has_proof(env, reg, argno, off, size, size_regno, zero_size_allowed)) {
+		err = check_mem_region_access(env, reg, argno, off, size, reg->range,
+					      zero_size_allowed);
+		if (err)
+			return err;
+	}
 
 	/* __check_mem_access has made sure "off + size - 1" is within u16.
 	 * reg_umax(reg) can't be bigger than MAX_PACKET_OFF which is 0xffff,
 	 * otherwise find_good_pkt_pointers would have refused to set range info
 	 * that __check_mem_access would have rejected this pkt access.
+	 * With pkt_access_has_proof() reg_umax(reg), plus off if that is negative, is below
+	 * BPF_MAX_VAR_OFF, and size is an int.
 	 * Therefore, "off + reg_umax(reg) + size - 1" won't overflow u32.
 	 */
 	env->prog->aux->max_pkt_offset =
@@ -7820,12 +7844,13 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 }
 
 /*
- * The access ends @end bytes after the pointer. If that can be too far, ask the equations.
+ * The access ends @end bytes after the pointer. If that can be too far, ask the equations. For a
+ * packet that is only the limit for each offset. The real end is for check_packet_access().
  */
 static void refine_far_ptr(struct bpf_verifier_env *env, const struct bpf_reg_state *reg,
 			   argno_t argno, s64 end)
 {
-	s64 size = mem_end(reg);
+	s64 size = reg->type == PTR_TO_PACKET ? BPF_MAX_VAR_OFF - 1 : mem_end(reg);
 	int regno = reg_from_argno(argno);
 
 	if (size != S64_MAX && reg_smax(reg) > size - end && regno >= 0 &&
@@ -7985,7 +8010,7 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 				value_regno);
 			return -EACCES;
 		}
-		err = check_packet_access(env, reg, argno, off, size, false);
+		err = check_packet_access(env, reg, argno, off, size, 0, false);
 		if (!err && t == BPF_READ && value_regno >= 0)
 			mark_reg_unknown(env, regs, value_regno);
 	} else if (reg->type == PTR_TO_FLOW_KEYS) {
@@ -8528,7 +8553,7 @@ static int check_helper_mem_access(struct bpf_verifier_env *env, struct bpf_reg_
 			return -EACCES;
 		}
 		return check_packet_access(env, reg, argno, 0, access_size,
-					   zero_size_allowed);
+					   meta ? meta->size_regno : 0, zero_size_allowed);
 	case PTR_TO_MAP_KEY:
 		if (access_type == BPF_WRITE) {
 			verbose(env, "%s cannot write into %s\n",
@@ -8619,7 +8644,8 @@ enum bpf_mem_size_failure {
  * The largest offset and the largest size do not have to go together:
  *	read(buf + off, 64 - off);
  * So the result is not the size of the access. It is 0 for off = 0..64.
- * The checked bytes of a packet pointer are relative to the pointer. It needs the largest size.
+ * The checked bytes of a packet pointer are relative to the pointer. It needs the largest size,
+ * or a proof, see pkt_access_has_proof().
  */
 static u32 size_at_max_offset(struct bpf_verifier_env *env, struct bpf_reg_state *mem_reg,
 			      struct bpf_reg_state *size_reg, argno_t mem_argno, argno_t size_argno)
@@ -8707,12 +8733,14 @@ static int check_mem_size_reg(struct bpf_verifier_env *env,
 	/* This can lower the maximum offset, so it goes first */
 	refine_far_ptr(env, mem_reg, mem_argno, reg_umin(size_reg));
 	size = size_at_max_offset(env, mem_reg, size_reg, mem_argno, size_argno);
+	meta->size_regno = max(reg_from_argno(size_argno), 0);
 	if (access_type & BPF_READ)
 		err = check_helper_mem_access(env, mem_reg, mem_argno, size,
 					      BPF_READ, zero_size_allowed, meta, NULL);
 	if (!err && access_type & BPF_WRITE)
 		err = check_helper_mem_access(env, mem_reg, mem_argno, size,
 					      BPF_WRITE, zero_size_allowed, meta, NULL);
+	meta->size_regno = 0;
 	if (err && failure)
 		*failure = BPF_MEM_SIZE_FAIL_MEMORY;
 
diff --git a/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c b/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c
index 08a930946f..d8f243c667 100644
--- a/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c
+++ b/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c
@@ -591,7 +591,7 @@ __naked void test23_x_pkt_ptr_4(void)
 l0_%=:	r0 = 0;						\
 	exit;						\
 "	:
-	: __imm_const(__imm_0, 0xffff - 1),
+	: __imm_const(__imm_0, 7),
 	  __imm_const(__sk_buff_data, offsetof(struct __sk_buff, data)),
 	  __imm_const(__sk_buff_data_end, offsetof(struct __sk_buff, data_end)),
 	  __imm_const(__sk_buff_mark, offsetof(struct __sk_buff, mark))
@@ -1159,16 +1159,16 @@ PKT_TWO_MIN_LENS(pkt_min_len_join, __success, 54, 32, 2)
 PKT_TWO_MIN_LENS(pkt_min_len_join_bad_1, NOT_CHECKED, 54, 31, 2)
 PKT_TWO_MIN_LENS(pkt_min_len_join_bad_2, NOT_CHECKED, 31, 54, 2)
 
-/* The byte is in the packet, but a range that umax gets to is not kept */
+/* A range that umax gets to is not kept. The equations know the end, so read the byte behind it. */
 SEC("tc")
 __description("direct packet access: checked pointer plus unknown that can get to the range")
-__failure __msg("invalid access to packet, off=0 size=1, R2(id={{[0-9]+}},off=0,r=0)")
+__failure __msg("invalid access to packet, off=1 size=1, R2(id={{[0-9]+}},off=1,r=0)")
 __naked void pkt_add_up_to_range_clears_range(void)
 {
 	PKT_54_BYTES("if r4 < 1 goto l0_%=;"
 		     "if r4 > 54 goto l0_%=;"
 		     "r2 += r4;"
-		     "r0 = *(u8*)(r2 - 1);");
+		     "r0 = *(u8*)(r2 + 0);");
 }
 
 /* If r2 kept the id of r6, the check of r2 + 100 would give 107 bytes to r6 */
