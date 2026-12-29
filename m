Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566198;
	b=lSX/lQVJ2XoQKRQAiwl++0cIXYBaS3cB1bKzv/NUaJwAIMOfLMYu8KNJwNkWCpnK6Lym
	 BtEaVqXMg/JRAUDhPuM20yyZBBCTbj1IFXVBhA95Y15YGlreKztcxq7tenHOZ6Xvn6G3a
	 Y2lgGEV/zZ1UzffMJrj3i5WOcfjctocF0GP0UdY2te1Ln0RHTJa3vUrwbVlulbUj3KWXx
	 FVhxRG79DgGRRHWeJNk6R7NXkYKQ/utlnoNzBkUcXImIoplvQOhKki/TRfwnCMmpvO/xI
	 LGlncBh/r0EhjLzDLcYue/n6G8dfMpvPGb/Lc8UQiLdxcTlbc9y0D3xgUrK7FHx0Qaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RIBWq8VgYpLONmKjkvz8YVrCC/B1hJgXfTpp29vdETk=;
	b=mJ5BCrLtJ348UuamwY/J9gTQ5scHlzDAJKnbnOjjInbEyb506TowTfAVqqkGapeJaTkA
	 v2C+u1pnz97S++mCYUHPL/qP+j6lR15cLOWDVhww/D3M0IaryvKO1iVbAhvSZONoyJ+qF
	 y7ZOFejkU72oJMdUnXqiDCgfJnuQ8oRW0qXbQ5RBbuoHCxV9DWl3fWE+kb/Idlb64SHQZ
	 5qbLeGMcUMu9X+sbywrw/HTnpnC5Z4qXPnkT8QuO/SpUCznxqkVKW1FCWu8pNPTlHQIQ5
	 etU2UdpEvELkvD++vaiWcVZeQbD+MrQEd33BQ0msxjNNuYQ3AsU52yHTLQWdYj3PS1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhTj5TwD;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31477606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31477606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhTj5TwD
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso6908173a12.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566196; x=1799170996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIBWq8VgYpLONmKjkvz8YVrCC/B1hJgXfTpp29vdETk=;
        b=XhTj5TwDJpyNFssTC/EUNhKP1s3nz6GWRObIj5hXEJxMy6u3Kg6zYcOS8qfZ/90B6L
         oskgyykQTf0JHIWg49CMZeChO+UgnRdyiqfRuFmpPLqYCvTYdmAfAce/z8ot4x2ODq6z
         9ox+nOsi5eBUtheKE6ZyeeUUzbYUkwr220eyo1QvXc0Hfpm2rX3QkmjZ3snXHuyU+T7b
         inw7Br/A9xzQxDUbkKA8n73TkdzGIf2c3q3JnDFoTKkQN+dXaEORCtEFDXEaRaq+EDvd
         r94ZMpldUi+t2J4NAWPuvUW9u+FI3S5wh7+ajaJp4QHKsh25tkvGF9B8mtnugGAArsXA
         npdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566196; x=1799170996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIBWq8VgYpLONmKjkvz8YVrCC/B1hJgXfTpp29vdETk=;
        b=1PZT3RL4VHJN+mZzsS7ims3ZDgqejem++79myQOzobAXXGIcr7qoibpOGujYqgmsso
         wXATdzaORxJqbctT//skgNfkIkwBB/64KiytyYfL/3p6qnhgou/dLddsQJNZ67i7g7rU
         jDA/SwPCyfC93B8hVnLCU48uJ9PE3XRz3TwIK98RmuGIH9J8AOTXOu7w6hanOME26BD9
         /UIVMOCIkNcMdDiEZ/j+9Ol8EHGAHEeXJxrOSHCQ27pqpMmMnxy0IstQw6TONr/4rxNi
         M5kES39jJfwSEpCWDMJuqPC7GSf04PKHk1F13tbDYengRNCesOrdxLb5AaP7JSyZima3
         vOrg==
X-Forwarded-Encrypted: i=1; AL+hErGv8Zgy/EAKBnH0S2QW/TTJaJHLwvzZrAZEi/iOWfvkjVfbUN1OmXQYq/+r3aCSFxlDj/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj7488f35ef7Jpkc27456vi4oqzmq1ON84KEfAFIOpgh7yb0Q7
	zw2B3g7rTfj2WvAgsbk5env2XNT9qD/kzbmxAR8oM2SE6GUXO9OtxG7qTwNuSMAiNvE=
