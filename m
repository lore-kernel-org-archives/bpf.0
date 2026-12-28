Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499536;
	b=dW+sjsxXwSJCqSY4WpJZEaCH8un9qM44a5IDh9mODL3SymC+8jw09xN/Dkp+cxshEREl
	 VtqL0pbgQELZZW/i6rYtnVfFfUcl2+X5QZutcjNN7qGpoX6ZIcsVvM0zWR14hQc1qkVL7
	 dQ6xeQNiFBFtLOpmcwwx4IHiC8ll1SrjMe6DPsn9frxT6FMXG/F3ohfxctRMbu2y8UMJc
	 uyY/tmFZIwfQ+wPm3Cm3u8wnl8+M5fodqZbNbT7aP2SWiDCsZ7oGcL1PTj0xdGc+aofHX
	 dKpi6vo/91xfo2y1++mjlmY0MbGFUUQm4MMvbKzwBxV/vo5yvZWSBm3kncly7393U1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
	b=VpnieO072zGv9gfRYEFhmQko5H1IUaeOff02Rg7GAiARhWej54Aa0nMRqJ05ojAZUtsC
	 V0bhIJErnCVTgS7JOvml1vV9EWv5Llh3ZTjLAHPXubM/oIojyh+5LrxpvthaOidLVshuL
	 Xmsr0oWraM1ij5akjihcCFHOh7dCmHT5ANJohhaodGWUwBjRDBYJjUrrMz4iAsV6s4ek6
	 4H7r8hTjOIiGvBUGYeUglMw+1kaB5IyrAAQOZZwb0oHJ7leQYdqV0pA2WPR0e3aCAEZFG
	 bhshEFyd+0X9M9uuWCXzWtaznA5Lzn9FtvkVk9IJS7dZevo1uq9OyC15h+dtgaTksLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtfeaSnA;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543D3606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 23:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 543D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtfeaSnA
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c521de65d01so776420566b.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 15:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499535; x=1799104335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=MtfeaSnAagBFQlwdnpTw6Pgs2z413nindVhhKYy8VbtakoCJgZezUeSM9brfOaCvxA
         IC8CXRuFbA/0j0/3DMEkSHQh3LnSjjIy6Dqfd/CjFhlcogtq5HNPfjRchFt23bMl1C4j
         ZZq5b4HgDoUKfs4Pm3ll0R66Wi1JTZni9bX4zqarOKgba7epXzYE92g/iln21Sjlf6+7
         06cO1haRyikLi27TYlRaIIT33M0b9BkHodGuSgCdGpDjvqR4Vo6UC7gwIrW2lsSvnnvx
         26pfW7OkVvmT4DVkIKWrjYHRosyBnSqzdHG+R/xAipGbhU8YEE0ZdQ7NI3NP1wtJJMXh
         6MfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499535; x=1799104335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=Bx41M8Eoe964bZ43785SUgLo8Rt3qZckTBj9cba6a27oE9H3x7jnNJmg+VzyhMJ/B9
         oNE7c7gwBG/yXsrxRZAYjV0GeIobNkDI3HgOOJjUqXtgopN7WwSJ0ADuMCZplZTezI9k
         l3Z553k2K9R96cWwj5WHkSj48sjlBX9clac1Oo13xHk6giLnTyv2PJWrzwZ4NouFFods
         Aw/myE+ZeABs3p1lKhOwUQiIlbZxcX+Fa/2N7T+ISAHXZx6uph/MwSoLLRl3K6YODDcX
         PJEbjo29UjCWa7zPdB+qm7LA3Jsjph3sCqNlkFIE6SHN2F6iB413kvIOhTQlcDD+OOCA
         oxOQ==
X-Gm-Message-State: AB4q+uGtu8+0uDTTU1AE0gT0Ya9KpF7RewCfa3kYDoUl2qhjmBcbD5xZ
	bbQ4uKYyS7JZfsv306DTloTxEgyC0+/8tZwCRykd/MTND/DWYtihFY0yvHIpotAAF/c=
