Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656086;
	b=Y+bpV3S1OvJtyPabSH0ML4lfV3JkMscwbOMAB+SFsXhGUb2pNia49TeeV0ZhITLDuvLn
	 b6D2+73525M53fuwwaeHzZQKriPKu4BlIbS+B5zxDwVGkoPmzdCTjuGuoS2XCgF6+tl5X
	 YwqIH0pag320V3LpewyhJNLpUBxntRQJ5QWee+aN8FK7ZCwhvIkVb3NC+i40NAf2bYFZK
	 JrBxSEj9kgsYyz/dG377jp2UExKqse8ZituBTZ9MtW27T2w+flqPqoqWYn6442TEPdWLx
	 6Br8tkCla8vTxnwwQ+HLOTWN+OR+ipfAKCQ/YI42J1RiWzJVTePOQcWA0KCqcPj9JpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=aZsLCK6ON0v5DFaceRVZZak0wzw5MRgk7L+plqBXjZc=;
	b=186TVSe9lo/mXO03fmKpQ9D9Frp64qLHfGZLMDhOnvcTBzyyhyDIYcYJI9clbancRO3R
	 qE/b/zFT5psNWYWR0K5N4pMvF16Qq0Q8Tu3j4TF0YgwDBxR+cmt+IPc2aiP0KjJoCpRsZ
	 4P3z9RzQDP4G+ARUVwCi8z8YRmBJIWMR6kDPzWpgi/BJzRNAuzLt2KWm/fbwy5EbqMzty
	 UOF/bi1L3KTrY2HFlQXuL9vn8CCIeumv25byVl1bAKXA0OmVFMzgj/Y0W7GLXc66BZvlf
	 7IXWxBBGb18rMsDR1PozFlNFLPHcbRVo0ZCqkob1VZ5Z/rq5q3IKLaB1KxKgAhoDabA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjLw1U+Q;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D0E606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 18:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D0E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjLw1U+Q
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-96409406075so422396585a.3
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 10:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656085; x=1799260885; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aZsLCK6ON0v5DFaceRVZZak0wzw5MRgk7L+plqBXjZc=;
        b=FjLw1U+QBWzzfBHyid6OpJU/MNLXf9UVT4BtUQFS019H2BXp0d3j2ck1iCieaSTFy0
         wRCVgzHxqV/p/xYXk2F4Qn97QEGH1zopQyWw1IlnC9AzIUwkrG0DSDgrXAzbtkqjkSjL
         y3vPtD9Rel5ciyuMAlc4GBdpM2WYj9VnxxOP97Hlr2+lNLfR0KC5LuagY20FKtowrtpX
         5+PKBBir985hqjWQBHmMBr0sGwwEMqFLvfgg2m3LrThU04Zbr4jy1qfCHlXN1qKxvDSZ
         bPzxWumsL0vS2hB0ndyD8HOUhe0QXrqEv0qcsz12MjaVH3wHij+pDCXAFFT0f8SFtW/z
         zRDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656085; x=1799260885;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aZsLCK6ON0v5DFaceRVZZak0wzw5MRgk7L+plqBXjZc=;
        b=J3eRcn/TK2UmJytwHFDjvz0QXsL21zKDo4LTA17p2jhi50imgDjB9bDQRqoZcHGhDa
         FiQimEIL/Ek0szD9FKOf+ygSefdze91djCaL2VmsLFUzocf0/R0RnLhCHgAUNij4HpEs
         hW7pgulhKl5jNB+5SK0gWQzJQPHtAtHNNUo1QHrJISi7OOfd14MWiEDsmdhc7ZybOkTK
         3cJ5MtvdZ2oHpQPPvnu2NDd/3auf2rLsX0g95DyWs/Bzu2fRfbJRqJgP+1yBva6togSV
         5145Lc/A/vdMqM7HeZ7la3ahCVK6H2sYlcXPvJNiT1e71M9EgpmY/OXdYdgSlTQtFMQ1
         kGOQ==
X-Forwarded-Encrypted: i=1; AL+hErGhs7C4ibkfEb3JJyjWUWhQggkeIlwRjvt17I3B1Hny0LPrYhN1luihw4XJgEGwpDXC0cs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUiAdVJOUkzKZt+6EaQa0eVTn3H/KB8CBEQy2m7FQcIMMxrm0b
	zuvlqdONfVMiyNziqKSWQOdYe0wdp80VLfnUDP4ikgak1Qnt8I19PBZZ
