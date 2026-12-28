Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496165;
	b=icqltotVdNEyI6K4K0aLbcERJCPweu8FT8COdpN/YIsKwEytbFWA7y9gLPxVEzFzFhQ/
	 opqrlqMQm5wkv0pwFpI0qLawdvJjJTyZZayAF8slGUItt4aABEjXYzEbbsqL6tFCBdv1k
	 xhPeR+/QL4SXvriz+v7UfKfXBU9mr3Ii5/wpeqYZbBHClWuUHZ2y3Y+Jt4evDfbl/7OEC
	 EV/j8zZSGRXQTJWQXyvtkUEzyfKXgU6HuY0H2be8xL29qGTX0VYiqjTFIUZ3F2An5XEsz
	 uygGaJdxmh7o0ayBhVEVe655lT2FBw1X61KBk5mNMA8PernyFeJ+jcSJQtt0FLPIQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
	b=y+69mmP8j1eTB9kNmtXGaAcgE4fvHMRi8JoMahDi7OaSYNP2rdVkw2GZcqiJW3t/wk/i
	 UtbH7k+avpZClzcZXXa082/59XR9zYe7W/V4+nDM7D9i05NtPJR/kQnSSF3ziGHoI5FQA
	 2qVauWLuKOk5H9iaOQh07qRamAGg2b+T5dkTr/tGVEbjnGd4nnkgbJIlrHrVbzWdu2+hM
	 VVr2Gz0wa53VZvxFlvI90Pfl8Yw+Iqi5IzCHVXyMHj1iK+z7g6UHpyDB2UgAdK7m4ar+f
	 rnpKERSDH2JuKXTxsj6aZh8XYOoUbJeF62UBvWo+XTrSfcvp0XZdnVWYrSc9xvpIVsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLRn1Icr;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483AA606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 22:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLRn1Icr
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c521de65d01so772669966b.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 14:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496164; x=1799100964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=GLRn1IcrOW1vGfEOJN/CUPJ07ojKjojd2BGeZ998eiJxailB+qFq5EsnnJc1fpwa3t
         UvoNzzrG38TLaNeyU8V9gr1d7um6PRVK4MGWbhk7e5iBdAJnDIwjRs4Csp9udLa2hqoa
         pr6Yan9dcIO7Ck723aUmyJ8AwQ975gBNSbbJ2xVme5UC2YsLFYDJ1KV7d/XCm5Pr2TVg
         yS8Be2k5RRFcO+LNOTZqerkVgLXjqGa36ogFnLO03WsL9pC0gGr7zKURLYpqbyU6AzNN
         UjWBAVAh436mmA0CxsbcL3Ed3WmjCIPlH05q8tlcxbofIGJtXyq+AgOqFIuecVjNzhqL
         fHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496164; x=1799100964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=Zs+aTJ5ZBNQ58daFXIHZa/6gE0XXZAn+2Okqlj+c54hSX+gx/FX4NO24xzYvpkAoJO
         HpM+Q4TDXFPLyHyic2UjBwBD0saT88rSBcFQC3dunfyJu9f0TNBvV658lhh0eMQYAN6i
         91f7WloUgbr9+vSW8cbX97npqtHQFNnUqljCaIWpItYpFL1vvWppbtDPM6zPkeVRrjI3
         BxY1UqHO2nulL31ICrKKN9rzBh4HLKwbRsG7KJLr+spuLLY9fsHVTCUeeNrRJEPuM/Am
         YRPHa/zJrADRN2Zjsl6VXQtOKmXx3KFJKQEHbSYForypQYGkXpurH7pl47t3cl6srYB0
         jN0A==
X-Gm-Message-State: AB4q+uE7LnOok8JIrMUQulSHVFxhiXS7TyinQdQ7/PSSwO0Kagt5YFj6
	gHqms/kqXcJoktN2JnoXf+BoH5/mW1BRD6U+uJfwoQ+RHhPmaTIuSTNGf7CSjlDVy5o=
X-Gm-Gg: AZFdTZe4+OJY4EUwP2uwvf3NA/cTnsUPj7+qMF2ZGhQ5TIIR9gIwjnwgU+rwMVrIAyK
	fw7Z1tFVzN+MxUGqliotD9sKx5aF054bmQNGvOuFGCfxrLlqTarRe6ZOUKlH61WriImFOr7esr3
	XQoEjvTHYEhHZw7q1SJyNqsfLUczlUvM1khFoznhfeuizI7jqWs8Jp2F+YC0bQnmuuRqQlBJSRt
	THUHaweue7H0nBKsVacDmEtNVrco8wNnVxYTZ8i7/FFk5wzxi2m+7Q5vmk47NRF+zIQNCBwWTMB
	Va8X2el3yNaOhtBVMwnYj48TSNRCrwNyB7njB47agzpXIsjCWWBXFpNv1fNbRpebjmke4ZxUc2C
	pbhyXdX6EbqziTkM5gOZFtNIMM6e3kcvuEPbmzLNcOXlmmITds+vZzAAw1v5zVuEqdyHy80gR/y
	kJTg9ic8YREaVbKObUpMzFC0/r8HrEHDtzIfswcJsVQGnY8Zbo0WZkFb5yHDwbRM9T9dgdN6cMp
	PjU+B4S1uTOIbv5vTC+PN8spli4Oqxk5vO35GftUBo07HNrEIJVT+7AS6p0lBK+vgmbn8lr+WFC
	g9ZorW6hWRbXUYvBOWrVNH2dTWVyDJoijuBIY5Pxo8MV0poqzYnueHwGDDAb3cFtRZT9jfR7uwa
	t8f9xe7JiVY3SEz5ASdXzCGssaF2z3afm2y9mFAoEgvR+CD+iKTlZsYVXd54Bay09xueJbO6yUk
	AKobOBu5QeqMsY85DP/E1DNTnUq26Rz1cXUUKqL+6o
X-Received: by 2002:a17:907:60ce:b0:c55:8ac5:91d with SMTP id a640c23a62f3a-c59ea80397emr1212394666b.15.1798496163504;
        Mon, 28 Dec 2026 14:16:03 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm796130966b.80.2026.12.28.14.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:16:03 -0800 (PST)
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
Subject: [PATCH bpf 2/2] bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32
Date: Tue, 29 Dec 2026 01:15:47 +0300
Message-Id: <20261228221547.711994-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228221547.711994-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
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

