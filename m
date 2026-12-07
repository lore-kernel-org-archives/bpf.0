Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678573;
	b=BKgfRAqqEtJTeQxdAZM9yFHboZiiaR7UjXS/YSLjQpRgyvE0yxfxjFhZ1J8W6+GpoOoB
	 lCvcZLnhtAGaOZ+fvOcBitD/UyEZBQRNvsMdMH/RoYxK1kowPF1xiFG/HaoynDqh7ctj5
	 zFpFjsVxpu6QoZA4JQ8qu+elOFwKzH3cl6IHvjTHl/WgO5AGCo0MRQG2licweGad9pMxz
	 l2PlG8VoGzDwp221kH5I+aV9NScPhZfdvKA5VuYQGI4xNmGqDgXQeZvS14m5Ek6RPK700
	 dJ0KrBtd9I5sdgCvmmDnEL3ZvaxNQmCK7m4skZJq13avOXsq6x+wDZgwhcCGm0VPAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cl7e08TVPACUFPwNOttEE0hH6u301QVHPs0GW/NERLo=;
	b=AfxNALDI2gA+f9FNZ3I8fwbUUP+SEjsd9XV3NxFjVJ0Q+8PurVluA88O6bk/mThFbJAs
	 0nt9xiWt0v9DstYoNzr9p64sQE4CDszR51A+bu4BNeDEzAeOtvvCGp8nh7TWq7L4OvG+E
	 R9wFaLq1Ny1qbe2OWNbcIbRjVxZK0hpItqZ8BQTDbEJ9MLQig1CpkR/y5GdOlNDLTLu9n
	 pB9Z0VXHiGTcec4d7FuF4BZtjA86lpHAVJVUP0XeFbcx97gP2SICufiicBmm8kKNilGGH
	 TVIJyFyXKGlZ7q065e46LDmKZ2sibKqN0AfQfI1OvSZuQMU/VA/v0Z3pCVF4rN2hSbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdYgQ+me;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3338C606A334
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3338C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdYgQ+me
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cde84cb8803so1321255a12.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 13:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678572; x=1797283372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cl7e08TVPACUFPwNOttEE0hH6u301QVHPs0GW/NERLo=;
        b=pdYgQ+me4oPWGEiLpv/A7VUu8NjhLXnpYxZuNEK7mFlL/gc3iMpXK0D1wOGz50xZvo
         rAm+clTKmZ18wYQrHfZVbUH1Kv2v7UT2IxAXJmoToNPTwfeobfQSi/FHe9dUlvr5IdJJ
         CUikmza7jKSVzObodK3n+xT1aQ+6c9Z7NuTS4o0E+KOFCsevQ0vjpTJJvR4arPoelJgf
         zAiq5E0zIdakOReTiSy1F2NK931KQyEi1a2vET5YoMLseyRCo48TObAMQkBsXtKzMmXm
         jjZgdAL00xtWurYniQcUUYR3QTZyptp5lOJw0MC202Wsq5xM2gR+55W0MvROsR9W6bg2
         9ZsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678572; x=1797283372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cl7e08TVPACUFPwNOttEE0hH6u301QVHPs0GW/NERLo=;
        b=V9z6IJoiV476l/smBmVNKa/atZaJ4nlFrtYMJ/LKu5kHwcIshXyXEbhrMeUTceomWQ
         gckrNGOqVoFoLyYVNzMIOap76vu7ACtGbbbELmcScwTraPAs8/mnctkzCaqXc+4MEbJ8
         fmNa3ZRtEoRMtUKCNgRZLMVTLrV9rhz65WEL1XLSN3BJflOFXuEyVu7CV6MjzzOeiZVn
         L0+lmnugEDVa309jgvWNBLPH7zT7FLtW8ydQID2rwcC/s/WpNNwl7iaMz8/P00UsCTqi
         31odKe/sorE8d+sk5VQGMcyGF5E37fS725dXXLyTFnkTmPc1hpqfc/Ff6Wou+fGT6V3k
         s5MQ==
X-Gm-Message-State: APuU4Z9sO7A7PVv9wLTda2J7iUGd+QVILrp8gO6wL7PyN18XQ0EwDPdU
	BEMM4XgIUilNmUDvJMU4eakL0YxtuGeiVfBBts4W4owLN29frY6olPE+LWrqvKxf
