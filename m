Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503373;
	b=jBo/55whw9UK2b37sh/pftVDmKdrl4pdtqr8DI/vIw+fZOXKLMVtv4rwLzqpuQ2MNa/F
	 d5LDWVgz1HOYengQeQY+Z9/0OBLcDA3t8B6FxBCvgMpv9skU11SSPpCaJfDZTCtmnzbIt
	 5Bx1w25UvY8lG5zGR68GE+gr9Q9JD5IvAS5YAix8VCxxyjcx70sin19yE+/3A5ndP3aAM
	 BkxRxBY19XtobOZetkF/YKE0B1J8a2TlNrnXDUX0VbVXadx/4GHVzCOwYyGs7QnIgww5w
	 TVFxm9Xvx3IwARZq9qpVKRnMSUbwjqtkBqWE2MnyuhiAl9qa6kN0LtYHrCnnBqqr9Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SMp6VV1uNKG5xjl9UOnn4LpsNf6qK1CuFju8KeNB7kE=;
	b=N9AS2NyO+e2B88VVdoebsmfS9sPjWMrzDhZt6zu+SaORrL168q64KTKgmKDVVL8VZ6ug
	 4p3YUO4K/ZZ0nuhSCYnR8XJS31mzwDFbFyVR8wJZgZcjv4eVAHAL4bzxZHwbkp3xOsOCy
	 GahVTy41A8RLR1qV3ZN6rIT+i0B2HT/TrO7KnVSu4DK1xUADl6PRp5brms/fX3J3cbA1d
	 IxHNoBQc3LxRuAlrpnLnnLXPfx3ep/TOpUXHDy6kHl1mrY/pNGS/qVKbN2SL0I43JkPzi
	 tvbj2HZhccM0olXVHEkdyqth/cOYYbrgoip1I8m2u0T99VSvCl+w/hu+hjbRHv38+hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQN9wgU4;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4DD606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 00:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQN9wgU4
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so6539005a12.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 16:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503372; x=1799108172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMp6VV1uNKG5xjl9UOnn4LpsNf6qK1CuFju8KeNB7kE=;
        b=wQN9wgU4wkV5tMEyEcS1jsefQjo9kctKCJ+SF9qq628CTD3cIHK6olSnoIYsAgGEC3
         Y3IrFJLlkA4ONmKJy3ijsNY5q8XxcFm4iPBfp0Zb+7Lurvx1tPVaC+eZG8tom9o8DcMc
         Rmh8csT9t9QtQV1IAA8JlSK+U5fcybNcvqIj/i51qbDOFd9JvBD2FRf3KlrKJ61tkf81
         BOjpkEmyiswMnyHA/OdJGPd954/L9JEsHJOsEgd3pMetKRSyNyJpqXefYEyhAYJ0t6Aw
         waTVBMSm/UsSfhjASZwX8qdSZF8bcHvjK9VnB7SvSd1ulQ5Q+Zmrj0L48y5aq47aSAZK
         plsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503372; x=1799108172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMp6VV1uNKG5xjl9UOnn4LpsNf6qK1CuFju8KeNB7kE=;
        b=jcNF2AjKi06MgVOmzUO21L4aWJlPLd6bhXzVBKR/15+7s2rRR9xwUP4rbLwCiRIHxL
         y7aSh3rXGHZPP+/2+q68PWHeRvblSQkozbtlFdiYeMaGEmqeFM2CvzaYwdwrkFtDdiAF
         L4JxTtt6gi8ew+HkS+9yiycy7iWzrmjgt3PrMPgbPPVUXosVng94UeOY9wz2Z3qJKC+e
         P7DfGpid8k+VBW/xISc2VF/GwdDG7Uvl8iS3PdUDwjkFMK2ihSJKczVLasXLMTl0SU2N
         JAE5+3B8Lw5M2bvueOMLi4xZibyPQuHzNviAu99qXWCB8/p1NPpy3y1ENFUPOdqoIAf/
         Z+qg==
X-Gm-Message-State: AB4q+uEgl0gKG6zG1BfXWFuSpumKQghMzPWDkbBYxCW4OJXw8KnnS4rO
	8HZrdDvEfPArhbbzKzYQaX6fRDUhbrcIznAKC3HTmFvs4oV03VaYVkQS3DUDxyuKJUc=
X-Gm-Gg: AZFdTZeYXAwMNmshXe0XuTtP/LxM8kZtnBSIUmxnwU8rs9ndIaKZNLMved6i0V6iwCY
	vN0dZOeLhCe+lBRon52uAnpRel1PukFWydfQkhEvO0dbqnRUnldhOnh7W/YC/QykdrCKqCJORDN
	0Y1gLP2N+YlUHSfkHRYjqbcL6J+9ggRUPgAoMREuyT1uRHdWLDv3nQ928qz0y7UXoMiYtL7EfZT
	WTw9CEFlacI+svfB+kVrqSrdzHVWPiLzsea6Qd7zpHODpKJ+djUeTNwE1k4XhpE25NeeDxRLqe/
	m4/2vStphOEImD/WlNrLvSHyy8M54fQRHEQtrdBv7/B/XotksBEVf2WihO40tF2gZri/IxuZNBl
	fpcX6G1qpAm36fm5VAZk9WTSqJXJY6h8Mg/UKPt0Hx3BlLmpUZMD3mRwAifFbc+wgvXVz+e+4RN
	4AXm9U3K9qnQC8nzWVBOty2ZuH2o6wL4pyjaq1a6R6/ec3Yl9Vl0STb+gbEwaI4HbVoTahiQPEQ
	z8ZjQzYFpZBZiWPGFanK/IdUPDaSyG/5FIhCd+9zLR7+ftT93btKlqBJAIaWLkCObl3VEb7MgTs
	iUqrMsAY7cQx64ttedpdbmwmCM1AXIxLajGlQxqhuOqGVRBhAlb8f5wJ+mq4BXgebdW+n0LGbzh
	yN8AYdK0biLjitLV+lo/CeW6AybNZJmv28jbqr0C92LQT8CCn1pGpIpkbIn6fAqwH59YL5iq+i5
	L/T08+hMYAa133zKGWbodYPL/M+uRxRAE1Ezly0j8B
X-Received: by 2002:a05:6402:1953:b0:6d6:8888:f142 with SMTP id 4fb4d7f45d1cf-6d688983f53mr7000752a12.42.1798503371799;
        Mon, 28 Dec 2026 16:16:11 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm4989121a12.2.2026.12.28.16.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:10 -0800 (PST)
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
	stable@vger.kernel.org,
	Josef Schlehofer <pepe.schlehofer@gmail.com>
Subject: [PATCH bpf v3 2/2] bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32
Date: Tue, 29 Dec 2026 03:15:00 +0300
Message-Id: <20261229001500.742424-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229001500.742424-1-utkuerol71@gmail.com>
References: <20261228230655.733979-1-utkuerol71@gmail.com>
 <20261229001500.742424-1-utkuerol71@gmail.com>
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
Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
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

