Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170603;
	b=VWvm3vCrmoqKUM9ydkH80mab7XiZVdogYFOQ3tt9lj7EeqhN7xgZPgAYE8nRbB134IYl
	 y3DIyJpQB+yHJcnhxWU9cJFZRxmvjgtRjsvo0w25T+Aj/87p/3cVYkqI2Fc9ee9ovK8KK
	 ewA573QJj+sDiT4swXvUZSANN7K/ULYprZe4T9FbAy5knhYx0osIUv6v9nfoL3TpA/eDw
	 JKwS9rzci8EnKbpNY5ULvXas4q2u8v3GxKcAEgVz2ot6B5BkqfyzP1uAS6qznJWP0mqBE
	 vvM3jugb0naj6mXJd7uFFK5pkc4AjDk5B2zDm3+4SkZWkb6gOb/buplUTj4JDCgu6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ETHMNCGnh7Yyl1PiNqz/oIiZUGIGXJs8VB6L9no+YhE=;
	b=tv45AfxbVZj3svFzEN2WTbaEtofLa0m477S91y9nu2M9qAbF/kg59N2ospDn2PAfmYIQ
	 SIy9t8g8AJuLuy4Ugxekb6guOIFgeQoyiN/gM2zP6ZDBl/xEW9CbBos3o1bWCDQoQ9ODK
	 TwZJ3wSDYMg+KZ5zWdJzeWSybrzrB74KhfLQNsJ+bIbF8q47k7RLj+8bIHHbZ4oNKGzs6
	 clZQjUrj2xdu+CxeMX9x7jnWWc+IZLPLApeF02iz01A3cbNlfmsY5FiPncwf6bXQfGUG6
	 nvYxWLMdzuNf/Bmw+2XQ8pqZO//xfSmDHu+lla8VxwqHube/p+ZdSVoWizkkUAmeGUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=og6421Fy;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F43606A320
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F43606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=og6421Fy
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5819697b3a.0
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170602; x=1796775402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ETHMNCGnh7Yyl1PiNqz/oIiZUGIGXJs8VB6L9no+YhE=;
        b=og6421Fy4g1m0Xmq0Tg03HijBStRkSYMthvOH+EOh69YcdNYNWGb2NTfOFU/M4IODi
         pspsZenOJt8ROpKnCcCNGc/xEVGLyB+bvSLxVEWJlPG+2H50LdLAIV/rpxaHahhB8cEf
         e+Re4ebK7XxQ+D3MM+AFVHTmEa92ZXW7FPhSQ6Je/m6t0N5MWfxweOQxkbxjhL/V91G6
         xlaCvnMpB2T+xzK0GUkC+uUv9htrR3t9ve+yS/LWbOtN+VtCsfS2KoXzAC8JNRBg0d2K
         GxCN3Mo8aFAc03+I5vq+oQbH2xlnpaweK6Rz+7PJwIwS32SST2K0+buKGutqCFcvaghH
         zeRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170602; x=1796775402;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ETHMNCGnh7Yyl1PiNqz/oIiZUGIGXJs8VB6L9no+YhE=;
        b=F+oMVehlOrgOnTU8R63qHp5DSDyFHQEIHEBYQ6EdRMEJsYcg0IE1T7YyZKdeywf7Ju
         5tZITJmd53sCcrL6WxXqFT12MfllUF4j97lLFAWn/PVB20LSD7QCdqnw4PZzwY6Fxswr
         h7Xg0GChzyLsyocsV/TJNWDC06pXZUg3vle8DSq/xmCJr6iVeKkpLZMUwANCj5Mkwluv
         gD+y2ranC3+duGGNiFtZczGnwgs3pcZKrHjR6mNkw35CAOI3+Ew7vWSe2KYztuvrsrKm
         FKDsaxe6I0okqKS3a2XBIU9L+sOt0o6H4FhFyq14HaFr84/U+Wl3iyw1BR7XJnpk9ky6
         h4mQ==
