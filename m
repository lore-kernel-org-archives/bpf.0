Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546087;
	b=4FUxQOZ2B3N5RkX8ecvewl+otnlngpx6cRAC4Q34A3TWG19bkKRM1H9iTkDI64nVa9s/
	 PsWOBESOOS6oCLPn5W0oJ+DtK9YKA89A6fYtAl5zTRaNixbWcLpTOJ1Z3UPniMi9NeRMY
	 WMZWIUwLwLYQdeaAGzQdpZaKG4eRKUGYMFpKFRAgQieoLNQS+HJs/kAnlLgaF0n914Qqq
	 9WwcejF3WsLIE3clLylfCmKqA1f8dom9qb77HEpCqycwJsEXxin3Nlq7KT4RrQXLlkYgs
	 clz5u84yxbTi0wnF30lEU1sKvm5ZJRlAqhSm6+fnbFtN1ffHM7BT2tBghUrEzvZCz4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VagU5hPKJmpi5Pa1Vv/YrL4Ncg54lgYD6y0scX2Gt2g=;
	b=sPNN6WSkWGVCmD1I9YDn9ylV7bb9r7Y3pbqNKCARGd0rS8Yxeg7pmkcKJshlmcH7S5in
	 l3O9FVgodItyCOdu9I+Li9lefxmUCkU/ko3YqzD/bzgZFvVgfXX352q99B4jAOgK1gk9j
	 6BFhDMP8S20IIY7aftZ75M73yXB7HiDHoBd92dP3iemfO14WThVoNiP59GHaXcgjoSM12
	 7/RHZNFhaLk7PppO3ZwQK/PdI4JghDIS81v7Y0z/iIgF1kFxQYYN6C9GveMRvEalVhJMN
	 SiIwiUSa4McLu5ym+wc++PpzIWdPg/JJjd1I/EfWLjF24W04TFDvjJNcZsaBhgDJ7lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="frGB/Aio";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4328606A330
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 12:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4328606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frGB/Aio
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59fa9b695aso853026866b.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 04:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546085; x=1799150885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VagU5hPKJmpi5Pa1Vv/YrL4Ncg54lgYD6y0scX2Gt2g=;
        b=frGB/AioUP12pJXRt1XxFwPu5KknfAE6wwLfnj63Cxa/RURNmIIgT9mdlP/5zqqRim
         R+JusbXwIivddRFS3s0x4elJU/+2ArakGFIB/ApwZ5uekMMwM7lIJ3n5+2okKPb5rslk
         1pIE2BABitCejVlQFc6qCk+iibhz7HyCd4VyLkLfa15a3ZJSb7Mh3RzbVlP6vXPIGAlN
         0ggAw41PHTHu84PixJ/XXjZKaOSTWQAauSL5/dvc1WiM89C5hblSd81pn2lO1Ek7wX8A
         ZKw7De1GXWwM+gx6+KZBqb1mBKY89dAseFybP2GoODvqgdgtJnATj8xxGBQnfpRv2mG4
         IEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546085; x=1799150885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VagU5hPKJmpi5Pa1Vv/YrL4Ncg54lgYD6y0scX2Gt2g=;
        b=JDSsa9pebfWIv/WLVK73/R389LpjMJTdiOlm41pdL0kfl5iY/0w5fnPSsgm7Ya5d9g
         35+XNowMv8TrPU/N6C4QCOFQb1rf9mEFiTLbtwfehsWaXGOWtAraF9fzGZyMxt4oJ29h
         T4AjvWbSq99AoE5YahdcV90NztLCKIIHQxy0hCQTFjgf/td4sWX6z/BrS0m1VeY0rdvp
         92Ca9LHebeYggbDDdN65LhAjH3hTB87VhzFcMVbJb2siLF3z1e658Da8fNDdYNJaOQmA
         hO7tQYJquEElNi5hKngFt44ZzJQ9x5lSRR+ZiFScjoRV2gee/9deKc4Oplq2NI/pGadT
         rHEA==
X-Gm-Message-State: AB4q+uEFrPE3sc1woFA/RuhupAG4U8DnTmeDOL4X4HDD3ofoGFs1nKd7
	K6rGSuv9o5QVh/+iSCMKfyoRrMjGY1q+uR93lEhyx+sgsE/Xidvn4w3Qikwdl64VlbU=
