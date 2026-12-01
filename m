Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144002;
	b=S+s5pbpEU9qJbD0K5RhnG09Ro9knZB10+JXyLzuhYO/7jwFtO4V9QnC+XmjrpBiZqiUy
	 ZZFQCEFjCfof03ko07+/w3IgmJIfrgvJCrV9Z1EJRgwDZO3iz13N3BjXfT62Z30p6fuX+
	 RDJdtCB4aN3b0t5grfhzt1Fu+jbeFgHw1ZBvav6pWZzSTH7EqbnOrcxHLRwyvW4uDUhd5
	 iNTzDhoIS7YpK6a+r2pVdlxvOxV7YD9ETYkawFTEvN4d2ZvUBp0Q7qq3StwdEcTU5Sh/k
	 +HS34nT8oy1yujRMWfvLgyV2rD0tcBgVK8nnM/vqIi3ZDsQQ2wkCf5ut5FgzszIp9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NgogK2S1K+rejOL14bWdtQ+n0zVV/tvTZrEWygMYVlI=;
	b=MJrLs/DOOpVgz2l+S0ujK+EjUjQMvarWCbRh8kuIKFumWNUM8/QQnMoQfCwff0nOnOdP
	 TtfSIFL6nRSInWD7vUMnLExCNfnuBLeKT4sbqvID2kYnYLeEviW1nfGTqWb24LrXfQ+87
	 qz1tH8hRWbO5G+IX7BBwHKnEZi6ajxsYHoZrKHQQ5FChNTHMzUcwQW1a8IE0tAy0k3bQz
	 EGAGyad1HLq2eDkJJIz1sTT6zOmYLqwx1Re344x5P8GwAsRApylZ2CETYicbTPlJmrC4v
	 JEoU8yuK4D9XkjahanrZ5+alhv8Z+9GLz9W8Hk1xCugObeWQnNyX7M5pjBJS3itvPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lukasstockner.de;
	spf=pass smtp.mailfrom=lukasstockner.de;
	dkim=pass header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fUO56ubR;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF562606A32C
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 16:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF562606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lukasstockner.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lukasstockner-de.20260707.gappssmtp.com header.i=@lukasstockner-de.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fUO56ubR
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so10798357f8f.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 08:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lukasstockner-de.20260707.gappssmtp.com; s=20260707; t=1796144000; x=1796748800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgogK2S1K+rejOL14bWdtQ+n0zVV/tvTZrEWygMYVlI=;
        b=fUO56ubRiQX0OrncVSr/ry8k5+twmPVhor+/RpqlAEhFOdCkkfaXjNsCiORB1DJ/PH
         d4rYMc6da/77IG0SiFFUlbnAY5m2h6eP0740mY7wW+egkn71tUoozZ84GeRhxmOpsTfW
         w4VSEQ9UfUCSLIaunf3ijh958v6zKNhVSv0Ik9xGsueBo72ZSmg3fn6noJNOXQFyoo8K
         fX1OVvrY3bFgCcmGO+WDmifJNMGAV+iRRti6KOs6KQfjvel7495GtF32wFOS9N2FR/cI
         lo8Xw9Kd1tZdvPbx7mHvKY/1KBGooVLptEDqD3LRqs9GxLH/kU3KAScX4cAy6hJdXXXV
         Gohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144000; x=1796748800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NgogK2S1K+rejOL14bWdtQ+n0zVV/tvTZrEWygMYVlI=;
        b=17Px0Ub45r8nVB3BTi/TcxzNBZpiFOGTlh+2lwOnLCcN7CRE/UQDp4hvYGzY9LC61R
         9zVtmfJI0bX5HxkJR4dWs1hOEXpwLW5GsWkhg76XYBbc4L0iib6Y4FaU8aV+I+WN5DdH
         4NspCpgWz967MheXa81Wp0Nkl1efuiEXx4m/x6CIoSvuqa+1ZgbK/4uPa/mDvmAhJ0TE
         2hkDDveTr9qsivaNPJscOfCKBc+B3bXwUWaYR7TaOFvo3SWYeMNds1Ehg7AJmEa+DpCg
         IQZXyuAMGpsZjvcAifJi/ZQkw8UilXtRuglnvsj+hdf170jkluXCQx0XtZvhpKEQPKnk
         acJg==
