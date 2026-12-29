Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559279;
	b=x/b+FK0upSkG2WPtUoKikO36cvc6RoyoeNG8o/e4chBXPpxDtBXptsLyU2wFy70k9wkC
	 yskTeY23V2rWRe4c9ZPu8XHF7A3PJmEJCNWiA7z80bZXp08V3/RlB9EQFJ74/7LI3kHdL
	 KQMswNbxXmHidDxQ19CsbD0PgU+F5JkefnPj9LKdKwYQtMMv3hX+iTVoKv/ppKVoLljqn
	 Oy0urDqADakOU2EjFKS/vufAPV4iR0jsQtND+tLYX9uFgkLTXIJMqAAJPYwZJ/6wFtiRS
	 Kf+r9dU66kfD7qItnPNYFgouavO4bI1MovkjNeE19FxPKC5dFD5Sa+1PUI+14G5n+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aWUzIKZfNKqSmymHxpk1h6h0AWGfdhhqATiwSEhpiz8=;
	b=ny7DK5tvUoU1pWgKmu6jl74mqZYirwi8OLIDO0CT5rerF3FPwz+q3MCHVvipFLJz21sZ
	 n8dOm51B8WBQA37gUPGnh+M3K3E8dkZfFt+kp68bt9jzwLDZgQPsDd12B2FYKVebRfnMW
	 rDYwMz+Cw1AzoeYvKa5JhBybN7TDB6plt4fKPNQyAuZ9ynqCOhU4mtVEOY8er4NL8RzhQ
	 /32UvUHodFBXSZcKMD5SXx1t3n4k0MRJk3HbV/+IsU61SryMwIZaGP5gtjWTWMucAeOtw
	 ZXta0kP8lUmbuNTW1ZC4Uxv7tv9n77rJT/ghzAjG3zUTpts20qx0SR5syU4OrUzWh4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGJAQ3EZ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D11606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 15:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09D11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGJAQ3EZ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so732521266b.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 07:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559277; x=1799164077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWUzIKZfNKqSmymHxpk1h6h0AWGfdhhqATiwSEhpiz8=;
        b=GGJAQ3EZpRBerLmuH/gMAQ/Dy/dlKr3Fj3MqV2UYhWcLcA/fLniYpLTZSqiWPjIPPu
         lH1ojLtO5SftXf9IVGjdZllzJ4CV35HvU28eKaECJHze7HuWcz9XTqXMiB2kpzm2XVsC
         shIIm7qp91IjFqNM3Zviv0UfK4CtyAxu1NAWh+9FIROlaNDQfPzMJf3H7nVsftWvbw6g
         T96HQc57+TuA3J2pq1pLxJXJyUr8YB0dxW0PMj7tRmtf2Ul1TXypN3syZiBkBi/8hUPT
         tE+7VbGQiTY4tP68NX9gcAoLkZmmc+leHqyF9+ArqR5tO6h8aBvwYlnRTd+jK/hsQVTC
         mL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559277; x=1799164077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aWUzIKZfNKqSmymHxpk1h6h0AWGfdhhqATiwSEhpiz8=;
        b=1cXqZYSP32uhADjsRkh0C3oN1kfrNiafwD3a2hUGV9xa2Mr80kmSKniz8KOQB9xqa7
         bURo4UcIkHWlNgv+rMXcBh+q6FiO8Sh/43QA37DW8azDMBIoSETg0Qrgb8RTDdoR3VwY
         QbYL9VetZcbwQOY/rKfHS9v6zO+KvjjbXUxq7BFonvN/xhyh06uvRvQnXNkSTds0/39k
         xvY2ZrFwdA0FUKbyUR2ULubgLbcUajRzujugTtbxLNg23MuTU3DHloudwF2s9h75ey3t
         J9+CPyfiyCjtyHtFMw46VXjTueoeuBzbvLB2tZ19hvpg9YtwROSucGtV+t+hZ9cvkVdN
         ejNA==
X-Gm-Message-State: AB4q+uEU9smpaVl3G5WMxhzs/vhs80p0HH6n7ImS0L5KbAxqXfSHVWMe
	/zohRqIlhOxyFsuyxeDfhm2eRDRCxcg19nryt5YV77amStYmDXDiZJ8K
