Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583846;
	b=By1bifnRBkE1rnPyilUMjByhEsjEanxo1YCi/EHrX/rn5ZKaV4rC+zwD62NzO4+FB+bI
	 WNa5t8Jlx2rgdYu63k6EDztKGqtWOz0Yzu+wToS0irbnz4kRo4eCjfkNLRa/nnIbwEsSM
	 OZt2Wb75cif9hHMoO6MuetrKuV+99atFGdtufhWQ9WRL5JjLgxpWtgHeSuzc9B0tpvrd8
	 /cTXyUhUyZP7EC8iGVMg3yj0TRqvOze1VMCR3ow17Tc14QSMF2NwRCLkzS2DAf4KlR94q
	 nKPFkgYlLu75llxb1VpVd6UDYLPV22bFzMqs3nTAFKbbVWG4a9GvhCPQl3Yyeh2u3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=35d6IGPVqI80iZVfhN6KD0Iwg6iTBYFUD5IEN2IruWA=;
	b=K9ySVxxiJyPsQHiIDeWCqRkaeHKff8d8r4NhqgWa3+UbojLW8GTcZMxRXHm/4zxv3iVQ
	 6apjj65+gPg4BkAdBnJKjjqs1H/QHOqnIwoKciNhOAYMq6TUQ/xL4BpF1L2HofXK83HrZ
	 UMKjJunwg6QDn7t6Bw7zntu7b0KRPLOzkrdy43DznNHUUHDAK10xGYpZT/um0lUFu2QVZ
	 ZKdEGyA8tXsowUAyOslSSSNzDWKv1vbAIb9yd9GYN7dAwiMfjQHnEgCHNxQzj58DpSaZV
	 rVeJ5PcDqxeGibOEbnKDjWRWrUOFnEjnakL5x5CTfR8SygAoLrwjEBl0erBTK2YUk8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDTGKPJs;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D73606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D73606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDTGKPJs
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c567aacc198so963163266b.3
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583844; x=1799188644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35d6IGPVqI80iZVfhN6KD0Iwg6iTBYFUD5IEN2IruWA=;
        b=jDTGKPJsZtn5TJ5DICtyWkFsK1iNBlUYdIKbj6HouLurRKekhx/IH5Uv0X5WiTuX2D
         7FHNra1lwTEfDxqMbVTkKj+MJ6B/IBqqFrrar2df3cSScJS4UT+hdhiFCgpsi5Svokb+
         p3b1uFcKYGiO9Eh8BBtIBiBo44pG6MVYKHWNKrG+rhN2AfdWBOT4aLSB2EuSVtPKdjUk
         aDFe5FrVdkLLYRXW4omX3FIlTda3zCTY5lgZ/xqVqcKdRI38LxMzxkKvl+5iZOOUtECv
         wc5EsM1yWIhSdnZ4wveVA1RdobvJ7C0KQPwxZUmVunJ3gMk34mYGa3qx4/C/2qqRvLs7
         kaiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583845; x=1799188645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=35d6IGPVqI80iZVfhN6KD0Iwg6iTBYFUD5IEN2IruWA=;
        b=bBCZfKJf2Xl4rfjMPpNaRlD0vCBlg0BekVVwnR/VDlsCggWKXv5hoxXAN30MQh+lQs
         11mSXp56d++O/O2Nt5vsXYU6V/Erl7n9+qlUuw9vKTjh23bQ7w0leyXyFvE8j0c5bUp1
         L+SZHjeSawDYoyoDh5DbmOSYq+QTAQGzvfn2oTOE4tY/KZrXYAZri73MWbpo1lCIJo6p
         H5fqBPtO8WGTp5clWGvdBvDKvnGH4Scj7hcenyZleEdj2/lLdFDLXq5Z0WCQV7ZQRA0f
         caFAnte56lWslCbKVoPZYv5+nbIplJiy+ufXkJSaCq2tapL/cjaRxFvRDn9lymq+zkxw
         KMQQ==
