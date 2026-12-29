Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584219;
	b=gsVJzQGt3uwX5ZnoUIy6Xrfz17q5RcZwcEcfZ0KRc4PKEy0t+kzTUBOPj/s/fCLrP77i
	 WkaVdiRHy7fyr1fmkkv5ArwGXfg1CML9TSi3nvStTjagP/ia2VEzx/1T5pe/LUBuafXUs
	 ZJNtCk2U35gMOSbhGWIZ4CFexb5LMc+v/lihx8DfvHob93uQ1Kss1WrLwzEjRJwSQQsrW
	 dKqLbEQorcRUs71EsEaWZAmPN1uv0xC8o42FOCGA2o07OEwcliynoEcXtZGrGFY0w66ld
	 BLYICTEZYWh5VjsvEyUfxrfRq6A6T4ZuFAnqLfT+Bm7bOsU9kfd7+hTAYRPNh2qXrng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CybHvfCMPK3bDZ28ERAzxArnM1pzWKNlCjJXb7sf/3k=;
	b=OCrVzdTy0FJ0dxpm8FphP6mXS8EzCg3u7Sm7CZ41HVCjz39kIBiVz9qwYYPPwRsxDfr6
	 xJJzuGxHFTAFmJqWwHVbXKlmytCiHRbeGXkUdHWoSPUiBkHKMddP7Aml3ljGIi4EhI8pR
	 f8yHkDknR3FtJ6pAhxTDWS2E8GRPKxLETSkyoCKjpeBVVrtqHGDqcy4X3qhHocO7wsJnQ
	 upD6ofViE++YqZkFdL5GYFxWJ+JKReZnYdZ1QzianmCu0J8QIYYEp8He3AlwgQUEYqd+a
	 ugQMYqKt77b3P3yjwkfkTzozwxoVHwX/a0M+4z5E7DIWfSMRYXD053TRODcK2WMKfAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2Cnx8TO;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029D0606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2Cnx8TO
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5a84b9acfaso86182766b.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584217; x=1799189017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CybHvfCMPK3bDZ28ERAzxArnM1pzWKNlCjJXb7sf/3k=;
        b=x2Cnx8TOusy4iW67ln+2eoGKIA9fxq3jkkre2sRb0oLosRt0Oi/JwPcURWGGWwt85L
         cUOxo9dSxKRDbYe1CiGi0iu5oe0vQ1FBIRyzVizRgThcxC04mZuBsKmze19XMf/3ywDZ
         qnfiSDytTTPediuFnLascLPu4HzzROhdhtUi4E7jpjx1oU1PnDvNfMLtCAKqVRZrrBdS
         2b0sGKoAwFk6vXcae65wWSplKx/AGh5+eSQKQs+XI0iFYQVmmABMcuATktRhir9X5/a9
         /vt56ufmtPmIQF9qN83LiibBlaNHMRTxT+0apt5uuG1OLh4r6+CgsgW3S0MA8BpNkRgx
         fs6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584217; x=1799189017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CybHvfCMPK3bDZ28ERAzxArnM1pzWKNlCjJXb7sf/3k=;
        b=QFiIlyFuwVJ6P3o5ss3xWU0bY6T7REMgR+Qw/+LkH4pSmlIUsI09PXawmCiIPeE1Cb
         FTcIlZqoKiBYD4Kmr4iWvQ2/kxMu73317UwfNVD9p6YicqwOMxzjp7MoEaYJbwKZ44xD
         FaGDfZfUmzcLM/60ZkvGwJzO8JvmmSWAzYgkpnXSdbqf0fmdsfdtJk7XnOSoJUb6X/WP
         CCumNHfVc77E9iS0SxNU07JSG/g1+ToxtKtoevl2aD2KtlJjQRxJTWclPQEVKOdevCVv
         4Msn1Z/nmjcHCUVakZMgzxZrcbQ1fanuNt3y0GWchJ6qUmA4kdeAxKoAcCkXQki4Lt4s
         nJPQ==