X-Gm-Message-State: APuU4Z9NOIIopF1zfCUA7gwv/LZq6LThHTMyFj6j5uhlvgZUddsnb12y
	W0R88ZHsKrZw6mOHJsoM9+tM1+SjbeceAhkwir9oYYpMVQYjusyxtjXaIfLU7w==
X-Gm-Gg: AZFdTZfh97175pe9euBSJ/eZqW8eIespwJ+YOqxcBsmC9ZDzh7r+B0PP1oUPXtyKcbm
	N67aoLUMAWL2o5hgN0jKqJOExFzxeK+QshyL6BB43zBIbE43frnSh/fSkKTRhVG0v4OXEo0e3Q4
	q9oqrw7yjzMuMGfEfN5Su01DGWX/H43MiMTZCpDFttOsi47I/p/flagOtTPnluF4FEGqNRg/8ep
	UCRC1jm70ejLLi+05SI5B0aWFA9XK0g/yOGbDtGaJyCqxZWtv3s3v2KcDCWa4U0SYMRuV9DHwAm
	rHKal8V6pWw82UEzP37YoLD4ZkFKYDs6nXKJmv8LLFRe+Ag+5XWqKgfSxMF5SIhZVVHRNAaSz/H
	5e+YbRSTm4AVov4OdkWSgIPE2zsEyB1lxJtZGVCYhH5JSTSrpIRa5Wgvp/7DMJGsdE1PtZnkPWt
	nEy5zUlZveVurLJBiD5AJZQyWg3OHJszCCcWwwXQQuw96dvPLVxyT3TcabPbous2WLOvKgqcPIo
	/SY8DME6lzHFInlTWpMdC/nVhcUFVnWRlIFg2Mse5LQZ0C6LgGWkGJzFtqGHJ4S8yYJ/9fKKIJq
	E6SOaRRslFLC4W6bnQ8XEZeMes9vw3qdMlqaHnnDVuj+EMZbg+XF6n5JWOJ+rqwIinAvt/Kib+f
	yZznUBWsaz0wnBSQ4kEXNARgpu+Ikv+SEevnQ5auToRbVu3s8y0Zosibv/EkZFVUFx1ocPfcV+w
	==
X-Received: by 2002:a05:6300:218b:b0:3e2:2a4b:1bfb with SMTP id adf61e73a8af0-400add57df0mr32138786637.29.1796170601685;
        Tue, 01 Dec 2026 16:16:41 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cff4c1asm20749020a12.15.2026.12.01.16.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:16:41 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 0/6] bpf: Share subprogs between programs
Date: Wed,  2 Dec 2026 00:16:33 +0000
Message-ID: <20261202001639.2301557-1-alexei.starovoitov@gmail.com>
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

A scheduler or a datapath is many programs that call the same functions.
Each program gets a copy of them, so they are verified and JITed N times.
Load such programs together, with one copy.

  before                           after

  prog1: main1 | f | g             entry1: main1 --+
  prog2: main2 | f | g             entry2: main2 --+--> owner: f | g
  prog3: main3 | f | g             entry3: main3 --+

  3 x BPF_PROG_LOAD, 3 fds         1 x BPF_PROG_LOAD, 3 fds

An entry is a program with its own fd, id, name, stats and streams. It's
attached, pinned and closed like any other program. The owner has the code
and goes away with the last entry.

libbpf does it by default for programs of one type and attach type, or of
one struct_ops map, that call the same functions. It makes copies when the
kernel has no entries or rejects the load. Light skeletons, signed or not,
do the same.
It works on JITs that support bpf_throw(). Tracing, LSM and extension
programs, and programs with tail calls keep their copies. See patch 2 for
the full list.

32 tc programs that call the same 65 global functions:

                insns   verified   x86-64 code     load
  copies      1056831     991295   4547452 bytes   1.15 s
  one copy      33118      31070    143034 bytes   0.08 s

