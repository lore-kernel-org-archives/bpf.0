Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626577;
	b=jcyo2pcBd4RPJ3tee/EfiRAUjg2AtTWrgpmG3ffyjNdUGj/IHbLuiY690rxAL79edbWL
	 t2p9+xDtnVz9tFSOn/q3Y6agGiu48X4mFr6Yuh4fnFpZPpT/4MxpototM9uQf9bt3TJ7A
	 TNy9hncYWtXsa1WpBJ5SNxOo4Wc1F1ORsCm7IIFA2yJ+nErmyoF9zYDEaQSWWDYx+Lxzm
	 o6V7XEIwqBTFFpD7x5vCStCWR4jNhDpYrV81FSMDBYu4PAdLa9GpKYG/Li8wEiZWGOLEu
	 sNIrchWMG6EC344OqNUDHqxRhsbAbzDtpK8kkyg1tFvtSIT3fvl6NpnubRkhCN1aUjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VRHiyLapaQh89U/UkqWJIG4p3QUpGS4d3ZtPiYboCJk=;
	b=EAcOLIUA2IWCmq8wHrndPpnoW+JRycscB6Agy4QFcgKfJCWYKOoeVHUwBllxAvJWgvPL
	 YusvpdoUhPRHqz7hKEJEzVYAd+3tFI69mnF8NBk94gONTuAT9O/M6e2QcPr5UBnFSQ9rz
	 vKOAUeTp0sy+RwNjtTXIJRGwPAvL3ntq7vwYOVUI3tt7nv9mtozc0HjOatS7PBh7scKOi
	 eifC3+7maSQwHsa59CZP0VGWtEqHsSXouwaSjrupkZI4OvQlo/NI9pCGZ5f06XIqyvJam
	 s4TrGar2Ue3WswsV5jz8B5Yz5ikabP7a3TYsD7Z8mHyPLNmE5H4/40B8m6V40zJ5AIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPOEHIOh;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3596606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 06:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3596606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPOEHIOh
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f06ff94acfso19497475ad.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 22:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626576; x=1797231376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRHiyLapaQh89U/UkqWJIG4p3QUpGS4d3ZtPiYboCJk=;
        b=qPOEHIOhL+Dcn9HxFjqJ6dezRIU6UrZtKobmMLFcPU7LwTKMgYaPL9K4uVQbDSG4wG
         hyrtwRe4PPHwjbb6aw14CIA9KNH8UlK7GrSkyrd9/fe+R/zBew6W+P4Fo+mu2EBOei7e
         bbdjiocZCljIfDDV7RJUFfYE+uOL7GCne7JXK5KRQYa0gpN9r/w8z46dpcozPJ4S5Jmz
         CLolcy5OKhdzyHy6PMTriUw0Hl2/okHVHMU57xDWIm6PSGx83wdjz5PXsL0oHjEAJpkf
         wC5zHJchWkJ+jtw3breVJVotcKXX38stfCwT84sCyeGBzleDwfm/wYu06eJrInic9tZG
         kGGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626576; x=1797231376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRHiyLapaQh89U/UkqWJIG4p3QUpGS4d3ZtPiYboCJk=;
        b=U+ozXdoBax6RpA2aj+nX2hU3MLH2MfEGPf1mXhXAQacJzhdQYX1XCl4lJRPMr4DMxG
         IQudybCvPOpURM2dr4UmGJfBBL+nSREuUrsegnGnHqaVN76oxWYU/1iKyamWkDrLcApw
         07icKgKi94KRVXR0X8/2shPq9Lw0VWjCf88xm5AFOKXEbvYVG6CCHnUT0R4pfGH3HLB0
         BgyqiwGdbvP3GboTRSYuqJ+TW9c4/zUozlfHT8fUcOkyVlrSFSuxkrstyaWpK81lUIPE
         UVHk05rELVbYeX9LEnD/3lbIzfh2sdqf/olY3AHsdgcKn98g9X4KZUAOB93fN7qpH8Fa
         2Xzg==
X-Gm-Message-State: AB4q+uEK9VsGY16ioKFpYOKn18o4isl5dR1tTzCXarvpQLms0pOe49Xt
	f1KcQ6DoH8tgWnxq3VeR5aEBMi+wiUD/rr5gPKEPqJvDkLKYrC8C3h74xBROzWuh
X-Gm-Gg: AZFdTZcx6PUXD2RLMXAFB7iztR4ZfZY8b4v6prGdbhgt+/ZxgirKYaF/Dm+TxyphvpR
	omYOBn5TAbt4tb4LriqWGDo8fXdrggR+23QFA0djWM+Sd1z9SkdTkP1rW480/t3NavQXrAMde/n
	XlvXZ0lAi3J8jRDGMBUntDJ8p5Qnh4VndtiwMYwIkKh0qpPy4wuvJZoLzwalzNMEpuoqKWoWFwu
	yNuONGdb2GT92lAdkFtc2P596w+JweOUFqyvu4DlT8QmCc/8/Cv2o4Asz0KKB8fQG8WIZ1Xw4JW
	IJ0xETcDln2gDgWk5TlkPetXfAcKBOlKgSCjtBpONwZKAXuFhU0pzN/24Sl0RQrLTTGCmqbSngM
	AcnOMwlSLE/GTeKPPN/g7kpHc3SFCMcBHkPPUKpFQPBC9d5UUJOLbRyAtK9D2mFnhFrbyxsgJre
	tn8LlVq2ZcYjit5c4DTFv6wNIJHjRseNM38whwxhJHmoNWBiQKdqf2oa9QQCZRy1zSIgxwQhOlU
	NYqAD5e1anEdCmEVrSaWVOXh7i3wk/82pcZsYfjODwYFmef+Wto+tylGOlltaH82s5X7PtuQG4k
	NOAFox4xlW6dOIULwmakU1bpogB+nN+ToZeZcTphXLuC2SV7RrRCPeHCliZB3ZjjpdCizdU6+zS
	PEDCQOXNE0q5pNBG2ANyfFQRU0sirD3RqRi4yQxJkAw==
