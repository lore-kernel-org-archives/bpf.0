Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100007;
	b=m5snHROCbv8J9T7uHDidG2drIPLgPNAfNp+bT466IWzK/cTXhYMQMqfgsdqR22Rqokue
	 qRtd+ITmq17Y3BEVw3mryhuuBZ6ScbxCbkGQFYHpk9bhcq7UkJW+unNl8LNcLxZw+0+2O
	 xd6qpNvI44mcuo+SvdF92tQ+sZ/OcDcan6+Q8rARkz89H08flYml8RUilXBFN7zCROsXG
	 yFo7kiM93vrYESS+gY1Jy7Gthd4eYQN8nCWeTU+NMLscc7+fjIDpbEQEX7eSdCP3Mh7dY
	 VjW/XGsHloCq+aG3g0SLf8/cKS0cSlT0NMNTWEo2YfKSaWlp+5P/cqm1hf0tAZ5ZTuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=FbuZ6caRIcWedi+bBvahtSN3utUSuvw4neMSQOtAN/M=;
	b=oe+Ql0Xfg6pC+E6eGby2y/RDjVoUiXQNq9Q7e5YjFUOu6MyO6rMpAFinDlmbtkXUCT4o
	 73Ctktt+5auO/nI9hLgugUikVBTFTBqLpJOK5LL0k56WHLIZuIENW6fshJOq1HlN7UPpn
	 +N+AU/fHgD9jC844CFjeqQuxr7D0KGCa0JbVApO/eBtKN/UqLk1dhO0+j0CKARh0IUH6l
	 Zs2GFc7FoTn2IuQkYYBpqmQmRfB37HVEFqJ9ny274kIj2rRAaEN6IwCjPaccz4l5VC4sw
	 kjBnEM9vEYMbqs7WNtcL6I++iIeE0R1UQY1711IooD9Xdk8YHVcsjqG+C4+Tit4BH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFwUph0q;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E203606A330
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E203606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFwUph0q
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862aa241d77so3789117a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100006; x=1796704806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FbuZ6caRIcWedi+bBvahtSN3utUSuvw4neMSQOtAN/M=;
        b=wFwUph0qbj1fw3DRMYg3VWGmqn4jwmIZzV9Wr0vFr38pOMBERW0aCq3F0AatVIwvP9
         eDzPCUCROF9Dvj2rIhhK/nm8/BPdQ9lgtuANw1AGbVHmMaBK5DSyvFhXnF/RRk/E0S4F
         UfamenLZd9SGuvZfp/cwEymtQX/QzWb+ToHfFjiQXpS9EpbbLSgxH64M8i2iqcGji83q
         vBR3PV/SNQveHtIIOlZRd+hUNL8ihHcIB2RkihUBJ5h9bPJxNng9q2VkKulJE+WBbj4X
         F9DFwiSFaa1AHV9h+XitJXQ1f4ERCREQHaJ8kuj9w8VhH7KHne4FvcEekwfQY8j/cSca
         aILw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100006; x=1796704806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FbuZ6caRIcWedi+bBvahtSN3utUSuvw4neMSQOtAN/M=;
        b=r/GYEc1ZjjuJjIELQhzqzLHGd69001aHDfI1LB6ZmnHKakv5ukSxA2jnY6f2lzw12s
         /8F3SgFsQgIygAhFYRCOhIHL3PY+R8pizNT5n+pYn8WFJxOfOo22HW/YhrvGL39gMURM
         WK1+3Xg5vVUSj0WgfGU54vPJrgJlBX80A0Ay4Vi06VoH3cC2XGCfDXcn+WV1f2c5e9co
         Damas6ULkKRyPZvEi5gqta68umtm+vLGZaCvH91qhk2p4H2Uy1OUbgb4GOJLPcg6KcSo
         GgcBJSZg/xT6HUUUuAP7B3qGQ0H2zjidL3wA9+Zlvv/KY3enpJwBpjdeH3+yhzM/OWbi
         yS+Q==
X-Gm-Message-State: APuU4Z86KDRWfQxj/JCImbkttcdPvJz+p3dmoyb7OQPwv8IpuOp2f9Kn
	ppShjeq+cZEW44kytMtro84Q0BA/VdZgCu2It1+CD0KYLYmkH1rJgne5FVQmLmQgRiw=
