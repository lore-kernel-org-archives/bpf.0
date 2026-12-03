Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306136;
	b=P9LpULJhDgNntY1/0sVujCPHrEH/GBUt505XRLxfh3dFCWtyPhdpzwvIuAwGzdvtjs7V
	 WyBjvOQ30AxQkInBNG+6T4P7ooPACmuwhUKf10Dun/o42pfdPEmaYKGYYSoKXNcuowYFf
	 /pJNXQqqdQ+bDIS/9AsiNn+z8xIMy6SiPmfFQ2upM6GM1J7yLsYaTUMVrQ1wKWN6yQkJc
	 bFP43CHz33jGXTJQGM+FaO6GuJ/CJVDsr11LRND/XK4/+RyTxNuARl+Q7gDUzMuDNgtot
	 PkLROg3/h8Pk9aOsqKP6Myc5+spJ76HPuAHuyHmf0o26LU5B43AQS64Fae2365gPgdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ON/MnHTUd7jqY/WMAlyK/PQDMnmgukIRKgGTnbvyIko=;
	b=4A/WMJhp+xmgtul0NlqyzCVq3ljmoY/RPeHywuoKpnDMSqCrvHrSc1W4prf33Ry74+aT
	 K89X/vGU8p9zqZX6VCrmc2IuFllN2LENO/zAHpvuffiA4xtY1F6yvk/QDxRyoHar4PH8O
	 33sgudDFuZklF9TQGGP8NrRcCWqR8syJuFXybOiSOL12zqRJBpWDyip5wZlyDcrkEQBon
	 AAbIZN7XW9LtcvrowU2QfbP+TQZj74MP9tIB/j/jLRf2KUhcEYBfd0YrWamU1wM0tPVqv
	 mdQLAo39olHCB19QUQTTusV8YdZcmgai36mKmBOqt/68IiFQ/nPdPydeF/k1uIeXbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QHgWbr3T;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB347606A691
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 13:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB347606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QHgWbr3T
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so9040506b3a.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 05:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306135; x=1796910935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ON/MnHTUd7jqY/WMAlyK/PQDMnmgukIRKgGTnbvyIko=;
        b=QHgWbr3T1qYkBqe4qzXXQgtpvd07lybbEXo2Hbf6rDaW4fOxO4iw0Nv7KRwavUpplN
         Z0jYsAdm+RRajGCmT4laxzPraCHhbIPauGXNnproY3xsJvmzR8OOQMgMgH7L90nFWCU7
         9FolCr54QbCfCgZIy/R70cnh4sB8cJprlDVBsbPp/KtGXm1cu8xGNRdVKr+HeO2miTeL
         kNnczfZieE43sw0LZvl6RMvftOSYMa9Uh/kjIxRJq0/z/Fz+qx9H0bV1xJPjarV5pBPK
         0NuBhf5akztNWqxtOzADhvc1P/9CPTB7BPQFlpIQ0+q1cuQ/lklPYRyNB5hRbQi7fS6K
         R46g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306135; x=1796910935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ON/MnHTUd7jqY/WMAlyK/PQDMnmgukIRKgGTnbvyIko=;
        b=YUMMFBS+KPv+Pz++1qqIpjo+mChG9EXzxRxjP/VRQbwJhlJJTE/vTQ0U7Tby6V0HIo
         vbnJRCIQuFcveOuqO/n/4Ac/Nm1vYK7HK6hy/0lyf0CdYDtjpsW9t0MjxzQ2yPDfPinB
         kMGV5vq+DJwhB5pWP6W2aDdQxJ/ozzVEUDvtsSze3QTAjebPh9pVGnP6WdxaRJSecDHq
         l1T7d3FH4ahmbB5wl03MxvzDiQsHLmBTneeJrMj6gKLAYYYwCrCcTA/n8UV7lrGx8NXS
         MzFJ9KUUjFKJgVMsoJbnC6eDCsjix8PZ80fVdz7xWPrIq1DAejkPzZJGAptx0gfW9ABJ
         fxsg==
X-Forwarded-Encrypted: i=1; AL+hErHIlDgLRNQ3UvZZjdFih0k8LjEiZAUqDXS3+TcIN5k5wOmiDYUrmTTwH8BpHbxv/VkRpOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UFt3uGZA5/5dncWE4AAMbzTzjtsuAhCrkY0UfhE/K0L8i4Gsg
	bhL2R0tjeoaXKnSiDFsVwF1gqg1mQ8Ltq0PuR5TAtaOfvEaVfiG0rRqCsrfcLmIW2cc=
