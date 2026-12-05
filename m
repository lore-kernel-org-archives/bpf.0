Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441890;
	b=oBWeMxigBLq19vZDRzlUAv7yzFsIzG6TpOzBrL5BZREZ4CCqsk9Xj1XH5wQOtC1lRWCc
	 iy4/cwNo93TGwQudfSMsabAOcpGLaLTETDXOOtLiJ6bYRMJGeDqHHu1KfSZlKWqrc8ziu
	 30UsA6ZoxvIJOFmvNhFvxElYR+OalhUgp1SRUpaeEGvrRSmEDGj1lU7b+ylUzK42h3vdm
	 265xFnkmIGf/hOy8benoi6sy7J0HBu+sxx3Sjk4CNJGRfgGMr+hGwdTvs5d2ei67DfWTC
	 O+WzRAxT3vSblJx0ezm6K8Xw32Sc2kSr4Ehq0dz1wr/LrzwRSWp1PSlu4RBu+kAz7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4SmNXBw5J2NsJ0ejTxQ2ZdVDFm9lPATJ1v+3VgOcTgk=;
	b=PXJnwsjFooIGBqELaK10tNQRzJGsUR/mmraxSqvKJ2bZYZuZrWHFtPg+LqBlnG8kuIdS
	 HyDcxZoAFcDZNJmkyYxFmxpvT7uR2XWhmM3+uK/1fdGWSjMIvK/kOc6YIp/B9jxefoYi2
	 nHB94zwSeQbNJEVkDkOm1f8jIrbd1o6wG2EJS0Dspyf0IJyAVqAz1l5x7SGd+mcAUDp48
	 Kdj/vXLGgBFBHfZG+vy0u9/MTb2DIBgaGcvZX6oouuqFl/uAVYPkj0rcTYBwfMSLxkv8w
	 YSF6asN4cvnxnrD4KdOEDxugmPmYIWX9YOEBp5PwdqDEV+/Aj3/UVttsZz6j8Y6rBlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKLlaOUc;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1ADE606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 03:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1ADE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKLlaOUc
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso668560b3a.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 19:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796441889; x=1797046689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4SmNXBw5J2NsJ0ejTxQ2ZdVDFm9lPATJ1v+3VgOcTgk=;
        b=GKLlaOUckwDLBjRMoL7qQFVbSZ4hupNzRyiw+KnR8MlL0HKA7WJO6KbHwcGtOqnGsg
         iXRht0JN0Vu6B8Z+LCXZhjWDUaOa+HXF0zFfhFt0NJFXpjKbhjCX7g+v/GHemYHFNWP5
         amPoiCOI5TQtRIOcdMnj/moqyGhHgl4xv0Q4fUBO1nGkDMHOPfvpndbGeciILnm70oba
         gYKwnWQxaDlVt/y4Em27JQx6gFbTYtvao/Fqqf19iLwn+5DkC/7gAukp64f7T2OmmTZe
         l7zYPup0bmXwDYHJaNnu7DE7BvKgL1dZEEzjhs7isrTo01oUJUCnF18n4GdUKQEpMros
         /R3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441889; x=1797046689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SmNXBw5J2NsJ0ejTxQ2ZdVDFm9lPATJ1v+3VgOcTgk=;
        b=sX5tNUagoQw8XFGIgGOyVpgqg6G1i1NzDGvW4eJ36hz/KcKMJOY1Ba1a+zMmp8MfbW
         FVUwTZOiTiSOlXNY6ktrEmzU6EqWhlavLW76US1ZtXc5aBhQIWBrN2B236D6wMUYkckp
         sD/OM9rFih7rGaLSK/IkcyvlBb2LHunRwH1TCRdYBPidxpZYTmQa31wbSNY4fhs1/dGs
         KysbJ9z6RZxeD9wEYZDdEUQq1SBsehPvbhh24RO7yHpQHXdMrdC6QUcE5RfnAftk13ya
         rwioXtcTohRxoBlBeooDvVe2j70Wvsk5DNQlyOHIR3/ph/1ipsAcqqn9Q7oEJtd5PxWE
         ytWA==
X-Gm-Message-State: AB4q+uGX4oqloxr0z01xhtMUQK+FC+FD7/rQlXNNcSZn8ZjEGmbGe82j
	4t4EktjqMyQ+VIz9paee01oSCQFX+DjGXMSJBshkRUu/9NmegySp2c4HN9/z1w==
