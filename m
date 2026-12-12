Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034199;
	b=ihC6GZ2hAFoa/suZOugZkHVInjUAbVSLVcfwYKm8WwScdH0stSHBAMbmgjovx2Hn+d/4
	 tAbPLA/yJcRqR9KTUdh5bkiAhAw72IZBZCW54BbMgcj6WVwtHKxrS7vnOKw35m8qASGJa
	 w2gXAHmJadvMyEYcTbF5aB5+msocSNo0Zyo2Vv+S3pupeo0CfYETccZ/3caS0qltJCDEE
	 m2u7cGX3W8wj2p7dm3Wuc/EsZb8GMk5JwRmIa7U2SgGFY2kbW/819bGKYRKkaQ6cmoi8V
	 Qiq1dibXrQcWSZG4K8w8e6KLiyj9w/sNLKrprZ8vZo9iRpW4a2AMClpJkO9AFA07p/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Ale+DpQ3Be30635ND0cNPum8oZDFHGRHPchHemERU10=;
	b=Mr5Z2kl+6XVJ0HlSCWl+l6ezvfFnyOwb3kWggjjSZwOi27H0+1XMq7VSBC7ecyhZhU/x
	 hMWOsohgBcb/XIek0FogdrzfIHO3NyMIaGcMiUARem1jGoN0dRG69sDkRhAsdpMlhy3QD
	 HWkz9Xr6CSr/ZmgWqeoQQXpbEOQq7tOteIaO/oeW507qjtRIMhG+MkoL6CzPHwUVhTa4H
	 k9vW7Q/X7pqa43K2v4ywv5BeDcLe6htm80pHvclrKzlEIANwNgwR/k5noiRUI4hJMIdfc
	 wnAbLadv7CIiUUtZGHCQtsREQmohZgFMTBlHYVaNUZR2IzonF72BhCPZlVA8q5EK8Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eft5PufY;
	arc=none smtp.remote-ip=74.125.231.195
