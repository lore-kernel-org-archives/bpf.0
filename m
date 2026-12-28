Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459322;
	b=W2AcjiHiBTbU/qplAmaw6UibnhJ5SyybycMkZKZSLXdgc3BhYz+oj1RhyBGB8lxARA7+
	 FjxoHIOGrs4sbiAhbvv+j1v/3EhpYXqoLaiDxpK3ZRA6kI+/1EeWDjcPiadngp3Z3+XVL
	 nS5tflg7he1Z6Y/8GOf3n/4TURK3LswtFFlTNRNgljePtJUI33RDmVw0QGt+GRnT/xGB1
	 Ehb4TqTJadbtboGkb7I8pyei2/JeF2CknT3uFfDIuW4cEiCMAQTvNK6i/ZuXnUQvKv+rO
	 8BjWi270wxXPUTyxQG81Kr5BiYEGqX/hfY1nj6U76vlyqC6dScZCr+zA0d2kk/LHh0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OulrdJBi7Spt8A9g4Fels89iELhH8N+1B8ydohZY6yg=;
	b=iIGXhnjcdOq0MrliF80UhVrdMfAg/xVPsTu+NfB/QMZfbSc68iXfXqr4yqXcTEsOQjDh
	 itBU7ocVsyTqvGoS/tbZ2wSnIuhb262Ma1LBPx7u67NosSEnPULIFg2HOd8O9AwrKqJe4
	 df+k3CwD/i3BEoo+LOZxsuxTQ942lDV7l9epcXBvFWnI4dbk5lsB2urdesiBiIIXXjtxS
	 RieyA5A+N+8OcQF4XHA6HwI3dzjq5IHjHVmbNVKAheDexw9vZCScOfwc7R6E5KgotSKxy
	 xI4zVG2ZRLr3Au/u3A2bRtGhqNOUB6et93G/+BpO49kkIFFTvsfV1Pc9gDyMx3ei6pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6lyYGIX;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0DD606A68A
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0DD606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6lyYGIX
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff4679153so4445594f8f.2
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459320; x=1799064120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OulrdJBi7Spt8A9g4Fels89iELhH8N+1B8ydohZY6yg=;
        b=c6lyYGIX4k6O3aD6KOBnfZUr7PGy1kMXj4T4R1JMMEQUlKAImTZl9SkI35CY1ra7sr
         H0irA5cuULFaUpJ3rVv24ua32TlsWzYuq+Tq5jiOpAEoyz7en/bcDQjCuel2GoOSdkKA
         oDqwF8rx46UNDVJJ7XZTWC7bODkUvmOWKo1rYnBOpfHE30c63GJ55pNvq3FQtzXfHvDa
         Z9BrWafG1uWqDsMP5cKzQPuuWDu3yJU49XMyanyYAFyFlRurBBlJUVKOguNT4XdgqEoS
         p1lqEpURxJfJ+4tQwVgW1jKXGmy6droxrYEdKk5PIVUIAKwWIh0fogghQAPwQ05HtrjO
         UiFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459320; x=1799064120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OulrdJBi7Spt8A9g4Fels89iELhH8N+1B8ydohZY6yg=;
        b=0BWOCrsmnwZ8/JZXUMht0JESGkzuVCozmKQ9Dqn4zBayBo1SJIUQjhTSs6ABBW0cLY
         Vzt3b1pR0HEyoJIfS4emUhWldmOV9/U/vkonWw6FX3ChibCQsJgeEi2c8v5NUE8crNeZ
         9ZN9nVJZzQZGQ+oCaIJe0GOZrwRc8lCiDRtoPv3DwqKDIaBBiPXAetbzaeFGW6W0ZqXQ
         +B+bo1Sr5mEDfwFpI9gWJdtLDSFN8HV6PLlcZDqUaqDOGDkVnh9ifUF7RJeMcDJI16SE
         87NhSTe6C9rXATIZeGgh1l4w//I9m1TXQovx1z6WN4fMUhtAi6FPpy1sAMEjFCSaGGvW
         CLSA==
X-Forwarded-Encrypted: i=1; AL+hErEkT39TvB4anA2v7R5RvwSYF6F/hlFEHYhiZdLbSzGB3ZgHu39uE8gekx8x+v43aTVsYSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uERI2Lbbtwu3qubBV4p5QQPWQYGzQYXP3DchPxDYxB2NArLsvf2
	4Z5J0Wv8qFhab7uQgLM7KYOswRj5HOBHEJt7dZ1AKRt8jbsioyYX6HDv
