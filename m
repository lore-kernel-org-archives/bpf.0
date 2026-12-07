Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611112;
	b=xSihlf74EhRBhT2Q5FImB4/CrhnGH83DHGkWvC0oAIiszVRG/DuTirPo46oL++uJs5tN
	 8dvdeYhumtKjcAEM+fSQPGV4S/rdk/w15Pk4O/LqXqhvd2ePYq812hlKWG26nAmzq4012
	 v6HNkBvKoE8YIC2Cm5syaIzIwRh1WQbla83m/C057rwmgoh7v2nu7gsGVrFHpXpLd1ktP
	 ryiZREUP1SXDtrn/JA+RweLC8keY8rqktxSSb+o3iRK3JxrpY1dSLNDj/MH7Y8eHUyPSR
	 LyyQCDa7Ku3pym12LEQSpaDpoBZZIcpa4zSzLxiUExsh62MNOwmm5+11Y7pPPsxSvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
	b=R+slszN5+7ypeC2FSwo856qT1p6l4gqvoqe52f0jBXfVyCjF4b5o8ey06QEbqDD2qCmo
	 I4gxV8zPIZSIgCxswl3pM+grFljBYFuvuU6vkwZPquxa8Et/lQIY/eSVlWp/Eqzbp78FX
	 97b680D+0o8TILos7b74HIOJwVw0hNToAQED8bp27VsSKtuolbtPugGcxCNdHcvkPkYp+
	 eZGTkIkLXNfQbNiJe2/ROlLeyh7rHf8UZWIp5PClgrlEb6J4kC1Ohpt5IbrGnK/vWSFkI
	 KsKB/qfpnwNIl/FePL52qRlxsmDUKpBRVhBzHyZTzZBPbQ0uztUJUFc+FzDweB7B36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lbgWkKes;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28519606A322
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 02:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28519606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lbgWkKes
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38747f42472so4629053eec.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 18:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611110; x=1797215910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=lbgWkKes00h8UiQftJiuxpMbwrd/21nQE0qZShxaY4OLeG76GzfEr2LhQfXdO48neM
         Mp88kd7b5eKB4fa9ggydXLrsj4ZJUpYmgx3dwwF8zF+DwLnIS2+Azk0T7CACO/2vRe0p
         VWGVcfpxgebuI+0aqkuUM5hQEKPHd+08C7MB96v2og83XjBstpCvD4C8kpwTzkM4cRYN
         KwsdDzN8dd0+nCv6sMfGOqXffYlfRMQF4/HRtECnvhsalQk5jzoobo1DQHdXOqoU4dMe
         snChdjzpUkgK6/X59OpdmrRp6fx696c3+1zGNrmaBk+7YW3tVQ2P2jyWIdtRKUtXDjT3
         /iig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611110; x=1797215910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=qsOK1I/4TDSUpk98IYGxe3MPL7oci2GrhVXt+EZGIk4KOa2v965GwIoqpAGX6jmDBM
         5ka9C6K9KNt/3Hl63j+vyQnelq44DKKbgo4Bh23nPofGRo7kd3OtE07NSZ/OXVuweXJh
         z00yQ/1SA37ZFuMpqnnAXeNHcb2cdrkBuObQ8KWFCdfbfVZA75nIsBbh3H/s3hu0vAqT
         seKA/o/HyQwFnOs2+WZR+MMbS1lxR6w3uK0pO1uj8F2j+/cVn5MTKwCxhjIwCZHdkMAz
         wZfa5LJqIxn7fXvLZYYqTs4npy2a5GH77D4DHyUxPIIFdT1XECQVFdPlTyAnvjveYXam
         vKJQ==
X-Forwarded-Encrypted: i=1; AL+hErEzmyUSd7wjAt29XF/8P2TU2P8fSqeQ1PvI6jqkrSH89VaHv4vmp60etnBpgXlqE+vzvLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIuMir8PGEI/FBl7sARcJBBWLLrMTIasgkiBQZCY9TJBhQJtu1
	wECtyZcZMiZq4e3yWSjd378b6tetshpxHGhiDj/esbZ0C5Yc/gP38cyU0KczjTGt7z4=
X-Gm-Gg: AZFdTZd/70kn6e8+8aE9/3ZzEhP8Ouf1voMM0ZxeSNzJKTE9kzTAwExS8ZVz8xIWwv8
	Ow8ZuNchelg1gvrq8gvl6lalYlkHFGlrjPs5lENG4vj+Ag0ReTNa/MxhyJ9woCNLtVffZ4P9iaU
	GgC0vne1tpRskFgRSIlcDAS2XlwhEaFj/0jlMqCoyu/wzNfyj7W3VudlVpQmkPNBQKyL0ycygJE
	J7sqI+nZPaXlGynGS1Fi5zckCZ227P3w4FEBemPapU+WYCjHcpVB1NjhTpN9vuzimBJfxhH/Rgd
	bsmAMCDhlYCMuyDWL4WpjRAyEn5NkfFwk0AIm8YH6mWvMFI7X2PpifacRJ3m+U3riAunFUXWDrw
	OB6ndHVy/Vm/7eBAmLevcquz6teWuIs+eGWELRiM0At9yVYpteIYpGdlugxcYNO30De4jqLvOK4
	wfIGVE4mrV2py1lBb0OJUHyzv968WP5Y3zVrZWek12hxFWH3ExpJWBaad3KuLLfc7yq17FT+/hW
	1L3QidDdZHA6YJO/XHbqJXYSIr3tiJjdzmLUcNrjUeZZ4M0cGNjJemmrzaF7wh+YfKtpzXDfG90
	PmP8rbdQilS+jx8eZjPbqM6AwcPoyImWVYhM3IiokNABfYbZoCl4qlUZE17KQSE49XSE
