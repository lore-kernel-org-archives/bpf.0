Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974483;
	b=DPlo9DKzSWUueO3+kHkw/YwAsn4WdttThG9nKbRAtFwkC/KjH7/HJZhnD983Pw0Sq+Ml
	 lzu3fwrypFtriGPJsi8hWED5AASd84jK6T+c+LGyYgdIC1XKegMvLhUMQhR+hqs1G0VXN
	 agjRUb7hazdXwxFikpXulE9iEw/WmBsh3Z1dRwqVvC8HPoNy2ous1MnybsH8pimO7pQWa
	 UfE/+eyQ9MPdS0KKg8AiCkXK4TGGIm1y/56jfVuXhQiT/7vqvl7t/hbYYwGdilEhJOzeo
	 TMH+kbDgtriCghEjlVhnzM/1JFmXL2VKjYnvB3QMAP4GHkcNCNmUnupa8trpA2f6rqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IdFSo6JzzG9qQGdtD5ihKLoQ40g+bsnor4ELUYyg40E=;
	b=ykKKs00b9JJ/Z/8uJV2qDkGzZ56eWfdBym946YtAyoymC24N7mkJC9sXz81e3ncX8XpP
	 XeGZbNOYPZZo7NClfLe9lCCnSvX5wX4ReRdQPy46tlHBxceRpV6rvivzwfrIWJ9jZ2wdd
	 c1Zn1t8J/5KgC7jMcmGPTfaXS+coCoNVOVwOr5hGBVAX9skiWc98+A4RmDCa2LcbKC+Ns
	 ldFBKaM/ylwKaiwXmr9dyEQJIxK2zkfo3Ogl50dPRofp9Vis0G0LGSrtH0muOnDrz0rTQ
	 BvjiQc/VHWRfGuKpjyCbuRPyW8+QQbhuHQZyT7AyfyPR34Dapf6L2aiBBMzWnIotORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBY2jjSW;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0DC606A69C
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D0DC606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBY2jjSW
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952643d2dffso140961385a.3
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 13:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974482; x=1798579282; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdFSo6JzzG9qQGdtD5ihKLoQ40g+bsnor4ELUYyg40E=;
        b=mBY2jjSWvMIY3IGnwctRbNivSsOlU4zXQ5kbXO04KSDUsvJSVdFS0QO4mSSyq21Qkc
         lGX8hm2v+eW8dWolfukO5lNlPX0hTZLQDqXxptJLErTdZEhbblQwYesjvl0x+/MgLSmn
         77b+Gbgck/Unnw/tEgTGS9kDxT7A1PRRFvzZmLsFMCp37+N1So3VaaDLtXXfycuFaQEr
         rmbzMTNLEfiqlIu+mkjFGpgpukd5Do5YAjulT6OZCHVcf4ZNZJv1OY6WShWdE6BZOmZ8
         X9reMYyMjPNUCUzHtRi7x2ETJe7L0mE8iYUmkDdxlWUWgchStQi+xF9tQJL3IUm15C97
         ycrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974482; x=1798579282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdFSo6JzzG9qQGdtD5ihKLoQ40g+bsnor4ELUYyg40E=;
        b=tCrJwiqzVm1wY4RRbfpZS67v24FI+JW2eb3CyC0bIJMKUxWlu0DnlxE4F4MzlWUubh
         7CoxZYLSWHQjnig1CQ7qwH4nwQYv7+mqiKM3dvw8xGl1Dy1ZMZD5KOwi+WDEglAu4EzK
         Pwhv5TDS62yxOuK3fkY0qenJ8mhBylI3QJfeki1E8F2y5LnDfkjowsZwFsLDxTxLfRmJ
         pjFw+RGOwOv1agBEjY2rJj25UmRjY9TYrnyllEUeuyRVTr8AXP1/uHgPB7O/pE1Dr62T
         8RszEPoHHZRppwZUtB8PpyuxgsE0AtCcbxLKgX1bTkWiE9/7HFGIoK3rcvSsJSf6fI7V
         c2uQ==
X-Forwarded-Encrypted: i=1; AL+hErG8N0rhtdcX1W6HNIbftCTN3xeQH/pfGxMK87eDHQRdl0E9lia/zNWJfoaH93uOINGpqYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIBoYxstbZ8QqP8vH1VbkEaj+93vH71ov9NperCsYLczDzJnrZ
	GLmwVE7c3RiqNgY484Ya8QhwuVcXlXTYveSO4tiqcI2ZRca9kN60BOXSNUzzHQ==
X-Gm-Gg: AZFdTZeE8B9sWYd1uEHMk2L99Nn3/Al/i+FJh5ijN1lFNY+vkaRSulhLDa2kVbTNG94
	SHDKmTSj4QFxW+pxZErVOfJSBVRYZCgh8x+hinkx7p9AwAsq547pNwuNaGTGXvEpM6DtOPHj5Yz
	4D7U3JEfXfM/Ncl1Wrl9mmHXtx2AvfC9Vkc7sc9bJ6MBrvn3pK0u0vjfUccduvVJxzEiafUHStl
	JtXzFMPmzVCnVJg+WF6YwCTLQdHR/4YDRkLXBj8cXrrLX/Msdn+jQfYWeKiauyuRfrM/qVY1VJO
	sOE4nlEZDMyHFz4ftoKJxXs6Aj4uAM8Fk0yiM8soIY0JHNPOukUi1S7kB5545sgp3nULlNbNuD7
	n5F4UZdjN3zPuJ80gr2fa5kpBi3b7uHW7/gFV8V6RCGzyyt8nRHEcFFcUy4zlXTwNlR5A8X7KfH
	EOlbRwN6/L2W5ti4laB7aj/jAbySwbJDe5cXQ9un14q7LvSiYuQo/tdnGkqZjT6LiUSBLg1sjCW
	plUUHVrfgYdkiMGLNk4FuJqfa5n2c2uQC8ct/qf3j2TLPYC8G3mqVLc5VVpa+BqbCxglLtkm/L3
	g+M3UtcEhWxFcPFwcKKDknkQCHAuUvMw+r6HbyhpTOzxnjJrw8oj+g==