X-Gm-Gg: AZFdTZfLTHscYsuno4WZz/ujW80zFsFufkCUaYmFax5J9ecbF3gg7Q5qJEcFlnK40u0
	wyN3ndVGVQX/QbpJ/c+aYsvyi1DYX6DV4eC51jnchITUosHemZn9y1Ph6Ab3qe7aM4inAY3Yh/X
	I+sw3Uyp9qvHcfVWa+x+1BiZrzBTfCAgF19LxSFbQmAT3UsqBKVTs5+tWYu/2QCIHHPLFxcWuGm
	yKxC28Tmvc/plwhMe5fEPa1mwgmG5EE3kHt9vlbJaDhN+1TwThezr01/bIhMobTli/RdAmRefFW
	tQTSrb/Erp1pHOQ6lpdQv9SNPvjfSC7FQ/DYd6OQ3FYdxzrJskwGa0lOP2w0PcGU+6pCTH6Fbhm
	Hvo4tBF5lWpY879MTG+JwGTOeRwL0zJEPet4f1+hAOsOddD2QHhr9yy+qxmwnAa8SR3cTanVBxJ
	4k69EARqnKHYDNPm72N4ObxLB3E6h1hW9OsR+xHS9oMQE4XHnUpTVXeXIaZiTnhjugvJjSMZkwu
	71qdxM6cG3pk0pY5WYcmncmgVS074x58iT52t9CK2+sxYvsWNi4bD8MyoycejqJVINn7KkE3OKp
	k/9gA5fP7nIRaHLfpEykSfihcxThkR33hK3/LTpUkmf9zrMekGD61Hotn8GJOo/+lgxAlw+EIyN
	kUYNwmgtMaRlavpiUQTjtgpIF4VwVgudn2xE8FgLqBQNZYPJ2UZBfoTQlD7/GGY3GZoQs1Vu0S6
	Mvl4VrYhyy9vECaLD/eX6wnQAZipUiPNgZ/LjlMjVmdLQvlJqm2K5E16DNT0o+iqqMk/2jlkPUA
	XM=
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr31673153f8f.34.1798459319450;
        Mon, 28 Dec 2026 04:01:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28086500f8f.3.2026.12.28.04.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:59 -0800 (PST)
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
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH bpf 2/3] bpf, mips: Do not use gp as a temporary register in the 32-bit JIT
Date: Mon, 28 Dec 2026 13:01:54 +0100
Message-ID: <20261228120155.58498-3-pepe.schlehofer@gmail.com>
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

The 32-bit JIT uses the gp register for one half of BPF_REG_AX and
restores it only in the epilogue. But the kernel keeps the pointer to the
current thread_info in gp. Kernel functions that the program calls use it,
and interrupt handlers too, because the exception entry code does not set
gp again when it comes from kernel mode. With a wrong pointer the kernel
crashes or hangs.

BPF_REG_AX is used for constant blinding, but also in normal programs. The
verifier uses it for signed divisions by a register, and also when a tc
program reads skb->tstamp. In QEMU, both hang Linux 6.12.122, 6.18.68,
7.3.10 and 7.4 when the program runs many times. With
net.core.bpf_jit_harden=2, Linux 7.3.10 hangs in one of the first tests of
its test_bpf module.

Use the ra register instead. The JIT already saves and restores ra when a
program changes it, and nothing needs BPF_REG_AX after a call.

Tested on Linux 7.3.10 with the same module in QEMU, big-endian and
little-endian. With net.core.bpf_jit_harden=2 I left out the longest
tests, because one of them alone took almost 15 minutes.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/net/bpf_jit_comp32.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 6577fabab52f..8f3c556c1252 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -89,7 +89,6 @@
 	 BIT(MIPS_R_S5) | \
 	 BIT(MIPS_R_S6) | \
 	 BIT(MIPS_R_S7) | \
-	 BIT(MIPS_R_GP) | \
 	 BIT(MIPS_R_FP) | \
 	 BIT(MIPS_R_RA))
 
@@ -104,8 +103,10 @@
  *    only one general-purpose register is actually needed for the mapping.
  *    We use the fp register for this purpose, and map the highest bits to
  *    the MIPS register r0 (zero).
- * 4) We use the MIPS gp and at registers as internal temporary registers
- *    for constant blinding. The gp register is callee-saved.
+ * 4) We use the MIPS ra and at registers as internal temporary registers
+ *    for constant blinding. The prologue saves the ra register when it is
+ *    clobbered. The gp register must not be used because it points to the
+ *    current thread_info.
  * 5) One 64-bit temporary register is mapped for use when sign-extending
  *    immediate operands. MIPS registers t6-t9 are available to the JIT
  *    for as temporaries when implementing complex 64-bit operations.
@@ -136,7 +137,7 @@ static const u8 bpf2mips32[][2] = {
 	[BPF_REG_FP] = {MIPS_R_ZERO, MIPS_R_FP},
 #endif
 	/* Temporary register for blinding constants */
-	[BPF_REG_AX] = {MIPS_R_GP, MIPS_R_AT},
+	[BPF_REG_AX] = {MIPS_R_RA, MIPS_R_AT},
 	/* Temporary register for internal JIT use */
 	[JIT_REG_TMP] = {MIPS_R_T7, MIPS_R_T6},
 };
-- 
2.54.0 (Apple Git-157)