X-Gm-Gg: AZFdTZcC022PZUXpIm3oj/4ZeAnRBPAVjq1MsaMyJKyWvPxyq0DApQwPL9D8sT3bQIx
	HwMKkyOORFJJBiUt+Dzq0Enuz3R3FWEgRKgPgTlejV7zLztmL3OPHkZSIbfi6jfLjg8SVVMffv5
	igWggFCmGTrvyaSVyKm8D86oYlMQrvaX4+cClT8N1t0EbBpOz7nEGmqopzVze3DwqodneqPVxdU
	1m2HSvkyM1hbKwHK9Y9jnAsx8mU8T8mDuCczGMf9MefXAzkxylgNuSZLOlv+3aKioQnd6vATxsb
	wGbzgqKnePyGkStOg6u3v1yj2HcoLo1fuLc3Sq6f0ByKDhNlvzDlJM+VFAEKgxRjULqvQqsxtnV
	1zVn2yQB/alhj2CFrrY1l3zc2JDX+WpyypnuJ/G/rSmA6UegUZ1uMbySzFHbnHA3eOjqYwg25Dr
	HDqCMUL65OxprCnkLeeR+WdFhZm1fZ+i01A4KWcvsXypQ9Q0kAqtQDo7HAGHEJgy2ExdJ/ED8jh
	5tRKFsnl7MrLaDxguKDaGWgRinsFuKBTb3svLJYgx0AdbCOVje26HSBfAjT/kAM2NHH9gxXIpmJ
	Gc55z7RNEqfImI6BwH4F8bIomm8qhUZ2nhszWsNomDWsYWqfhDZiYKGMGWmvCgnQuvYEXVKd1Aj
	2tGmqnqapboPvaRhGipvJk2YgITTU76cUn6H6TwmKGEHmut5Q+uY3F/0EbwomZzFj8HB5iTO94j
	qPd34CGiOIhNG5wRgvIsMo5BoRfK2NZAmmJUQ0OR5Q
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr1400984266b.41.1798559277187;
        Tue, 29 Dec 2026 07:47:57 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm891205466b.1.2026.12.29.07.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:47:56 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Luke Nelson <luke.r.nels@gmail.com>,
	Xi Wang <xi.wang@gmail.com>,
	Pu Lehui <pulehui@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Bjorn Topel <bjorn@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] riscv, bpf: Mask the shift count for ALU64 shifts by register in RV32 JIT
Date: Tue, 29 Dec 2026 18:47:48 +0300
Message-Id: <20261229154748.1022517-1-utkuerol71@gmail.com>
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

The RV32 JIT emits a 64-bit shift by register (BPF_ALU64 | BPF_{LSH,RSH,
ARSH} | BPF_X) by branching on whether the shift amount is below or at
least 32 and synthesising the result from 32-bit shifts.  The amount is
taken straight from the source register and is never masked, while the
interpreter masks a 64-bit shift amount with 63.

A shift amount of 64 or more therefore diverges.  For example, a left
shift by 64 leaves the value unchanged in the interpreter (64 & 63 == 0),
but the JIT takes the ">= 32" path and produces a shift by 32.

The generated sequence also uses the source register as the amount
throughout, including after the destination low word has been written.
When the source and destination are the same register the amount is
clobbered before the high word is shifted, so the result is wrong even
for valid amounts of 1..31.

Mask the amount with 63 once into a scratch register and use that
register for the whole sequence.  This matches the interpreter and also
removes the source/destination aliasing problem.

