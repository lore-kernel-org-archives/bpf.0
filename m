Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246867;
	b=VdMe/G7+edXcp6eHaP908ZdxeLuSnz+YvNw/39pbrGOdBLMuzcU6rq7hcFomtOQbr52G
	 eDzg1H+g21HrAxAP6QU3wCIBnyjljmcpjZpB6FP5UboLBJ3YiDk9dKrn+RKwmMw670BxI
	 xVQOqxxTEgWnA08RH7iYBETE1SOBbUSvpbznPmwBSn4U6FNyPw+iC04+/c7ID1mNFZ+cN
	 8e/MfaxRB9EUy8JmmOQpCAk4vHdqUicTcn4psupRNjGadDoLDseG7V1Cy1841ePPufNUb
	 h+pe1oR5U/SRDfV3uwsCY8VKyioo1crdaghnbMBB72j8zMG1JuiBGjRdwA2IbIcJVcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uDy369oOQOs9mXrrck6A0WnwZQYHcfnhazFk5PKBjZs=;
	b=xnt8UoiW2KTusCcpEwo+c2KnUuy+wHCFKaxE/8pR+vRYCTwRt/PqvMuLPRfmYZmdLVJd
	 rhSX5jEleFOa2Y90hjcMja0nBLGWOzLOSbu6lSoT77YNrAhJjCCKaAbG1j0lJSpU52RZ8
	 ITGjhsK70Qso0HDa2bN6Yrl7PpeHbZrEkOMiSeTDqLOcAfDivj+EXo4L0aKzvBdGxUjh6
	 MzfuIjnvJMjnWCfNWopHtlkUU0tXBKEcIY8UuKaQVFbuuJn5afeKCch4ppG7x6sH+LA3E
	 vFWHt+RS+xBI8au/tI6lCc4LqS0Krip0qwwNzKd1BMgtP59dseL04UuAk7hU/T1dLIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icE+b9yB;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EF9606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EF9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icE+b9yB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso2103715ad.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 13:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246866; x=1796851666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uDy369oOQOs9mXrrck6A0WnwZQYHcfnhazFk5PKBjZs=;
        b=icE+b9yBzY/rNKDLTu2ASs8ow3v2g58G6yxwCNiwRstJ1e0u2enqZRfpQjaQaITnMp
         YcM++3KnDtQJoyCpLq9tfLeQuK1jwl/HtJmgbdYhKj9gKNvtAgZQCBxHQaMHikkbNwGh
         LCVztYzEB3goJxqPyGxD/Ha9igHsq3EdpVPFc5SogzapUk814i29/xwUhIpqmlalWY/N
         2w4XdKgwpagpQ7jfL4tc7fofQ0P1lMIJPkci50+4m8qwKeVcz8UDdUtdg5eycQbnfVnt
         wyUDqTxvcQ+EfUvHds24Lg1zRpmXZmkLNy9DAbpV4vbK4jmVPnizvJFpl2z/qxK5G8Wv
         mMeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246866; x=1796851666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uDy369oOQOs9mXrrck6A0WnwZQYHcfnhazFk5PKBjZs=;
        b=CoON0r+khS3sUPhdm/Q6yNrKViKQ4KJ7OSPczKJMXgsOoY6QBdgUxrqVMKZHhGokJO
         AW8H23qed4cR0wVIuWeC0HmNcbuoWxr8OqyX41GMlzFu2JsnfdH48QgSZ2FRCq1M2ypA
         4rad+J04OsELrM68NtI/nUSJcPdRJGjYfvWCdK1hafxKXsyRLoqRJdXMHIKhlc+sRJMa
         e5e7U/r7mDXA2BLagHkNoBpCVC0QekmJ0qyiRPjxW7fqx8yOBuMrP3K8JKwU03rYF/z9
         /ode1XvrusZP8KBZ/xF9cqc9umKN50wokG5AcQ8XefLHaAs5KNGwOYmCnxrmGDIvSJKL
         WTvw==
X-Gm-Message-State: APuU4Z+pmZ3h6DkyeUfdP9x2LUZytv/InVvEleU7CygGkdMBr5b+Mcvx
	pmGGECp10r1IFA0698aEJxHJjnlSqPqhEuV98HqP4lyYVUyGV20mgXrOni/yRQ==
X-Gm-Gg: AZFdTZfGf9xQMldXmYEHvO1FTLDJqTiWdppYoBLQoo9xvj8QH8EvDnlmIoxvAgGv0Z7
	xKCbyNwTjoC1FQG/0waCbq2zlvK4uYbVLTujpWKHqmxuh7xlnGxY5QdRQjH4WbVqTLaAOwuoYOB
	k67oKUMZcR8Wz5Z/Ad8uZDaILOTuBUVo2OLm//DR8ju2P5f7SdoWA6y07wygIglNVK32DyCYaMV
	I7yQvIfSu/HuLw+KtBFktv+h1TCoWM4ShCEz2ixUvRoDTB53F4AMQ11SNOOkriN7Eq+45KWcxuH
	eNjVbWiGkMo7kkUsmEc3NWAP2Ydu8i/YkbrNnZFx8MpYa0f5DSxiBmOAn36f1wC/NaEd5NbbKFJ
	U8RjYV9ULl0aEuAEZ3VB5bUwUlyxPTkm1eqBGCUqxbMzCOb2t+chzI/gHZ0V6WPXrFurGMbyQXZ
	/GwZspibCG5PxHx2yFtSm2LnvDu6VKgRK4JDj1rH1NR3qCDYrmgP4U/IYcpIBFrB5WwLicrY/bn
	QY3mUzdj/pWYSe0Zs1hnVbYuEVech0yRpqfBnXsp4KtmX2cr197uDLIJeT6S+3WloTg1T2sCyq/
	NxBS1Hbjb/Xvcwd6cTGV9FvJJ7wffkgtLYhC5dmvoftOJ6OdiHsbAFilENCrXyM05SUgKZiT0ud
	4Mo1QTH9fwayC3+WQFyxfTr/DY3jB8zGJgOQp3znsEBnxfFsamdw13KokDpilcZ4pCudfVnm0qw
	==
