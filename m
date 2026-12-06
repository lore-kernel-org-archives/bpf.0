Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581853;
	b=2TEZi4rr77mKJtRR6fQvgKB/e6sSLsVwSKcl8teAxE9wipomKmr0iioCgWjC2ag9z6qm
	 dKgSnoQcRNDNRGz60fAC94pJV018/MqpPRIAA+ylsGhrLiQAwJkEacwFbHLdBVWpavTYK
	 ujYyJUyl1GEbE6WVztZsIJG+hCnRj6zmQWTerG+3QRt4KL6+JcaFnS3PEvaGtscH8jtxX
	 2C+DLyLsJRxWGoQuK/XnB3752OnTUs0tBGyEsg5i663VRBw7+Lo3oYLHgLZUhJR+tY6mL
	 kyk/DbZZkh8r4fK7PJQM63skuVjfYj7eSHVue80pVbbAd5IpI1DO9Kq+lvUkbmxrF4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581853;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f0a4rvwWhTLBNuxHCTejGaG0krv8f2ZvebymFQr2B4E=;
	b=hfA+YqVYvktV81pItYXIZ7kno+oSq/W901hHnAjJQQvwstacC3hrHE8QQnRcih3OVVPU
	 0nvwF7J3P2coV8tp4sPVJgu8QSIRON/W1WG6kCqzo2WgVon15BQZYv9LC2JBfUBNNu4Yg
	 AXNSHE6xAqlzzPNdh06sEwPUNd+lngPmx5VWN3Z2qJeZlxbsu/6UvfmWhxSM+Z94X4ue2
	 ZEtUP2NBSURaZK9aKF++cd2w5tsu2W9geFwxOZGzt2xdqPrOJrUuCHLRWtNrs4uv23TuH
	 2+6odkYj3xTtpoJTcj5Fj8UVLCKsHEHAHbE44xDGCC4HRblXfFs8aXduIOM20AkbvKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fKLNE4+B;
	arc=none smtp.remote-ip=95.215.58.83
Received: from mta1.migadu.com (out-83.mta1.migadu.com [95.215.58.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF27606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 18:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fKLNE4+B
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ScqjrMm9k6eFCdl+Gmv15f3odz01F5U1ITl2eO4vW6c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796581851; v=1; x=1797186651;
 b=fKLNE4+BDL7mXiiEf0lo+5whlL1ugKpmY3MJdAKFuc5vsAYmJxh0icm7rXup6mWWCKiB77dE
 l4qEup3HgMmWRyO1gR9wC4Q7VW6O4WmjQ+mqbkjSSk1WTcZuLmjYylMc5sYFvT4KrJCnVmkUhI4
 UY4sh7AmstnBNf3SCqcjUlRI=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fbe5a22d226fbc57;
	Sun, 06 Dec 2026 18:30:51 +0000
X-Mizu-Trace-ID: fbe5a22d226fbc57
X-Migadu-Flow: FLOW_OUT
From: Yonghong Song <yonghong.song@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	kernel-team@fb.com,
	Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v2 1/3] libbpf: Poison an ALU relocation whose value does not fit in the imm
Date: Sun,  6 Dec 2026 10:30:46 -0800
Message-ID: <20261206183046.35522-1-yonghong.song@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261206183026.35420-1-yonghong.song@linux.dev>
References: <20261206183026.35420-1-yonghong.song@linux.dev>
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

  libbpf: prog 'test_core_enumval_pai': relo #1: insn #4 (ALU/ALU64)
          value out of range: 0x200000000

BTF of a kernel before v6.0 has no sign of an enum, so a negative value
reads as unsigned, e.g., -1 as 0xffffffff. When bit 31 of the local
value is set, accept both forms, so an int enumerator -1 gets -1 from
0xffffffff.

  [1] https://github.com/llvm/llvm-project/pull/232498
  [2] https://github.com/llvm/llvm-project/pull/246702

Signed-off-by: Yonghong Song <yonghong.song@linux.dev>
---
 tools/lib/bpf/relo_core.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index b54227faf670..b2c863294d56 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1031,6 +1031,20 @@ static int insn_bytes_to_bpf_size(__u32 sz)
 	}
 }
 
+/*
+ * ALU zero-extends imm, ALU64 sign-extends it. BTF before v6.0 has no sign of
+ * an enum, so accept both forms when bit 31 of the local value is set.
+ */
+static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
+{
+	bool zext = val == (__u32)val;
+	bool sext = (__s64)val == (__s32)val;
+
+	if (insn->imm < 0)
+		return zext || sext;
+	return BPF_CLASS(insn->code) == BPF_ALU ? zext : sext;
+}
+
 /*
  * Patch relocatable BPF instruction.
  *
@@ -1074,6 +1088,11 @@ int bpf_core_patch_insn(const char *prog_name, struct bpf_insn *insn,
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