X-Forwarded-Encrypted: i=1; AL+hErFDp3AgahMCPr1s1xVzhLOiLnFVBnopENv34yHRDnZ7t4qtnmHGman+ayHi7qg/zGqm+Yo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xWlbXoFW9SoQ0slWuOqriRhUAvlkGw38Qz6zIncSTwk8yq43U
	NzKjkJSZ+omotmTgDMKcg9CUG0Qg22pUIDhW6XSt4RjqtTOiJD6Kk6uIpd0TTF8vBuI=
X-Gm-Gg: AZFdTZc/CEBIPGdJ6IWVNAAlV5BA29C66JZ26MnM0rgH7X35ay2+/n6BLXiReH1Ugh/
	K1A8okCzCLpLzzlC9lTgMGJD7Wbr8usXhktZjYLDWIkjI5Afhgi7esADzzSVYRLiRc7wDj3nzP+
	p/OiqnidQ+FOocOVDiMf+g/p1p1grUZgVhHPZAgDAfxug1KrCWEowXcua3On8yi5BF+x4XN+DXk
	JROeYQkhONpjz1djo6XM1OLuiqNz63L8zalxHmyf7L8LcCm/KXYNdobRoDs3X4bYecpKou3ROE4
	tkpLii0stPi5seJKxGjYSuBDSSWekM8trj6l3pcyHF55+vxR9ZGvSowA8E6n/Dg5cg+swoq4dH0
	4M0qhOTdui4cyjdeseJdPr2JK4UdfmSMUDqgduaDFoZAvCkDp9mz1V/DtesMn1hi8KmkLl8dfe7
	LhihsYtofWFi7AdivXfgHJxW1jY9c6HCraY86amY58oMhLL4OStNrdaUO1lpcw2yfrvn+vX5bZq
	4ts+MM70MuExZrV/5CSLC9CnGLkzBsjDvosE7tFauLCN2xoBvldakdWESMur+n8u6j3P09e0f2u
	HHsVrfEy4WZjWc39a6wDRyoshYTy3f5Ci5FYz2I4ikT2F4aBGTED/rgiJH9U12RkE3X25WuL/K8
	piyqH9RD+HZ1nxtzBxXAa
X-Received: by 2002:a05:6000:4009:b0:4ab:7c3:101 with SMTP id ffacd0b85a97d-4abb514617emr75850575f8f.22.1796144000294;
        Tue, 01 Dec 2026 08:53:20 -0800 (PST)