X-Received: by 2002:a05:620a:c41:b0:947:8018:978e with SMTP id af79cd13be357-956292640e6mr566238485a.6.1797974482075;
        Tue, 22 Dec 2026 13:21:22 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm919120785a.27.2026.12.22.13.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:21:21 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Tue, 22 Dec 2026 16:21:03 -0500
Subject: [PATCH RESEND bpf-next 2/2] bpf, parisc: Add support for BPF_MOVSX
 in the parisc32 JIT
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-parisc_bpf_jit_movsx_20261112-v1-2-6ac19397562b@gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
In-Reply-To: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

RFC9669 defines BPF_MOV | BPF_X with an offset of 8, 16 or 32 as a
sign-extending move, dst = (s8,s16,s32)src. The parisc32 JIT handles it
like an ordinary register move, so r0 = (s8)r0 with 0x80 gives 128
instead of -128.

Add emit_movsx_r(). It sign-extends the low 8 or 16 bits of the source
low word with extrw,s, or copies the low word for a 32-bit extension,
and fills the high word with the sign for ALU64. For ALU32,
bpf_put_reg32() zeroes the high word unless the verifier inserts the
zero extension.

Under QEMU on a 32-bit kernel, with test_progs built as a static 32-bit
binary with jit_insns only:

  # ./test_progs -t jit_insns -w 0
  [...]
  #201/33  jit_insns/movsx:OK
  [...]
  Summary: 0/40 PASSED, 0 SKIPPED, 2/12 FAILED

Without this change jit_insns/movsx fails as well. The 12 failures left
fail without this change too.

Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 arch/parisc/net/bpf_jit_comp32.c | 41 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/arch/parisc/net/bpf_jit_comp32.c b/arch/parisc/net/bpf_jit_comp32.c
index eea0a34a3bfe..9cfbff3e58bb 100644
--- a/arch/parisc/net/bpf_jit_comp32.c
+++ b/arch/parisc/net/bpf_jit_comp32.c
@@ -705,6 +705,35 @@ static void emit_alu_r32(const s8 *dst, const s8 *src,
 	bpf_put_reg32(dst, rd, ctx);
 }
 
+/* dst = sign_extend(src, width) */
+static void emit_movsx_r(const s8 *dst, const s8 *src,
+			 struct hppa_jit_context *ctx, u8 width, bool is64)
+{
+	const s8 *tmp1 = regmap[TMP_REG_1];
+	const s8 *tmp2 = regmap[TMP_REG_2];
+	const s8 *rs = bpf_get_reg32(src, tmp2, ctx);
+	const s8 *rd;
+
+	if (is64)
+		rd = bpf_get_reg64_ref(dst, tmp1, false, ctx);
+	else
+		rd = bpf_get_reg32_ref(dst, tmp1, ctx);
+
+	/* Low word: sign-extend the field, or copy it for a 32-bit extension */
+	if (width == 32)
+		emit_hppa_copy(lo(rs), lo(rd), ctx);
+	else
+		emit(hppa_extrws(lo(rs), 31, 32 - width, lo(rd)), ctx);
+
+	if (is64) {
+		/* High word: copies of the sign bit */
+		emit(hppa_extrws(lo(rd), 0, 31, hi(rd)), ctx);
+		bpf_put_reg64(dst, rd, ctx);
+	} else {
+		bpf_put_reg32(dst, rd, ctx);
+	}
+}
+
 static int emit_branch_r64(const s8 *src1, const s8 *src2, s32 paoff,
 			   struct hppa_jit_context *ctx, const u8 op)
 {
@@ -1145,7 +1174,12 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 	switch (code) {
 	/* dst = src */
 	case BPF_ALU64 | BPF_MOV | BPF_X:
-
+		if (off == 8 || off == 16 || off == 32) {
+			/* Sign-extending mov: dst = (s8,s16,s32)src */
+			emit_movsx_r(dst, src, ctx, off, true);
+			break;
+		}
+		fallthrough;
 	case BPF_ALU64 | BPF_ADD | BPF_X:
 	case BPF_ALU64 | BPF_ADD | BPF_K:
 
@@ -1196,6 +1230,11 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 			emit_zext64(dst, ctx);
 			break;
 		}
+		if (off == 8 || off == 16) {
+			/* Sign-extending mov32: dst = (s8,s16)src */
+			emit_movsx_r(dst, src, ctx, off, false);
+			break;
+		}
 		fallthrough;
 	/* dst = dst OP src */
 	case BPF_ALU | BPF_ADD | BPF_X:

-- 
2.53.0

