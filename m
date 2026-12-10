Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871708;
	b=FM4n+7tL7PA6Y3KoQTHKprp5jJRM3P7WGA4+ZsO+KdOOOKEuzl+htRNG7hV7SsMCkB5p
	 qC3nE1Xzzt1/oGksKavMkUTV9zc8qVc1NQGrz5MG9E6GRhSZCpncuGCU+isN0DBQM56sd
	 6Ty0J8xV5GZzVMB0ywryxahO3opocTpqy5AlidwUG8hkKwNSXJVAwYdlblDzdxYxkB879
	 XukhPxxHXtsW6Ysp9pvNisHhGPlx7hJiJ2IaZP1Vtken0nyp1uX9sf3CXVl5K5/nR+mWD
	 jKngs1P4f6fMMuMU+Fi5GpPb6l0Ha+7jPu6foInTpu2Wn2NqdZjhm6UGhYDtNg0jjYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871708;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P1ivjfJuu4HJWeeYfg/Hvp0+YWRJdrU2REQzg7FV13k=;
	b=mDlsy0uPXrCf05w9P2BNBKe4mm1ZElH2lPE6Hriw/q86yVlulylWgxtm1BeEQARY73IX
	 gVa9dEk7bAVzz3CZJdnFNj7/KNJGnLDVU9ZP2NtY9lxpH+hiQwdye0dQIkFNFxaHuJl+V
	 H5GXvOyEwZTZ3dx00vKb2q+AcAke+L2pTqer+pAIPxdDE3szrY1cnaXNVSXXj3B4OjPf8
	 jJAREy1CGpWhIbcwJpqe2qaWJTe5QIRaKDQf5L05yZJ64797oRu7VFa6HyIOIxg6wtYPj
	 GzniMw9XKkyaLOXjwUCYcZmWSzH/T3rJLXJV6fYlY4SSJBkaAu7DX639e1cyLQhfGug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iUCoY2LR;
	arc=none smtp.remote-ip=91.218.175.94
Received: from mta0.migadu.com (out-94.mta0.migadu.com [91.218.175.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386FD606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iUCoY2LR
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Nddlf5ZMoC2SCcAYllp+W/epHxoqw5l8KFhmkTQwsKo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871706; v=1; x=1797476506;
 b=iUCoY2LRmnvVCbb5HrBVbNJ/i1K6WTf9HpYsopXk0BT1fEaTyjK89mjfkN6/R13cQSbjQe2G
 37DIkT37l8djU71rFI8SoIsLJzGKVZy8K1bvBdJCUfaN1TzPiExOMg6H1bwfrecSra6FNI/lIkB
 ZdrlogiC//WNoL3XI36APWv4=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 38bde12c5950b8a5;
	Thu, 10 Dec 2026 03:01:46 +0000
X-Mizu-Trace-ID: 38bde12c5950b8a5
X-Migadu-Flow: FLOW_OUT
From: Yonghong Song <yonghong.song@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	kernel-team@fb.com,
	Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v4 0/2] libbpf: Poison an ALU relocation whose value does not fit in the imm
Date: Wed,  9 Dec 2026 19:01:32 -0800
Message-ID: <20261210030132.45016-1-yonghong.song@linux.dev>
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

Patch 2 relocates the imm of a 32-bit and a 64-bit mov against
enumerators in vmlinux BTF and checks which target values are patched
and which are poisoned. It loads raw instructions, so it doesn't depend
on the compiler.

  [1] https://github.com/llvm/llvm-project/pull/232498
  [2] https://github.com/llvm/llvm-project/pull/246702

Changelog:
  v3 -> v4:
    - v3: https://lore.kernel.org/bpf/20261207185912.26513-1-yonghong.song@linux.dev/
    - Drop the workaround for BTF before v6.0, which accepted both the
      zero- and sign-extended forms when bit 31 of the local value is
      set. It can cause a false out-of-range warning, and kernels before
      v6.0 with such enumerators are a low risk. Drop the two test cases
      for it (Andrii).
    - In the test, check that the program loads when the value fits and
      is poisoned when it doesn't, and stop if the BTF fails to load.
  v2 -> v3:
    - v2: https://lore.kernel.org/bpf/20261206183026.35420-1-yonghong.song@linux.dev/
    - Replace the tests of patches 2 and 3, which need a clang with [2],
      with a raw instruction test in core_reloc_raw.c that works with any
      compiler (Alexei).
    - Explain in the log of patch 1 that for BTF before v6.0, the local
      value decides whether 0xffffffff is -1 (Alexei).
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

Yonghong Song (2):
  libbpf: Poison an ALU relocation whose value does not fit in the imm
  selftests/bpf: Test enum value relocations of an ALU imm

 tools/lib/bpf/relo_core.c                     | 13 +++++
 .../selftests/bpf/prog_tests/core_reloc_raw.c | 49 +++++++++++++++++++
 2 files changed, 62 insertions(+)

-- 
2.53.1-Meta

