Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201096;
	b=x7DVDPowwcYQLrE/LMlg0WMsiS0atr+d9sc4mUjdIRWaibAnHWR0iW3CRflz6OBBwI2u
	 csfBiuHJHXCGomb7WwRkdmxpFGWnL4QG1HXnVeCHaUmYlzzThvrJPiwiK1yaNfMLsLjIX
	 kuYPJnE9e5Mt8b2ia1GNKO60DO0YFbetm3dQPkjYrwpihZUhYFVA7OTZwUGFH3XtvpN2U
	 gDUycpq06T48aA07fHyx6zmCKqePuHrksTjhOTQPr2Bym1rKKDH9prSEg/b1HmLa/Uy3/
	 LeY7uX8RziUam/SScTEPXCGn7RQVZjqvuFuBzT5xuA/km2Zq7CN2MB+1S7/dlun8GZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PffXx1SkYrxGhrlUDJF1FKy1+BS4lZq+4r1YEKmYUeY=;
	b=39zjF6drJM619aFXrPdqNMZaxXMd7VwjWPbCfbDds1sD9IGV/gQ0w1pG89FMv+zM2uBf
	 j0xtKDsc6gT72Mm6VlU55dB7BYTXpyeeTUt8WeEnsfpGnE1TAVpj8WO/sDbtt1QSPZvD6
	 KkrpI+OneDS7c7lg1RjtykWCLtY1QgQhIdSekDHMMhklxhx39ZJVutOQXk6pgs1gn6eQT
	 DQhdEfpC5wKJHw8anJ+d06EZ8q4/5mfdFmU2BXalIbNCWo/1OVVlE4OP5x49k+cEIGXyn
	 /vRMCMptkYzDiAjN/9jKMCcHmU1EEKXkgOjhArk+CMiTHm5H95qBdqEm/Nad/5dXJjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqWplUUD;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B7A606A329
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 22:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B7A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqWplUUD
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1212105b3a.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201095; x=1797805895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PffXx1SkYrxGhrlUDJF1FKy1+BS4lZq+4r1YEKmYUeY=;
        b=NqWplUUD1LGsSc+YVtqAEqxUe2ychmEEklAmsE268wya28CUKRTLOLFcs1RioUoXDO
         o+IuaGovT89ZaGNFqmW9HxECnDVOe7583PNbNDCnvzTNTMDAYz0jO5ttWjaPvbb6a75h
         ZbJYGiZ44ZrGZIRvGG4bdkFpJ1aZxmsjyW6dPPQYMcxAQ+CSHW69vyJnfCX8uX4JdCZ6
         Au/B/pdO2JxGHNf/EKEdg/GlIkeuZqq0qd5Nl5tiJoxTblQPJ7rfZ/oYXyxA3Wfikx3o
         Kmx1kwOxHeOLiFjXIzsSBDmV8rfFXBzAPKX8uH9TTbsYP7cniNDLGPTMDlX7CGXGAtOT
         W8zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201095; x=1797805895;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PffXx1SkYrxGhrlUDJF1FKy1+BS4lZq+4r1YEKmYUeY=;
        b=nBXmNxHZDY2eMr2HiAS2NQgGPE2N2zZiW/5kNSeIQNmb5gGy/did6WfSzXABboeM1R
         o5salzEYYxmKjagYBwXb+j/ukrjJ/JdyYNIhpuv2M47t5THVkz3LIu3Lx/D5I8P22Ed3
         4Xj2qu9GTakKmHhO3GAj/2JOx94FzmcWD400hOkhBJkusBAbR4rZMe/Pd/OeJABRhPJX
         OWRqAZ2IfS9RP+Y8N6kZrOV5RNGcMMagKlZbslmQG4VcxaA8ejUYDdJXqDLDVeBtpJPP
         ilJjmb86lyn8YvSl1kwmB/1CUKqfFPvw49A9Uwu3leXoYgvFbb2uZcUMtGAiFVia+tzR
         iHAA==
X-Gm-Message-State: AB4q+uFGd4GTgTzlw0xoWZFka9FVPTGFqMUxSOuFlw4idC+c1ZXWItmN
	g42kU2Kuka1HgG0PkwYmvbM3VTZNPLIg4ztMYaccJ2fF8ETq+OiUbrpBssgSMQ==