X-Gm-Gg: AZFdTZe1aE1XLAgovvAcaCybm5f3v8Unqnr/qdAVyJRJO63pAeSCvOxRVh+ak1HAfHL
	KAf9BU74nuu1i9FiyK0k9DKWOrwv/yT3JbUTGdWVzBL/n3eVYsyCbEe8foRH9PqQYpKhX+8vwmD
	ZjnlzqbpG3G+y6nCc/9sfVL/093JLTI5dCPylYvKjgkaqlnQhT6bPYvV4XhMkeEnSIrzc8ufzS9
	ewwMtHBKC4ortLub+xuuTGRwpsCIzhtpu4JoEtMrECxupVOzRVwVXTqNNsEv5VUaXX7wgW4IZHP
	YkItEuayXzb3ahdFyh8eR9r+pTpZFLgbnjDE3rB0otWX6i8kC3J7BctAplMB2A42Qk2aYBa9ph9
	Y2M0Zt/IrzS7HDyV4ISWj0xBWIZ7+PhZoUCg/bsl5vAKc8ksqzB+ZT0qzIh1RQWD4Qs/vJR1Z3u
	ZF+22zQVbl7sSuqWPOm64LtWB3tC+PTV91dlBPKwTUS5aIWAeSWR1vkNfzug/EwjeE3TAvITYDd
	EgqmrnYZF1K+9qs5FV3XXU7jD0M1WJsngHcGH5jURuJr3+R9zL6Ij7X4XcNMoqZCp2vlfQMrpGo
	wU+3UMmvxii/ugPUiw/zu84DtsVvVJ5mP7IBj+v8KkOXJpnxtckNeX+uR/DRF+n+yIdhEhEB91/
	orXPw3DldZoZ52nUb1DHjMM4/9KS1B9EWMwKpzDYDQ6Q+fqqoWGMWkVMrukPauQs=
X-Received: by 2002:a05:6a20:4325:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-41562a1b961mr13381924637.62.1796678572453;
        Mon, 07 Dec 2026 13:22:52 -0800 (PST)
Received: from EECS-EME049-L01.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm5423195a12.15.2026.12.07.13.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:22:52 -0800 (PST)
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
Subject: [RFC PATCH bpf-next 1/4] bpf: Fill the high half of an 8-byte scalar spill
Date: Mon,  7 Dec 2026 13:22:24 -0800
Message-ID: <20261207212227.1207691-2-priya13swarn@gmail.com>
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

A 4-byte fill of the half of a slot closer to FP, from an 8-byte scalar
spill, gets an unknown scalar (0 only if the whole spill is 0). On
little endian these 4 bytes are the high 32 bits of the spilled value:

  r1 = 0x300000000 ll
  *(u64 *)(r10 - 8) = r1
  r2 = *(u32 *)(r10 - 4)    ; R2 is unknown, though it is 3

Give such a fill the high 32 bits of the spill. The next patch needs
this to read back a 4-byte spill into that half.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 46 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index e49382e654e..28b90c9af60 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3984,6 +3984,36 @@ static void scrub_special_slot(struct bpf_func_state *state, int spi)
 			scrub_spilled_slot(&slot->slot_type[i]);
 }
 
+/* The low (@upper false) or the high (@upper true) 32 bits of @s */
+static void scalar_half32(const struct scalar *s, bool upper, struct tnum *t,
+			  u32 *min, u32 *max)
+{
+	if (upper) {
+		*t = tnum_rshift(s->var_off, 32);
+		*min = cnum64_umin(s->r64) >> 32;
+		*max = cnum64_umax(s->r64) >> 32;
+	} else {
+		*t = tnum_subreg(s->var_off);
+		*min = cnum32_umin(s->r32);
+		*max = cnum32_umax(s->r32);
+	}
+}
+
+/*
+ * A 64-bit number from its low (@lo) and high (@hi) 32 bits. E.g. lo in
+ * [0, 1] and hi = 3 give a number in [0x300000000, 0x300000001].
+ */
+static void scalar_from_halves32(struct scalar *s, struct tnum lo, u32 lo_min,
+				 u32 lo_max, struct tnum hi, u32 hi_min, u32 hi_max)
+{
+	scalar_set_unknown(s);
+	s->var_off = tnum_or(tnum_lshift(tnum_subreg(hi), 32), tnum_subreg(lo));
+	s->r64 = cnum64_from_urange((u64)hi_min << 32 | lo_min,
+				    (u64)hi_max << 32 | lo_max);
+	s->r32 = cnum32_from_urange(lo_min, lo_max);
+	scalar_bounds_sync(s);
+}
+
 /* check_stack_{read,write}_fixed_off functions track spill/fill of registers,
  * stack boundary and alignment are checked in check_mem_access()
  */
@@ -4368,6 +4398,22 @@ static int check_stack_read_fixed_off(struct bpf_verifier_env *env,
 				/* coerce_scalar_to_size will adjust the boundaries. */
 				state->regs[dst_regno] = *reg;
 				bpf_equations_fill(env, reg_state, spi, size);
+			} else if (spill_size == BPF_REG_SIZE && size == BPF_REG_SIZE / 2 &&
+				   (off & (BPF_REG_SIZE - 1)) == BPF_REG_SIZE / 2 &&
+				   !IS_ENABLED(CONFIG_CPU_BIG_ENDIAN)) {
+				/* the half closer to FP: the high 32 bits on little endian */
+				struct bpf_reg_state *dst;
+				struct tnum t;
+				u32 min, max;
+
+				if (dst_regno < 0)
+					return 0;
+				dst = &state->regs[dst_regno];
+				scalar_half32(scalar_of(reg), true, &t, &min, &max);
+				*dst = *reg;
+				dst->id = 0;
+				scalar_from_halves32(scalar_of(dst), t, min, max,
+						     tnum_const(0), 0, 0);
 			} else {
 				/* the low bytes are from the spill */
 				bool fill_exceeds_spill =
-- 
2.53.0

