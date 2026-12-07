Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612740;
	b=IzLzz4u9cUKW8ns+BwNq/JE35GHxvwLNav7jOS0pRKj+u+EhsAGDrXDlb77Yd+96UYHe
	 KQvuLBAgALRstjJKJv/R8rps3aRWuivEdpzySxAIemWUGuE8Du47Jau680dRNRH38Lfe6
	 4LuSKkJibcguCKNjN8aVZfM7OYwdr0F00V2+mXYXAnN02IOQYZz9OBslRnkwxsRtxLpG9
	 RyZKkjgzNChoeVA0Mim26A0zubs9j3WYu53ZdACfqkB8qHxvEzhQkjJb1P+zvISDBOGdi
	 4unsbeP5XgIqNi8VsNTt1I4YHtFc+TbkXR7xIZ+Dbr7MdGtcp1YfljMk0MQ2i0f5lXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I408H55XVAiPAZrh41Qe0+Hq/0TRLFFhEXmZXD1mviM=;
	b=ESLqDpvPWkFVd/TU1z962NQrFMThPZaL95oWq/Xx/SQ6Z8iLSeLTboYXBD360XSwFZ/b
	 qjsL4umoz7FfducpX58+FZQCES5T7n9hyKTj17fAVdqEhhzMfASESnOcIJW7pru/GX5BU
	 63K140zr4IWQEZM/aCRQbVz+cxV1L0IVrwNOyIRijFi3mdxiKTkjN9NpXGjFtRTc5U5LF
	 J3A1Bj0WFQJqQM/Kg6tN4/Xpg3yAC9Zei6YmaYxao+9a3d9Xj+NnjvvhXHH0BP4UDJhJk
	 hwGCLL2A1O/1ZJRqKC+vuXnOdWH0ptwCdV0jfHfWp+6Hy7R2rFdD1/7icshwySPme0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrDSQ2wi;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7066606A321
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7066606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrDSQ2wi
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1250923a91.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 19:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612739; x=1797217539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I408H55XVAiPAZrh41Qe0+Hq/0TRLFFhEXmZXD1mviM=;
        b=XrDSQ2wivednPJeFRItGVKSgzpDo08BYMU+gkifhfRDRg9Q/jIG4ckZigzzvosohVv
         UPX/96vQBuka4CPB4/XSzOF+ZjCIL6YHXN9Jr+Ymq7w+s/f+Gzp//NbzgupfgWXv1XE8
         KR3aR9ogcwtpK6PqyS1u+StYe2Ug65WLugBUxt58XHGJU6ximx8WzgtcFXfdHQqFNjSb
         LD7pYoDhT2OJtMsiLVE3AOZL0FOYcERQdDslJ4EsMsem6I2yJtMNGiqpp1OoMtD+azrD
         BF+bTvD59QqshCEpJhsEjmEsjQhS+eXbgrN72Nd/vgDv09llnHxjY9fPmWR9RAS988I8
         DZBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612739; x=1797217539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I408H55XVAiPAZrh41Qe0+Hq/0TRLFFhEXmZXD1mviM=;
        b=jWvWwFOgLacFJ8qjFdpE3jZv/rnZ4MixDFS54Qe/TBOd08EGWjijcFgw89bzVgvZVr
         XxzqYyd3muKNE6fT//kZVb4YAxnlhm+KYuuZ+622zf7bmEm7KVMDl08dxJHfuJeb5xLj
         cXu11xGipQify91PTjgYge4n/OEwkCSkGXIF0mCiPiuAxRs/1r3CkFsGkjWOb+LPsJGz
         yyVbVzpzuTWyVEv50kx/A7gOruOq0BFYjKylv9DIe49viy2/n5kLfnv9g+iFOoceY7n4
         MSA+nUXx1EuaZkaGlGGL093cWbFmCTukteIYMxTGj8EPBPvO6iXGAQXPFArxfZEZ+dMB
         Sj4A==
X-Gm-Message-State: AB4q+uEJNCz95tCp6dPvfRnMMJVGaHKVHW30ctL9r121TIqDmjh5zndB
	YICoFM29/NP21ne9stZgpIeQPQZ2Po0z7nJCV/4anl3R8IsZAFSlEcDo7mfUKg==
