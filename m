Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857092;
	b=htVo0pVwEac1mXVG5Y4yt8cUrn7d0gnwr0Fqn1QZNI2/vWFKE/6D0wOGdu139qszz724
	 OFFpIL2e6gqnQgZ1j4VyyA22mu9whg5vWgr1GEh0Rq9V/36Sw7BslOBWFJrSizk11PC8b
	 miXnXE53Nyj5nohLXnuvWqObnES8uH2jF4C0MjW/ZBDMpGQOX2+gV0sEHZW3+UEKaSKdp
	 lYh/MktfXpeGGOifb0OQmtiwvFQYnwBmzJbe5CTSNcCaZMGhsJ9/roXa4HzayQYOKe0FU
	 gjcOH2HHcbs/0KsTOsVie0bL9eEYp6MimS+3jLLGtxzoRP7A+NvB+ocgAfYzJ4iq0rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jBqphCTALbREq1jbe76+3eZbCYzHO6gXPrHrTaq37e4=;
	b=3PhPg4n27CzZw24whSaCRiILTy+Z6xXsYclGGexfkKYIaihdrH19YBWXjAOM5CFdccw7
	 JEeqQLT+TBCLQ2r7TARoBwN1322CDZ03D8PwCRgIxgx1Q1OiCMriCT32Fw+BWpZewS1Ai
	 PGFgpleoMa9Fj7gKEzOOnZrH+6WJ56yu0v/tjXJq8J2njgZhvdosjWQvoBhO9Q2tas+dQ
	 TFnSAhcvs5q5CjZcx2ZHI2Fni/P5UzD2VS2M+r4yn5wmVEqZ6yoe0WsGM4K4LOv7tfAaQ
	 4VqSbtJZuGC/HsaKYfOfY21D7J+HzfQsp1b5R1RDaDQ+il6ol66iepXpX1N0Lof78aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHQU3SEo;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30FA606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C30FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHQU3SEo
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so1234713b3a.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 14:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796857091; x=1797461891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jBqphCTALbREq1jbe76+3eZbCYzHO6gXPrHrTaq37e4=;
        b=LHQU3SEoXMd3RlA/AhqnkgMplZnMFLfRiSrwdGKTmO1S5q3sFUHDXkQPTtcgmQ5cqu
         8axcBXichVrE2kT1Bv16G1GCWoS2oMl2CLQ34lTd3pyE2+Nbu9+O1N8JUilGHOJJ0J4Q
         nqoyAF4kznsbjxHlrBf9LQpP7hgMJM+qevpeu34UoHDhBQUPtrHcb1Aw1AFKnqAVqsae
         CVWo+OULGx6CfRo0j+uirnEpmF5fi3sQp4RNzteEIUSQ0n9q5hku/B4NJdWju6w5mF+a
         L2BJLgIbYfnQnkqxLN8VADqV67MOujz9FCkMQZDOiQnLbb116/UnUgf1vOWRnSCjI5NM
         80rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857091; x=1797461891;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jBqphCTALbREq1jbe76+3eZbCYzHO6gXPrHrTaq37e4=;
        b=X5rMg4TG85SzFXU3GnkW2lA06UvvB/mBQsc88KBfqIWiJ1MNVgDklJQ7MSBYG5eCbN
         AsvPh3ae574D3PpO1Uh2n84NK0OyX/ktXXmOYxemf83If9E5c3SGP3gJm6DT2qXOA/24
         97e4psMoictvG1EpqcZl2gs0gHhF9dQHbNRhnY3FDp42PRotysSNm8Jlom2vACohsH8B
         XDBNdgswR4Hb85qquepXstpyEeyDr8dpMGqPMCLFELJ7cskYJl3Srl2uU82tiDEYk5OQ
         f+dnRbKodsKocaHcHeMERnyLQO4hO7VPmW/plv/OdSE6kR1L6EGnwO7f/aG0TObDMKaD
         Om7A==
X-Gm-Message-State: AB4q+uH2l5OQX1zaNlOKXHm96N++vHghihavQp0bCJKjoYB+XS5LAE+M
	MNXADONDv5Em91ND5IvKXoPhrj6n1dZQRKeagq9pm95W8DCDZfwowRgi4F/0cA==
