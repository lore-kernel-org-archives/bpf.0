Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459323;
	b=fknph9icXAHjF1+5V9nnQUz4R6pWFfNA0A96mDYws2h/GhxrTDPgjMfr435re2V/Zxnd
	 rvleLOXHSIX6njzW9UzLaGB7KVrb8CVoBfUAg8lMEttc7qN1j8EptH4Z/RK9FwYyewx6d
	 HwMDReULcYnjctfnD7+z2YzP9CGCKQ5IL14AZ5M/rrX0z2rZAA/N2reEPT/hX1Pin6lSM
	 skw4qngbyRT2GapKy921lWZ4LeMypx8w1xTYQMe2y13FZRrHGKLErhzv/WwD0WSGOHLbi
	 kRw03F8V8CGD5CpoE8vBs5WF31dr5dhUAARC11pUSiz2Ga7zACrcB0QDA06YooCT6CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u8wy2tOTFix5HbFX4OS8f2BT+T3ztnIARvnH84zijtM=;
	b=I97SdgUQX0JrQ+KTzmhn07uWfqSgsCyC/Sy8lWcNZCRK+0Li2kraTyVhX7HdUNYeE7gi
	 fZvdNTQKXydqMYN81Nqm5g811Wkvgiy41JXuhxMnvAc1bCz0Ne80H2qqu26dmNMzvosEo
	 3cxB3Z9MfOVTM7BsJVmpZFanYFQg39bptLDYkEsGFtvB0uYk7tYfrcRNDswL/PIxn6SA1
	 ZUmM3XnV7NSinlULH32lZHHiAC03XYfbM3iG8JhGcfNWtpI6QhjPUm+e9JT4NhIXPpjVf
	 qNKquLsACNOuZcvtRnZ2/cR4QnXVUGuxpilwSopGaUJM40mh2wkllswW4zGJNkNifkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uQatm/47";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296AA606A69C
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 296AA606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQatm/47
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f157907a7dso1225344f8f.2
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459321; x=1799064121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8wy2tOTFix5HbFX4OS8f2BT+T3ztnIARvnH84zijtM=;
        b=uQatm/47tXsdJ8EEdf6mg4VVMBPs1xXnYOB6BdewwbJ/WK8dzuQIt5QOyWit/A49o3
         0ZDP1yI24wSsAMNnN6n/H196VtUMO4UhkmmkZfp6yYJPNmAaRZcKKFKRn1rgkIDGuCEC
         +legb+TaDU6ZJ5xJzbFPrdgps7wZ5VlF0YAK5IN2IwC64Xy+MnUPOyp6Z87WpIr+rCVA
         jAN1dL7gzqusPjDYhjTYVDarMAfCP9W7pf0TKYDnHOo8k7o5t+BHfGmx/5v7+eBnG4wB
         w/XczPt0RUXI8uqewf20FsQ/5ARW0BHfudZivatyxTZrDt/1pd4RZWKC+N7Yhe4v6Gx6
         nU0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459321; x=1799064121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u8wy2tOTFix5HbFX4OS8f2BT+T3ztnIARvnH84zijtM=;
        b=fpqSzE4N2Dw0Uq3zvUKzRnMrhjTXgI2jzjsq5eQOGZvzoaDdGlteF1Z1h49uX81wuo
         LTc0n9bBIUmaQtGPE+4Nm6Opye86yDrstq1ATZPEcO71HGwSw7bQm/V/UAjzGPKCRX5M
         v9cecwQj+pF19WF1VeQ9eq8h8xI7t/ipqyc9rOn4QJMKBnEgM3R6rHXGT6WiFP6SBA77
         ei7FhgOPPXsSKNIINfpjb5z7NNBB/zizV5+qjohprVNtoTcyI3/kCH44v9AavEU03p/R
         dAJ9Qwz8XQf5ql0RBYaUBfXe7T99BCSp3fFIhIMKG+4sIlbz46DIiuaXIpSrVNkgezEL
         rnqw==
X-Forwarded-Encrypted: i=1; AL+hErF7IS8R6K2P1kjTSukjaK0AqDw5gfvsaGL90OYZ/odOH/6vwkFvnTDS36GwSZo/6cIvgVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCPIrogNj5qDWJP+oMSHlhdD2czzAWedrFfWQgEXxpkFiB/WCA
	op5hOVy7SJS5wuRYkmjfJ+aJ7XUCa9jpX4n2aLpbKp9ZvZR6LJ0taE0j
