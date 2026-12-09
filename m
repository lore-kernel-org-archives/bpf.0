Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791336;
	b=mAFGgDxXsRPWdfpohYlvnK00irvQGbFfy/b82+6k5DWydRtu3ZCBL6cR6wNKMapoZ7Cv
	 Fkale+9dbRFqV9gvDvwb9USA6bf2dGc+o4ElSBR7sFyMzW3hZCB5eU4+1Y0wNLooHJk8C
	 HUvRYRqRZrjpoF+HTWJIpiZRL+6ZUpO+O+kO+iM7RvO1SnAc+lEGaAFqO1rn3gIKuy5tv
	 CaRGiircf4BjaE8kvuvCMkEJtyItBMwGu5YWIN1n/203dprZKmTnWiTuDpve9h1xQJY8x
	 MECP3UpHeDz8niPRRCDbl3KM1KrbDi+8ICRRrYdmsj138Zz5vDTAArQWfN/PuXwzh1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kw1ZCRpPNj46GBqEvXT5bhkamh+DDGcUHo4v7CAfAF4=;
	b=KGh7q3dEXb68REH31sWSbYFwtX6qPvb0grwFixgRhsrbXjwKVQO/KUtDTkjbS6tWU3jd
	 lyIPO1klDHlc944XLOzfujXCPqqEr8Qsa0+TXEf5h/IHShUUMcg8h+rfu9qgRpUG/us81
	 OveeJCNhs3hAcm8CvnXR9KZms1rXFD3g2S9ENo6dRajnKyhfG8WQw1dtIwkBGEa5NmGSM
	 TMjN8WkVSMqQ3lyzb+BqdClQpMXJAgUQkHgWu578tnDf+y8d0LY5d50BZnMVtqtq7PNTL
	 toYBJoe3+Pme9zny8ADQbZymJkjl1qvSdGyPKsmQ94g+AQaL9PN2/+CCC/rzTtT/gYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSH1Hh3t;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99097606A33C
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 04:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99097606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSH1Hh3t
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so400536a91.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 20:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791335; x=1797396135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kw1ZCRpPNj46GBqEvXT5bhkamh+DDGcUHo4v7CAfAF4=;
        b=OSH1Hh3tyvbkxIEDeVU2HO9mUSkIB/Ke26A3JPa+FoqC4MyP0HcGiYcxwl0SI6lmX4
         7B722LXkMZyeFB85W5bILgxdWnvsHm8FqIwwo0E4TbxPqIFo+M//1f4ICW34bW5aupYu
         ZIu2lqjZJYhwMG3rsZ8rynCo21qvYgD/8yWrRgEYRU8nfrtK0tHzGT3U6SkMJqdY/CqJ
         YMZRZNp2178S6ycdDW3igozoIyiKDvoWQld68XghfBg8RJXQq1jf3vmCr1LfTW+kRXkp
         24CsF1JcPUDaCOnSpCm0PIZV/BtbEQXIKFjPBUccYTWfWWa6X4aLPBHO9ErqKZEcu0kg
         A4vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791335; x=1797396135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kw1ZCRpPNj46GBqEvXT5bhkamh+DDGcUHo4v7CAfAF4=;
        b=ktLqO8dGR+PKeTljcn/FhJpChjZzsmgSxfo/j+rr/ziWJK9FPxlD86hMSOJJXTIQix
         /C/x3fsqQ+qsmiH0Xev8UMecrDnzZnwTmcqS08djzKUH08T0+ZrNbaM3mcOQb+kQtrlp
         BUsiRJzdGOLx16uHQXFk6W6MSi/hqUNe7SVsIEbvmG39y3Vrcko0MRPhPpjLW2kJSDfk
         FhUAbe69P9gNWh09cPjqxNTYtM3VpuhhdDlzDRgSs37UIYWsovDYqY1dDsAPpBF8XvSq
         HAKcJKItbGNxqbtHtjq3ws/OQaxoB3uUOXorPrdow+kdUgaTsQDqILj5P82fMdhDWMqi
         Yh/g==
X-Gm-Message-State: AB4q+uHyQODtXFEq0HUs4OWq+ouYsQljWHUy2Ka150UMDYl8SIoGCk8E
	llIewPeKvKFvRNTTSvaZmthiPxQGxqqVu6hoBGxIkRM/uTfIOn7pBvvJxpUxdw==
X-Gm-Gg: AZFdTZewXya9aYJewjfbbS9ZfN0XAemXxdtNfD2XCUgeQ2Af1apttlSR3o3qQJQhpax
	SF230k/DyLTVGOrHcC9tG7iDoq85Z96us7OyrY+DzEMkTIINKrNu1R0c7P4tHtz26go4wiplg1n
	MGgz5HqkfKyHDN8INbozsGmiI3pDYmVPyEqdXzNC/LcToQLVjEy1BkaoLJsf+UohnLQX4BN69er
	9/zMJG6CaNocLUThbTztxi0AYOlP4fuGJPkq+KEx/HXkSscky7rFqpGwMYBc1Ya5ahrKql6qRbp
	yMN5V6veFJBQ2RsLihYYvYWa8zl83xNWsxQ+XFsFkQiWy29G1SDSZwqSdGR8niTtTOaILozoe94
	Ydnueju3WJhptPuVwSDlWSBZL8B2pAMndb6wdMjxncMkkCvhOXSgIoACXYHwsp525wIwPVNJFpU
	0xfy/bs3ZCvnT6NuPkbpn/z52yclAg/l28Z77vj7aIS1MsbdceYezlZvGyTBSWRfy474a1nwN3f
	1VPZ8R7OvujjCSWBL1vl4Ee8WKQtQbPe5C+oDmc/W/50+aoVQqtzDBa32F2UBZ1gX+gpdRSp867
	OZERRx2tdHe7ME5Fp4t4PdcQNCyC4W/yI+LaW038qHHXSupZ0Uu0mur/W4P2cp0Gb3Aw2YlkyrI
	9TCXucCGxliANkD6LtFG1NqFdZzeVH52Bel64thzzJahyK07RicHLgTDneqezmjzVYdjjWY/vTM
	g=
X-Received: by 2002:a17:90b:2d4f:b0:3ad:ce24:acfa with SMTP id 98e67ed59e1d1-3b86f361d9dmr2091239a91.20.1796791334777;
        Tue, 08 Dec 2026 20:42:14 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884c7a8efsm200894a91.10.2026.12.08.20.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:42:14 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 0/5] bpf: Call struct_ops programs without trampolines
Date: Wed,  9 Dec 2026 04:42:07 +0000
Message-ID: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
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

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (5):
  bpf: Factor out the state of a register loaded from ctx
  bpf: Let struct_ops programs take arguments
  bpf, x86, arm64: Emit the CFI hash of a struct_ops member
  bpf: Call struct_ops programs without trampolines
  selftests/bpf: Test struct_ops programs that are called directly

 arch/arm64/net/bpf_jit_comp.c                 |  11 +-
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
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  71 +++++++++
 .../selftests/bpf/test_kmods/bpf_testmod.h    |   6 +
 14 files changed, 493 insertions(+), 59 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_direct.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_direct_fail.c

