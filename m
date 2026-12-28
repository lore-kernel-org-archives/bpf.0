Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459277;
	b=YoFIUZyWkvRALgXoJ6zfb6QX/T3PG4M9JILn4WHDTZ6jYq+9e/AvGUr48KF8ArEC8j22
	 6bxto2f/UfSvSLzG9gpKeYmWY+a/is36PI+tjDoDhnKkySalboqhgSZGUoDn09TuB0soo
	 5vNytqQa6DaNkf+iz5dZuuyH47v4LthkFIrc1KmrhrjN3b8GAaU/NBMZj53eqmRFM+5XB
	 fIx6oIgDv5X0atRbySxWToBxokgp02dsLLCK3ZDdL8gPWMxtIYnI3hjlGmfe6lF+GdxzK
	 IPrkXK4/fyaFCmhgXzjT7MSq8x7k5W4d5q5eOTGfysFMVltKvxou19tfeeTKExekWVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nbLNyLDw0kJCaKczgR2W+tx1L9qpT9q+IeCsuGnSAyM=;
	b=OclSNKCvOcNXHZBRKe47qIhjHCgQA9/IzZuH81yoZKp6eDMBwhWjkIQK4mQqFCmo+0jh
	 vvPdUXBxVWKiAzWzhTpNl/CNqIwCKbKhgpovmvoxrsrAZILEq4NcDy9fEwyIpOHZ8xQtk
	 mmLloHIk7tfskEIK2X/Y5z7XX9tqjKVqcjuvPByGiWpudaf3vTECuF2qPuWz/FoLQzUbT
	 d27BrKpBILtDCLw3BnBIIsjINNfAYfc8cb0pVBnopxdMNnwBirI4S4Sevvolfd3jZJlap
	 SFvUxcAhNI71jySymAadgfYrDW6AMdx3gB5axtqcjJaFhbSVzCOF1THSyB67B86wEbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRR3iQhw;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2B0606A687
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2B0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRR3iQhw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so36324065e9.2
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459275; x=1799064075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nbLNyLDw0kJCaKczgR2W+tx1L9qpT9q+IeCsuGnSAyM=;
        b=DRR3iQhw9kt6UhZ6580eDqYJfVued3UZbO1KPHBpOUGrhtHzrL5hWyXF9XwH9i1nLc
         03EA3QvUe5oIS0g9lgnkiow4Z96X8d651zsVCyTm9cfxIDhxNg3hTu6DYeGou1VeMLCj
         Pg4Z/LT1usvZcrWKZ1r4TkebACYa5o73hfaUA4JVFM3/aBJt2pnJv3w9NwYRCVkcSClf
         Qxf2B2ZngIBMaL78FdRWGirk5Ca+NuK83nrvny+RD0GMtUY0xhJ8Hk4HJ/DHmEmWspLc
         2T9D2CmpBV/dqo8A9Gp9KJQwim5Y55slerHxvm+tTNs3eyjgyEj/6u245dNjW7udd+Vf
         QUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459275; x=1799064075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nbLNyLDw0kJCaKczgR2W+tx1L9qpT9q+IeCsuGnSAyM=;
        b=MD5L+HZc/IwVMR974J48ENPfq2WoTf3g+kO+I47uqhqjg0HidExLVNM0IGefv86jT6
         dpvwaNkUutlcJDF3Lwnkr56BjkfKUq868ObMEnmf0Gz+JFr88NUKphgP2R+6DGuppNsy
         2inFmoQevVlT9KVLkRyeL2guCtiZuZwtSBqyD7OvZMMvUxfatT+vM4EUAYAjRVdbvsbb
         jNYdrk8nF4XQfStUumeF1weMpChtLRIYG+/h0rW3pJqxsesRrAAjHRNCQOg1OMcVbOWq
         QOBtoP4Z+6lBSZ5JaoOi94X7gDJCsmZVSTuveAR7i0bGoEx+5wJgLHnmtWaChqBq1+s3
         aUCw==
