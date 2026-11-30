Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029206;
	b=3S+8heijbewPM0TjZ8m+XYxqIecGp7hkjRUybUO6l4dK3RMmG7l0MyAdsWpKFg7NJU1v
	 MtlYwnJP5AmBqAjkbhaRVyJLkFl+t/2JKkW8Pr1NtPWsV7m6OyrwEudkhcmIKafAdKWh6
	 Gzfg5+o7H1xZWe4KgluHUlwG/rmobRaKpkJSJlkz9TEIGkpcP/TnDl0bBhwssOcaa6RKx
	 6/lE+Zg9e8fFsF1NCK1KqO/Y/wi3r1N5MMoaw7uN5AyIOqVYni3gBwCCDv7Ig4zMYP7n1
	 zNkxmDurJPp4yoGjqHMUfwZNiF86WaWdP5B6j6eJWWDmeAu3axURyL7kWBuFKihBcLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029206;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=QTR+L+36BcOUocm7G9Xtt03ucbKMvffgrz7wiMQ2YEA=;
	b=XmpTRijnUXXlSM2nw3OZeZtzhFjxYKGy4bZQfbvGYdDONnbDY5fDSlzGeGOXWx73SaO/
	 9kS8Hqx04Xp4pgmU449D1lQGXL8u5S6I0YsECdEoj6M3/WeYReVInp1xGG9GPo9ztHle4
	 76O2rhW3t0AtI6+9Jx6jfgquvLYopDGHInPc5xgH1FJqAE4sUrYiUzhMgvfRpO1cLLLCa
	 3NaPWqeAO9L2ZSs8uV0t8hkmkF5bmoHEtU4hSytOb0RCSIHvyWWbi7PA3+1cU4m+69sfB
	 EJuyxzdsxrB+IS6V6jtbqL/IRoFjVT0Csox6z5y0lpeg8BUGQgQ0gF3kCo70j9wg/0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94D40606A320;
	Mon, 30 Nov 2026 09:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D40606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxNrUSOw1rKzokAA--.8607S3;
	Mon, 30 Nov 2026 17:00:02 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAx3c4ROw1rJjs4AA--.45596S2;
	Mon, 30 Nov 2026 17:00:02 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Pu Lehui <pulehui@huawei.com>,
	Puranjay Mohan <puranjay@kernel.org>
Cc: linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v1] riscv, bpf: Remove invoke_bpf_mod_ret in code comment
Date: Mon, 30 Nov 2026 17:00:00 +0800
Message-ID: <20261130090000.2848-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAx3c4ROw1rJjs4AA--.45596S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7Aw1fWFyxCF45Zr43tF4rCrX_yoW8WF4xpr
	W5Gr4fCrWq9ws0qa4Iqay8Xay7Jw1DZF17WFyUKrWSya1qgrW2qr1fta13Aay5CFyFy3WF
	vrWqgwn8C3WkZ3gCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcVc_UUUUU

There is no function invoke_bpf_mod_ret(), remove it in the code comment
to reflect the reality.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
I guess this is a copy-paste issue from other architectures,
because there was already no invoke_bpf_mod_ret() in the initial
commit 49b5e77ae3e2 ("riscv, bpf: Add bpf trampoline support for RV64"):

$ grep -rn "branches saved in invoke_bpf_mod_ret with" .
./arch/x86/net/bpf_jit_comp.c:4552:		/* Update the branches saved in invoke_bpf_mod_ret with the
./arch/arm64/net/bpf_jit_comp.c:3524:	/* update the branches saved in invoke_bpf_mod_ret with cbnz */
./arch/powerpc/net/bpf_jit_comp.c:1150:	/* Update branches saved in invoke_bpf_mod_ret with address of do_fexit */
./arch/riscv/net/bpf_jit_comp64.c:1300:	/* update branches saved in invoke_bpf_mod_ret with bnez */

 arch/riscv/net/bpf_jit_comp64.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index a7a7d2f9da85..fb58524cd095 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -1297,7 +1297,7 @@ static int __arch_prepare_bpf_trampoline(struct bpf_tramp_image *im,
 		emit_sd(RV_REG_FP, -(retval_off - 8), regmap[BPF_REG_0], ctx);
 	}
 
-	/* update branches saved in invoke_bpf_mod_ret with bnez */
+	/* update branches with bnez */
 	for (i = 0; ctx->insns && i < fmod_ret->nr_nodes; i++) {
 		offset = ninsns_rvoff(ctx->ninsns - branches_off[i]);
 		insn = rv_bne(RV_REG_T1, RV_REG_ZERO, offset >> 1);
-- 
2.42.0