X-Forwarded-Encrypted: i=1; AL+hErHOgnEBc0/LtPwHmQ2UWKa3KIGvzcDsvvKTtqa/U8I1JhfKWsfP/+pe7LC+14gqmVkJOgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfwuuJwtGV8boU6x50ZUqVgFe7Y6PqEgVHzumdK1DcOjjf+lhi
	t7TrMl91Qkrjh1KMvwo9/AZPLEeF23lhGzvLKfF61ER3i4QMs1qR15/H
X-Gm-Gg: AZFdTZdamm1BLsB7EE3Is2GFAXWvVwgdvkXgwLSp369JxLeNCH9pm2BQ1GA61F1R7V5
	4/meGKeEYWILa/SIwCUvf5tj8faGdMRYxc/bnoMzQmpAt5oE7bUSS8orgeYwmZpSEmV0fv25iZD
	AdlGnn9J7+aiEpsVL/RD6ZZJl1mXQNhxL90F03ZxTeTnQMUdj+yYSD9R0YebiTlcMGvxja+sYq1
	nGuChxDz016zopKNnFd+vwezayY38FguWSnuR5/ICKJsddwD1kxKOmZNXrhqEZYJ0UcwBbSr2Qd
	ptli6kdbdhtwZCvuEU+RhVWnPxuHibIHPlrszSzUj7lbmZNkD3usyhUYcCNq11U0LDKSdHCDpPX
	qnSROrf4pJ0uyg/LF4mTvhqXQb2tUy9wIFKbX8Ic6aC42UV1mCALcP+9fmsx1Efqcqyk5pfm1g9
	6teP9ahYbn0px0470e5fM08nY/4kmZD7YKdpsGZbg/VNXKsGEhQoTTen5nGQgWu17Uh2SB485XH
	spQ+dC1nuPQJ2xDzbYwYHkzpQxtO8A7UoriNGMtSTVdv+uCKNdyC+YczE/Y6eoqEjCG+E8w75yT
	y8886Z68aW+bYs2rH0QIpiQUYMcW1S7pGoPUtOV4k6MIoi2u12eR5O/lyRDN93pJqsC+RftobCx
	Sdo271khfoz6QRZLtCZxkDLM6LMTzOazVC7hz3mtbuUu6wr89YABj4DSfcuIvTROS2sLseEUYev
	e+BOtgrE+dMx8wOMz/z/kphWN0L8oJrjmTZXWt/0Vj
X-Received: by 2002:a17:907:7904:b0:c52:590f:5919 with SMTP id a640c23a62f3a-c59ea803c29mr1518967366b.13.1798584217237;
        Tue, 29 Dec 2026 14:43:37 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:36 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 3/3] bpf, powerpc: Always sign extend BPF_MEMSX loads on PPC32
Date: Wed, 30 Dec 2026 01:43:23 +0300
Message-Id: <20261229224323.1656722-4-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229224323.1656722-1-utkuerol71@gmail.com>
References: <20261229224323.1656722-1-utkuerol71@gmail.com>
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

The JIT writes the high word of the destination of a sign-extending load
only if the verifier does not insert zero extensions. But BPF_MEMSX
defines a 64-bit register, so the verifier never inserts anything for it,
and the high word keeps its old value.

Always write the high word.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-ppc
(mac99) with BPF_JIT_ALWAYS_ON=n, over three boots each: 240 test cases
gave a different result than the interpreter before, and none after.
BPF_PROBE_MEMSX was not tested.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 3acef5dac17c..856727bf97d1 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1099,8 +1099,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_LWZ(dst_reg, src_reg, off));
 					break;
 				}
-				if (!fp->aux->verifier_zext)
-					EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
+				/* A 64-bit result: the verifier does not extend it */
+				EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
 
 			} else {
 				switch (size) {
-- 
2.34.1