X-Gm-Gg: AZFdTZe1CoBzbaaZy9Tgbipq/RPWvIlwQcqJaO840N1NtEWYXcVyURjhflRfG4h2IbW
	5NlsWfEiLrRKT3WT5eu/besWpWcjffd8k0LdAQC9C2RqGcD7VOygUWyxCEd1JGgmC3gMrt4EHOR
	z5/I4UJQbxL9im1fbOSFHGzDvayXw/NNfE9omRKEK+bdJTOpqFId5lGXjC2PvCjuwjWaLWaE/9v
	GfxYmsc2/qUA36XzJBxtQOsH8Sk3XPVE4C8ZzCWen7GI8Hvxx5Pxxeft3T6J0PpNxLZY/6qAJUz
	MC+9L7bLF7pCR+9lLTJWq3Ds/ULo2vHsskRLeBHk8x+pIF/EfGhpZhMEpl8ZJgNyF/lDE2VGGHX
	cAb224ebE5m24YJSpJ5mR8ou9+V1fG5qn81n6HDRLj2zRK77wMHkXZx3CM5qmQqESNQ20J84nu6
	a2f/py9+/NiVf4Gu7yz7EiVVQPJ00ujvAy0eH7QWGAMInCO+x3kJwIauW6c4UyFPfRU7N6ZXYmQ
	nLHNualYpfa5yWP1BpHV5nVs7Ud2n6t/0G74eJWNOkWFO1QIDkGIxlIMMCU2Cbhe8TZjqa2vD5/
	0UVzBCtzQ++Ra0rouSFhkhLqarUVOKxB8a1fyVmu1S6lQIqpUZ2c6IoSxFEgJjfAT9n+wCuvOhM
	WYpvBQLu78a10lo1Xags8Oiq8QMIWcf0hl3nboc40Yfw01xrrIY2D/fxW4nQvtnsDkO7Lp49TiV
	m9Ga1AlzDQgnfveQmYQJcZ2wzOwW0/7jrdyqyce7fqEKAnZxTfPbKw+ZEYvKdEO7AIqM6PbxbfG
	uc=
X-Received: by 2002:a5d:5d02:0:b0:4f1:5640:c8ce with SMTP id ffacd0b85a97d-4f15640c996mr16563217f8f.34.1798459321396;
        Mon, 28 Dec 2026 04:02:01 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28086500f8f.3.2026.12.28.04.01.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:02:00 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Paul Burton <paulburton@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>,
	Nicholas Dudar <main.kalliope@gmail.com>,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH bpf 3/3] bpf, mips: Do not write to HI/LO right after mfhi and mflo
Date: Mon, 28 Dec 2026 13:01:55 +0100
Message-ID: <20261228120155.58498-4-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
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

On MIPS I to III and on some MIPS IV CPUs, the two instructions after mfhi
or mflo must not write to the HI and LO registers, otherwise the value
that was read is undefined. The JIT ignores that. A 64-bit multiplication
in the 32-bit JIT starts the next multu right after mflo, and two
divisions in a row have the same problem.

Add two nops after mfhi and mflo on all CPUs older than MIPS32 and MIPS64.
Nothing changes on newer ones.

I found this by checking the instructions that the JIT generates. I do not
have such a CPU.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Fixes: fbc802de6b10 ("mips, bpf: Add new eBPF JIT for 64-bit MIPS")
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/net/bpf_jit_comp.c   | 3 +++
 arch/mips/net/bpf_jit_comp.h   | 9 +++++++++
 arch/mips/net/bpf_jit_comp32.c | 5 +++++
 arch/mips/net/bpf_jit_comp64.c | 3 +++
 4 files changed, 20 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp.c b/arch/mips/net/bpf_jit_comp.c
index fe011d205f0f..040dab026dc1 100644
--- a/arch/mips/net/bpf_jit_comp.c
+++ b/arch/mips/net/bpf_jit_comp.c
@@ -356,6 +356,7 @@ static void emit_div(struct jit_context *ctx, u8 dst, u8 src, s16 off)
 		else
 			emit(ctx, divu, dst, src);
 		emit(ctx, mflo, dst);
+		emit_hilo_delay(ctx);
 	}
 }
 