X-Gm-Gg: AZFdTZcS0wIvYNDNxdHPaE2IbFj9b2ZshNDO6R0I2mapTEfN4FjJ0bYRCgLJZGh2gdm
	2IRhf17ZGk6Z9FhqhkfqUtVXgDG+ELt1flxQaavfRIGmXhoiINfnsmGIl+SKzAxB4nYlNKPtW2a
	/5N8h4k4s5HjddKtUb01N0/4SglWMLpfrucqP0UXGw+Kv6gZz29a7P9eoXrBrunCXv0tBT+sAI6
	8rnHNtr4gMq5al903TpX2MQUO+wqkaq3dzPG6vOSdYo4O6GtIFzpVjbZkBaWRIFOqxkwx3IDHBU
	Pm8KinXlykWhZEds0XTY5F9NkuNLUxsLEVXL6OcTV4iNcH/LhRpkYnLkt85ZZSAASwKWqiHgHcS
	zQdKgzth/tLNa3ELynaucKjtfx6vZnVFAYqKYGqMUYKO1FCcW+d8QQVpn2gnro/u0XrDik24ZdD
	rrdJBGucj1xKE0QX+DKMNjMfJIcFLeD/EVW+xoBmDnRtnv0HpxrpAewYxT0W9lFG2L6kguiE9U2
	dgFxNbdTd6hzbxTgKuMXbnI2Ws4T/FDJNxXddWlm/GQEQcv4WUyZq7Oww+6hjjO6Hw8mpLZgNjM
	RasLiZpWekLzoMlY/1EG5lxbvcLamBBNpNv7fLxpGYdJdyLd49YHakN/mxfofJcgFsN7
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr46704655b3a.51.1796306134939;
        Thu, 03 Dec 2026 05:55:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.55.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:55:33 -0800 (PST)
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
Subject: [PATCH v11 01/10] riscv: store percpu offset into thread_info
Date: Thu,  3 Dec 2026 21:53:19 +0800
Message-Id: <20261203135328.32990-2-cuiyunhui@bytedance.com>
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

RISC-V currently derives the current per-CPU offset from the CPU number
and __per_cpu_offset[]. Cache it in thread_info so per-CPU accesses can
load the offset directly.

Initialize the cached offset for the boot and secondary CPUs, and
propagate it across context switches. Set it before each secondary CPU
startup, including parallel bringup and CPU hotplug.

Link: https://lists.riscv.org/g/tech-privileged/topic/risc_v_tech_arch_review/113437553?page=2
Link: https://lore.kernel.org/r/20260826012457.ig3rfmji7vywf6kc@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/asm.h         |  6 +-----
 arch/riscv/include/asm/percpu.h      | 14 ++++++++++++++
 arch/riscv/include/asm/switch_to.h   |  9 +++++++++
 arch/riscv/include/asm/thread_info.h |  3 ++-
 arch/riscv/kernel/asm-offsets.c      |  2 +-
 arch/riscv/kernel/smpboot.c          | 10 +++++++++-
 arch/riscv/net/bpf_jit_comp64.c      |  9 +--------
 7 files changed, 37 insertions(+), 16 deletions(-)
 create mode 100644 arch/riscv/include/asm/percpu.h

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index b8bf842d4c136..06ac38f733b0a 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -92,11 +92,7 @@
 
 #ifdef CONFIG_SMP
 .macro asm_per_cpu dst sym tmp
-	lw    \tmp, TASK_TI_CPU_NUM(tp)
-	slli  \tmp, \tmp, RISCV_LGPTR
-	la    \dst, __per_cpu_offset
-	add   \dst, \dst, \tmp
-	REG_L \tmp, 0(\dst)
+	REG_L \tmp, TASK_TI_PCPU_OFFSET(tp)
 	la    \dst, \sym
 	add   \dst, \dst, \tmp
 .endm
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
new file mode 100644
index 0000000000000..faf9a75ec66d7
--- /dev/null
+++ b/arch/riscv/include/asm/percpu.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef __ASM_PERCPU_H
+#define __ASM_PERCPU_H
+
+#include <linux/thread_info.h>
+
+#include <asm/current.h>
+
+#define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
+
+#include <asm-generic/percpu.h>
+
+#endif /* __ASM_PERCPU_H */
diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0ee..1b11c79847610 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -107,6 +107,14 @@ static inline void __switch_to_envcfg(struct task_struct *next)
 			:: "r" (next->thread.envcfg) : "memory");
 }
 