X-Gm-Gg: AZFdTZebPrRGx7auyWMLRDChF6/H2ldjRh2r02yiVMx4fzEVcm0dURSD/OBWLjYkS+b
	bwMOA4xcSQpv8wTmNTcS31Ae6a4Fxuxa4CeuDPWc90RO5wGHHu5E68Dx+Q+eOl3IZ47BYMHGSE1
	RLKwrwr/Up+u6amhNGl9rJiwa7dDWwQaWnF5VrK6fWJRlyXcr4OnY3OyYOs2iKU5QluGgmlgYhP
	jDL8Epts+xSIPOyQpVwdYe30zy6GQS3b1jqgJ/cOkzqjHKAREXMtz4VqzFF+MfnA8QwdoYfV8rf
	F8d2rdB3Ybc3CWoyduUwBjVnEXQsMR8RSfmtZh5jbR3cqGyvGhuT5PojT97qwJSKMSn5zs+1u82
	Ita6Z7ACPKflgmP2Uj3IqaDL59riaq+zyplahGFYwQFiOIul/7pLQy0hgIWU7CUW4ABxq+Jw4k2
	4mwiW3tiiboK4QxSCGwOeuqR2eQV1MKMiZu1xUwRzEM1tv16fuD6XBj8DkltGafvlhq0j+O7ZGp
	lRtj/xQDdayAnwWhYKHHcmExwmjBcCCWat6Qtt27QmDoRuGUTFzYxfVczFqYMBBXPFgVOXbDbgR
	aJZlpfBdkjauVj+Wgb6rP2VZl0199bjAGtaJ3JIljFT00CXHAzThUngo7BW1Dtyf6wKzqE7d8KE
	uK/E7kQatL2NnqUdMoHXPa+DVGAGslzIwTKzAsF0HRBXUH2kSrqfausgop0yFQbmPjAqhgbQtVg
	4d
X-Received: by 2002:a17:90b:4987:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5e0622dc2mr3075792a91.28.1796441888821;
        Fri, 04 Dec 2026 19:38:08 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm1124723a91.2.2026.12.04.19.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:38:08 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 1/7] selftests/bpf: Don't depend on the expansion of may_goto
Date: Sat,  5 Dec 2026 03:37:55 +0000
Message-ID: <20261205033801.1046411-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205033801.1046411-1-alexei.starovoitov@gmail.com>
References: <20261205033801.1046411-1-alexei.starovoitov@gmail.com>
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

may_goto is about to become one BPF insn on x86-64 and arm64. These tests
check other things, so let them match any form of it.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/testing/selftests/bpf/prog_tests/patch_list.c |  9 ++++++++-
 .../selftests/bpf/prog_tests/share_subprogs.c       |  9 ++++++---
 tools/testing/selftests/bpf/progs/verifier_budget.c | 13 ++-----------
 .../selftests/bpf/progs/verifier_loop_walk.c        |  2 +-
 tools/testing/selftests/bpf/progs/verifier_passes.c |  2 +-
 .../selftests/bpf/progs/verifier_trip_count.c       |  2 ++
 6 files changed, 20 insertions(+), 17 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/patch_list.c b/tools/testing/selftests/bpf/prog_tests/patch_list.c
index 68d22cac6937..230ffa539532 100644
--- a/tools/testing/selftests/bpf/prog_tests/patch_list.c
+++ b/tools/testing/selftests/bpf/prog_tests/patch_list.c
@@ -45,7 +45,7 @@ static int run(struct bpf_program *prog)
 }
 #endif
 
-/* One of the insns that set the may_goto count, in the stack or in per-cpu memory. */
+/* One of the insns that set up may_goto at the start of a function. */
 static bool is_may_goto_setup(const struct bpf_insn *insn)
 {
 	switch (insn->code) {
@@ -53,7 +53,14 @@ static bool is_may_goto_setup(const struct bpf_insn *insn)
 	case BPF_LD | BPF_IMM | BPF_DW:
 	case 0: /* the second half of ld_imm64 */
 	case BPF_ALU64 | BPF_MOV | BPF_X:
+	case BPF_JMP | BPF_CALL:
+	case BPF_ALU64 | BPF_ADD | BPF_K:
+	case BPF_ALU64 | BPF_LSH | BPF_K:
+	case BPF_LDX | BPF_MEM | BPF_DW:
+	case BPF_STX | BPF_MEM | BPF_DW:
 		return true;
+	case BPF_ALU64 | BPF_MOV | BPF_K:
+		return insn->dst_reg != BPF_REG_0;
 	}
 	return false;
 }
diff --git a/tools/testing/selftests/bpf/prog_tests/share_subprogs.c b/tools/testing/selftests/bpf/prog_tests/share_subprogs.c
index 607af342aede..45e7f70b6477 100644
--- a/tools/testing/selftests/bpf/prog_tests/share_subprogs.c
+++ b/tools/testing/selftests/bpf/prog_tests/share_subprogs.c
@@ -98,9 +98,12 @@ static void test_value(void)
 	ASSERT_EQ(owner_of(bpf_program__fd(skel->progs.thrown_1)), 0, "copies");
 	fd = bpf_program__fd(skel->progs.value_2);
 	ASSERT_NEQ(owner_of(fd), 0, "shared");
