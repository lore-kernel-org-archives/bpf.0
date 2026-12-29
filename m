Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562883;
	b=IqZPF/e/g6jhAoht4nFDy8EJrJ7pZTADIIONs0ohh4Cb16uSmxNlWN9zB4oIEVWowBZb
	 /ejvxXPXapboCuquN+dXuyk1q1v91My/Yz3D5PxSBFm75rPnwW0LZebbex2NgvG0VhGqW
	 vEyVdpw0NtuzdFDOmeVD10vFCOPDXn0k/3y1p9jjgUnzrhhNQBE907yUxoHW+3TtgHfsO
	 oxyjLA2RTkHA9E4EQXvVzVhPT6udIEP+zUcYiW2vggtyVRX+v/f1CfrIS0zT7gMlnDjGv
	 TNa5paCqJcpUW/cv1ZpAJ4lNPD7FwqSRIqRpIscRqbOE8p3mz7EA1MGGb0BeKJ0gcug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cOL11deXVMK99vat1hVrWf6y4jrHu+x2Y70Ga6W4RnI=;
	b=jKWjvSRthQ8c/vlgQsuPGnPoZ5kHWzd5XyM63zTHVg9gRS/8DsjYjQxneomvbPcU2+o9
	 RDEqg0tYJ1QXBUWrKw3/a0oSsO6zktgfUkuqoJTLFg8RgPR21yVq/yjL9NOZMokWDYiX2
	 kj3FqOoXqzTwNJlpCVDy64l4n3JkDfF++00tb2XiGGNsw7+sX8vHaTzONmjZpxWvra3CJ
	 /DIRFcLYMN8EGt9ROJHzMY4X+iIWBrcD226x1Dh/ar+hQlINsvq8JYpQgLsjXrhrfA1iA
	 ECSS7FEVDLFVZpPH/3HTWjiDS3G705MjYGaBhmV7Ypk+FaUdC+7wlzqgd3SxAMAES9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaWBy973;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54315606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 16:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54315606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaWBy973
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55e785b41fso995000066b.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 08:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562882; x=1799167682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cOL11deXVMK99vat1hVrWf6y4jrHu+x2Y70Ga6W4RnI=;
        b=EaWBy97300aQ26dDVTCCKtZJEAZDp2TByPEOGzYQdCq7xlFeTdCZXiP5fzO4AUdlEJ
         1w5abg4EDehs9C2XHFVhryE1+KEwDoWWS/D57bpiA3jwGbItRiX7rILQTMVrmBLTZLuA
         XIKjJHxRMD2UQJMK0zreba20962JB99zw/gdWq1E10Wm5aOO8twvO6WzGr7eAUsDnH9Z
         fpitGS0ltMdigFcDbd3gCKsKllju9TeOk/xCwjcDh6VkUpwBAjUJ/wJCOrmJQqOwpzbl
         snsqjtZyRF3BReQhLpyYlGrK7u18RPbKRJ4OKDd75JLO7hj3P/zB5lA4/mmJdfJHjZkQ
         +PuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562882; x=1799167682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOL11deXVMK99vat1hVrWf6y4jrHu+x2Y70Ga6W4RnI=;
        b=qpogbs+AqSEOuXVQ2Xt6l9yo3tc4+2vBd0yZjv0/viKtHlUYrAbqLaq4HD6XI/8mc4
         Yx+Y4Xj6P9qFCzhbnpigpwdBd8HdAW/qin4YXPENDRoRFi4ZDd5uRlmGQoSha2wWo7Lf
         Fb/nzwtYEVzgZkjSKc+Abo+aHqAzgmQzObEaE9QfP3SaMQPVwlMcD2YCfoXpqYZxzT9G
         btHaVfS18LYouQ+xbZ7+yFCxyiqgg2Jrw6UtKQ6Sx7xiSyOffE91hedjTs+378uZUcoK
         823DBiIovH24g7FokkyxhDQqHHwIE2YrvZWtcXCqHzAgR8A+1Rr1pUyxy5uAcnIUWzL+
         Jgnw==
X-Forwarded-Encrypted: i=1; AL+hErFWqkEHhLK1b4vxWIPm46Z2MDMrfJu2ixgwsr5FlkVoJ+by/O4riIFCd8nd8YYlOInSzNA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUcFg/4pEkHSYSEMXTEswMgg/Es6wnoeYB9WqLu44TmZUkvgMm
	VRBsxbW14H+yUTFZKA7R1pVfvy+hORS3iJ4+/5TX52hD8a7mKEhjKHAWR2yrtt14TgI=
X-Gm-Gg: AZFdTZfXthaQMho+B6Cf6JEiUfl+46IYQjdmYFM8oeBr1q9aZKdFJKM78VwRTomrMRm
	AZSbzFNh5DzI+io5HsDM0yKmZyA+0o2x5j9Jiosy2WqDD5Q7rpakl8Yhx69xRbzKWWtsUtsN+fn
	ZPye6Tkh9/raSplngGwAHJypvo/D2GF0z9Wjg+4MYjlP6QV8yPJ+Y+FmGOA//A7q9yytOTXF00x
	MIipwuGToztLNXzFhzyFNVKZyH60RiJU4Gdqx/P/srMbapG/OXA4FZVONV0DqKbjgJNNMW6QnW6
	arM4JNPkAtQQYmGOcUeHsr8oEls/Xa+eGSxvxsmEALt40v4int0l10gEvYq1wDw0KGfHm8uuMN7
	n7tgYgEFzcgtrC1OQUL36mQyYCAOEER5UyDJIehb41v2fmmLQIOIKllhn9PLpLONNUqozkR/pK+
	RIt4NC/XYpvkbtKnMzO9LLoJgE5jHdq4f/RedDtoxPiG7OaxYXjn7ZTD47gkPxiZnVe+yhDTqbZ
	nfZpHxpnXZ96jNLu0RgPr2u10/Bny8kaKXgtXuM0VwOLjki9AdwcfyVmJM1EoL3r/c2l7BpWQC8
	STg+V/Z5GG2m6z89dfFCdbQt57F+/Y9QuAq/rWU3gTRJfzK6W4ZQDiQTixVCZ2nfM7dkIHQjfEt
	I2lKLL4NzK2ObkQzorFzX8y41Cgz8ev9cfqQSROWqGAQIH+9cLyNF1ka8yAIAdYzqIiUtSfl1La
	dcD8OjwIkP/NcW7yyNTLluonQ2KKtPDKvzRcCN3z4MIcysBQ5kipkLYMSRyuMgiw==
