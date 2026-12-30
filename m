Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603521;
	b=gu2I+popd0WcybKq8PSNTq0eF5rvC0hv3BGgefcXW5R9fGJD+d3iFezUO8Yo/hF9jvh6
	 8NFn67oHK0VZ8WuCznna15zRxeiqHneERob6nR3/2ulTXL53LraaiYPJzOB3EpCFCPEB+
	 P+zmyW7rKrc8sYBAhBFhtjdsEcLEOJPMoH11AAacoritI3TceCri/DC+pHvwnGFsfaG/A
	 P/Vso+eYtI+OLPpT83T33IbGfc54U8bLW7kPebb4wOeIUBAHYx5tSlvM9Zbmy/tQoTLR+
	 wB3yIAAAyrU7+O1m2KJgF0fDQKxGVc+FYlQfeMRik8Fr6nMhYlz1ydz3R6sky3GqSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RfYoGZCHBoBJfqnZNPf4Eos+0WzRlfCMZ+vCiVET3e8=;
	b=13DXIY445IxYh+Ekz8P8tCyxHn14si3ja/WiZ4XrtPcHhFypRHK9dTiHWAI47T9Yljms
	 pqHKo9P+PFJsnFA6vC2VzFCcDHEEuofmRlHDsAFTR1k90ivZEfxg1B2klwmw3JVzJPWmQ
	 6vNvR9di9gx15MiYze31c3v9Dl4HSeo1PHBz8/HvNt+QUVASn2LalFd3umTEo4AEKysfS
	 H5EGJDvi6mXl/SOH3LsdHhaMJjRxPU+X12eB76qAPSb2KL212r0WKZsCknmH3kSlc7M5Q
	 rBPv+59EXQk9zltCyaeMpGV9U2nD6Z2g7/gjOi+OD+WxOgV40djVg74VLQYLdYSkY+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/8yB7g4";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5153E606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 04:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5153E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/8yB7g4
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so10710518eec.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 20:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603519; x=1799208319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfYoGZCHBoBJfqnZNPf4Eos+0WzRlfCMZ+vCiVET3e8=;
        b=Z/8yB7g4MEPifORprZPYKjzhz9EnVvc+SCFQHHPv8uLIChHfF6YK6zNbxAcd715lHy
         2pjnowyObCNfJOi37Qgge8ViOiYS7RMsagkwQhyrCsGZJwtLS3RU+sI4COq93kxSWiNG
         FzGHPDcErK1aPzF2H/gwBDwLTxzXAuervZzaj3qUYNt73UoLnmIVaEINLk23g9oj83zb
         eRwc3ZcV90VZ9IIjzbELWNtVTKwfQ22LmqNK0k/iBL6nyhaTR938rni3AWP1ptqbIzXb
         U66PMrMdI7qYoDifv8ncnkxeTwGCCjK/EQk2YBmV4lv2Ike27cHa9JyQgpTO2Wg1L5EZ
         9bFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603519; x=1799208319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RfYoGZCHBoBJfqnZNPf4Eos+0WzRlfCMZ+vCiVET3e8=;
        b=eO4xVCiICLrJsCgL9zVPRzQmjaCR+Y2gZUDnaxY1LVhvgoU+60XEMBLjKojr3uvHUy
         67O1yx8c/wqq/IPvdXYz80fA2101GARkJoxeHPI4sSzaA4m1Rc4SDLPPumYHrwDUMgRR
         mYedkxyamV+PhUZXjoW85S10PfwHJs/vrEHW/itaKnuStCOuOYulsdbPIarZH4dlbRWM
         3111+0r7aHZny6XRG7sHNCZKoY1sbHRhAj2MqJBmKbJxYScAi5zQDgHZ1V4Lp+cwKopn
         0yoZQWpm+Bxsdre6pgIJGrloEMRwfjrqZbVN62gE7KLxPR5rcQVxu0BLFPRITdLOvTpR
         fBAA==
X-Gm-Message-State: AB4q+uHOq/upeiLKZVpTRz7ZNNzN64csvgDsI+/HhxIGLAH/zD9FpUNZ
	5aMoSRRu0kBdXzY+dbC5m19kcqR4Wcq/G52LTc7TwwfGBqGXhgXSmAW58XoeiFkoaOc=
