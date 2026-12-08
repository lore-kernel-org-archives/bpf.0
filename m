Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701838;
	b=O0Y3guBOKRamIooD39Y7o2p0XYGwMBv21oMVH52ylwkhKhzuBMFekPtfm/HBCL12ZOzB
	 DAdd6pXworRh4HyWE65xiXBVzO2PmzmBKv2yiR2DpxlCaRo/zUKQXRKbWd8kSs/rArwP7
	 eJ7vMHLONgU23f3Iuh5/PirR/YHomjQ/SQeAOjeLYSpevDJGHvAim70dwbKQUg0CXrjFl
	 vZgg5lcYNW+5Zr+Jph1Di90/jQlJ9QBkFos56A3rVidoDz2Il4RSgzLZXd2xBEwv0uwqW
	 xhPwjHE8o5SnUEN2cNMZ+wIwqN9fiaNKuz5oZwPw9BnDZzG+aR0A3YN4gmdR5tUYD4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
	b=xdNHHtxxfOh1h2UcHDSmY7gAY/c2vqorbVj33YwjbxSI9v7m2av+4E3cpY15bCla+mdP
	 z7kkEOlBPr+0M0pDR/YLanpXInNI3J/wuVfb5QVzZr0OJ9SVdBXz9t0i7i8ZtvFO1zEoq
	 IysXalrNvlnZWdSo3/lQLKhoAaLg+6lJFPCg3zQfPNhphe0nZt1um4OcEU3TU2LwbQaPi
	 v2Cl8Tcaum1U/QRAqr9n0/VUnY0CeNxbSQInCOLRPCtO8I1FDDFZl8BlRo10pW3jsFBsd
	 PblcVYb0Ko/fFbCFlX57Oah6H4yYCHzFrOsJ8/YeKHPvIws78m6ciQ7tzmkiucbdApA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fhUEOsnL;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D67606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 03:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D67606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fhUEOsnL
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1085974b3a.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 19:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701838; x=1797306638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=fhUEOsnLMuvIJegp87/j9ukbriIX4HcGmn4soojq9ClZ1L3k7VV4YXNAVtS2b586Mx
         +oWO67ZIk8s6O2MPhf1Rlnfiex3i4XWE2Y6wCqpPh9psSf/kympCJjWxAOzTvCPdt370
         SColBrcrYIX85pnVXOrx26mAbxBuR+riy9iEzOT8dxJfEdTcf7/P2960BUd1+F/pisM9
         dei6g3PrVbahdtj50x04wBQTQiMLRVn/kDyC0Kq8Fyclg06qBTvpXHOBbgzivxS5QZI1
         gGMquzvPi2ePT6ysvyWzIIBcFJM0O6a5Ogwc9IOGwiIKzxJN5KZyD0wtWxo2juzLT1Kt
         aPFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701838; x=1797306638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=dKhB6o59SavpzM54NRyLiYfFevCM0BTf4/8y4KoCORNHc5xmG9bjDi8uSR1mCWCo5X
         mtPTPZ9wwggfoUOHovwT2YgqxG3wPooITL5RKtmeMTEN3VwXaLutl+iUZ/FiMJ/PfgME
         YOGGhHoaRh1sJQ3y48iKG7gMO7KOBrW8ktksNTYCNwBu21IndcCL0a2iMLj1DNLtYJIU
         eEyi36QdL18e5L1VBGK5+lLPNMhxoSoYl6yr8U89TOCoVKJpLSOOAFw5E6yeM999fAsu
         5NHyd0J9CCzALzPF/efvNhZEk5l7BoPuSjzIY9Pw0H19ZccK5Rr6bpHGcRnLpLiY1OOC
         +4fg==
