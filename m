Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004867;
	b=UzciF0Xp+tFjEPSQObHD49t6FkCwsrgLD311jbK63OwjvmlQIYtkjN6G7HdDAn9oZh6s
	 qz3MSRefc18zSe99mYuf9ftrOnIe534XKzJgPEkvbQxFNbu0/KrwWrJEDp9pdUwhIJkDh
	 yNr96sJZfxybh/gOi7RNwtJjvYKkT16F8fNpDqHrd7eVzCcaAOfkPxR7MHZdj3SxcJdri
	 q1oUEf1UkX1Xk8Q28LgeD05zJsr7IXKZ/7bTcHjaS12ChG6v66eyopCDrmcS4tA5FuX2z
	 VJ3CFqpzWjgAf8J8/EVA+Rfn6KhkwKNaw/PNDDlPL2hPT4fHyKPoAFW4xWGdtP4YAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3Pxcw/krvukS53g8Zs5GFKfmyrvuUWE2K39wUIl5JLo=;
	b=haBC3Cgx/6zNTfic+e9uzk6udcjxCGsDKvUWRNs/RUs9d7hhnP51bvcQfunfORtK4NfA
	 nKQ0OXf77nsny062gR/mOckFTDkXVb39LP8VlDkyLP58WA31goxTFG3sO31aazFnhRuxC
	 Dt9yf7cjKAE/JQx6oC0tu63uDkY7YZvPyNc6idoCxoXsqHtUdetrohYE+7em2QQ+ev2/d
	 8d64h/VWqYLQbmREef4dF4FlZhkvvXCNmwg8vNaufG/SP7HFwlQbABkcnfgRaPCa10Ke2
	 8DNP6IpQFU6oTkqg6TLqD9vQI8g4OfD+YzzFreE1cN5v7GgspAi7oMOGXWRpAy1F7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr8YreR8;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47929606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47929606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr8YreR8
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1c4e1dfc460so126157c88.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004866; x=1798609666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Pxcw/krvukS53g8Zs5GFKfmyrvuUWE2K39wUIl5JLo=;
        b=Vr8YreR8G7YCDIHuQqEe6GL5S3glXktoEEqNzOzttgV7H5J67uo8z6clGik4aeofNC
         3W7cMBaJ0q/2zXFaFbnGR22f1R1Efmnon6GP51BSaqA+sSyOpQYb8gaG+e8QFDdzJuNx
         giNN/6VEkGWM2ZrS5Bptrgj4MTsAb4a1NuifE/TT6NcMukUbGdWGslpQZRQ49sVINTTk
         ZxKZlQsmGYkGnB9Ia/MCg5GmZLHH6YeYlTL7+or3N6opUZcEpQO8aQQcmr4xo6IUuXka
         yCAREACwAnHnw/sbQ5LvcMBnYuD8qWmL7b7Xq2vYFfcO0KL8hsGK3Rd9r6SCf0sQv+DP
         h0GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004866; x=1798609666;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Pxcw/krvukS53g8Zs5GFKfmyrvuUWE2K39wUIl5JLo=;
        b=zLzCjadeayUD3RSxPI0/LMot4Ah9OJtM4crG08+w9y3qt8mrgpezelMzb6ZYRjoFdO
         pm3d8wZBmVN7eDKROY9FJoO6iX8ydkb26yoEYwhfRAaHtiLFWqq3hEwSmbrpT0xOl0xP
         q9Gjttb0xWgXQRggV5P09JHgDwr4Y8AV/ehy+klsr4ggFJVE96NGAzajf/4+B3iXv4Ly
         kEytVYQWnSyFOFS0RHX5gGjc1KJl7WpIZaMyhlidUPKAcxU2taq5SKg7pEdM7LplTtgT
         tmZludaXiS/aBAfFLyizvNkpmKNeQxFS8QeeP34UmzCkQhuZII9h3AVqGfq0u/Yiq04H
         ME6Q==
X-Forwarded-Encrypted: i=1; AL+hErFkUaBcrLpW676HrTc8MkqUfQtHRDUEyh5jZHz2IoMowCeJpJDyDIbUT5oqhI6IhvIx70k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEWlrK/lb5/772xSJ07v3dmzPeUBR8ojkcWUoNv/iHNLh6pctz
	PrVSyRpXVyo+EEDIEbtBa9olIXlxlkTdci+joMtOcmzZjZkI/aO6r1Sz