X-Gm-Gg: AZFdTZcptrVVBIjYlZuyi1uBINmpt6Bc5cvySSRukgkeaHuYiRGwr176gZMAdq48AdO
	oRQXR0bqjhwfym6Tytv+xwHarKiMkKgH79P89/vdG+JvMF2uK0alNePR4Cia8rDwsmTr6pMA+Y0
	yYt38V01lF87dqi7rYvY/LDPOD2htKb9pZPfgBExnKMiRSUgnbMPo/WqHthNtox/x8KRqvJEek6
	QPx6jAL7s+UF1rZquRAXGi5sLOXRUjpcfuUoCVrZuHhnhCG60hrHOPfMXRStatlKB+hyubWnB0k
	TU8rqQcvxFfSasi1P02zvKTPMOjAjjBt39zjX7bHg1FOOvdBMid1T2UVmHQ3kYtKJ+YVZK3i4Qn
	WRzb8TFcUiaIp96NPkWvYuXb6gEKPczYcHXskiOyR2PMIxp1ZGnrTs5K77TmPV4pibY6E2Iv/Mc
	LmNusoRJR1tk8d3YchQxkejjKGs+N56RXRfaAhCf0U1EFA3vWyvKINT4iUFCw1ycmg9yMAD+YqT
	Z++QryPMGHDNLbqo1SgBw7FMCdSkunnqUI0hU/CVKv7M5Hg1qHoBhGjPHKka61O55fCwgDRdY0k
	Nri2QbhgQKwP2xEeP/dEmFPqcio0iiG6N9GS/nxXhJjzc7HlCaat+02m/PpgBCubsYWMVV2Qhm2
	CKiib/3bmoXEPKtCh7iURIk57ukmW56mDIEGC04tcVqHdhlYQIbNAqA+bgg==
X-Received: by 2002:a05:6830:a188:10b0:863:aea3:184d with SMTP id 46e09a7af769-863aea319c1mr5674371a34.10.1796100005964;
        Mon, 30 Nov 2026 20:40:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:46::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6d8sm24661058a34.10.2026.11.30.20.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:40:04 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 04/73] bpf: Drop the edge after bpf_throw() from the control flow graph
Date: Tue,  1 Dec 2026 05:38:31 +0100
Message-ID: <444b7cb203747a6ff457c7132b9b7d599f2370cd.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5743; i=memxor@gmail.com; h=from:subject:message-id; bh=lnDHKe0cCVUggLn3ImCX81SJKZ3cJzsBGo3RPc18C4M=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb/Z8qTMuLo/sv81jfql72HnNnrtF0uvsGw7V+b4Un3ZJ Jbqoo5SFQYyLQVZMkaXk/z4m4xOVvwNtl3HDzGFlAhnCwMUpABOJ92BkONTZlfvFatUjJha3Ld+yL4 SGTxX7+zDhVmNHykX7xbctljL8d7tTrRt9ODfZy7Fb+R1z4/fHLzlXZ9td1prh8vwhf6gQCwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

bpf_throw() never returns, but the control flow graph has an edge from the
call to the insn after it. A loop whose only exit is bpf_assert() then
looks endless and is rejected with "loop at insn 6 never exits":

  for (i = 0; ; i++) {             3: if r6 < 16 goto 6
          bpf_assert(i < 16);      4: r1 = 0
          sum += arr[i];           5: call bpf_throw
  }                                6: ...
                                   9: if r6 < 16 goto 6
                                  10: goto 4

The edge from 5 to 6 puts the insns 4, 5 and 10 into the loop, so the
jump at 9 does not leave it. The main pass never takes that edge. Drop
it. The jump at 9 then leaves the loop and gives it a trip count.

The call of bpf_throw() is now an exit of its function in the graph. So
exit_idx, where the hidden edge of a tail call or a failed LD_ABS goes, can
be a call of bpf_throw(). An unproven call of bpf_throw() ends its path.

A loop whose only exit is bpf_throw(), 'for (;;) if (!x) bpf_throw(3);',
is rejected in the same way today. Now the verifier adds a may_goto to
it. In a function without an exit insn that may_goto only leaves the
loop, as today, and the program continues at the call of bpf_throw().

