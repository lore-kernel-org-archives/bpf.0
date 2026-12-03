Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306222;
	b=Gnadfm15FJI6P8Ch8Czse99Ldde/dgGFlUzOjZvOSajeA8bXmiGQyAFAYkiWecQoFQ+h
	 m5RhG5gKUo/av0KbGmuSPqM95GNwU4rFqnHWqYLKDWVlYxNAKS2E5GCyKkGA2NpU7402G
	 HUb6Uq/RVlbI6VYmVjvwwmzpH061eD+qi2JA4ZXtNOAZ19QlyeEb5jxOuG5TINR7QgTod
	 yjCqinr16bVr1cfV81UhLNfyHSIkXSHkaSIAoOEGcqHwtqOAoQcpPTa6C0BOZG7p+LSIe
	 O8Mye53eq2/Rutf2sZewGKImmR6Q1GWRgV5uAZBl/I0KYXLyhWgTPd8bQti8ZGDKQzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
	b=W6FmtINRZAymiKKFdbu52O8xzOKXDVQc4lPoGx2U7jrvGbFoq9g1AgyV3fFVnejaf06O
	 nktQtGm2ECw+OaM4mlUjeEmr96q4Tu6PV47H9jebWXf8HV/LTa/V6grI8YARza9VIP7b7
	 5KTO2AgWLd+hQmgRI3N5GWc9XYzbu2lN0RIJSUQ+Fkn3L8fjnJr0XcVw1pGfvCw67WJTv
	 MQDMJKdf56WUo+ucKumRW+l1AHgT5DfZF8ntPP/CmeKinnZ5fZZPowdOgb6DMObSDtl3A
	 d9XtOIj3cnU+TphbsMiZhjfj3zC4ba2b5mI4K30vDvJ7AGrgfxQE6RLhylgQLsUMAGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cFCgYJyw;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F84E606A330
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 13:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F84E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cFCgYJyw
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so417501b3a.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 05:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306222; x=1796911022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=cFCgYJywIBsuIKB8GEcC3Z4wNk9NiRtAz4vwF2Vy7i//G8+IvozkUAIvbyOsRSgWFV
         qd9DfZQCAc36xpTosLSO6zfCHid9oU9EsFugPM/LsoUULdYZ36/FMhehbFpnUKaQjE0P
         UtbKMQ4jyN5SwiKf5pfuc9A6lc9beU8SOuSSv4z9ezv2BFWiB7qc4OzVztBoG1DSN59C
         W2cvYAUXJp2f+ovZVaoNR6Zzwmqdb6+eBMU+UbfegiSDgXMAGE/yBFEgqQM+VCQhNU13
         3+RiSkBUnwRLHwj6hoM/MDi+ToPq9mLWY6NtRJ2m+9ndbg/FPeEt0nw+OZ+A/6S3L77r
         JiZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306222; x=1796911022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=a244CVeIC6qqAmQ4o/U3USxUcCsqXMFmKTln/pZ/DZ9i/DM+hN6+MPT/gS38NEFkon
         bmwBeF1n48GMCYnX4N3ayvYPobFzjniIpatJGR8tZff9XfD8PAfBJcbuLDuerD8c6UZt
         8z6RMi2N4xUE/lfNxPcHAblywpvaXOjnOMLTfY5+6LQSPQTuR9dTY4aup5govKYjBr5E
         gpKzzUFMPg8WByz3/E09d5J4P5f/GioFXsdUFs2CcKzcgumVSvrnxjFHqmid24AOFgK4
         1f6tIzRC+KqGZvmqxbmFiRS7ncupHyubPQOVCT2PhDAoNoWWFQhx3Js1UixwFk7MF5Xu
         Nt7Q==
X-Forwarded-Encrypted: i=1; AL+hErHK6mHdP/Ri6xbTqrzXXfhr2bUk01jzaRm/ffug7FujNZoRfN9RqofMk5VW9yBAmTMCtD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gtF64jw6ycVL7RP3vqcKdwNDuPTzQrXl7KK4VEgkuGEGUN82w
	wpzAaM3Xlo5pcoteYuK7MIviz6fTobuq/FVP+oC92B3R6PUfd742iCN+Q0Jyv2AwABk=
X-Gm-Gg: AZFdTZep+BngvRPelXdCJjm48RtCYDq9n6W8xBDEOrfg5fSBupYHRpJXVOdAzcs1k75
	T72zSiaEfnmIW/tKPjaCGqs7b8cDIsO0ilkFvKehXKzDSZJ6AAg3+Iaxnh7k4QOlrxGUWDm1+Yx
	2rf0quJylTmGwmiJlorBNSdiI+bm5EKhwPKYevjLdaGEH9GrJPLL9k2z///qi4Ad6I+5pHYYBb1
	RMhtXumu6uHFGSRERTdlJgBX6w+5PGBEXcImlziv1OhWXj1OPx/txLrSnaW6KPoDOE4g64+y4Zw
	SvSQlBooBXcpJXhvCTdP+F2z/WE5n5jWJ7JkSAZAD50/1ble0dVdkhszbOdTmubFR54KJTVwv7v
	Ms5Vi0VzAGGPVWOa7Ndvq0oIySzQkpxL+0P212UnPf+xxCoKSW1vnSvMNfN71kvpGYs+Grfh4//
	zond07pUsy0NvqHNXfZPX3UDo4WvaPkS0B3i7R9qA3CxoolD5NGOwlNkggXB9k1zuEhmjqWvR1P
	5itS3kLJzseVsu2yezKcJ7g7y5n6bx3JVhK7lapjgR+FuCTy/r1Bmr8ZYnuQxITGQEUN9LXzhr1
	tG1l0e6m2hVWq2Nl+SeA6ernvxU6AFZvwq5MuwdANmVxTJ392DB92bCdzkTmsa0c8FK9
X-Received: by 2002:a05:6a00:1820:b0:8b1:1b86:71d2 with SMTP id d2e1a72fcca58-8c87bfa766cmr43327675b3a.22.1796306221622;
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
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
Subject: [PATCH v11 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Thu,  3 Dec 2026 21:53:24 +0800
Message-Id: <20261203135328.32990-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index e39210ddd5026..939a0fef7246c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -279,6 +279,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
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