X-Received: by 2002:a17:903:388e:b0:2ea:1e40:624 with SMTP id d9443c01a7336-2f1970a7915mr507865ad.17.1796246865337;
        Wed, 02 Dec 2026 13:27:45 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm151427335ad.49.2026.12.02.13.27.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:27:44 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH v2 bpf-next 0/7] bpf: Share subprogs between programs
Date: Wed,  2 Dec 2026 21:27:36 +0000
Message-ID: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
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
It works on x86-64 and arm64. Tracing, LSM and extension programs, and
programs with tail calls keep their copies. See patch 2 for the full list.

32 tc programs that call the same 65 global functions:

                insns   verified   x86-64 code     load
  copies      1056831     991295   4547452 bytes   1.60 s
  one copy      33118      31070    143034 bytes   0.12 s

sched_ext schedulers:

                        x86-64 code, bytes     verified insns
              progs     copies    shared       copies   shared
  scx_qmap       26     109732     50129        36855    36855
  scx_lavd       36     118101     68345        51763    54574
  scx_rusty      14      42107     25912        12697    12697
  scx_chaos      24      76758     57123        16299    16342
  scx_p2dq       23      56888     48299        12531    12531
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

Round trips per second change from 0 % to +2.8 %, noise is 3 %.

v1 -> v2:
- Rebase on cancellations. Patch 3 is new: landing pads for many main
  programs.
- bpf_jit_supports_exceptions() is gone, use bpf_jit_supports_unwind().
- The limit on cost is for each main program, not for the load.
- libbpf shares when a log level is set too, and prints the verifier log
  of a rejected load.
- Fix the build of the selftest on s390.
v1: https://lore.kernel.org/bpf/20261202001639.2301557-1-alexei.starovoitov@gmail.com/

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (7):
  bpf: Prepare for many main programs in one load
  bpf: Check many main programs in one set of insns
  bpf: Generate landing pads for many main programs
  bpf: Take entries at BPF_PROG_LOAD
  libbpf, bpftool: Share subprogs between programs
  libbpf: Share subprogs in light skeletons
  selftests/bpf: Test programs that share subprogs

 Documentation/bpf/verifier.rst                |  47 +-
 include/linux/bpf.h                           |  89 +--
 include/linux/bpf_verifier.h                  |  55 +-
 include/uapi/linux/bpf.h                      |  32 +-
 kernel/bpf/arena.c                            |   2 +-
 kernel/bpf/bpf_struct_ops.c                   |  64 ++-
 kernel/bpf/btf.c                              |  10 +-
 kernel/bpf/cfg.c                              |   8 +-
 kernel/bpf/core.c                             |  50 +-
 kernel/bpf/failing_path.c                     |   6 +-
 kernel/bpf/fixups.c                           | 115 ++--
 kernel/bpf/flow.c                             |  48 +-
 kernel/bpf/pads.c                             |  63 ++-
 kernel/bpf/precision.c                        |   2 +
 kernel/bpf/stream.c                           |  33 +-
 kernel/bpf/syscall.c                          | 302 ++++++++--
 kernel/bpf/verifier.c                         | 534 +++++++++++++++---
 net/ipv4/bpf_tcp_ops.c                        |   3 +-
 tools/bpf/bpftool/cfg.c                       |   4 +
 tools/bpf/bpftool/common.c                    |  26 +-
 tools/bpf/bpftool/prog.c                      |  37 ++
 tools/include/uapi/linux/bpf.h                |  32 +-
 tools/lib/bpf/bpf.c                           |  40 +-
 tools/lib/bpf/bpf.h                           |   9 +-
 tools/lib/bpf/bpf_gen_internal.h              |   3 +-
 tools/lib/bpf/gen_loader.c                    |  83 ++-
 tools/lib/bpf/libbpf.c                        | 349 +++++++++++-
 tools/testing/selftests/bpf/Makefile.skel     |   2 +-
 .../selftests/bpf/prog_tests/bpf_attr_size.c  |   2 +-
 .../selftests/bpf/prog_tests/call_rcu.c       |   2 +-
 .../selftests/bpf/prog_tests/share_subprogs.c | 190 +++++++
 .../selftests/bpf/prog_tests/unwind_attach.c  |   4 +-
 .../selftests/bpf/progs/pro_epilogue.c        |   4 +-
 .../selftests/bpf/progs/share_subprogs.c      | 245 ++++++++
 .../bpf/progs/share_subprogs_arena.c          |  41 ++
 .../bpf/progs/share_subprogs_signed.c         |  87 +++
 36 files changed, 2324 insertions(+), 299 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/share_subprogs.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs_arena.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs_signed.c


base-commit: f7d8db28387ba2732c541caae20b5362b7dd5b7c
-- 
2.55.0

