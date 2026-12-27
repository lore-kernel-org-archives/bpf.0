Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403471;
	b=em9mg8GmJkN4d+ofWt4gZQ0JlsmeL8BtXwyEY+Q2f5eXCaUx2JNWRdNR99EDyEtupbuv
	 a6qxRAH45auGm7TD6CmlKuCKOOlJ9jRSsFvLuR7Qs2CcHMFmSW6ekxpOFRpJEb7kTk6RF
	 xpG6HRlulKls/v6YKTOMT2LRALPNcxKpVxxpfBCvIiyLEJW2ujmmYepgmgimvizV24pEM
	 ohN6h60peV2r0oiFSK2VT8Tecpf6eD/oRzgzln/g5koN7sxI8KwxxoEDktQxyT36pVaDW
	 qUonYMzIRf/cEGtc7/j+crQ3pLPPIMr50KXZzYetN6y8L0H9ATnuk96HHyrpSzN06Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JrBrOrm19QrTr1nOcYguH2dch8AC5DsjX2xKI4zHbYw=;
	b=j238fD3mhTMrJTMHvHNnW5BsKd0bNDJQRjvjiyvkpdiBGNbvBAQPFB1IPIVaN4oEB8VY
	 HrSTnFZxOgSSOa8bvem83jZ2/6+oby9zs2s8oKFC1KGSAmj+WwmOFH/lNfu/QieLmQEfY
	 CwxY9JRnJ2Y2wXOiYPgzC2pELkT8Cf7JPxCp7u3mwlgM32lnz+D5lGtH0WJmWwy4upD2v
	 /gZnOxMvSdp2jW7RRJDwrdwoyI2sXmMH5H6BUBa7N4l0Yt7AsuremuimXUD3+lj0Zq5af
	 xV+gox3Vq+F7pRB1DzNp+JQWqJHUsARVnpxbKaBOVxZEvDSq0uW/EYRshAuAWh4Ei6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChM5sM3v;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B905606A31F
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 20:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B905606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChM5sM3v
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16819c856so407180f8f.1
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 12:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798403469; x=1799008269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JrBrOrm19QrTr1nOcYguH2dch8AC5DsjX2xKI4zHbYw=;
        b=ChM5sM3vZYTqvGIfBjkOFPM6nCIHcex+w5pgl7hZPH+sBsys34099bXQ368zsLqKPn
         DdmgZHIfEJseugpOnKZFLLtjz7YoGIphMSx5JBlixDm3VjdK46BeBghruvnn2X4pl4V+
         MqUe8dE9UE/IpQS5hRsRVf/yZWxz0P79eKAjfIiVYP1/kJh9rADmPG4hmCbAhCzzSeNJ
         R1yAG8/3ax6WmesvylwYdCmLX1FX81YgVICRZc+ruHMcGnfwIzbuX51Uh53zMccFKgTM
         QO4Zi5QDvAJ3NiU2dMXMHOoOT/TVfn0cNAJldN4olxdItSfu1yJc1P4KcLseI+7h7a5M
         exWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798403469; x=1799008269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrBrOrm19QrTr1nOcYguH2dch8AC5DsjX2xKI4zHbYw=;
        b=pfl1yRDmz0Mthn4YK+KEghtYCIiPDLrFuW+bvDFdvhDl9BIUqzCWV4xnA2iKyKSQAW
         s5ucj/z71XM1oMzjPPiXImCQkGYMmK+Rna6Wyes4JnTvd8j3SMbC4ClZxZ9F/Fs9rCn2
         xTShI1gEmkifzr/F5jk0giNo0gw17BoOMybMVD7SLXhCR2N1wNiZXv4L0ndHUykwgtlJ
         LoQPQA3Okbi8wjBreN8ZdREGikdPiT7KbXJ5IWgsnaQ4NTtaLb6oT/DoQ9Y9Aa44jVri
         uioWsLQ+UcQI1p2UV1RUAwcZtzMApYzmfvrVhHOOGFHShaZysOnEMWjQS5g0qQjPyDlI
         y+Lg==
X-Forwarded-Encrypted: i=1; AL+hErFdj883fDd+77YUW4NsRPdsG3NhY/uxqGM/NRmiQnur5/k8JGaEjsm3RfHhJC0a6br5uZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfGpa1JODgin/aGDiLMyTrvvL6g+ny5tL8WAMiyrKXiZD805KO
	5kTFn2ge8mgcQNqEvZ7eyf88CiAL2hymsz2nfew17BovROQiXJxTnqVe
