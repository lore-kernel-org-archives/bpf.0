Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441884;
	b=HWv7Ak0l1yotaSP7bIWnX4OKphf8yy9MgUBeSSI+2onk5RTYiE7SyFgmVP7TxqGaCWqD
	 0wYWcRZnbcUVSKPn30rbVgGbQDcIYetGx+m+n5JQy7g1Ar0zTOwL51//1dk5XmzWM7Unp
	 h26LDQT9TNgU9XmOvMaZZ1bXS6zpZZTbzZus/6bAslAljZCucEdJg5I2cU54VcMcjD2qB
	 Azq9d9h86fb+S/6QPKE6rS5jRAP8rh6NCRpom2uyCxJzNgEPw+fQgpxgde74lw6rcIqO3
	 yTX+l3unxvn4zPtdwHDsFnLquSJzd6RhlO/EaaWNhC7ROAFPcSb0s+WZYWskjEOeA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Jb5BKCiF9lzUAwxT0a6MBouIjVPUUqxkuhb4HAOCfH8=;
	b=mFXzMOfkk10NLo7CtM20FogdVyKAuRfdTCO6DznPVUobHowarlL5khgrfRvQNjxyhp3l
	 W7gjvMLO8HIhHGpxs8om3xofWpzO86ceOO6eW+8xDSb8b514nxTQOK0uKW+c1MOu2gV+X
	 KQ9J/AGvv9JKxAG7JBPBT5S6sroFjGGBUHWopvBNhyKfNICsJUwpnt6sjrzGsoHDht4oZ
	 EO2x74EfvHCEkr62Lb/pfad7XgBOduepAiYv1Z/CtAJNR4F04zy3KE3yKAaPCy8msvhCM
	 H8nr/qwXwYPu1Yw/aAQNIz9+Zqse8y+o+ANa+kHRGIpbSlmIkZqbYuo6uSUNmH0pRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rb51DREb;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E342C606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 03:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E342C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rb51DREb
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso933461a91.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 19:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796441883; x=1797046683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jb5BKCiF9lzUAwxT0a6MBouIjVPUUqxkuhb4HAOCfH8=;
        b=rb51DREbaggy5/8OJ18e64PwFBjU/uJl0T6F1hlHR7c8k7QCOj6HizgXrMEUANl31n
         1Ejax6UlKNadlaMvDSkNbFlzTVDCRG+Xpdjz5kIjEjK9lx7gfTn1Ps9cFRJcK/J8ckLb
         K0tnXa3IvwvoKiX2SX/QJdbJejQ4Xiw6XMWvi3DY5qLqLq4E4H7dAeF6yECAGPXHZT40
         DSP0sEaRGLRchuzNQ07fIACpaopdVlOm2U/DDjDLTE/JMNHdWcU+UVjESRygV0nZvLPg
         OPAcrxKvGdYrO8yELnVca7ZCiEg1EcBtGcL75LWHTAZaxHtgzAkZ4uCl2MlXw2BOu8LH
         1j1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441883; x=1797046683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jb5BKCiF9lzUAwxT0a6MBouIjVPUUqxkuhb4HAOCfH8=;
        b=mD5glZN5EqRIVsmYgsVYVZ+ySyk4wrv4+F1ijDxSHN4fI7LPJ+CIYe8wY2RqrrNZb8
         7qVKvWwvNcPF7XAVl/cIGgu4zApKW6A6IHjhSd8EIcV9lsYfAn/7ulHZHwRIU8/9NW6p
         z+iOeq/8xnpru6d1mu6c5j8bjtG2NrwMeoCfK2fJkINJfPcjfio8Y/fWVdLzjpqacclr
         RoZejDdDt+dW5+s1s09O0WSRffChMELZbnAZ50zgedmwmYabyBcPm7qqKGtSagXRn/py
         GB6RJRtj+M+SCg4vlXSj1R90VBTvnVowd9up9FVo6Yw3TUbMYp//1rfqFJs0pXSMa3GY
         6xbA==
X-Gm-Message-State: AB4q+uFJT7/0WAop3W6N1XMzf/GcCijf66Qqn6D6+qql/Pjwmi9ua+Yk
	Ki9wtH88eIqd6QREQtyxaIjdefYz3YjU238AUqyJcHtY2VrZHp6eaSoyLIscKQ==
X-Gm-Gg: AZFdTZeBnAF9d0N3nVfqi8bsqfm7jittXAkHR14hyf4Bv5rYP0GlWxJjo4N06syx3gG
	bHDZlZO4/rBCssixESRBUPykB2hhblSmEhbYoDMPSTKGyr6L878CI7egj92XLRxoRUvsSQJm8xZ
	8W2Y5RTgFcqSGXZ4U9gBLziq0/KILxm/j7jTcJEpD5633bnQAlYbhqHGeXJbPcvwMwAsVpEh52p
	MoIkfF/3jAzvDsQrlqLutsBNEncyLkePorSlF+MOVnGtCKImD84MsNOPn8crIk37eiJM5lKRMQ9
	xpRCfPVQnnktwTJ9XHpQkR2M1jM0AILhAp0WEMXBjZuc+UbtFvgEAKVP+E6WsP4tR2Y8j52ElKc
	R4uiSEw0fKJrkJFJP1F5P9aaWi/lG4dP1DyDnVjtiflgUtRIlOslnFvstcmiMv01qGs7+ORpaon
	8UW+g2hPS20FfkKoDePhTe2RCCjAlz1luUTHzdHJCJuYELshVjKnsm74uW15htx5+Bg7Mrsr8Nb
	vZimn0MR/GKzyud2OVxmkrEYQkj7gtoK76PmGyoK7Y0hFCFtH110hWu7A13Q2+QKmjP1obgI1kL
	VVrFMoQN8eHvC8drpWF6j0J+NO6DTsogyIQrNwxVmokxR9afTmKDZhx+rLyNX02rUiSG/xQW9D9
	w5YTeAvx2wJ0RHCTwdsz9N+oek/R6ULM15jncsXQe7nV2T4V1Zlp9Fb/iWzKZ9W5aFRgHys96tA
	==
