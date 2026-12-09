Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842173;
	b=X9KGeMTLssh/h7KFtZbR+2bHYNulgyCZwtlDDSuNNjYP2cGvg/blHLeJZRBoxYTcv9KC
	 fir7S3UBJ8Tl31zjyYDYF8uxk0gJJ7vUI4+DDxF/dZXxbBqVsGQnl3C3tK6tWC3dbpMcm
	 wR1kZA7Ud98dQlwDWncgCJpSP1+wQSDilLi1KjBxvMd3UtgIQDjxo5KlcO1xn/RLojP4E
	 8QZ6QAvBugAPFcGByQEd75UOMpiJqPNsbODUvGocrkFP2A+73AzK/b38K4o6lT6fulifB
	 RsxdGKQ9BrJbna5YPw0YuWBS8OSxv+ow4FFRrtiVkR/qMbZNXp+1Q8s5ogzbro5pdeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842173;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aMom8jGmWYJtQCAdZDacYt+/sTGw0/HSvA7oQbx8jFE=;
	b=VVybdpu2d5Nq2rpCWxutu2jc2szYCsm03bFGtNx7MN4KyIdNh5qNSxmP9ll5UeXkXCWR
	 9kfcMiZR35r6JdnQqMzt3nFe9kTtq1/aGgH1OsYvdEUrwqsg24b27e57JFB+24VywAR8U
	 66dDhrjyf5x69WCO205okgrnIQujY31XaQgEV6vmO6PpU9/SIFtF2vBSUmXLn60mDSQ9V
	 rjWqhtaR+vbCl6G4mB+GfwzZVP/OFadTJuaaGY6dHsmZVQIaWDy3wnOsx9AsA1m2DTuw2
	 Z4AQh9TaRDpUgyVodohyUIXGEPPolojijt2zqJclNQKGlX42bLvl2z9wLqHDLraTEjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rJtZCxES;
	arc=none smtp.remote-ip=95.215.58.235