X-Gm-Gg: AZFdTZfCx4rz56jk2AzRtW5Ay4yshBoCDBAqkLaMnApxr+XonH7vGSj8dpQDg17AAlW
	6dVV1kcNHZYt5kiX125Or1aqU0xVhF5V/pAZwTTS+2wdY0CaDUtR3E4QSySAvT+/yCiBUHcwFyF
	/zjdYl7GZzwDyKhPnfIQTiuAgLGP6thZwn/lw7fCEvAz8Gtdl4miBgpyUWBitI/Vckdj4ZI2WFj
	1jxzE3SspKDKgVyAT+bhqWm9c2mTPXO1HJV2oDadPT/ZnwcNmGUXYrJCvz3mZGdEgykiND6Pj8N
	OrDGIRuf+QcvGMAn/VemKMOuKZBquLx+3T9DJN2hH46K/z74LPwAPieV63JNwIDqJI3QvOl9TuM
	mTVYBCQYYqJCJvr7dYKoFcAXK2Qmp/e68tfVgahOsOatrYhbdXrthyy3wAL9BGgx6qdgfxYzYQN
	Z1i34EhwQhdnMRjs99vJb7r2NyXID+sM+ylUfZQnVIAe0IYm8xC3JpW9mommx5LLoA6HTQAZukI
	8kiorBCfd+GrffFX3ruyoJ8a5y+b+F+a4RFKty7eOMiExrV8GsogOqQ0z5AXAGkBxipM0V1Mb6K
	kpCvGFZsTFewju+fmjie5PXyQtSeqS4SlEkE3VB3mDfNedud4sKjjodbAws79tWUKip+wOyAv0Z
	ZblAcv/4/tUzEEA12P52jDg+t9FH8vA==
X-Received: by 2002:a05:7300:fd09:b0:38d:185e:880 with SMTP id 5a478bee46e88-38d185e0cdemr26688764eec.25.1798603519344;
        Tue, 29 Dec 2026 20:05:19 -0800 (PST)