X-Gm-Gg: AZFdTZfCa7PYgRM0Bs95WFA/YRbn5KOxnLtvh2aBx6P36Qb7DXdtGQLP7gRpdgj3JE5
	hjq+TT0ph9EeZKse24AwkpEcOA1pMJSgHmIVro1RLYqZxqnyr6naMwX+XpRk0RV2pe/Lk0cpwjr
	brNElsgcdomlBq7sjjuCUbTLKPOF3VD8qbEkCbluJmRgp/bObxhBomsKZYXP8951+pWcUPFyqBO
	Y/2Lp4OPcJ5YZcXA/3x8SHIMSwyMbNx8zAgWOXxoJxn4FlSaC40E/FJBNLCh8jtBgnlJ5tXuAMB
	fmoXZ4/95woPU/6NGZGZQELwdAaTU1S4xniQjyIvhMGNFHjn+QaQGMl8M6fX50KZoBRG5ns0meJ
	4x+XMLJFOUxVMtegB0RP8g3OPtUAonITxrM0CztSJoNMMjl/TTGWcCMWJ7Af5Y62axBpcttJCej
	cyp6Ybpy48/EMaJPpAtS6wfVALnUvoG/WtDhg90qDMtcRokfw4s5cW9+eyEtkt6+UGkAhWBok9d
	lv542kK90YjbsALGdofxWE/EaP3xEl9Ccof2P3ybWQbIvN1BMopNPrqbZP0RlQ1Z1+I2s9mej5h
	YoclUXKcFwBzx/jt4sAb7hlBqIu/0WaN3oXhMRHGF3cVeix48GjOs6EOPT+jli/KoFUyBTCWeky
	82qkcW7oo3zfjUls8/ySTbtKDT0FF4mtOzRG7zyMKWWoRCeuCgtiyAoyOGzJ/B1D4W35KPN7gsh
	KKrRC4YcMlLN4NKetMqBc=
X-Received: by 2002:a05:6a00:32c3:b0:881:158b:ea8c with SMTP id d2e1a72fcca58-8e9ea9c67f3mr2892235b3a.26.1797201095128;
        Sun, 13 Dec 2026 14:31:35 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff157sm1920130b3a.1.2026.12.13.14.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:31:34 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	a.s.protopopov@gmail.com
Subject: [PATCH bpf-next 00/22] resolve_btfids: Untag fmod_ret targets that are unsafe to skip
Date: Sun, 13 Dec 2026 22:31:04 +0000
Message-ID: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

From: Alexei Starovoitov <ast@kernel.org>

An fmod_ret program can skip a kernel function and return an errno
instead. Some skips crash the kernel. With this series the verifier
rejects many of the unsafe programs.

1. How it works today

With CONFIG_BPF_FMODRET_SCAN, resolve_btfids scans the machine code of
the kernel. It writes the errnos that a function returns into a BTF tag.
The verifier reads the tag:

  f() has a tag   ->  a program can return 0 or an errno from the tag
  f() has no tag  ->  a program cannot attach to f()

Syscalls, security_*() and ALLOW_ERROR_INJECTION() functions do not need
a tag. This series does not affect them.

2. The problem

The scan looks only at f(). But some callers do not expect f() to fail:

  cgroup_destroy_root()
    WARN_ON(rebind_subsystems());  <- a program skips it with -EBUSY
    cgroup_free_root();            <- frees a root that is still in use

A test can skip a function only if the workload calls it. The workload
in VMs called 4325 tagged functions, about 20% of all. The test skipped
them one at a time. 42 skips crashed the kernel and 29 skips hung it.

3. The fix

Add rules that look at f() and at its callers. The rules remove unsafe
errnos from the tag. If all errnos of f() are unsafe, the rules remove
the whole tag ("untag" f). Then a program cannot attach to f():

                         tag before         tag after
  viommu_probe_device()  -ENODEV, -ENOMEM   -ENOMEM
  rebind_subsystems()    -EBUSY             no tag, cannot attach

The rules (the patches give the exceptions):

  if                                      remove            patch
  a caller ignores the result of f()      the tag           4, 10
  a caller WARNs, BUGs or retries         the tag           6, 10, 17
  a caller tests for a status errno (1)   that errno        7
  f() stores to *arg, then returns -EFOO  -EFOO             9
  f() returns an unsigned type            the tag           11, 17
  f() returns -EINTR or -EEXIST           these errnos      12
  f() is in the deny list (183 names)     the tag           13, 22
  f() has a name like foo_free()          the tag           16
  f() returns a generic errno (2)         the other errnos  18
  f() has an fs transaction parameter     the tag           20
  f() has a writeback parameter           the tag           20

  (1) -ENOENT, -EBUSY, -ENOSPC, -EBADMSG, -ESTALE or -EUCLEAN. The errno
      reports a fact, such as "no such file". The caller trusts the fact
      and continues. After a skip the fact can be false.
  (2) -ENOMEM, -EACCES, -EFAULT or -EINVAL. The tag also keeps -EPERM.

