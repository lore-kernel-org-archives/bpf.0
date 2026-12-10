Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871726;
	b=zRbd9nWEMjAYjVjZjDQI+YfolRUs5cRdWiK9VsMg6kSFWpxM2OOxfUFf+ipJNNVQHjj6
	 e8B2VO/PdbiwBLMUGVd9O9BSCT7m7Kx/vX67VrcJkreFyACt3CjCv7Xo8EzNuhKRed8F9
	 VfvpZ7ql2JxzGYtp7yIuOPAey/G9Am/k2tT5jQvCMycXe9PjKS5FAkp3Cw9ww7bvnUt4p
	 noU7JEIDPMRnk5I561eoW0yl+tkQTBsZnTQ+o2Er7zV9gXGiMI9wGlL1DaXp8Y5tQn2of
	 cQNvyUu2tfNa9I0uYILxZZ5Fgokne2jXz0nHAwyjTSJPEdcPetRz1hZrVWli43c7iBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871726;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6jHVGyfK36cZ4AlrH+8rJWg07YBx10FYzBQLsdewaNw=;
	b=mVArahDYH2M47t4PdoYU2V5K8AVxC8P1YuTCYb2hQ0A+CVBYktLcE+SaT4n4KpFcP0T2
	 7N7JLRN+1McKuXyY1NFqhb7opby5CVVChL1IVtWxwvCA99kYqpDHt9Ss3uzLxn/0R6RtH
	 1SiWsUCmUKGzxZHUugRc875/2Ew8qHlU8EsBpk4xHtIoZxtYW5qWY8hsIF9wUSb5Bn+vm
	 5iygPswDRdohNMSs6bfr7FZPPeLIr7UI1mQ9cvWBiVijDcZXDC4tNvpIam5E4FJ12BJqQ
	 x/VoMzvUn8kY2s+u/y+O9rK/7vuaT1fZ3EZEdDVVjui528CwfHVecnxrQb5QIDwJ8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u5rjk61L;
	arc=none smtp.remote-ip=91.218.175.101
Received: from mta0.migadu.com (out-101.mta0.migadu.com [91.218.175.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6955606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6955606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u5rjk61L
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OAerd2UncegI1445R/GAxYPNeNEiRoQDn+8bqhOri5c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796871722; v=1; x=1797476522;
 b=u5rjk61LA+Bm/7UbyutsGDulnMIAqdkTj+mKNutx2VIMNqoYcwaPF1x3UmjveoRqzMihfFFc
 SFcpsk7vaTteLrazwPUufrBssahRk5aetuChPWFb0l9aDci4VrLplZeu3ul4NwvE8rEuoPNL6qQ
 lJDgkeqa4dxa0b66My1p9eeo=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 09198cc37af3fe07;
	Thu, 10 Dec 2026 03:02:02 +0000
X-Mizu-Trace-ID: 09198cc37af3fe07
X-Migadu-Flow: FLOW_OUT
From: Yonghong Song <yonghong.song@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	kernel-team@fb.com,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>
Subject: [PATCH bpf-next v4 1/2] libbpf: Poison an ALU relocation whose value does not fit in the imm
Date: Wed,  9 Dec 2026 19:01:51 -0800
Message-ID: <20261210030151.45107-1-yonghong.song@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210030132.45016-1-yonghong.song@linux.dev>
References: <20261210030132.45016-1-yonghong.song@linux.dev>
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

For a relocation of an ALU or ALU64 instruction, libbpf patches the imm
with the low 32 bits of the target value, without checking whether the
value fits.

This has been fine because the values patched into an imm are small:
field offsets and sizes, bit shifts and type sizes. An enum value
relocation always came with a ld_imm64, from
__builtin_preserve_enum_value(), e.g., through bpf_core_enum_value(),
which uses all 64 bits of the value.

Clang now accepts the preserve_access_index attribute on an enum [1].
Each reference to an enumerator of such an enum is relocated, and the
relocated value is converted to the type of the enumerator, normally
int. With the llvm change [2], clang loads the value of an enumerator
of a type of at most 32 bits with a mov:

  enum E { N = 10 } __attribute__((preserve_access_index));
  enum U { M = 0x80000000 } __attribute__((preserve_access_index));

  long f2(void) { return N; }
  unsigned long f3(void) { return M; }

is compiled to:

  f2:
    r0 = 0xa             /* CO-RE <enumval_value> enum E::N */
    exit
  f3:
    w0 = 0x80000000      /* CO-RE <enumval_value> enum U::M */
    exit

ALU64 sign-extends the imm and ALU zero-extends it, so the instruction
class tells which target values the program gets right. If N is
0x100000000 or 0x80000000 in the kernel, or M is 0x100000000, the
program would load and silently use a wrong value. Poison the
instruction instead, as is done when the enumerator does not exist in
the target, and warn:

  libbpf: prog 'f2': relo #0: insn #0 (ALU/ALU64)
          value out of range: 0x100000000

  [1] https://github.com/llvm/llvm-project/pull/232498
  [2] https://github.com/llvm/llvm-project/pull/246702

Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Signed-off-by: Yonghong Song <yonghong.song@linux.dev>
---
 tools/lib/bpf/relo_core.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index b54227faf670..5ac4cbcfa2ff 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1031,6 +1031,14 @@ static int insn_bytes_to_bpf_size(__u32 sz)
 	}
 }
 
+/* ALU zero-extends imm, ALU64 sign-extends it */
+static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
+{
+	if (BPF_CLASS(insn->code) == BPF_ALU)
+		return val == (__u32)val;
+	return (__s64)val == (__s32)val;
+}
+
 /*
  * Patch relocatable BPF instruction.
  *
@@ -1074,6 +1082,11 @@ int bpf_core_patch_insn(const char *prog_name, struct bpf_insn *insn,
 				(unsigned long long)new_val);
 			return -EINVAL;
 		}
+		if (!insn_imm_fits(insn, new_val)) {
+			pr_warn("prog '%s': relo #%d: insn #%d (ALU/ALU64) value out of range: 0x%llx\n",
+				prog_name, relo_idx, insn_idx, (unsigned long long)new_val);
+			return bpf_core_poison_insn(prog_name, relo_idx, insn, insn_idx);
+		}
 		orig_val = insn->imm;
 		insn->imm = new_val;
 		pr_debug("prog '%s': relo #%d: patched insn #%d (ALU/ALU64) imm %llu -> %llu\n",
-- 
2.53.1-Meta

