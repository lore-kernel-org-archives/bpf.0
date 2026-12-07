Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611209;
	b=TCVxVVMIvjSlKvmhB2ShzZXK7G4EEvf6wx4WPkEZzCiC+o0ahsL7YeB99wx22U+VNH+V
	 +4vNZDB97qoezo2XOtEL6Mwa7SH819cZLxx/3W9Y3RWMjn6PjfUBGZbsl4myrMiTMF7v4
	 /t1xDvUQHy7kwALK6z/eHEF+kTriXQdfMpGW6wYZN0OjxpmB0WLvriWWMOwUlFTyQERfA
	 x8d1I5SoDhQsqB0NlHEy/hIlGUb/w92kZlE7l3TV48fnI20QmENr+SnYXjWnpMpJv+HVy
	 jMLcnhNDPYZRJusKpU/lQKuh65aLjhJNlYFhkG3Eur64nDHd1Heui4lI6GicE6PjtoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
	b=NQS9+bTAbIpSqz6wGzZgaPvK1WlAmEb2RCJG1ipnQYi3C2gylHE+pM7Guxbm9xL12Bp7
	 wEqGM/N0zSnHWmmuAf30emrVuorfppg00LkWt6lxnmIBZEneqWitsViD6Y61ShPB0RuZF
	 qM606X2uIevJTboarFSyZeLwIe19A9stkiIWeGWLDeU/xqABa5Jy7WVWzAgQe3w2Bsy0S
	 RYV+/36jbFWLRQTNTA+Egqd91fL0ZGkvZk+iBCJAxOAA92kgrr1VCGsCX4im8EQuQ27HL
	 4FZkCu+kuWoWfBDd//VvEGAdI/NtWPBzvcVa5oDeebL9KU+/AB/74YxBC/Ne9kaq7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k10VbsHe;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BC6606A6A5
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BC6606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k10VbsHe
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3082681c88.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 18:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611207; x=1797216007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=k10VbsHe+iGK7UKaBSW7felW0v8gvSkB7TWArT9PoyFV7743WkVj68LSsXSJm3HA6w
         N98LRZTblIHwC3ZkwSZnGBM8bSwFdiRs+yGgWQTP5/F1t8fLJ8jVZyM65hvDkVjbdldV
         XYXPg7yHA0O+TCu1xEwlQ7D6LlSRmy9lRRDz9UROiL6veONqCzKLA0V7SlA43EpMenv1
         rH7l7d/8vCdo9gu0bepUEuU7wmJfFCNW/eAkbQFyFHMERXuad1XZ5JDuTyn0VM6xK/wR
         Tl24Uv9W7HhEijASu4A6KG4mX/4WN3L5H19OR9syHKxYCvCJ1SIVS4xevAKT1MKXZlrB
         8pvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611207; x=1797216007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=kv50YS/5Uk+Zy7eYtwWwEZG3u40COdEtyGxhbr9xlsCYFmmVQ+oSpFWYeNbHcQvChC
         Y/YuNgVq2JVl0jq2bZKlVo0CnUHZantlaLsOUJQD0z3Yy3DyrfNsPD1aDu9idQeHrYsS
         ny2BnkLA4Gl8kqV40a9CMURk1lQJaYMyJZVaQI/uS2C0hSlNRqh3ctKDa6RVRCzXlWrn
         2/6vWeTB1eN+XfIP3+wxwbKdBkXg+x6LFxf65INoALLJ7D0CHan64VeTRzbCMJHcRUxB
         Uk082iQlSVIS+N+nrBiDNsgGYrut5NwrsUbYKtyT9rJRmYY3vdNxUXy4XEGRwDTVeEnV
         goXw==
X-Forwarded-Encrypted: i=1; AL+hErHKCXgMgmu6pqCBSYuv1aaRpwRsTspAcLXdtJmCNC89R2Eb9anj2OXL8dRSka3dsvAKDYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCbuvzBsi9SyQ9WbmU7Xdb/y6rFAr3jgqbMuWvqiB3yFzCYdEK
	/HMWE9/27dhzLvz53sVx94SJSUagun8casOFmt1E6ScG3lC4zVffuewhKVCYMapHQ34=
X-Gm-Gg: AZFdTZdJvwKGDgC0FZ2mjpWRkxBYeBT0Ihg9fw3jtv+rSkjYc56EJlZ9J8X1K+jXfx/
	kmJhlUmp34Y7V3R42CHHkEyKKeyqtdmUc0EZs5ARLmtd3R2rxIruvCBHAJ3qwoPG8sqrXQP2WSz
	L0MkpIaWQN1m+Rz7zosXUxSJpbPRhXwY2l9ywhBBU9YGb9pWvO+SePmzeOAoH+0MMChwdMLFaMO
	uckS6ajHNOeu2GlH9X3VaW4HTjw2oz/sH0BZ9pug9O4l1i5Z/SD01BwAlSbj/rlFtyRBCPx/IDX
	09NE5PYjwMS9OX8ljBcvvb/pbN7BpP8LYvn32ZyEYkR2EozUNfCN21Iryirf++JP0cZ/H0sbSmK
	O3stLIK2ds3p+QFC0fmDczIfEXCm3IouQEen8LBBMmT/TbkEDwYEPOA2TDiLXHUwyQoTb+MHzxM
	mUfVaF1KkSP46QZsLoy162YBpXVrZGjPGYTgsvh1AegNUWplzkDdcNUMKJUDtTjnvomb1X/YYiF
	PFPAczHu8r8LDUCkf+CDOCmQHX3y5v1qkDk46gvOAW4+Tg2AyXLG8nzZAwAxZZ5NTMDjZ8ZHWgK
	GNXFpez/6gdbtXyBWzw7pFnnfKYxKlFdMBYv7sNJLVHv94ux7aQJ8t/zixv9xX0PDjyg
X-Received: by 2002:a05:693c:8116:b0:373:5561:8d06 with SMTP id 5a478bee46e88-3875220dd6dmr10308143eec.37.1796611206390;
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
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
Subject: [PATCH v13 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Mon,  7 Dec 2026 10:35:52 +0800
Message-Id: <20261207023553.4591-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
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
 arch/riscv/include/asm/percpu.h | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index fc8b0c69e13f4..275abdd1c5a76 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -397,6 +397,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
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
+		__PCPU_GPRS_END(gprs)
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
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -476,6 +508,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+({									\
+	__auto_type __pcpu_cmpxchg128_ptr = &(pcp);			\
+	u128 __pcpu_cmpxchg128_old = (u128)(o);				\
+	u128 __pcpu_cmpxchg128_new = (u128)(n);				\
+									\
+	system_has_cmpxchg128() ?					\
+		__percpu_cmpxchg128_case(__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new) :		\
+		this_cpu_generic_cmpxchg(*__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new);		\
+})
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