X-Gm-Gg: AZFdTZdwWoU73oaxanghXACwwrTspcGdSELN9TIu1heAfEXDz6NH/Vpgo9rkcSvxXcU
	xkM2wjTS7lJjaJ1Mlf2csUGoiFfCYQVESSt6m3J6jOhaZJfiG1ZtnPMV1zCKUYaPRdRo7BvEBI4
	YuryT4QPVjtp7KEYcg5zjO0yYD5JuilqxU93CSAapIPsempDtS0VshBRcSfb70BAwIGGplE9gOH
	Ih203UNG4S+k6mF2Xin3j04MHT3QksIMauFLRW7M2inAEK86Am3Is3zaInvf9N/qIE7SmVLCDGl
	j0aKcWE27Gq6wnM8HNoi7m56tWXJxUd2OcLMj8Zd+o4vtRYbX6cywtQEBE2515WLfV62NxjElto
	c84Ptr3HEdDXl/ZfpzJXgQzuPgt1Zltqutg1YWU9/T4jpYLRIEFlCy3kU2WN1sPoo3jioTCk3uJ
	8E1P9FFsDh8Relc/jIYEZwucEViGqjryCXNY7l2Y4XvsvacGlj6pODSFgxdIBMbRZz1Gnl2bBez
	AU39f1nz6PlGSoBq4rxAZlTB0abuU9jpmzvis1Qbm2OmUJRiJnJNT8rM+UJjDbUVXvm36z/fErQ
	GTTO5O20YCtaNnSLLuxzroADBBoDs05Wl9IJgpPss+s2xb8mUdTvHA==
X-Received: by 2002:a05:620a:4593:b0:93b:fde4:4923 with SMTP id af79cd13be357-9562ba34428mr4845425385a.63.1798656084692;
        Wed, 30 Dec 2026 10:41:24 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350376sm2586214385a.3.2026.12.30.10.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:41:24 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 13:41:05 -0500
Subject: [PATCH bpf-next v3] bpf, mips: Add BPF_MEMSX support to the JITs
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
Message-Id: <20261230-mips_memsx_v3_20260924-v3-v3-1-3da9d6b96fd5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWMWw6CMBBFt0Lm20Yc5OVWjGnaMkhNWkinEhLC3
 m01fp5zHzswBUsMt2KHQKtlO/sE1akAMyn/JGGHxIAlNhfETji7sHTkeJNrJbMue7yKtRJt3fQ
 1diMOQwtpvwQa7fb9voNeRuFpi/D4JfzWLzIxX+euVkxCB+XNlNW/fXaKIwU4jg+Xg7XqqQAAA
 A==
X-Change-ID: 20261228-mips_memsx_v3_20260924-v3-7569528f2dd7
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Johan Almbladh <johan.almbladh@anyfinetworks.com>, 
 Paul Burton <paulburton@kernel.org>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-mips@vger.kernel.org, Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

The MIPS JITs reject BPF_MEMSX loads, preventing programs that use them
from running where JIT compilation is required.

Codex-assisted analysis of public test output identified the missing
MEMSX support.

Add signed byte, half-word and word loads using lb, lh and lw. On
MIPS64 these produce the full result. On MIPS32, propagate the loaded
word's sign into the high word after the required load delay. Keep
signed loads separate from ordinary loads, which can clear the high
word in the load-delay slot.

Under QEMU Malta with CONFIG_BPF_JIT_ALWAYS_ON, ./test_progs -t jit_insns
fails ldst_zero_off and ldst_offsets without this patch, because the
sign-extending loads are not JITed, and passes them with it. That is on
a 64-bit little-endian kernel, and on 32-bit little-endian and
big-endian kernels with [1] applied first: without [1] the 32-bit
kernels hang in other subtests, with or without this patch.

Link: https://lore.kernel.org/bpf/20261228120155.58498-1-pepe.schlehofer@gmail.com/ [1]
Suggested-by: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Tested-by: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Acked-by: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
On 32-bit, supporting MEMSX lets more programs reach the JIT, and with
it the gp bug that Josef Schlehofer's series fixes (link in the commit
message). That series is for bpf and should go in first. This patch
applies with or without it.

Changes in v3:
- Rebase onto bpf-next. No code change from v2.
- Drop the dependency note: the SDIV/SMOD and MOVSX series are in the
  tree.
- Add Johan's Tested-by and Acked-by.
- Drop the Assisted-by trailer.
- test_bpf is gone from the tree, so the test is now the jit_insns
  selftest; see the commit message.