X-Gm-Gg: AZFdTZcd/8pSbHTSHmbpKJNC/oWbCNB0xTXTri/wiFWEpwL3CKi6lN0ZnrrVLh3T9la
	OH1BV8VEZ3TToUiYEyIXjj1+spelJGTCxf7wZFqpHl+ZIh/p7/fLJFt1wQQTE66w6Q7aPkhsGKW
	vg74X9b32aojiRpA4edgU/kH5Q2AsNqyMWCwOys0zbp3mb7RLSGRNXHZZkyoPd4HXH/EG+QHAeT
	fdsgsySRkkwo+mXhb9bYLe2y1DfPc7cxGx9UPwSqk0R8E1uf2pnbSc4GsJFi+4SKN00KG575t1y
	QO5SYVBS5hNsixIrE453YXAEIa+w1VCEaVHzQ/OwHAo/S/V0RpxI/qW9P0n+DRWHq9EI5A74Z+k
	yIrl97o50wLI+LD0zq5j9mxgrvwYgS4wOlPuvELzapqmb0Q4PFYhvuPOkGQoL5ozbfSshFH5XcH
	doNHRn46QkzgiIR/NpCWj+4usWQnkHZ3HkTKAmKHuA9fQfqiodl3S+OK/RnvEuYD7UcW8bxV9mS
	D4RuNkv6OAmuPKt60dhtCAy5bAsf4qm/CEmTcvvYsxXlO0WYNeqhAL6XWMhCJQ0crIb9xkF+H3K
	8f0a4NP2Tm47CRBbyt+9UYuvWNDbAcONNzFTGPKDmIaFZD2Hd9c=
X-Received: by 2002:a05:7023:e4b:10b0:1c5:8625:9f81 with SMTP id a92af1059eb24-1c9b590a470mr4190087c88.1.1798004866260;
        Tue, 22 Dec 2026 21:47:46 -0800 (PST)
Received: from [127.0.1.1] ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm38065383c88.14.2026.12.22.21.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:47:45 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hengqi Chen <hengqi.chen@gmail.com>,
	WANG Xuerui <kernel@xen0n.name>,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [PATCH bpf v2 2/3] LoongArch: BPF: Zero-extend narrow unsigned kfunc arguments
Date: Wed, 23 Dec 2026 13:47:14 +0800
Message-ID: <20261223054712.3047320-3-li.richking@gmail.com>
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

The LoongArch LP64D ABI requires callers to zero-extend unsigned
8-bit and 16-bit arguments to 64 bits. emit_abi_ext() assumes the
upper bits are already clear, but a BPF register can contain a wider
value when a program calls a kfunc.

For example, bpf_strchr() takes a char, unsigned in the kernel. Given
the bytes 61 62 e9 63 64 e9 00 (hex) and -23 in R2, the callee compares
each byte with 0xffffffffffffffe9. It returns -ENOENT instead of finding
0xe9 at index 2.

Emit andi with a mask of 0xff for unsigned bytes and bstrpick.d with
bits 15 through 0 for unsigned halfwords. Leave the existing extension
of signed arguments and 32-bit values unchanged.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-281059@kernel.org
Fixes: 3f5a238f24d7 ("LoongArch: BPF: Sign extend kfunc call arguments")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- New patch in the series to fix narrow unsigned kfunc argument
  zero-extension in the LoongArch64 BPF JIT before enabling the
  high-bit bpf_strrchr() selftest, as reported by Sashiko on v1.
- Link to v1: https://lore.kernel.org/r/20261221065554.10647-1-li.richking@gmail.com

Tested on LoongArch64 QEMU (CPU max) with CONFIG_BPF_JIT_ALWAYS_ON=y.

  Tests passing                                 Before    After
  bpf_strchr(), bpf_strchrnul(), bpf_strnchr()    6/18     18/18
  Temporary kfunc module                         3/8       8/8

Two stack argument tests were skipped on both kernels (-ENOTSUPP).
An additional register test with 3-byte and 5-byte structs passed
on both kernels with the same pre-existing invalid size messages.
The corresponding stack test was also unsupported.

OpenAI Codex assisted with the analysis, patch and test harness.

 arch/loongarch/net/bpf_jit.h | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.h b/arch/loongarch/net/bpf_jit.h
index d835e256310a..5a329eaa48b3 100644
--- a/arch/loongarch/net/bpf_jit.h
+++ b/arch/loongarch/net/bpf_jit.h
@@ -82,16 +82,18 @@ static inline int epilogue_offset(const struct jit_ctx *ctx)
  */
 static inline void emit_abi_ext(struct jit_ctx *ctx, int reg, u8 size, bool sign)
 {
-	/* ABI requires unsigned char/short to be zero-extended */
-	if (!sign && (size == 1 || size == 2))
-		return;
-
 	switch (size) {
 	case 1:
-		emit_insn(ctx, extwb, reg, reg);
+		if (sign)
+			emit_insn(ctx, extwb, reg, reg);
+		else
+			emit_insn(ctx, andi, reg, reg, 0xff);
 		break;
 	case 2:
-		emit_insn(ctx, extwh, reg, reg);
+		if (sign)
+			emit_insn(ctx, extwh, reg, reg);
+		else
+			emit_insn(ctx, bstrpickd, reg, reg, 15, 0);
 		break;
 	case 4:
 		emit_insn(ctx, addiw, reg, reg, 0);

-- 
2.43.0