X-Gm-Gg: AZFdTZeWpLvColpX5DzcTNkC85MPk74kH2Dumj5vf9z23e+BY+oO6sn5wnrGgbnKD3b
	6mROw5xbzUNrP6QepuCOMVAFex9bkoyNTGDFl3KuNCL/kSGRuTkDO94Mk/ID7hrF+yFd70L0wM0
	7S1/BEwfk6sfFqqH/CZy3Qa8yfidbRXOHAXW4K1UKFclw8qETXw9JIxDwlfkNv5cqWZH+t9OhBw
	2UJOyWH/rRhtm9mNoybbVFfuatteHRYWvkiqMKuIz0E3FUdU5OIN/7NQCRLG9Oj2iwHTRTLOFZU
	qv/Fq6SPjnyUaBP2l6Zv5Bkyt2zryeezezRUrqG/rM28vz8Th+kbdbP9M8HIRWuHHzLvvzFaR6e
	65u8Y9eYut6AHS+3rn3BkDwQMFY27BbJ84rVosltq6D+Df/tVIJaWll1Zl1dIllKEklhyoT+jdu
	3V3NmhwIIUwLHtqE34SN1JMR4iHilowHlnjoszkyi+vZptQWKcV1i8fmxAEjA1+bT+sKgeaXVgX
	2gwdSO+0pjfrSNkenxH8g+ckMTXA2JwkN1euTq8+4x57StN/ey2OFJFlDtfFSEhGN0RXPQJXxoQ
	fK5f0r4yPG1vE3+eNZoV2F7YLFTRbMZiPp7tKXCnb7JcgRWWRvS+WV3/0TzI4amoa9ng6hr6UKf
	ocvx+fAg8yEiexF411L2VXEuxGVahmfkH/nCGeu6jffLKKZ+v1hjJVq30fhjZK0s9qswiyFaRVk
	4aWaDInQ/npwcVvTHJTnlXtngiYTc0vvmKaVmgpVsV
X-Received: by 2002:a17:907:3d55:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c59ea80ee3cmr1261498066b.37.1798546084860;
        Tue, 29 Dec 2026 04:08:04 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f4116b2sm305632966b.69.2026.12.29.04.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:08:04 -0800 (PST)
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
	stable@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf, arm32: Mask the shift count for register shifts
Date: Tue, 29 Dec 2026 15:07:58 +0300
Message-Id: <20261229120758.854973-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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
helpers.

The mask is applied at the call sites because emit_alu_r() is also used
for the 64-bit ALU operations, so it cannot tell a 32-bit shift from a
64-bit one.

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
 arch/arm/net/bpf_jit_32.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index 16ae9c435c61..72bf82fa9ab1 100644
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
@@ -984,6 +991,12 @@ static inline void emit_a32_lsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	if (rt != tmp2[1])
+		emit(ARM_MOV_R(tmp2[1], rt), ctx);
+	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do LSH operation */
 	emit(ARM_SUB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_RSB_I(tmp2[0], rt, 32), ctx);
@@ -1008,6 +1021,12 @@ static inline void emit_a32_arsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	if (rt != tmp2[1])
+		emit(ARM_MOV_R(tmp2[1], rt), ctx);
+	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do the ARSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);
@@ -1033,6 +1052,12 @@ static inline void emit_a32_rsh_r64(const s8 dst[], const s8 src[],
 	rt = arm_bpf_get_reg32(src_lo, tmp2[1], ctx);
 	rd = arm_bpf_get_reg64(dst, tmp, ctx);
 
+	/* Rs[7:0] is the shift count, BPF requires count & 63 */
+	if (rt != tmp2[1])
+		emit(ARM_MOV_R(tmp2[1], rt), ctx);
+	emit(ARM_AND_I(tmp2[1], tmp2[1], 0x3f), ctx);
+	rt = tmp2[1];
+
 	/* Do RSH operation */
 	emit(ARM_RSB_I(ARM_IP, rt, 32), ctx);
 	emit(ARM_SUBS_I(tmp2[0], rt, 32), ctx);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.34.1

