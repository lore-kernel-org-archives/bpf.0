Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588995;
	b=HU4Y/CGFKxcnpG0kXBJAohF69RNwPx+xIGaek+PEQwO3RN9EsKv5MQhKs3wcmTRelNE8
	 cNfMkTftR2lR7MBiRFywyo+H2AbKElmGVb/T2SRoOU9wbzsA46thdOgwgrKAHLQJRfxAw
	 +sPlqH+b/kuaLrcXvxL3Kcwuqd6PPkEpidca+l8N6An3HlQj+uSFM6MciTEb6XUX3SbWF
	 n85/yW88PNBtozuy8sO/yTvdx6OdCRA1+bgppOA9VHZuRP19qFWbk8zk4gSzDD2amDD5Y
	 LFqp/X1Hrp7TVHwzO1VIXNGmeIQwtmYUlodJWK40uUkFl50y0+k1glD0yXKXRI6bYFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pA7zIpBHipM9kmCM7IJWU0mWEVfJvVAJN66/VB1puEM=;
	b=24uEdA6FxrJhPK7KboMbRjPC4A9qC4cDeXMAFliOFMGvs2pcbRtmBsYGAM4AtH7R0Slc
	 X/8iOCxFmBlcDVN46yELtd2a7NiueAMymOnaEUMXuqIhX5WFs6Demwrlq4Z9Zxx6uNsyu
	 PFmW1HlR88uUQgeuVOIzmMRTsfKfxRR5r98cozLInk6jSdcpdAtnGN/9HZVzIdsqdYaPr
	 DGavW/od4I/zusIjUUeDw46L0o+CKKF+EZMRLfe3djjD98khsd7juDtQ0PYi8gKyTjN9p
	 ubQJfCRhjczWFMCZ6qvORG6pRuu4zO7L0imNIZYDm0c2dEXj8ua9Z0biBNBakDJmeNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od+ZXKUi;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582D9606A335
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 00:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582D9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od+ZXKUi
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c598e3634b5so1152217366b.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 16:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798588993; x=1799193793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pA7zIpBHipM9kmCM7IJWU0mWEVfJvVAJN66/VB1puEM=;
        b=od+ZXKUi6l0OtTGcc47IX2PC/7VYv+Dc9PQ3ievKjMkT5YzBrCBado06p+uR9XT1gd
         1OAemkTPpDEOMJHVIKfpe2jgkgZFt1p/1S3mf4jHVT4lZqNJfquThdbSHQljXPbosYeJ
         VtYi0Ykex3orGqGMkPXdG43X9b6kcrQjI0NR8CPWlyDTI8SovEJMQEPp/K9O9KdeVAGL
         +8jJaou1F/7p3RvRDrhsXnolwTSy+Bf7y0XdhfIth/T9EreMckyCYrie9kU0uUnyUxmO
         zKq+BEev4W0z9smLSA8KO6ojEuS5qQ31k7lfj/ACtL6DRo/Ir/S+jBLeaTYf9wPbcuyB
         KRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798588993; x=1799193793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA7zIpBHipM9kmCM7IJWU0mWEVfJvVAJN66/VB1puEM=;
        b=Opn0atHtkGvaNpkgTxAW7lAoPklQskpJ5NW3ozdd83pOZOqPmrcQdu6fdrlOlycmoD
         My047mV02i+nIjUXQfSVMTZP+oFtzGrW/xbgbV9imQdWkzGRY8q6zczOOX/un5MWjpjJ
         VzUYZm+wTcnaS9QVHugqN+ms9wIUfZdKuIfkJBAx7nxDP8KRkw5YZf5nhO7+ahMDm3GS
         wRGBPLtu1xCTopqyqqDVc5zDUOz6NMHemdzVzIgtm9T+p6vG6ZuQgg9VqFpz/6YSvUUI
         lmhMQoamnxRqC+4YPIOIEEf8pOIy3ObmAHuLwKYVZuILlLwh0h81BqHWwfElJZlLAmWR
         hGGg==
X-Forwarded-Encrypted: i=1; AL+hErEIsM0BEWWvWV7+YFqwNsdjmrelh3GHR61pDV0DjwYY072v8yYDrt3xwwfT+UY0/URTe2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpadbtwaVRQUrTNwOydDvbT5QiE1MQqLSN7ximTOU1n552wlcB
	FEKlJkvFGt3ymeDW8T+zLeAdfCTzJ6uyaC06jydluUTWpmWhTzLJp3Zp
