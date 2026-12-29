Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583853;
	b=kHow2aeTTW+LMMfsSZEPYps4o2+cNTlb4DlGgmjX3Ejz1vTanA60z1M8d3/RNamLsdTy
	 ir4Du4Ds7nw5hOqwGqA7w+qypfYc42i3UTDgmNYyS3U2gwAJzX1HDt733I6gIOW4Mqvbg
	 1MPPxB6ro1jYQn8sYf30pxsbVhWOtGhTlo0hcT+fkqWYjp37qE3v8JYY51kpIBLo7TfTe
	 NAruciLCUe+7BDIiK9BCvBz/z+KA2g6pxm6Zb/C2gHx7gKxd5engJuTi868PS/SgY/ue2
	 xVl2AoBKglUbetADuXMOPlEbvkyCmxUkK5ml3CtyryGA8LGMXcdLhxg3b4lThEuR+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RLuBkxCjGnVY3h+Jb9e00/IzotqN6iPUgEpkEhufHUs=;
	b=TkVfLwU4TYlnbEbMbul64NJth3Rro2LmqE3fisF+yCz8TGKdH11nxJhFkf/viVgq/D2J
	 2FTwKjXxTHWifw8hwFpjpfYMX5eacVZ+Me/EZSsIjX2iQbd7mAu6IRdGLZCTTv+1s4oUZ
	 gDeB82m2TsujEtxWBo5EHEk6d0Y1anYKGa+CGisyJE4TXOZlPdSDaZoMAb8AZGMngvYeW
	 rqzA3vt+pTpnEPJgu+Wwl/qsaZ4YxPhKhqq3Lk13ltG2N390kBz67+HSmIM7B0whT0naD
	 HUAjMaN7aADOPLGI6QXboAtC8fPV7iai9ao4CiYq0aZlPOKBS7OJ943Otewn80I0UEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBA+63IC;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A252B606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A252B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBA+63IC
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so10591493a12.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583851; x=1799188651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLuBkxCjGnVY3h+Jb9e00/IzotqN6iPUgEpkEhufHUs=;
        b=EBA+63IC2C09VkWwOBbPYjY/qTj7rW8QBWm7NtO8QIdsUH7sxxH9VY+VX6ILFQ1vCv
         bRH1u8UHYmEw1ZkNcoLtVDtDfFFn2jwysohZNOGSkrg4xDVhnZu9oPLoSLrRHHPTM1lB
         qLGPUt3X/e/iqwAiPQlMwKSZ55AuZh87W664+oxZ0j3c+ypyZIyYCpzpZytXmwHV/LiE
         AYWWIvf3iLdizb9VI4QPBKgjhnsGQFNHzU8PXaEUFQsl2RW+jqaj0TFFEJrJBcTe1gs9
         kCHMieo6KXSfsTRSemfDXtwka2bMSv1uaPPrIHrRp3DaBUa07JhUGPyXlfI6zYigz06k
         1twg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583851; x=1799188651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLuBkxCjGnVY3h+Jb9e00/IzotqN6iPUgEpkEhufHUs=;
        b=ALdGlg2DJlzvWpfepQLceZoaWblAR1k70VOeSkwr5Njl/VIXK541kAGM1PJLWoarg1
         FAYWQOo9hlw6G/K2wGPKEGtt6RIir+iB9ghmJdtajA+NAgFcT7HxTWMV2DHPfge1v5y/
         Nzoq0XSIfofjqOCOxxPw5k9h5RtsZrRUh857Eiq0dsXLuJMCnOT3lRaaU5O4/ylysvmJ
         hn0DXVaJuf+14R6py61y2R6+yjSrbvIUp/8HkAyg1tIQ8XHzucN6HhKncmR0UFz8yNZu
         cqkjKAnJUlZ+INgZCGB/g18Yj6UnE0foCGY4JyQrUcLrpVEHtAo76LBEftje+h0G2cxb
         FoRw==
X-Forwarded-Encrypted: i=1; AL+hErHh6b6h/2myxrZW00qvwNoQ/+My/22tLU2fa7+nXuq0bkyR+pe6+8qMEKBKYk6x6ZGLacg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH99v+5eySGWl2Ef05KTtRJ15d0L1ZyxiUftsxA8j7M1hvnGzUp
	v7GcfjstMkG8QFk0eOXgXUnvkyCaEsyYTNYbHH/b8AiRwYMMW7ysDSx4
X-Gm-Gg: AZFdTZdkqVv7UYURoH1r0J8Qk/gNsRD7sRD2LoRM9yJEbwj4978CVNNu9k9ZE+9BHKP
	WUrcUFZzUAV1z+Gk+HrwRDxMQN5VzZzoGNrYdz6auwnw6tOvCmfOo4flA1IvmOvKySOJ8v5wivI
	1CfNM38Q4mCsnfhSTipjJQ7kd9tsf0xc5NYPrxT1zlpPbWLHDyWjgnyGgOXE6yurRUEA3sov50A
	XFovLz65wUgt+hAP0VFMAyF756baCJaA5gvU4//gq+FXRZgCZi+HPwUtHUrkt+XZMBwhsZ1LFUD
	ytkP8CCP1Z/WuYjQ3oJuFg6DDtycf5oeFOuhi7TkkIgg4VOxSxr6qZwWql96j2ZJeUcqanRO5cw
	ZP1IKjwxKiETNrix+L1yTGrUb4ouA1Rn4uhEcXmrKPZ32ID7Pnf+7xnyhjommSf7dQCnRAdOGuY
	rZbs6ttHSZ+U3lvA9enkP0dPcdkjyO0MdY9sK9b70TuJREtXSaGCN6RO3hnNaYJYZn1yKIHHTR9
	cBYmeCxoneAzRCX80ba4TNS8QfEQXuxJxm4jJWmcMMcUkLWR6nglfpjmY2RAmMr8DMJFjgrjhlx
	ysR3rTZSdxXpM1ddkepPTwhy4PlGKWMmEseQW8/ztb+PBL+TA+6FcDPQS4+e9feUEI7cVP2J7l9
	v9PTihDGnKpmxTko5fmxwnlDePlAMsmCk0+SUfmHIuqV4M4lT/mOydQuF8f31ulH6nSaeMnyhbQ
	yKlpdG5g/BTtjTE6dm02vCZKNZ4ykaxOyb06jIrC51