X-Forwarded-Encrypted: i=1; AL+hErGXR+3nxKh3eKj9DtW/XrN3UONwzL4iNTnU6KwMRBGPJDTSjVhEEI90KpzSXDDLuNP+oDk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/w4Br/C9VWx1oE3n5NNW2MQS9HF+QYtRsdZzDlGXgHSicgejRe
	rPaBKgu3XTx4MKIfkXrQnkkqdPLbmmowRWjX+Rmfs+N84Rs5SKtRH1NeKdHIR7Dl8Qo=
X-Gm-Gg: AZFdTZePia+qQcEoM7c2QWYUCzkcpQ1s19cyzzUZDYvx/rPgGF7rW2bo6Dt0w7Mbcn7
	d9GYpf4sllnz40v0Qgopf6n+Kfa4xM5M5qqwwOPz4UI6f74eopcAocvBd+AYkjdq9u0OarhHAEl
	kzOxBiMtI1zheytk4XHLJAWp5Tzu9UKD4hHrzUdEW+PrmmR+lyE8HWOQTCkixFVBWm1ExLldnAd
	38HhU5Pyv18INLdCX0nCfzijnUTJlr+R6mIISNDEqK/QtavEzhWrqntBRE890HpmrWqMJo34pEw
	YhznwHsoGb6NTKbpyYYOd6R2n3FJWCujkeLi3XRmz6esPigU922N6md4If6s2kwrgGOkjCmgEt2
	IqpqXofVIJKSG6XpI8Z/vJh2J7unyfbO4eh9AxU0yiVVOWCIz/0F1GEmvp5cLEdh/PP8zWdwWml
	cCq/VI7C2B4zWSAc3zmYDcCi9RMIiY42AavrgIpXI88Q09vtCFjIUcDJTpz6Zlv4GHCiTWmm812
	tLKSuG3GtvDoSYvKiQDCThn/4L+2HLTGr+JsURqzPFn9tFkff1h6U54afN/3ERa+QcVSPyn0Iov
	hYF/pEcKd3lx4XKNBRowvCMHVhYX/0lhHWhah3iMl/5CVIX36KAwZxFRGJbFNsI4dJ0=
X-Received: by 2002:a05:6a00:2e97:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8de2e5cdf66mr11771881b3a.51.1796701837583;
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm7043838b3a.18.2026.12.07.19.50.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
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
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] riscv: clean up AMOCAS handling in this_cpu cmpxchg
Date: Tue,  8 Dec 2026 11:49:23 +0800
Message-Id: <20261208034923.62248-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-9-cuiyunhui@bytedance.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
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

The native-width and subword AMOCAS paths duplicate the per-CPU address
handling and operand constraints. This is a cleanup suggested in review,
with no functional change.

Factor out the shared assembly while preserving the expected-value
input/output constraint and helper interfaces.

Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40bytedance.com?part=8
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
preemptible this_cpu cmpxchg operations".

 arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 275abdd1c5a76..1bb2d7e5d992d 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		".option push\n"					\
+		".option arch, +" isa "\n"				\
+		"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"		\
+		".option pop\n"						\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "+&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [new] "r" (new_arg)		\
+		: "memory");						\
+} while (0)
+
 #define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
 static __always_inline unsigned long					\
 __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 			   unsigned long new)				\
 {									\
-	__PCPU_OP_CONTEXT();						\
 	u##sz ret = (u##sz)old;						\
 									\
 	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas\n"			\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);	\
 	} else {							\
+		__PCPU_OP_CONTEXT();					\
 		const long cmp = (long)(s##sz)(u##sz)old;		\
 		unsigned long rc;					\
 									\
@@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		__PCPU_OP_CONTEXT();					\
-									\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas, +zabha\n"		\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,		\
+				(u##sz)new);				\
 	} else {							\
 		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
 		const unsigned long old_field =				\
@@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_AMOCAS
 #undef __PERCPU_CMPXCHG_CASE
 #undef __PERCPU_8_16_CMPXCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT

base-commit: 3e9715c757358569d1fadd1231c04667139d0055
-- 
2.39.5

