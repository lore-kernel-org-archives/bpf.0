Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559342;
	b=16yTNUEai2jLSNhLSa26njrsqZRAADEsZtQG+kSpBaQAvPAwdu9E+HSmcTmviRwqLEVu
	 2xrYvZRZ6wpoIj0qtQpho1ylce9fWhO5+U4/4lXSbowtmb4Gf3X+BL/1bnh1ZFfSrZDqX
	 QZEwW4Ny/h8RkDqKrlQA2GVdeYv2elBehR6x402tmrjYylM2gowpwno/dmAqh6+e92Gm8
	 DTclJApG1zB5dmi2ThQCBCZTPzfnys1fpyoG5iLIoQEwEEEBV+8fRJVEBKrAAP3ktHmER
	 swjgS+EkrnICEXpav98uXQCIifvcVz8agF+hPt9lKsnACw9hNvZdALZZBI46a2QJozg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KqSS6XqalpB6JhIwfhpfkXRuRbZL4gh/gV9Wiirhz+M=;
	b=fjYafC6MJUkCHXPiuzca08zjTseABlzy6U09qdZzQ0HneovfkFhQX3UIub9UuWqdhJjF
	 emG+K2Kn/Fr+Dov6jTrJ6dYxFkgRvW2H0BcSX6JMREZZnAfuDQ6tkh+djNtN5ilzWsXGd
	 D1ravHXFlFLTWY5aRCkyYh2hz+x3mZ32RkcqbvEIvOP3j4N/TA4rt/hopRz7PJ+40vVWa
	 ESEgoAMAaRpO6XbSEktChJRF6cSRNQVkT4DhJwjVFWKHTo5cqR5ObZU5OHgHnRfrX1oYK
	 n3XDltKFwmqU77MqGYrG2xB0bA0Z731b3HypBJiAHQeu9zc5s4h9rKPVR39/NiG8Hqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3RKQ7aJ;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FFE606A682
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 15:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FFE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3RKQ7aJ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598f0c533fso894065966b.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 07:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559340; x=1799164140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KqSS6XqalpB6JhIwfhpfkXRuRbZL4gh/gV9Wiirhz+M=;
        b=A3RKQ7aJct46xIJ/vuzdd0qxtK3UfpZdatN2F+iqLGqVyOtIeGL2NgjExweLIZZvsE
         RHLbPfGzWKs1dV/RO4ayfzgtZ1rf39BQJLmG57/hMI9Pbqg37cNoOKbXTF5hxkZUcfHK
         7P6NQL2TgG7BzbF+U3/6iLIgb+EWzcqY1Eq5l5SDfy2WOImk/WuX0bU859r7sVZoOo/r
         7MtLJAYwjkMc98VWPuwZ2PP8Q1uJM1jhsyhrutMgGHz6YXfLWU7MJ6jnfTjR4VCJ9jlM
         z2F/fbw/1jbhWwkh1pPfQ9niMXwmNXMcZ9T6mhoZy6BWBOsWxdA3UFjeSoUEKrHGtlBt
         vBXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559340; x=1799164140;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqSS6XqalpB6JhIwfhpfkXRuRbZL4gh/gV9Wiirhz+M=;
        b=RrxYK9DjxuFIJO+t3yi5+TH1mKNnNHz+WAyGmGEnAddL6k0I3DHNYnOJ7dx0Jq+Hnu
         f7Eeo2z6fBP0tVyhPUarYGOWNj1gbtJ7mY12auRQuzDpg7DOxqwg2J5VEnWH9vcruCrk
         JZ0xVMdgvbYCFYq33lMetpF/yufiwuYn7LtgTGetwxiX8RNUt76uCvprL0scFFhE8gny
         IUR7bkF30IXllPSpvCPWZf4WhgfWiiu3r7AOwfLmjYLc2LXCrtYc4QPXTzBHC2+DS5/W
         Xb/FhoP4iqSPuwS9vLTv5PVn60pp8Odcuov2K77tm+HLdDTgzX+cwNbrhPqpY1ZKWi9F
         9Nzg==
X-Gm-Message-State: AB4q+uF2626xvD43fRxbtNRc2YXSP2LHXdQu+4IhaEnxBNeeXk+uhFrW
	XMBDNgUl7UvcUG9hqiRPlI6oF3gB+Pic89yThj+AnfxPi2k6bgFUk9MG
