Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933819;
	b=ZQnxC09wdFYUs1BOU+YGAevf+/VyA419uPs9IscnwAF4JnHnK9S3qjDACE1gW9PbapiU
	 JlnaTEfKZ+g/fiWvB8S5HSzWcl2Oqx6b3+y8gd9cRYoCEnrz0BBU0qFarLroKweykYWf9
	 mNByuYyZ0DJLJcUyKZPzN6LdwHtDnTuhtcFHuLD8ijUW46h718+USB8BOkEYigUhLzsmf
	 SomL/96PwmQIK5jKfCHHmV/TxZ1Q75sw+1FyJgniqqFAN7dnR6nzCgDa8bJSDXv9HB34L
	 0Qa5KEnRropWTltqf9dDqJOI1i5qX4VCuo2calhACCMwqDIpDJCHPkV8kPvz2ckE+fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=DdU/tWz8Wn5liTaOSTVEdi0rmGuM8CTznORW3Aj3ik8=;
	b=Q7ZHrdYaaqwazmgfqJEQOgya34IDB5+mc5L26MYgsjUof+fXSXgWreklwUaxRb++RPND
	 UbgFRExv7q6txptKZR9iNoohWXsYlYUQiPV4YvCho4E1A7QLUolJbUy2DLR/rkfic2ArI
	 Nua/hk0JDNcxkdSO/6n1EWn2l8bPIGwJI9lFlQPxZBvry+M+Dx/k8MpoOkrY42olbcT4k
	 NkNwhlYEZkWalk6jtHS8q9a9DD2e03Vu3kFK5vzwQ7m/1XC19SiK/dj9fEN7y9ErRNL7P
	 UaK8dU24rk0wb1y5isz5xHgqL1x0a5X7T2GvWui/bBM7RzBwL3fvplMPIew0YsZH4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oN+VpfNm;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970AA606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oN+VpfNm
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0394b923aso99563e0c.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933817; x=1797538617; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdU/tWz8Wn5liTaOSTVEdi0rmGuM8CTznORW3Aj3ik8=;
        b=oN+VpfNmkpAe9FH6e8boEj6OYvIlC0xFmu+tJr0ICi/hVnpeZGB8AbO+nO1rGtxT38
         1FyNDMqRF0cSvAS+BKF2ka6N2tVBafIGO0zN3jWrThYpomrDuiG9nXcm+sdPeT3dfYz5
         9Xw2gy9zGCnerzQGkK5k1v4tA/df0CcheUMcXFSAzDpcaRtOajzH1YDYLEW/dYFimSgS
         cq5TlZsCnSZzRWxK5YKVKwlHL+uHaUuT8Iqk66siPvbQjHpJHV1CrASXQ5ehPTp2fjF1
         Edfr3HMH2WvY4jY3V/ZWIOn9jtGyEFVXiOveHLc/vQh8aCMig26Ffrw1XWHDBifW5lYH
         pGFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933817; x=1797538617;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DdU/tWz8Wn5liTaOSTVEdi0rmGuM8CTznORW3Aj3ik8=;
        b=PyC521AxFePb3Nd3dNSCtwtJ8F0tMEreX7gOtditXe9su3vXsjG1+tmPyX3765Tj2c
         udvZLwt6wq8xRSJ9GMRxpzIIETxLAL2G2OIhB1aJxfuSYok+GEYb/MjWcv17sU3Qqtmw
         GDajSYsDZSmnuONClvZ+RYjOs6rDNkNngOqHPiTyji08R+AOeYiKZOuNMuJBKbSdFgiW
         uKtbQIqFi8uiuSctGYRgXs35w7rA+3ObGCTXlffwVOpmrlyvss2M1V84AIaw7Ac0xNK6
         zZtPegUBbF51kt4uJGI5gE9ZW8koY9M4WxnYgw/CoeziXt9mNLv7FQUPOHk7uWEAswBb
         LxRA==
X-Forwarded-Encrypted: i=1; AL+hErHUzUNKD9lUezQBHcP40lvsilWaW5uLxYwyY192mhB3d7vhql15ENsoxRPY9Bi9Jfe+0jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9uhxbbjq5p0187rKnYH+bsMO5dyM/9A2B5LRZc2vqk9KI09kP
	n11iT/tNl2knlhnVgyZmCTHBJss+SWc8wpX0FKm0cHX+cARkccObsApB