Changes in v2:
- Keep unsigned LDX and signed LDSX as separate complete emitters.
- Drop the helper-only preparatory patch from v1.

v2: https://lore.kernel.org/bpf/20260912180643.1426488-1-main.kalliope@gmail.com/
v1: https://lore.kernel.org/bpf/20260821024640.1601299-1-main.kalliope@gmail.com/
---
 arch/mips/net/bpf_jit_comp32.c | 29 +++++++++++++++++++++++++++++
 arch/mips/net/bpf_jit_comp64.c | 26 ++++++++++++++++++++++++++
 2 files changed, 55 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..de912cf5f76d 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -758,6 +758,29 @@ static void emit_ldx(struct jit_context *ctx,
 	clobber_reg64(ctx, dst);
 }
 
+/* Load operation with sign extension: dst = *(signed size *)(src + off) */
+static void emit_ldsx(struct jit_context *ctx,
+		      const u8 dst[], u8 src, s16 off, u8 size)
+{
+	switch (size) {
+	/* Load a byte */
+	case BPF_B:
+		emit(ctx, lb, lo(dst), off, src);
+		break;
+	/* Load a half word */
+	case BPF_H:
+		emit(ctx, lh, lo(dst), off, src);
+		break;
+	/* Load a word */
+	case BPF_W:
+		emit(ctx, lw, lo(dst), off, src);
+		break;
+	}
+	emit_load_delay(ctx);
+	emit(ctx, sra, hi(dst), lo(dst), 31);
+	clobber_reg64(ctx, dst);
+}
+
 /* Store operation: *(size *)(dst + off) = src */
 static void emit_stx(struct jit_context *ctx,
 		     const u8 dst, const u8 src[], s16 off, u8 size)
@@ -1733,6 +1756,12 @@ int build_insn(const struct bpf_insn *insn, struct jit_context *ctx)
 	case BPF_LDX | BPF_MEM | BPF_DW:
 		emit_ldx(ctx, dst, lo(src), off, BPF_SIZE(code));
 		break;
+	/* LDSX: dst = *(signed size *)(src + off) */
+	case BPF_LDX | BPF_MEMSX | BPF_W:
+	case BPF_LDX | BPF_MEMSX | BPF_H:
+	case BPF_LDX | BPF_MEMSX | BPF_B:
+		emit_ldsx(ctx, dst, lo(src), off, BPF_SIZE(code));
+		break;
 	/* ST: *(size *)(dst + off) = imm */
 	case BPF_ST | BPF_MEM | BPF_W:
 	case BPF_ST | BPF_MEM | BPF_H:
diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index b729e5cd438f..74a465a586a7 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -431,6 +431,26 @@ static void emit_ldx(struct jit_context *ctx, u8 dst, u8 src, s16 off, u8 size)
 	clobber_reg(ctx, dst);
 }
 
+/* Load operation with sign extension: dst = *(signed size *)(src + off) */
+static void emit_ldsx(struct jit_context *ctx, u8 dst, u8 src, s16 off, u8 size)
+{
+	switch (size) {
+	/* Load a byte */
+	case BPF_B:
+		emit(ctx, lb, dst, off, src);
+		break;
+	/* Load a half word */
+	case BPF_H:
+		emit(ctx, lh, dst, off, src);
+		break;
+	/* Load a word */
+	case BPF_W:
+		emit(ctx, lw, dst, off, src);
+		break;
+	}
+	clobber_reg(ctx, dst);
+}
+
 /* Store operation: *(size *)(dst + off) = src */
 static void emit_stx(struct jit_context *ctx, u8 dst, u8 src, s16 off, u8 size)
 {
@@ -907,6 +927,12 @@ int build_insn(const struct bpf_insn *insn, struct jit_context *ctx)
 	case BPF_LDX | BPF_MEM | BPF_DW:
 		emit_ldx(ctx, dst, src, off, BPF_SIZE(code));
 		break;
+	/* LDSX: dst = *(signed size *)(src + off) */
+	case BPF_LDX | BPF_MEMSX | BPF_W:
+	case BPF_LDX | BPF_MEMSX | BPF_H:
+	case BPF_LDX | BPF_MEMSX | BPF_B:
+		emit_ldsx(ctx, dst, src, off, BPF_SIZE(code));
+		break;
 	/* ST: *(size *)(dst + off) = imm */
 	case BPF_ST | BPF_MEM | BPF_W:
 	case BPF_ST | BPF_MEM | BPF_H:

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261228-mips_memsx_v3_20260924-v3-7569528f2dd7

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

