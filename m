Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549171;
	b=Fx3opMqHoN/+NU0l4U6FfPZSrsbKb/C5qkWF5RZ0Fj4IVk2ut8SctjHavNfM7b+4NqEq
	 kPZI2QhFyno5P7YzSnYWoGtAqDD2E6hmvnyiCktavnczgDWuGXvGceLRRHP+Mb+dC5wG4
	 mwmEHMW4mDY8Mx9k83x8TbUCaQDVFJtDHYTdMuabYd9K7OFerg3XiFL02I3XVQ9pkg37B
	 S19nFb2W/WZZuprIzYbHIh4jIIqkAKQSu0aZIGx1vU9NIcew/WwZBIKZSysTi0O2iXcug
	 4Jln63N2JZmEzECu4Rc8gDVTIGTCcEZE/T5VFwwdI1ITIMIBQjVhaVLExHUnBke3+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CjctHkoU024FX2pieOCM5I9jO2Obhv7GvJQq0hswOJ4=;
	b=o+6vwOHj/dFSgfIltFhEOe5aTKeGc1YHcUneq3KyUjgBLwJkGk/wqYdw347L99b2f+Iu
	 9A0tYDAQndYIy2OpgcOJQiXH5e8OtZ4Mt17Ia8PDQC0KqgOTEbu1y2+SYZseHe7Ll4KcE
	 3AbgTnuiDdtrGTWuCg51mSAmzK/VXcegiw7f3ioSQzOIRYbT4IhNONcS4YypY+jJu0yub
	 4mRimP6bOzHDdBxTLrZuyxIn56hu0g5731J6P24XkPfyOty9I3tlmCcPfsNb6dbM7XfRJ
	 +zuJiRFpJTwjL1fSt1IzFdME70Ydo5rC1FYPvE1660jw7SV+/zarygYQ/JbkOCf4x+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvfEHUhQ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4619606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 12:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4619606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvfEHUhQ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so813801066b.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 04:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549169; x=1799153969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CjctHkoU024FX2pieOCM5I9jO2Obhv7GvJQq0hswOJ4=;
        b=JvfEHUhQfP3E2n6+7hhb66J/GMRa0lmdTXZ9I5htmvUtU0L8oGwCaydoUlAggm8yPO
         ae3Z0ugMxn5ifuk8BtvK5sx3CoRKeERaqPpVKgv4+Hc7mnShC7sb1i4ZHBt+1jcgW+qM
         Pu4JtbfaCdHYiHco5U8rU2t2kRBMInX07qEyyMJPV/5LJUY4gPun700Vq2yYuZtNwESz
         8BLd6btKp+ubzMkAS8ZuDo6ng/Igth8Ou1qNiH/8pWBlQfVG7MF+a5SXOSFq4Bokfyxp
         Y3pM75zTuT/Cvw8iESKKGpUC9a504Kvvi7i4rMJqh9MAn60rt9UJAKiU0Dz1jpHj2nA4
         /1MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549169; x=1799153969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CjctHkoU024FX2pieOCM5I9jO2Obhv7GvJQq0hswOJ4=;
        b=xSFUz+RFjOXvZu4tvJEglOv/u6YArTLDqkKuFv+R2ZkrxEDTJcnFwHuJFpVcvdz4Ze
         0ioi+adsY5WmvfW221OfyQ48We+o/aHEo0M6A7cxRIrJOq3LfjxgliNvvZnrMA+zNdCR
         eV/qcTvkytj+GdWsfwxyCGU8x3sGhQD50qxYxWqerpFS03VRa2iXSCmAQw6/yT0zpLgs
         LQqzHS9bxlTUaCd0rGLl1YsLk9dVjaLynl6VClmiblesgVoBxzE8OOk6zY7O+g6GKtQP
         rZyrRlwTaMAH6XN5k97uAKmzBhwQaD5GDhnmvrxmfNsLwJSmxTTDdJihzFBqew68vsuJ
         Ja4g==
X-Gm-Message-State: AB4q+uGQR4pHHJFhXOpNp8UhblRueM4zQQLL4v50Kx/O0GIebr86QtZD
	6rXmNgudm6pd0St0DojhEQJLWjcEJ9aHJCspZ4IA7KZjyuB8OJv9i6SWgHXvvXDLLeg=
X-Gm-Gg: AZFdTZfzH1nVHOOUugcUCWnvpj3Lo+dwNMp1ChKVX6uaNOH4YBZsh++ugNDBFjX++LT
	ngcdMjM3yKfJhBRPQDd9f3s2zKFdGr3erUNyIgOwMgMC4VXUxahKIb8gMnXoYgsTJMhbUoBrmGG
	2OYFHiUXr0z+olVsXlZRdFKo4PmnwFraHzRF8j+Q77fhF0GUMjd4f92c6l7sJcyBhq9InQBG4HJ
	NlERTRRxPwJ03W3Tc+iGyZLVqHllhOOMDYea4CaKuj9UoW2jtlLAH7yqkYRfJ4VxvcoQz0qMr6Y
	b9DAwBeYawZvj9AbD/tt3+3HKGb2bMZ5gGHR0u5lsHipbzk5xke8w2QICpY4n+4cdM+SCAIc7Ii
	xIr97Uwi9SumGA5JN2ImyGisrFojX/hmmKQ03Cqk389+0LFFXwOoi1wJV37LnnDsz9s/JkwLXu8
	yUGIGdozbpnAA9wWa6vnDV3nIz59+WCn+5ncL0FKDzvuBf+Di6Oniw38qLoCJ7pYvZtUDuu0SqR
	Jf9/r6u7x/9GwOp9+mn4H0Cuvem4kpJw13JicomqfJqFZ3fhfKgNS8GT3uSZlVTmY79ft0N7T1j
	84Uhwea1P2GsITjVYbDB3/6aiM0T2cEHArtLyrw5lydk5kQuQY9Xz3egXtPZA9YuQCULFiFw2rt
	/sDRk6N6ptDDWR5y0SfiXEDoN7mgiUyUaFHRxEUlQYjITSV3t0lUdC8fYtPX5sj+m8rOkvSHIGz
	CWtnKZ/FiRM8sU69uXuUXDEC99CcU/KI73rrf3CJ+dK48gXbI4aq9fjYSc4jat3A==
