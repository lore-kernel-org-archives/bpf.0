Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678575;
	b=VMUkB38HKLVtUKom0oGMCM/iTJu6CijNYfYagkWRUYkZjTq+4+fTq9W2INQP0nEHwnwF
	 y/f72XeYEyCF6K0hLFIxKVN4B9ye17YkEGaSvzMNdkSPIKuEHFxdrk+5VeGZZ09gH3JPj
	 0dne9PrkeKGmHb5e6ax6yWr22IMsse/+BFamnyKQMZuy3cyf3Adn9u6Mvm4X+Sd0123Wg
	 eqKgDs2PwTD8uf5CWzQBZKawPWTka1Jis0Czj2KyWs1vg0EvUK3cuYHDXjzrUQm0MKyjz
	 44SNhPWB57HEmjjuV82ZWTGMT/OXljaT50lRQPPSLPVs3/ScAuq75uRRf5s5jEakfDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ZmPcSIreTRNpc1x17CY8cQSpIx+bak+yfJEHXgK+TY=;
	b=sJcTpyisIoXJwlA16I3N6lJYr8g7L25Fj+tYhUxbsjVBi4a8tD9m5b2kVuMMf8DscdDw
	 VyTh2FPLy/Sm9Ypi05v3KYQO9WrzZNrd4LNSue7TD+ZVcujmvWoxc/D8xTFK5fEgSrk2P
	 U1jK9LzzJY7iGv5/PNdGt3l2ZMULnmm0+EXvsRkwWuOiPqL3FKrHmHgSy+zm3ajOU+4UG
	 wP2hEBRc92pg928Hjr9ybh25gkCj9ezxjXiRz5WlxsJxSr4uI01DIezooi72+D9sFvh0H
	 p0b9NRvbwt93VGJierB4qFv/XqZqc0iATARpEf9kPY+YyfunV8NHI8HJT4djn75a9rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OV/oxevC";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754BE606A339
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754BE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OV/oxevC
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so149365a91.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 13:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678575; x=1797283375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ZmPcSIreTRNpc1x17CY8cQSpIx+bak+yfJEHXgK+TY=;
        b=OV/oxevCIspJmzQoK9QzfAimIqItkQS6zQqoiZC3aHlCiZXD4Ae68ydcXFAqBC6wj7
         M/GLnZPxxQos9SireTutF0Z/Iag7ogAEQm+iDer1eUVJ1j7ZOmBqipf2Y1UsMHoHg2Ky
         RLflum8DaaJwRuZR/OviZJtcXlCuj5B8ZfVhPw3jRe4JodIJsGjbX1saX90ovWbuur/D
         gZiQI0WGgs+9HNx2oK+Ku1vEsb8KOZ9ndcyVCDH3NwVDfZ77VHLrZNsxuroZD1apjwQp
         88TP96lwJKw+vSRbTEQIXFIO304Z4WpqFAgWHvmF0eW1sG3lTPAvt3JgFOX3Qc/62ynD
         7/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678575; x=1797283375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ZmPcSIreTRNpc1x17CY8cQSpIx+bak+yfJEHXgK+TY=;
        b=07yo9n+nHOfDXruIf3jrJnw0w0dUC2uj3gaR0r6tvsSVLA32M+eA3QAF7siXDXVC5a
         eaQmUwuokBYlM/QMzoJduEUeCMC8kYLdLTFW2pN69n4mshGHyqqR0wTj+NRaVets8hv9
         ZWqn0Ck8c1lf7bmL8nyO7aOsoPXXnE+pbgzu1ad99L33tQ3zNprqgrUd2yDTpHa3uZ4r
         5g7jo9YQ/+a4h8cbtrOdMlPGPOkFhRCHYo51mHJkdDmMeDwhOY6xkMCa2WmkHjz0A3af
         HxEA6gyLHHIbrVFdW8XxJjT8oV4Cif2oIwqt5dZFhfRnue9lEnogcn248f7KZvZLevts
         jtqA==
X-Gm-Message-State: AB4q+uEvdG0H7BFnZeGBccrVUSYFD/PG7baTFOGrI2gElYpeepHWER5G
	nZ4md4kotq3CKsbKY3hk/uA+7pUMBb7ZkItzrRq72mQCpHQFcUHumgKT5Zw+zbGS
