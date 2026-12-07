Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612710;
	b=t/DqcANtYa1pCLHxdLaXy53zcRDbZJrU1V85gXG1mB3GPtOYi+Yghh2/pyEbZ5ZhvmoA
	 hlRzk71vrJyHIxl5Pwi8Dls3gJ28QJEGozcsLci1ESfBQ/0oESnk2Z1tm3Os+ZL38FyrL
	 0TeVwKJyUr0o3tKvdXyS4nXv7zmNws7QnfW9IvTWqEOcRQzTocHoJpEcO9OqcXUKg8lgO
	 O/9gyOiz9KFstLXi9LoRg0RGnnPWCuBPQm3MAXgwmvKqZtOUCU9e92CFi1N8pUq/G7wWz
	 xrI45oRsPmFaxLmTK0zWl/IARUWwOmRNTns+aCY22RKP4qvWVPRZuip+TX5JyLC5mEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K/i4PmipvoBrLbJ6c46sXmdQYtxIDTJgXRbG/9lwe/4=;
	b=fBpfCd6HNfv3ZDvqnkI4DdoYvA933PtxKqQ0KizBkKDvTkmeCWxu1eoNS+RV0BddzWku
	 qQQL7jt+3dHCLkx5cKzrWdCTQkhKtg280kJbEaMwnraO46kY18kQCSWlXhpweq8AYYoiU
	 afD7RlMDBqk8NARYQtW3naO5z3ye9j8RsIH3ILJIG9BIyue6u9YHJCBhY+p8fPBAie0wb
	 ZpcCLJTiSbULz8xgUQUBTgxQcqA+v86l62Fe2fGcBAcqDfWYAU9WQLabf8gSsGmV5N0QL
	 CRVVRh9IiI8R/93uKiv76gLWp3Webp85q9E6lr9Mj/vXHacwkM3nGjwZgWSrBvQHttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LC1s2buH;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37E9606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LC1s2buH
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dff56e9033so551686b3a.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 19:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612709; x=1797217509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/i4PmipvoBrLbJ6c46sXmdQYtxIDTJgXRbG/9lwe/4=;
        b=LC1s2buHJboy9xy00MA4l6or7m+1B2TzD9zni0eIb9NpFcQ2EKZ3BAy3Q9dDyCueB+
         /8vYGRVAfyC74H2tcfYmQqqjdVyBsM5BXUoZkez5b2DJtTdfild0vkL0BuxsoK7BXVXT
         sX8udcc7v0VNJH96UlTy4vC4WDc7A90EWvTC3m+CyuBsclSU5mtSuP4uk9/+knc7RFnh
         u4r6Fg0gx0svbD15n//B0jsCg+4k/QR6dtxqJjwhIHDgvgAmzMc1OBaAf+/xJK1lvegv
         es4EZAIhdZ/GC+8vWaIhjiRsYKhqSOSxoo9laYdv94MGbo/UymygGstGjdbfpaEOMboR
         Hb2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612709; x=1797217509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/i4PmipvoBrLbJ6c46sXmdQYtxIDTJgXRbG/9lwe/4=;
        b=16UZEma8/q9RmeN0tUQ1sIkJgdYyq2Hh5oxMaLqsPz3LYW+sby4jc69NpuWpI89Uw+
         c8uIKNTnw3rp5za270QHzIcY2nYxwi7JW4qNfMdGhba2oGKbTk+k6m1kUFyR993PMWfo
         di4Icy3PHZNlLrFASAuslYZ096FeoS2ifrdGQEpQ4Net7q7j6XI6pVXACZYVpnCqBwXv
         tJjmdKxAydyCTUNZW28MGx1IvGHrtwT5r76vdQtXIpfGSnAvJH97Gvcl4e0xpa/qUd4P
         gZHKxZBgUl+DQ2e/dKQXZpcMvxUlxRHXYLoZhW0GOJQqDfeCiuvs0VdHev5RpoE9sf1I
         R6rw==
X-Gm-Message-State: APuU4Z+Z03ekSha8hxWLhvEzbgcoADAPJGedCltm69mixzAcPP+RiPiF
	diUeeX7m39yTzTwyB2jGsrIUUBznUNgciY14n/uAw3f9dP4s+Wb1vtVLNDj4zg==
