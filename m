Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306188;
	b=Z+Af4+/ZSNb7C20b5ZN7n4W2j82lmrHMrJ49BAZg3hlUkdy2pta7CLTe9cCV7DUys2a9
	 lGUngIKrmkWy53+9xFiP0MACWqdamb8antYFyOpgE64ZuNlXG3bzaqn1MBrK9WCMnU4Qw
	 /O02rH15yP9gaGKnPepTrGzQA2+l3mMowsq1YGV8nCZZHwpPhrpC2Y6VPbiuL3CZb+Wsu
	 tLIdXs8nGLfoWf14vJ/YwaWoFtn/Fm99X2nKskMAU6vzoLY611b5302C0CXPp0vOspxti
	 COPLM9s9O11p3htzYeRA+k2y8lSmyGhjxDslrAeprh/cBcSQA24/NGBUQVxJF53IWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
	b=PBrD469xE4ata1L9R3hHUxQEGPb8TZtIm4oytMZ8sHNvJRkXK3WjKR8TuG2XYq586w4+
	 1DLBgOfHkXvU2noRCH5fgJIoEq/IvxbLKL/6JV3FOQ/ivdgImHOtmQbdJ6jgdwJ87SQ4a
	 M8pEBM/QxBjhCD79cCVTuU7xIqSlcAQEfc9pgyAmgkVTOyKy5FQtkEg/jSJhrkUqKcTGm
	 11knFgqiAn5yiTAqFedmnIcQtIkv6+KQN2fbf0dYJc0P8LFkH//RQVQaYsYmVCcoQOMvz
	 EWdggVpELIolS+wXTp73NtMKOZEPCxhRcee2P5hhlQ8FCkhdpRq/w/XHf7kTgV5mMPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fyleBXPC;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16120606A32F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 13:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16120606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fyleBXPC
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so11334235b3a.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 05:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306187; x=1796910987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
        b=fyleBXPC1CZyjt/+ynL5Bu1sWjD9YXuAo0EDYQgmCYqT6rFWRWu3iKR5SVV2JXQpNU
         xa4fulQLxsZ87neFdY/tEO+lMT8eNE0P/jks9C21h84cKGG+ejBYjz2CpOS8Y1x9y7hL
         hSTSPHqGbl9zPBas3wcoxLfh8MWXWcMYIqoMGzayKx4fi1ikqcTP/CQlcqiyU9kj1aEO
         CJyjdvEn5wQIoLy7hEQY9SwvsgaCQJLuZU3nbhoXnnlKRfRlSEsL1b6iW3hpmZ+ES6E9
         CVmOB4v3HZowte/0XxGr3liC/xZB1yQUb31AxMGjTTiA0MOdZVawAwMZ3jUCgJmxwJlG
         tDCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306187; x=1796910987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
        b=igyigGNBhe3w3dT2ABFOVPh/uFuXUfub9FJUOsCxn7rnCpxi+ubfYoX8fxBWGtq0pT
         bZNbbwF0W/pBJNgbJ1V5W57KT48DcMOLuPVbGFnsNmAk96ivsLqp9Rzeuz8FrbI8rZEx
         ayB4ImTwpkQaC8f+nzsKKQ2EIpx5n8FUny2oC5T/DhAJszgEm4JK575logxmgEvzgOlv
         ifSrNAi1MfdkX1DyxnSgLT6GGPv5gLqsWC385k8dgW/sCWolM5pXVYR0nIQsHUhf5wqv
         DF1SoKnS2X9eGyOZSk/nl7u4MtiWcs6oVWI/eP3H0D3SRwgoNfLLzVteBElL478bzRmw
         3jDA==
X-Forwarded-Encrypted: i=1; AL+hErHosK3JeoQMx/fYlKu8hBSVJzz1LHPUoFbneo54DtU7bMPNKp4MFncKLpCjlha65U4+PHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WXHLmcuJXWwL8yAggWehntiTCPhxNruVuld8dXON8sy25vLA3
	Hm7AKkZzy4nzHgB+39ZPQJSLk3iOWq/dZ/5wWLZT9RfzE4TvRwap2x27vJrT/5Nl8DE=
X-Gm-Gg: AZFdTZc8QTfr4LOZ81nSLfiKTqjQTx/hUyVEb8aNYar6oOM2xSeNLkkFRAsaA2vjKAl
	bcf7I/jOZOv9aD0xAEbIpKxqEGkKwDs0Qa4OvAvIn/DlhYZp+lAgo8mFgzs9yRRykcmsuaQtsnb
	P7aA89O5lMa5zAjekcLvKOcMmGbJnUXF7uhWMQQWvaFABvziA2nx9tcJF1j93xaBKyOHtU0YMXo
	LWUDhXH7e8+xo15O4kAl0h1TfPDYBa0pBYj/SGkw9DNeoBOAz/zG4HXQxWUVLWlMqnegw5eCgvA
	H6V3QfVA4jrG7lTP78p7MQAeFKEJjvOAhA2TT077s5XFFfG2MQEg5C6oWn2F+EZ6KRfN7ExsPK2
	LaMEeHEQIM3LV4gftWr1TmN0hsy4WZMqoaA48GsB7YCf33QQykkosz6B0HilpYgjuFxn1VKDw7V
	23jD2bnGs2D6S5CUqWDoWCsq75QUIum/dMAZU7Sz1aQF/8SnYm2IeP1PJYigALLJR+Oge2bp9i1
	uM+zC5CrZudUDsHeFU8UBlVvOaElxNGxssu7qozUw5N0KhQupRxqAApAQpsx9N+Q9TvT4l7jt9g
	AUzhyjAFsL8Sc8XSklO1zGAmpsiH647d69SFDCxiT9UQUTs8dthzuSfMCSLutv0W+MA3
X-Received: by 2002:a05:6a21:328b:b0:40d:5157:feda with SMTP id adf61e73a8af0-40d515808e1mr19546426637.3.1796306187148;
        Thu, 03 Dec 2026 05:56:27 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:26 -0800 (PST)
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
Subject: [PATCH v11 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Thu,  3 Dec 2026 21:53:22 +0800
Message-Id: <20261203135328.32990-5-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index a5ceedc934b54..cd88618889494 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -176,7 +176,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);		\
 })
 
+#define PERCPU_RW_OPS(load, store, sz)					\
+static __always_inline unsigned long					\
+__percpu_read_##sz(const void __percpu *pcp)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	unsigned long val;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		load " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [val] "=&r" (val)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp)					\
+		: "memory");						\
+									\
+	return (u##sz)val;						\
+}									\
+									\
+static __always_inline void __percpu_write_##sz(void __percpu *pcp,	\
+				       unsigned long val)		\
+{									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		store " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp), [val] "r" ((u##sz)val)		\
+		: "memory");						\
+}
+
+PERCPU_RW_OPS("lbu", "sb", 8)
+PERCPU_RW_OPS("lhu", "sh", 16)
+
+#ifdef CONFIG_64BIT
+PERCPU_RW_OPS("lwu", "sw", 32)
+PERCPU_RW_OPS("ld", "sd", 64)
+#else
+PERCPU_RW_OPS("lw", "sw", 32)
+#endif
+
+#define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
+#define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
+#define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_read_8(pcp)	_pcp_wrap_return(__percpu_read_64, pcp)
+#endif
+
+#define this_cpu_write_1(pcp, val)					\
+	_pcp_wrap(__percpu_write_8, pcp, (unsigned long)(val))
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, (unsigned long)(val))
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, (unsigned long)(val))
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