X-Gm-Gg: AZFdTZdgyQoE+MFpqs9TpP5DhlfU7iybdBI65D6/egqQwbX5Cc2nxBbVeS9EM8anpuT
	SVOmSepAKb00SOgG4FJpCmXh59av67v4jZ8p56nhCu8aJ2xcYI7WYWO6cz3iTBlyjmauKWKaJA4
	/2VDIHMrRszQms9qYSkilLdIQ8++AZ4OjLMkhou2dXJGg6h/ZjfwKSt6O9frN8pJucjGuHHUhOf
	9KygbJIYU0xxzhBb/ipds8WOVnnRYvbv7lBHESgUUWRDP0hRXlgXk05wb7p2iHPL5uDajDvTSqI
	3vtC6Seb+oXtXjVayesOFvBHDqOtHHU8Hp2YD1uIjKISiP+O1mi4lM/kIKymfPdTWRjoCJpUET6
	yw66elK81fNMxBUA0LOehvdrsYK6S6Itqk9TJdgjzo2pUTginY+LzHwJxxo8r9jpkKK44G7PnOo
	ftEDEs9GlU7NGzcymRwQMztWlHewQNHEMzKqXKyTPNzOX5wBMY9tdm5b/P762SrFyPXjbFTKg1a
	i5BIsEngq1x0zSQVx6OHC41GbKo//uN+GQ2vC4gRyPZECYwa+F4qg7HGpf6STZ4dfkKdgvV8Ror
	0pJrT/A6yNNAsDfaMJErvlh2uDFJxqYbPiRmcGZkn1ixGCj3GijdIMmq+cSb7rrNjbjxQx6+vN0
	igxMtz+nRDh9QSA5aUcUg95IM+dNZnijoKw==
X-Received: by 2002:a05:6122:1799:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f067612440mr540405e0c.18.1796933817416;
        Thu, 10 Dec 2026 12:16:57 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067877af3sm194431e0c.0.2026.12.10.12.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:16:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:16:55 -0800
Message-Id: <DNHBVIV04HWH.1ITLH6Z5GSR89@gmail.com>
Subject: Re: [RFC PATCH bpf-next 1/4] bpf: Fill the high half of an 8-byte
 scalar spill
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Swarn Priya" <priya13swarn@gmail.com>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <john.fastabend@gmail.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
In-Reply-To: <20261207212227.1207691-2-priya13swarn@gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com> <20261207212227.1207691-2-priya13swarn@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 01:22 PM Swarn Priya <priya13swarn@gmail.com> wrote:
> Give such a fill the high 32 bits of the spill. The next patch needs
> this to read back a 4-byte spill into that half.

It's useful without patch 2. clang -O2 emits:

  struct { u32 off, len; } c = { 1, 3 };    r1 = 0x300000001 ll
                                            *(u64 *)(r10 - 8) = r1
  bpf_loop(4, cb, &c, 0);
  cb: buf[c->len] = 0;                      w1 = *(u32 *)(r2 + 4)

Today w1 is unknown and the prog is rejected.
c.off is dead, so it takes patch 3 too.
Pls put this example in the commit log.