+static inline void __switch_to_pcpu_offset(struct task_struct *prev,
+					   struct task_struct *next)
+{
+#ifdef CONFIG_SMP
+	next->thread_info.pcpu_offset = prev->thread_info.pcpu_offset;
+#endif
+}
+
 extern struct task_struct *__switch_to(struct task_struct *,
 				       struct task_struct *);
 
@@ -143,6 +151,7 @@ do {							\
 	if (switch_to_should_flush_icache(__next))	\
 		local_flush_icache_all();		\
 	__switch_to_envcfg(__next);			\
+	__switch_to_pcpu_offset(__prev, __next);		\
 	((last) = __switch_to(__prev, __next));		\
 } while (0)
 
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 55019fdfa9eca..f10ba62b61016 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -53,6 +53,7 @@
 struct thread_info {
 	unsigned long		flags;		/* low level flags */
 	int                     preempt_count;  /* 0=>preemptible, <0=>BUG */
+	int			cpu;
 	/*
 	 * These stack pointers are overwritten on every system call or
 	 * exception.  SP is also saved to the stack it can be recovered when
@@ -60,8 +61,8 @@ struct thread_info {
 	 */
 	long			kernel_sp;	/* Kernel stack pointer */
 	long			user_sp;	/* User stack pointer */
-	int			cpu;
 	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
+	unsigned long		pcpu_offset;
 #ifdef CONFIG_SHADOW_CALL_STACK
 	void			*scs_base;
 	void			*scs_sp;
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index a75f0cfea1e9f..f4f7ee976cd94 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -38,6 +38,7 @@ void asm_offsets(void)
 	OFFSET(TASK_THREAD_SUM, task_struct, thread.sum);
 
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
+	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
 	OFFSET(TASK_TI_USER_SP, task_struct, thread_info.user_sp);
@@ -50,7 +51,6 @@ void asm_offsets(void)
 	OFFSET(TASK_TI_A2, task_struct, thread_info.a2);
 #endif
 
-	OFFSET(TASK_TI_CPU_NUM, task_struct, thread_info.cpu);
 #ifdef CONFIG_RISCV_USER_CFI
 	OFFSET(TASK_TI_CFI_STATE, task_struct, thread_info.user_cfi_state);
 	OFFSET(TASK_TI_USER_SSP, task_struct, thread_info.user_cfi_state.user_shdw_stk);
diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
index 6436cf1fac067..a40f0c47a238d 100644
--- a/arch/riscv/kernel/smpboot.c
+++ b/arch/riscv/kernel/smpboot.c
@@ -177,6 +177,10 @@ void __init setup_smp(void)
 
 static int start_secondary_cpu(int cpu, struct task_struct *tidle)
 {
+	/* The idle task is reused across CPU hotplug. */
+	tidle->thread_info.cpu = cpu;
+	tidle->thread_info.pcpu_offset = per_cpu_offset(cpu);
+
 	if (cpu_ops->cpu_start)
 		return cpu_ops->cpu_start(cpu, tidle);
 
@@ -192,7 +196,6 @@ int arch_cpuhp_kick_ap_alive(unsigned int cpu, struct task_struct *tidle)
 int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 {
 	int ret;
-	tidle->thread_info.cpu = cpu;
 
 	ret = start_secondary_cpu(cpu, tidle);
 	if (!ret) {
@@ -210,6 +213,11 @@ int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 }
 #endif
 
+void __init smp_prepare_boot_cpu(void)
+{
+	__my_cpu_offset = per_cpu_offset(smp_processor_id());
+}
+
 void __init smp_cpus_done(unsigned int max_cpus)
 {
 }
diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index a7a7d2f9da85a..23380d12f6163 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -1466,15 +1466,8 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
 			if (rd != rs)
 				emit_mv(rd, rs, ctx);
 #ifdef CONFIG_SMP
-			/* Load current CPU number in T1 */
-			emit_lw(RV_REG_T1, offsetof(struct thread_info, cpu),
+			emit_ld(RV_REG_T1, offsetof(struct thread_info, pcpu_offset),
 				RV_REG_TP, ctx);
-			/* Load address of __per_cpu_offset array in T2 */
-			emit_addr(RV_REG_T2, (u64)&__per_cpu_offset, extra_pass, ctx);
-			/* Get address of __per_cpu_offset[cpu] in T1 */
-			emit_sh3add(RV_REG_T1, RV_REG_T1, RV_REG_T2, ctx);
-			/* Load __per_cpu_offset[cpu] in T1 */
-			emit_ld(RV_REG_T1, 0, RV_REG_T1, ctx);
 			/* Add the offset to Rd */
 			emit_add(rd, rd, RV_REG_T1, ctx);
 #endif
