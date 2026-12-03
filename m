Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306275;
	b=3RbiDYfObVq1f1xOuh0cwGZjuMJw59IEo4yTXO3sMTQ6pdPRBM3FqGd8Z65DU9SZe2j+
	 95DRhEah5mHE3UmzBP4u/1reD9WxABxtTtqzw7HlknEnNLLLt6yCP2sLwxCoE68S5V37q
	 ZGtu0uxxUXinxaV0i03hsT4C9a+UJwnN09Q/BV3pr++2vvdBC3Qn1uVirRqzIouaFl9n4
	 xKYHdd/iZrZzxJHS6Vwttu00/uiQ4tD6ZhufrQhJLPSkPf6u1ShkWBbDTbXLkBXXkQOWn
	 0otB4lRhahnl4sIRIPWBFP2aSbHEP/SUkOiDmiVrxMpji8edr4we2oAaPOO+8LTBK7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
	b=KM31tvEwxKvYLblLdBbZOlbkmSwbZOLyK8VlFISUB6Di95Vm0La/g8DEgYoPEws+Wug5
	 zfRqOl1In7z2Zu/To/jsv1qXD7k5AQ9qsFo+7MRFa1FdpK9in4uH5kNFACPLBsg1r4CJ2
	 4n4Kxm1xAhqjapJVqGAtEejbzhb7PD4R+VUOHmq6l0CtpzZg8dx+XM+JbOVxYhpW/A0GU
	 KZlXByBsqaASiEko2cDGmZs31MTAe4bEo3K+P7BTn8J0P9zQ2YwJ0Vg/W41PxPIJiVsMR
	 jkK+wJOrXGxja6GmC8X6YlN2w/etSapXu1BLCTLz2AN79cvX/INFM19Zxkz7eGByX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XjokMcNn;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FCB606A32F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 13:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FCB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XjokMcNn
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so9772223b3a.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 05:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306274; x=1796911074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=XjokMcNnjn1a+rlYiz+XpY92R3hcUo4ph6o3G6KKHDfSvyeoVPcvpmWSQCroVJWmRp
         +7BhKig3frGuPKHU8EDRMzJeVh6/8ulooQ2ceXGnnvo+spMRZvJjmpzqwBfh0lQHaiTn
         KmIg12FB1nLYmZI20fLm7A5SRucq3e8VTB5QQhhUaHMkA7hOXNxnHOZDPF4SA9v/uU/b
         rggYafqoeYeXW92gp93re6s8f+XkmSKvUMi4exEB3OMegfUg2wjBSXjiGv6g1EkdXa4y
         hHD6l5XCpXE3dqEpaVoB6wPCpFLE7kr+uU1KD4MUhfAAksC0hJM1wOfwHgOgRI7PjVjz
         WtOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306274; x=1796911074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=ywFiWZy0gAcFvIW3WWnRQftyPzCYOO5fj/0mo92sg+VDCfMlPSh821Kqjh78x5XMvZ
         fIjDjiXwfFTH6JNd1QBaNyTW27MUHbloAOO1vGdgTD9I2fvRsriWAObsoco+WKipxOyn
         9QS5dHrmEp5LE6It1fosa765ll18IjdSx7SDYEOE28p3LnkfgHVlUb3ZEpOEQ6jE+Xz/
         pWsMSp2EOxe1EvI18iJIl5bzoeMmgx7H7Aieq0Zlsy6i0kD7c8vbbDN5BydvOFjuHJwz
         soiz3+ijvROIvKg/Si8oo4XjBSQsxDcsZ2vTIGr+GAHM6oPSiKnL+be0oaVLXuYKDDKj
         y2rg==
X-Forwarded-Encrypted: i=1; AL+hErG4hzOTSnQs8gttuIfjY3Y/V4xI+4rn8fGNu/Hf+sfzllvuocy1srDlhT+ggBghS7rqZRM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WTwWRJkvV1vuiXZ9z7p6KOJIU4W+OpTAJzIKva2YE56j3a5Qs
	rN5KhadO2+xIbrVFYyvzPyQD1IhphjSjDicTmNaJ2c2mrQvC81M/+EhWhVDA0UAfwik=
