Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629385;
	b=zm1TSt5lcJKDkdNcTEJVnVjwSksfkw8C7YQ2XtDpz0fky1jqmnPwx71CnNOnw0qT1c+R
	 ubtTtvBw8x7pNddVanXGwFyQ4PQkGjlKtHSpZp+ZU2E4yDIVvQBHoevhPDhTkm+fEtM5H
	 B0N/b6Ik1VdQhcBbHQhyIrpZs+ppfqUueK3BWno2ebmpRDch9d8+apiwjUqbE9+6TS+OA
	 MnPaXTXhOsQQB1m+U8cCCLv3gHwDnBgt37tFX4ZFAzB/i7H3buW2wLtam3zNgAiR1+ojw
	 wziU2Nx2iSRC/hqxKLrt4RYmc9Hk+slm+MNEZD95bwtTohTfTvot1t8GwT6Jw5JNldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AeFJW4nyLWRdlfut90h6bMb+iZDNh0ZIKb6DGReF2U0=;
	b=dpWCwGtzikdSj5S/4FWLiutTvnzm/zFrN3bMEeKrFEM7qVODOvu4eVj/CjDCCXtUHHEt
	 F+Q2jUUrc033nHZPm3taBS2VtRkGQUyGZrwsm87lYWt+AW/RoJZ6PEVo3H6t8lh6vB0gZ
	 BCkcvlmscw09+OheL3Zkcdz60wYWoe67s6+R6CCei6J/sMY/0u9/Bto2GaWfKnCZBqbq9
	 nHLBKwrWtHHfixMqj95O2QaocLzK1kECf5Rz08GnRQE0fuCm1Ds2nY5Iox+4s3cI/D3+J
	 rUB/BJfNkqfQWscxvrb7P7+fT8nSXywS6i9CrKX62JPoaX4Ri+bvOXmZ5owMxrGJGsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=XXg0O6nP;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DA3606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DA3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=XXg0O6nP
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f22973cad1so727408b3a.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797629384; x=1798234184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AeFJW4nyLWRdlfut90h6bMb+iZDNh0ZIKb6DGReF2U0=;
        b=XXg0O6nPROkDiK65UYD73Bj4rz3hmdTTW2Jg1fljwKjJXDtx0brzOA0caauSHQPeyZ
         SB4T4KtwXCjwvaw2H9KmjulFjAzfGnoeiQrbJWqCJ44PP5bFu1D4GeC1pZyU+izl+7cA
         i7GGiV0CjXSadmN1BpIns7/w40O9lNEy4c+2z8wJw9aw0h4sE/2wJWVTLvOwNX9SFdcX
         d68dcFnN/OB0Uu8AFFeFiKzqumIJdjz9Z9JezxCiHJ0jK4Uz2uk3ILsu3muCXr1h9POx
         eoU42sjHW100u6KKaBWENZVt3WFdbgnjX/t3HkZ5nZauP4MVfLrlvvOvGRMIQOktSX0h
         DtWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629384; x=1798234184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AeFJW4nyLWRdlfut90h6bMb+iZDNh0ZIKb6DGReF2U0=;
        b=rZY/vM4iGpdpaYHnH4kv+Lz2O9ll4sgU9oHx+DJUPZawIiPaqdi+ZIH6q3BawSnFhY
         758tPz6PJm2R90bjndwJwz0vrArqnlQGA4SCfLGSPxYdNnGMigbncNU5GDrdNYl9ZOhC
         8oR1DxKSs+KbYpssHfPFf+4pWcVpxQDswJQV0t6ZsllBY0HIS2FMEheJb74kDpUr6LQi
         +p6Zl7A7K23VGvjFr+iuDR0tssBfXcWlak6STiDH6n3sWgGA/W2KPsMrZG6FBDogv+PA
         dmanToNEyW56Ej9WFxvAP622xJooskN7zBOAauy/3aHI3K0UTXIBnRx9ytPj0SYb9cvf
         KRTw==
X-Forwarded-Encrypted: i=1; AL+hErGvXYfo8/moo9VO5VvvA2r1sckeiNXpSIk/IC/oc57xQ8TVFE+MZFnWEneStJXXPfXQw1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWObGzCw6ohEZltKmqVBKT9Z0K4JDAIHZRIkCb378oQzBtFtC7
	VjzCK0IDKUHVd44WTAxaX+NTw7ekEbdeLSLbeP6CD78GcZy0arBVEo4RkzbaU9Dez54=
X-Gm-Gg: AZFdTZcFUZ0N216Mgxlrc7KRHXEQ+1fJWEhgDUGXxIQ7evtoHoiBsOTZqzigIZNTKbb
	y2MsseQTQ3RvOIH48tA61ANNo9xLyAX+LOp0N8Zi+GvAxCGR1nokM+7eWgou/nyOGjc1YOK/qlC
	IOnWMDKphufKB00RelVHwx0o7es176FjKhZisO0PYGcGNezds9k88nF9dZ0hROyeT3XihDN2FRD
	rV4hOGzSPf0YReyhx9Eu89zr+r74m9iwltXls5it77yOXlPdTpkdCzeVNB7btBakWbHVEWRbcnb
	zeFMi2QhAi29U+jBsOkq7edY7g1qGV6dZ1off9rWg9u+Hthdlezs0ePGLc3VRkkDogsDOV84aJh
	CQ+7Z+K+LIUyF11qWF3m+qfAXW5Dad5ckI2tUwSKbpJmP8KNUxdleAMw+zpzt+VTZ2NOOomEMPK
	puE/Vb0WpwPEOHyKeL6XNglZikxqEI3Q1kae8l/DE6FuEEiaXLXAX0iBeqD+mATfopOi3DL9qO3
	DcA9lfOJTFzlWfNvEeAonaZ1y9SA1T02ci1rEVDgQumbyuqavHJvlRW8DhXDnNpkDtHmpoTLqvZ
	hee7jzHlMtB+YQ9oSHMeVvsFtbrWs0wpixA4uzBrCrgKOyBaEma4MEMzAuV8bVn+WKjDug+oamU
	UESY4bqjAkGxUoeAV5Bi08t5LzkPz2naVtItSwDxhbOsu6qsYuvRAYuCtLZUFhEeKc5sXx8+Egb
	MVOXPjRUdfVHBAId88u2bSE57FGRAYWIpQ8fqo/dJIvXqOjOl6WV+nXc7YH1GgAWKEeDWUQkrHW
	NEfhrTPA6sFgCGFjZwBKj0WV7sC7PQBg2ZYTPe+e8rWLlgp5aNsss50tPsWN0//H5Epcg==