X-Gm-Gg: AZFdTZcodl4QbW2+zDjk6OUlnzhFDRuNQddyrBjScIKtalhhfKCamjmb+K1KytjxjqW
	rI1COQIrtTbRmcaL+hBfQHCLX6Xxd9vIQl9GoP5KIzdiyU0iX4zL0lQACchHX5hHzvLa0c5FX24
	LGlRFcKCWtc5bKGtsfyz9wWgp5mgrdQD9I/CBRDlA21wRhRBDfzgz6li8vkHSNQg+CG5lkH8zXj
	Hm6A2qJkQx8xvSWQzSraZLV+l1FgI1/k9LznPK0k/SrgcI1Ju1son7wUw90dTznt92HXxUDwxHg
	WfrnoUf2TnVbXCS9gp6mB6A/UoqBUPJWEXCtUTS66SNat47cVo5dOmPtUvyeMHW508/wNyJxsNA
	LY4ThgqwVq7bSWBbYGocWNc587nBcwdJwEw5GTKm5RXJ01HwNn5U9xIn3zNBNySazGIZ8VeNNpB
	Hq1EjrKz0TIAdmqJP6IdUu+yfsrKFV6TgRNT8P0duOCGVa0MonpvtiaMpYfDbEyHDl9sBSJ2Pu8
	9Wd5Zf8hYiJiNBmTYutirMoJX6lDKsKy5DpwwmqEp9LB3dgzfu3MLKpv68BaHZtZMYBokITshKF
	hbJ5Nu9yl1b6ruFEpmUHBw+4KIPtgANMYF/XFAt8Slyindl4AsWsApDD/uSa0tU0SmxYingdRU6
	MHd3cCp1XLzN394w0bwQfj4GtYpiiBrlHjojKIJF2yQ==
X-Received: by 2002:a17:90b:4d04:b0:3a6:f87a:46d9 with SMTP id 98e67ed59e1d1-3b84bfb9c1dmr422349a91.42.1796678574698;
        Mon, 07 Dec 2026 13:22:54 -0800 (PST)
Received: from EECS-EME049-L01.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm5423195a12.15.2026.12.07.13.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:22:54 -0800 (PST)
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
Subject: [RFC PATCH bpf-next 3/4] bpf: Keep the high 32 bits of a spill whose other half is dead
Date: Mon,  7 Dec 2026 13:22:26 -0800
Message-ID: <20261207212227.1207691-4-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207212227.1207691-1-priya13swarn@gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com>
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

At a checkpoint, when only the half of a slot closer to FP is alive, an
8-byte scalar spill in the slot becomes STACK_MISC, unless it is zero:

  *(u64 *)(r10 - 8) = r6
  goto +0                   ; checkpoint, r10 - 8 is not read ahead
  r7 = *(u32 *)(r10 - 4)    ; R7 is unknown

On little endian, that half holds the high 32 bits of the spill, read
back by the first patch. Keep them, and make the low 32 bits unknown.
The slot's equation is forgotten as well, to be conservative: it was
dropped before, with the spill. The dead half stays STACK_SPILL;
nothing reads it ahead.

Without this, the spill made by the previous patch is lost at the first
checkpoint after the store when the half farther from FP is not read
again.

