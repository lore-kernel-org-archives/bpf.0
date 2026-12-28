Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446302;
	b=izRD+gFdLZgf4zzV14XaWEz0v7lGBwXo89liHUvF1UDZhmFliWGUFUc+Jnh7fcb2Q9Ux
	 5H/1CQLXQCXQF+prJdxzCzamuy7dVdwBHZ4Ec3+zScWKgQ3CSRSrguThzRIlR8EmtGD3o
	 PuYnxaX+INcwRHSRYi/JOsH9psa3Cwrf/XyIf9+Tgmij2r1k66UOsm43xMKllfV/wPBdk
	 ltaf57u67eSfXXLwclExCbjWE2vqMnzM5NlbTLp9L6B6SH44EYVvzrKni+I1wDjgHqC4Y
	 FAtlv+9LmkWOk5fK6Pr1umdndoYJSj79Qj7Vu9HjqkX/aDBAv3d318olgonIidWXUxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
	b=hDS3kh9l/ycm98V6DpaJrO+oET3qDLL3V6nq0iCORSljLNJZWCW9TWTLjvzEZu+VFKPh
	 +Y/CzJCyUCc/02MIFLhUIIYaUsl878QV4r06KspDstkgVJgdzz+0mkl42O2S39B30NNtS
	 KhPVPkZtw/Lapo7zvV6B5aYtdXFEkaZ1NhvVtCB9rS/ndP8IILptbJuQYIyyDkqfwdLv4
	 cDRrJaFrug4RCpiawf1NfILH9K7qp1f7JabE+PMQI4YHvLgIF5M3zQFFv3UrIJVHx0quE
	 mDQolq8VDTC2Bxb7k+v7rTAQYgAEFFrPbsaJupUOug/vL0kTzGF6Ap0ufS7CelRPuQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoc70qaC;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD928606A683
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD928606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoc70qaC
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16f23042fso92567f8f.0
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 00:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446300; x=1799051100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=zoc70qaCikLH115f5jxPT5i3kT6lOUpQpha6bqqvmqgLcQD079dRdw4k5AJ+Rv8EoT
         3Gbhi0if3RewaF3+v9YQ0lud7zNxn6cZSezaNsP+k4pRUFHlJG8Zl3sUIGHKeDoYPXsB
         3gCX5XxSNVOBTy27itbpN/yHl7gOP9ZpdfV/YkU6iEFpU4JYYUBF0rjmJnuxu1WpyxeV
         NmOoUxtC+TEi07OIBv0JIaih8WdkhJQfADdpmwd5SO0/8zqYZd73j+Izuk2mjqFbJVLK
         lcJ6p+RUae+tJaVAcU5wZWPwCzw5QpSUbDWiNSkAE+d/RYPMgEQ9wgnkl0wnN/cpNF95
         rJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446300; x=1799051100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=v/J0mTM3Bu3UYk18xUA7X7skAIsYihZg8qTV72oYbxi4IV2rwrl1H7q/Qq8gr9CG91
         wPSmVgG3PtPHE3U0pcu/1e2EPlOifODXmS3TTk/tSO1AJ8MB8zX/fTRC83/hVkBoPTvg
         i89O+9OmDcmi3nvbJqabHM7Ae1+F0Dwl9QJFe6Kvt7n8plgyU08o1jRuGy93B/8O7fwN
         3ALMo0W6wKog/NaVpRPN87O/yTGqaxgAUcUD2hOqRiBXSZhH1Pud9JySHc5MA5+Vxr9r
         HLIZuRe2y/RAtvCEK6WMh4c6JomMoj400mOZd9cbH9D5KnX3VVdrJlwK6wsWHsJ93EaE
         7j+Q==
X-Forwarded-Encrypted: i=1; AL+hErHw+Qa8JPAhhOs8AX8y8ABxIKdXO3abGA7QbHViOAuUXSypqmr547uOa0Dg7nnt+/vKh64=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfaKhT62l/XGDeR1RRhFZ/5LAYFP5TNps4xTOx8HcfFFW8P5yf
	qMR9Y4KA27SH9SSN1eVdtbaMCm70HP3NC/bGIv6kprukBSknNqsXy3HV
