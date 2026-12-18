Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629390;
	b=XouAORQvU+wyFt5zQejIKdZldu/opiQBKmxwlwVFEAyJS/1HLRp2B+jyqwcr4ESPNWNP
	 pZUHT59C1WO8hmm+IF+K6Tux+CSq3YpJb61guW/ewl8kqpUAzsEGJPLTRv6zz2vVN/rYy
	 bl8RVKxUqjEA+aa25bnxV60ijRii/jk4ChXvlElyj4oG3C1DSntfV1I7Q/5O5ihY6PtXe
	 dH5OVtMPFf3aP+cw6g4F+Ys9QTNvHcvYhrLmhVIxewh9xFYgvhLc2yH0/oCUqjC5uVrWs
	 klQLEDwn2ehNCF4tAl22fxQwp9ebX3WtP4YcXg/ThG/wLdLXLypxQn+ENBYYYMSjIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kBnBFYR6R4WJeJBjRueKnLLGHnN7uMXt8Si6Rgx1Uhg=;
	b=MIq+4fcLs3OV3e+ng2q9M6JvAxWO71476p7sACCRMwkuuAxFSeynVunbfsp5msUPx1qJ
	 i/8wyP9WiiXd6lhC+F6MOSf8j+VYXu1/bHaUJlgrupz5GPNWuhhLcv51Hcw9I/7G4lYyb
	 8Zc+40tcptEEk8/dXhArjB47ErC5MSWyti8wwTP3JuGx+sr4XEcXi0rilWjbiWX5EoIde
	 WrQozK066x+o/jmsFBmxuGQ/fDd9cswOf0tevZPO5C2JbvQTCuWzN/DqQ8SaovxW4tVXw
	 UgErC1eiyThuP1kXI6FTR1lVvfkp8qIdy0vOURpZHBbp6aTMAGkGxiCuALZHSCu7cig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=boirnOxz;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832FE606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=boirnOxz
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f2417f38baso191184b3a.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797629390; x=1798234190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBnBFYR6R4WJeJBjRueKnLLGHnN7uMXt8Si6Rgx1Uhg=;
        b=boirnOxzKUA1LjRYrVGKwHAl/cRSRl6XG/wi5wAfxxmLPTQLVe/XqyrNYv4a/+Tg3q
         BNjs07ljgxDjUQNm83Fs6ZxOUysZ2UOkLS9yPYlb5l21K+PU9rCP/dThAPieViLESEyT
         mEpcKj/fXsbBXVOL8qItiHw3jJaqOEM+YPVdwLb6FYY3FAoKfsHqSpDJUs0nGrRLaN9a
         HHZ3YltVrvDdh3d0s1hKgOmXxd2qA2BspqgGNRzfsB/AoS97U+90QMFsKI7ZYmXgzqDd
         FwgkRTuVxiWZ0fwEAZvBXY/WAzC21Vihlaa1sqy6UHhi+ZvhfQny22gL4oZ3SkhMfrCQ
         vuHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629390; x=1798234190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBnBFYR6R4WJeJBjRueKnLLGHnN7uMXt8Si6Rgx1Uhg=;
        b=VOluYBzqrVzfQr8lRoSZZ5Xf79E5eu1S93Y7jgj4Jhv6vvJvcIBP3qda8K1moL7CMB
         ewJNEo429PH/ELdJAtPVZKSge0COnlUP+ui0UYh9zxRKbfqjOUbOt5pJaIXZWbCHKF1a
         gjSsCNUaSm7A0aY4Yx0LtGYHKDqnNfQvJmQqKMYjTO5DSuOlDXr2xYD6ZQZgUkzWDUqN
         pIV827cK0CUu34GdxP30qbdx/dvlF7VpbDXGgN4JObXSsfKPFtUJS9UBmSEPqLocmWaM
         czXdV603UyoslMtiVtvwKTowbttHMMw6PQgSGMC+T30NEays8I7uwKCinBMSw5s+zpiu
         FxiQ==
