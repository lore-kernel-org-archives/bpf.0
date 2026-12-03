Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306171;
	b=X6KwXarDD7A1vCD52cXo2+43aVxjMEeDLAhuyzyrpOf0teUawSfO1+wKGYjuYBHS3FB4
	 RvEVlGG4ZPmvRXM7JF3KEupOtW/JkLkrig4ejCLPiHF7gSXbW3uBC1s3JQNkGWANJSeWM
	 G0yhi5T+ElEeoKQKi8PNqlCZb74jxq8dfTU8O037OJQKFGIwn+kib5m2Z2G+j6pg92/aR
	 Bss0rmL62JSpyxYXHazRHCPJpCk1Bn+xE400O1yVSGqXoF/dzhxhaHqPqjHQFok4nIWDO
	 OPf9tHStO523vfgFJGgnUzadabcWRDkJmSbWHoxzhQY+QocJ+wNUqpw2T9FcBhVFcKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
	b=oPN0KFFQE956MbmHmz8gcfOhHSBFvO9SVp7JyiCvu5Ckm4YvvfyJZoNHRPqb3Fi34gCM
	 CGtIax5HZW2erOCn7JSAseqi9x2AG+nBhUDJHAA49LuPyKti+Iwr4SXkKnZPcqZ7FDO/p
	 Jw6DJ/G05YbYsZdUWZLfN3J5brukHQCQe/INyqxgk3LnmbAiHvBCxkXk75yP27KGhbJqU
	 4S4Q53T0lFZ3FPp3xFewx1DVG3Re2tD4OkBn0z2ySXsxNtzoch3CGV1kj6nHtvWbiFVgB
	 eXtJujAmbOv20/nz+0JmK7f4EeWlbI3awlOYbbSl5WVX69IGZ74DWUvn1X/BS6f1h7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="b/i+ORzw";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F84606A32D
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 13:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F84606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b/i+ORzw
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso6554039a12.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 05:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306170; x=1796910970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
        b=b/i+ORzwkZGJnu6upH4006nDVvtng2AO6WPJTtz84cvKbEOcPAYB8ExRY1xIKcIss0
         EWhZJpnLf+7FwqwfUD62x5J0FeUAVR35nr5YMccXHGMsc6mmezyUciNFYod5l/dNadJt
         NvF64lihFUm5aSNsJKgt/M1dyi05Dj6eebLpBY2UL4rTsGeXafbXeqHV7oYviNupLi2q
         gCrUyiX0QF23+yaCdD8oT0YuVJP9D10M2eIqIXK68PpiRBF16BDvWW9MqP1zEdO738KY
         IVsh9OeLNEXoOA6e72k1XuXEZJMArEmf0LROg/jumhz2RBJUrooGFuAqNMZNx7hpKJ0A
         7dHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306170; x=1796910970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
        b=EhsxXeWhuyTIKy/+J06uwMoHu5g9O5PIUmL9Knr1uDeZenerNXG3sX/DIxOGWAV8Jr
         rUILx7trVeEJl+ApNl1fpb5yvcT3wuZHbu8RHDTjhAc+2kYlYfA11XHzrjRH+ZLyF71F
         73U5YloBH2W5bfCdSeia3URMOBZk2Zq+gK0DQcQvXP5FShVfTIVQaJPdFOnPhf9mSW/e
         b83nBGtf6+i9E4/Bzwg7IpvJ6eOH7UrVhOdYdPDWHfdk6lQ/npvl//t5mDAu7lTPAxQ2
         FJOwVkUQ5By9U5H8rZGbfUvhFHzSs//HjZ/sceCjXJQlLYzGNV/yEmsqXczT64U63L9+
         yW8w==
X-Forwarded-Encrypted: i=1; AL+hErHXkUI9s8fSYyaS4EBYD/EEub3gnxl+v6ofrPMab5UN9OcU4mkfER2q6oq0cEvveoYFhVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fxuBJReXtyEAgOfbmzsGASyo8/KQk582qpdianaVK8sl33zbY
	QH0/bpwgLLrAjvB21p6xOy5hXy61PqeVg3X+61h+2ipekQNoP+IVMH+LwGZNUHXgtMc=