X-Gm-Gg: AZFdTZcAnpcrovoBrxILCXUlIpajcAL6GOFhdlWtz3qhiS/eOoXgJQXsw+sM7qboWtn
	k/DDk0ulbipt0FwwXtYVMmvRPIzFkrRIMvWYluvWGnWUV7DS8DyV8Yc1Aq8DrPlxobfP1646wIM
	72mEhc7Z3fADcTHZMPsgOMu6m+RFFrFC1KVf8Nu2qA7ifANR6N8UGRNt/RMttjm+/O007K2gl9O
	L6pYZwc5sLvDffAw1PoJzhWi2L4c9eruofQP74bumr9vPS66uQITyhEgyVOk2qhM4CqdTg3hRFz
	67GnM4ni7n+kwJ7RADQEzXd9SehvxzmQgX9UWmWQqdzxBGBjMjaK6jTGVOJ7YTWiyhA7ekIUPZ9
	EZFamifXwCcZmQTqHFFy7fOmfFPwwOyoRAd1boLammeHH0Z4FEJRwNWp64WRxW1m567/BrcdHXP
	MsSxHB6P++4PdhHZIkCPM5mfOKrh34U16/ZdbxqZpZqVKZlVQzT0qDCHEeQ+RYeIGeyesTsK59z
	O6rVVCkRJ8TWtT6Gea3l92u7sjGJ+IYqJBmWFk009HfUEm6lq1/GI7tghSco/o2iwkU3KzIOjVl
	KOZAVBIhazJBJEXyreFU//VNRbT8/j4Vmss4hBS/mDRm+VIPOazkcKnKpZ4PT6hIlcuBOy1nX/v
	sb8+ruawm6AsyC+RJRqs+CmB5lqVcZtjxmtOgrmJLuyxV3xpidx5Hlkus+qSfmXAqkWunn9xKQW
	fKo0GctjNiOipEaxYTV4LOKTx8L1/jiTbGbsRYiE5sQm1cwmF+Ojr7MY1wOcv93uAQAaQjDhZrm
	A==
X-Received: by 2002:a05:6000:4387:b0:4f1:6ddc:e1dd with SMTP id ffacd0b85a97d-4f16ddce514mr1362119f8f.11.1798446299885;
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm35518575f8f.52.2026.12.28.00.24.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Paul Burton <paulburton@kernel.org>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix the type of the result in atomic64_fetch_*()
Date: Mon, 28 Dec 2026 09:24:58 +0100
Message-ID: <20261228082458.97820-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ATOMIC_FETCH_OP() creates the 64-bit functions too, but it always keeps
the old value in an int. Clang sign extends it with a sll instruction,
so the upper 32 bits are lost. GCC 14 returns the whole register, but it
assumes that the value fits into an int and optimizes the callers based
on that.

A 64-bit kernel built with either of them hits a BUG during boot when
CONFIG_ATOMIC64_SELFTEST is enabled. With Clang, the BPF interpreter
also returns wrong values for 64-bit atomics with BPF_FETCH, and
test_bpf fails.

Use the type from the parameter of the macro, as the other macros do.

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/include/asm/atomic.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/include/asm/atomic.h b/arch/mips/include/asm/atomic.h
index ba188e77768b..9b246de2e2df 100644
--- a/arch/mips/include/asm/atomic.h
+++ b/arch/mips/include/asm/atomic.h
@@ -106,7 +106,7 @@ arch_##pfx##_##op##_return_relaxed(type i, pfx##_t * v)			\
 static __inline__ type							\
 arch_##pfx##_fetch_##op##_relaxed(type i, pfx##_t * v)			\
 {									\
-	int temp, result;						\
+	type temp, result;						\
 									\
 	if (!kernel_uses_llsc) {					\
 		unsigned long flags;					\
-- 
2.54.0 (Apple Git-157)

