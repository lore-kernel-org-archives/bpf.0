Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100216;
	b=crHqvfC7d+m7rcd6ZMFL8x0ULQiJAEcZStCoV7VHYwxCxnRp/h1bhDCjER1QX8xN2Wj9
	 BBEQe03s2J93HCnlOq5apg1JtKYoZ4OfRjc4McYHZh8sWRu0V+3hG8mMp7bDtyFAUIaB5
	 UcaMe+22hkeFBYeLDEBpQcCj3MsFaYQksPSkKW49z1NXmT/TXnxILzzD5PipR5WML/Ipa
	 Dj4/FBFjo1RiPojDcGx+baNJCfXIWw1CnrSB/zDhEYS+Q6rsZmGFYJMcvW3QfsgK7f+Ho
	 9ks65Gu2HaOB3x6Z277XrfFBSI1cCOrxX10lDih6d3oY3iC9x3zth6edQgET8rGu8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=VQDRngi/KAqWoTHf/QF0Wu+0cfupG+jTXJZ88AmvEo4=;
	b=1qRcbD3Qs/+ffeweyGkHBRmtCu6VbV3uDqIW1fRkKvM+ooO3wYqAmbW5jBsKDsDE0yfT
	 Dy26qdlXLUI9iW7sjOYLk8dfU8pdomkzkBtpV87fn61DiABpXY2cqSvhJDvHTDxWHB00G
	 hmy5pBOEKB6X5lyZrRmJIghkngob+PWYJ18aHy1DCYJYutt2Ruc0vjLFYMVeBcc6FTVLu
	 m4MZUcQ+v6X8oNYSrsRDf5mwCoWF+qLU4Pu2MtZCe5+xNvPm7aZDd195A+tvMe9bi/jLQ
	 gCqOewsCDqEFY8pfylh8dmj98KotNEXCfGSZcM+cRlhv+px4U1H0FxENqo2UjwVimgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDDxhHJZ;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF78606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDDxhHJZ
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so8539941fac.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100215; x=1796705015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQDRngi/KAqWoTHf/QF0Wu+0cfupG+jTXJZ88AmvEo4=;
        b=kDDxhHJZdlZ0AW4f+faO7C+TnsXEySgkAR8m+Gps5SWE4k8Rga1uKLr89O/aL48r9y
         DaAFn/zHIBCy0eP69stIDiUN2/T9T7I/NCNblGAUec3SmyidmgTwydWHOPFntHG6Kmvh
         rm2WD7sDa2pGY707SmGtsUvsNGPFsO5psY0uR7TRhYZYhxngiXDGsvxSy0z6U5qd0dhZ
         R78lJ8FsFNEtxEOxGK35TIwwWjXbyJIWS/h3Csi1IOHYVHWHLm/b1AJJo3ujho2wDclc
         oU3ZxWZudj509kCiE1xwkNvgGOTue2Kd0VHbTenuCl2NmEJLUnD3vltX+Cfg+HH1xoUJ
         ESBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100215; x=1796705015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQDRngi/KAqWoTHf/QF0Wu+0cfupG+jTXJZ88AmvEo4=;
        b=DFFrdSdzjqScL4F1P15zD4T7x7M2jAGdAHs5mtT8zsk3wxflFQONqZfe1DGapma/i8
         ajuO/3haZy6ltCDnMOL01M878LVkXkiAE9wqyTOvgWxh+khR4m/XPn+BNmupgYceG16l
         X69tbPW5bDLbjVPB7URuR+6sKO8z2YZGUz3zPP6Z6RpcL15ZehH8CVFG7ATwq6sBUyDq
         XKGXFmsZfUNXXQYw3NZgpTTuPBtJtQk7PcOzF3rPnAN0Cvu+JAFNi4FOEcIdcjQB/GT+
         jx5roLV5ZdoO+XPtDkYmsFQR+sVD6434orshI/x5ISDFicMlhI3CdnvA/jcl9qUXRNPQ
         cPww==
X-Gm-Message-State: APuU4Z8QZGeLv7dHmCsn0RgM2xDRCbldSj56LPD8Mfgor6hHsAaHULGd
	63bQCBmIZGrh0Lr4c9ytCgO5n7QLqli4v8GaUuFA6N06ab+JoqX6fMMIiUdrhKUuafg=