X-Gm-Gg: AZFdTZcVYUJY7516SeblKSPYs1PHM63d+Oo7x84Axi5WyRS1ImhSSdzrlkliDBSSH1+
	p2DWwcSBEDDcxKMZCf4zMMEL31LRDcP8hsnTQwH4wQE8s+hT9/JsfvF2bMk5OZP8mHURnIcetn8
	E1LbgRCEe05TmSSDmIqnh2SHCx8B0DekTEUhydMHQ4E2Rj3XA5NkTYYSSNF5Ff/7c7ckrUx3XGK
	jmo/pGYRUpDphADTguxOqK5/teoMXI/lvKlWc0d1NcHi/ReU6oUwZKqzKGOCmZxm7ZF56vj4BPy
	k+kTxSsvW8y1sZn/IyXVTLxYqpWcJQrUZHPV63lJeaqKRQ9IQ7d8AYj6fqbh6ZQc42MyPFItO8U
	jmrQF7NXDz5usCB7+xr6FFxNXa0HvZ6BbFoN4st0RMS7qNuZw7WM2Y7bj3maJq41gRHH92itsSM
	wVs0xuG/rqnZuAA+OjUpGMu8TcnxUz9hKKqnVr3xJoRR0TeEb/+Gs1g2SQ8kdXRY8F7c7NFfahY
	Bc+V5vuG4n+LBYhZ4lt+6ggCCVadIlAC7aSHOoBdGJ28N66y2b9odXBSxuqoenjw8ZocCe4We8e
	ficgpu/hAdvZkq6G3eo2AwaapdXimP2wDZBxpd3gKobW3xFb7pwuRSadpu27e5FMojLceDkaQ8l
	sJQCXLQ==
X-Received: by 2002:a05:6000:40e1:b0:4ef:dfb5:d65b with SMTP id ffacd0b85a97d-4effe8b93cemr28791463f8f.4.1798403469293;
        Sun, 27 Dec 2026 12:31:09 -0800 (PST)
Received: from uwuputer.fritz.box ([2001:a61:25a8:4e01:89df:a57d:564f:f507])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm35081358f8f.41.2026.12.27.12.31.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:31:08 -0800 (PST)
From: Artem Siryk <artemsiryk9@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	rppt@kernel.org,
	bjorn@kernel.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org,
	Artem Siryk <artemsiryk9@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] riscv: mm: Pre-allocate the bpf/modules PGD entries with CONFIG_EXECMEM
Date: Sun, 27 Dec 2026 21:30:39 +0100
Message-ID: <20261227203039.15575-1-artemsiryk9@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The BPF JIT allocates its memory between BPF_JIT_REGION_START and
MODULES_END. pgtable_cache_init() pre-allocates the PGD entries of this
area only if CONFIG_MODULES is set. That was enough while CONFIG_BPF_JIT
depended on CONFIG_MODULES, but it no longer does.

With CONFIG_BPF_JIT=y, CONFIG_MODULES=n and Sv39, the entry can be
missing. It is then created in init_mm alone, and the process that loads
the first program faults on the new memory:

  Unable to handle kernel paging request at virtual address ffffffff78000000
  [ffffffff78000000] pgd=0000000000000000, p4d=0000000000000000, pud=0000000000000000
  epc : __memset+0x60/0xfe
  [<ffffffff803152d0>] __memset+0x60/0xfe
  [<ffffffff80067fd4>] bpf_prog_pack_alloc+0x256/0x2ba
  [<ffffffff80069456>] bpf_jit_binary_pack_alloc+0x68/0x108
  [<ffffffff8000e84a>] bpf_int_jit_compile+0x2fe/0x3d6
  Kernel panic - not syncing: Fatal exception

Check CONFIG_EXECMEM instead, which both modules and the BPF JIT select.

Found while fuzzing the BPF JIT in QEMU. The analysis, the change and this
message were drafted with an AI assistant (Claude); I reviewed them and
tested the change in QEMU. Maintainers can get a reproducer from me.

Fixes: 2c9e5d4a0082 ("bpf: remove CONFIG_BPF_JIT dependency on CONFIG_MODULES of")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Siryk <artemsiryk9@gmail.com>
---
 arch/riscv/mm/init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 3d4b5ebd89aa..3cb354143d9d 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -1452,7 +1452,7 @@ static void __init preallocate_pgd_pages_range(unsigned long start, unsigned lon
 void __init pgtable_cache_init(void)
 {
 	preallocate_pgd_pages_range(VMALLOC_START, VMALLOC_END, "vmalloc");
-	if (IS_ENABLED(CONFIG_MODULES))
+	if (IS_ENABLED(CONFIG_EXECMEM))
 		preallocate_pgd_pages_range(MODULES_VADDR, MODULES_END, "bpf/modules");
 	if (IS_ENABLED(CONFIG_MEMORY_HOTPLUG)) {
 		preallocate_pgd_pages_range(VMEMMAP_START, VMEMMAP_END, "vmemmap");
-- 
2.56.0