X-Received: by 2002:a05:6402:916:b0:6d4:a781:15a4 with SMTP id 4fb4d7f45d1cf-6d4a7812077mr10654805a12.22.1798583850608;
        Tue, 29 Dec 2026 14:37:30 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm7205112a12.12.2026.12.29.14.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:29 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	linux@armlinux.org.uk,
	puranjay@kernel.org,
	illusionist.neo@gmail.com
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	linux-arm-kernel@lists.infradead.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf] bpf, arm32: Do not increment tailcall count when prog is NULL
Date: Wed, 30 Dec 2026 01:37:25 +0300
Message-Id: <20261229223725.1655672-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The JIT stores the incremented tail_call_cnt before it checks the prog
array slot for NULL, so a tail call to an empty slot uses up one of the
MAX_TAIL_CALL_CNT tail calls although nothing was called. The interpreter
stopped doing that in commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL").

As a result, a program that does 33 tail calls to an empty slot and then
one to a populated slot reaches the target in the interpreter, but falls
through on the JIT. The limit is reached too early, never too late.

Move the increment and the store after the NULL check. The counter now
stays live in TMP_REG_1 across the prog lookup, so do the lookup in
TMP_REG_2. That holds at most copies of the array pointer and the index,
which are not used after the prog pointer is loaded. The number of
emitted instructions does not change.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-arm
(cortex-a15) with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots each.
With 33, 34 and 40 tail calls to an empty slot before the valid one, the
JIT differed from the interpreter before and matches it after. The limit of
33 successful tail calls is unchanged. The path for CPUs older than ARMv5TE
was not tested.

Fixes: 39c13c204bb1 ("arm: eBPF JIT compiler")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/arm/net/bpf_jit_32.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
index c0d81ff2224f..fe256f3578f5 100644
--- a/arch/arm/net/bpf_jit_32.c
+++ b/arch/arm/net/bpf_jit_32.c
@@ -1414,7 +1414,6 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	/*
 	 * if (tail_call_cnt >= MAX_TAIL_CALL_CNT)
 	 *	goto out;
-	 * tail_call_cnt++;
 	 */
 	lo = (u32)MAX_TAIL_CALL_CNT;
 	hi = (u32)((u64)MAX_TAIL_CALL_CNT >> 32);
@@ -1422,9 +1421,6 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	emit(ARM_CMP_I(tc[0], hi), ctx);
 	_emit(ARM_COND_EQ, ARM_CMP_I(tc[1], lo), ctx);
 	_emit(ARM_COND_CS, ARM_B(jmp_offset), ctx);
-	emit(ARM_ADDS_I(tc[1], tc[1], 1), ctx);
-	emit(ARM_ADC_I(tc[0], tc[0], 0), ctx);
-	arm_bpf_put_reg64(tcc, tmp, ctx);
 
 	/* prog = array->ptrs[index]
 	 * if (prog == NULL)
@@ -1432,18 +1428,23 @@ static int emit_bpf_tail_call(struct jit_ctx *ctx)
 	 */
 	BUILD_BUG_ON(imm8m(offsetof(struct bpf_array, ptrs)) < 0);
 	off = imm8m(offsetof(struct bpf_array, ptrs));
-	emit(ARM_ADD_I(tmp[1], r_array, off), ctx);
-	emit(ARM_LDR_R_SI(tmp[1], tmp[1], r_index, SRTYPE_ASL, 2), ctx);
-	emit(ARM_CMP_I(tmp[1], 0), ctx);
+	emit(ARM_ADD_I(tmp2[0], r_array, off), ctx);
+	emit(ARM_LDR_R_SI(tmp2[1], tmp2[0], r_index, SRTYPE_ASL, 2), ctx);
+	emit(ARM_CMP_I(tmp2[1], 0), ctx);
 	_emit(ARM_COND_EQ, ARM_B(jmp_offset), ctx);
 
+	/* tail_call_cnt++, only once the tail call is known to succeed */
+	emit(ARM_ADDS_I(tc[1], tc[1], 1), ctx);
+	emit(ARM_ADC_I(tc[0], tc[0], 0), ctx);
+	arm_bpf_put_reg64(tcc, tc, ctx);
+
 	/* goto *(prog->bpf_func + prologue_size); */
 	BUILD_BUG_ON(offsetof(struct bpf_prog, bpf_func) >
 		     ARM_INST_LDST__IMM12);
 	off = offsetof(struct bpf_prog, bpf_func);
-	emit(ARM_LDR_I(tmp[1], tmp[1], off), ctx);
-	emit(ARM_ADD_I(tmp[1], tmp[1], ctx->prologue_bytes), ctx);
-	emit_bx_r(tmp[1], ctx);
+	emit(ARM_LDR_I(tmp2[1], tmp2[1], off), ctx);
+	emit(ARM_ADD_I(tmp2[1], tmp2[1], ctx->prologue_bytes), ctx);
+	emit_bx_r(tmp2[1], ctx);
 
 	/* out: */
 	if (out_offset == -1)
-- 
2.34.1