X-Gm-Gg: AZFdTZfHVuqwMEkTS8fm+whe+xrPi+mW4Sq/RhILdcEfVnMaHMpfiw9BhabEeIb9zH+
	I823hl45yK5J9+IDLZDxmc4ZmPOyH1gR8cy5u+L7G51fwgV5DdxHCxFkjXbC5F5B7Zz17DL6PaZ
	nLCG9SMei+Wf/2rSjNUOcQanGof2/Xf3DypHaIxD3aHxVLLJPDtSt5T39FyX7I4GkqSIV5cDhHD
	UPreHpJOBqKxwlMw79NDubzuyzNTSHLhMP3MR3oaCO59g0p5fM4LtKoeEQuJAhNKJR/Q3HYSJgZ
	XLeIl5l2rccV57BkA03t6kjzis+wg4IqYL3QcWfT39+tFtv3I9EkQl4oYYfi2SML2WOC+r4r5pT
	hJHPC0No3F2ee/3CpSIvi5MA0KyIZztZAXuFrANn6Yn8tTLLhYNFe3yoVOuV0898COUgOUBOg3M
	e/9Jcc4vw8m4GPEKWHWsV3QGEBS/XZgFsWe8l6TWZwEvmmeumswm54ju4T35aBEQeMw4z5dwH3K
	g3AC92aQdS1Qpe9a1njLyRId3dilePZMAHPc3IbOgUxrnDCxKSCnCseZQuDpI0zQOkrGAsc6QxX
	/uqEUCztPUR+riVWhbhc+SsNNxlrMnG8PjKkL4TLU5csR88Si8Fpp/X0jt+MXNu6dZIkBZFkSbK
	+aE/sVccUyQ3ioYhPFkrbCOrwztBRHtNzQ/kB
X-Received: by 2002:a05:6820:4088:b0:717:da:ba3e with SMTP id 006d021491bc7-71b39405423mr27561285eaf.19.1796100215172;
        Mon, 30 Nov 2026 20:43:35 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:48::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b3806ef20sm24289389eaf.7.2026.11.30.20.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:34 -0800 (PST)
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
Subject: [PATCH bpf-next v1 68/73] bpf: End the path at a call of a global subprog that never returns
Date: Tue,  1 Dec 2026 05:39:35 +0100
Message-ID: <b79b894f7f95054a4c3599b452bfcf809509e347.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=18187; h=from:subject:message-id; bh=xhxWzcpRNJYIO2JJfkkmHjdcTEPFOKhXBOjhsfApFA0=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb4l6EdeWJSm1pXv8J9w2sbgpuCvosYr48fYt8zb/2Xn3 hlRJRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACYSuoHhn2Ux8/m7v+705JgW9vzZNV Pilt3jW2JLJsiHfz3GecvbWpjhfz7vqh7lj5Mf9dZ0V3/kfXLNLJ6X1WBP0a7Wy1U7l6ysYwEA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently the verifier continues after every call of a global subprog. A
global subprog that unwinds on every path never returns, and such
functions are common in C++: std::throw_with_nested() is an inline
template, which makes it a weak function. A compiler puts what it likes
after the call, most often the program's landing pad of that very call:

        call throw_with_nested
        unwind_goto +0
        call dtor               <- the landing pad
        r0 = 0
        unwind_exit

The verifier checks that landing pad for a frame that falls out of the
call, which no frame does, and rejects the program when the code is
wrong for that state. A cleanup pad there also makes the function mixed.

bpf_compute_might_return() computes for every subprog whether a path
from its first insn reaches an exit insn, a tail call, LD_ABS or LD_IND.
A path ends at unwind_exit, at a call of bpf_throw() or __bpf_trap(),
and at a call of a subprog that does not return, where it continues only
at the target of an unwind_goto after that call. A function that calls
itself on every path does not return.

In check_func_call(), end the path at a call of a global subprog that
does not return. The code after the call becomes dead code unless
another path reaches it. Three more changes go with this:

 - The search for pad code does not follow the edge from a call of a
   subprog that does not return, static or global, to the insn after it.
   A cleanup pad there no longer makes the function mixed.
 - A trap, 'goto pc-1', now stays after every such call where the code
   after it is dead. So far that took an unwind_goto or cancel_goto
   after the call, or a program without CAP_PERFMON. Should a return
   ever get there, it finds a trap and not code that was verified for
   another path.
 - The insn after such a call reads R6-R9 and the stack of the frame,
   for liveness only, as a call of bpf_throw() does. Without an
   unwind_goto of the program there, the frame leaves through a
   generated pad, which finds the pointers of the frame in what is live
   at that insn. The insn is dead code and reads nothing, so a task in
   R6 needed a hidden slot or rejected the program. An insn that is a
   jump target is not changed.

