Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300477;
	b=EHnUE+pqK3D+vZY3ZU4jfxV+MQEz1DPsYuIEvWr4X61x1crKEn6kRejtvWGm1BA0tFBX
	 xBFItiSHzor8EXtSO9UXN4KdyYLnDvh+3OdUcUpYVKmQmhLhHI4LKth691rwvtKuoVhbm
	 8S8gUhlrd/CN/5cfQiBW6S0x7yR/hkSoUoOkZFcXYfXRa0FSee5OwS8gOGTqqCgBoRpzk
	 jPXVds2Qo2GDWwDhaLwp5kLe1ET5vzvmYX8KhVkiREuYSZTlKAl8O2hONrjFrc1/6I3D+
	 HXHEO7TATtHKccK3373DjyxmijuQ9N5eGfhUtA1pIrZhzvP1+p6TAMta6R2R9Nd/mdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300477;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=sgACkStpawzWV9wiMPBLfzpYr5PqxIYJfpRh6VHm/w0=;
	b=cECp+PRQ6iUzhheNvy/TdH9VYLDXx8z03vgFTk1H5Ujr/XP0faxXabd5KhPK6PvqAVjm
	 TA0xFN/nlBrKmh0BHR7oDHu+M/O3A1OgozTnSETyKV0J2VdO5Mk9T6Yun8EsPymPop7MM
	 5CMZlGkkakpshIBTuLqoPNsBhHWD5r6t/JpWVQUkL6yGm6+/hQrEp9WsDYkuorv2C4o0O
	 SyT8pydv50vvLbvwqFxpPR8HhP5htm5DhW4j9JDsBLFzGF+cmZruMR6NHmviezR9HCMHU
	 6T0GOciccltdesoEz8tmIqRgJ10P5QzZJeGTx3SBB5Gu+wfyhgHMt2bBlRQUp8dNCmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D911606A335;
	Thu,  3 Dec 2026 12:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D911606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Cxf9O3XhFrcWYlAA--.39316S3;
	Thu, 03 Dec 2026 20:21:11 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxPs+1XhFrYBk5AA--.45845S2;
	Thu, 03 Dec 2026 20:21:10 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v2] selftests/bpf: Remove unused arch macros in bpf_misc.h
Date: Thu,  3 Dec 2026 20:21:08 +0800
Message-ID: <20261203122108.4932-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJCxPs+1XhFrYBk5AA--.45845S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7KrW5Wr4fGFyrur4DKF47Jrc_yoW5JF4Dp3
	W8ua4Utryqgr4a9a4fKFWYvF4fGr48JrW8AFyFvr4UC3WUJayxJF1qgrZ8JrZIgay0vrW5
	Aw1DJwnxZFW8A3gCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUzpBTUUUUU

The header progs/bpf_misc.h is only meant to be included by BPF programs
compiled for the BPF target, where architecture macros are not predefined
by the compiler.

Instead, the build system explicitly passes -D__TARGET_ARCH_$(SRCARCH) via
BPF_CFLAGS in Makefile.buildvars, where $(SRCARCH) is "x86" for 32-bit and
64-bit x86.

Remove all the unused compiler predefined architecture macros (including
the unreachable __i386__ check) from the FUNC_REG_ARG_CNT definitions in
progs/bpf_misc.h, keeping only __TARGET_ARCH_* to match the rest of the
file.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
v2: Rebase on the latest bpf-next tree since the uprobe_autoattach
    fix series has been merged.

 tools/testing/selftests/bpf/progs/bpf_misc.h | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
index 2e1e09e966be..ab9ded6297f2 100644
--- a/tools/testing/selftests/bpf/progs/bpf_misc.h
+++ b/tools/testing/selftests/bpf/progs/bpf_misc.h
@@ -258,23 +258,21 @@
 #endif
 
 /* How many arguments are passed to function in register */
-#if defined(__TARGET_ARCH_x86) || defined(__x86_64__)
+#if defined(__TARGET_ARCH_x86)
 #define FUNC_REG_ARG_CNT 6
-#elif defined(__i386__)
-#define FUNC_REG_ARG_CNT 3
-#elif defined(__TARGET_ARCH_s390) || defined(__s390x__)
+#elif defined(__TARGET_ARCH_s390)
 #define FUNC_REG_ARG_CNT 5
-#elif defined(__TARGET_ARCH_arm) || defined(__arm__)
+#elif defined(__TARGET_ARCH_arm)
 #define FUNC_REG_ARG_CNT 4
-#elif defined(__TARGET_ARCH_arm64) || defined(__aarch64__)
+#elif defined(__TARGET_ARCH_arm64)
 #define FUNC_REG_ARG_CNT 8
-#elif defined(__TARGET_ARCH_mips) || defined(__mips__)
+#elif defined(__TARGET_ARCH_mips)
 #define FUNC_REG_ARG_CNT 8
-#elif defined(__TARGET_ARCH_powerpc) || defined(__powerpc__) || defined(__powerpc64__)
+#elif defined(__TARGET_ARCH_powerpc)
 #define FUNC_REG_ARG_CNT 8
-#elif defined(__TARGET_ARCH_sparc) || defined(__sparc__)
+#elif defined(__TARGET_ARCH_sparc)
 #define FUNC_REG_ARG_CNT 6
-#elif defined(__TARGET_ARCH_riscv) || defined(__riscv__)
+#elif defined(__TARGET_ARCH_riscv)
 #define FUNC_REG_ARG_CNT 8
 #elif defined(__TARGET_ARCH_loongarch)
 #define FUNC_REG_ARG_CNT 8
-- 
2.42.0