X-Received: by 2002:a05:6a00:844:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8f21161a3d5mr5641693b3a.22.1797629383986;
        Fri, 18 Dec 2026 13:29:43 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a6a27acsm12003772b3a.54.2026.12.18.13.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:29:43 -0800 (PST)
From: langston@galois.com
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Langston Barrett <langston@galois.com>,
	bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>,
	linux-parisc@vger.kernel.org
Subject: [PATCH bpf-next v7 0/2] bpf: Fix stack overruns by tail call targets
Date: Fri, 18 Dec 2026 21:29:23 +0000
Message-ID: <20261218212936.2353958-1-langston@galois.com>
X-Mailer: git-send-email 2.56.1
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

From: Langston Barrett <langston@galois.com>

A tail call target runs in its caller's frame in the interpreter and in
some JITs, and can write below that frame. Patch 1 sizes the frame of
a tail caller in __bpf_prog_select_runtime(), as Alexei suggested.

The parisc JITs give any tail caller a BPF stack of exactly
MAX_BPF_STACK, and the 64-bit JIT also does so for any program with a
call, so a program using may_goto at full depth writes 8 bytes below
its frame even without a tail call. Patch 2 makes them use the program's stack
depth instead. The bpf-ci review of v6 pointed out the parisc case.
Patch 2 depends on patch 1.

Testing:

- x86_64, KASAN, QEMU: a caller with no stack tail-calls a target
  storing to all of MAX_BPF_STACK. With bpf_jit_enable=0, KASAN reports
  a stack-out-of-bounds write in ___bpf_prog_run() without the series;
  with it the reproducer returns the expected result. Same when the JIT
  fails and both programs fall back to the interpreter (test-only
  changes: no ARCH_WANT_BPF_JIT_ALWAYS_ON, bpf_jit_charge_modmem()
  fails).
- i386, QEMU: the targets call a helper, which overwrites anything
  below the stack pointer. Without the series, the kernel oopses in
  ___bpf_prog_run() with the interpreter, including when the JIT fails
  and falls back to it, and the x86_32 JIT returns wrong results. With
  it, all return the expected results. One target uses all of
  MAX_BPF_STACK and loops with may_goto, which needs the 8 extra bytes.
- parisc64, QEMU C3700: I could not develop a reproducer, since parisc
  has no KASAN and the overwritten bytes, in the frame marker of the
  JIT's caller, had no visible effect. Instead, a test-only check in
  bpf_test_run() fills the slots below the stack pointer with known
  values and checks them after the program runs. Without patch 2, a
  target that uses all of MAX_BPF_STACK and loops with may_goto
  overwrites them, both run directly and tail-called; with it, they are
  intact.
- parisc32: built only, since on QEMU B160L BPF_PROG_LOAD crashes in
  bpf_check() with or without the series. Both parisc JITs build
  cleanly with W=1.

The bugs were found by Claude Opus 5.5 and by the bpf-ci AI review.
Claude Opus 5.5 also helped write and test the fixes.

v6 -> v7:
- Add patch 2, for the parisc JITs (bpf-ci)

v5 -> v6:
- Size the frame in __bpf_prog_select_runtime() instead of the
  verifier, as Alexei suggested: the interpreter gets MAX_BPF_STACK and
  a JIT without subprog tail calls gets MAX_BPF_STACK + 32. No program
  stops loading.
- Fold in the fix for the fallback to the interpreter when the JIT
  fails.
- Drop the max_t() in do_misc_fixups() and patches 2 and 3 (verifier
  stack limit and tail call target check).

v6: https://lore.kernel.org/bpf/20261217231316.3596227-1-langston@galois.com/
v5: https://lore.kernel.org/bpf/20261214224538.483666-1-langston@galois.com/
v4: https://lore.kernel.org/bpf/20261211175712.19533-1-langston@galois.com/
v3: https://lore.kernel.org/bpf/20261211163317.4035150-1-langston@galois.com/
v2: https://lore.kernel.org/bpf/CAJgWQAoKc=wUghUkbzJvNQs+voLH-MgsUqzDmtyG+FQeUpkeMw@mail.gmail.com/
v1: https://lore.kernel.org/bpf/CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com/

Langston Barrett (2):
  bpf: Size the tail call frame when selecting the runtime
  bpf, parisc: Size the JIT frame from the program's stack depth

 arch/parisc/net/bpf_jit.h        |  1 -
 arch/parisc/net/bpf_jit_comp32.c |  9 +++------
 arch/parisc/net/bpf_jit_comp64.c |  9 +++------
 include/linux/bpf_verifier.h     |  4 ++--
 kernel/bpf/core.c                | 12 +++++++++++-
 kernel/bpf/fixups.c              |  2 --
 6 files changed, 19 insertions(+), 18 deletions(-)

-- 
2.43.0