X-Received: by 2002:a17:907:94c5:b0:c56:af30:98f1 with SMTP id a640c23a62f3a-c59ea7be98cmr1506705266b.14.1798562881492;
        Tue, 29 Dec 2026 08:48:01 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3389sm870437466b.41.2026.12.29.08.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:48:01 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: udknight@gmail.com
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf v2] bpf, x86_32: Mask the shift count for ALU64 shifts by register
Date: Tue, 29 Dec 2026 19:47:55 +0300
Message-Id: <20261229164755.1027983-1-utkuerol71@gmail.com>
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
taken when the shift amount is >= 32.  The shld/shrd and the following
shift only use the low bits of %cl, but the "cmp $32, %ecx" that selects
the correction uses the full value in %ecx, which is loaded straight from
the source register and is never masked.  The interpreter masks a 64-bit
shift amount with 63.

A shift amount of 64 or more therefore diverges: e.g. a left shift by 64
wrongly takes the ">= 32" path and produces a shift by 32, where the
interpreter leaves the value unchanged (64 & 63 == 0).

The correction only needs to know whether the masked amount is >= 32,
i.e. whether bit 5 of the amount is set (bit 5 is kept by the mask of
63).  Test that bit with "test $32, %cl" instead of comparing the
unmasked %ecx.  No extra masking instruction is then needed, because the
shifts themselves already mask %cl to 5 bits in hardware, which matches
the interpreter's mask for the low bits.

Fixes: 03f5781be2c7 ("bpf, x86_32: add eBPF JIT compiler for ia32")
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
Changes in v2:
 - Select the ">= 32" correction with "test $32, %cl" + je instead of
   adding an "and $63, %ecx" before the shift sequence.  Bit 5 of the
   shift amount, which the mask of 63 keeps, is exactly the ">= 32"
   condition, so no extra masking instruction is needed.  Suggested by
   a reviewer.

 arch/x86/net/bpf_jit_comp32.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
index 852baf2e4db4..bbbb9dd24bdd 100644
--- a/arch/x86/net/bpf_jit_comp32.c
+++ b/arch/x86/net/bpf_jit_comp32.c
@@ -758,10 +758,10 @@ static inline void emit_ia32_lsh_r64(const u8 dst[], const u8 src[],
 
 	/* if ecx >= 32, mov dreg_lo into dreg_hi and clear dreg_lo */
 
-	/* cmp ecx,32 */
-	EMIT3(0x83, add_1reg(0xF8, IA32_ECX), 32);
-	/* skip the next two instructions (4 bytes) when < 32 */
-	EMIT2(IA32_JB, 4);
+	/* test cl,32: bit 5 is set iff the masked count is >= 32 */
+	EMIT3(0xF6, add_1reg(0xC0, IA32_ECX), 32);
+	/* skip the next two instructions (4 bytes) when bit 5 is clear */
+	EMIT2(IA32_JE, 4);
 
 	/* mov dreg_hi,dreg_lo */
 	EMIT2(0x89, add_2reg(0xC0, dreg_hi, dreg_lo));
@@ -811,10 +811,10 @@ static inline void emit_ia32_arsh_r64(const u8 dst[], const u8 src[],
 
 	/* if ecx >= 32, mov dreg_hi to dreg_lo and set/clear dreg_hi depending on sign */
 
-	/* cmp ecx,32 */
-	EMIT3(0x83, add_1reg(0xF8, IA32_ECX), 32);
-	/* skip the next two instructions (5 bytes) when < 32 */
-	EMIT2(IA32_JB, 5);
+	/* test cl,32: bit 5 is set iff the masked count is >= 32 */
+	EMIT3(0xF6, add_1reg(0xC0, IA32_ECX), 32);
+	/* skip the next two instructions (5 bytes) when bit 5 is clear */
+	EMIT2(IA32_JE, 5);
 
 	/* mov dreg_lo,dreg_hi */
 	EMIT2(0x89, add_2reg(0xC0, dreg_lo, dreg_hi));
@@ -864,10 +864,10 @@ static inline void emit_ia32_rsh_r64(const u8 dst[], const u8 src[], bool dstk,
 
 	/* if ecx >= 32, mov dreg_hi to dreg_lo and clear dreg_hi */
 
-	/* cmp ecx,32 */
-	EMIT3(0x83, add_1reg(0xF8, IA32_ECX), 32);
-	/* skip the next two instructions (4 bytes) when < 32 */
-	EMIT2(IA32_JB, 4);
+	/* test cl,32: bit 5 is set iff the masked count is >= 32 */
+	EMIT3(0xF6, add_1reg(0xC0, IA32_ECX), 32);
+	/* skip the next two instructions (4 bytes) when bit 5 is clear */
+	EMIT2(IA32_JE, 4);
 
 	/* mov dreg_lo,dreg_hi */
 	EMIT2(0x89, add_2reg(0xC0, dreg_lo, dreg_hi));
-- 
2.34.1