Fixes: 5395aa9bbeb5 ("bpf: Verify programs as a fixpoint over the control flow graph")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h                     |  4 ++--
 kernel/bpf/liveness.c                            |  6 +++++-
 kernel/bpf/verifier.c                            | 10 ++++++++--
 tools/testing/selftests/bpf/progs/verifier_cfg.c |  4 ++--
 4 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index c48584a960e9..b8617d364f9c 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1161,8 +1161,8 @@ struct bpf_subprog_info {
 	u32 linfo_idx; /* The idx to the main_prog->aux->linfo */
 	u32 postorder_start; /* The idx to the env->cfg.insn_postorder */
 	/*
-	 * Index of one of the BPF_EXIT instructions in this subprogram, or
-	 * U32_MAX when it has none.
+	 * Index of one of the BPF_EXIT instructions in this subprogram, of a
+	 * call of bpf_throw() when it has none, or U32_MAX.
 	 */
 	u32 exit_idx;
 	u32 callx_edge; /* 1 + the first of its env->callx_edges, 0 if none */
diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index 23a66b22393d..2c93798e1f15 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -384,6 +384,10 @@ bpf_insn_successors(struct bpf_verifier_env *env, u32 idx)
 		return jt;
 	}
 
+	/* bpf_throw() does not return: the insn after the call is no successor */
+	if (unlikely(insn->code == (BPF_JMP | BPF_CALL) && bpf_is_throw_kfunc(insn)))
+		return succ;
+
 	opcode_info = &opcode_info_tbl[BPF_CLASS(insn->code) | BPF_OP(insn->code)];
 	insn_sz = bpf_is_ldimm64(insn) ? 2 : 1;
 	if (opcode_info->can_fallthrough)
@@ -395,7 +399,7 @@ bpf_insn_successors(struct bpf_verifier_env *env, u32 idx)
 	/*
 	 * tail_call upon success and ld_{abs,ind} upon load failure return
 	 * from the subprogram, which is a hidden edge to its exit. A subprogram
-	 * without an exit insn has no exit to model.
+	 * with neither an exit insn nor bpf_throw() has no exit to model.
 	 */
 	if (unlikely((bpf_helper_call(insn) && insn->imm == BPF_FUNC_tail_call) ||
 		     (BPF_CLASS(insn->code) == BPF_LD &&
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 89fd40ce1bca..f10f3660208f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3289,8 +3289,12 @@ static int check_subprogs(struct bpf_verifier_env *env)
 
 		if (BPF_CLASS(code) != BPF_JMP && BPF_CLASS(code) != BPF_JMP32)
 			goto next;
-		if (BPF_OP(code) == BPF_CALL)
+		if (BPF_OP(code) == BPF_CALL) {
+			/* exit_idx is a call of bpf_throw() if the subprog has no exit insn */
+			if (bpf_is_throw_kfunc(&insn[i]) && subprog[cur_subprog].exit_idx == U32_MAX)
+				subprog[cur_subprog].exit_idx = i;
 			goto next;
+		}
 		if (BPF_OP(code) == BPF_EXIT) {
 			subprog[cur_subprog].exit_idx = i;
 			goto next;
@@ -21642,7 +21646,9 @@ static int skip_unproven_insn(struct bpf_verifier_env *env, const struct bpf_ins
 	if (class == BPF_LD || ((class == BPF_JMP || class == BPF_JMP32) &&
 				!bpf_helper_call(insn) && !bpf_pseudo_kfunc_call(insn)))
 		return PROCESS_BPF_EXIT;
-	if (class == BPF_JMP && call_writes_held(env, insn))
+	/* nothing follows bpf_throw(), see bpf_insn_successors() */
+	if (class == BPF_JMP && (call_writes_held(env, insn) ||
+				 bpf_is_throw_kfunc((struct bpf_insn *)insn)))
 		return PROCESS_BPF_EXIT;
 	/* what it stores can be read */
 	for_each_set_bit(spi, cur_aux(env)->may_write_mask, bpf_stack_nr_slots(frame)) {
diff --git a/tools/testing/selftests/bpf/progs/verifier_cfg.c b/tools/testing/selftests/bpf/progs/verifier_cfg.c
index e97e89ba3d68..719d35d0dfab 100644
--- a/tools/testing/selftests/bpf/progs/verifier_cfg.c
+++ b/tools/testing/selftests/bpf/progs/verifier_cfg.c
@@ -224,8 +224,8 @@ extern void bpf_throw(__u64 cookie) __ksym;
 
 /*
  * The subprogram leaves through the tail call or the exception and never
- * reaches an exit insn, so the hidden edge of the tail call has no exit to
- * point at. The stack access makes the liveness pass walk the subprogram,
+ * reaches an exit insn: the hidden edge of the tail call points at the call of
+ * bpf_throw(). The stack access makes the liveness pass walk the subprogram,
  * and the loop compiles to a single jump back onto itself.
  */
 __noinline __used
-- 
2.53.1-Meta