X-Forwarded-Encrypted: i=1; AL+hErH54U2fZqJYiZQdpH7eOTh457GKZh5lp+b1VY3RByp7Z8pa9/5jsOpmRHCdTLo9+S80Iq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDHOKrAALcYD44RZaMD4OadYoommk+y0YbEwEaCYjIhbfDw3No
	OxwiGpauGB0zlvm/31QQko1l3cVbrOqIueHh/LU0/djZOrp/fiwe6mwRsN8logrShEk=
X-Gm-Gg: AZFdTZfJlX0if5fhuO5eTsD78IYoJAHbibKk6+x23HUHEGgzxXLlMvBGutR74OnGX6I
	iEhxpoeEHGOMPpVRVbalN8d+EgSVf9mSRb0vQd+l4VddNpSa8CU39zeZvwpx3p/d91QEhKlg6Lw
	4MdMPiwIERaLtOgcM63BSLtWjbjAjFYRuQCk/Oq0oo8fGAsdAxL1hr4Gi/K3BAFNcAMuXd8+dBB
	5QikBnrsLWdw6BxnH7BgKgwDKycX3d1sfGPUYVKHBV21tVAS/rGKoBz+6gb3RbZq6S9qyCk322w
	tLNO71WVwf40SYADgaL3biW0adT9oUV/nU4TwnFiD+Ml45vOIbww4xDwiIU6ANR5LtPTjabjuRF
	A9cJjhgsS1qmErsa8TDkLjQVSVTbJMMe1yqv3xyYKDdlFOJFEWGrz7PgM87QBRZtYasRUhDjAwA
	b3FApl1uQeFDYfUdDn3VuO5dSTliOpXcejd8sSIBi+zD8+7RDqqESmWXGDNVij2FNAaeiEi5tov
	CFEtzDBlzeTvYKqawJNNyLq8SCBTwIfpJokxSchXD30QSvdg35e56MhJjoPWt3ukc/O5Ywn0SVy
	pU+t7OWqsIFdKogPTmO08m4XW1sc+mVySHM9f8F3+In5zf6fcZOIlpGQKADQWt1NabTlur7S6jt
	EMVJy29+nmS9tS0nkfg48uEI2aNOdAQefxlHox8xtcSsIrjc971LNQZsQLrKi73SsMFPX5L+Q5C
	T5dOCCYxt53NAfuPsUWUQG1rQK/0hDLNGHHqnnv1zKU4kAiK3tMljTAkZXeYA64isa/Qd603bvO
	+EZwstEnbuy7TQsFmw6+445knyYyDeZpSsXSMvKdIWNzsZ3Q9fpriG1PuWJM1bRUJv05A==
X-Received: by 2002:a05:6a00:4c8c:b0:8e0:6731:e683 with SMTP id d2e1a72fcca58-8f22c5d4e7emr3257063b3a.45.1797629389734;
        Fri, 18 Dec 2026 13:29:49 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a6a27acsm12003772b3a.54.2026.12.18.13.29.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:29:49 -0800 (PST)
From: langston@galois.com
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Langston Barrett <langston@galois.com>,
	bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>,
	linux-parisc@vger.kernel.org,
	Langston Barrett <langston.barrett@gmail.com>
Subject: [PATCH bpf-next v7 2/2] bpf, parisc: Size the JIT frame from the program's stack depth
Date: Fri, 18 Dec 2026 21:29:25 +0000
Message-ID: <20261218212936.2353958-3-langston@galois.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218212936.2353958-1-langston@galois.com>
References: <20261218212936.2353958-1-langston@galois.com>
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

From: Langston Barrett <langston@galois.com>

The parisc JITs give a program that makes a tail call a BPF stack of
exactly MAX_BPF_STACK, ignoring aux->stack_depth. The prologue means
to do this for tail calls, but it tests REG_ALL_SEEN, which the 64-bit
JIT also sets for any BPF_CALL, e.g. to a helper, so any program with a
call gets the same stack. But a program can need more: may_goto adds 8
bytes and an inlined bpf_loop() 24 to the verifier's stack depth, and a
tail call target runs in its caller's frame, for which the core now
reserves MAX_BPF_STACK + 32.

