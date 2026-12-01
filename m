Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143997;
	b=tkbtnaTVT0FUhouUSVr46wTvO+Fp8mvihbqJHi6Og9BFuFzRH7mryeOKaN1QSuCyLDtb
	 aWNiGfiNBbPUyRxwxOmv53YkmjlLUqyUrYfED7ghqZc8T9TjZKkUv/txqWHXguM5Bim4p
	 8zXntb5LNsRBkR07n62eWmzTXWSeem838TfZyl/Q5ccqf1le+7Hz+h7ST77hseg8Q0GuX
	 gyuGgkxj0FSIJcJbELdKu6wtCDeNCCnMvhWFVb7dYCXVujKopxMvFdvCvTimXvOckQ3Bi
	 0Ky7fMi5A64xR3+elH7HYxn0rkHWQYcU1OD3Ckj+0WC/qEOOXBaiMEtXMkopivnnu1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Rts9xMlV/I79tsAmx/LYiDpXcrHBQz49ckYW4v4Vs8=;
	b=xuViUhmnU//siSfbjTjlhcBID4Nti9pikvdK0JeTNx5L2C3RDIEyEU9RxKrXcZCK8Iov
	 IXN0x1gIyylRWKvQ9vkA0fUf5x+QXqMDBhlVfL7oaCqGnIOA5boM68HsHnEdQyf5FetEF
	 wmN+qo4HMmDq8x7w7wGTJbf7ucfx2fgU2iRn4QfRUkYOEZ52WDqdn0PvtEHUBppgl7jGf
	 1ltb2tUJs63QQdwa+/jwXTTFuwAd4wPjV72LrTVfHA8kBEZnEycAZN1mKFRtV1FgFAbDe
	 whmih2Gw0Euxlw3WPqVmgqKrFL7deOFdUYBr6AjTZG4RLkLB/gF9niPZYaAJ+JaZPIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lukasstockner.de;
	spf=pass smtp.mailfrom=lukasstockner.de;
	dkim=pass header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aqWQqCec;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621DD606A322
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 16:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aqWQqCec
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso7741094f8f.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 08:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796143996; x=1796748796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Rts9xMlV/I79tsAmx/LYiDpXcrHBQz49ckYW4v4Vs8=;
        b=aqWQqCecl0SgNRimnf8O0zTa5WZLAFqH7LljtJBxOalNQnxfgsD4O9hhm4jZVwyEvK
         xFbXNoP9q8e6JPYC5yudESJL+7dOYMpnJBEsImcbDj5XtmdOxj7DQedesto+V2VZr1Lh
         tE87alBXvrWx592KkjEYECpTkNyCKu+0+8PWZwB7YEArtCD5wx+W8HPVQb9zqwBGz9Wh
         Q42tg0gN8wecTdmj3XABdqsMY+Xq/5ekwoVIf4dZ52EeBz6670pfphKKzli6FG04cPYu
         JPMlOyAFos6n2Nj22zOrTx2NPOAFWrusPfF8WL0infOqQ/G6P8/q7IXbXKGbLu5OpE46
         qYTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143996; x=1796748796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Rts9xMlV/I79tsAmx/LYiDpXcrHBQz49ckYW4v4Vs8=;
        b=DAc7beb1SoHWKYsToSZV6mdoXKYWG+ZvWoL257CDI/C7wDyoVzs2NGnnV4TcnEBbKb
         qC9tHMRNgpi3E5lNfi9spyIk1Kdapic4IU4YkFIlb3IYSpbUu7bGuKRu1anS1AmigLT0
         5owVCCWbWsKUH4OzxOggzkhxlalRkBWJh84yUVoeixYmVwrA6xYCedvcpElJxvCbX4EG
         HcotzKUfRk8+cO4cislgsYCDk8Nhe3kZ+dZA8uNQsqbFVgsp1xpZO7zCErzeToamdvEl
         HcMokRJr2WY9smlzkvBH3Y22efQ3q7nMK77317tDv69iFRNz0Ap31AVQu+vnsbLVxNqh
         VGvg==
X-Forwarded-Encrypted: i=1; AL+hErHbrMuQj+dmfc0aiuTjr0A+YM2LOb5zTV86opULk1r+Upz+Sd4MmRZssRtUjercTTpzxSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EtENp8PIHjBU6nHbfG2/7TbOGGjqM4luNJ0iG08RMaSo0Kb/4
	oyrzG8q01LX9TqX0rSAsxCE7gC5nDMGKfyYqUa3y3JAPdKju56O8IyPXLqpWmPn8yoc=