X-Gm-Gg: AZFdTZdtWh19ydtaAqqfgY2SwzLEncVAjdPEpOxMl7MC64YHWosvfAzVbix/IR5Adeh
	XrayEsztP9eJk1RsX1m42f8ZfJac8uTQ3Ucz5GLkZMWK7ZvvvrtgoDoVOROk+6dtQBkKnFSSe94
	xhMn0wvKari0yNupDKpCzyqARw4X7xp4diBCXpk3q3dw809lguhZ/bMdNJFsr16eXq3p4gcgPtr
	1whfnQN6mMqhchG4CZgxZ51Xi+yVsJSssPv+4c+oBmUr92tvduIGO9JsUPYs7vK7BtJsxjTl6Yd
	gkze9RujAvLfJzk38+vUqWTLMepcIjVZKa8n6PfRuQL3M4odmeCaar3p+tue0/mTuEXbJBBChWD
	0aAoWNbIATjvU7TFmxJ0oaRN+2yJWLpNqfae/lpmnvn4MQ4I9kgV76OGzsk0c7fbMQp+tg7C3Gi
	SfqN9489KJoSwBYo/Wjrva7JuvYspfrRsG2/w4cNm0vDXp3LCQ/uWKzmaohIDKvtagtXSmOhO2f
	FHC0nPGazhiUk2C5PFiR9jtgHcH5NUKwG3B64kr5WdaIjUVeqICMDGXLlRLnAVLabwiBf79GTqW
	Gy4mS8n3mSPfKbhiwZ8CFZ5v9qstv5JAjUEKHvC62MGkwKfeQKtrG2Kvlfc0XBrmed5DU0FI3jQ
	hvrkHSgmZlpEPMI8a/H4IGZqRsQR46ljzAPQXZiOsEXmJlinL3oUChpk0fto3bqTb21bFw3HzOQ
	==
X-Received: by 2002:a17:90b:5544:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b5e05d618dmr8430130a91.18.1796612738857;
        Sun, 06 Dec 2026 19:05:38 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm20061413a91.0.2026.12.06.19.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:38 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 7/7] selftests/bpf: Test JITed calls of subprogs
Date: Mon,  7 Dec 2026 03:04:54 +0000
Message-ID: <20261207030454.1522917-8-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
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

Check that a call in tail position is a jump on x86, that it stays a call
when the callee gets a pointer to the stack, and the short frame on arm64.
Check that a callback loads the arena base for the subprogs that it calls,
and that insns are not combined when there is a jump to the second one.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../selftests/bpf/prog_tests/verifier.c       |   6 +
 .../bpf/progs/verifier_jit_subprog.c          | 184 ++++++++++++++++++
 2 files changed, 190 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_jit_subprog.c

diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index c9645cfb5a7f..2a96a3fb6e62 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -77,6 +77,7 @@
 #include "verifier_iterating_callbacks.skel.h"
 #include "verifier_jeq_infer_not_null.skel.h"
 #include "verifier_jit_convergence.skel.h"
+#include "verifier_jit_subprog.skel.h"
 #include "verifier_jumps_ahead.skel.h"
 #include "verifier_kfunc_packet_access.skel.h"
 #include "verifier_kfunc_uninit.skel.h"
@@ -321,6 +322,11 @@ void serial_test_verifier_jit_inline(void)
 		run_not_blinded("verifier_jit_inline", verifier_jit_inline__elf_bytes);
 }
 
+void serial_test_verifier_jit_subprog(void)
+{
+	run_not_blinded("verifier_jit_subprog", verifier_jit_subprog__elf_bytes);
+}
+
 void test_verifier_jumps_ahead(void)          { RUN(verifier_jumps_ahead); }
 void test_verifier_kfunc_packet_access(void)  { RUN_TESTS(verifier_kfunc_packet_access); }
 void test_verifier_kfunc_uninit(void)         { RUN_TESTS(verifier_kfunc_uninit); }
