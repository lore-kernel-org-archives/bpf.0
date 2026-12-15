Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357794;
	b=sAOR8wkso0cw9myj5AyH532MOHeiK8gWwjM9ZYUmuJzmXsraY999MKH4FC5gSf0xzpWt
	 nRoxOJ4LAnhGZqYD2stzQLEwAdveCMAMJ1uS4kHypyNGPb8U1TfHraDXbbRD3AGhvM0Bh
	 f53I7NO6ZR/v0SxZiQN93/dphrXdeLEj7PtFB+iESj2EyC/+cdEPTbmkLh7CaXs59xJj2
	 S5I/P2kwwtRbW6RsG4SkoYl+s42BgMXoCvQPCIR5TAm1TG/tvaPTjBgzhRhP988tDyBat
	 nUSw8YiY3AE2QOEcv0PJtKmt3YgRW9sXqylL6c87DeTZ0gLPvT2mH/+arDuLqf4YPSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357794;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4spxgU0utaKGJEQXJjne9FkJdrxGMcUYW5jjOtoCMeI=;
	b=1IUGakBBzngWvUs0AWOntyOKlQn3xkOEqBc6h20tCcAeyoTVjAdioWRJESoNGZjB2XlK
	 YTqi9xxVXbSEvkgpZANUeyRhs8mlg3Uq29oHj+6BxTv/Tbl04tsK9SLvh4dKqKUVcBdDw
	 xDTISaFZpNpV/GXtGv3NYvEjz/8MFDeTLUNuPyF8bRvQj8wy/wJuG7ClOQqr16ZTbS/zD
	 t7g1+aN6FicZIGBfAaGkMBUypdoDyaWDVHVT0KLDIWz7qVf/Odf+jynDJwFaUp7ophWsP
	 Q2WwSwABL7naqTxDDKTZ4g9Q+niLITSjujs7bxdlErdyJKGkIBoz+w7rL043KbcNnuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8lRcyxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ABC606A321;
	Tue, 15 Dec 2026 18:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8lRcyxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3DE1F01564;
	Tue, 15 Dec 2026 18:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357793;
	bh=4spxgU0utaKGJEQXJjne9FkJdrxGMcUYW5jjOtoCMeI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h8lRcyxnsXzvnps5KVxFoiAwFNZgbiG231Iu/DXWTgj4Xe5bLyrQ0GmwceXyjzinK
	 T09DOqSHsQmm1zF2w4gMU/YAcxtPUh2f7IygMgrRs5KyqMD4dH51XhBPzy6JHj5hAa
	 U2v1fIQIM7qIoB3mqMnyT7iSP/XzVOmnl4Qm3HPk3EFQJDjquJv5+huKfT9Ng+w+21
	 acEOt7UW8r+zMCeFUqpCK4Tr0BnhJ7n4PL3cALi+hfnGsL6mHE2f4zj3YDrnKk9MDc
	 J5k+w6IpfqDqSbwvYQcQ8px2AQZb1EynmJWpw+jvK0L7bgsaKPrZnRXC2fc9NoVN2Q
	 WtU+I7VDn3elA==
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 13:02:57 -0500
Subject: [PATCH 6.18 2/2] bpf: Mark pending zero extension of arena ptrs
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
Message-Id: <20261215-bpf-zext-6-18-v1-2-d32a88172720@kernel.org>
References: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
In-Reply-To: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>
Cc: Eduard Zingerman <eddyz87@gmail.com>, bpf@vger.kernel.org, 
 netdev@vger.kernel.org, STAR Labs SG <info@starlabs.sg>, 
 Tamir Duberstein <tamird@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3226; i=tamird@kernel.org;
 h=from:subject:message-id; bh=tlQDosK0HmlVgMbg6JxW/VP3hOVeDOCjTIZVR5WXauE=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKDTcmOizhP77u39tSrqiS2WsUd2aEaOe1PZmvqnE3X
 mvPtR0cHRNZGMS4GCzFFFkSRQ/tTU+9vUc2891xmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHQMeYgYtTAKZaxIDhf1L3jF8GuY++uv/6fflolH2cUnVGv4OZW1mNY86ZqAVf/jAyfDntfii
 7MtXo2eYVOdItDTLf/tvbMnqWpEU9TtK/dGgGNwA=
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

From: Daniel Borkmann <daniel@iogearbox.net>

bpf_mark_live_subregs_zext() marks the definitions of the registers live
at a pruning point so that a subreg_def whose only 64-bit read lies beyond
the prune is not left unmarked, but only SCALAR_VALUE currently.

PTR_TO_ARENA is the one other type that carries a real subreg_def and can
be read as a full 64-bit value: the addr_space_cast to arena (cast_kern)
records the cast insn in subreg_def, and the later 64-bit use (a load,
store or ALU64 with the pointer as source) is what marks it. The arena
access computes its address as pointer + arena_vm_start and trusts the
pointer's upper half to be zero, e.g. an indexed
'llgc %dst,off(%src,%arena)' on s390 or a 'src + arena_vm_start' add on
riscv64 and x86-64.

On x86-64 and riscv64 that upper half is cleared regardless of the mark:
x86-64 zero extends natively, and the riscv64 JIT emits its own zextw for
the cast. On a pure bpf_jit_needs_zext() architecture such as s390 the
cast_kern emits nothing and relies solely on the mark driven BPF_ZEXT_REG.
Thus, also mark the definitions of live PTR_TO_ARENA registers.

Fixes: 107e16979905 ("bpf: disable and remove registers chain based liveness")
Reported-by: STAR Labs SG <info@starlabs.sg>
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 kernel/bpf/verifier.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 99c012e60bf3..e1b6c7ec46fb 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3840,11 +3840,14 @@ static void mark_insn_zext(struct bpf_verifier_env *env,
  * which is only ever read as a sub-register also gets its definition marked,
  * at the cost of a zero extension that is not needed.
  *
- * Only scalars are considered since a live_regs_before bit does not imply that
- * the register holds a readable value: the caller saved regs of a frame below
+ * Scalars and arena pointers are considered, the two types that carry a
+ * subreg_def and can still be read as a full 64-bit value past this point.
+ * The arena case matters on a pure bpf_jit_needs_zext() architecture. Other
+ * types are skipped since a live_regs_before bit does not imply that the
+ * register holds a readable value: the caller saved regs of a frame below
  * the current one are clobbered to NOT_INIT at the call while keeping the
- * subreg_def of the call insn. Such a definition must not be marked, the call
- * insn has no destination register to zero extend.
+ * subreg_def of the call insn. Such a definition must not be marked, the
+ * call insn has no destination register to zero extend.
  */
 static void bpf_mark_live_subregs_zext(struct bpf_verifier_env *env,
 				       struct bpf_verifier_state *vstate)
@@ -3860,7 +3863,8 @@ static void bpf_mark_live_subregs_zext(struct bpf_verifier_env *env,
 		for (j = 0; j < BPF_REG_FP; j++) {
 			if (!(live_regs & BIT(j)))
 				continue;
-			if (func->regs[j].type != SCALAR_VALUE)
+			if (func->regs[j].type != SCALAR_VALUE &&
+			    func->regs[j].type != PTR_TO_ARENA)
 				continue;
 			mark_insn_zext(env, &func->regs[j]);
 		}

-- 
2.56.1

