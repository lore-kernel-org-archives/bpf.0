Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016037;
	b=VHcJXAs/aE3n15sWoMeOa3PquPzNqBJM2dn1QQy6wcjW/GR65NuaEmnic0NNs3G9777J
	 a9YD2Ssp/7uKEELgWs/ETriSI/yJkM6ZzuEI+bvHitfnpPlSNCxoC2jMRqOPyy5DYoORG
	 Ca0gCoCBhUzPaY5LgUN1jFqt9c+nJDvvas0v9XcHnmItp/64XG40clDLAPAPfl2+B/1Bf
	 9y9UKhfmAsn87ikVtvwfMZRjfcPKYwno/6Of5jGgQKI93I3fz13VoGmazQcVdbXTlB2QH
	 WKXaxu5/QcVh7ntm7fJ2A1ug3sPrqrmfnbcQwvAAkqVIYC5JetIt+ML3VYoDAQRfNAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016037;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=PTlOzZPhDSnieeXmYVJralh3FjspDd+H0zk0EEz9bwQ=;
	b=bP1etMRp6ykWPMjBpZ9pD+K27/72cMMPPuFMQXqjHj0hjF0UX00srm20o6qGiciPMm34
	 wxgVOeESbk/O3nnYXl9/fxTHM+w0qJnpM2Sv5wE0L4hdW4EcAIrxtate7m1t4NVewyjI1
	 ua/7ErCc7a0MmnU+dYrffLJOOPYuAiqpSgUoO1hFYt7yl5at0TOAa2zUCTpdEcV+vsw9h
	 MQ7Ggi0KUKBFqjTtDzrKXHuXDGBJJMKjVf4xV6c45TeglOBd/7CbGmAp0soPxoAvhwkeA
	 NO3gaHvQEE4Elst0bNYxa6Q85T34/WeyMv5w1c3mtXZbxfkbLfToP8ZnVW455kRwcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 117D1606A31C;
	Mon, 30 Nov 2026 05:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117D1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxztKiBw1rPSokAA--.35891S3;
	Mon, 30 Nov 2026 13:20:34 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCx9cyfBw1rJi84AA--.18079S2;
	Mon, 30 Nov 2026 13:20:31 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next] selftests/bpf: Remove unused arch macros in bpf_misc.h
Date: Mon, 30 Nov 2026 13:20:30 +0800
Message-ID: <20261130052030.26742-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJCx9cyfBw1rJi84AA--.18079S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxur48Gr4kCr1rXw47Gw13Jrc_yoW5GF1Up3
	W8ua4DKryqgr4a9a4fKFWYvF4fGr48JrW8AFyFvr4UCa4UJayxJF1qgrZ8JrZIgay0vrW5
	Aw1DJwnxXFW8A3gCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcyxRUUUUU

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
Based on the following series:
[PATCH bpf-next v3 0/2] selftests/bpf: Fix uprobe_autoattach test
https://lore.kernel.org/bpf/20261130050528.21781-1-yangtiezhu@loongson.cn/T/#u

 tools/testing/selftests/bpf/progs/bpf_misc.h | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
index 8a30827aaa3d..bb5a4733dd07 100644
--- a/tools/testing/selftests/bpf/progs/bpf_misc.h
+++ b/tools/testing/selftests/bpf/progs/bpf_misc.h
@@ -252,23 +252,21 @@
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