X-Forwarded-Encrypted: i=1; AL+hErFqMIRbztGenVyGozpJMQCWoQw0qcxTP62Sh/x49+YgqrpROm20tMxs3Jt7s1pNVOOb4gw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjkxTL24S0gKqpaz4YHIZrrRsbcObzrmUXZou47axOduHuCO+V
	H8QzLlsYABv+TFqF4Llf0QgWmLfOE6ckws6CyYpVpVsOh83Mh1eFTgzL
X-Gm-Gg: AZFdTZfKKH0aJLOSvSNIZLpC8LUz32pkC3Pctsd6er+t59kcVbsOxlKwnQqs5IEJiUA
	zT/Tn3lNl0zL+niOVoTSfE3/msTur65XUVQCmKsv8T8MjHtd3A2I5cipL8Q0i2A6oBfZd1SLEuG
	/UUvHq6+y5/zYn7fP2ryxUQEkWG5aqHJmOv2pATBKUOA7GK+mJlOhzqAm/DlwcD6CYeLa7bSuUu
	pYiF8nowbC9vAcMcszKy94ay2Oy3CVoJY7AcBBkp2g2FAVTyKGNkoChM3Wwl6lG5ycecxRYxcid
	oAImX+OCqP9PgAZz4o2XOqgupQHMLKucQRg3v5HPEaoSvAqF6Im55SiRZG+xEA7XeQwVf8VNz2X
	FinRWjwxVV4k2Drn+cfXTaga6Ar0zLvFQXHH1Mc2QyaXQMeAa0RP5+M18+crUv57jczSGmVq66T
	AVQ3OznlRR1QsTJfQRsXU3DGPgp2AlG6jGFxpxQI6UyVuZmUHZdtyF6AIRaXOlZTr8SUtiwL9Dz
	h09aFMRUah8NhV6oTFD5wXrXXZ3OZSRxG73IutDNK64/TJLoZ9hQAmxWrA36LSaNVfLpRB/8lRL
	Q0md9CkB/QXCVGGWWGoRb028OUpGIBORgAKmaWOC2cvn+P+joxtIgwI2uRMw7iocHvsuxPpe41j
	3W8UOM2/RCvXhPQPSUt+A0yOgH+LrJdNZKICLV8ZVO+Ew7AFVktYKXvD7/FsyFwry26q5yN7+67
	2h+n9A7Tc5P507t7304hawaU8v42sVKgpKu1xWutnlzzV2cIxPRzTjfkVMV63P5Q7lhc8mq8s0d
	SgTwRcUtlYw3/YOZ7RFlJKB
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr313138545e9.27.1798459274531;
        Mon, 28 Dec 2026 04:01:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] powerpc32/bpf: Fix division and modulo by an immediate power of two
Date: Mon, 28 Dec 2026 13:01:08 +0100
Message-ID: <20261228120110.57898-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
References: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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

The JIT replaces a division by a power of two with a shift, but some
results are wrong:

The unsigned 64-bit division uses an arithmetic shift, which is wrong
when the highest bit of the dividend is set.

The unsigned 64-bit division and modulo use the absolute value of a
negative immediate. But the immediate is sign extended to 64 bits, so as
an unsigned number it is very large. Return -EOPNOTSUPP for it, as for
the other 64-bit divisions that the JIT does not support.

The signed divisions round down and not towards zero, and the 32-bit one
does not work with INT_MIN. On Linux 7.3.10, this makes one test of
test_bpf fail on e500v2:

test_bpf: #876 ALU32_SDIV_K: all immediate value magnitudes jited:1 ret 0 != 1 (0x0 != 0x1)FAIL (1 times)

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 60 +++++++++++++++++++------------
 1 file changed, 37 insertions(+), 23 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 8b842642c05d..bac2bf1d4303 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -344,6 +344,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		u32 save_reg, ret_reg;
 		s16 off = insn[i].off;
 		s32 imm = insn[i].imm;
+		/* abs(INT_MIN) does not fit into an int */
+		u32 abs_imm = imm < 0 ? -(u32)imm : imm;
 		bool func_addr_fixed;
 		u64 func_addr;
 		u32 true_cond;
