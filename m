Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374902;
	b=ntzwTmlF+YTBdOmfLy7QliPzJXi7srtr7rmA311/BTkMURNeL8X4CycxTAnMGxXW12CI
	 tGLlPE0v8+AHkQT8FW0zGG5rOB3Tox+1SKB2ZlMkKxdEu4kMqKalWkTHvhM1sLQUO/lGA
	 H9gq6e8X8Vnj/mE0ZhRVlBJQsxKqqBPDY88SQI7WEWmd/WWaZvqxRie4GDlEEh5w2DDeF
	 1Y5r00fXstyxwngbPuPTs5eZU6aIPERD9GE5Bto8vqgc1axIG4aBrD88RkCylt5Q/pk4X
	 aHbIMsHxbkrn0TkV7/Oax/nf1ECdRIanouvZawnmVV8sGWscKYMs1bRHd4g1F9h1dZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
	b=H4dctVtd/AUjktVdsKHakcevvZo0QKiNZW4TOLz0jHJoDDtkw+7QyKZ35Gg5mMvL9tNb
	 Si88odgnALi4jYWcsVnkGaWBwtNQVirxcURITUIW6tuzaBTbHC140c0ehL02fNA0JgMto
	 Aq84Fuys65qlCP6Sf3U2LEGkV6WFbTodcI07DyTU72UWCwPZodyTA0HToq3l1pyAXsgvI
	 qs7G1Fbh4UVQXfiK32L8jKM3ZX8W7/xQKtd+L09EHpKnlVx7M1ABBMj+JpROtx2pOkb6x
	 cINFm9Hq0MxIwl6pUFc7lW+0TpoxCdngDLrKtJJxqNFL5JnrPZu3WdfKBHUxCWVLgAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZVi2WUt1;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37617606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 09:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37617606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZVi2WUt1
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so491089a91.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 01:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374901; x=1796979701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
        b=ZVi2WUt1OCz2l//zks2L9szHv43cbmJw8Hm68usrY8TcDQYoi7SwEsOo8eYBCDpteY
         ZzZLPbL7aohNoECMNoZTLk2s1wyc+WAfewR/dSrfvsDQ1Tfl1peDcj2C8Cdd+7NBx9ln
         vmYy5c+HO8tWW5jj85afYCB5kpJ1l0xbHLtMxWfZuUmkHw14sZ9sU4vxmXxUlDqanJi1
         vr8RGNq6YEe/agImSWwzfnr2/LmZdNpVYadwEY/J5xCOZAGuiY0QmYAsLgzCNC5Zytd9
         t3hRoTabIpH6Y/mXQ0ggqYNMxiVJmV6pZGP2hOPgKSk5IUFUeNrXEXJ3CRy4wrUDjkF2
         v25Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374901; x=1796979701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
        b=c3j74GCp6xxeP/OUcH+PGpvS+YxllZXeZ4dmBvrIEic+HOuJfMZd/UZ9K9fQ4gYbkO
         f6R3ihLSzfaU/bXjPBa7xo7a9vqkvxz4bVIN6KeEWS1r6Q9dn0FY9xXMORSL2necmKS5
         +YFIFZOB/nnwYhBsG4U5geGBqqt0j7UlaLc41/0HDNIIgbLklbT5Qsrw2Xl9keKb2g32
         BwThdbECrKhuTZqT0/nZJalX1LOl11/4Va2opCfYe9C2H+8NDLYn9WChmyJ1x4/hBiMa
         wvWnCeMuX7oelet64uMRk/oTZVb9zA8m4omPOsj55bsz6GqIIg4CMZIPtTxQzoNxSFff
         hLyw==
X-Forwarded-Encrypted: i=1; AL+hErFp+cml6dVsreVBBKmPMtydIQ2OVf8w7Q2GBiZx4L0kUthV471KmyiNkk8GemahK9TtcAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WZStkCNnxIGS2Fnqbx9Iqp+38YNGIPGJMlB/uX52q0GgpBMkA
	/Wmaj0tbN5oIqcyQiduWB2sUaK+0QOb+T266Vz08BOy1vs13UyeuiYd3+N9dXmPLpuY=
X-Gm-Gg: AZFdTZczhkIGBDqvZo4PVZ5+SbdwTDAmvpJVehh5XL+/r8ISOqYAZOmEM5V5CNHiMIH
	p/8kMTNL3f/P/qnbpmWNDx0YiEhw0PEW6J5TIwMHBqbuU59/cdLyySsdjWlVyeUm6FKugf7pTlB
	CFnMqH8CtcDgMv/iUSbKSN+bKfn9JdNNm0CcdFwrxWkDgbwI6ev2Azqf1FvV28oFWhTgPVFddgI
	S4jfTPTxAcBiDytFdS8AOGPLCcp3SRMQ4X/x6nxftR24q1NVWTz5AhaikMCMkTXB/8jR3gG9kmS
	9PlcxjkrZt2zubUlbptglDTcjQEJQRDiHyGbEHNm65TsUKh2hx1zgtUi+pje58BNdHzvFrsAZpQ
	SmkhGNT37+IXuyDetRWfJ7rIgrToaH2bPadEc541Q+27AZw4vG+uWxJ1b8R0sT183MRAIbcqKxz
	DZnBht37lNh7NT3uiOkPd55gRG8a3nrFEzfAAPc4tqF1wsODWduTN0QrK7vdJkOk4MixmB8x74N
	6IF5PcmpiEL/sITCQdt1zKoqJFbd0Og1IKTnlaDlj39FMFx4q43uimm4UMlAOeeThoWSD9AEhnV
	YMwe1X5anGcXRy8V6fuOMj3nuXAUBX//BBFM+9g1YmCNemAQttnjY+L11Y80jSlhAF9b
X-Received: by 2002:a17:90b:3d8d:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b5e06be122mr1250230a91.63.1796374901041;
        Fri, 04 Dec 2026 01:01:41 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:40 -0800 (PST)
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
Subject: [PATCH v12 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Fri,  4 Dec 2026 16:58:55 +0800
Message-Id: <20261204085859.42277-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index f67dc601287eb..a6eb16cf2849c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -240,6 +240,63 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sfx, sz)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(.w, 32)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(.d, 64)
+#endif
+
+#define __PERCPU_8_16_XCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, rc;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[new_field]\n"			\
+		"sc.w %[rc], %[new], 0(%[addr])\n"			\
+		"bnez %[rc], 0b\n"					\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new), [rc] "=&r" (rc)	\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [inv_mask] "r" (~mask),		\
+		  [new_field] "r" (new_field)				\
+		: "memory");						\
+									\
+	return (old & mask) >> shift;					\
+}
+
+__PERCPU_8_16_XCHG_CASE(8, .b)
+__PERCPU_8_16_XCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -292,12 +349,25 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef PERCPU_8_16_GET_SHIFT
 #undef PERCPU_8_16_GET_MASK
 #undef PERCPU_8_16_GET_PCP32
-- 
2.39.5