X-Gm-Gg: AZFdTZcKhq0eIDlKbE9HNHmLES+L1RYaDpVrNrn/xNKzg8cmvYdxUhUsgmk36vq3Y1U
	7T3hQjFkM48id2j45a00y4Pk+34tE29+Mv4mcMre94Gta5U4s1IYIXTeqxYHzst4y6CvXWalx6i
	knbuW86Yxw6lN7Vm9VuU9cHVamAHKxnrXm/kEXnHvms4EXP0Xbb7IuR0DGMuA6wyYRHjE8tTmBH
	RoAnEfCjVGt0JSPsPejgonFHeC7znoMFeg+huUdamUGrJ3BlcrTC3hNZdE/eBnwJhLXrUzOlufY
	4QcF1BCvXXY22Yv2d7rjVsUrpvhYKYV1wVigKN0F6iTIGwZSojkecCbsGuA63ODCLw2BHg5hY4/
	GRYs/xi2sHShQxnxSsRySo+Z18GihUvA6NHjyG84bdkvd7Hd4W30frqoixl0ZTBfrHyogQnVM/4
	mAD8leh9Oi+xH5hDT5eD8funC0p6DfvW9k3SBgIBETQ3ZN50e9zKB2Bj72T/XPzogGCXEWmOpKL
	cFsuCO31tq4tczTppXqalUrH64FfA6mnvueIlc+2VR3EWix+bHcSaTXi5J+kH3TxdMu85et/+zw
	5IZ0AvYSHa+3XrZUfWyxpSDEb0rHDWVRs8bd3ORJ4qZIKX6E/V0HJwy4i7Mqel4D5LOj253EJjh
	pJM3bdoQNtdtKV45VRepFzko/EfLHrRuDlJQjYGtaKqaJ/99KumxUFBU6QF8m+RrUQnrdRwqT1o
	fboCGMY82e0nzK9bvzg8Ro6gzH1vD30uNZPvA5GcvBGfXCtOnBXOVawqTJaSUmRw==
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr1357010966b.18.1798499534655;
        Mon, 28 Dec 2026 15:12:14 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a41ce89bfsm248350366b.75.2026.12.28.15.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:12:13 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2 2/2] bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32
Date: Tue, 29 Dec 2026 02:11:50 +0300
Message-Id: <20261228231150.734223-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228231150.734223-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
 <20261228231150.734223-1-utkuerol71@gmail.com>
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

RFC 9669 masks the count of a shift by register with 0x1F for 32-bit
operations (Section 4.1), and the interpreter implements that.

The powerpc32 JIT emits a bare slw, srw or sraw for these. They take the
count from the low six bits of the register, so when bit 5 of the count
is set the result is zero (or filled with the sign for sraw) instead of
the value shifted by the count masked with 31. For example, with r1 = 32
and w0 = 1, w0 <<= w1 gives 1 in the interpreter and 0 in the JIT.

Mask the count into r0 before the shift. The source register is
preserved, and r0 is already used as a scratch register by the 64-bit
shifts.

The 64-bit shifts by register are not affected: they are built from word
shifts by count, 32 - count and count + 32, for which the 6-bit count
gives the same result as masking the count with 63.

This was found and fixed with the assistance of an AI coding tool
(Claude Code), as a follow-up to the same problem in the powerpc64 JIT.
Tested under qemu-system-ppc (mac99, G4) with pmac32_defconfig, BPF_JIT=y
and BPF_JIT_ALWAYS_ON=n, comparing the JIT with the interpreter for
LSH/RSH/ARSH by register with 13 counts from 0 to 127 on two values. Over
three boots each, 30 of 78 32-bit cases differed before and none after;
none of the 78 64-bit cases differed before or after.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 86adafddc372..b27e418b3b82 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -666,8 +666,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			if (IMM_H(imm))
 				EMIT(PPC_RAW_XORIS(dst_reg, src2_reg, IMM_H(imm)));
 			break;
+		/*
+		 * slw/srw/sraw take a 6-bit count, but the BPF ISA masks the
+		 * count of 32-bit shifts with 31, so mask it first. The 64-bit
+		 * shifts below rely on the 6-bit count and need no masking.
+		 */
 		case BPF_ALU | BPF_LSH | BPF_X: /* (u32) dst <<= (u32) src */
-			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_LSH | BPF_X: /* dst <<= src; */
 			bpf_set_seen_register(ctx, tmp_reg);
@@ -704,7 +710,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			break;
 		case BPF_ALU | BPF_RSH | BPF_X: /* (u32) dst >>= (u32) src */
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_RSH | BPF_X: /* dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
@@ -742,7 +749,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_X: /* (s32) dst >>= src */
-			EMIT(PPC_RAW_SRAW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRAW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_ARSH | BPF_X: /* (s64) dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
-- 
2.34.1