X-Forwarded-Encrypted: i=1; AL+hErE0KptndmhkxRv0AvlV12zjStWl74Vuu6tXSh6LgiYIwvpuFrc209sDGtMW+GMi20h+ioY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdeBKAz9EZtbJ3yHEF9jm7IM9mI2uY3vz2oWcgbVxJOrwJrHF3
	CxcdKi7Y9vebUscasDvFMkwjqWkw2JoQa5niXPipBnbK+0jsHScpZI8Y
X-Gm-Gg: AZFdTZfxZ/DqGcCVsFyKlWIVK588fuJwJ1tSao+lw6fVTloSmuzGfwWpvkv6Y/asVNS
	UcWKSkznVK4CM6VWXFqngisl1iyJZoXbHsJUruoq3KeEd0nhQxclLzVCB4Zy/67Q97yvbZNC0QA
	cjz/lBKIinAiNJXVflwH9rqrsz5MHpxQwWc57A0r13xucCxLfnuUzmmxqxd7h6M8zEZ2d6M2sVB
	ZRUSmK35dEwa8O3kMJemBwz9+z1vwWNfwBZ2S9vVSihuvP7zZKlXvbBCfQsjKGlpxfnB5+yLuws
	z3RMimx1KFCc8nigvVCkPoC6pL5la4OqTkYqbqB3sr4YlxvM28Cy5+ew7EWzu3en+0XcWJw68jm
	GTDw/0rwMilLMJuB1UKPr2MRPSSQhrumLg8Wk7FcBe+vhX6tCT5cTms8+0IAVEg827VXLMq5l1n
	3o8+z5xkZyEJQG7tuEqidjeqXvn7dQBpaNj+tIU8dofs9rcBEOVBjCvnpZNy6gOx2saUSJluB+t
	jsnZu7j+2zCRPtw1eqokV9vIfCw81OCFYOjZUdkJs15hrj5CHeMm5jfHjRHbqtrfhHNjm88JDyP
	LuAcC6ewRYfStHmVSUeE7U1Og6ozZz4moYLjHrUMWS+iJLYtcHaylGwuT6sw132CNI6H5738LXJ
	SazXubgmTi5397psKp76Cr9h3aAovU/Egk0o31V5xPTSzQq/E4iCpa7QFtJg1XKs6BZFHnRduZJ
	oLywJxFxpK7yWAI39HrNpAtW1sa70iZ32XauW4FPlV
X-Received: by 2002:a17:907:5190:b0:c55:8918:ef26 with SMTP id a640c23a62f3a-c59ea80ebf8mr1342155566b.36.1798583844474;
        Tue, 29 Dec 2026 14:37:24 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm919004166b.74.2026.12.29.14.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:37:24 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	johan.almbladh@anyfinetworks.com,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 2/2] bpf, mips: Use only the low 32 bits of the tail call index
Date: Wed, 30 Dec 2026 01:37:14 +0300
Message-Id: <20261229223714.1655609-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229223714.1655609-1-utkuerol71@gmail.com>
References: <20261229223714.1655609-1-utkuerol71@gmail.com>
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

The index of a tail call is a u32: the interpreter and most other JITs
ignore the high word of R3. The mips64 JIT compares the whole register with
max_entries, so a tail call with a valid index and a non-zero high word
falls through instead of reaching the target. An out-of-bounds access is
not possible.

Zero extend the index first. R3 is clobbered by the call anyway.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-mips64el
(malta) with BPF_JIT_ALWAYS_ON=n: with index 1 and a high word of 1 or
0xffffffff, the JIT did not reach the target before, and does after.

Fixes: fbc802de6b10 ("mips, bpf: Add new eBPF JIT for 64-bit MIPS")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/mips/net/bpf_jit_comp64.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index b729e5cd438f..48181f9814ec 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -570,6 +570,7 @@ static int emit_tail_call(struct jit_context *ctx)
 	off = offsetof(struct bpf_array, map.max_entries);
 	if (off > 0x7fff)
 		return -1;
+	emit_zext(ctx, ind);                      /* The index is a u32      */
 	emit(ctx, lwu, tmp, off, ary);            /* tmp = ary->map.max_entrs*/
 	emit(ctx, sltu, tmp, ind, tmp);           /* tmp = ind < t1          */
 	emit(ctx, beqz, tmp, get_offset(ctx, 1)); /* PC += off(1) if tmp == 0*/
-- 
2.34.1