X-Gm-Gg: AZFdTZfs917Tm5aRUNIf+fUz50ipp/GWw3wuYv+OPF/bgW2LKkionW+a/gTip9qz0bs
	LiGRWvRXW1WcdHmLq9Rtf+DXwMagFbNhYx79Pz/7NQT7BpIpA7LSAwp5xVNAZ2rqAKEEhg3CWRA
	f/JvkLTwmfYQHVOFXNqLsQyID5+5DWKalV+aR80azej/AJlDxlhqGUebBPAKcFtdQ2HfsdldvKn
	QiIaKL3XIAU2DpjVqacl0d3uXTvOV2bTe37xao+eUABYm/BMtWiAQAtnzpr2uagb/T2G+lDhXZg
	sneSajtaQmPIzOKMrLp/v/IHXuKe7Qf/hy4P+2rplN8wHD00pthwfWbncHEHenCFlbZbeA2LfjP
	G8mrcA3t2CAz3LjoaxvFysNeB1gHC0n3OVexSj8A7wVz+I8coKkv+WyGvgRNBABSE0+LyfeeghN
	Y0/7z2//ekylbYEdrmQYlbLZS8TfKUjAX4VIvO+HyQGKbR4OmBpMzJEw7jcQZXl7fSNk3e6ImSJ
	1mrJxt5U6A0IgxXdn0yJt63RxY0itf/YxCGIT12zx5AlNnCeaeBHFp48pb1IdxMdbgLi1CaLBjw
	AbdnDyhIZkiAOUTb+nVfe8gCnpzzBpL/0ZUzKDuG1vnI1gD/iR52EMhUWji6U9PIZ0NikenYuup
	7q6t1xuE0eT9eTrJuXcH2nj8EQLsl9YWVADDW4kGJMErcq7wKJ7CbNT6sYngdwGNTXJilbzs3se
	XOo4yA6+VN92jigCOUQ/KnCz+ORT91y+sE0DW39E+HAcEPWx5Z9pWAlbG6UxBuFg==
X-Received: by 2002:a05:6402:2353:b0:6cf:f1d1:f9eb with SMTP id 4fb4d7f45d1cf-6d30055aa9cmr11417317a12.44.1798566196521;
        Tue, 29 Dec 2026 09:43:16 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3cc504376sm6332661a12.3.2026.12.29.09.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:43:15 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: udknight@gmail.com
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf v3] bpf, x86_32: Mask the shift count for ALU64 shifts by register
Date: Tue, 29 Dec 2026 20:43:07 +0300
Message-Id: <20261229174307.1031274-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229164755.1027983-1-utkuerol71@gmail.com>
References: <20261229164755.1027983-1-utkuerol71@gmail.com>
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
Changes in v3:
 - Update the stale "if ecx >= 32" block comments in the three r64
   shift helpers to "if (ecx & 63) >= 32", matching the test cl,32
   selection (a count of 64 is >= 32 but, masked to 63, selects the
   no-op path).  Comment only; no code change.  Spotted by the CI review.

Changes in v2:
 - Select the ">= 32" correction with "test $32, %cl" + je instead of
   adding an "and $63, %ecx" before the shift sequence.  Bit 5 of the
   shift amount, which the mask of 63 keeps, is exactly the ">= 32"
   condition, so no extra masking instruction is needed.  Suggested by
   a reviewer.

 arch/x86/net/bpf_jit_comp32.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
index 852baf2e4db4..f99074f9b66e 100644
--- a/arch/x86/net/bpf_jit_comp32.c
+++ b/arch/x86/net/bpf_jit_comp32.c
@@ -756,12 +756,12 @@ static inline void emit_ia32_lsh_r64(const u8 dst[], const u8 src[],
 	/* shl dreg_lo,cl */
 	EMIT2(0xD3, add_1reg(0xE0, dreg_lo));
 
-	/* if ecx >= 32, mov dreg_lo into dreg_hi and clear dreg_lo */
+	/* if (ecx & 63) >= 32, mov dreg_lo into dreg_hi and clear dreg_lo */
 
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
@@ -809,12 +809,12 @@ static inline void emit_ia32_arsh_r64(const u8 dst[], const u8 src[],
 	/* sar dreg_hi,cl */
 	EMIT2(0xD3, add_1reg(0xF8, dreg_hi));
 
-	/* if ecx >= 32, mov dreg_hi to dreg_lo and set/clear dreg_hi depending on sign */
+	/* if (ecx & 63) >= 32, mov dreg_hi to dreg_lo and set/clear dreg_hi depending on sign */
 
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
@@ -862,12 +862,12 @@ static inline void emit_ia32_rsh_r64(const u8 dst[], const u8 src[], bool dstk,
 	/* shr dreg_hi,cl */
 	EMIT2(0xD3, add_1reg(0xE8, dreg_hi));
 
-	/* if ecx >= 32, mov dreg_hi to dreg_lo and clear dreg_hi */
+	/* if (ecx & 63) >= 32, mov dreg_hi to dreg_lo and clear dreg_hi */
 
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