> +			} else if (spill_size == BPF_REG_SIZE && size == BPF_REG_SIZE / 2 &&
> +				   (off & (BPF_REG_SIZE - 1)) == BPF_REG_SIZE / 2 &&
> +				   !IS_ENABLED(CONFIG_CPU_BIG_ENDIAN)) {

No need for a special case. Any fill inside a spill is

  dst = spill >> (pos * 8)

and check_mem_access() already truncates dst.

  fill from a non-zero spill           today    series   diff below
  -----------------------------------  -------  -------  ----------
  high u32, little endian              unknown  known    known
  high u32, big endian                 unknown  unknown  known
  u8 or u16 above the low bytes        unknown  unknown  known
  high u32 of a const, low half dead   unknown  known    known
  high u32 of a range, low half dead   unknown  known    unknown

Then no need for scalar_half32(), scalar_from_halves32() and
bpf_scalar_forget_low32().

Pls use it instead of patches 1, 3 and 4

diff --git a/kernel/bpf/states.c b/kernel/bpf/states.c
index 4a2dbe4..942824b 100644
--- a/kernel/bpf/states.c
+++ b/kernel/bpf/states.c
@@ -246,6 +246,9 @@ static void __clean_func_state(struct bpf_verifier_env *env,
 					/* keep what is known about the low half */
 					if (bpf_register_is_null(spill))
 						continue;
+					if (bpf_spill_size(slot) == BPF_REG_SIZE &&
+					    tnum_is_const(spill->var_off))
+						continue;
 					for (j = 0; j < 4; j++) {
 						u8 *t = &bpf_stack_slot(st, i)->slot_type[j];
 
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index e49382e..a3df84d 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4318,6 +4318,14 @@ static void bpf_diag_stack_read_invalid(struct bpf_verifier_env *env, int off, i
 	bpf_diag_memory(env, env->insn_idx, problem, reason, suggestion);
 }
 
+static void scalar_rsh_const(struct scalar *s, u32 bits)
+{
+	struct scalar cnt = {};
+
+	scalar_set_const(&cnt, bits);
+	scalar_alu(s, &cnt, &BPF_ALU64_IMM(BPF_RSH, 0, bits));
+}
+
 /* Read the stack at 'off' and put the results into the register indicated by
  * 'dst_regno'. It handles reg filling if the addressed stack slot is a
  * spilled reg.
@@ -4352,6 +4360,7 @@ static int check_stack_read_fixed_off(struct bpf_verifier_env *env,
 
 	if (bpf_is_spilled_reg(ss)) {
 		u8 spill_size = bpf_spill_size(ss);
+		int pos = off & (BPF_REG_SIZE - 1);
 
 		if (size != BPF_REG_SIZE || spill_size != BPF_REG_SIZE) {
 			if (reg->type != SCALAR_VALUE) {
@@ -4360,31 +4369,32 @@ static int check_stack_read_fixed_off(struct bpf_verifier_env *env,
 				return -EACCES;
 			}
 
-			if (size <= spill_size &&
-			    bpf_stack_narrow_access_ok(off, size, spill_size)) {
+			if (pos + size <= spill_size) {
 				if (dst_regno < 0)
 					return 0;
 
 				/* coerce_scalar_to_size will adjust the boundaries. */
 				state->regs[dst_regno] = *reg;
-				bpf_equations_fill(env, reg_state, spi, size);
+				if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
+					pos = spill_size - size - pos;
+				if (pos)
+					scalar_rsh_const(scalar_of(&state->regs[dst_regno]),
+							 pos * BITS_PER_BYTE);
+				else
+					bpf_equations_fill(env, reg_state, spi, size);
 			} else {
 				/* the low bytes are from the spill */
 				bool fill_exceeds_spill =
 					size > spill_size && !(off % BPF_REG_SIZE) &&
 					!IS_ENABLED(CONFIG_CPU_BIG_ENDIAN);
-				int spill_cnt = 0, zero_cnt = 0;
+				int zero_cnt = 0;
 
 				if (fill_exceeds_spill)
 					bpf_equations_fill(env, reg_state, spi, spill_size);
 
 				for (i = 0; i < size; i++) {
 					type = stype[(slot - i) % BPF_REG_SIZE];
-					if (type == STACK_SPILL) {
-						spill_cnt++;
-						continue;
-					}
-					if (type == STACK_MISC)
+					if (type == STACK_SPILL || type == STACK_MISC)
 						continue;
 					if (type == STACK_ZERO) {
 						zero_cnt++;
@@ -4406,10 +4416,7 @@ static int check_stack_read_fixed_off(struct bpf_verifier_env *env,
 				if (dst_regno < 0)
 					return 0;
 
-				if (spill_cnt == size &&
-				    tnum_is_const(reg->var_off) && reg->var_off.value == 0) {
-					__mark_reg_const_zero(&state->regs[dst_regno]);
-				} else if (zero_cnt == size) {
+				if (zero_cnt == size) {
 					/* similarly to mark_reg_stack_read(), preserve zeroes */
 					__mark_reg_const_zero(&state->regs[dst_regno]);
 				} else {
diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
index 56a316d..a4bf0ed 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
@@ -1432,7 +1432,7 @@ __naked void imprecise_scalar_spill_half_dead(void)
 	"goto 2f;"
 "1:"
 	/* causes out of bounds access on a second path. */
-	"r6 = 100500;"
+	"r6 = 0x1889400018894 ll;" /* 100500 in both halves */
 "2:"
 	/* Force a checkpoint before the spill. */
 	"goto +0;"
@@ -1512,6 +1512,40 @@ __naked void fill_32_bits_spill_16_bits_bad(void)
 }
 #endif
 
+/* @body leaves an offset into two bytes in r7 */
+#define FILL_INSIDE_SPILL(body)						\
+	asm volatile (							\
+	"call %[bpf_ktime_get_ns];"					\
+	body								\
+	"r1 = %[two_byte_buf] ll; r1 += r7; r0 = *(u8 *)(r1 + 0);"	\
+	"r0 = 0; exit;"							\
+	:: __imm(bpf_ktime_get_ns), __imm_addr(two_byte_buf) : __clobber_all)
+
+/* struct { u32 off, len; } c = { 7, 1 }; c.off is dead after the jump */
+SEC("raw_tp")
+__success
+__naked void fill_2nd_u32_of_const(void)
+{
+	FILL_INSIDE_SPILL("r0 = 0x100000007 ll; r0 = le64 r0; *(u64 *)(r10 - 8) = r0;"
+			  "goto +0; r7 = *(u32 *)(r10 - 4); r7 = le32 r7;");
+}
+
+#define THIRD_BYTE "r0 = le64 r0; *(u64 *)(r10 - 8) = r0; r7 = *(u8 *)(r10 - 6);"
+
+SEC("raw_tp")
+__success
+__naked void fill_3rd_byte_of_range(void)
+{
+	FILL_INSIDE_SPILL("r0 &= 0x1ffff;" THIRD_BYTE);
+}
+
+SEC("raw_tp")
+__failure __msg("access may be outside object bounds")
+__naked void fill_3rd_byte_of_range_bad(void)
+{
+	FILL_INSIDE_SPILL("r0 &= 0x2ffff;" THIRD_BYTE);
+}
+
 /* check valid spill/fill, ptr to tp buffer */
 SEC("raw_tracepoint.w")
 __success
