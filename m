Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581842;
	b=iT5zGtnQLOls9skFhGfIGCrj0c7Thba3isRtUKHzskw0P80VW/a19tbGF+lHtso5Dpr1
	 h4Iz1A7XAxE80J8OoZI1q2lZe+Dp9uw58UHiyTgugIC7moZdIKkQ7gXFkhMwSAOfVM/9W
	 jd1i4TVlRKVZNSei4eChvbH13oUFKrhoJoAsEtLIGx5F/drFIQ2CF7jbzYvlDQ4gHgiYQ
	 NY8nAAlazCybtwIxtAF0JQsRy/bx1VF/4ijpTvnAQV0telBvC8hkKL+OBWHlPZQ0akXgz
	 cvRcZItBj782izwanPv63flAGlDma+/BbISmAyOcp7wEhgzNvVqUBmfXMPsHqj7n+sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581842;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gCVDXkrv9LjuZoiyztb3qmf4xhpkUf1Ck2kTQAG5iCc=;
	b=KqEppnEZe1PeafRxg5066JHHG7RM6CnJIYfQmD/a1RhlmUR8R2VbvUdoUcealYsraP2F
	 kwyDsIt+2EdpExy3r6Z/2qcd35BJj8jRYcLAW7nOi/2m8fJ9D4jm0/qulVogBz3oaStiJ
	 YZIfRpYRXWZyOelyI93AD7QeqakXFMxwwhQW1AgBDfzZOXTM+2ZUY+X0hKbwblzOKvtjz
	 u8FnwQ6EcARXuTrxmi2Eaz+40bdJ/4I46D2uKHnM2cxdQn8frfkl2BXU4FSqAgqa4ZQjZ
	 xdE/72vXRQoqzy2Vd4EFtyHw7uimwM0mR7Mj4d2SyZSv65Skb87IaX/kHZfWYw9FgQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hcxGWyyi;
	arc=none smtp.remote-ip=91.218.175.172
Received: from mta0.migadu.com (out-172.mta0.migadu.com [91.218.175.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCAE606A321
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 18:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFCAE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hcxGWyyi
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DSZp1+vxrKyTsxqVN0S/2Z7R7oCnokhr56fYAR9pqWY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796581840; v=1; x=1797186640;
 b=hcxGWyyi0FD6DH8qYpwM/zsgDtyV7dKc7X7pMQk6XOlDLWkaocmi2NlcVtqhby1FGUAYjvqX
 GVsawf4zZSQxKaHhQqHAmEga3bi1JY0EnWyHtMbTeJAq/7MHMxBPN5TohpuyXKO5aenUJgwEhnR
 +8yyIMH/dCArohJYLaFfL9yc=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c86ed44dbf45f1e8;
	Sun, 06 Dec 2026 18:30:39 +0000
X-Mizu-Trace-ID: c86ed44dbf45f1e8
X-Migadu-Flow: FLOW_OUT
From: Yonghong Song <yonghong.song@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	kernel-team@fb.com,
	Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v2 0/3] libbpf: Poison an ALU relocation whose value does not fit in the imm
Date: Sun,  6 Dec 2026 10:30:26 -0800
Message-ID: <20261206183026.35420-1-yonghong.song@linux.dev>
X-Mailer: git-send-email 2.53.1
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

Clang now accepts the preserve_access_index attribute on an enum [1].
Each reference to an enumerator of such an enum gets a
BPF_CORE_ENUMVAL_VALUE relocation, and the relocated value is converted
to the type of the enumerator, normally int. With the llvm change [2],
clang loads the value of an enumerator of a type of at most 32 bits with
a mov instead of a ld_imm64: ALU64 for int, which sign-extends the imm,
and ALU for unsigned int, which zero-extends it. libbpf patches the imm
with the low 32 bits of the target value without checking that it fits,
so a target value out of range, e.g., 0x100000000 for an int enumerator,
is silently truncated and the program uses a wrong value.

Patch 1 poisons an ALU relocation whose target value does not fit in the
imm, as is done for a missing enumerator, so the program is rejected
only if the instruction is reachable. bpf_core_enum_value() and 64-bit
enumerators keep the ld_imm64, which gets the 64-bit value as before.

Patch 2 tests relocations whose target values fit in the imm, also from
8-byte target enums and with negative values. Patch 3 tests target
values that do not fit, which make the load fail.

  [1] https://github.com/llvm/llvm-project/pull/232498
  [2] https://github.com/llvm/llvm-project/pull/246702

Changelog:
  v1 -> v2:
    - v1: https://lore.kernel.org/bpf/20261126175602.1882988-1-yonghong.song@linux.dev/
    - Instead of checking the target value against the type of the local
      enumerator, which also rejected bpf_core_enum_value() users, let
      clang load a 32-bit enum value with a mov [2] and check whether the
      target value fits in the imm (Alexei).
    - bpf_core_enum_value() is no longer affected, so drop the
      bpf_core_read.h comment.
    - Move the tests to a new test_core_reloc_enumval_pai.c with
      preserve_access_index enums, and drop the ___byte_unpacked and
      enum64val___err_sign cases.

Yonghong Song (3):
  libbpf: Poison an ALU relocation whose value does not fit in the imm
  selftests/bpf: Test enum value relocations within the imm range
  selftests/bpf: Test enum value relocations out of the imm range

 tools/lib/bpf/relo_core.c                     | 19 ++++
 .../selftests/bpf/prog_tests/core_reloc.c     | 53 +++++++++++
 .../progs/btf__core_reloc_enumval___enum64.c  |  3 +
 .../progs/btf__core_reloc_enumval___err_int.c |  3 +
 .../btf__core_reloc_enumval___err_too_big.c   |  3 +
 .../btf__core_reloc_enumval___err_too_small.c |  3 +
 .../btf__core_reloc_enumval___err_uint.c      |  3 +
 .../btf__core_reloc_enumval___negative.c      |  3 +
 .../selftests/bpf/progs/core_reloc_types.h    | 93 +++++++++++++++++++
 .../bpf/progs/test_core_reloc_enumval_pai.c   | 90 ++++++++++++++++++
 10 files changed, 273 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___enum64.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_int.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_big.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_too_small.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___err_uint.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf__core_reloc_enumval___negative.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_core_reloc_enumval_pai.c

-- 
2.53.1-Meta

