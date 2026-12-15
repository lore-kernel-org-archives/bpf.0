Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357793;
	b=izGhsKN2sXTyOtmR9MnGMRec9k4gTSQgmwwXCsFufMxCAZzUP18kEIoCVxTLz8k8ewQO
	 bjq0EyGar8PBot4UVxX+/ceMPtmCfH9iCTvI5P03KgUJDa2U9iPg7kHYvrzgz222pX+Dr
	 AkcLegkQJ6qj7dLQ8kBf5kQXQfKXMD1IWMk7xDGR75M2w/0FQtJ6OZbPe99Q/OK2XRn65
	 P6bRVX1R1t82ecGHCSKpGd0w6V6QeY/EjxYfUwExO4VeDfWzv3u0OHLOtrsJU6YiuSRvk
	 ch4oSlwOTew5Fdz2hoLOVuhYt2itDm+4E+nRBfd5QBhwPySBuIww2A2yp4iJZ/ssk2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357793;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ubVMXuuYDTVVlcxl7eS/6BBqFmrAdZpF2rt0gSuqlMU=;
	b=w/V0krk+rnEvWmXe9vE4RfdIbgJA98vyh39zrBgWvUSMaG11n98EgW8a8mDKGVl1sWNL
	 kuDP0qNi6oyEVJuucIQW94OkS9xxiCgmzjLCxWqP3K+WF6WvXDTHSnhsOKQia/iXNZGJl
	 M6dqN7FKpid12JnwUehCiX1Svt/5GMdUi3MvIsJS5nZKVpei3yci1TTCFTpYyS6ZyGiNK
	 0zUIsEqsSyZG3PRw5MUDMH26s5nMsE2ZUVld73zsmAgMAadmECOE/0O5gopHPtfpPjWCg
	 cpMHHStzqnc1ArmWKwNnO1m84mVGVu0wRCMnWEHI97yGa8dpVarv1PSp3JEl4rv4ESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nby1LEpp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04055606A326;
	Tue, 15 Dec 2026 18:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nby1LEpp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429A61F01566;
	Tue, 15 Dec 2026 18:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357792;
	bh=ubVMXuuYDTVVlcxl7eS/6BBqFmrAdZpF2rt0gSuqlMU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Nby1LEppi9MCe3J7qLngPV2lH6FIvMYv0C5DIKFHaIxFwKw9G8+BFw4mFo88x/XMJ
	 Td5UuDVuJizO3Z5w6sf2bzQkeed1TksR/FAkSFCRV8YT4FHW0rbHMGKcVY1npb8CIx
	 A5pBLmJXnPZqXCznhYbVgrgInSRUCEoOh2vFNRNMO5+u9Sk+6UdtVUeqVi207cE4H+
	 0aUujt+8pVQW8tFDkyK1bByBS2vH9lj72q6TdxNc1SyqTS3pI5A1c12dt5w6K23B2r
	 KtWZJkovaPT/NDlgezOHPvl5TQBw3laUo21faKX9Pwn2q3i+6V0jvVdW9/muygg9Ve
	 6r0+fMgY54uRA==
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 13:02:56 -0500
Subject: [PATCH 6.18 1/2] bpf: Mark pending sub-register zero extension
 before pruning a state
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bpf-zext-6-18-v1-1-d32a88172720@kernel.org>
References: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
In-Reply-To: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>
Cc: Eduard Zingerman <eddyz87@gmail.com>, bpf@vger.kernel.org, 
 netdev@vger.kernel.org, STAR Labs SG <info@starlabs.sg>, 
 Tamir Duberstein <tamird@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6534; i=tamird@kernel.org;
 h=from:subject:message-id; bh=IJvu4IHYlTIhVmD15IBrTVRGoMq/PR9aHUW1A/BtfFw=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKDTcc1X/vOh3GpiB3ZLX4x71mO220jptdlegsuPldn
 9NkEXdCx0QWBjEuBksxRZZE0UN701Nv75HNfHccZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 NNIx0DFm4OIUgKlO38nwP0Z+3moJv4p4Zd6/2WrZi0RECm3UZBbGuGf/qedwnqgxmeF//GbXTuF
 j9858ixO9J/rum497p9Hn+qMHb/Yfca5IdyzlAwA=
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

From: Daniel Borkmann <daniel@iogearbox.net>

A 32-bit write records the writing instruction in reg->subreg_def, and a
later 64-bit read of that register calls mark_insn_zext() to record that
the definition has to be zero extended. Architectures whose JIT sets
bpf_jit_needs_zext() rely on that mark to emit the extension.

The mark is produced by walking the path from the definition to the read.
If the walk stops at a state equivalent to an already explored one, the
reads the explored path performs from there on are not repeated for this
path's registers, so a definition whose only 64-bit read lies beyond the
pruning point never gets marked and keeps a garbage upper half.

Example with BPF_F_TEST_STATE_FREQ making every instruction a checkpoint:

      r7 = *(u32 *)(r1 + offsetof(struct __sk_buff, len))
      r6 = 0        /* 64-bit define */
      if r7 != 0 goto l1
      goto l0                              path A, explored first
  l1: w6 = 0        /* 32-bit define */    path B, explored second
  l0: r0 = r6       /* 64-bit read   */
      r0 >>= 32
      exit

