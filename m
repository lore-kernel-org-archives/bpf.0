Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459321;
	b=QVinH8DnqiTJIQ9h4BUYoTkz32hIR4RAGPIG15jxVz2XG1ks5+al52sha5RQaMaPxzKY
	 0smi6xsrHR6jAl4v3Lo74AODibJGsNYJAdc78D4qjrEqp/ej4PpcdUnEFqmeJVLd5Skck
	 ujY6axrSkC9HX1sLafpGIs9SOSLubFenHQ4KUIUyxbH+YiDx8+/LSCknfrTMI0A5UknX+
	 CYRL6ukiZ5kC0mdwQOWymlqiudAzK4b+J7vF7Z4l+ogiIdi9NvQk3sNYcFnm8UpxbyvMm
	 uWRjGDy1VYPU6vpNp/+4Ctc4/kQmFFTCARXj+IB8pSaSY36evQV3/VuSBhwGvfe1wfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vLUH6uXXDKReet+kq20CYyQG9nE3ttzq8aFKfQdUI6k=;
	b=JCR3frxzP/hdcoaQtj0Phow0rFvqWU25nbKxG84doOfv19eCH2r90h8uVBq+ptFAt31B
	 CLfp6TrLuUYXp18K6O4OfhtM+hs6WZvS4L3JuBWG9YBUftRxKqg7NRmDhXlQxhvyPNSGY
	 KnRKlZB9cMkg6lsWRuZdAx0QWXc3P7bO6L2FNruDvj2q9wOT7HNKjGNJCiXq3/IKCbRIN
	 O/pQdd8czGVweR1i4zIf9/hABVjfaYoMBUAl2dZugDhRq7xFZrqyjvKnaT/TITLTgZRPx
	 3ZXxf62g7SMu9rV+5WQZmIABqrmv4Q7heITgTCzvjE5t53x3SIyf7gC614XR6GvDBBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+0ROxYQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F09E606A6A0
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F09E606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+0ROxYQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so48970435e9.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 04:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459318; x=1799064118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vLUH6uXXDKReet+kq20CYyQG9nE3ttzq8aFKfQdUI6k=;
        b=C+0ROxYQU0RJxlkVktYbRVa78LAcDgYWdt6AdvRi/Lj1mGnF99sN3YGdqKMU9N3fTX
         wevEBgB4qACwK/4diF+WSOPEe0cm+QqodSoYzD3c6xIElLxaV3ony3irSulN2qng5sSh
         rqS8z9T6OZKpKJmlLYDjalXfZWuRCvUYRyHTW0ehr5M72MZbTTZPY/2gCYZ3+d5qlKI9
         MoCrkgPBOk78NIw7wqlIq4+Ysj2VFSRAHVQIyOUquRVYzuzDzYVkLsH/HJ01f/xU3byL
         U8p30BIm7o5Od2yXicnQ8CVxDWsKSnlWvvPVM1sHnuY9T/MjlvynhF41Gl8PWZdmA7Lp
         BjbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459318; x=1799064118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vLUH6uXXDKReet+kq20CYyQG9nE3ttzq8aFKfQdUI6k=;
        b=18Augjc+HzEYHExeIo24rnjjBz5XFbCNUXjfWDdIhRguJSDQnGXMqY5xLgzjVOQRO7
         zqZe2FPZAIjp0UpiPGIfIf79DTUWMGhGG21y7YON3XvjFCQbpv3/xhZE6/sIO7527Bpj
         jIPm4q7z2hMfUYZbVFZpug6t7A8UorYEVaKDr6k6Ee86IcwmCqEJbQYZwZW7XbulvJbu
         6TVu7yjzg17U90EuDmXV0xez2t11TM/UhvMDufxXi+qjvbo3Zfng0lV4XjvdsUbqO1d7
         gGObZOoQJV+/VA9WL+8vrEUYQwcl/SbSPNmH3iQjYTEhYkjZxE7XF3p+E6I1doRw6cct
         8oBQ==