X-Gm-Gg: AZFdTZdHbU+ZHJCvS6SDQZ0r70CWWnjnJMxW/ctAXKPijCa9Lfn6/SXq34UQPcZ6/ZZ
	oGW5WvAy63KH+EvkDCf2WZ0gJF6CKcSO5SKbhGIlSFPxrWtYdGF91n3RhmGk1rDTE4Ffj8FL5hl
	apmNjD/vlprXZJBy7uyDc7tXm7S2IB3uAaYev/punOTyHMVF1ke8BGXYy4ptu7Ixxrq4ogmW4wf
	UbrFtODVYkffqI4Nmn8/fz8jsVp/L5fDP2GPL2ni8Vv+NuFA1xFq+M2PZl+l2DvpfzqofPtldMd
	G5gg4jpsmZqBOYOGcI0PFG9cfcdJD+DdtSWtiuecO0Tqoi9gWyRgJsgbSBWtTrNLHmVSVNgbxj/
	qk73tNWOqINLi46k6F08zQYXm9U3qd+/N1yBlgma5IE+zoRtxA/BsWjZ60IjRGDfhQ5qL8wEYuF
	ebUwFAoWWLVxn6dpwEL+gzramHARDTlLCZC6bteAuG+45e3aBidF86YJIxa+lIW3H9H/J6lyHMU
	5w9IS0zuudaswvDPW5Yczd2N9+5+IRWfAOHSw7NQsSMStT8ozIYN+a2FIg3W1ePXfQ9gLF/vdwl
	eCkg3w7qvdtQT32B7PQdWR97jdthBoS2Om/dt7RWPsy2cETrxoabC1JzcC8jvbIOUutMAHYhSNO
	y86ItSD4dUcGaHFQ02WW+KRIyWtrl4f3kWaUz+yiobNg5oBc5RViyKCKPtwTkjIHBTbOx4Qcz+Q
	==
X-Received: by 2002:a17:90b:1345:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b86f508956mr4202586a91.35.1796857090923;
        Wed, 09 Dec 2026 14:58:10 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0200cb6sm479901a91.1.2026.12.09.14.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:58:10 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next v2 0/5] bpf: Call struct_ops programs without trampolines
Date: Wed,  9 Dec 2026 22:58:02 +0000
Message-ID: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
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

A struct_ops program gets its arguments in an array, since a BPF function
had five arguments at most. Hence BPF_PROG(), a cast that hides type errors,
and a trampoline in each call. Now functions can have more arguments, and
on x86-64 and arm64 these are where C code passes them. So let a struct_ops
member point straight at the program:

  before                                   after

  SEC("struct_ops")                        SEC("struct_ops")
  int BPF_PROG(foo_poll, struct foo *foo)  int foo_poll(struct foo *foo)

  .poll = (void *)foo_poll,                .poll = foo_poll,

  indirect call -> trampoline -> program   indirect or static call -> program

A subsystem opts in with a flag in struct bpf_struct_ops. Then its callers
do what is left of the trampoline:

  start = bpf_struct_ops_enter(&run_ctx);
  ret = ops->poll(foo);
  bpf_struct_ops_exit(ops->poll, start, &run_ctx);

The cost of one call of an empty function in ns, with statistics disabled,
on PREEMPT_RCU, when the caller holds RCU or has BH disabled:

                                              Zen 5   Neoverse V2

  before:  ops->poll() -> trampoline -> prog   10.0          10.9
  after:   enter, ops->poll() -> prog, exit     6.9           3.7
  after:   enter, static_call() -> prog, exit   1.6           3.8 *

  for comparison: ops->poll() -> C function     4.3           1.1

  * on arm64 a static call is an indirect call

  1-2  verifier: types of the arguments come from the member
  3    JITs: CFI hash of the member
  4    the pointer, enter and exit
  5    selftests

The uapi and libbpf do not change. The first user will be bpf_nic, whose
next version is based on this.

v1 -> v2:
- rebase on top of "bpf: Make calls of subprogs cheaper on x86 and arm64"
- check members for NULL in bpf_testmod (Sashiko)

v1: https://lore.kernel.org/bpf/20261209044212.1251242-1-alexei.starovoitov@gmail.com/

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (5):
  bpf: Factor out the state of a register loaded from ctx
  bpf: Let struct_ops programs take arguments
  bpf, x86, arm64: Emit the CFI hash of a struct_ops member
  bpf: Call struct_ops programs without trampolines
  selftests/bpf: Test struct_ops programs that are called directly

 arch/arm64/net/bpf_jit_comp.c                 |   8 +-
 arch/x86/net/bpf_jit_comp.c                   |  22 ++-
 include/linux/bpf.h                           |  19 +++
 include/linux/filter.h                        |  32 ++++
 kernel/bpf/bpf_struct_ops.c                   |   6 +
 kernel/bpf/core.c                             |  27 ++++
 kernel/bpf/fixups.c                           |  85 +++++++++--
 kernel/bpf/trampoline.c                       |  38 ++++-
 kernel/bpf/verifier.c                         | 140 +++++++++++++-----
 .../bpf/prog_tests/struct_ops_direct.c        |  38 +++++
 .../selftests/bpf/progs/struct_ops_direct.c   |  38 +++++
 .../bpf/progs/struct_ops_direct_fail.c        |  19 +++
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  73 +++++++++
 .../selftests/bpf/test_kmods/bpf_testmod.h    |   6 +
 14 files changed, 493 insertions(+), 58 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_direct.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_direct_fail.c