Received: from mail-oi2-f3.google.com (mail-oi2-f3.google.com [74.125.231.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A796606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A796606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eft5PufY
Received: by mail-oi2-f3.google.com with SMTP id 5614622812f47-4af85d1cb34so173216b6e.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797034198; x=1797638998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ale+DpQ3Be30635ND0cNPum8oZDFHGRHPchHemERU10=;
        b=eft5PufYdfKfPUBkbrHdRRIQiZPSm2bkyYUwUkmdfPoaX+FLTan6EQJKHfdUyqlR9n
         hSC8NMgCZkbvLW2InOJ8dJjCkF53A/GNSs3OvjGx1SSnfcG3ISxNUNUcAXgesv1coUlm
         Pgwcw655Azv6/mwc4hF2AkDqB3iOaXc7PF3ISO7W5y35D9HJWRAxw8HXFwfVVYwrunN9
         VEx2VbN9+MffKMTBld4u0lGTUsR5TdQM9Lfjm2HdyKj4tbSKCcyHStnPwx4qbDj9vb8m
         FAerk6IEhHrmvNbXpqllrzA1AWddqkDEp4i8jLV8BSclhM7oHhv8ImguWtDJbB3KCNDc
         Wqdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034198; x=1797638998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ale+DpQ3Be30635ND0cNPum8oZDFHGRHPchHemERU10=;
        b=iHm0I65FPJ6Dj5Gv/SMLH2ohhm/6USZbzraj8Q7VnKnZlWncP9T6UfttDgpQEpoo1R
         yTr3xVLuL2QOqkdOCOCHoximiWoDXVG7Tg2PlqlPQrwv/heO6xQ8nBbJyCPTtPumff6j
         U5AxDGDV5KG+g23+aQEE9L1o+zW/a7r1JWdjhcTd6LYOfY1vTUawleDoC0fxhNa9i3UX
         wafxRfeHykmeyZ5KML4jwuEYlxl8Zc8krANmFWAF5kEvBDv13DNApf6Mbn6icQZtPfyH
         Eaxkyp/GysRfpOBBEK/vlFH92NpPriuKnhhanevN42UnJzYlmNbI8IffDpyMz9vYJh2o
         CWvg==
X-Gm-Message-State: APuU4Z+bzck6rdA3NNJsvlzQWvbM6x4uWZ2+jEQuxma7JklykY2+fNbu
	VTJE0x/sPiMnj/kilF51w7EZfFli/WdNlf66f1bR4nSoAxI2h7v86rnj6wzbgFki5sQ=
X-Gm-Gg: AZFdTZc8JO4ZJzlKz4vR3grsFeCQygWSONBLZWI0v8O2u9E+gfDdeXSMEMldH1/wuXf
	Uq61CP+pUN5qAbUdSw6m9YAgZlxo/yYdR1TtjQIxWFSQxns8GtfsZow9ioEJ34GCzwb1+5oVopN
	Jdphgk+2iGRhuc0W+H7QkVvIazAQMEKWdFuD8SuYZEnU2sMsKSCOB7ndw0/m+f1uFjlzl3pNxnO
	ZG+VSLrFDjepjCWegj/HR3wmKghp0+Z5w1ppm207e426QF/QBpjVQkOm6y+9dNekKIZL1EdgAd9
	sjnYAw+Q1YwSk+8AQVmqjK8sw79fDt0bNwKf2RtRmw8bnyIeoXNCGQ1ptq/Iw9yKzDhfghx2kkm
	KuHoQBcrBcjMWUKBNkXDGGhAk6I6pksZkcXctu0/OExzWr7uGOGxYHWUBu5mPRcFxgowe5OVF3t
	joTKUzupa8DYtjnIFG2ezC6KjUhVQTE7pNJ404ympVl7wjXUP9DKU1no2oTX6Q+wk1EA1j2POnn
	CFqZu45WMWZHzB+yzxSmgGQfUqfLFhJKdP1AqGn5kVdUFr9hI/SNBmxd6b2HcdYI/16gUvY9y5Z
	VZLt0DP4vj73pFADK9Ncz7DDbx5cr2hFy+e3/Zwnbl2aMZnKMl1bCtieLboCCylBvaIliuKo5Gf
	m4dUpLc5TR115V8NTChWauTbvJWHvR+2Njk/b
X-Received: by 2002:a05:6808:bc6:b0:55b:fc1e:bcdd with SMTP id 5614622812f47-57fe20bdademr640244b6e.14.1797034198448;
        Fri, 11 Dec 2026 16:09:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:40::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7244c21sm108116b6e.16.2026.12.11.16.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:09:58 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v3 03/12] bpf: Don't mark R2 live at a bpf_throw() call that ends a subprog
Date: Sat, 12 Dec 2026 01:09:37 +0100
Message-ID: <983216c1902a2d7d07dfd14b74c935a554d13a49.1797033492.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2844; h=from:subject:message-id; bh=3qafnkRMjbG0CEwTMAOxs5Ci5OeKklM0MHljeRQ0y3w=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVumT9Rq36GfUtuqGUL+STQltTGH7cjv7OJwmVisk9nsujLy 5JyOUhYGMS4GWTFFlpL/+5iMT1T+DrRdxg0zh5UJZAgDF6cATERInZFh+cdbHGti58Q80rVrtEvdVS N7l8vjqof8xTnMd9cVfzjNwPBPvbo1ZxeTo2roLrfjqik2V7eJT+v7q8zy7ILIw7d3looxAAA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

After the dataflow, bpf_compute_live_registers() marks R0, and R2 for a
subprog that returns a register pair, as live at exit_idx of each
subprog, because unwind_frame() compares states there. When a subprog
has no exit insn, exit_idx is its first call to bpf_throw().

If that call is also the first insn of the subprog, R2 ends up live at
its entry. Only hand-written bytecode looks like this:

  __int128 f(u64 cookie)
  4: call bpf_throw
  5: goto pc-1

  Program dump (loop_header? idom insn#: live_regs_before):
       -1   4: 012...6789 (85) call bpf_throw

A register that is live at the first insn of a static function is taken
to be one of its arguments, so f() is treated as if it reads R2. Its
BTF, which declares one argument, is marked unreliable, and a call that
happens to have a stack pointer in R2 is verified in the frames of the
caller, with that pointer as an argument, instead of on its own.

No state needs R2 at that call. compute_insn_live_regs() keeps R2-R5
dead at a call to bpf_throw() for the same reason, a cancelled frame
leaves with 0 in R2, and a state on the program's own unwinding path
gets R0 and R2 from bpf_frame_live_regs().

Mark R2 live only when exit_idx is an exit insn.

Fixes: 1672958500c7 ("bpf: Let a state leave its frame at may_goto without an exit insn")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/liveness.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index 628f6f2d407e..948f19eefd9b 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -3007,11 +3007,19 @@ int bpf_compute_live_registers(struct bpf_verifier_env *env)
 		 */
 		insn_aux[i].zext_dst = def32 >= 0 && (mask_hi(out) & BIT(def32));
 	}
-	/* unwind_frame() compares states at this exit of the subprog, which may be dead code */
-	for (i = 0; i < env->subprog_cnt; i++)
-		if (env->subprog_info[i].exit_idx != U32_MAX)
-			insn_aux[env->subprog_info[i].exit_idx].live_regs_before |=
-				BIT(BPF_REG_0) | (bpf_ret_reg_pair(env, i) ? BIT(BPF_REG_2) : 0);
+	/*
+	 * unwind_frame() compares states at this exit of the subprog, which may be dead code. At a
+	 * call of bpf_throw() that stands for the exit R2 stays dead, see compute_insn_live_regs().
+	 */
+	for (i = 0; i < env->subprog_cnt; i++) {
+		u32 exit_idx = env->subprog_info[i].exit_idx;
+
+		if (exit_idx == U32_MAX)
+			continue;
+		insn_aux[exit_idx].live_regs_before |= BIT(BPF_REG_0);
+		if (bpf_ret_reg_pair(env, i) && insns[exit_idx].code == (BPF_JMP | BPF_EXIT))
+			insn_aux[exit_idx].live_regs_before |= BIT(BPF_REG_2);
+	}
 
 	/*
 	 * Forward pass: resolve stack access through FP-derived pointers.
-- 
2.53.1-Meta