X-Forwarded-Encrypted: i=1; AL+hErHA07e/0p98tdB4uTuVsZ9hmKK4Q6eFjH4D938FVLCsgH8z5H6Cza/HA9R2xXclg4DozOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm0Vo2Mx3f1v3fs6xSjrvwxckCEu7GiBb8xBGX6Yx8foRCpUBx
	5n+cCUotrR0Irfi70vAygcgFpfamOcnF0lDW4kqyxSZR4VPzLcgYfByz
X-Gm-Gg: AZFdTZcAu7TfCDJh+VltP7SYTgu/G9ybTi38WtsAAo3SvqRC1/t5jcgvJJE0ZlMnDZQ
	Btt3qNbNWO/Kin4ObBa1FuT7HSG7cQw/qXf4HuOzY8z8e1k3SSogDk+RNEd3CysdZntahivaAu8
	/SjgrzQToBA8rD3hERcNp9P6FwgnzAW5RQeOGHXp7IE03WNDEcrlSfKv600BWJF+584Ij0LefFE
	7s0bZtXK6okLNqrX4xA50wUbLpF6oB37Bcp4l1SZQAJ+DocsgQeVbtGoVNbjQN5u5yC4R+d3V9i
	ckZn+X4ZBe7v7PqzBfeltQAwYBc+ceCj8am0o3WND+dSiNGq4wEC1fXww6/xYL71SzvT+AYru+E
	3E+HsjOeLxqDp66fnnLBSsKlziwT0U4X+RHesIY6sRPugjl4ahWg9+7Z9fdx5/8iTIyWBmBCypR
	2Zi+CZflP5nCMBjqrzbe+GgAKMjmNH8m8y5MBkI0fjuHe1GS3VANre1pxtCR5TGkzBN+gCZe1Tq
	nNqWvBRMi7XdBDD1p9DWYX0T3aZQ9mfK/XZVc1mE8FhQozeg+OEvS9PtrgiliDkU3mwFqHxH67V
	Adno2Hz7WS5xe+mPP6d11CpTbrG4m3NH1bFgxmUkyL5UYgqevxx0v0DiGK2UdrlTqwU0Tbvhfoy
	1Z6vJIVLtcgVblub9b/efLp8PjLXjgxAMl7dfhYVZmldyRReBH+UwtUefzFGH6mM/QUnDJvodal
	v0fm/SDv33Hp4+krjSn9GxRYgjOku6x9Fndx8P7uWI//m2L60oorGT0vb2vjNn+AuhrNc7Kj/S9
	3w=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr293223555e9.11.1798459318504;
        Mon, 28 Dec 2026 04:01:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28086500f8f.3.2026.12.28.04.01.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:58 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Paul Burton <paulburton@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>,
	Nicholas Dudar <main.kalliope@gmail.com>,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH bpf 1/3] bpf, mips: Add a load delay slot to the epilogue of the 32-bit JIT
Date: Mon, 28 Dec 2026 13:01:53 +0100
Message-ID: <20261228120155.58498-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
References: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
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

The epilogue restores ra from the stack and jumps to it. On little-endian
the jump directly follows the load. MIPS I CPUs like the R3000 need
another instruction in between, otherwise the jump can use the old value
of ra. This affects every program that calls a kernel function.

Call emit_load_delay() after pop_regs(), as the rest of the JIT does. It
adds a nop only on MIPS I.

This was found by reading the code. I do not have such a CPU, so I only
checked the instructions that the JIT generates.

Fixes: eb63cfcd2ee8 ("mips, bpf: Add eBPF JIT for 32-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/net/bpf_jit_comp32.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 01f1fec7d9b7..6577fabab52f 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -1519,6 +1519,8 @@ void build_epilogue(struct jit_context *ctx, int dest_reg)
 	/* Restore callee-saved registers from stack */
 	pop_regs(ctx, ctx->clobbered & JIT_CALLEE_REGS, 0,
 		 ctx->stack_size - ctx->saved_size);
+	emit_load_delay(ctx);
+
 	/*
 	 * A 32-bit return value is always passed in MIPS register v0,
 	 * but on big-endian targets the low part of R0 is mapped to v1.
-- 
2.54.0 (Apple Git-157)