X-Gm-Gg: AZFdTZezHnMGBCOjYVxXqveZwzQuiZW1X7PGn+C98XBYE5opRuXyfZRePvahvhgispZ
	21YcR0TIvZYF1TMIzk5K3tqNiZk6FZWEiLRGtnmAjofZZvUeOoxgyKBrAwQQQhMP+R050ubkh0h
	Nc9vHhHb76wotwzE12Y7MYUVNHYHlqpI3YjYMBA7AILVSfvT5zl8oXxV8lk5vubKIUnaEovBC9I
	67vCEWhcZmD8K7V2wGgLl2Fm4qqZl+tKKkW05Aag4+l57G71+LgzweOnsflNOpPB8SNak5jBh3A
	mekkMIx5wNGZF2tMq4pkCvI1tZAMJgr2r0cIGXRkWaSiknkupLq3GxQUyB1YTaZSUZdvdef5bzf
	B7iMMlWEJ+2Oo+BCZmR5LBcnVVlgFl0j95UYDR/vZCUMT7Tpp/VAIUSt6earlzXP4K58LsCqBAP
	/xz8oMun3db7rPfSj1h8/Kd7v1MYikeiNmz3/TqT+t/wMgKL5yudV8HdbHv58w3I79FVgYdahsI
	VMLrk6/kQsEVPk5UQeHMGWZrK1Al9Ligdb1x7jpDwythq1VUmtc0TIlzUvy0yhtlw7PG/9L2/4t
	CT3HHEzuMgSTM4UFlJnx2vzwBdZOAluvBxQkNSzewdirC9U06TIbTBx2mxKTVm6RV98NMEVxwwh
	lpr7YyLcVWt8o9A==
X-Received: by 2002:a05:6a21:9191:b0:3fb:1bfb:ff29 with SMTP id adf61e73a8af0-4014e74d624mr52106577637.69.1796306169610;
        Thu, 03 Dec 2026 05:56:09 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.55.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:09 -0800 (PST)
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
Subject: [PATCH v11 03/10] riscv: add common primitives for preemptible this_cpu operations
Date: Thu,  3 Dec 2026 21:53:21 +0800
Message-Id: <20261203135328.32990-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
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
primitives for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 131 ++++++++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 3cd60ef18815e..a5ceedc934b54 100644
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
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
@@ -55,6 +58,134 @@
 #define __PCPU_GPRS_END(gprs)						\
 	"sh zero, " gprs "\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define PERCPU_8_16_GET_SHIFT(pcp)					\
+	(((__force unsigned long)(pcp) & 0x3) * BITS_PER_BYTE)
+#define PERCPU_8_16_GET_MASK(sz)	GENMASK((sz) - 1, 0)
+#define PERCPU_8_16_GET_PCP32(pcp)					\
+	((void __percpu *)((__force unsigned long)(pcp) & ~0x3UL))
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option push\n"					\
+	".option arch, +" isa "\n"
+#define __PCPU_AMO_OPTION_END					\
+	".option pop\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
+#define __PCPU_AMO_OPTION_END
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
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		__PCPU_AMO_OPTION_END				\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [val] "r" (val_arg)		\
+		: "memory");						\
+									\
+} while (0)
+
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 val_trunc = val & field_mask;				\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, field;						\
+									\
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
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[field], %[old], %[mask]\n"			\
+		"srl %[field], %[field], %[shift]\n"			\
+		#name " %[field], %[field], %[val]\n"			\
+		"and %[field], %[field], %[field_mask]\n"		\
+		"sll %[field], %[field], %[shift]\n"			\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[field]\n"				\
+		"sc.w %[new], %[new], 0(%[addr])\n"			\
+		"bnez %[new], 0b\n"					\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new),			\
+		  [field] "=&r" (field)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [mask] "r" (mask),			\
+		  [shift] "r" (shift), [val] "r" (val_trunc),		\
+		  [field_mask] "r" (field_mask),			\
+		  [inv_mask] "r" (~mask)				\
+		: "memory");						\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, ...)						\
+({									\
+	(void)op(&(pcp), __VA_ARGS__);					\
+})
+
+#define _pcp_wrap_return(op, pcp, args...)				\
+({									\
+	__auto_type __pcp_ptr = &(pcp);					\
+									\
+	(TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);		\
+})
+
+#undef __PERCPU_AMO
+#undef __PERCPU_AMO_OP_CASE
+#undef __PCPU_AMO_OPTION
+#undef __PCPU_AMO_OPTION_END
+#undef __PERCPU_8_16_OP_CASE
+#undef PERCPU_8_16_GET_SHIFT
+#undef PERCPU_8_16_GET_MASK
+#undef PERCPU_8_16_GET_PCP32
+#undef __PCPU_OP_CONTEXT
+
 #include <asm-generic/percpu.h>
 
 #endif /* __ASM_PERCPU_H */