Received: from mta1.migadu.com (out-235.mta1.migadu.com [95.215.58.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD86606A323
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD86606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rJtZCxES
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6GusaR7Jg62IE0PAb26s6Pcw3BmOALlivSoeQJ5tDrk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796842170; v=1; x=1797446970;
 b=rJtZCxESTmA7LMqRFsBabuhdTb9UK8qOkhBmXGRi7th0/FNwefoxXfi6Nu1GiXXD9vMEIpbh
 G3mTOm6JLaFGfbanajA7fY7vopAHLLvSWBxYrMWgGaIYqab80V6FTiKgHSRAE9BIHWs5tmteAZX
 kjh+gG/nHZz885btsAR+ll64=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5dd5d2a411ab6ee;
	Wed, 09 Dec 2026 18:49:30 +0000
X-Mizu-Trace-ID: c5dd5d2a411ab6ee
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev,
	"Jose E . Marchesi" <jose.marchesi@oracle.com>,
	David Faust <david.faust@oracle.com>
Subject: [PATCH bpf-next 0/3] bpf: Use GCC's __arena keyword for the BPF arena
Date: Wed,  9 Dec 2026 10:49:11 -0800
Message-ID: <20261209184915.3323180-1-vineet.gupta@linux.dev>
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

GCC as of 2026-11-30 supports BPF arena, with commit f5701b9ae408
("bpf: support the arena address space [PR124974]") for GCC 17.
It supports this via the keyword based named address spaces vs.
clang's __attribute__((address_space(1))). To distinguish between
the two it advertises __BPF_FEATURE_ARENA vs. clang's
__BPF_FEATURE_ADDR_SPACE_CAST.

This series adapts bpf to GCC:
 - 1/3 defines __arena as the keyword in various places (libarena,
   bpf_testmod.h, bpftool)
 - 2/3 does the same in sched_ext
 - 3/3 uses GCC's __BPF_FEATURE_ARENA in tests besides clang varaint.

Tested on bpf-next a1cee05b9e57.

 - No change for clang 24 runs (In BTF, an arena kfunc pointer from
   vmlinux.h now has the "arena" type tag.)

 - GCC, test_progs-bpf_gcc. A/B testing against a compiler lacking __arena
   support.

  before: Summary: 828/8077 PASSED, 842 SKIPPED, 69/282 FAILED
  after:  Summary: 825/8100 PASSED, 813 SKIPPED, 72/289 FAILED

Verdict changes, before -> after:

  arena_data_ptrs/ptrs_and_bss               SKIP -> OK
  arena_kfunc/arena_arg_forms                SKIP -> OK
  arena_kfunc/arena_arg_mixed                SKIP -> OK
  arena_kfunc/arena_arg_subprog              SKIP -> OK
  arena_kfunc/arena_args5                    SKIP -> OK
  arena_kfunc_jit/arena_arg_jit_args5        SKIP -> OK
  arena_list                                 SKIP -> FAIL
  arena_list/arena_list_1                    SKIP -> FAIL
  arena_list/arena_list_1000                 SKIP -> FAIL
  arena_list/arena_list_1000_nonsleepable    SKIP -> FAIL
  arena_list/arena_list_1_nonsleepable       SKIP -> FAIL
  arena_race                                 SKIP -> OK
  arena_race/fault_free_realloc              SKIP -> OK
  arena_race/realloc_during_deferred_free    SKIP -> OK
  arena_race/realloc_during_free             SKIP -> OK
  arena_strsearch                            FAIL -> OK
  arena_strsearch/arena_strsearch            FAIL -> OK
  linked_externs/skel_arena                  SKIP -> OK
  plain_c_arena_htab                         OK -> FAIL
  plain_c_arena_htab/arena_htab_llvm         OK -> FAIL
  plain_c_arena_list                         OK -> FAIL
  plain_c_arena_list/arena_list_add          OK -> FAIL
  plain_c_arena_list/run                     SKIP -> FAIL
  plain_c_arena_strsearch                    SKIP -> OK
  plain_c_arena_strsearch/arena_strsearch    SKIP -> OK
  plain_c_verifier_arena_large               SKIP -> OK
  plain_c_verifier_arena_large/big_alloc2    SKIP -> OK
  verifier_arena                             OK -> FAIL
  verifier_arena/basic_alloc1                SKIP -> OK
  verifier_arena/basic_alloc1_nosleep        SKIP -> OK
  verifier_arena/basic_alloc2                SKIP -> OK
  verifier_arena/basic_alloc2_nosleep        SKIP -> OK
  verifier_arena/check_arena_arg_ret         SKIP -> FAIL
  verifier_arena_globals1                    SKIP -> OK
  verifier_arena_globals1/check_relocation   SKIP -> OK
  verifier_arena_globals1/check_reserve1     SKIP -> OK
  verifier_arena_globals2                    SKIP -> OK
  verifier_arena_globals2/check_reserve2     SKIP -> OK
  verifier_arena_large/big_alloc1            SKIP -> OK
  verifier_arena_large/big_alloc2            SKIP -> OK
  verifier_arena_large/big_alloc3            SKIP -> OK
  verifier_arena_large/big_alloc4            SKIP -> OK

verifier_loop_need/"need: an address in arena is not followed" is
compiled out before, and passes after.

24 arena subtests now pass. 23 of them were SKIP. arena_strsearch was
FAIL, because its string was a generic pointer. 8 subtests now fail.
Two of them, plain_c_arena_htab/arena_htab_llvm and
plain_c_arena_list/arena_list_add, passed before only because their
bodies are compiled out without an arena feature macro. All 8 failures
are GCC bugs:

- arena_list (4), plain_c_arena_list (2) and plain_c_arena_htab (1):
  GCC converts a null pointer to the arena without addr_space_cast, so
  the NULL path stores through a scalar:

    53: (7b) *(u64 *)(r5 +16) = r9
    R5 invalid mem access 'scalar'

- verifier_arena/check_arena_arg_ret (1): GCC drops the type tag on the
  return type of a function:

    Global function check_arena_arg_global() has unsupported return type. Only void, scalar, arena pointer, or a struct/union of scalars and arena pointers up to 16 bytes is supported.

The fixes for both go to GCC.

arena_htab, run on its own, passes before and after under clang. Under
GCC, arena_htab/arena_htab_llvm goes from SKIP to FAIL with the same
null pointer bug, and arena_htab/arena_htab_asm fails before and after.

Vineet Gupta (3):
  bpftool, selftests/bpf: Use GCC's __arena keyword for the BPF arena
  sched_ext: Use GCC's __arena keyword for the BPF arena
  selftests/bpf: Run the arena tests with GCC's __arena keyword

 .../bpf/bpftool/Documentation/bpftool-btf.rst | 11 ++++++---
 tools/bpf/bpftool/btf.c                       | 18 ++++++++++++---
 .../include/scx/bpf_arena_common.bpf.h        | 12 ++++++++++
 .../bpf/bpftool_btf_dump_sorted.expected      |  5 ++++
 .../bpf/bpftool_btf_dump_unsorted.expected    |  5 ++++
 .../bpf/libarena/include/bpf_arena_common.h   | 12 ++++++++++
 .../libarena/include/bpf_arena_spin_lock.h    |  3 ++-
 .../bpf/libarena/include/libarena/common.h    |  2 +-
 .../bpf/prog_tests/bpftool_btf_dump.c         |  6 ++---
 .../selftests/bpf/progs/arena_atomics.c       | 23 +++++++++++--------
 .../selftests/bpf/progs/arena_data_ptrs.c     |  2 +-
 .../testing/selftests/bpf/progs/arena_htab.c  |  3 ++-
 .../testing/selftests/bpf/progs/arena_kfunc.c |  2 +-
 .../testing/selftests/bpf/progs/arena_list.c  |  6 ++---
 .../testing/selftests/bpf/progs/arena_race.c  | 12 ++++++----
 .../selftests/bpf/progs/arena_spin_lock.c     |  6 +++--
 tools/testing/selftests/bpf/progs/bpf_misc.h  |  2 +-
 .../selftests/bpf/progs/linked_arena1.c       | 10 ++++----
 .../selftests/bpf/progs/linked_arena2.c       |  2 +-
 .../selftests/bpf/progs/plain_c_arena_htab.c  |  3 ++-
 .../selftests/bpf/progs/plain_c_arena_list.c  |  6 ++---
 .../selftests/bpf/progs/verifier_loop_need.c  |  2 +-
 .../selftests/bpf/test_kmods/bpf_testmod.h    |  2 ++
 23 files changed, 110 insertions(+), 45 deletions(-)

-- 
2.53.1-Meta

