Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374835;
	b=vLwpNEcfRBfba6gGZLYLCoKWRXa2wVuAVQ6vx5rwagk0lBCK/PiaXREOX8CJ1C/7+wyE
	 Q6cTLj7amHJqyiqyWiElWfKUtxieYyyiGyklFta8oKjSleI61U3a/LZAJc1okvHeDfpEM
	 /G78/p4pxFBNng8DFMQ8uFHX4FRwrMLJmdPniaNJFKkWnbul+Rh42LvAH6EoXMGAzrp21
	 HyVbJJ0w0zG3b0ofPrkFe2sV3STHXY7gOCLu1esov6ePOVtrCWoDp6InTN7wG1i2HMgFB
	 cJut/UMhM5dJ53xMsxNRsW0C6WsULtQW+tlMmWYOHnZUjD0K30KRBvpfAxCpDNZhkow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
	b=fiyaJhLWGVbu1qzEq5c52tHkm54elBpBc1DV6L6Mvw5l0BmIWZOUowHge2ZTH0w4CFwN
	 o2v1xpQzcfgl6IoouNL+AEd6NxuGKqPMa5b6NFhOipm0KCO+rtfLIXRArQbM6j/gohWbG
	 gFmvRijPk0f1X/x52SmaGVL3IcTtkLtvp3ed1v3m32FP8zq5pxY4fkmufEb4+OmSEkoZm
	 AOSPTbSuI7Xw62bG6AlpAeGcAxJbubix6ExArH58zkkYSyFHWOZ+pGC3TF7LYL+rl7bjY
	 fKNmS4qGbT+dBMGyAiY85T/pr45p7Fi1y8x4F2vkDwO3PqQFxzQDBapbOHsRwdnJfnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aRQAlgc5;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA7F606A32D
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 09:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA7F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aRQAlgc5
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso310912a91.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 01:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374834; x=1796979634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=aRQAlgc5vjs085YA8DDbFoCIC/1trtCric2edT9bThPQ1HTggCcLErlWriYmbkdtSE
         3K4eP2h01+knycctGfB1FxkPOzZHGzT9Up1+RwTKTIPItBZ4yRPoD0gkclmz/g/Xfq32
         m6tXAZIYU2zwylZkphIdQXjFPOI5nK3c09SXb5ZFRszEPwU9gws2bOVhLtYfIJypklQ9
         yf34ccb5IavahsF6XMl8GONlrirk3kcUtbbJSlTQ/SSq+bqQczCclzeUaWljnkKMf6c/
         cGAhUX0tWBFqMjAaeCaWRMAd/KA2mdEFG6M/kmxWHSAF6mzJZtFzjdlLkF4Y+adcD2MY
         osOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374834; x=1796979634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=bTBjFYiHlDLmrcaGY2JWk7H3JLFYqPALkVYsIcYQBb2RNRjUkcQXVuT/PE/+PaDvdh
         OIN8enmZ4kyAGWZzFRf0R1zttkf//6GL8ZOZvLBRv9QCARzW9nR2YeIDCvjTGvjKQ0H1
         mOsxAlhsV79T/jQiHAw/gCKyJdt8BX4NAE396160W5DhhESDGqxvaCpwvwXCiYZd4aUy
         QMuU+BsOJvnqy9HtgS5rzlQ+VFJKODuYx50z5Hd10bzpbO+SEV6EFY3b8n5p9kAK7ifJ
         kI26DsILv/u5Z8bn+CTgbiNSjqSLcGs82P56I1bbRJ6Y7CYngMm7c5Y/CGi6qoLbG75E
         D9Hg==
X-Forwarded-Encrypted: i=1; AL+hErFbbLqDmX9wWZLPSDsnir7v6YCotZw1p9A/sxtkS4y0dtQ8mCJewl/haozbVf00JmG4+4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LXmZaJLh3BaWsJdSTKls836Y4muFE6QDV9Uzd7S887m7PnnlA
	vEAXKFC83EF+b4JXEOMi1i0XlfAxI5fferPiLyqPQ9f65MUza+cgc+7ZT92sUBuF1ew=
X-Gm-Gg: AZFdTZey9KIFpWV3ZP3EYO3rssl5fQkZHwR5S3qAQvQ+bmxmrEDt7xILfr2bJ55iHH9
	ek0Cuc9F40A6i0NYbDlyzw2e60QpmL0ZBEIW6z7GXS4bhSiI9Fw6epNy+Pu9AqRkzz6KayxTlBi
	2qMiEboEdzULggLCBuazujbcgdOE0zDdfVhMn0QxVfGazMHDAt3UyWcWtQYl20/luo2hp5HSgFU
	Vd1qGxGoAjBI+nLoughoItYKuIn2yzCf8Qm+ytNtR9h3ktk0IqSeeneTl5Rt43DCQCJa70eo9/I
	cN0vS/bHRTiwTONc2FI6O4IqdrBJPKd9jyPwOpaDxQ2Er3xRlErmVotntPXDgrj4DYJfW4pcUIK
	C9ZkZbpPPiyfEDY242hWbMZtZJTHt27MfSD7MPMCLETeWXlbHhDHzkyj5I+mSOjrquYTLrzXC6C
	y5g8loifi/jiJw243BTKR7md6Og0gVktt4bamG/CcvtOrOU1aVhy9/cQJf63lH6X3WO1+HUcKXX
	uI5THYrQt97p2buirGqIqq3ER8kt3VLe1xq8Ky2MGihIjQlIsyX49Zw7Zfopp7O0TO6KYmozh9h
	vEry9dAcScyMlrKQHgvyLns+x/21CVDTaGCMB5k/3LBgjMJsBoaThSshQSnIL5xf2Js=
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr1240358a91.15.1796374834168;
        Fri, 04 Dec 2026 01:00:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:33 -0800 (PST)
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
Subject: [PATCH v12 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Fri,  4 Dec 2026 16:58:51 +0800
Message-Id: <20261204085859.42277-4-cuiyunhui@bytedance.com>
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

Void RMW and add-return operations need the same atomic updates, while
exchange operations can share the AMO execution. Provide common
helpers for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 131 ++++++++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 4d88c6830a7e5..6fc4cfd6b679e 100644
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
@@ -57,6 +60,134 @@
 #define __PCPU_GPRS_END(gprs)						\
 	"sh zero, %[" __stringify(gprs) "]\n"
 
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
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 val_trunc = val & field_mask;				\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, field;						\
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
+		__PCPU_GPRS_END(gprs)					\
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
+	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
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
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5