Now, path A is the fall-through of the conditional and is explored first.
It reaches l0 with r6 defined by the 64-bit r6 = 0, so reg->subreg_def is
DEF_NOT_SUBREG and the read marks nothing. The walk runs on to exit and
leaves a checkpoint at every instruction along the way. Path B is explored
second. w6 = 0 sets r6->subreg_def to that instruction, so a zero extension
is pending and only the 64-bit read at l0 can resolve it. B then arrives
at l0, where bpf_is_state_visited() finds the checkpoint A left behind:
r6 is the scalar 0 in both states, so they are equivalent and B is pruned
before r0 = r6 is verified.

Without the fix nothing happens at that point, so the one read that would
have called mark_insn_zext() for w6 is never walked and the definition
stays unmarked:

  l1: w6 = 0        /* subreg_def = w6, pending */
  l0: r0 = r6     <--- B pruned, read never walked, w6 stays unmarked

The JIT of an architecture that needs explicit zero extension then emits
none, and the upper half of w6's definition is left undefined (under
BPF_F_TEST_RND_HI32 it holds the randomized half, which r0 >>= 32 returns).
This used to be handled by the registers chain based liveness: the
propagate_liveness() called mark_insn_zext() for every parent register
whose read mark was REG_LIVE_READ64, which carried the requirement across
a pruned state. Commit 107e16979905 ("bpf: disable and remove registers
chain based liveness") removed that machinery and with it the propagation,
leaving the mark dependent on the path actually being walked.

Mark the pending definitions where the walk stops instead, i.e. on the way
into the prune rather than at the read that is no longer reached:

  l1: w6 = 0        /* subreg_def = w6, pending */
  l0: r0 = r6     <--- mark w6, r6 is live here

The set of registers to mark is the one the pruning decision was made on:
func_states_equal() compares the registers live at the instruction, per
insn_aux_data[].live_regs_before, and those are exactly the registers that
can still be read. A register that is not live there is never read again
and needs nothing. This is conservative in one direction: a live register
whose remaining reads are all 32-bit also gets its definition marked,
which costs a zero extension that is not needed. However, it never marks
too little, and it does not weaken pruning. On x86-64 the effect is only
observable with BPF_F_TEST_RND_HI32.

The one live scalar whose subreg_def can point at a call insn is r0 of a
kfunc returning a 32-bit value. Marking that one is harmless, the fixup
pass skips kfunc calls since their zero extension is done by the caller.

Fixes: 107e16979905 ("bpf: disable and remove registers chain based liveness")
Reported-by: STAR Labs SG <info@starlabs.sg>
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 kernel/bpf/verifier.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a8ac9ae53545..99c012e60bf3 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3829,6 +3829,44 @@ static void mark_insn_zext(struct bpf_verifier_env *env,
 	reg->subreg_def = DEF_NOT_SUBREG;
 }
 
+/*
+ * Reaching a state equivalent to an already explored one stops the walk, so a
+ * register that still carries a subreg_def may have its only 64-bit read on
+ * the path that is no longer walked, and without the mark the JIT of an
+ * architecture that needs explicit zero extension leaves the upper half of the
+ * definition undefined. Mark the definitions of the registers live at this
+ * instruction, i.e. the ones the equivalence was decided on and thus the only
+ * ones that can still be read. This is conservative in that a live register
+ * which is only ever read as a sub-register also gets its definition marked,
+ * at the cost of a zero extension that is not needed.
+ *
+ * Only scalars are considered since a live_regs_before bit does not imply that
+ * the register holds a readable value: the caller saved regs of a frame below
+ * the current one are clobbered to NOT_INIT at the call while keeping the
+ * subreg_def of the call insn. Such a definition must not be marked, the call
+ * insn has no destination register to zero extend.
+ */
+static void bpf_mark_live_subregs_zext(struct bpf_verifier_env *env,
+				       struct bpf_verifier_state *vstate)
+{
+	struct bpf_insn_aux_data *aux = env->insn_aux_data;
+	struct bpf_func_state *func;
+	u16 live_regs;
+	int i, j;
+
+	for (i = vstate->curframe; i >= 0; i--) {
+		live_regs = aux[frame_insn_idx(vstate, i)].live_regs_before;
+		func = vstate->frame[i];
+		for (j = 0; j < BPF_REG_FP; j++) {
+			if (!(live_regs & BIT(j)))
+				continue;
+			if (func->regs[j].type != SCALAR_VALUE)
+				continue;
+			mark_insn_zext(env, &func->regs[j]);
+		}
+	}
+}
+
 static int __check_reg_arg(struct bpf_verifier_env *env, struct bpf_reg_state *regs, u32 regno,
 			   enum reg_arg_type t)
 {
@@ -20208,6 +20246,8 @@ static int is_state_visited(struct bpf_verifier_env *env, int insn_idx)
 hit:
 			sl->hit_cnt++;
 
+			bpf_mark_live_subregs_zext(env, cur);
+
 			/* if previous state reached the exit with precision and
 			 * current state is equivalent to it (except precision marks)
 			 * the precision needs to be propagated back in

-- 
2.56.1

