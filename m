Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288345;
	b=JdpJ5ysqAKa6WHLy/EX2LQuW9Anzuj1XUIvD7/oMLRiw9Jhgo3IngRriuYJi9t11rP40
	 3TiHNj74CYkACPjTBqOih6BAdqGSVtAnVMv4nbcbNOAtIL9uQn+gNkoXTR3KP6kagOHaq
	 tzTeATzYcPRudiXIdzIJ0REoiiN7FfsjeBZQKUF099KwbbZnZE7r4Qn9Br7UDO52zZGRq
	 J8+l1O17F87NCAyBtL8hU2uto6r7dFsbVkcArpGuZik/20tOZAOF8tp0w/bEruS3/ZQbG
	 OF9iAzS43AwEAYb2t4Q5duMjoyD5WWBjgVHW9KFJJewVLMjElL/1l4Z/nDbCLxbHx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GJbWoRgnrqik4d26HW4hpLoTHxq0a4JOp+DTrP46dr0=;
	b=K839GIJUkPSZCyiCYwGG81c/+rkRcssf8NynBjwxgDaxkwpuCpdU/bWVE0XApIRV/3h0
	 jS9ZHbO8ljhkO2UAWO6LtOprppB0P7teJMBxAaFejgGZbc06ND/+Ixet1VduYofC8FJVa
	 7/PezYrL3yvlLBMA920FXYfFhr3SLubotm0mXetgleGHqAvBBfNrIXCKCU+zPp/B9R5NI
	 zRUHL6vtWrzfJoQ4fvsSO+biKmON/TEhAK943fY6y1dmUpW8Enj4WVEKEcT7iCm7OHTh6
	 J2aLxL88wdaPaE2a08yTxuIC1UTUK8dudgwphrb89M7bsgxAw+NqH+//AjxZM0ZjZ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=aqGe0Vyi;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E18C606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 22:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E18C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=aqGe0Vyi
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so42672b3a.2
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797288345; x=1797893145; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJbWoRgnrqik4d26HW4hpLoTHxq0a4JOp+DTrP46dr0=;
        b=aqGe0Vyid+uTZBCCXXf3g4TXfI9wQaeoc1g2irug3S4iYIdIviWbQPA447GATuNe4G
         y38llEZUdc18C/x6aXngTxOD3lwq5tzH/HoCusRx3gZpQXFE4RJB191bSeW2HZ+HOFIx
         9FzLnI7OwHU6OfziGipm9g55LsVQ1LEVPXAtEtqdUJCLxIMarXpkqYPDLHNEkkAcHoIQ
         hICxph1Xp1AFUABiSltIENsI8VAUqojeDFHWRWyEiZF5cxFTeauC9k9S3gk0QYlYbIHW
         t4TetsAEMWSBOQ1Ogo1hR42dA+cg3i/Tqwt6K4cfjlLvsKAGUUpKsWZ/Q0+CCfSe3QDw
         YiRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288345; x=1797893145;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJbWoRgnrqik4d26HW4hpLoTHxq0a4JOp+DTrP46dr0=;
        b=RTTA3T+gNQMWS8XLLgi4z5hB+bnrlHCAZ8x8uI3NczgtYjW0PcLOSgGzQdF54duFSa
         jGFDLk6N8CcZ+4ZaC2QOjJl+Bw1TNJ0p1cX9Kvokw4sfj+zPRBy39FZTsxk7nRG0F5+W
         SMu/Amy830rOOpgWUyp8aqG2bq48hTx7f9gXSOFh/plVmf+AAUqha9C8hD5JTCw1/tJV
         YUvMR7zFBBelGHwrIewesPSae7+utknac8cQnXn45Clf8M4/8ZdE3bg4oB2v01M5+fTa
         OZZ8RbgQwa68ryy0AvfLeXSOpqUd3yGFhwnd75ufdkSz90loGoeU4H5eWnLImtD7nv2J
         znYw==
X-Forwarded-Encrypted: i=1; AL+hErGd3UB11XiZT9LTY7xYP0y0d0S7h5aJYvM8/hcZZ3WzG1gBkagnAgjsVjZz0ctKjHLnWjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdyrbZ992hVSvlsU0KwlFsA4E1hTAhE6RwnsmTgG876pEuRYoS
	Dw+YaFnW868zgmK1E0O54n12+89D34/DOfngljqsl90VgwgyO128jMXJ8aRWT+IuNBo=
X-Gm-Gg: AZFdTZdXOedtWUgDkvw6KCTnVwvtGyQGKWsQpDttJgYvraH18GpYc3bE69JF5CzLEWr
	4vuVYO7bRcc/7mShkhoj3wtJ/OBsyqIpBoC+m3fzBOYpUwEmXN1PRI9UCqdIqmkJykfutKznCyU
	q/rP2E122Ue0oRFoNHxBHsUX4pN0QLRsuCigmoP7JNMk4hpnSgB2eo/gxtSGs4FHFURbaJGeLQg
	KWfJMhfRnsNdjRX44xlyYSy/3yO1KaNrvzjX8621QqEidts2kLpC+CrXKvdOtk3wedMvbk3B46G
	iXTWRcBEz6QBe8CGfUrBwh50cRVipHMkxby/bMjfVg6rsTLFbiP186wKT6Ys+9S7an0mTcBEPVT
	Eu4DzRYaV9HEs4fD8TO+J5e9+vrf9j3pjhPz1xQ++3Avp3dFBE4JQXZYpXEKkIG7bEsHuJPQHFN
	nDShl1siSiFWnLbLLM6FEWxnkIbLMB3xRdgvwbg2MI6epckjhSe1B8kF50JKCGdFxiu0qenK1eH
	vGvG2QibJfhuDsYS134TvIc0uVIQRLGW8e7ow4emXgEpFi3hbnFKqdCc3uLnR41dWOaPfM3rT7O
	nF5DTUINRtmEa/b6m66nKV3qasEPFLEcA8J7Y0RCRaTNjDoqIkPGKf+1SEHbM1iZw8NoO97I+xy
	ykdmZM0i26JfBAW3qu2h55/ZHGXyUHF+zdfkU6N0j8VelVCLBkC6Ca4UIYOrKiPtWxpbQGP7w9V
	maLxOono8ej3OMdHACuCqoC5s3JavbXcAJFhSoxdbf2u2SnMTq4ne3mQLeqULilfbeDefz2WEGs
	sRtRzCjMCFY6T3Y4PNlgAP3WuvzQL3xHlU2B3Oug6BTBkAmkQcIsC0AqvaIJ/Ywg3wxTA==