X-Gm-Gg: AZFdTZcIdDrBm7posdSCoHkjoPzBhLuyKA325t87y9NAoAEGcKmtZ5SxKoRVp1RjGFo
	jqkJp3lbBg/8UrqEg5LQc4z1nBhq+AXELnnbawhGzQTCOulmo8CFqVSEeF6lgpdPUlFqVY4ZYKs
	SMD23XFKvav7O/uwyH9jx1p971yq17li9nbpkeyfmz6itYzp41W7mGHYuP0kxxdWoTekHaXilaF
	NE/8zQod1ghV7KMzVn+OFM2hXqoJxBl2BCVuAqal+gzFDIKsSm3or80bdaBaa/XfKqJNXP1MA92
	fGtkEZ6nbJUBUcp21qW5DkgQsW4Cm20LTePj50Cgmq8wLmhM/6hRP+Au5w7rClicMK3i23aEGB2
	gzjTGZEmwYp54BiSfUK+6Br3VzeU3Tep8UzKzj0QE/osMcxPktp6Dp3jy0Q7W8k9jWWT/IXzVMz
	xUMvr6qeG390yNG2fy0V4QNUrYr61OXG1Rur5hMy6Om8qBUNrxuCsLYzUnKd0RbjIwHRytC64ZQ
	6Fh/R86eglUGtqK10VeNny9RuzgO71no/E6IbGCmIgeUANRNs4h+lEXG+W9MGelPnGB7GRZ+9gQ
	QTau82+zD/j2RmuhR+ShHJjaC7MZBEEwSRV3BUbZBpkMktaao1Odw5CB9S5tQP21u1W/m/nVRUa
	Fd103aQIBIjtbMpOGGQRq1YhxdMshNORJpL5698Rel9yfvpiSFFwOkwC03pD3t6JzV9y8TUb107
	FrxoJmKN/SL4P4f1auI1hU82piLdCzvaL6IvcXHesnFGVdzq/vzqz4gu2ZJUob9A==
X-Received: by 2002:a17:907:3f9f:b0:c55:7123:77e3 with SMTP id a640c23a62f3a-c59ea80eb8amr1580593166b.22.1798588992482;
        Tue, 29 Dec 2026 16:03:12 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59db6310e9sm753721366b.70.2026.12.29.16.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:03:12 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Wang YanQing <udknight@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf, x86_32: Do not increment tailcall count when prog is NULL
Date: Wed, 30 Dec 2026 03:03:01 +0300
Message-Id: <20261230000301.1772995-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The JIT stores the incremented tail_call_cnt before it checks the prog
array slot for NULL, so a tail call to an empty slot uses up one of the
MAX_TAIL_CALL_CNT tail calls although nothing was called. The interpreter
stopped doing that in commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL").

As a result, a program that does 33 tail calls to an empty slot and then
one to a populated slot reaches the target in the interpreter, but falls
through on the JIT. The limit is reached too early, never too late.

Move the increment and the store after the NULL check. The prog lookup
only uses EAX and EDX, so the counter stays live in ECX and EBX. The
emitted instructions are the same, only their order changes. Correct the
register names in the comments of the moved code.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-i386
with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots each. With 33, 34
and 40 tail calls to an empty slot before the valid one, the JIT differed
from the interpreter before and matches it after. The limit of 33
successful tail calls is unchanged.

Fixes: 03f5781be2c7 ("bpf, x86_32: add eBPF JIT compiler for ia32")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/x86/net/bpf_jit_comp32.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
index 852baf2..0bccc97 100644
--- a/arch/x86/net/bpf_jit_comp32.c
+++ b/arch/x86/net/bpf_jit_comp32.c
@@ -1323,7 +1323,7 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
 	EMIT2(IA32_JBE, jmp_label(jmp_label1, 2));
 
 	/*
-	 * if (tail_call_cnt++ >= MAX_TAIL_CALL_CNT)
+	 * if (tail_call_cnt >= MAX_TAIL_CALL_CNT)
 	 *     goto out;
 	 */
 	lo = (u32)MAX_TAIL_CALL_CNT;
@@ -1340,16 +1340,6 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
 	/* jae out */
 	EMIT2(IA32_JAE, jmp_label(jmp_label1, 2));
 
-	/* add eax,0x1 */
-	EMIT3(0x83, add_1reg(0xC0, IA32_ECX), 0x01);
-	/* adc ebx,0x0 */
-	EMIT3(0x83, add_1reg(0xD0, IA32_EBX), 0x00);
-
-	/* mov dword ptr [ebp+off],eax */
-	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_ECX), STACK_VAR(tcc[0]));
-	/* mov dword ptr [ebp+off],edx */
-	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_EBX), STACK_VAR(tcc[1]));
-
 	/* prog = array->ptrs[index]; */
 	/* mov edx, [eax + edx * 4 + offsetof(...)] */
 	EMIT3_off32(0x8B, 0x94, 0x90, offsetof(struct bpf_array, ptrs));
@@ -1363,6 +1353,17 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
 	/* je out */
 	EMIT2(IA32_JE, jmp_label(jmp_label1, 2));
 
+	/* tail_call_cnt++, only once the tail call is known to succeed */
+	/* add ecx,0x1 */
+	EMIT3(0x83, add_1reg(0xC0, IA32_ECX), 0x01);
+	/* adc ebx,0x0 */
+	EMIT3(0x83, add_1reg(0xD0, IA32_EBX), 0x00);
+
+	/* mov dword ptr [ebp+off],ecx */
+	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_ECX), STACK_VAR(tcc[0]));
+	/* mov dword ptr [ebp+off],ebx */
+	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_EBX), STACK_VAR(tcc[1]));
+
 	/* goto *(prog->bpf_func + prologue_size); */
 	/* mov edx, dword ptr [edx + 32] */
 	EMIT3(0x8B, add_2reg(0x40, IA32_EDX, IA32_EDX),
-- 
2.34.1
