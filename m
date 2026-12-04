Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374919;
	b=2YDEfOI8tS/hS6qRJaEf5Ff+abISueFhJksXo8f3PxaP44hqljL1uUZroRpJmzU0W4eL
	 zNXSjMvibVqNF04wiK2HH/62MxyDFtMWDWUfBg416yCAShchXGPjLYT7YVhglOnXOCfr1
	 3whe7fXjN3mZaDkNs7+sQO+DUdx5rQB+vqUSDWAK8RaWbtbWT8u5eW419l2uV1dDEGb17
	 NNN4NIMwmUWbVqskMCuw0VxW+7+bCMMP0w55Mm8Nv9owDoqI1on4QT74QFZWC/ZCGhN4l
	 DWz0nfzc91YU/ii9GvuhYoGJJ+kampa1XMB46WFkA/iqz0c5Lygo8XlcCmu98CKQUzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dQhDXDrqz50fCBdYJxxgNTHbErztsD1kTwyKF895zS8=;
	b=wtZ+z3g+JpCi+kUhUVaTE+nExkt1ZDjOBmWnffcfxEdPssMVGJ0nUOV9yVq3aGMgb8gv
	 oUk/mp1h75BQWMwEXdGIkAkUhQtlh/61SmNIHEE8CZ5Qk1UNXK1uZ+jGypJ8SLnQmtIMZ
	 X1NIl0gH9GMbY3ZOW48xVhvZC8uv5FgZDOai+yZZJGpPrXYYNRCE/DmdM9rhPyBADlbkm
	 ldlyuhiscRCD0b+C0gGUOWb8bexoa1qsXB5oQJBAGDg1vf9ZaTqqWlLme3CNEd468jGhQ
	 DSl+zl8gr2VuvKA9aC1YQFFfdiAEfyTXV2w0YX4RCdGlWKUcFHc4N52RJf0KgPksxcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UQJ3He6F;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBB4606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 09:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBB4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UQJ3He6F
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so461925a91.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 01:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374918; x=1796979718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dQhDXDrqz50fCBdYJxxgNTHbErztsD1kTwyKF895zS8=;
        b=UQJ3He6FB6WysqIQCjyVhViGIPwgSXIQHiqPkbrV1cpEVvFLs6feBpvacQcQ9LcHXH
         jar4m+WPi27EjfgEckrsFotlCkthns6gYclaM8w607m7Be1MCerTHSi6I6G2fCtz6Fg+
         ke/fCU1o9bKemtd8PqC0AqOzVJDiFdRXbJAX0JlG6k5p/brERvdzulrxzIhWzUxWOM8q
         yf7OfVA3CwZRtoBcYOQ5Swn7imwFaZfXOQvlAMEWEgwxOG0KYwELwVwUq8rCisDbF4gR
         BMmdQVFxd3RhLrziJklCqW/7lI1L6vFRSNHsOt09Q8/tsBFZieoVmnK/v5664Mf/Mw/H
         1PuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374918; x=1796979718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dQhDXDrqz50fCBdYJxxgNTHbErztsD1kTwyKF895zS8=;
        b=kq8uUqW3aixn2imtWxIJ5VUG8wHwNk8sGAXg1i4cBQo/uIWiEdQs3VJv5m3dfID+CK
         qdHFGYqMejbU5on/yDB/jq5FDI7yE+oYHwvbxlC8QpFR/NXiGVAyEqCwzzUubQqEh1kr
         3c14SFvsgjRMyoYD+0M3y0dB112DAYKPf566mkWWZ92Z9YJvx5b+LfSfkHJcEAsm81s4
         d2T0imaH22MBAH/XyKp2Kt1zQUyQebId5QG5hWgAax1jvyst+KiO/HiyClT+pE60pfrC
         GXpsu6D91nRgTwwFbJ5+bsKHzBy0fM7BAeQm5OR6FiqcWOUt9FOfziCm9YLa0vzzfcuh
         qB/A==
X-Forwarded-Encrypted: i=1; AL+hErGhMRjDV58rWSlwydBbFh9BRTfwgsIalrjUtYcqlB2hGvKQHE+Psao6Cm7DS2dOl/Rt8ec=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+upEbBlpA99l4gOpLNmTA4xPRHyCr0hEPHRredVClyodj3O7A
	geRWoxH4sWJ1nWkc6WpnZPPvj4ye+5avusr/kWOS9fA3EvB1eSmJ97st9BLglu2RkoU=