A program that was rejected for the code after such a call now loads.
R6-R9 and the stack stay live up to such a call, which costs load time.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/bpf_verifier.h |  13 +++++
 kernel/bpf/cfg.c             | 107 +++++++++++++++++++++++++++++++++++
 kernel/bpf/fixups.c          |  14 ++++-
 kernel/bpf/liveness.c        |  35 +++++++++++-
 kernel/bpf/pads.c            |  29 +++++-----
 kernel/bpf/verifier.c        |  20 ++++++-
 6 files changed, 197 insertions(+), 21 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 46d186628e2a..f71f116f74f3 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1670,6 +1670,8 @@ struct bpf_subprog_info {
 	bool in_recursion: 1; /* recursive, or a recursive subprog gets to it */
 	bool addr_taken: 1; /* callx calls nothing else */
 	bool via_callx: 1; /* callx calls it */
+	/* a path from its first insn returns to the caller, see bpf_compute_might_return() */
+	bool might_return: 1;
 	bool tail_call_reachable: 1;
 	bool has_ld_abs: 1;
 	bool is_cb: 1;
@@ -3007,6 +3009,15 @@ u32 bpf_vlog_alignment(u32 pos);
 const char *bpf_disasm_kfunc_name(void *data, const struct bpf_insn *insn);
 
 struct bpf_subprog_info *bpf_find_containing_subprog(struct bpf_verifier_env *env, int off);
+
+/* A tail call that is taken and an LD_ABS or LD_IND that fails leave the subprog like exit */
+static inline bool bpf_insn_has_hidden_exit(const struct bpf_insn *insn)
+{
+	return (bpf_helper_call(insn) && insn->imm == BPF_FUNC_tail_call) ||
+	       (BPF_CLASS(insn->code) == BPF_LD &&
+		(BPF_MODE(insn->code) == BPF_ABS || BPF_MODE(insn->code) == BPF_IND));
+}
+
 const char *bpf_subprog_name(const struct bpf_verifier_env *env, int subprog);
 struct bpf_iarray *bpf_insn_successors(struct bpf_verifier_env *env, u32 idx);
 
@@ -3044,11 +3055,13 @@ u32 btf_func_arg_align(const struct btf *btf, const struct btf_type *t);
 
 int bpf_find_subprog(struct bpf_verifier_env *env, int off);
 bool bpf_is_throw_kfunc(struct bpf_insn *insn);
+bool bpf_is_trap_kfunc(struct bpf_insn *insn);
 int bpf_compute_const_regs(struct bpf_verifier_env *env);
 int bpf_prune_dead_branches(struct bpf_verifier_env *env);
 int bpf_check_cfg(struct bpf_verifier_env *env);
 void bpf_free_subprog_jts(struct bpf_verifier_env *env);
 int bpf_compute_postorder(struct bpf_verifier_env *env);
+int bpf_compute_might_return(struct bpf_verifier_env *env);
 
 struct bpf_map_desc {
 	struct bpf_map *ptr;
diff --git a/kernel/bpf/cfg.c b/kernel/bpf/cfg.c
index 71ec6063dce6..a46e97dd8661 100644
--- a/kernel/bpf/cfg.c
+++ b/kernel/bpf/cfg.c
@@ -832,6 +832,113 @@ int bpf_check_cfg(struct bpf_verifier_env *env)
 	return ret;
 }
 
+/*
+ * Might @subprog return to its caller? It does if a path from its first insn reaches an exit insn
+ * or an insn with a hidden exit, see bpf_insn_has_hidden_exit(). A path ends at unwind_exit, at a
+ * call of bpf_throw() or __bpf_trap(), and at a call of a subprog that does not return. After such
+ * a call the path continues only at the target of an unwind_goto of the program, where unwind_exit
+ * of the callee comes back. A cancellation adds no path: it enters only cleanup pads, which do not
+ * return.
+ *
+ * bpf_check_cfg() is more lenient. There the insn after such a call stays reachable, so that what
+ * a compiler leaves after a call that does not return is not rejected as unreachable code.
+ */
+static int subprog_might_return(struct bpf_verifier_env *env, int subprog,
+				unsigned long *seen, int *stack)
+{
+	struct bpf_subprog_info *sub = &env->subprog_info[subprog];
+	struct bpf_insn *insns = env->prog->insnsi;
+	int top = 0, t, i, callee, pad;
+	struct bpf_iarray *succ;
+
+	bitmap_clear(seen, sub->start, sub[1].start - sub->start);
+	t = sub->start;
+	__set_bit(t, seen);
+	stack[top++] = t;
+	while (top) {
+		struct bpf_insn *insn;
+
+		t = stack[--top];
+		insn = &insns[t];
+		if (bpf_is_unwind_exit(insn))
+			continue;
+		if (insn->code == (BPF_JMP | BPF_EXIT) || bpf_insn_has_hidden_exit(insn))
+			return 1;
+		if (bpf_is_trap_kfunc(insn))
+			continue;
+		if (bpf_pseudo_call(insn)) {
+			callee = bpf_find_subprog(env, t + insn->imm + 1);
+			if (verifier_bug_if(callee < 0, env, "no callee of insn %d", t))
+				return -EFAULT;
+			if (!env->subprog_info[callee].might_return) {
+				if (!bpf_is_unwind_goto(&insns[t + 1]))
+					continue;
+				/* unwind_exit of the callee leads to the program's landing pad */
+				pad = t + 1 + bpf_jmp_offset(&insns[t + 1]) + 1;
+				if (!__test_and_set_bit(pad, seen))
+					stack[top++] = pad;
+				continue;
+			}
+		}
+		/* a call of bpf_throw() has no successor */
+		succ = bpf_insn_successors(env, t);
+		for (i = 0; i < succ->cnt; i++) {
+			if (__test_and_set_bit(succ->items[i], seen))
+				continue;
+			stack[top++] = succ->items[i];
+		}
+	}
+	return 0;
+}
+
+/*
+ * Compute 'might_return' of every subprog. No subprog returns until a path shows that it does, and
+ * the subprogs are walked until nothing changes. Callees come first, so only a cycle of calls takes
+ * more than one walk. A subprog that stays unmarked never returns: it only throws, for example, or
+ * calls itself on every path.
+ */
+int bpf_compute_might_return(struct bpf_verifier_env *env)
+{
+	struct bpf_subprog_info *si = env->subprog_info;
+	int *stack, i, subprog, ret = 0;
+	unsigned long *seen;
+	bool changed;
+
+	seen = bitmap_zalloc(env->prog->len, BPF_VERIFIER_GFP);
+	stack = kvmalloc_objs(*stack, env->prog->len, BPF_VERIFIER_GFP);
+	if (!seen || !stack) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	for (i = 0; i < env->subprog_cnt; i++)
+		si[i].might_return = false;
+	do {
+		changed = false;
+		/* a cycle of calls takes a round for each link */
+		ret = bpf_add_cost_and_check(env, env->cfg.cur_postorder, BPF_COST_SCAN);
+		if (ret)
+			goto out;
+		for (i = 0; i < env->subprog_cnt; i++) {
+			subprog = env->subprog_topo_order[i];
+			if (si[subprog].might_return)
+				continue;
+			ret = subprog_might_return(env, subprog, seen, stack);
+			if (ret < 0)
+				goto out;
+			if (ret) {
+				si[subprog].might_return = true;
+				changed = true;
+			}
+		}
+	} while (changed);
+	ret = 0;
+out:
+	bitmap_free(seen);
+	kvfree(stack);
+	return ret;
+}
+
 struct dfs_state {
 	u32 traversed:1;
 	u32 next_succ:31;
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 9aa61815e201..c2497b4fc953 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -1748,8 +1748,8 @@ void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
 	struct bpf_insn trap = BPF_JMP_IMM(BPF_JA, 0, 0, -1);
 	struct bpf_insn *insn = env->prog->insnsi;
 	const int insn_cnt = env->prog->len;
-	bool unwinds, calls;
-	int i;
+	bool unwinds, calls, traps;
+	int i, callee;
 
 	for (i = 0; i < insn_cnt; i++, insn++) {
 		unwinds = bpf_is_pad_goto(insn) && aux_data[i + 1 + bpf_jmp_offset(insn)].seen;
@@ -1759,8 +1759,16 @@ void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
 		 * its cancel_exit needs cancel_goto.
 		 * The cpu predicts that it returns to what follows, or speculates to an exit.
 		 * Don't let the removal of dead code put something else there.
+		 * After a call of a subprog that does not return, see bpf_compute_might_return(),
+		 * the trap is kept whoever loads the program: should a return ever get there, it
+		 * must not find code that was verified for another path.
 		 */
-		if ((unwinds || (calls && !env->bypass_spec_v1)) && !aux_data[i + 1].seen) {
+		traps = calls && !env->bypass_spec_v1;
+		if (calls && !traps && bpf_pseudo_call(insn)) {
+			callee = bpf_find_subprog(env, i + insn->imm + 1);
+			traps = callee >= 0 && !env->subprog_info[callee].might_return;
+		}
+		if ((unwinds || traps) && !aux_data[i + 1].seen) {
 			memcpy(insn + 1, &trap, sizeof(trap));
 			aux_data[i + 1].zext_dst = false;
 			aux_data[i + 1].seen = env->check_cnt;
diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index 93f8d1686496..7ebcd369d229 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -392,9 +392,7 @@ bpf_insn_successors(struct bpf_verifier_env *env, u32 idx)
 	 * from the subprogram, which is a hidden edge to its exit. A subprogram
 	 * with neither an exit insn nor bpf_throw() has no exit to model.
 	 */
-	if (unlikely((bpf_helper_call(insn) && insn->imm == BPF_FUNC_tail_call) ||
-		     (BPF_CLASS(insn->code) == BPF_LD &&
-		      (BPF_MODE(insn->code) == BPF_ABS || BPF_MODE(insn->code) == BPF_IND)))) {
+	if (unlikely(bpf_insn_has_hidden_exit(insn))) {
 		u32 exit_idx = bpf_find_containing_subprog(env, idx)->exit_idx;
 
 		if (exit_idx != U32_MAX)
@@ -1860,6 +1858,26 @@ static int record_arg_access(struct bpf_verifier_env *env,
 	return err;
 }
 
+/*
+ * Is the insn at @idx dead code after a call of a subprog that does not return, see
+ * bpf_compute_might_return()? The callee comes back to the call only when it unwinds or is
+ * cancelled. The frame then leaves through a generated pad, which finds the pointers of the frame
+ * in what is live at this insn. So for liveness the insn reads what the pad may read, as a call of
+ * bpf_throw() does. That does not apply where the program has an unwind_goto there, nor where a
+ * jump leads to the insn.
+ */
+static bool behind_call_without_return(struct bpf_verifier_env *env, int idx)
+{
+	const struct bpf_insn *insns = env->prog->insnsi;
+	int callee;
+
+	if (!idx || !bpf_pseudo_call(&insns[idx - 1]) || bpf_is_unwind_goto(&insns[idx]) ||
+	    bpf_is_jump_target(env, idx))
+		return false;
+	callee = bpf_find_subprog(env, idx + insns[idx - 1].imm);
+	return callee >= 0 && !env->subprog_info[callee].might_return;
+}
+
 /* Record stack access for a given 'at' state of helper/kfunc/global subprog 'insn' */
 static int record_call_access(struct bpf_verifier_env *env,
 			      struct func_instance *instance,
@@ -2213,6 +2231,13 @@ static noinline_for_stack int compute_subprog_args(struct bpf_verifier_env *env,
 		if (err)
 			goto err_free;
 
+		/* the generated pad of the call may read any stack slot of the frame */
+		if (behind_call_without_return(env, idx)) {
+			err = mark_stack_read_all(env, instance, instance->depth, idx, true);
+			if (err)
+				goto err_free;
+		}
+
 		if (BPF_CLASS(insn->code) == BPF_JMP && BPF_OP(insn->code) == BPF_CALL) {
 			err = record_call_access(env, instance, at_in[i], idx);
 			if (err)
@@ -2842,6 +2867,10 @@ static void compute_insn_live_regs(struct bpf_verifier_env *env,
 		break;
 	}
 
+	/* the generated pad of the call may take a pointer from R6-R9 */
+	if (behind_call_without_return(env, insn - env->prog->insnsi))
+		use |= mask_widen(GENMASK(BPF_REG_9, BPF_REG_6));
+
 	info->def = def;
 	info->use = use;
 }
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index d016bfdc53cb..8c77525f4967 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -4728,10 +4728,7 @@ static bool insn_returns(const struct bpf_insn *insn)
 {
 	if (insn->code == (BPF_JMP | BPF_EXIT))
 		return !bpf_is_unwind_exit(insn);
-	if (bpf_helper_call(insn) && insn->imm == BPF_FUNC_tail_call)
-		return true;
-	return BPF_CLASS(insn->code) == BPF_LD &&
-	       (BPF_MODE(insn->code) == BPF_ABS || BPF_MODE(insn->code) == BPF_IND);
+	return bpf_insn_has_hidden_exit(insn);
 }
 
 /*
@@ -4757,16 +4754,11 @@ static bool insn_returns(const struct bpf_insn *insn)
  * call, or the function has no exit. In any other function a frame gets from the normal path into
  * pad code in two ways only: by the jump of an unwind_goto, and through an entry.
  *
- * A function is MIXED, 'cleanup_pads_mixed', if one of its insns is pad code and on the normal path
- * as well: a pad that the normal path falls into or jumps to, a pad that goes back in front of its
- * call, or to the first insn of its function, any pad of a function that has no exit. In every
- * other function the two share no insn, and a frame gets from the normal path into pad code in two
- * ways only: by the jump of unwind_goto, when a callee left with unwind_exit, and through the entry
- * of a pad, when the kernel unwound the callee.
- *
- * The exit that stands for the return of a tail call or of LD_ABS is no edge here, as it is none
- * where the pads are judged: it can be unwind_exit of the code that resumes, and a tail call on
- * the normal path would make every such function mixed.
+ * Two edges are not followed. One goes from a tail call, LD_ABS or LD_IND to the exit insn that
+ * stands for its return, which is often the unwind_exit of the cleanup pads. The other goes from
+ * the call of a subprog that does not return, see bpf_compute_might_return(), to the insn after it,
+ * where a compiler often puts the cleanup pad of that call. A trap stands there if that code is
+ * dead, see bpf_opt_hard_wire_dead_code_branches().
  */
 static int find_pad_code(struct bpf_verifier_env *env)
 {
@@ -4801,6 +4793,15 @@ static int find_pad_code(struct bpf_verifier_env *env)
 			if (!test_bit(i, pad) && !test_bit(i, normal))
 				continue;
 			insn = &insns[i];
+			s = bpf_pseudo_call(insn) ? bpf_find_subprog(env, i + 1 + insn->imm) : -1;
+			if (s >= 0 && !env->subprog_info[s].might_return) {
+				/* the callee does not return: only its landing pad follows */
+				t = i + 1 < len && bpf_is_unwind_goto(insn + 1) ?
+				    i + 2 + bpf_jmp_offset(insn + 1) : -1;
+				if (t >= 0 && test_bit(i, pad) && !__test_and_set_bit(t, pad))
+					changed = true;
+				continue;
+			}
 			succ = bpf_insn_successors(env, i);
 			cnt = insn_returns(insn) ? min(succ->cnt, 1) : succ->cnt;
 			for (t = 0; t < cnt; t++) {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index bd76774ca60f..d154a7891d07 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12621,6 +12621,13 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 						 BPF_REG_0);
 		}
 
+		/*
+		 * The callee never returns, see bpf_compute_might_return(). Only the states that
+		 * were pushed above come back from the call, so this path ends.
+		 */
+		if (!env->subprog_info[subprog].might_return)
+			return PROCESS_BPF_EXIT;
+
 		/* continue with next insn after call */
 		return 0;
 	}
@@ -15713,6 +15720,12 @@ bool bpf_is_throw_kfunc(struct bpf_insn *insn)
 	       insn->imm == special_kfunc_list[KF_bpf_throw];
 }
 
+bool bpf_is_trap_kfunc(struct bpf_insn *insn)
+{
+	return bpf_pseudo_kfunc_call(insn) && insn->off == 0 &&
+	       insn->imm == special_kfunc_list[KF___bpf_trap];
+}
+
 static bool is_bpf_wq_set_callback_kfunc(u32 btf_id)
 {
 	return btf_id == special_kfunc_list[KF_bpf_wq_set_callback];
@@ -16567,7 +16580,7 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		mark_reg_unknown(env, regs, BPF_REG_0);
 		reg_set_srange32(&regs[BPF_REG_0], -MAX_ERRNO, -1);
 		reg_bounds_sync(&regs[BPF_REG_0]);
-	} else if (!insn->off && insn->imm == special_kfunc_list[KF___bpf_trap]) {
+	} else if (bpf_is_trap_kfunc(insn)) {
 		verbose(env, "unexpected __bpf_trap() due to uninitialized variable?\n");
 		return -EFAULT;
 	}
@@ -27469,6 +27482,11 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	if (ret < 0)
 		goto skip_full_check;
 
+	/* needs the topological order of the subprogs, callees first */
+	ret = bpf_compute_might_return(env);
+	if (ret < 0)
+		goto skip_full_check;
+
 	/* what no JIT can run is reported first */
 	ret = mark_recursive_subprogs(env);
 	if (ret < 0)
-- 
2.53.1-Meta