X-Gm-Gg: AZFdTZfFcWDWq1LOohrJndfEvi7snU/DBdqoDQDEWuI/LRZreBQl1l0olqQ0w1gpq7m
	lVJeBkqSpa5MTxiCUSBOLZWRaYWb91mbZYKgTPyiMMKFEmzAh0QGjLy+hCwlQoqPALAYs9Hv4LJ
	sjA3GDhvB8ewZ6a3uR3CT2Xo38zHRrnWt6JHj/WwyJ8v8FSuBCbbfPUDBpFK7LuAIs037Ier2R2
	KBgpJj2ppyoVmLEkfQf4j45jjKSL4RTRabJuguGfmqjmh0BmnCxxNJdfOoTxGmIZN+JvaCguJMV
	IwmNfrbeYL5Z0Z7LSiQrlSupL1u3G1cGl/zVTaotyQLpP3UZ69HxmWhi52RJ5QMdATxjDHBojBv
	3yibNf2tAdcuZ/kvsB/UsquF+VRIHV8UboDXnTXGJzVwWnH1FgaJwaRA8NRXMHcSBIlPVVX3oWA
	XcDT5xRoIaUOiHt96uaefARBbknHSctLDM5PDPnWD6IX16ADmGzHTz/k0Tv+LxzjpePXYwmEjw3
	n8RR1ajAJZZMqPYp8OEEnWvcfDnoo/f5HvELMkbD/L+dDLpEnYDZBRQ6glQIJsMBIQmBtNl1LW0
	3tJP5t82HJ/BA3iESVrSrAJHhSlffPZRuadngQACIKAPMSWT8/fCYvqlZPWo60YrgMOx
X-Received: by 2002:a05:6a00:4fcc:b0:89a:8a44:5db5 with SMTP id d2e1a72fcca58-8c87cb4bbc5mr41685200b3a.44.1796306273774;
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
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
Subject: [PATCH v11 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Thu,  3 Dec 2026 21:53:27 +0800
Message-Id: <20261203135328.32990-10-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 64 +++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 5e7365044eae5..a9d8620417e1b 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -14,6 +14,7 @@
 #include <asm/current.h>
 #include <asm/gpr-num.h>
 #include <asm/hwcap.h>
+#include <asm/irqflags.h>
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
@@ -412,6 +413,64 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 __PERCPU_8_16_CMPXCHG_CASE(8, .b)
 __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 
+#ifdef system_has_cmpxchg128
+static __always_inline u128
+__percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
+{
+	__PCPU_OP_CONTEXT();
+	union __u128_halves old_halves = { .full = old };
+	union __u128_halves new_halves = { .full = new };
+
+	register unsigned long new_lo asm("t1") = new_halves.low;
+	register unsigned long new_hi asm("t2") = new_halves.high;
+	register unsigned long old_lo asm("t3") = old_halves.low;
+	register unsigned long old_hi asm("t4") = old_halves.high;
+
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)
+		".option push\n"
+		".option arch, +zacas\n"
+		"amocas.q %[old_lo], %[new_lo], 0(%[addr])\n"
+		".option pop\n"
+		__PCPU_GPRS_END("%[gprs]")
+		: [gprs] "=m" (__ti->pcpu_gprs),
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),
+		  [old_lo] "+&r" (old_lo), [old_hi] "+&r" (old_hi)
+		: [pcpu_offset] "m" (__ti->pcpu_offset),
+		  [pcp] "r" (pcp), [new_lo] "r" (new_lo),
+		  [new_hi] "r" (new_hi)
+		: "memory");
+
+	return ((u128)old_hi << 64) | old_lo;
+}
+
+static __always_inline u128
+__percpu_generic_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	unsigned long flags;
+	u128 *ptr;
+	u128 ret;
+
+	flags = arch_local_irq_save();
+	ptr = (u128 *)((__force unsigned long)pcp +
+			 __my_cpu_offset);
+	ret = *ptr;
+	if (ret == old)
+		*ptr = new;
+	arch_local_irq_restore(flags);
+
+	return ret;
+}
+
+static __always_inline u128
+__percpu_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	if (system_has_cmpxchg128())
+		return __percpu_cmpxchg128_case(pcp, old, new);
+
+	return __percpu_generic_cmpxchg128(pcp, old, new);
+}
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -491,6 +550,11 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg128, pcp, (u128)(o), (u128)(n))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