X-Gm-Gg: AZFdTZcaqVE2hO5ByY5CJDudCr8zrlPK8EFrvIh0QZdiKa/+XkDteUmAkdZ5RQXx9H8
	W0mtVY61EQMG+uDY789XfYzdXz7oe9DNa2kB/UcQ2YgjzU+HtZinAWl/pg8A4DRwBDX1/1sBsuO
	0ZCjl6M6nbAUxq9jmEjGK7iT+IMXm9G+XnJi49cNC0AxHJw+F5fv/mrrsRz+Z6mc2yBaAmrvBCm
	aGl6owtTxKZoEGP69ccBhl3BcLk71MPPl2sKhsRa1kZUF9jA2jLF9gjKbWSBcjCTrXdCbxMAal+
	gEW/1JM0N3y6Kk16IYxzLJLJfbaTi02otCUmhLox3u+xOhuGCo056rPn2mG26WSUXDdqaEpNHgn
	Z6ACS3db8IAJDyXHAwe4nO+VEdfM3NULufx4f6JAtvLIFniU+ATd7y0C/yG0Wd0kEzajVH9C/Vs
	egnGOqdhKCvMjQ3wBjrvRphsIej5XnvRysX4BgU4ApSU2AwtgdaG+KbzwvRk7wXRfscXHkMgYMI
	qjikQUKHUqcHnph4uFVRMWEI/U2/EMrn5BzPcGbc+SmyL2ADj9ZCzh62JTzT72VXHz/Iao1vBoV
	1zPRqd1JrvViSIPXLPDhFOhLixWkoOc2/wcYMYNUriuREQYwqMUZRA1gNc9Rw1C0D4CFLStCaqu
	Cqvckqwt3BIKn
X-Received: by 2002:a17:90b:4fd1:b0:3ad:1da4:2ddf with SMTP id 98e67ed59e1d1-3b5e064ecebmr1077175a91.51.1796374917663;
        Fri, 04 Dec 2026 01:01:57 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:57 -0800 (PST)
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
Subject: [PATCH v12 08/10] riscv: implement preemptible this_cpu cmpxchg operations
Date: Fri,  4 Dec 2026 16:58:56 +0800
Message-Id: <20261204085859.42277-9-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to compare-and-exchange
operations so they do not require local interrupt masking. Use AMOCAS
where available and LR/SC otherwise, keeping the API usable without
optional Zacas support.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 136 ++++++++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index a6eb16cf2849c..d669adf3530d2 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -9,6 +9,7 @@
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cmpxchg.h>
 #include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
@@ -297,6 +298,123 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_CMPXCHG_CASE(sz, lr_sfx, sc_sfx, cas_sfx)		\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const long cmp = (long)(s##sz)(u##sz)old;			\
+	unsigned long rc;						\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas\n"			\
+			"amocas" #cas_sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr" #lr_sfx " %[ret], 0(%[addr])\n"		\
+			"bne %[ret], %[old], 1f\n"			\
+			"sc" #sc_sfx " %[rc], %[new], 0(%[addr])\n"	\
+			"bnez %[rc], 0b\n"				\
+			"1:\n"						\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "=&r" (ret), [rc] "=&r" (rc)		\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [old] "r" (cmp),		\
+			  [new] "r" ((u##sz)new)			\
+			: "memory");					\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_CMPXCHG_CASE(32, .w, .w, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_CMPXCHG_CASE(64, .d, .d, .d)
+#endif
+
+/*
+ * Use XLEN-wide masks to clear the upper bits of an RV64 sign-extended
+ * LR.W result before comparing a high byte or halfword.
+ */
+#define __PERCPU_8_16_CMPXCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const unsigned long field_mask = PERCPU_8_16_GET_MASK(sz);	\
+	const unsigned long mask = field_mask << shift;			\
+	const unsigned long old_field = (old & field_mask) << shift;	\
+	const unsigned long new_field = (new & field_mask) << shift;	\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	unsigned long ret32, tmp, rc;					\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas, +zabha\n"		\
+			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr.w %[ret], 0(%[addr])\n"			\
+			"and %[tmp], %[ret], %[mask]\n"			\
+			"bne %[tmp], %[old], 1f\n"			\
+			"and %[tmp], %[ret], %[inv_mask]\n"		\
+			"or %[tmp], %[tmp], %[new]\n"			\
+			"sc.w %[rc], %[tmp], 0(%[addr])\n"		\
+			"bnez %[rc], 0b\n"				\
+			"1:\n"						\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "=&r" (ret32), [tmp] "=&r" (tmp),	\
+			  [rc] "=&r" (rc)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp32), [mask] "r" (mask),		\
+			  [old] "r" (old_field),			\
+			  [new] "r" (new_field),			\
+			  [inv_mask] "r" (~mask)			\
+			: "memory");					\
+									\
+		ret = (ret32 & mask) >> shift;				\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_8_16_CMPXCHG_CASE(8, .b)
+__PERCPU_8_16_CMPXCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -360,6 +478,22 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_cmpxchg_1(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_8, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_2(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_16, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_4(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_32, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#ifdef CONFIG_64BIT
+#define this_cpu_cmpxchg_8(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_64, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
@@ -368,6 +502,8 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_CMPXCHG_CASE
+#undef __PERCPU_8_16_CMPXCHG_CASE
 #undef PERCPU_8_16_GET_SHIFT
 #undef PERCPU_8_16_GET_MASK
 #undef PERCPU_8_16_GET_PCP32
-- 
2.39.5