The series changes only resolve_btfids and the selftests.

4. The cost

A big x86-64 config with clang:

                               before     after
  tagged functions              21613     16256
  resolve_btfids, 8 CPUs        1.8 s     1.3 s
  resolve_btfids, 1 CPU         1.8 s     2.7 s
  max RSS                      145 MB    180 MB

A program that uses a removed tag or a removed errno no longer loads.
The tags depend on the config and on the compiler.

5. The limits

The rules are heuristics. They untag some functions that are safe to
skip. Also, a tag does not prove that a skip is safe:

 - The scan does not see a caller in a different module.
 - The scan does not see a bug in the error path of a caller.
 - The VM test reached only about 20% of the tagged functions.

Tested on x86-64 with GCC and clang. arm64 was built but not booted.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (22):
  resolve_btfids: Ignore padding symbols
  resolve_btfids: Scan the functions in threads
  resolve_btfids: Decode compares and conditions
  resolve_btfids: Untag functions whose result is ignored
  resolve_btfids: Keep the tags of entry points
  resolve_btfids: Untag functions that must not fail
  resolve_btfids: Remove the status errnos that a caller tests for
  resolve_btfids: Follow an errno through a spill
  resolve_btfids: Treat a store through an argument as a side effect
  resolve_btfids: Check indirect call sites
  resolve_btfids: Do not tag functions that return size_t
  resolve_btfids: Remove -EINTR and -EEXIST from all tags
  resolve_btfids: Move the excluded names to a deny list file
  selftests/bpf: Test the rules that remove errnos from fmod_ret tags
  selftests/bpf: Prepare the fmod_ret tag tests for more rules
  resolve_btfids: Untag teardown and completion functions
  resolve_btfids: Untag functions that are not expected to fail
  resolve_btfids: Prefer generic errnos
  selftests/bpf: Test the heuristics for fmod_ret tags
  resolve_btfids: Untag filesystem transaction and writeback functions
  selftests/bpf: Test fmod_ret tags in transactions and writeback
  resolve_btfids: Add more functions to the fmod_ret deny list

 tools/bpf/resolve_btfids/.gitignore           |   1 +
 tools/bpf/resolve_btfids/Build                |   9 +
 tools/bpf/resolve_btfids/Makefile             |   3 +-
 tools/bpf/resolve_btfids/fmodret.c            |  82 +--
 tools/bpf/resolve_btfids/fmodret_calls.c      | 511 ++++++++++++++++++
 tools/bpf/resolve_btfids/fmodret_deny.list    | 307 +++++++++++
 tools/bpf/resolve_btfids/fmodret_scan.c       | 254 ++++++---
 tools/bpf/resolve_btfids/fmodret_scan.h       |  72 ++-
 tools/bpf/resolve_btfids/image.c              |  43 +-
 tools/bpf/resolve_btfids/image.h              |   8 +-
 tools/bpf/resolve_btfids/text_flow.c          |  56 +-
 tools/bpf/resolve_btfids/text_flow.h          |  30 +-
 tools/bpf/resolve_btfids/text_insn.h          |  31 +-
 tools/bpf/resolve_btfids/text_mc.cpp          |  95 +++-
 tools/bpf/resolve_btfids/text_mc.h            |  18 +-
 tools/bpf/resolve_btfids/text_mc_arm64.c      |  39 +-
 tools/bpf/resolve_btfids/text_mc_x86.c        |  46 +-
 tools/bpf/resolve_btfids/text_retval.c        | 174 ++++++
 .../selftests/bpf/prog_tests/fmodret_retval.c |  61 ++-
 .../bpf/prog_tests/fmodret_untagged.c         |   8 +-
 .../selftests/bpf/progs/fmodret_retval.c      |  20 +-
 .../bpf/test_kmods/bpf_testmod_retval.c       | 295 +++++++++-
 22 files changed, 1949 insertions(+), 214 deletions(-)
 create mode 100644 tools/bpf/resolve_btfids/fmodret_calls.c
 create mode 100644 tools/bpf/resolve_btfids/fmodret_deny.list
 create mode 100644 tools/bpf/resolve_btfids/text_retval.c


base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
-- 
2.55.0