X-Received: by 2002:a05:693c:41d3:20b0:386:aa60:d560 with SMTP id 5a478bee46e88-38752139c2bmr9999566eec.8.1796611109899;
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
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
Subject: [PATCH v13 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Mon,  7 Dec 2026 10:35:46 +0800
Message-Id: <20261207023553.4591-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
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

Void RMW and add-return operations need the same atomic updates, while
exchange operations can share the AMO execution. Provide common
helpers for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 134 ++++++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 008533fba57ff..5f5ea62566350 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -4,12 +4,15 @@
 #define __ASM_PERCPU_H
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/stringify.h>
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
+#include <asm/hwcap.h>
 
 #ifdef CONFIG_SMP
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
@@ -57,6 +60,137 @@
 #define __PCPU_GPRS_END(gprs)						\
 	REG_S " zero, %[" __stringify(gprs) "]\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define __PCPU_8_16_LRSC_CONTEXT(sz, pcp, mask_type)			\
+	const unsigned long __pcpu_addr = (__force unsigned long)(pcp);	\
+	const unsigned long shift = (__pcpu_addr & 0x3) * BITS_PER_BYTE;\
+	const mask_type field_mask = GENMASK((sz) - 1, 0),		\
+			mask = field_mask << shift;			\
+	void __percpu *pcp32 = (void __percpu *)(__pcpu_addr & ~0x3UL)
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option arch, +" isa "\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
+#endif
+
+/*
+ * Keep address generation and the AMO in one recoverable region. A real
+ * output register is required even when the caller discards the old value,
+ * to favor execution near the CPU for CPU-local data.
+ */
+#define __PERCPU_AMO(insn, isa, ret_arg, pcp_arg, val_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		".option push\n"					\
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		".option pop\n"					\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [val] "r" (val_arg)		\
+		: "memory");						\
+									\
+} while (0)
+
+/* The body begins with LR and may branch to 1 to skip SC. */
+#define __PERCPU_8_16_LRSC(body, ret_arg, tmp_arg, pcp_arg, ...)	\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		"0:\n"							\
+		body							\
+		"sc.w %[tmp], %[tmp], 0(%[addr])\n"			\
+		"bnez %[tmp], 0b\n"					\
+		"1:\n"							\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg), [tmp] "=&r" (tmp_arg)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), __VA_ARGS__			\
+		: "memory");						\
+} while (0)
+
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	u##sz tmp;							\
+									\
+	__PERCPU_AMO("amo" #name #sfx, "a", tmp, pcp, (u##sz)val);	\
+									\
+	tmp = tmp op val;						\
+	return tmp;							\
+}
+
+#define __PERCPU_8_16_OP_CASE(name, sz, sfx, op)			\
+static __always_inline unsigned long					\
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		u##sz tmp;						\
+									\
+		__PERCPU_AMO("amo" #name #sfx, "zabha",			\
+			     tmp, pcp, (u##sz)val);			\
+									\
+		tmp = tmp op val;					\
+		return tmp;						\
+	}								\
+									\
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 val_trunc = val & field_mask;				\
+	u32 field, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[tmp], 0(%[addr])\n"			\
+		"and %[ret], %[tmp], %[mask]\n"				\
+		"srl %[ret], %[ret], %[shift]\n"			\
+		#name " %[ret], %[ret], %[val]\n"			\
+		"and %[ret], %[ret], %[field_mask]\n"			\
+		"sll %[ret], %[ret], %[shift]\n"			\
+		"and %[tmp], %[tmp], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[ret]\n",				\
+		field, tmp, pcp32,					\
+		[mask] "r" (mask), [shift] "r" (shift),			\
+		[val] "r" (val_trunc), [field_mask] "r" (field_mask),	\
+		[inv_mask] "r" (~mask));				\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, val)						\
+({									\
+	(void)op(&(pcp), (__force unsigned long)(val));			\
+})
+
+#define _pcp_wrap_return(op, pcp, args...)				\
+({									\
+	__auto_type __pcp_ptr = &(pcp);					\
+									\
+	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
+})
+
+#undef __PERCPU_AMO
+#undef __PERCPU_AMO_OP_CASE
+#undef __PCPU_AMO_OPTION
+#undef __PERCPU_8_16_OP_CASE
+#undef __PCPU_8_16_LRSC_CONTEXT
+#undef __PCPU_OP_CONTEXT
+#undef __PERCPU_8_16_LRSC
+
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5