X-Gm-Gg: AZFdTZc+3r1WJhTnczVqotfCISprBTotVHDnJzgiDm6L4QGvn6pC+mKFoZWxCHrPmSl
	wy9Ut9IcbFGvmQhn60IQo4gOriOBqx2YKb+q9AgWRvbyeU8JqFtI3NFaA4ekEQcWRPSJQKJt9Sh
	egpIAOLE68wYBwIxHowu2rSSxaPlly6uUQ+8HsVerV5NYNkbYukCBB2AInA1UFhFV71gLlWbqVX
	z7eDPe4Af8wkJJO5TpHhRonN9C869aNHQIykG43mzZI6NrA86pDjkwRm20inBjOXNg9pbobPkyv
	lT7B0xzPjlFxJ2aZ5yVZH5W6gypulLvssyoXJyJFiELMHaf3PU6xlPjXo4EGDEuLqOzRCxTdTH7
	aZQfd4Gwi2JrAIyldwvC2uIYyh336GS7C/P4M2uUozoWuESIJ6uNVH1uVqfWZxOIGA6DMfB8TWz
	mvUaGc0RdtN2vG30RH6KnHr5qn/Rf9FEEsPoK/5fdGlf1ynqj1RHyKS4rTh6DTRTQ+vvOYYSMhu
	FCzRpw8tPFhdCMwYTejF30IH6LkBYNvvcBhc2I9qTCRJ+hN/Y69OJkeEcHOGft/JwdpZEu6ZkPA
	bnihiUkQpDMIkzTzDNRjY1rSdCpQoB3vIRKffw00OldEPXiNDTkwfwpQb1yuy99JTtGQS3nIPFf
	QwXoy5lFWnvB3ybHu8CjAvK5kQ8uYs55wC005cwO8Wpkpb5mZm+4Gxbpl4iURNcqutt7U0Zsj0q
	U=
X-Received: by 2002:a05:6a00:929f:b0:886:458a:42e9 with SMTP id d2e1a72fcca58-8de2e9c21demr7793658b3a.49.1796612708774;
        Sun, 06 Dec 2026 19:05:08 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de138818e7sm4875368b3a.54.2026.12.06.19.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:08 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 2/7] bpf, x86: Emit short prologue for subprogs
Date: Mon,  7 Dec 2026 03:04:49 +0000
Message-ID: <20261207030454.1522917-3-alexei.starovoitov@gmail.com>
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

The prologue of a subprog has ENDBR, CFI hash and the insns for tail
calls. A subprog with aux->direct_calls_only is never a target of an
indirect branch and doesn't need the first two. The last one is needed
only when a tail call can be reached.

  old: endbr64                 new: nopl (5 bytes)
       nopl (5 bytes)               push rbp
       nopl (3 bytes)               mov rbp, rsp
       push rbp
       mov rbp, rsp
       endbr64

Keep 5 byte nop for fentry and freplace. Keep the space for the CFI hash
too, since bpf_func is at a fixed offset, but fill it with int3.

It's 11 bytes per subprog with IBT. test_xdp_noinline is 4.4% smaller.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/x86/net/bpf_jit_comp.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 8f7948e2fee8..4dfdde673e54 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -530,6 +530,21 @@ static void emit_prologue_tail_call(u8 **pprog, bool is_subprog)
 	*pprog = prog;
 }
 
+/* No indirect branch comes here, and no tail call: no hash, no ENDBR */
+static void emit_short_prologue(u8 **pprog, u32 stack_depth)
+{
+	u8 *prog = *pprog;
+
+	for (int i = 0; i < cfi_get_offset(); i++)
+		EMIT1(0xCC);
+	emit_nops(&prog, X86_PATCH_SIZE);
+	EMIT1(0x55);             /* push rbp */
+	EMIT3(0x48, 0x89, 0xE5); /* mov rbp, rsp */
+	emit_sub_rsp(&prog, round_up(stack_depth, 8));
+
+	*pprog = prog;
+}
+
 /*
  * Emit x86-64 prologue code for BPF program.
  * bpf_tail_call helper will skip the first X86_TAIL_CALL_OFFSET bytes
@@ -2773,9 +2788,12 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 
 	detect_reg_usage(insn, insn_cnt, callee_regs_used);
 
-	emit_prologue(&prog, image, stack_depth,
-		      bpf_prog_was_classic(bpf_prog), tail_call_reachable,
-		      bpf_is_subprog(bpf_prog));
+	if (bpf_prog->aux->direct_calls_only && !tail_call_reachable)
+		emit_short_prologue(&prog, stack_depth);
+	else
+		emit_prologue(&prog, image, stack_depth,
+			      bpf_prog_was_classic(bpf_prog), tail_call_reachable,
+			      bpf_is_subprog(bpf_prog));
 
 	bpf_prog->aux->ksym.fp_start = prog - temp - cfi_get_offset();
 	bpf_prog->aux->ksym.fp_end = U32_MAX;
