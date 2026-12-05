Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464899;
	b=X+54tJxTqgCq/kjB1+bf1mu0NZ0mq311pPiFgFjctlEhRt8IHrDhEtFK/rMyHkgTfsvx
	 kOtshckCOB6QS/EvRHLbvthnry83ZObbs9ZyqExUJky4WxOi/YV+qy6pQwgDUaf1vjzif
	 n0INN1pi0MVHBQcPblUGejRRxlkfzmFKM3kpcrHu7V2H/DaioXmqNQ3jf3clHd+oj0O9f
	 zrJ2ZaqQd5wAjZ9DoeyTpzPjjjIzF1nBKJdtYxuMjVGvBmW3YeDjap8lWAUPvi08hgMWY
	 AcjMGSGuKdSvsXp4hMJfoCF5Gt/Ea/obSmugsW0+qKqCEslm1yzKK9Di8QED56BwMYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464899;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=PQt2zn0UVBT1y5RbrZKvaT8sT4reJAohOOGmSdiFOqo=;
	b=X2AJuOAeK7xDhYrvs1b+zV6k3znSnoieRh2/6kYLOBPwuIZbqOoOTxe1T0P8aiXbe4cX
	 OXOJIY1/ViZJqh/XvB21KW3U76yxDiDIzUPX6SCHtM09Lpk1VNh3idAh1ygqCBlDfjPqj
	 pa4w42Vn/MOKp59ves4D8uRmGgr0FYUeAjbSU0WQOVIRtb4Uz6DbmaFGr8pdwnel8Ewjf
	 UeRTWsXfz7rUdwiHN33rJO5IHvLg3wj1+M1oCJfOg6BzOmLMTvIZG8XuQfmDILm5MWhRP
	 +ZMBXjIudIbGw0rV2QW2NkkZPrOIb110osXdm9MVHsea0Utla9KMflOdqGsDIP4CcmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F932606A322;
	Sat,  5 Dec 2026 10:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F932606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8CxyLX24BNrq_slAA--.316S3;
	Sat, 05 Dec 2026 18:01:27 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxxMzy4BNr2cI5AA--.20829S2;
	Sat, 05 Dec 2026 18:01:23 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC] LoongArch: Enable HAVE_EFFICIENT_UNALIGNED_ACCESS by default
Date: Sat,  5 Dec 2026 18:01:21 +0800
Message-ID: <20261205100121.3605-1-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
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
X-CM-TRANSID:qMiowJDxxMzy4BNr2cI5AA--.20829S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW3GF4rGry8tF13Aw45Jw47Awc_yoW7KFyfpa
	1jkrWDKFWFgr18ZayDt3yxWFW5X393K343WF4UtryUurn8Z347ZrZ2qFnrXFyDWws3W340
	qr93tw1293Z5JacCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4j6r4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc
	02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAF
	wI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxAIw28IcxkI7V
	AKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCj
	r7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6x
	IIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAI
	w20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x
	0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU7XTmDUUUU

Currently, CONFIG_ARCH_STRICT_ALIGN is enabled by default in Kconfig
to prevent unaligned memory accesses on certain LoongArch processors
without hardware support (such as Loongson-2K0300/2K0500/2K1000).

However, all Loongson-3 series processors and some newer Loongson-2K
processors (Loongson-2K2000/2K3000) natively support unaligned access
in hardware. Thus, keeping -mstrict-align enabled by default degrades
performance and increases code size on mainstream hardware.

Moreover, when ARCH_STRICT_ALIGN is disabled, unaligned.o is not built
and software emulation is compiled out. As a result, a single generic
kernel image built without ARCH_STRICT_ALIGN cannot run on processors
without hardware unaligned access support.

Enable HAVE_EFFICIENT_UNALIGNED_ACCESS by default through disabling
CONFIG_ARCH_STRICT_ALIGN by default so that modern LoongArch systems
can fully benefit from hardware unaligned access, allowing subsystems
such as networking, bpf, and cryptography to perform direct word-size
unaligned loads/stores instead of falling back to slow byte-by-byte
accesses or extra alignment padding.

To preserve compatibility so that a single generic kernel image can
still run on certain processors without hardware UAL support, keep
software unaligned access emulation always available as a fallback
(while hot paths like memcpy/memset/copy_user already dynamically
switch via ALTERNATIVE based on CPU_FEATURE_UAL).

For more info, please refer to:

  commit 61a6fccc0bd2 ("LoongArch: Add unaligned access support")
  commit 41596803302d ("LoongArch: Make -mstrict-align configurable")
  commit f5003098e2f3 ("LoongArch: Update help info of ARCH_STRICT_ALIGN")

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
Based on the following fix patch:
LoongArch: Call fixup_exception() for unaligned accesses
https://lore.kernel.org/loongarch/20261203012908.27076-1-yangtiezhu@loongson.cn/

