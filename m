Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004862;
	b=veBS19BjNScoNtaAUNbLW5zDOljasGeAKi1pTBPuZBWN75tclw439C1WPBDceuOJ6lLn
	 QrWHQBs0b96y7liqCyol8xBwSlY2Tppz5lSRsp1vJcImPMvbyRkt0Gse/LEwvNOFlD+aZ
	 2qL/AS94n4uJH/pwgUb2VIQ0baYrYKS7NzjbyZLZVXH8nZMvwu/BJJ+CnZgH1lM+/qn8n
	 qYFBSLugqzxU0Qp/9IbOQ7yvQolOdy9n5KWa1CW8e7AEnXgaKc30WLCFmA1X7f8w7xNiy
	 2goIusddKv/VBq5NplqJw1c+nBRJ4wXlpT3IgDpP8CeCH6yaOnGzb1iCHyuNbxDKCQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0JoxYjJEHHOMZqOLjhRfubRSJNjEa49nlztrw25a+CY=;
	b=32iBmCOazd7Pb6x4mQTSo7JQ5uxNQPWwUfrntLI+mFLOsSaBo5koOjk+QsedjEjotyhl
	 2xH0xkZDic92pskfgZ6t+tsKffoqW+0dsDVXA3bnHB86CFyjmUFTGittsqEYb0IpYbmPu
	 /blNDPDg6ZjJogPHAlB64+b7CCYo7mOpptteg6KsAIPWUfE+rGSZLtRrnTzRzg0w9CYcQ
	 gyfxNriAcsGVvzJKAVfwQFZFY/af8R0jXnoiAFpbiLcuCxykzWFNN9berMK5/aa7SHAG+
	 0STebtV5xxQIMtzAEFcFxhoHm/75doSHTsK7+QV0dqqUEwY44mSpOhZ4z4GCmMsnR2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQ0rSiVN;
	arc=none smtp.remote-ip=74.125.82.193