Received: from lukas-laptop (p200300feff05c900f3466834a17f39d0.dip0.t-ipconnect.de. [2003:fe:ff05:c900:f346:6834:a17f:39d0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm71207855f8f.1.2026.12.01.08.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:19 -0800 (PST)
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
Subject: [PATCH v2 6/7] powerpc32/bpf: use src2_reg for all ALU operations
Date: Tue,  1 Dec 2026 17:53:12 +0100
Message-ID: <20261201165313.413960-7-lukas@lukasstockner.de>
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

ALU operations in the PPC32 eBPF JIT are supposed to use src2_reg, not
dst_reg, as the second source operand in order to work correctly when
a MOV was folded into them.

However, a few operations don't correctly do this yet, so fix them.

Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
Signed-off-by: Lukas Stockner <lukas@lukasstockner.de>
---
 arch/powerpc/net/bpf_jit_comp32.c | 32 ++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 2c3d94c94ed7..83457b21d0a8 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -495,7 +495,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			} else if (imm > 0 && is_power_of_2(imm)) {
 				imm = ilog2(imm);
 				EMIT(PPC_RAW_RLWINM(dst_reg_h, src2_reg_h, imm, 0, 31 - imm));
-				EMIT(PPC_RAW_RLWIMI(dst_reg_h, dst_reg, imm, 32 - imm, 31));
+				EMIT(PPC_RAW_RLWIMI(dst_reg_h, src2_reg, imm, 32 - imm, 31));
 				EMIT(PPC_RAW_SLWI(dst_reg, src2_reg, imm));
 			} else {
 				bpf_set_seen_register(ctx, tmp_reg);
@@ -603,6 +603,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				EMIT(PPC_RAW_SUBFZE(dst_reg_h, src2_reg_h));
 				imm = -imm;
 				src2_reg = dst_reg;
+				src2_reg_h = dst_reg_h;
 			}
 			if (imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
@@ -635,6 +636,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_AND | BPF_K: /* dst = dst & imm */
 			if (imm >= 0)
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
+			else if (dst_reg_h != src2_reg_h)
+				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			fallthrough;
 		case BPF_ALU | BPF_AND | BPF_K: /* (u32) dst = dst & imm */
 			if (!IMM_H(imm)) {
@@ -660,6 +663,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			/* Sign-extended */
 			if (imm < 0)
 				EMIT(PPC_RAW_LI(dst_reg_h, -1));
+			else if (dst_reg_h != src2_reg_h)
+				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			fallthrough;
 		case BPF_ALU | BPF_OR | BPF_K:/* dst = (u32) dst | (u32) imm */
 			if (IMM_L(imm)) {
@@ -668,6 +673,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			if (IMM_H(imm))
 				EMIT(PPC_RAW_ORIS(dst_reg, src2_reg, IMM_H(imm)));
+			else if (dst_reg != src2_reg)
+				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 			break;
 		case BPF_ALU64 | BPF_XOR | BPF_X: /* dst ^= src */
 			if (dst_reg == src_reg) {
@@ -687,6 +694,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_XOR | BPF_K: /* dst ^= imm */
 			if (imm < 0)
 				EMIT(PPC_RAW_NOR(dst_reg_h, src2_reg_h, src2_reg_h));
+			else if (dst_reg_h != src2_reg_h)
+				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			fallthrough;
 		case BPF_ALU | BPF_XOR | BPF_K: /* (u32) dst ^= (u32) imm */
 			if (IMM_L(imm)) {
@@ -695,6 +704,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			if (IMM_H(imm))
 				EMIT(PPC_RAW_XORIS(dst_reg, src2_reg, IMM_H(imm)));
+			else if (dst_reg != src2_reg)
+				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 			break;
 		case BPF_ALU | BPF_LSH | BPF_X: /* (u32) dst <<= (u32) src */
 			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, src_reg));
@@ -720,7 +731,10 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			if (imm < 0)
 				return -EINVAL;
 			if (!imm) {
-				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
+				if (dst_reg != src2_reg)
+					EMIT(PPC_RAW_MR(dst_reg, src2_reg));
+				if (dst_reg_h != src2_reg_h)
+					EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			} else if (imm < 32) {
 				EMIT(PPC_RAW_RLWINM(dst_reg_h, src2_reg_h, imm, 0, 31 - imm));
 				EMIT(PPC_RAW_RLWIMI(dst_reg_h, src2_reg, imm, 32 - imm, 31));
@@ -742,7 +756,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
 			EMIT(PPC_RAW_ADDI(tmp_reg, src_reg, 32));
 			EMIT(PPC_RAW_SLW(_R0, src2_reg_h, _R0));
-			EMIT(PPC_RAW_SRW(tmp_reg, dst_reg_h, tmp_reg));
+			EMIT(PPC_RAW_SRW(tmp_reg, src2_reg_h, tmp_reg));
 			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
 			EMIT(PPC_RAW_SRW(dst_reg_h, src2_reg_h, src_reg));
 			EMIT(PPC_RAW_OR(dst_reg, dst_reg, tmp_reg));
@@ -834,8 +848,11 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			break;
 		case BPF_ALU | BPF_MOV | BPF_X: /* (u32) dst = src */
 			/* special mov32 for zext */
-			if (imm == 1)
+			if (imm == 1) {
+				if (dst_reg != src2_reg)
+					EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
+			}
 			else if (off == 8)
 				EMIT(PPC_RAW_EXTSB(dst_reg, src_reg));
 			else if (off == 16)
@@ -858,6 +875,9 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_END | BPF_FROM_LE:
 			switch (imm) {
 			case 16:
+				/* Copy lower half if needed. */
+				if (dst_reg != src2_reg)
+					EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				/* Copy 16 bits to upper part */
 				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg, 16, 0, 15));
 				/* Rotate 8 bits right & mask */
@@ -901,7 +921,9 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				break;
 			case 32:
 			case 64:
-				/* nop */
+				/* nop, just move if needed */
+				if (dst_reg != src2_reg)
+					EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				break;
 			}
 			break;
-- 
2.56.0

