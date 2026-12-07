Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611159;
	b=KbiN8k92FtIe+OBTUtJFxiPpplqqvspg0QBzZZzH5O6kcs7z0Aus/XblKK6K2hY2+cLN
	 h38ftHrBYTeaMgsgaYzCIuEk3ScAFzYC130IhqM/znFo0T5YDLWf2t5dhdqLVAuPpFhnT
	 ZOs9xzKl6U+CAYnyRc3UlGSwhnZZg18Y3wuIZrT2q7N8wGNO7+TahHk2d7sEhemVFXWBq
	 kDyVAgpA3LQujVZmcvwxRr+yAC0XBBURqfwJqY1+PEOolzGWc+RN/WyMq/8rSqr/TzstW
	 WK9eiOxfIY4tCSWhuLlQyyn9TLHwVSshJNOWSKM3BaWxD1bISKhgjHQKuSBKDWqqdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
	b=DlBScgDNypRicuh6DUSZFLCbJ/ynZmTjycn74bvXz3WjJefcgpvXXdZXR4zxtvD9kEzm
	 6c2fvUuRrBguJsU5zxSlpTvVx5MJm7fyYKtUNge/jVrqQyKnI6O9EGG1gceJvmb0TeS4S
	 2L3o5LfKo/JN20+m9FwnNIr03/M5KsDFLBWZplGrHw5q5xLpLIE6w//PB0gHYrWNYz3xn
	 PT7oFH00Fb7pbYIjKgAQgJGe6NfoAzY7+/QLKSfAncrs1tJbK3duITC5pGa+E8ZGMXYLw
	 Cp8Wqr6EcEC9VL+wPFSk/DwLADkuxx9qbQGaplQgEDOGQdPN0Mh4mVp5qi9gmoFUzwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ah6YsvxZ;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39F6606A324
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 02:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39F6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ah6YsvxZ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2761c69fbso108451c88.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 18:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611158; x=1797215958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=Ah6YsvxZ3gF0GNbV6/52qGz7qSJyFWc4WCJxxxzPOqSkOa0pc0y9hMg8omPrebsSEu
         2i565tOOTbuODGFtoXauyScnUCWECxgGbdeNIMAmoCsOy97GY8/e6vyDSOtY9Mxp6j+d
         pob4V6d4Koq0s9g2xcCmH3XaVoMYmrNJxDEKiEr+Qu5cBC9o5jT1SvRzDx0NPreNNBSA
         cNK2WZ6iGvXYLJ1URemuCIsOTWAS6vyYtjV/9cuPS4EtL96kutFTbVDVq5CSWxAuDA4T
         K642QYgJ/7G93nhrCjXpj1bHS2916Uyzr/AzH+oLQKDKPw3B5Bx3BRrKTF3GUtSQO6Rk
         K3KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611158; x=1797215958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=RzwRszrb6uJ3WrNp/af54bqIJ4FH7B0v4dnhlL+zA6A0JqrQPuT5jpu8YSm9EwNG6T
         L1gWGA4HQqWXe3fWh3tDsn1QgirjkzRhNAtOpi2oFKGItcioBxafAeQ7Ip7WDYPhQ79U
         66I5hcC/u4Fo5l7Bx0lRXoJ/c5JIbzDEI+s7VWns8t8nOd7qUIbMMeu5k+8aOtT5113x
         vUi02PWsQM82VlGvDraXfsztMVagI5NXtVNLqS7sLPzeO6WeV9rsqB3hlAEKzsqD5+KF
         yZ0uSzWB232lK/DQFT2zbJY/KfT/6YAOVJ87H9YQWcPseSU8SjES1U0tKuAft1otmEK0
         fVIg==
X-Forwarded-Encrypted: i=1; AL+hErGDZnaEbTTF12b5rUHz4ha4lhsW2iD3hjFjrpEkAjyFjYUDGnLu1SHnw/0UUa+sEAS8GP0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8q+SyK3ZxayAcF1P7LPJqHQfKlfntwdyHHX6e95iy+nM0CRtRL
	/Qj7TjCN7jgesM0zEBvjBcxAmq/qiBLutq+tcxfcHSNJ17wIgOSfX3kn+ClD1+mxph8=
X-Gm-Gg: AZFdTZdSK85/Dg00AepFfjSW+NAOyNFHMvqQoc2eVwwCbv+FpZjWl4CVWMZyP2ENNBO
	i04HBC4yH2YO5HV/2UCfANKy5MT+L9IkzS/l3y4TUcbfUeXmLboeTzqbAXw057YO88JH5IaUjhS
	WBYPQxy2RL4aBFPBXruAC3w343pEZIDren5VtYedEjuKz3Lbo6aCtBJhoVI87O/6PgryXqTy85d
	j2YXMbcIIPC2+upjo2Qwe6xZC84fx9VEcgaiI64j3X9aTQ63vH5ZaBAiSm98HNtxwCJuTyfMywR
	uYmcnUKwotr+2eEJUZahfB2HJncIxDQRMh/sDX26A/vzBxv6JQV6s+iEBWymp1QsuVEeMPm+akc
	IlaoyiWoMPQHdgpT3d7C5kUgwD/JuM3FwY2PeU0JoI90D0j2rqTn6xudmfIYZvPC7q00Z5QHlec
	B/lXLCrexp/LPZwJeSLhrgyim9IF4m7Wy730uADEXggjCOytDVgQWCsOlXBh8S71dubUJUsTxSZ
	ksu1f6aCFzM4sXU2SZxCRRJD7hQsapzbNHFv5zeDxavxFczVKodyXh/1EJBN97cB7/XEm7ohzBG
	BYE5r3Km3TMDc60r9epTjb89wVxpbUyKdddEW0woFVENnMMKC50ZlZ3gZL503YYfpKYM
X-Received: by 2002:a05:7023:a4d:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b5d70f8d2cmr8782114c88.27.1796611157603;
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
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
Subject: [PATCH v13 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Mon,  7 Dec 2026 10:35:49 +0800
Message-Id: <20261207023553.4591-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b31bcedbf55dd..cda5c143a7cdc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -286,6 +286,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