Received: from localhost.localdomain (177.137.5.47.net11.com.br. [177.137.5.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm55421170eec.2.2026.12.29.20.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:05:19 -0800 (PST)
From: Augusto Cesar Perin <augustocesarperin@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	john.fastabend@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	priya13swarn@gmail.com,
	Augusto Cesar Perin <augustocesarperin@gmail.com>
Subject: [PATCH bpf 1/2] bpf: Use smax for the largest offset of a memory access
Date: Wed, 30 Dec 2026 01:04:58 -0300
Message-ID: <20261230040459.1171-2-augustocesarperin@gmail.com>
X-Mailer: git-send-email 2.48.1.windows.1
In-Reply-To: <20261230040459.1171-1-augustocesarperin@gmail.com>
References: <20261230040459.1171-1-augustocesarperin@gmail.com>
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

Since commit 022ac0750883 ("bpf: use reg->var_off instead of reg->off for
pointers") the bounds of a pointer include the constants that were added
to it. The offset in the register can be negative while the offset of the
insn brings the access back into the object:

  r7 += -8                ; R7=map_value(ks=4,vs=800,imm=-8)
  *(u64 *)(r7 +8) = r3
  R7 unbounded memory access, make sure to bounds check any such access

The write is at offset 0. check_mem_region_access() rejects it, because
umax of -8 is above BPF_MAX_VAR_OFF. Before that commit it was accepted.

clang emits such code for a loop over an array. Built from the source
before [1], 21 of the 77 programs of Elastic's quark don't load on 7.3,
the ones for fork and exec among them. [1] masks the index to avoid this.

Use smax. smin + off was checked before and is not negative, so smax + off
is the largest offset. When smin is not negative, smax and umax are equal.
check_stack_access_within_bounds() and bpf_trim_pkt_range() use smax as
well.

The code that runs after check_mem_region_access() computes the end of the
access again, so it has to change too. With umax

- check_map_access() doesn't see a bpf_spin_lock that a variable offset
  can reach, and the program can overwrite it.
- max_ctx_offset is too small, and a syscall program can read after the
  end of its context.

max_pkt_offset and check_func_ptr_read() have the same problem.

An index that can be negative is accepted now too, e.g. -8..7 with an insn
offset of 8. The verifier already accepts this access when the 8 is added
to the register instead. Documentation/bpf/verifier.rst says that with
CAP_PERFMON only an access has to be in bounds, not the pointer.

Fixes: 022ac0750883 ("bpf: use reg->var_off instead of reg->off for pointers")
Reported-by: Swarn Priya <priya13swarn@gmail.com>
Closes: https://lore.kernel.org/bpf/20261225214850.419544-1-priya13swarn@gmail.com/
Link: https://github.com/elastic/quark/pull/360 [1]
Signed-off-by: Augusto Cesar Perin <augustocesarperin@gmail.com>
---
 kernel/bpf/verifier.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab4..93eba303839a 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4887,26 +4887,26 @@ static int check_mem_region_access(struct bpf_verifier_env *env, struct bpf_reg_
 
 	/* If we haven't set a max value then we need to bail since we can't be
 	 * sure we won't do bad things.
-	 * If reg_umax(reg) + off could overflow, treat that as unbounded too.
+	 * If reg_smax(reg) + off could overflow, treat that as unbounded too.
 	 */
-	if (reg_umax(reg) >= BPF_MAX_VAR_OFF) {
+	if (reg_smax(reg) >= BPF_MAX_VAR_OFF) {
 		verbose(env, "%s unbounded memory access, make sure to bounds check any such access\n",
 			reg_arg_name(env, argno));
 		err = -EACCES;
 		if (bpf_diag_enabled(env))
 			proof = bpf_diag_fmt(
-				env, "the maximal bound for a memory access is %llu and exceeds maximum allowed offset of %u",
-				reg_umax(reg), BPF_MAX_VAR_OFF);
+				env, "the maximal bound for a memory access is %lld and exceeds maximum allowed offset of %u",
+				reg_smax(reg), BPF_MAX_VAR_OFF);
 		goto report_error;
 	}
 
-	err = __check_mem_access(env, reg, argno, reg_umax(reg) + off, size,
+	err = __check_mem_access(env, reg, argno, reg_smax(reg) + off, size,
 				 mem_size, zero_size_allowed);
 	if (err) {
 		verbose(env, "%s max value is outside of the allowed memory range\n",
 			reg_arg_name(env, argno));
 		if (bpf_diag_enabled(env)) {
-			max_start = (s64)reg_umax(reg) + off;
+			max_start = reg_smax(reg) + off;
 			max_end = max_start + size;
 			proof = bpf_diag_fmt(
 				env, "the maximal bound for a memory access is %lld: start %lld + access_size %d, beyond object_size %u",
@@ -5253,7 +5253,7 @@ static int check_map_access(struct bpf_verifier_env *env, struct bpf_reg_state *
 	rec = map->record;
 	/* If any part of a field can be touched by load/store, reject this program. */
 	for (i = btf_record_first_field(rec, reg_smin(reg) + off);
-	     i < rec->cnt && rec->fields[i].offset < reg_umax(reg) + off + size; i++) {
+	     i < rec->cnt && rec->fields[i].offset < reg_smax(reg) + off + size; i++) {
 		struct btf_field *field = &rec->fields[i];
 		u32 p = field->offset;
 
@@ -5351,14 +5351,14 @@ static int check_packet_access(struct bpf_verifier_env *env, struct bpf_reg_stat
 		return err;
 
 	/* __check_mem_access has made sure "off + size - 1" is within u16.
-	 * reg_umax(reg) can't be bigger than MAX_PACKET_OFF which is 0xffff,
+	 * reg_smax(reg) can't be bigger than MAX_PACKET_OFF which is 0xffff,
 	 * otherwise find_good_pkt_pointers would have refused to set range info
 	 * that __check_mem_access would have rejected this pkt access.
-	 * Therefore, "off + reg_umax(reg) + size - 1" won't overflow u32.
+	 * Therefore, "off + reg_smax(reg) + size - 1" won't overflow u32.
 	 */
 	env->prog->aux->max_pkt_offset =
 		max_t(u32, env->prog->aux->max_pkt_offset,
-		      off + reg_umax(reg) + size - 1);
+		      off + reg_smax(reg) + size - 1);
 
 	return 0;
 }
@@ -5450,7 +5450,7 @@ static int check_ctx_access(struct bpf_verifier_env *env, int insn_idx, struct b
 		err = __check_ptr_off_reg(env, reg, argno, fixed_off_ok);
 	if (err)
 		return err;
-	off += reg_umax(reg);
+	off += reg_smax(reg);
 
 	err = __check_ctx_access(env, insn_idx, off, access_size, t, info);
 	if (err)
@@ -7687,7 +7687,7 @@ static u32 count_read_offsets(struct tnum offs, u64 min_off, u64 max_off, u32 li
 static int check_func_ptr_read(struct bpf_verifier_env *env, struct bpf_reg_state *reg, int off,
 			       int size, int value_regno)
 {
-	u64 min_off = reg_umin(reg) + off, max_off = reg_umax(reg) + off;
+	u64 min_off = reg_smin(reg) + off, max_off = reg_smax(reg) + off;
 	struct tnum offs = tnum_add(reg->var_off, tnum_const(off));
 	struct bpf_reg_state *regs = cur_regs(env);
 	struct bpf_map *map = reg->map_ptr;
-- 
2.98.0