Selftest whose expectation changes on little endian:
imprecise_scalar_spill_half_dead reads the high 32 bits of 0 and of
100500, which are 0 on both paths: it now succeeds. A copy of it,
imprecise_scalar_spill_half_dead_both_halves, stores 100500 in both
halves, so that the second path is still out of bounds: it now carries
the check that the second path is not pruned.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 include/linux/bpf_verifier.h                  |  1 +
 kernel/bpf/states.c                           | 17 +++++-
 kernel/bpf/verifier.c                         | 10 +++
 .../selftests/bpf/progs/verifier_spill_fill.c | 61 +++++++++++++++++--
 4 files changed, 83 insertions(+), 6 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index afb6fb2ba7e..4c019ac2544 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -3126,6 +3126,7 @@ bool bpf_same_memory_origin(const struct bpf_reg_state *reg_a,
 void bpf_blur_far_offset(struct bpf_verifier_env *env, struct bpf_reg_state *reg);
 void bpf_trim_pkt_range(struct bpf_reg_state *reg, s64 smax);
 void scalar_set_unknown(struct scalar *s);
+void bpf_scalar_forget_low32(struct scalar *s);
 void scalar_set_const(struct scalar *s, u64 imm);
 void scalar_step_scale(struct scalar *dst, s64 amount);
 void scalar_add(struct scalar *dst, const struct scalar *a, const struct scalar *b);
diff --git a/kernel/bpf/states.c b/kernel/bpf/states.c
index 4a2dbe48b26..4968b58bd65 100644
--- a/kernel/bpf/states.c
+++ b/kernel/bpf/states.c
@@ -168,6 +168,7 @@ static bool pkt_range_safe(const struct bpf_reg_state *rold, const struct bpf_re
 }
 
 static void __clean_func_state(struct bpf_verifier_env *env,
+			       struct bpf_verifier_state *vst,
 			       struct bpf_func_state *st,
 			       u16 live_regs, int frame)
 {
@@ -246,6 +247,20 @@ static void __clean_func_state(struct bpf_verifier_env *env,
 					/* keep what is known about the low half */
 					if (bpf_register_is_null(spill))
 						continue;
+					/*
+					 * On little endian the live half holds the high
+					 * 32 bits of an 8-byte spill: keep them. The dead
+					 * half stays STACK_SPILL, nothing reads it ahead.
+					 */
+					if (bpf_spill_size(bpf_stack_slot(st, i)) == BPF_REG_SIZE &&
+					    !IS_ENABLED(CONFIG_CPU_BIG_ENDIAN)) {
+						u64 xreg = bpf_xreg(frame, bpf_spi_to_xreg(i));
+
+						spill->id = 0;
+						bpf_scalar_forget_low32(scalar_of(spill));
+						bpf_equations_forget_xreg(env, vst, xreg);
+						continue;
+					}
 					for (j = 0; j < 4; j++) {
 						u8 *t = &bpf_stack_slot(st, i)->slot_type[j];
 
@@ -270,7 +285,7 @@ int bpf_clean_verifier_state(struct bpf_verifier_env *env, struct bpf_verifier_s
 	if (err)
 		return err;
 	for (i = 0; i <= st->curframe; i++)
-		__clean_func_state(env, st->frame[i], bpf_frame_live_regs(env, st, i), i);
+		__clean_func_state(env, st, st->frame[i], bpf_frame_live_regs(env, st, i), i);
 	bpf_equations_clean(env, st);
 	return bpf_renumber_ids(env, st);
 }
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 369d92590ce..179267754d8 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4071,6 +4071,16 @@ static bool stack_write_high_half32(struct bpf_verifier_env *env,
 	return true;
 }
 
+/* Forget the low 32 bits of @s, keep its high 32 bits */
+void bpf_scalar_forget_low32(struct scalar *s)
+{
+	struct tnum t;
+	u32 min, max;
+
+	scalar_half32(s, true, &t, &min, &max);
+	scalar_from_halves32(s, tnum_subreg(tnum_unknown), 0, U32_MAX, t, min, max);
+}
+
 /* check_stack_{read,write}_fixed_off functions track spill/fill of registers,
  * stack boundary and alignment are checked in check_mem_access()
  */
diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
index 13b2d7468a9..5558b197584 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
@@ -1421,8 +1421,15 @@ __naked void partial_fill_from_cleaned_pointer_spill(void)
 }
 
 SEC("raw_tp")
-__failure
-__msg("access may be outside object bounds")
+/*
+ * r10 - 4 holds the high 32 bits of r6 on little endian: 0 on both paths.
+ * On big endian it holds the low 32 bits.
+ */
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+__success
+#else
+__failure __msg("access may be outside object bounds")
+#endif
 __flag(BPF_F_TEST_STATE_FREQ)
 __naked void imprecise_scalar_spill_half_dead(void)
 {
@@ -1443,9 +1450,10 @@ __naked void imprecise_scalar_spill_half_dead(void)
 	"goto +0;"
 	"*(u64 *)(r10 - 8) = r6;"
 	/*
-	 * Force stack cleanup, only the low half of the spill is alive,
-	 * so the dead high half is degraded to raw stack bytes.
-	 * Buggy verifier converted it to STACK_ZERO w/o proper precision propagation.
+	 * Force stack cleanup, only the half of the slot at r10 - 4 is alive.
+	 * Buggy verifier converted it to STACK_ZERO w/o proper precision propagation;
+	 * imprecise_scalar_spill_half_dead_both_halves below checks that the second
+	 * path is not pruned.
 	 */
 	"goto +0;"
 	"r7 = *(u32 *)(r10 - 4);"
@@ -1460,6 +1468,49 @@ __naked void imprecise_scalar_spill_half_dead(void)
 : __clobber_all);
 }
 
+/* The same, with 100500 in both halves of r6 */
+SEC("raw_tp")
+__failure
+__msg("access may be outside object bounds")
+__flag(BPF_F_TEST_STATE_FREQ)
+__naked void imprecise_scalar_spill_half_dead_both_halves(void)
+{
+	asm volatile (
+	/*
+	 * Fork two paths: the one explored first spills an imprecise zero,
+	 * the one explored second, an imprecise non-zero scalar.
+	 */
+	"call %[bpf_get_prandom_u32];"
+	"if r0 > 42 goto 1f;"
+	"r6 = 0;"
+	"goto 2f;"
+"1:"
+	/* causes out of bounds access on a second path, whatever half is read */
+	"r6 = 100500;"
+	"r1 = r6;"
+	"r1 <<= 32;"
+	"r6 |= r1;"
+"2:"
+	/* Force a checkpoint before the spill. */
+	"goto +0;"
+	"*(u64 *)(r10 - 8) = r6;"
+	/*
+	 * Force stack cleanup, only the half of the slot at r10 - 4 is alive.
+	 * Buggy verifier converted it to STACK_ZERO w/o proper precision propagation.
+	 */
+	"goto +0;"
+	"r7 = *(u32 *)(r10 - 4);"
+	/* Use r7 as an offset into a one-byte buffer. */
+	"r1 = %[single_byte_buf] ll;"
+	"r1 += r7;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"exit;"
+:
+: __imm(bpf_get_prandom_u32),
+	  __imm_addr(single_byte_buf)
+: __clobber_all);
+}
+
 /*
  * The first half-slot of a 64-bit spill holds its low 32 bits on little endian only.
  * The test spills to r10 - 8. The first four bytes of the slot are an offset into one byte.
-- 
2.53.0