@@ -511,11 +513,11 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				return -EINVAL;
 			if (imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
-			} else if (is_power_of_2((u32)imm)) {
-				if (off)
-					EMIT(PPC_RAW_SRAWI(dst_reg, src2_reg, ilog2(imm)));
-				else
-					EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2(imm)));
+			} else if (off && imm > 0 && is_power_of_2(imm)) {
+				EMIT(PPC_RAW_SRAWI(dst_reg, src2_reg, ilog2(imm)));
+				EMIT(PPC_RAW_ADDZE(dst_reg, dst_reg));
+			} else if (!off && is_power_of_2((u32)imm)) {
+				EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2((u32)imm)));
 			} else {
 				PPC_LI32(_R0, imm);
 				if (off)
@@ -552,46 +554,58 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_MOD | BPF_K: /* dst %= imm */
 			if (!imm)
 				return -EINVAL;
-			if (imm < 0)
-				imm = -imm;
-			if (!is_power_of_2(imm))
+			/* Without a sign, a negative imm is a large number */
+			if (!is_power_of_2(abs_imm) || (!off && imm < 0))
 				return -EOPNOTSUPP;
-			if (imm == 1) {
+			if (abs_imm == 1) {
 				EMIT(PPC_RAW_LI(dst_reg, 0));
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
 			} else if (off) {
 				EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, 31));
 				EMIT(PPC_RAW_XOR(dst_reg, src2_reg, dst_reg_h));
 				EMIT(PPC_RAW_SUBFC(dst_reg, dst_reg_h, dst_reg));
-				EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 0, 32 - ilog2(imm), 31));
+				EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 0, 32 - ilog2(abs_imm), 31));
 				EMIT(PPC_RAW_XOR(dst_reg, dst_reg, dst_reg_h));
 				EMIT(PPC_RAW_SUBFC(dst_reg, dst_reg_h, dst_reg));
 				EMIT(PPC_RAW_SUBFE(dst_reg_h, dst_reg_h, dst_reg_h));
 			} else {
-				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 0, 32 - ilog2(imm), 31));
+				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 0, 32 - ilog2(abs_imm), 31));
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
 			}
 			break;
 		case BPF_ALU64 | BPF_DIV | BPF_K: /* dst /= imm */
 			if (!imm)
 				return -EINVAL;
-			if (!is_power_of_2(abs(imm)))
+			/* Without a sign, a negative imm is a large number */
+			if (!is_power_of_2(abs_imm) || (!off && imm < 0))
 				return -EOPNOTSUPP;
 
-			if (imm < 0) {
-				EMIT(PPC_RAW_SUBFIC(dst_reg, src2_reg, 0));
-				EMIT(PPC_RAW_SUBFZE(dst_reg_h, src2_reg_h));
-				imm = -imm;
-				src2_reg = dst_reg;
-			}
-			if (imm == 1) {
+			if (abs_imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			} else {
-				imm = ilog2(imm);
-				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 32 - imm, imm, 31));
-				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg_h, 32 - imm, 0, imm - 1));
-				EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, imm));
+				int shift = ilog2(abs_imm);
+
+				if (off) {
+					/* A shift rounds down, a division towards zero */
+					EMIT(PPC_RAW_SRAWI(_R0, src2_reg_h, 31));
+					EMIT(PPC_RAW_RLWINM(_R0, _R0, 0, 32 - shift, 31));
+					EMIT(PPC_RAW_ADDC(dst_reg, src2_reg, _R0));
+					EMIT(PPC_RAW_ADDZE(dst_reg_h, src2_reg_h));
+					src2_reg = dst_reg;
+					src2_reg_h = dst_reg_h;
+				}
+				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 32 - shift, shift, 31));
+				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg_h, 32 - shift, 0,
+						    shift - 1));
+				if (off)
+					EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, shift));
+				else
+					EMIT(PPC_RAW_SRWI(dst_reg_h, src2_reg_h, shift));
+			}
+			if (imm < 0) {
+				EMIT(PPC_RAW_SUBFIC(dst_reg, dst_reg, 0));
+				EMIT(PPC_RAW_SUBFZE(dst_reg_h, dst_reg_h));
 			}
 			break;
 		case BPF_ALU | BPF_NEG: /* (u32) dst = -dst */
-- 
2.54.0 (Apple Git-157)

