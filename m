Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374885;
	b=4Td9LVlhDVd4pL+/qMql7zVmpzZRvp9uzfs2i2nB6Uv528aXu/+z7KGVmDGKZ7zi8gxM
	 jgAp8bmDh0PLJhH2aa4sYpKZvBt0qTCJuYbpJUZmd/uSojAZy9rul+niPfaKxszaA+tUo
	 7a/W6ZGeApJolPdweVycI72KoJ1I1UuW6yGsA9zmznn3Ij1KQSRu37i8vKIvmNSifMMqm
	 QoXiMoChyJVAn85vOmZ+ljD38FTfoMg2xPPaGznF+9kFBw22QwmukM3sF4Mk+zQ6poyxK
	 TIQibURB7iXnIb/ILplnJNNhOT3RQ9NqvflvE2qNv5/U1B+VNadxea0pWcHIztX/n+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
	b=nwLmxpACxLBXLf2gx25U/c4ac9bjwgPNETH171w2+tTmEax401fjrcyO0Nhixif8u4aL
	 XccG8oXALQfyA5laXq42PZGpB9F+0R2D4gSGbXKCT0mMgNmCHahHg9oTxgNhqBYLBtaS6
	 Q7+lvgPIN/ZbcJc1IH9KA7RYAxyWfZOQpdlIQRzIiH7jVmj6Crg8W1BVs7up1lVJ1XGlQ
	 5O5l4OPREskrnNmUvFXY5MMJfvMJms9lONNBEspItT1ENUAbvYWpD5kErtdvtXlusxhvr
	 rBZWVdDw5DM2A3k4EAUPbpZ5nLEg6Sjqv88+WeRmzkHipTLFgxo2OHyREONTgGpuAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hdQkZfyN;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A4F606A33E
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 09:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A4F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hdQkZfyN
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03f3631b2so4977565ad.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 01:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374885; x=1796979685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=hdQkZfyND+PDJaHqJ3d3HXM73RD+igN5822uf3ZLxeZHa8ywMQXxR7do2bDCxqh3Lg
         eV7O3my8ABPT4Ylm0ksHayEzFRgysVtEcup6yt8TtvxeCOHOX/waNJ1e6ci0xNe/ILsz
         sCUjGB9IZobV/ZisyKirXX8LYYHtlrN1+y4dZTxSwkmP00bNHxGm0uogXZtgEccNfro/
         BDSjFqgFkyzBcR3oIj7GHat0272fLly5wH7NM5g33jfZTtWsh0Lwg0AnWjHiQ3T5HQ/+
         njUejTsZiNkYy+EJS+nM7eS5aRi7P40wc3pHdS+f0On4DaQUNprCiWWJqX03KZfHlnGB
         rBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374885; x=1796979685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=dSLi6sKVkyaI/YE+ry/FKFkodFG+7T55JVZq2rJW+/NG4mB6Xi+PPXpVRrXTkVcNBU
         s4Si9PPpRYGsUUOi7GBH/zN6ecVtf4EAvDYhLUD6hNcydpJU55tK67OHGdd8qsvRGl+o
         yXdqZtEtqD44yFB/o2UKrCN/GZAGrkgfo5r7yULh6JF7AbQstPUFj7Hytr4Ue3tjujVp
         98qkUM83mUYFFJkKT9b3tJH37SbuNROHgEPPafhA4g0lqbuBsUWIhQAUf614PdLISwVD
         FdIIgwQR1cBNbMfVor2udySgb/BpUc4nXCLSb2TQmnPYT+aHmhD6NgnRyFY1xdJKFAWC
         D7EQ==
X-Forwarded-Encrypted: i=1; AL+hErHn7v3R1b3zfupUp0hpKdup9GRVoP0XNbsx9iMRYIapGZUgRCz3KzFaJwB7XxUsQYkEou4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Hqr8k7XTVGlA/R1y1CyMqsHZBCiZkB4E3HOnudbLEhr5sRDS0
	KSnHM9Rv0kvxr+mt2SMFAur8tqQA9lDKWqcDmm2u3Kl9LjoTz3CHvJf/20jpqYaoarg=
X-Gm-Gg: AZFdTZcUr/bFTrSFbCHfzM17tQ6pHtywPtxov6rMbt5/fwM3wc0jj2Mz1VN6oaCd8u9
	UDzyV23yE09e1priaPkzMo3XhSAsTzH6BzB2C0neQVHGwNYImtYWZW59n1vFbbA050sZhzZGjch
	yRHrAZh+Sq+FhkqnQlRfTLnmE42QhY8vCYyzg2mrsvL8TMHiO5eS+nTzA92cyUAxglHfQ0kt9T+
	wDZryyoVt2OVNl/G2WuV4+Vez1Ty3Ogcs3flM1S+Z8ePSel91mX9VASI5YIpVVfcfkkUmI+tjLb
	3aBlfpjX1Vg4HvCWeiEhfKqPxfMfCMzrnmaYoITUVkx/URdYKk5xlx8wrWSnhFwXcASu+uFDm3i
	4U1K2Ly2YxgsquZMfKCMQaU2Yz/KwpOVHd8eObl7T6cxlUOeXkSGXxz91IxXge5D1mnCjkAa1jX
	LEO0yla3We9mz3v2JBtpigFGXX5/ffamsfPnInVoed5c970sUABTjGdvRcs/O3MWCXaNfAsCfWT
	itwjv+8fN8k8tUHmS1InomZZhw5mp2J6tKqhwdbRShKXWhPDtmq+OvgtRZsmkKahtAhiYegKiY7
	FjzCa1QURo5AUzuvetp6U6IQFMPCg7TryTLqLBg/PT7JW0zDzrUDTloG47YYDo2gI70=
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr985866a91.33.1796374884308;
        Fri, 04 Dec 2026 01:01:24 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:23 -0800 (PST)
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
Subject: [PATCH v12 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Fri,  4 Dec 2026 16:58:54 +0800
Message-Id: <20261204085859.42277-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 6d0a11b49563f..f67dc601287eb 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -281,6 +281,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