X-Received: by 2002:a05:6a00:4f92:b0:8e2:1c28:59b4 with SMTP id d2e1a72fcca58-8ef4ec4146cmr151436b3a.28.1797288344592;
        Mon, 14 Dec 2026 14:45:44 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef61c215f8sm25637b3a.38.2026.12.14.14.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:45:44 -0800 (PST)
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
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next v5 0/3] bpf: Fix stack overruns by tail call targets
Date: Mon, 14 Dec 2026 22:45:28 +0000
Message-ID: <20261214224538.483666-1-langston@galois.com>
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

A tail call reuses the caller's stack space. The verifier initially
reserves MAX_BPF_STACK for a tail caller, but this value is later
overwritten, so in the interpreter, and in JITs without subprog tail
calls such as x86_32 and arm32, a tail callee can write outside the
caller's frame. Patch 1 fixes this.

On those JITs, a tail callee can also be 8 bytes deeper than
MAX_BPF_STACK because of the may_goto counter, which sits below the
caller's frame. Patch 2 rejects such programs, as is already done for
the interpreter.

Patch 3 is optional hardening: it refuses to add a program to a prog
array if it shares its caller's frame and is deeper than MAX_BPF_STACK,
which would have caught the bug fixed by patch 2. Patches 1-2 can be
applied without it.

Testing, on x86_64 with KASAN under QEMU:

- A reproducer (a caller with no stack tail-calls a target that stores
  to all of MAX_BPF_STACK) triggers a KASAN stack-out-of-bounds report
  with net.core.bpf_jit_enable=0 without patch 1, and returns the
  expected result with it.
- test_verifier: all pass with and without the series.

Testing, on i386 under QEMU, with reproducers whose targets call a
helper, which overwrites anything below the stack pointer:

- With the interpreter, the kernel oopses in ___bpf_prog_run() without
  patch 1, and the reproducer returns the expected result with it.
- With the x86_32 JIT, the reproducer returns a wrong result without
  patch 1, and the expected result with it.
- With the x86_32 JIT, a target that uses all of MAX_BPF_STACK and
  loops with may_goto runs past the may_goto bound when tail called,
  even with patch 1. Patch 2 rejects it with "stack size 520(extra 8)
  is too large". The same loop with 504 bytes of stack still loads and
  stops at the bound.
- With patches 1 and 3 but not 2, that target is refused when it's
  added to the prog array. With the whole series, patch 3 doesn't
  trigger in any of the above, including for a caller whose tail call
  was removed as dead code.

The arm32 JIT cases were found by code inspection and not tested.

I didn't add selftests: the BPF CI architectures all have
CONFIG_BPF_JIT_ALWAYS_ON and JITs that support subprog tail calls, so
none of the patches change their behavior. I can add them if wanted.

The bpf-ci review of v3 also points out a case where a tail caller
falls back to the interpreter after the JIT fails. That predates
011832b97b31, and I'll address it separately.

The bugs were found by Claude Opus 5.5 and by the bpf-ci AI review.
Claude Opus 5.5 also helped write and test the fixes.

v4 -> v5:
- Add patch 2, which limits the depth that may_goto adds on JITs
  without subprog tail calls (bpf-ci)
- Add patch 3, an optional check when adding programs to prog arrays

v3 -> v4:
- Describe the impact on JITs without support for tail calls from
  subprogs, such as x86_32 and arm32, and test it on i386 (Sashiko,
  bpf-ci)
- Drop "interpreter" from the subject

v2 -> v3:
- Rebase onto bpf-next and send inline as [PATCH bpf-next] (Alexei)
- Describe the impact and how the bug was found in the changelog

v1 -> v2:
- Add commit message, Signed-off-by and Fixes tags (Sashiko)

v4: https://lore.kernel.org/bpf/20261211175712.19533-1-langston@galois.com/
v3: https://lore.kernel.org/bpf/20261211163317.4035150-1-langston@galois.com/
v2: https://lore.kernel.org/bpf/CAJgWQAoKc=wUghUkbzJvNQs+voLH-MgsUqzDmtyG+FQeUpkeMw@mail.gmail.com/
v1: https://lore.kernel.org/bpf/CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com/

Langston Barrett (3):
  bpf: Preserve stack depth reserved for tail callers
  bpf: Limit stack depth on JITs without subprog tail calls
  bpf: Reject tail call targets too deep for their caller's frame

 kernel/bpf/arraymap.c | 12 ++++++++++++
 kernel/bpf/fixups.c   | 11 +++++++++--
 2 files changed, 21 insertions(+), 2 deletions(-)


base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
-- 
2.43.0