X-Received: by 2002:a17:90b:3cc8:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3b5e06f1188mr3352946a91.61.1796441883070;
        Fri, 04 Dec 2026 19:38:03 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm1132002a91.4.2026.12.04.19.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:38:02 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 0/7] bpf: Keep the state of may_goto in a register
Date: Sat,  5 Dec 2026 03:37:54 +0000
Message-ID: <20261205033801.1046411-1-alexei.starovoitov@gmail.com>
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

may_goto cancels a prog that loops for too long. It counts iterations in
per-cpu memory that all invocations of the prog share. When one preempts
another, a loop can run forever or get cancelled too early.

Give each invocation its own state and keep it in %r11 on x86-64, in x24
on arm64 and in current on other archs. It also makes may_goto faster: two
insns on x86-64 and arm64.

  ns per iteration                        Ice Lake       Neoverse V2
                                       before   after  before   after
  empty loop                             1.81    0.29    2.15    0.48
  load and store in arena                1.44    1.15    2.15    1.21
  call of bpf_get_numa_node_id()         2.01    1.81    2.15    0.95
  may_goto in callback of bpf_loop()     2.61    2.02    2.74    2.17
  call of a subprog with may_goto        3.49    1.99    4.30    2.15
  the same in a prog with a tail call    2.99    4.28    4.30    4.40

Progs with tail calls pass the state to subprogs through current, which is
slower. freplace of a subprog of a prog with may_goto is now refused.

Alexei Starovoitov (7):
  selftests/bpf: Don't depend on the expansion of may_goto
  selftests/bpf: Wait longer in parallel tests of libarena
  bpf: Keep the state of may_goto per invocation
  bpf, x86: Keep the state of may_goto in %r11
  bpf, arm64: Keep the state of may_goto in x24
  bpf: Keep the state of may_goto in the task on other archs
  selftests/bpf: Test may_goto state across calls and clobbers of %r11

 arch/arm64/net/bpf_jit_comp.c                 | 203 ++++++--
 arch/arm64/net/bpf_timed_may_goto.S           |  20 +-
 arch/loongarch/net/bpf_timed_may_goto.S       |   9 +-
 arch/powerpc/net/bpf_timed_may_goto.S         |  10 +-
 arch/riscv/net/bpf_timed_may_goto.S           |   8 +-
 arch/s390/net/bpf_timed_may_goto.S            |   2 +-
 arch/x86/net/bpf_jit_comp.c                   | 362 ++++++++++++---
 arch/x86/net/bpf_timed_may_goto.S             |  17 +-
 include/linux/bpf.h                           |   6 +-
 include/linux/bpf_verifier.h                  |   9 +
 include/linux/filter.h                        |  74 ++-
 include/linux/sched.h                         |   2 +
 kernel/bpf/arena.c                            |   1 +
 kernel/bpf/core.c                             |  78 +---
 kernel/bpf/disasm.c                           |  15 +
 kernel/bpf/fixups.c                           | 432 +++++++++++++-----
 kernel/bpf/helpers.c                          |  18 +-
 kernel/bpf/rqspinlock.c                       |   2 +
 kernel/bpf/stream.c                           |   5 +-
 kernel/bpf/verifier.c                         |  19 +
 .../selftests/test_parallel_bitmap.bpf.c      |   2 +-
 .../selftests/test_parallel_spmc.bpf.c        |   2 +-
 .../selftests/bpf/prog_tests/patch_list.c     |   9 +-
 .../selftests/bpf/prog_tests/share_subprogs.c |   9 +-
 .../selftests/bpf/prog_tests/timed_may_goto.c |  71 ++-
 .../selftests/bpf/progs/timed_may_goto.c      |  96 +++-
 .../selftests/bpf/progs/timed_may_goto_ext.c  |  18 +
 .../selftests/bpf/progs/timed_may_goto_user.c |  53 ++-
 .../bpf/progs/verifier_arena_stack.c          |   6 +-
 .../bpf/progs/verifier_bpf_fastcall.c         |  70 +--
 .../selftests/bpf/progs/verifier_budget.c     |  18 +-
 .../selftests/bpf/progs/verifier_loop_walk.c  |   2 +-
 .../selftests/bpf/progs/verifier_may_goto_1.c |  83 +++-
 .../selftests/bpf/progs/verifier_passes.c     |   2 +-
 .../selftests/bpf/progs/verifier_patch_list.c | 117 +++--
 .../selftests/bpf/progs/verifier_trip_count.c |   2 +
 36 files changed, 1340 insertions(+), 512 deletions(-)

-- 
2.55.0