diff --git a/tools/testing/selftests/bpf/progs/verifier_jit_subprog.c b/tools/testing/selftests/bpf/progs/verifier_jit_subprog.c
new file mode 100644
index 000000000000..fca989ab5132
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_jit_subprog.c
@@ -0,0 +1,184 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+#include "../../../include/linux/filter.h"
+#include "bpf_misc.h"
+
+#if defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64)
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 1);
+} arena SEC(".maps");
+
+__u64 arena_val SEC(".addr_space.1") = 42;
+unsigned long unknown_one = 1;
+unsigned long unknown_zero;
+
+#define __subprog __naked __noinline __used static unsigned long
+
+/* It overwrites r6 - r9 and the stack below the frame of its caller, and returns *r1 */
+__subprog callee(void)
+{
+	asm volatile (
+		"r6 = 6; r7 = 7; r8 = 8; r9 = 9;"
+		"*(u64 *)(r10 - 8) = r6;"
+		"*(u64 *)(r10 - 16) = r6;"
+		"r0 = *(u64 *)(r1 + 0);"
+		"exit;"
+	);
+}
+
+__subprog jumps(void)
+{
+	asm volatile (
+		"r6 = 1; r7 = 1; r8 = 1; r9 = 1;"
+		"*(u64 *)(r10 - 8) = r9;"
+		"call callee;"
+		"exit;"
+	);
+}
+
+SEC("tc")
+__description("call in tail position is a jump")
+__success __retval(10042)
+__arch_x86_64
+__jited("func #1")
+__jited("...")
+__jited("	nopl	(%rax,%rax)")
+__jited("	pushq	%rbp")
+__jited("...")
+__jited("	popq	%rbx")
+__jited("	leave")
+__jited("	jmp	0x{{.*}}")
+__arch_arm64
+__jited("func #1")
+__jited("...")
+__jited("	stp	x29, x30, [sp, #-0x40]!")
+__jited("	mov	x29, sp")
+__jited("...")
+__jited("	ldp	x29, x30, [sp], #0x40")
+__naked void tail_position(void)
+{
+	asm volatile (
+		"r6 = 1000; r7 = 2000; r8 = 3000; r9 = 4000;"
+		"*(u64 *)(r10 - 8) = 42;"
+		"r1 = r10;"
+		"r1 += -8;"
+		"call jumps;"
+		"r0 += r6; r0 += r7; r0 += r8; r0 += r9;"
+		"exit;"
+		::: __clobber_all
+	);
+}
+
+__subprog passes_fp(void)
+{
+	asm volatile ("*(u64 *)(r10 - 8) = 42; r1 = r10; r1 += -8; call callee; exit;");
+}
+
+SEC("tc")
+__description("call in tail position gets a pointer to the stack")
+__success __retval(42)
+__arch_x86_64
+__jited("func #1")
+__jited("...")
+__jited("	callq	0x{{.*}}")
+__jited("	leave")
+__arch_arm64
+__naked void tail_position_fp(void)
+{
+	asm volatile ("call passes_fp; exit;" ::: __clobber_all);
+}
+
+__subprog load_arena(void)
+{
+	asm volatile (
+		"r1 = %[arena_val] ll;"
+		".8byte %[cast];" /* r1 = addr_space_cast(r1, 0, 1) */
+		"r0 = *(u64 *)(r1 + 0);"
+		"exit;"
+		:
+		: __imm_addr(arena_val),
+		  __imm_insn(cast, BPF_RAW_INSN(BPF_ALU64 | BPF_MOV | BPF_X, BPF_REG_1, BPF_REG_1,
+						BPF_ADDR_SPACE_CAST, 1))
+	);
+}
+
+__subprog arena_cb(void)
+{
+	asm volatile ("r6 = r2; call load_arena; *(u64 *)(r6 + 0) = r0; r0 = 0; exit;");
+}
+
+SEC("tc")
+__description("callback loads the arena base for a subprog")
+__success __retval(42)
+__arch_x86_64 __arch_arm64
+__naked void arena_callback(void)
+{
+	asm volatile (
+		"*(u64 *)(r10 - 8) = 0;"
+		"r1 = 1;"
+		"r2 = %[arena_cb] ll;"
+		"r3 = r10;"
+		"r3 += -8;"
+		/* unknown flags, bpf_loop() is not inlined */
+		"r4 = %[unknown_zero] ll;"
+		"r4 = *(u64 *)(r4 + 0);"
+		"call %[bpf_loop];"
+		"r0 = *(u64 *)(r10 - 8);"
+		"exit;"
+		:
+		: __imm_addr(arena_cb),
+		  __imm_addr(unknown_zero),
+		  __imm(bpf_loop)
+		: __clobber_all
+	);
+}
+
+SEC("tc")
+__description("jump to the second insn of a pair")
+__success __retval(116)
+__arch_x86_64
+__jited("	leaq	0x8(%rdi), %rsi")
+__arch_arm64
+__naked void jump_into_pair(void)
+{
+	asm volatile (
+		"r7 = %[unknown_one] ll;"
+		"r7 = *(u64 *)(r7 + 0);"
+		"r1 = 100;"
+		"r2 = r1;"
+		"r2 += 8;"
+		"r3 = r2;"
+		"if r7 == 1 goto 1f;"
+		"r3 = r1;"
+	"1:"	"r3 += 8;"
+		"r0 = r3;"
+		"r4 = r7;"
+		/* ZF is set at 2: */
+		"if r7 == 1 goto 2f;"
+		"r4 &= 3;"
+	"2:"	"if r4 != 0 goto 3f;"
+		"r0 = 1;"
+	"3:"	"exit;"
+		:
+		: __imm_addr(unknown_one)
+		: __clobber_all
+	);
+}
+
+#else
+
+SEC("tc")
+__skip("not supported")
+__success
+int jit_subprog(void)
+{
+	return 0;
+}
+
+#endif
+
+char _license[] SEC("license") = "GPL";
