Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669967;
	b=zAoAs5bxnU4xguBiO3cXnVwAjPZCJ35r1n9agIfmh9rULxZeIVKShqUkdhFz0UAKffs2
	 1LiStvEBOEEs3H1IMYIezpab2xVFn2pFWjtc2/KPrnXQrcKXsqT5YeBITemZEstpG1A1n
	 Uu4DZDfEWZBSO49O1fAEayJ1obqDLhw0Sc+U0xUf9GI6ECSUCAVjtl0ApxJAR6mxdkahL
	 ShD/ajPh71825nRMqx8+YT09MKbSKTN13sugwHjHc0IlbakRgXkYqndUCpBFmeJzOidbG
	 jijmqc4aNq0MkoELxo5Wjn/oT3aNRVu5T2+BLHXmDdkYVqbvP0bleTnzRw9x3BbWlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669967;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pXenAbCGGTrGNcGxtgapxdoAuhGFVgjiDeV6y0vPYRk=;
	b=Vri5xo5hpT+jwLPDeeB2bi3Y799i3hW5BT8Bzu8W1SEizAuaqkNF6ebRVIc3kWq54yjF
	 eS3X092wmZoa+9gYPAZEkyh8VS82WoYzqKjDwFsjAcya8E22/zJcbeXgpU4oVxB8Stpcr
	 lWw7yT7Xi2h6SMdRHqbz3yiw59WA91Mwl/pTrbegEv9VrcpHdBacJjEFeW5HaGpi/j46+
	 p3q0QnNYO+yY5qEx/fppKYaE0Q3NSC0o44J9KV8VjllfTj5Ea6I83wwV+6QzlL22MsO1m
	 NXrnUfCe53JlJVgwLXp2E8VOT0L6nR2eZ9GZ495i+5tc1IvyKdvTr99YpgxnReElgCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SyG2cXpQ;
	arc=none smtp.remote-ip=91.218.175.194
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08399606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 18:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08399606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SyG2cXpQ
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lsarOdX5sHCZaB67WF/lfxhqO6A1jACRXBDXlGsCPao=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796669964; v=1; x=1797274764;
 b=SyG2cXpQhW/H1RR8aOVvVW3S9PpKnC9ErdI4nDN8fS/kyazhYhJeOzEVoRG5QBlCWla3ItN1
 +E3cs9rE/k0pswEcY2IUQGfFY9jeru4X8W48SDAgXCwnfDw+YrsrcArjTH1aZRLklRIWNdg/kD5
 8B2fzRDFPZ+PJQk0elEwWPcc=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9ecf40cba93e0af8;
	Mon, 07 Dec 2026 18:59:24 +0000
X-Mizu-Trace-ID: 9ecf40cba93e0af8
X-Migadu-Flow: FLOW_OUT
From: Yonghong Song <yonghong.song@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	kernel-team@fb.com,
	Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v3 0/2] libbpf: Poison an ALU relocation whose value does not fit in the imm
Date: Mon,  7 Dec 2026 10:59:12 -0800
Message-ID: <20261207185912.26513-1-yonghong.song@linux.dev>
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

 tools/lib/bpf/relo_core.c                     | 19 ++++++++
 .../selftests/bpf/prog_tests/core_reloc_raw.c | 43 +++++++++++++++++++
 2 files changed, 62 insertions(+)

-- 
2.53.1-Meta