Fixes: 5f316b65e99f ("riscv, bpf: Add RV32G eBPF JIT")
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/riscv/net/bpf_jit_comp32.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp32.c b/arch/riscv/net/bpf_jit_comp32.c
index a32fb59b74e9..46a06ade30ea 100644
--- a/arch/riscv/net/bpf_jit_comp32.c
+++ b/arch/riscv/net/bpf_jit_comp32.c
@@ -410,6 +410,11 @@ static void emit_alu_r64(const s8 *dst, const s8 *src,
 	const s8 *tmp2 = bpf2rv32[TMP_REG_2];
 	const s8 *rd = bpf_get_reg64(dst, tmp1, ctx);
 	const s8 *rs = bpf_get_reg64(src, tmp2, ctx);
+	/*
+	 * Shifts keep the masked count here: src may be the same register as
+	 * dst, which is written before the last use of the count.
+	 */
+	const s8 count = lo(tmp2);
 
 	switch (op) {
 	case BPF_MOV:
@@ -456,46 +461,49 @@ static void emit_alu_r64(const s8 *dst, const s8 *src,
 		emit(rv_add(hi(rd), hi(rd), RV_REG_T1), ctx);
 		break;
 	case BPF_LSH:
-		emit(rv_addi(RV_REG_T0, lo(rs), -32), ctx);
+		emit(rv_andi(count, lo(rs), 63), ctx);
+		emit(rv_addi(RV_REG_T0, count, -32), ctx);
 		emit(rv_blt(RV_REG_T0, RV_REG_ZERO, 8), ctx);
 		emit(rv_sll(hi(rd), lo(rd), RV_REG_T0), ctx);
 		emit(rv_addi(lo(rd), RV_REG_ZERO, 0), ctx);
 		emit(rv_jal(RV_REG_ZERO, 16), ctx);
 		emit(rv_addi(RV_REG_T1, RV_REG_ZERO, 31), ctx);
 		emit(rv_srli(RV_REG_T0, lo(rd), 1), ctx);
-		emit(rv_sub(RV_REG_T1, RV_REG_T1, lo(rs)), ctx);
+		emit(rv_sub(RV_REG_T1, RV_REG_T1, count), ctx);
 		emit(rv_srl(RV_REG_T0, RV_REG_T0, RV_REG_T1), ctx);
-		emit(rv_sll(hi(rd), hi(rd), lo(rs)), ctx);
+		emit(rv_sll(hi(rd), hi(rd), count), ctx);
 		emit(rv_or(hi(rd), RV_REG_T0, hi(rd)), ctx);
-		emit(rv_sll(lo(rd), lo(rd), lo(rs)), ctx);
+		emit(rv_sll(lo(rd), lo(rd), count), ctx);
 		break;
 	case BPF_RSH:
-		emit(rv_addi(RV_REG_T0, lo(rs), -32), ctx);
+		emit(rv_andi(count, lo(rs), 63), ctx);
+		emit(rv_addi(RV_REG_T0, count, -32), ctx);
 		emit(rv_blt(RV_REG_T0, RV_REG_ZERO, 8), ctx);
 		emit(rv_srl(lo(rd), hi(rd), RV_REG_T0), ctx);
 		emit(rv_addi(hi(rd), RV_REG_ZERO, 0), ctx);
 		emit(rv_jal(RV_REG_ZERO, 16), ctx);
 		emit(rv_addi(RV_REG_T1, RV_REG_ZERO, 31), ctx);
 		emit(rv_slli(RV_REG_T0, hi(rd), 1), ctx);
-		emit(rv_sub(RV_REG_T1, RV_REG_T1, lo(rs)), ctx);
+		emit(rv_sub(RV_REG_T1, RV_REG_T1, count), ctx);
 		emit(rv_sll(RV_REG_T0, RV_REG_T0, RV_REG_T1), ctx);
-		emit(rv_srl(lo(rd), lo(rd), lo(rs)), ctx);
+		emit(rv_srl(lo(rd), lo(rd), count), ctx);
 		emit(rv_or(lo(rd), RV_REG_T0, lo(rd)), ctx);
-		emit(rv_srl(hi(rd), hi(rd), lo(rs)), ctx);
+		emit(rv_srl(hi(rd), hi(rd), count), ctx);
 		break;
 	case BPF_ARSH:
-		emit(rv_addi(RV_REG_T0, lo(rs), -32), ctx);
+		emit(rv_andi(count, lo(rs), 63), ctx);
+		emit(rv_addi(RV_REG_T0, count, -32), ctx);
 		emit(rv_blt(RV_REG_T0, RV_REG_ZERO, 8), ctx);
 		emit(rv_sra(lo(rd), hi(rd), RV_REG_T0), ctx);
 		emit(rv_srai(hi(rd), hi(rd), 31), ctx);
 		emit(rv_jal(RV_REG_ZERO, 16), ctx);
 		emit(rv_addi(RV_REG_T1, RV_REG_ZERO, 31), ctx);
 		emit(rv_slli(RV_REG_T0, hi(rd), 1), ctx);
-		emit(rv_sub(RV_REG_T1, RV_REG_T1, lo(rs)), ctx);
+		emit(rv_sub(RV_REG_T1, RV_REG_T1, count), ctx);
 		emit(rv_sll(RV_REG_T0, RV_REG_T0, RV_REG_T1), ctx);
-		emit(rv_srl(lo(rd), lo(rd), lo(rs)), ctx);
+		emit(rv_srl(lo(rd), lo(rd), count), ctx);
 		emit(rv_or(lo(rd), RV_REG_T0, lo(rd)), ctx);
-		emit(rv_sra(hi(rd), hi(rd), lo(rs)), ctx);
+		emit(rv_sra(hi(rd), hi(rd), count), ctx);
 		break;
 	case BPF_NEG:
 		emit(rv_sub(lo(rd), RV_REG_ZERO, lo(rd)), ctx);
-- 
2.34.1