X-Received: by 2002:a17:907:3e84:b0:c51:3b09:f7f8 with SMTP id a640c23a62f3a-c59ea808329mr1321846066b.25.1798549168719;
        Tue, 29 Dec 2026 04:59:28 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3312sm881888466b.42.2026.12.29.04.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:59:28 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org,
	linux@armlinux.org.uk,
	puranjay@kernel.org,
	illusionist.neo@gmail.com,
	ast@kernel.org,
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
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2] bpf, arm32: Mask the shift count for register shifts
Date: Tue, 29 Dec 2026 15:59:22 +0300
Message-Id: <20261229125922.860042-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229120758.854973-1-utkuerol71@gmail.com>
References: <20261229120758.854973-1-utkuerol71@gmail.com>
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

The ARM shift instructions take the count from Rs[7:0], so a count of 32
shifts everything out and a count of 64 shifts by 64, while BPF requires
the count to be masked with 31 for 32-bit and with 63 for 64-bit
operations. The JIT passes the count through unmasked, so the result
differs from the interpreter.

For example, with the classic socket filter

    ldi #1
    ldx #32
    lsh x
    ret a

the interpreter returns 1 and the JIT returns 0. The filter was attached
as uid 65534, so attaching it needs no privileges. ARSH leaks the sign
bit instead: 0x80000000 arsh 32 gives 0x80000000 in the interpreter and
0xffffffff on the JIT.

The upper half of a 32-bit result is already correct, bpf_jit_needs_zext()
is true and the verifier inserts the zero extension, so this is a wrong
value and not an out-of-bounds access.

Mask the count with 31 in the 32-bit path and with 63 in the 64-bit
helpers. The 64-bit helpers build the shift from two 32-bit shifts with
a split at a count of 32, so an unmasked count of 64 or more would take
the wrong branch; masking with 63 keeps the split correct.

The 32-bit register shifts reach emit_alu_r() through
emit_a32_alu_r64(); the 64-bit shifts have their own helpers. The mask
is applied in these callers rather than in emit_alu_r(), which has no
scratch register and would have to clobber the source, possibly a live
BPF register, to mask it there.

The same bug exists on powerpc64 and powerpc32; fixes for both are on the
list:

https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/
https://lore.kernel.org/bpf/20261229001500.742424-1-utkuerol71@gmail.com/

This was found by differential testing of the JIT against the interpreter
after the same problem was found on powerpc32 and powerpc64, and fixed
with the assistance of an AI coding tool (Claude Code). Tested under
qemu-system-arm with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots
each. On a battery of 1152 32-bit ALU programs, 31 differed before and
none after. On 6075 programs with 64-bit shifts by register, 954 differed
before and none after.

Fixes: 39c13c204bb1 ("arm: eBPF JIT compiler")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v2:
 - Drop the redundant ARM_MOV_R in the three 64-bit shift helpers.
   ARM_AND_I() takes a separate source register, so the move is not
   needed. Noted by the CI review.
 - Correct the commit message: emit_alu_r()'s shift cases are reached
   only for 32-bit shifts; the reason to mask in the callers is the lack
   of a scratch register in emit_alu_r(). Noted by the CI review.
 arch/arm/net/bpf_jit_32.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index 16ae9c435c61..c0d81ff2224f 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -829,6 +829,13 @@ static inline void emit_a32_alu_r64(const bool is64, const s8 dst[],
 
 		rs = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 
+		/* Rs[7:0] is the shift count, BPF requires count & 31 */
+		if (BPF_OP(op) == BPF_LSH || BPF_OP(op) == BPF_RSH ||
+		    BPF_OP(op) == BPF_ARSH) {
+			emit(ARM_AND_I(tmp2[0], rs, 0x1f), ctx);
+			rs = tmp2[0];
+		}
+
 		/* ALU operation */
 		emit_alu_r(rd[1], rs, true, false, op, ctx);
 		if (!ctx->prog->aux->verifier_zext)
@@ -984,6 +991,10 @@ static inline void emit_a32_lsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	emit(ARM_AND_I(tmp2[1], rt, 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do LSH operation */
 	emit(ARM_SUB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_RSB_I(tmp2[0], rt, 32), ctx);
@@ -1008,6 +1019,10 @@ static inline void emit_a32_arsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	emit(ARM_AND_I(tmp2[1], rt, 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do the ARSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);
@@ -1033,6 +1048,10 @@ static inline void emit_a32_rsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	emit(ARM_AND_I(tmp2[1], rt, 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do RSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.34.1