In the 64-bit JIT the BPF stack begins at the bottom of the frame, so
those bytes are written below it, into the frame marker of the JIT's
caller. The 32-bit JIT rounds its frame up to a multiple of 64 bytes,
which leaves 56 unused bytes below the BPF stack, so it doesn't write
outside its frame, but only by luck of the rounding.

Use aux->stack_depth for all programs. This depends on the previous
commit ("bpf: Size the tail call frame when selecting the runtime"):
without it, a tail caller's stack_depth is only its own depth, and its
frame would shrink.

Fix written by Claude Opus 5.5.

Fixes: c95e269773b3 ("parisc: Add 64-bit eBPF JIT compiler")
Signed-off-by: Langston Barrett <langston.barrett@gmail.com>
---
 arch/parisc/net/bpf_jit.h        | 1 -
 arch/parisc/net/bpf_jit_comp32.c | 9 +++------
 arch/parisc/net/bpf_jit_comp64.c | 9 +++------
 3 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/arch/parisc/net/bpf_jit.h b/arch/parisc/net/bpf_jit.h
index 074115c93c..8d1f8116b5 100644
--- a/arch/parisc/net/bpf_jit.h
+++ b/arch/parisc/net/bpf_jit.h
@@ -78,7 +78,6 @@ struct hppa_jit_context {
 #define REG_SET_SEEN_ALL(ctx)	{ if (ctx->reg_seen_collect) ctx->reg_seen = -1; }
 #define REG_FORCE_SEEN(ctx, nr)	{ ctx->reg_seen |= BIT(nr); }
 #define REG_WAS_SEEN(ctx, nr)	(ctx->reg_seen & BIT(nr))
-#define REG_ALL_SEEN(ctx)	(ctx->reg_seen == -1)
 
 #define HPPA_INSN_SIZE		4	/* bytes per HPPA asm instruction */
 #define REG_SIZE		REG_SZ	/* bytes per native "long" word */
diff --git a/arch/parisc/net/bpf_jit_comp32.c b/arch/parisc/net/bpf_jit_comp32.c
index eea0a34a3b..6ca630886d 100644
--- a/arch/parisc/net/bpf_jit_comp32.c
+++ b/arch/parisc/net/bpf_jit_comp32.c
@@ -1483,13 +1483,10 @@ void bpf_jit_build_prologue(struct hppa_jit_context *ctx)
 	int bpf_stack_adjust;
 
 	/*
-	 * stack on hppa grows up, so if tail calls are used we need to
-	 * allocate the maximum stack size
+	 * A tail call target runs in this frame. The core sizes stack_depth
+	 * to fit it when the program makes tail calls.
 	 */
-	if (REG_ALL_SEEN(ctx))
-		bpf_stack_adjust = MAX_BPF_STACK;
-	else
-		bpf_stack_adjust = ctx->prog->aux->stack_depth;
+	bpf_stack_adjust = ctx->prog->aux->stack_depth;
 	bpf_stack_adjust = round_up(bpf_stack_adjust, STACK_ALIGN);
 
 	/* make space for callee-saved registers. */
diff --git a/arch/parisc/net/bpf_jit_comp64.c b/arch/parisc/net/bpf_jit_comp64.c
index c326fa737e..aab051df93 100644
--- a/arch/parisc/net/bpf_jit_comp64.c
+++ b/arch/parisc/net/bpf_jit_comp64.c
@@ -1121,13 +1121,10 @@ void bpf_jit_build_prologue(struct hppa_jit_context *ctx)
 	s8 reg;
 
 	/*
-	 * stack on hppa grows up, so if tail calls are used we need to
-	 * allocate the maximum stack size
+	 * A tail call target runs in this frame. The core sizes stack_depth
+	 * to fit it when the program makes tail calls.
 	 */
-	if (REG_ALL_SEEN(ctx))
-		bpf_stack_adjust = MAX_BPF_STACK;
-	else
-		bpf_stack_adjust = ctx->prog->aux->stack_depth;
+	bpf_stack_adjust = ctx->prog->aux->stack_depth;
 	bpf_stack_adjust = round_up(bpf_stack_adjust, STACK_ALIGN);
 
 	stack_adjust = FRAME_SIZE + bpf_stack_adjust;
-- 
2.43.0