@@ -373,6 +374,7 @@ static void emit_mod(struct jit_context *ctx, u8 dst, u8 src, s16 off)
 		else
 			emit(ctx, divu, dst, src);
 		emit(ctx, mfhi, dst);
+		emit_hilo_delay(ctx);
 	}
 }
 
@@ -419,6 +421,7 @@ void emit_alu_r(struct jit_context *ctx, u8 dst, u8 src, u8 op, s16 off)
 		} else {
 			emit(ctx, multu, dst, src);
 			emit(ctx, mflo, dst);
+			emit_hilo_delay(ctx);
 		}
 		break;
 	/* dst = dst / src */
diff --git a/arch/mips/net/bpf_jit_comp.h b/arch/mips/net/bpf_jit_comp.h
index c489e99b7058..9af77c228f11 100644
--- a/arch/mips/net/bpf_jit_comp.h
+++ b/arch/mips/net/bpf_jit_comp.h
@@ -122,6 +122,15 @@ static inline void emit_llsc_beqz(struct jit_context *ctx, u8 rs, s16 off)
 #define JALR_MASK	(~0ULL)
 #endif
 
+/* Two instructions between a read of HI/LO and a write, if ISA mandates it */
+static inline void emit_hilo_delay(struct jit_context *ctx)
+{
+	if (!cpu_has_mips_r) {
+		emit(ctx, nop);
+		emit(ctx, nop);
+	}
+}
+
 /*
  * Mark a BPF register as accessed, it needs to be
  * initialized by the program if expected, e.g. FP.
diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 8f3c556c1252..94a8a34e5d1b 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -511,6 +511,7 @@ static void emit_mul_i64(struct jit_context *ctx, const u8 dst[], s32 imm)
 		} else {
 			emit(ctx, multu, hi(dst), src);
 			emit(ctx, mflo, hi(dst));
+			emit_hilo_delay(ctx);
 		}
 
 		/* hi(dst) = hi(dst) - lo(dst) */
@@ -526,6 +527,7 @@ static void emit_mul_i64(struct jit_context *ctx, const u8 dst[], s32 imm)
 			emit(ctx, multu, lo(dst), src);
 			emit(ctx, mflo, lo(dst));
 			emit(ctx, mfhi, tmp);
+			emit_hilo_delay(ctx);
 		}
 
 		/* hi(dst) += tmp */
@@ -548,6 +550,7 @@ static void emit_mul_r64(struct jit_context *ctx,
 	} else {
 		emit(ctx, multu, hi(dst), lo(src));
 		emit(ctx, mflo, acc);
+		emit_hilo_delay(ctx);
 	}
 
 	/* tmp = lo(dst) * hi(src) */
@@ -556,6 +559,7 @@ static void emit_mul_r64(struct jit_context *ctx,
 	} else {
 		emit(ctx, multu, lo(dst), hi(src));
 		emit(ctx, mflo, tmp);
+		emit_hilo_delay(ctx);
 	}
 
 	/* acc += tmp */
@@ -570,6 +574,7 @@ static void emit_mul_r64(struct jit_context *ctx,
 		emit(ctx, multu, lo(dst), lo(src));
 		emit(ctx, mflo, lo(dst));
 		emit(ctx, mfhi, tmp);
+		emit_hilo_delay(ctx);
 	}
 
 	/* hi(dst) = acc + tmp */
diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index b729e5cd438f..bdd211d92d94 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -264,6 +264,7 @@ static void emit_div64(struct jit_context *ctx, u8 dst, u8 src, s16 off)
 		else
 			emit(ctx, ddivu, dst, src);
 		emit(ctx, mflo, dst);
+		emit_hilo_delay(ctx);
 	}
 }
 
@@ -281,6 +282,7 @@ static void emit_mod64(struct jit_context *ctx, u8 dst, u8 src, s16 off)
 		else
 			emit(ctx, ddivu, dst, src);
 		emit(ctx, mfhi, dst);
+		emit_hilo_delay(ctx);
 	}
 }
 
@@ -319,6 +321,7 @@ static void emit_alu_r64(struct jit_context *ctx, u8 dst, u8 src, u8 op,
 			/* Ensure multiplication is completed */
 			if (IS_ENABLED(CONFIG_CPU_R4000_WORKAROUNDS))
 				emit(ctx, mfhi, MIPS_R_ZERO);
+			emit_hilo_delay(ctx);
 		}
 		break;
 	/* dst = dst / src */
-- 
2.54.0 (Apple Git-157)