X-Gm-Gg: AZFdTZfnNkqRb8mfStbHRNeswPKC+BL+ataMQKX4QlG+PWsqqjJFCl34WsHFSa2Mmv1
	CR4Mr0qK+GgVZLMOq3UISRVz79dU5L1xCyjfnqiLA15gvwiLV7PM0PruE/gwsjkf0MTq3CEFF2i
	6fOLvgOrTqpamDCnFxiMg1fAJbjObnWP80hXnCCfpiELRqdhAUYAOaFthqLt+CBTju9x3k9HRjJ
	09uPt5g+irBoa0sO4TV/jFk1jwBbgyX7bs6Shm8FrcJZoK+FoP+bRiftoHEvjq/S0rCsEA3i69U
	13pEZev0lc85zrkKfbW3nLhtSfvce/KHlESB4g5UqY9pnN77sfEuSz6Ci036WOC83W6hgzzEVpg
	neYV6c5nTvRze8/rNdAq+WylzMnEqZxSw24BwUZuXI4QOBs9YpncfeRVVNTsK7b2Tq/iXmC7s0M
	D6VPQgp2N7JyesXxElGzL2Gas6wmnsR8D8FMNG/vxS33fP5u9TWfzM1AcGiAGdDx7fbAW9a6gqO
	hRO/jW7/rp1LXrHrhLGF05/A7tA0BZvXU5kWt0kXiOOiWyr6cQ4ee1UbEX/2ldm5PID2QGl+YzU
	/uCsC4Aio8nhjOU6qmULSkxI8lQBYIrqUVK+mDacSxYE/kPfLu774r/qr/yfrtI9s3QYR5AlJQ1
	OES8x71GrqPIX/2A9QMFf
X-Received: by 2002:a05:6000:230a:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4bf8359bdc9mr30213743f8f.32.1796143995791;
        Tue, 01 Dec 2026 08:53:15 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:15 -0800 (PST)
From: Lukas Stockner <lukas@lukasstockner.de>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	bpf@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Lukas Stockner <lukas@lukasstockner.de>
Subject: [PATCH v2 1/7] powerpc32/bpf: fix argument passing for subprograms
Date: Tue,  1 Dec 2026 17:53:07 +0100
Message-ID: <20261201165313.413960-2-lukas@lukasstockner.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201165313.413960-1-lukas@lukasstockner.de>
References: <20261201165313.413960-1-lukas@lukasstockner.de>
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

Main programs receive a single 32-bit pointer as the first argument,
so the current prologue converts it to the 64-bit BPF_REG_1 by moving
R3 to R4 and zeroing R3.

However, subprograms are called like helper functions, so there the first
argument already is 64-bit - but the prologue still does its conversion,
so the argument ends up with its halves swapped and the upper one zeroed.
The same problem applies to the return value.

In particular, in the common case where the first argument is a context
pointer, the callee ends up with the upper (zeroed) 32 bits, which then
triggers a kernel panic as soon as it's used.

Therefore, make JIT emit the appropriate 64-bit prologue/epilogue for
subprograms.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..261ac0646b96 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -179,9 +179,11 @@ void bpf_jit_build_prologue(u32 *image, struct codegen_context *ctx)
 	if (ctx->seen & SEEN_TAILCALL)
 		EMIT(PPC_RAW_STW(_R4, _R1, bpf_jit_stack_offsetof(ctx, BPF_PPC_TC)));
 
-	/* First arg comes in as a 32 bits pointer. */
-	EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_1), _R3));
-	EMIT(PPC_RAW_LI(bpf_to_ppc(BPF_REG_1) - 1, 0));
+	/* Programs receive the first arg as a 32 bits pointer, subprograms don't. */
+	if (!ctx->is_subprog) {
+		EMIT(PPC_RAW_MR(bpf_to_ppc(BPF_REG_1), _R3));
+		EMIT(PPC_RAW_LI(bpf_to_ppc(BPF_REG_1) - 1, 0));
+	}
 
 	/*
 	 * We need a stack frame, but we don't necessarily need to
@@ -231,7 +233,13 @@ static void bpf_jit_emit_common_epilogue(u32 *image, struct codegen_context *ctx
 
 void bpf_jit_build_epilogue(u32 *image, u32 *fimage, struct codegen_context *ctx)
 {
-	EMIT(PPC_RAW_MR(_R3, bpf_to_ppc(BPF_REG_0)));
+	/* Programs return a 32-bit value, while subprograms return 64 bit. */
+	if (ctx->is_subprog) {
+		EMIT(PPC_RAW_MR(_R3, bpf_to_ppc(BPF_REG_0) - 1));
+		EMIT(PPC_RAW_MR(_R4, bpf_to_ppc(BPF_REG_0)));
+	} else {
+		EMIT(PPC_RAW_MR(_R3, bpf_to_ppc(BPF_REG_0)));
+	}
 
 	bpf_jit_emit_common_epilogue(image, ctx);
 
-- 
2.56.0