X-Gm-Gg: AZFdTZecmKxoJnsq5nwRN8JFiB76xlmFj5T4p1oyKsrBpMoK+8parGOxmO7TfXS2HwL
	d6ux46lp5loeFPPuBXfQYDGisXAl3NZHXhOQOAyE/WubvCtSnis5jFGiFGWRt/gZ8PHMmjCpuhm
	q3D0RokNEZW9Diju5IHQKxXBjJ02HxnF3VZ/+tksYj7egZ+7q4DNm5dnyh8XfrOTmjMfw0k+ngL
	APO/QDbbMzxgJ9Qnz4sYHijmLzfBgQMOg+uc4POQ9JQhfd8K1RJuo34Gn+Re7pi/z9Yp9RjTUHI
	8nU+Hb5flYizspg7vHRx1XCeb6pzqLl5N8e9/1K4tVC7lWpgP6BaVFa8GkHXb8SFqvUJIRu20Qr
	2LBcFhnZfeyOqq23uPZBI2vBHV1rWFFIWNCcAufDekTDftROz8uP72glokb12SrOvth6ZpnCIJ0
	K7gd330QdhFtrqqIdRk9d8DKmIvzHwJkY/DAqmaVm20QV1YmiYcgyFZMvTr/DIMLrL0mRqQZxQ/
	hWIlPOnC1hkM6ot/mvBqmZIeWhv9rdFOXeDi4OsRhh2Dfc443hNvmz4/GeE/sMs7kqyJztA+1UR
	MZhFrwWkZC8gukLYXvFLSi0yAPbE0q7Sis8fKj/6zrDE+Xnt/zaaj6x5IFv3kRykqZGOffGkgVO
	3I/j3T4u1719qZnw4iNjhuTPxkf8AjxX7qMIbL9YazoJWMtTVHsdHFcM2/1ZJCJUUocI34fffpM
	/6nPxB58D3RB+bV60q9r+gJUotO7NeIQwjwycyHSW0
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr1232414866b.21.1798559340217;
        Tue, 29 Dec 2026 07:49:00 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm904382766b.10.2026.12.29.07.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:48:59 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Wang YanQing <udknight@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf, x86_32: Mask the shift count for ALU64 shifts by register
Date: Tue, 29 Dec 2026 18:48:53 +0300
Message-Id: <20261229154853.1022592-1-utkuerol71@gmail.com>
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

The 32-bit x86 JIT implements a 64-bit shift by register (BPF_ALU64 |
BPF_{LSH,RSH,ARSH} | BPF_X) with an shld/shrd plus a correction that is
taken when the amount in %ecx is >= 32.  The amount is loaded straight
from the source register and is never masked, while the interpreter
masks a 64-bit shift amount with 63.

A shift amount of 64 or more therefore diverges.  The shld/shrd and the
following shift only use the low bits of %cl, but the "cmp $32, %ecx"
that selects the correction uses the full value, so e.g. a left shift by
64 wrongly takes the ">= 32" path and produces a shift by 32 where the
interpreter leaves the value unchanged (64 & 63 == 0).

Mask the amount with 63 before it is used, matching the interpreter.
The 32-bit shift path is unaffected: it uses a single shift whose count
is already masked to 31 by the hardware, which equals the interpreter's
mask for 32-bit shifts.

Fixes: 03f5781be2c7 ("bpf, x86_32: add eBPF JIT compiler for ia32")
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/x86/net/bpf_jit_comp32.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
index 852baf2e4db4..126d9eb6ff2d 100644
--- a/arch/x86/net/bpf_jit_comp32.c
+++ b/arch/x86/net/bpf_jit_comp32.c
@@ -751,6 +751,11 @@ static inline void emit_ia32_lsh_r64(const u8 dst[], const u8 src[],
 		/* mov ecx,src_lo */
 		EMIT2(0x8B, add_2reg(0xC0, src_lo, IA32_ECX));
 
+	/* The interpreter masks the shift amount; match it so a count */
+	/* of 64 or more does not take the >= 32 path by mistake.      */
+	/* and ecx,63 */
+	EMIT3(0x83, add_1reg(0xE0, IA32_ECX), 63);
+
 	/* shld dreg_hi,dreg_lo,cl */
 	EMIT3(0x0F, 0xA5, add_2reg(0xC0, dreg_hi, dreg_lo));
 	/* shl dreg_lo,cl */
@@ -804,6 +809,11 @@ static inline void emit_ia32_arsh_r64(const u8 dst[], const u8 src[],
 		/* mov ecx,src_lo */
 		EMIT2(0x8B, add_2reg(0xC0, src_lo, IA32_ECX));
 
+	/* The interpreter masks the shift amount; match it so a count */
+	/* of 64 or more does not take the >= 32 path by mistake.      */
+	/* and ecx,63 */
+	EMIT3(0x83, add_1reg(0xE0, IA32_ECX), 63);
+
 	/* shrd dreg_lo,dreg_hi,cl */
 	EMIT3(0x0F, 0xAD, add_2reg(0xC0, dreg_lo, dreg_hi));
 	/* sar dreg_hi,cl */
@@ -857,6 +867,11 @@ static inline void emit_ia32_rsh_r64(const u8 dst[], const u8 src[], bool dstk,
 		/* mov ecx,src_lo */
 		EMIT2(0x8B, add_2reg(0xC0, src_lo, IA32_ECX));
 
+	/* The interpreter masks the shift amount; match it so a count */
+	/* of 64 or more does not take the >= 32 path by mistake.      */
+	/* and ecx,63 */
+	EMIT3(0x83, add_1reg(0xE0, IA32_ECX), 63);
+
 	/* shrd dreg_lo,dreg_hi,cl */
 	EMIT3(0x0F, 0xAD, add_2reg(0xC0, dreg_lo, dreg_hi));
 	/* shr dreg_hi,cl */
-- 
2.34.1