sched_ext schedulers:

                        x86-64 code, bytes     verified insns
              progs     copies    shared       copies   shared
  scx_qmap       26     106139     48249        36855    36855
  scx_lavd       36     115018     66090        51788    54599
  scx_rusty      14      40451     24870        12707    12707
  scx_chaos      24      74870     55777        16325    16368
  scx_p2dq       23      55318     47068        12543    12543
  scx_layered    24      58401     52662        26795    26626

One copy takes less cache. 32 pairs of tasks ping-pong over pipes on
8 cpus. To evict the scheduler from the caches each task jumps through
1 MB or 2 MB of code per message, L2 is 1 MB. For hot cache it spins as
long as 1 MB takes. run_time_ns of all struct_ops programs per round trip,
copies -> shared:

              hot cache            1 MB of code         2 MB of code
  scx_lavd    2326 -> 2332  0 %    2940 -> 2812 -4 %    10075 -> 9133 -9 %
  scx_rusty   1476 -> 1469  0 %    1741 -> 1731 -1 %     5936 -> 5530 -7 %
  scx_p2dq    2014 -> 2006  0 %    2354 -> 2308 -2 %     7054 -> 6551 -7 %

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (6):
  bpf: Prepare for many main programs in one load
  bpf: Check many main programs in one set of insns
  bpf: Take entries at BPF_PROG_LOAD
  libbpf, bpftool: Share subprogs between programs
  libbpf: Share subprogs in light skeletons
  selftests/bpf: Test programs that share subprogs

 Documentation/bpf/verifier.rst                |  91 +++-
 include/linux/bpf.h                           |  87 ++--
 include/linux/bpf_verifier.h                  |  40 +-
 include/uapi/linux/bpf.h                      |  32 +-
 kernel/bpf/arena.c                            |   2 +-
 kernel/bpf/bpf_struct_ops.c                   |  64 ++-
 kernel/bpf/btf.c                              |  10 +-
 kernel/bpf/cfg.c                              |   8 +-
 kernel/bpf/core.c                             |  50 +-
 kernel/bpf/failing_path.c                     |   6 +-
 kernel/bpf/fixups.c                           | 113 +++--
 kernel/bpf/flow.c                             |  54 ++-
 kernel/bpf/precision.c                        |   2 +
 kernel/bpf/stream.c                           |  33 +-
 kernel/bpf/syscall.c                          | 302 ++++++++++--
 kernel/bpf/verifier.c                         | 435 ++++++++++++++++--
 kernel/events/core.c                          |   4 +
 kernel/sched/ext/ext.c                        |   2 +-
 net/ipv4/bpf_tcp_ops.c                        |   3 +-
 tools/bpf/bpftool/cfg.c                       |   4 +
 tools/bpf/bpftool/common.c                    |  26 +-
 tools/bpf/bpftool/prog.c                      |  37 ++
 tools/include/uapi/linux/bpf.h                |  32 +-
 tools/lib/bpf/bpf.c                           |  40 +-
 tools/lib/bpf/bpf.h                           |   9 +-
 tools/lib/bpf/bpf_gen_internal.h              |   3 +-
 tools/lib/bpf/gen_loader.c                    |  83 +++-
 tools/lib/bpf/libbpf.c                        | 341 ++++++++++++--
 tools/testing/selftests/bpf/Makefile.skel     |   2 +-
 .../selftests/bpf/prog_tests/bpf_attr_size.c  |   2 +-
 .../selftests/bpf/prog_tests/call_rcu.c       |   2 +-
 .../selftests/bpf/prog_tests/share_subprogs.c | 134 ++++++
 .../selftests/bpf/prog_tests/unwind_attach.c  |   4 +-
 .../selftests/bpf/progs/pro_epilogue.c        |   4 +-
 .../selftests/bpf/progs/share_subprogs.c      | 143 ++++++
 .../bpf/progs/share_subprogs_signed.c         |  87 ++++
 36 files changed, 2023 insertions(+), 268 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/share_subprogs.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs_signed.c


base-commit: ac69c149f965b55e85798e516cb66e2bceb63f00
-- 
2.55.0