Only tested on Loongson-3A5000/3A6000/3C6000 with hardware UAL support.
Not tested on the processors without hardware UAL support, any feedback
from testers with such hardware is welcome.

With loongson64_defconfig, disabling CONFIG_ARCH_STRICT_ALIGN reduces
the text size by 596,688 bytes (~583 KB, -2.35%) and total size by
613,683 bytes (~599 KB, -1.16%):

$ size -G vmlinux.before vmlinux.after
      text       data        bss      total filename
  25387840   25547957    1789236   52725033 vmlinux.before
  24791152   25540178    1780020   52111350 vmlinux.after

 arch/loongarch/Kconfig         | 14 +++++++++-----
 arch/loongarch/kernel/Makefile |  4 +---
 arch/loongarch/kernel/traps.c  |  8 --------
 3 files changed, 10 insertions(+), 16 deletions(-)

diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
index b5ed4881d3c0..d2b1ef33ae71 100644
--- a/arch/loongarch/Kconfig
+++ b/arch/loongarch/Kconfig
@@ -604,7 +604,7 @@ config ARCH_WRITECOMBINE
 
 config ARCH_STRICT_ALIGN
 	bool "Enable -mstrict-align to prevent unaligned accesses" if EXPERT
-	default y
+	default n
 	help
 	  Not all LoongArch cores support h/w unaligned access, we can use
 	  -mstrict-align build parameter to prevent unaligned accesses.
@@ -619,10 +619,14 @@ config ARCH_STRICT_ALIGN
 	  If you want to make sure whether to support unaligned memory access
 	  on your hardware, please read the bit 20 (UAL) of CPUCFG1 register.
 
-	  This option is enabled by default to make the kernel be able to run
-	  on all LoongArch systems. But you can disable it manually if you want
-	  to run kernel only on systems with h/w unaligned access support in
-	  order to optimise for performance.
+	  This option is disabled by default to optimise for performance on
+	  systems with h/w unaligned access support, while software unaligned
+	  access emulation is always built in so the kernel can still run on
+	  systems without h/w unaligned access support.
+
+	  You can enable it manually if you want to optimise for performance
+	  on systems without h/w unaligned access support to avoid the extra
+	  overhead of unaligned exception emulation.
 
 config CPU_HAS_AMO
 	bool
diff --git a/arch/loongarch/kernel/Makefile b/arch/loongarch/kernel/Makefile
index 6260c15adaba..fb5a9d023893 100644
--- a/arch/loongarch/kernel/Makefile
+++ b/arch/loongarch/kernel/Makefile
@@ -10,7 +10,7 @@ always-$(KBUILD_BUILTIN)	:= vmlinux.lds
 obj-y		+= head.o cpu-probe.o cacheinfo.o env.o setup.o entry.o genex.o \
 		   traps.o irq.o idle.o process.o dma.o mem.o reset.o switch.o \
 		   elf.o syscall.o signal.o time.o topology.o inst.o ptrace.o vdso.o \
-		   alternative.o kdebugfs.o unwind.o
+		   alternative.o kdebugfs.o unaligned.o unwind.o
 
 obj-$(CONFIG_ACPI)		+= acpi.o
 obj-$(CONFIG_EFI) 		+= efi.o
@@ -19,8 +19,6 @@ obj-$(CONFIG_CPU_HAS_FPU)	+= fpu.o kfpu.o
 
 obj-$(CONFIG_CPU_HAS_LBT)	+= lbt.o
 
-obj-$(CONFIG_ARCH_STRICT_ALIGN)	+= unaligned.o
-
 CFLAGS_module.o		+= $(call cc-disable-warning, override-init)
 CFLAGS_syscall.o	+= $(call cc-disable-warning, override-init)
 CFLAGS_traps.o		+= $(call cc-disable-warning, override-init)
diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.c
index 906ef7a57343..8c91318272b8 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -562,13 +562,6 @@ int no_unaligned_warning __read_mostly = 1;	/* Only 1 warning by default */
 asmlinkage void noinstr do_ale(struct pt_regs *regs)
 {
 	irqentry_state_t state = irqentry_enter(regs);
-
-#ifndef CONFIG_ARCH_STRICT_ALIGN
-	if (!fixup_exception(regs)) {
-		die_if_kernel("Kernel ale access", regs);
-		force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
-	}
-#else
 	bool pie = regs_irqs_disabled(regs);
 	unsigned int *pc;
 
@@ -603,7 +596,6 @@ asmlinkage void noinstr do_ale(struct pt_regs *regs)
 out:
 	if (!pie)
 		local_irq_disable();
-#endif
 	irqentry_exit(regs, state);
 }
 
-- 
2.42.0