X-Received: by 2002:a17:90b:164f:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b5e067af39mr8751519a91.39.1796626576110;
        Sun, 06 Dec 2026 22:56:16 -0800 (PST)
Received: from EECS-EME049-L01.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm15586819a91.10.2026.12.06.22.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:56:15 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	john.fastabend@gmail.com,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 1/2] bpf: Zero-extend 32-bit ALU results whose range is not computed
Date: Sun,  6 Dec 2026 22:55:53 -0800
Message-ID: <20261207065554.1051065-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207065554.1051065-1-priya13swarn@gmail.com>
References: <20261207065554.1051065-1-priya13swarn@gmail.com>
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

scalar_alu() does not compute the range of a signed division or modulo
by a divisor that is not a constant, nor of a shift whose count may be
at least the width of the operation. For these it marks the destination
unknown and returns before the zero extension that the end of the
function applies to the other 32-bit results. For a BPF_ALU insn the
verifier then forgets that the upper half of the register is zero.

The upper half is zero for every BPF_ALU insn other than BPF_END
(instruction-set.rst: "'(u32)' indicates that the upper 32 bits are
zeroed"), whatever the lower half becomes: x86-64 and arm64 use 32-bit
instructions, which zero it, LoongArch zero-extends every 32-bit result,
the other JITs rely on the zero extension the verifier inserts when the
upper half is used, and the interpreter and the fixups of division and
modulo by 0 or -1 write a u32. The lower half stays unknown: the
verifier does not compute it for a signed division or modulo by a
non-constant divisor, and for a shift by 32 or more JITs emit native
shifts whose result is implementation-defined (see the comment above
SHT() in kernel/bpf/core.c).

Losing the upper half makes the verifier reject programs that bound the
lower half of such a result and use it as an offset, e.g.

  w7 s/= w6          ; w6 not a constant
  if w7 > 3 goto out
  r7 <<= 3
  r1 = r10
  r1 += -32
  r1 += r7           ; math between fp pointer and register with
                     ; unbounded min value is not allowed

Go to the common zero extension instead of returning. The expected log
of the existing test "not known: a count of 64 or 32, a signed
division" is updated in this patch, so that each commit passes the
selftests: after w8 >>= w6 and w8 s%= w6, R8 is now within 32 bits.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c                                  | 3 ++-
 tools/testing/selftests/bpf/progs/verifier_alu_range.c | 9 ++++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index e49382e654e..5463cc3a977 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -18588,7 +18588,7 @@ void scalar_alu(struct scalar *dst, const struct scalar *src, const struct bpf_i
 
 	if (!is_safe_to_compute_dst_reg_range(insn, src)) {
 		scalar_set_unknown(dst);
-		return;
+		goto out;
 	}
 
 	/* The count of a shift is a range: a bit of dst can end up in more than one place */
@@ -18751,6 +18751,7 @@ void scalar_alu(struct scalar *dst, const struct scalar *src, const struct bpf_i
 		break;
 	}
 
+out:
 	/*
 	 * ALU32 ops are zero extended into 64bit register.
 	 *
diff --git a/tools/testing/selftests/bpf/progs/verifier_alu_range.c b/tools/testing/selftests/bpf/progs/verifier_alu_range.c
index 7bd13812941..649739cc931 100644
--- a/tools/testing/selftests/bpf/progs/verifier_alu_range.c
+++ b/tools/testing/selftests/bpf/progs/verifier_alu_range.c
@@ -147,12 +147,15 @@ __naked void mod32_by_zero(void)
 	ALU(0, 3, 128, 127, "w7 %%= w6;" UNLESS("w7 <= 2"));
 }
 
-/* The cpu takes the count modulo 64 or 32, and a signed division can change the sign */
+/*
+ * A count of 64 or 32 is not reduced in the same way by every cpu, and a signed
+ * division can change the sign. A 32-bit result is still 0 in its upper half.
+ */
 OK("not known: a count of 64 or 32, a signed division")
 __msg("r7 >>= r6 {{.*}} R7=scalar()")
-__msg("w8 >>= w6 {{.*}} R8=scalar()")
+__msg("w8 >>= w6 {{.*}} R8=scalar(smin=0,smax=umax=0xffffffff,var_off=(0x0; 0xffffffff))")
 __msg("r7 s/= r6 {{.*}} R7=scalar()")
-__msg("w8 s%= w6 {{.*}} R8=scalar()")
+__msg("w8 s%= w6 {{.*}} R8=scalar(smin=0,smax=umax=0xffffffff,var_off=(0x0; 0xffffffff))")
 __naked void not_known(void)
 {
 	ALU(63, 1, 128, 127, "r7 >>= r6; r6 += -32; w8 >>= w6;"
-- 
2.53.0