-	/* the landing pad is 'r0 = 1; exit' */
-	if (ASSERT_OK(get_xlated_program(fd, &insns, &cnt), "xlated"))
-		ASSERT_EQ(insns[cnt - 2].imm, 1, "value");
+	/* the landing pad is the last 'r0 = 1' */
+	if (ASSERT_OK(get_xlated_program(fd, &insns, &cnt), "xlated")) {
+		while (--cnt && insns[cnt].code != (BPF_ALU64 | BPF_MOV | BPF_K))
+			;
+		ASSERT_EQ(insns[cnt].imm, 1, "value");
+	}
 	free(insns);
 out:
 	share_subprogs__destroy(skel);
diff --git a/tools/testing/selftests/bpf/progs/verifier_budget.c b/tools/testing/selftests/bpf/progs/verifier_budget.c
index 8fac2763239e..7e17decbf5b5 100644
--- a/tools/testing/selftests/bpf/progs/verifier_budget.c
+++ b/tools/testing/selftests/bpf/progs/verifier_budget.c
@@ -1189,21 +1189,12 @@ __naked void guard_keeps_r0(void)
 		: __imm_addr(var)			\
 		: __clobber_all
 
-/* No register is dead: R0 waits in the stack */
+/* No register is dead */
 SEC("socket")
 __description("budget: may_goto where all registers are live")
 __arch_x86_64
 __arch_arm64
 __success __retval(36)
-__xlated("...")
-__xlated("*(u64 *)(r10 -8) = r0")
-__xlated("r0 = 0x{{.*}}")
-__xlated("r0 = &(void __percpu *)(r0)")
-__xlated("r13 = *(u64 *)(r0 +0)")
-__xlated("...")
-__xlated("*(u64 *)(r0 +0) = r13")
-__xlated("r0 = *(u64 *)(r10 -8)")
-__xlated("if r1 != 0x0 goto pc-{{[0-9]+}}")
 __naked void guard_all_regs_live(void)
 {
 	asm volatile (
@@ -1397,7 +1388,7 @@ __msg("processed {{[0-9][0-9]}} insns")
 __xlated("r8 += 1")
 __xlated("r7 <<= 1")
 __xlated("...")
-__xlated("if r13 == 0x0 goto")
+__xlated("{{(if r13 == 0x0 goto|if r13 s< 0x0 goto|may_goto) pc}}")
 __xlated("...")
 __xlated("if r7 != 0x400 goto pc-{{[0-9]+}}")
 __naked void ten_trips_that_differ(void)
diff --git a/tools/testing/selftests/bpf/progs/verifier_loop_walk.c b/tools/testing/selftests/bpf/progs/verifier_loop_walk.c
index 0327597a902d..b19c3cd584cc 100644
--- a/tools/testing/selftests/bpf/progs/verifier_loop_walk.c
+++ b/tools/testing/selftests/bpf/progs/verifier_loop_walk.c
@@ -73,7 +73,7 @@ __description("walk: a loop with two entries")
 __success __retval(0)
 __arch_x86_64
 __arch_arm64
-__xlated("if r13 == 0x0 goto")
+__xlated("{{(if r13 == 0x0 goto|may_goto) pc}}")
 __xlated("...")
 __xlated("w3 += -1")
 __xlated("if w3 s< 0x0 goto pc+2")
diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/testing/selftests/bpf/progs/verifier_passes.c
index 48c59e7935e2..bd3c40e8657c 100644
--- a/tools/testing/selftests/bpf/progs/verifier_passes.c
+++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
@@ -713,7 +713,7 @@ SEC("tc")
 __description("peel: the state that continues is from an earlier trip of the outer loop")
 __arch_x86_64 __arch_arm64
 __success
-__xlated("call unknown")
+__xlated("{{(call unknown|may_goto pc)}}")
 __naked void prune_by_outer_loop(void)
 {
 	ASM(VALUE_IN_R9
diff --git a/tools/testing/selftests/bpf/progs/verifier_trip_count.c b/tools/testing/selftests/bpf/progs/verifier_trip_count.c
index 23253770be58..ec9be17700e1 100644
--- a/tools/testing/selftests/bpf/progs/verifier_trip_count.c
+++ b/tools/testing/selftests/bpf/progs/verifier_trip_count.c
@@ -4610,8 +4610,10 @@ __xlated("r8 += 1")
 __xlated("if r8 < 0x3 goto pc-2")
 __xlated("goto pc-{{[0-9]+}}")
 __xlated("r0 = 0")
+__xlated("...")
 __xlated("exit")
 __xlated("r0 = 0")
+__xlated("...")
 __xlated("exit")
 __naked void nested_terminating_prune(void)
 {
-- 
2.55.0