Received: from mail-dy1-f193.google.com (mail-dy1-f193.google.com [74.125.82.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C26606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQ0rSiVN
Received: by mail-dy1-f193.google.com with SMTP id 5a478bee46e88-38d01d7e090so886566eec.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004861; x=1798609661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0JoxYjJEHHOMZqOLjhRfubRSJNjEa49nlztrw25a+CY=;
        b=UQ0rSiVNtAlqP5o30RUxnnGHYL1J3oX7Jv/4q1FcUQj5O1W2cW1DWurMOwORLbvhgT
         DTtXygU2KfuLsqPmqcYOomipaj2obcUbp3CMthNYjqpZdRxRiyZLyniL2KxrinsjIXU+
         qtnT8sCnJ28eTN+JRiU1C5hw1QWys1hdH9e4iOvREYDvPMqWdIPJvunCReEz7/go4D+T
         u6iLGfN4mrwQtTJ6yrI71xE7ALSLcaPaOoUx62Rp1NyMK0cbeQsubP67qbMKOADOC4Zv
         DfCuz9fz+diRLH58uzKbukim9/mAnpPhsLIP+sGiXCmBqa9+ymkqmMgygUPis4V7N0Fm
         OR8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004861; x=1798609661;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0JoxYjJEHHOMZqOLjhRfubRSJNjEa49nlztrw25a+CY=;
        b=lUZwBqBOBFWclqI5v4FLv0yw3MpWl5leIDsoNhTcT0qxHoAZwQhbP+a+C0x2WliahK
         +9PU0Yn7lTittEAvfoTx+TU5uc3aDvH+dJF6/7t9z3GgvHh8fIUUtuJo+NLVHOdSUYAW
         HKONAZTmZQF/cCcwsN5i0LUr1FXXeF43oqWZzTcTLYOxRwYzZyICtWN2q+jgBmtMCRfJ
         kj6A0RNBQEyjXZXaOGkevkd6PDrynQ2QzJE3g8FPfmCv4d1rJRWxBaPisufYDVF6FTQN
         SMAkj8NQOrI/JjSlpO1tM6cM7/mdnnreenVrD0uw8YSAX9Jpa+R/9b2o8yuu89uZ2F5+
         SI1A==
X-Forwarded-Encrypted: i=1; AL+hErGMJI5sTd9YU8z0R86fqyAHEGZbLDkYfMTzKJNqrMaTTAOVTPPLmBS2k98M3vCXeFOqeKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEkU8gC3vRd7XfK+SPXriYukMFbmAJCA7oAw6qNmw6LQqb8olv
	eVC0Tj+73rMArwb0dNEdvCRyfepXIU719dmii8Pt4Uvp0ZmiuBfUhzFS
X-Gm-Gg: AZFdTZc4XiRRSVCZyr8NGwV/n9usf0HEHI90vWUOzkaa9o7rNL0X546A3GrwutZpwLj
	NzO+AX5wVuBBGm4Q9hkMm3NeanRPPm4BZCQl0a6+gHiMoFU5UKnTHDcWLXjDSZEJobCsa2Ps/Xt
	1BfnDhwn+5WgA9C1QfWu0fMuEWz5kq+7mg3avhYROTDuX9aBxl6ESc4DrpAyqRcUe1Ktu/uOzsR
	D6swktPzk8BfQLika25pzA0gECfo9An0oJeqZub/CuTeE5Xgh0SJ4KqQOLMCTMQq1ankHQ7RYPo
	kmkiUbL8R/L0BARZIR630c8Fs4n5/VQPp4JLV9hjAS1P6jCTZOKXCvBtDeaqdTVdPQtaLttXI3H
	VTOSkrziBIZaBurLCFy/WCp7maheBW1zFx4x/l3dLEQbCHU6ghnufA6yzPspuX9+urMBC0V12BM
	/ELYaX/+Kr4Onryj3L08gT+/MVq6Ku9rDniojGiaeRnaGo20ICoEMLMhxnO3qU8tqBt+KtYAsZt
	AnSL0nKm/D+VrCiNcOPdHG6jeLOzP/tAihs+rw6/p8D2h6c6UoaZ6+A7FPLajJqftjpGP6/mL0H
	ZiKWdgd76NpBO98BU3lMYQTevjoNREzCORICO7V4UP3UZ1remfg=
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr936365eec.3.1798004861125;
        Tue, 22 Dec 2026 21:47:41 -0800 (PST)
Received: from [127.0.1.1] ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm38065383c88.14.2026.12.22.21.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:47:40 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Pu Lehui <pulehui@huawei.com>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	bpf@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH bpf v2 1/3] riscv, bpf: Zero-extend narrow unsigned kfunc arguments on RV64
Date: Wed, 23 Dec 2026 13:47:13 +0800
Message-ID: <20261223054712.3047320-2-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223054712.3047320-1-li.richking@gmail.com>
References: <20261223054712.3047320-1-li.richking@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RV64 ABI requires unsigned 8-bit and 16-bit scalars to be
zero-extended to 64 bits. The JIT skips these arguments when preparing
a kfunc call, so the callee can see nonzero bits above the argument.

For example, bpf_strchr() takes a char, unsigned in the kernel. Given
the bytes 61 62 e9 63 64 e9 00 (hex) and -23 in R2, the callee compares
each byte with 0xffffffffffffffe9. It returns -ENOENT instead of finding
0xe9 at index 2.

Use andi for bytes and emit_zexth() for halfwords in the shared ABI
helper. Apply it to kfunc arguments in registers and on the stack,
and to struct_ops return values. Keep the existing sign extension for
32-bit arguments and skip sizes other than 1, 2 and 4 bytes in the
argument loop. This leaves 8-byte scalars and 3-, 5-, 6- and 7-byte
structs passed by value alone.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-281059@kernel.org
Fixes: 443574b03387 ("riscv, bpf: Fix kfunc parameters incompatibility between bpf and riscv abi")
Fixes: fd2e08128944 ("riscv, bpf: Sign extend struct ops return values properly")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- New patch in the series to fix narrow unsigned kfunc argument
  zero-extension in the RV64 BPF JIT before enabling the high-bit
  bpf_strrchr() selftest, as reported by Sashiko on v1.
- Link to v1: https://lore.kernel.org/r/20261221065554.10647-1-li.richking@gmail.com

Tested on QEMU with CONFIG_BPF_JIT_ALWAYS_ON=y. Both rv64 (Zbb) and
sifive-u54 (no Zbb) gave the following results.

  Tests passing                                 Before    After
  bpf_strchr(), bpf_strchrnul(), bpf_strnchr()    6/18     18/18
  Temporary kfunc module                         5/12     12/12

The module covers signed and unsigned values, bool, stack arguments
and 3-byte and 5-byte structs passed by value. These tests exercise
kfunc calls. The struct_ops return path was checked by inspection.

OpenAI Codex assisted with the analysis, patch and test harness.

 arch/riscv/net/bpf_jit_comp64.c | 45 ++++++++++++++++++++-------------
 1 file changed, 27 insertions(+), 18 deletions(-)

diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index 7d15617aee1b..293931a6b35e 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -758,22 +758,23 @@ static int emit_atomic_rmw(u8 rd, u8 rs, const struct bpf_insn *insn,
 }
 
 /*
- * Sign-extend the register if necessary
+ * Sign- or zero-extend the register according to the RISC-V LP64 ABI.
  */
-static int sign_extend(u8 rd, u8 rs, u8 sz, bool sign, struct rv_jit_context *ctx)
+static int emit_abi_ext(u8 rd, u8 rs, u8 sz, bool sign,
+			struct rv_jit_context *ctx)
 {
-	if (!sign && (sz == 1 || sz == 2)) {
-		if (rd != rs)
-			emit_mv(rd, rs, ctx);
-		return 0;
-	}
-
 	switch (sz) {
 	case 1:
-		emit_sextb(rd, rs, ctx);
+		if (sign)
+			emit_sextb(rd, rs, ctx);
+		else
+			emit_andi(rd, rs, 0xff, ctx);
 		break;
 	case 2:
-		emit_sexth(rd, rs, ctx);
+		if (sign)
+			emit_sexth(rd, rs, ctx);
+		else
+			emit_zexth(rd, rs, ctx);
 		break;
 	case 4:
 		emit_sextw(rd, rs, ctx);
@@ -783,7 +784,7 @@ static int sign_extend(u8 rd, u8 rs, u8 sz, bool sign, struct rv_jit_context *ct
 			emit_mv(rd, rs, ctx);
 		break;
 	default:
-		pr_err("bpf-jit: invalid size %d for sign_extend\n", sz);
+		pr_err("bpf-jit: invalid size %d for ABI extension\n", sz);
 		return -EINVAL;
 	}
 
@@ -1416,8 +1417,10 @@ static int __arch_prepare_bpf_trampoline(struct bpf_tramp_image *im,
 	if (save_ret) {
 		emit_ld(regmap[BPF_REG_0], -(retval_off - 8), RV_REG_FP, ctx);
 		if (is_struct_ops) {
-			ret = sign_extend(RV_REG_A0, regmap[BPF_REG_0], m->ret_size,
-					  m->ret_flags & BTF_FMODEL_SIGNED_ARG, ctx);
+			bool sign = m->ret_flags & BTF_FMODEL_SIGNED_ARG;
+
+			ret = emit_abi_ext(RV_REG_A0, regmap[BPF_REG_0],
+					   m->ret_size, sign, ctx);
 			if (ret)
 				goto out;
 		} else {
@@ -1995,17 +1998,23 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
 				bool sign = fm->arg_flags[idx] & BTF_FMODEL_SIGNED_ARG;
 				u8 arg_sz = fm->arg_size[idx];
 
-				if (arg_sz == 8 || (arg_sz != 4 && !sign))
+				if (arg_sz != 1 && arg_sz != 2 && arg_sz != 4)
 					continue;
 
 				if (idx < RV_MAX_REG_ARGS) {
-					if (sign_extend(RV_REG_A0 + idx, RV_REG_A0 + idx, arg_sz, sign, ctx))
+					u8 reg = RV_REG_A0 + idx;
+
+					if (emit_abi_ext(reg, reg, arg_sz,
+							 sign, ctx))
 						return -EINVAL;
 				} else {
-					emit_ld(RV_REG_T1, (idx - RV_MAX_REG_ARGS) * 8, RV_REG_SP, ctx);
-					if (sign_extend(RV_REG_T1, RV_REG_T1, arg_sz, sign, ctx))
+					int off = (idx - RV_MAX_REG_ARGS) * 8;
+
+					emit_ld(RV_REG_T1, off, RV_REG_SP, ctx);
+					if (emit_abi_ext(RV_REG_T1, RV_REG_T1,
+							 arg_sz, sign, ctx))
 						return -EINVAL;
-					emit_sd(RV_REG_SP, (idx - RV_MAX_REG_ARGS) * 8, RV_REG_T1, ctx);
+					emit_sd(RV_REG_SP, off, RV_REG_T1, ctx);
 				}
 			}
 		}

-- 
2.43.0
