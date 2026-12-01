Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100148;
	b=GxPXP1yj5+8G9MYJfz7g8/b8eHMco+yqBn+BHnRtCJFHK6PsFvgH2WOrXwtKfjJ/w3yU
	 XwNUT2Kt2jU+h/0P4UQAcVsXugb9gu6ZbePSvzICgwElb8FWkpQKH0ISqNn46F6nM66iO
	 VR72KyE6Mon21ksx97ycSH/fw4ptA8uhTQR99Ft9zKsEpxPkJ9W/HQ6W7eTnvusm3EkJV
	 UV6pO2Yc/LdjDGrjOGgLfshvFMlmjqNVfwz8AbZBBjKbDKUxnXrq7PI3unrTwJtG6ko3z
	 YFv3XU9XNqGtQW+lX2RwJXfVlbPhmr4uYVi3kbQrIqvxtsvd9SMMstoFPlfDGYR9Hsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=15UnvjHvr3EJqtKLsWn0KSNNDlhscewkzGyy6z81pZo=;
	b=T3WlnwMeM6wmOGpzDcu97Ep8MuVLYY1Hu7Nf6Rb0RvKFq3KoG+GKDK9xBacdOMGxEFAB
	 Wefzd36YQpYNBtaSMGewBRxhnUw0PYm6cx3M3UOJasdMahjV/QSmkxf9Q9Q+wYkkX34Z5
	 f192omr6NMfkWWYNUBXwHGgufPoAo0KWbwCg7LO4+DuxtHXcIWZV/46NFzVTsnhg5HMdR
	 qGE+IGKMx9kCsZm+tDsQ5j7pehF4vtVwbTVgzgN3NB6Dqo6eSN8Vurx5eiER3NTRao0/7
	 9fyBrWjfwe6AgXBjpmWZl+g92RKXv4NjRcn2wAcOCFUCU3eHoywhL3UqmSZ5wEcdSWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4TZYRx+;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD48606A329
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD48606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4TZYRx+
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a5ac28e9so4926724a34.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100147; x=1796704947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=15UnvjHvr3EJqtKLsWn0KSNNDlhscewkzGyy6z81pZo=;
        b=h4TZYRx+1sZ2pcnVkzxOzelR83zzDLgeayZ4GRo2f7HUaFEDiryTJHG6I7kuf+vgHR
         L7DtecsVs+wVTrSfEeeeDMVF1SLgM1KPl3BkbwdJNjtIks1KHceGsYqVgC/RHDdxzE6K
         61NqRnNA0NS3An61A2ScSsllUwmdGdGGTO2tqnubDUQex5Lz3150QSmvagSfoDAwRzXB
         0sy39gx/ewLWH7odIxgxM6PR8HOieh1r3IbJBgEc1N4O2ehqRKe4AXtSF3Aca6P0OSLb
         55WOdAXlQWgGYIdg1+59erslDdSS0P0uX5LwcGiv9wqLNsiLTAKpTGa10CbvGiU9amNJ
         jFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100147; x=1796704947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=15UnvjHvr3EJqtKLsWn0KSNNDlhscewkzGyy6z81pZo=;
        b=Xr4Ws0DXXWcIKMnZmYTM0Fq2QFtr96PYtFoIBV28Z11kq41+OY/oWqNe86VEjQmngH
         kAOcLN4TU+uukcnijP4C7NGhiaGIsSOWNdADX+ECiXHQS9EorcHreEjUJ5dqy6Q2um67
         7fssiVZP8ziF5bXDF56YuIbuCWxO+9RhI2sKgr1ccohM7aIeiSgDmudGwGw/Hs902y/m
         1jFza+JybDg47/CHl2B6HSu6+Dz+pRXagX1hP+4oq99369RhYkvIlNWiSh+qQ9pIyNCg
         u3ToruMeHz9Bc5SEexcxC6Umjp+zFKqDIkToWJ19ZXsE7U0tlAtsPLp14+vX3btWJjIf
         kLdg==
X-Gm-Message-State: APuU4Z/GtQOBGLRXCHWwuwUVue1oiS0gLy8KrWZSPevDDWL1mwwc87y9
	fq80k5D/dPwwCnzwd7Psh9ywqggrPYQkE80th7HWyNAbmSrdVk8k37JlhqUyjiwzB+U=
X-Gm-Gg: AZFdTZexZP46gtnfdnjDqMZ9T7sRp4S/tHq2DTOBipm9G+gdfa6cS75HDRgdkqP/h/j
	SV70UlyBUd4+FGsd8r/uahAMShmSEaHxiYVPF1SObzwJBydWme9yX5Y/iYVor9w/J/N93Y5tOiu
	WFhtm7e94m/FDOO9KDj4Rp4FmXhwNb2P+qcFFxC7nLdhGoSdi3y9bNytoXgXVgnMD3IEtH0E9gh
	msvdB6xkJOf3xiWpTz68bNzUqE/kG4SxWCEZhxfaCnG5TdQ1aQpIPcyE9t9qAfLYP9z1V9HlvdD
	RIylg3GgGwzqmtU9Aadl8iQFA21nbDGqcivOvMWr3asjgi2SYyD89aEMU3re3+zyeG4i5kFiZer
	WyUpZcLO+R1OyhCCMoq3FBsZiR2TU+JwEsamVDUzEts9lLmgJfk4McbUF3161xpP/rCZh699Nm2
	hTPn1Q7nsPZ2OibiXvbd6r2qxjKPDdUr1SprKsR+isXp4M/UCtdlGUkwlWi0c4o1n2X7kBe2pzr
	Sl/6sYKb1wHfE6pHH1dGgffKXjfolKmyOLn8uHeaDXV0YNcM+fGC9iRQme4gdePcRelV/sHm+kd
	tciSmWKjrbRQKWxLP0P2N+b7p/AvnPnefzQf1Gr1eDidrjUW/5T1bj5VeR8IbOxMdR8JaEPtUcb
	dpRragvobH7XjVG2gAUiEz423nWyL3OGl6AJg
X-Received: by 2002:a05:6830:34aa:b0:85e:ff79:a340 with SMTP id 46e09a7af769-863157af8a5mr42503573a34.11.1796100147172;
        Mon, 30 Nov 2026 20:42:27 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:56::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f6d33sm24768023a34.18.2026.11.30.20.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:25 -0800 (PST)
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
Subject: [PATCH bpf-next v1 47/73] bpf: Remove the stack walk of bpf_throw()
Date: Tue,  1 Dec 2026 05:39:14 +0100
Message-ID: <371b1a748170595d41456a8c2b3114d5f02535c6.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=14630; i=memxor@gmail.com; h=from:subject:message-id; bh=f7dIMEJon7eKqcVJq06Z0VqW1UWzVw1jjn9N6a4hQ3o=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb6HQQoklZd8vTZy/uvHzwnPPNtsKrY6f/MNR6OjOxLc+ rrnXO0pZGMS4GGTFFFlK/u9jMj5R+TvQdhk3zBxWJpAhDFycAjCRry8ZfrN8s3Dtv/NytaqqcIziBe P1ArvT8l9nX+HKbGRcnnBI/RHDX6GbEUanX/PoJCXsjfpVKfW9cvld39D90xjqmdy+PNDmYQcA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

bpf_throw() still has a body that walks the stack up to the main program
and calls the exception callback there. No program calls the kfunc any
more: the verifier replaces each call of it by a jump to a landing pad.
Programs and libbpf name the function, so it stays in BTF, with a
WARN_ON_ONCE() for a body.

Remove what served the walk. For each piece, what it did and what
replaces it:

  bpf_stack_walker(),             The walk from bpf_throw() up to the
  struct bpf_throw_ctx            main program. Each frame leaves
                                  through its landing pad instead.
  bpf_exception_cb                The pointer through which bpf_throw()
                                  called the exception callback. A
                                  landing pad of the main program calls
                                  the callback with a call insn.
  exception_boundary,             The bits that told a JIT to emit the
  exception_cb                    exception boundary and the prologue of
                                  the callback. Nothing sets or reads
                                  them any more.
  stack_arg_sp_adjust             Where bpf_throw() found the registers
                                  that the main program saved on x86-64.
                                  Nothing sets or reads it any more.
  real_func_cnt                   func_cnt plus the hidden subprog of the
                                  default exception callback, which no
                                  longer exists. Its readers use
                                  func_cnt.
  bpf_jit_supports_exceptions()   "The stack can be walked from a kfunc
                                  up to the main program." A program
                                  with bpf_throw() needs
                                  bpf_jit_supports_unwind() instead.

bpf_throw() was notrace, NOKPROBE_SYMBOL() and not instrumented by KASAN,
because it did not return. It is an ordinary function now.

bpf_prog_has_invocation_budget() asked bpf_jit_supports_exceptions() too,
because the report of a recursion that is out of stack walks the stack.
So a recursive program was rejected where the stack cannot be walked, on
x86-64 without ORC, with "JIT does not support recursive calls". Such a
program loads there now. When its recursion is out of stack,
arch_bpf_stack_walk() finds nothing and there is no report.

arch_bpf_stack_walk() stays: BPF streams and bpf_prog_find_from_stack()
use it.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 arch/arm64/net/bpf_jit_comp.c   | 10 -------
 arch/powerpc/net/bpf_jit_comp.c |  5 ----
 arch/s390/net/bpf_jit_comp.c    |  9 ------
 arch/x86/net/bpf_jit_comp.c     |  9 ------
 include/linux/bpf.h             |  5 ----
 include/linux/filter.h          |  5 +---
 kernel/bpf/core.c               | 15 ++++------
 kernel/bpf/fixups.c             |  2 --
 kernel/bpf/helpers.c            | 53 +++++----------------------------
 kernel/bpf/syscall.c            |  4 +--
 scripts/gdb/linux/bpf.py        |  4 +--
 11 files changed, 17 insertions(+), 104 deletions(-)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 475a7ae2c356..86f49bf96036 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -4002,16 +4002,6 @@ u64 bpf_arch_uaddress_limit(void)
 	return 0;
 }
 
-bool bpf_jit_supports_exceptions(void)
-{
-	/* We unwind through both kernel frames starting from within bpf_throw
-	 * call and BPF frames. Therefore we require FP unwinder to be enabled
-	 * to walk kernel frames and reach BPF frames in the stack trace.
-	 * ARM64 kernel is always compiled with CONFIG_FRAME_POINTER=y
-	 */
-	return true;
-}
-
 bool bpf_jit_supports_arena(void)
 {
 	return true;
diff --git a/arch/powerpc/net/bpf_jit_comp.c b/arch/powerpc/net/bpf_jit_comp.c
index b7147bb31ce3..df44afc79378 100644
--- a/arch/powerpc/net/bpf_jit_comp.c
+++ b/arch/powerpc/net/bpf_jit_comp.c
@@ -552,11 +552,6 @@ void bpf_jit_free(struct bpf_prog *fp)
 	bpf_prog_unlock_free(fp);
 }
 
-bool bpf_jit_supports_exceptions(void)
-{
-	return IS_ENABLED(CONFIG_PPC64);
-}
-
 bool bpf_jit_supports_subprog_tailcalls(void)
 {
 	return IS_ENABLED(CONFIG_PPC64);
diff --git a/arch/s390/net/bpf_jit_comp.c b/arch/s390/net/bpf_jit_comp.c
index 5d3cfa3fe49e..7f9e1c7b7b10 100644
--- a/arch/s390/net/bpf_jit_comp.c
+++ b/arch/s390/net/bpf_jit_comp.c
@@ -3059,15 +3059,6 @@ bool bpf_jit_supports_insn(struct bpf_insn *insn, bool in_arena)
 	return true;
 }
 
-bool bpf_jit_supports_exceptions(void)
-{
-	/*
-	 * Exceptions require unwinding support, which is always available,
-	 * because the kernel is always built with backchain.
-	 */
-	return true;
-}
-
 void arch_bpf_stack_walk(bool (*consume_fn)(void *, u64, u64, u64),
 			 void *cookie)
 {
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index aa0d760deeb5..3a0143c4d212 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -5141,15 +5141,6 @@ void bpf_jit_free(struct bpf_prog *prog)
 	bpf_prog_unlock_free(prog);
 }
 
-bool bpf_jit_supports_exceptions(void)
-{
-	/* We unwind through both kernel frames (starting from within bpf_throw
-	 * call) and BPF frames. Therefore we require ORC unwinder to be enabled
-	 * to walk kernel frames and reach BPF frames in the stack trace.
-	 */
-	return IS_ENABLED(CONFIG_UNWINDER_ORC);
-}
-
 bool bpf_jit_supports_private_stack(void)
 {
 	return true;
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 88dd179ff712..a8e9d12dbe80 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1918,7 +1918,6 @@ struct bpf_prog_aux {
 	u32 stack_depth;
 	u32 id;
 	u32 func_cnt; /* used by non-func prog as the number of func progs */
-	u32 real_func_cnt; /* includes hidden progs, only used for JIT and freeing progs */
 	u32 exception_callback_subprog; /* index in func[], 0 if there is none */
 	u32 func_idx; /* 0 for non-func prog, the index in func array for func prog */
 	u32 attach_btf_id; /* in-kernel BTF type id to attach to */
@@ -1949,8 +1948,6 @@ struct bpf_prog_aux {
 	bool func_proto_unreliable;
 	bool tail_call_reachable;
 	bool xdp_has_frags;
-	bool exception_cb;
-	bool exception_boundary;
 	bool jits_use_priv_stack;
 	bool priv_stack_requested;
 	bool changes_pkt_data;
@@ -2007,8 +2004,6 @@ struct bpf_prog_aux {
 	int cgroup_atype; /* enum cgroup_bpf_attach_type */
 	struct bpf_map *cgroup_storage[MAX_BPF_CGROUP_STORAGE_TYPE];
 	char name[BPF_OBJ_NAME_LEN];
-	u64 (*bpf_exception_cb)(u64 cookie, u64 sp, u64 bp, u64, u64);
-	u16 stack_arg_sp_adjust;
 	u16 freplace_link_cnt; /* counts freplace links extending this prog */
 #ifdef CONFIG_SECURITY
 	void *security;
diff --git a/include/linux/filter.h b/include/linux/filter.h
index c2ebd258e275..05a0bf8689a4 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1410,7 +1410,6 @@ u64 bpf_fault_unwind_target(u64 end);
 bool bpf_jit_supports_stack_args(void);
 bool bpf_jit_supports_arena_args(void);
 bool bpf_jit_supports_far_kfunc_call(void);
-bool bpf_jit_supports_exceptions(void);
 bool bpf_jit_supports_ptr_xchg(void);
 bool bpf_jit_supports_arena(void);
 bool bpf_jit_supports_insn(struct bpf_insn *insn, bool in_arena);
@@ -1427,13 +1426,11 @@ bool bpf_jit_supports_fsession(void);
  *    emit_stack_check() knows.
  *  - All may_goto of the prog share one time slice. That is the timed form, which only JITed
  *    progs get, see bpf_do_misc_fixups(). The other form counts in each frame.
- *  - A walk of the stack finds the prog when there is no room, to tell user space, see
- *    bpf_prog_report_recursion().
  */
 static inline bool bpf_prog_has_invocation_budget(const struct bpf_prog *prog)
 {
 	return (IS_ENABLED(CONFIG_X86_64) || IS_ENABLED(CONFIG_ARM64)) && prog->jit_requested &&
-	       bpf_jit_supports_timed_may_goto() && bpf_jit_supports_exceptions();
+	       bpf_jit_supports_timed_may_goto();
 }
 
 struct bpf_jit_arg_abi {
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 3582cde3cfe3..52fbca734d13 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -844,7 +844,7 @@ static void bpf_prog_kallsyms_del_subprogs(struct bpf_prog *fp)
 {
 	int i;
 
-	for (i = 0; i < fp->aux->real_func_cnt; i++)
+	for (i = 0; i < fp->aux->func_cnt; i++)
 		bpf_prog_kallsyms_del(fp->aux->func[i]);
 }
 
@@ -1636,7 +1636,7 @@ int bpf_jit_get_func_addr(const struct bpf_prog *prog,
 		if (!extra_pass)
 			addr = NULL;
 		else if (prog->aux->func &&
-			 imm >= 0 && imm < prog->aux->real_func_cnt)
+			 imm >= 0 && imm < prog->aux->func_cnt)
 			addr = (u8 *)prog->aux->func[imm]->bpf_func;
 		else
 			return -EINVAL;
@@ -3586,7 +3586,7 @@ static void bpf_prog_free_images(struct work_struct *work)
 	int i;
 
 	aux = container_of(to_rcu_work(work), struct bpf_prog_aux, rwork);
-	for (i = 0; i < aux->real_func_cnt; i++) {
+	for (i = 0; i < aux->func_cnt; i++) {
 		/* We can just unlink the subprog poke descriptor table as
 		 * it was originally linked to the main program and is also
 		 * released along with it.
@@ -3594,7 +3594,7 @@ static void bpf_prog_free_images(struct work_struct *work)
 		aux->func[i]->aux->poke_tab = NULL;
 		bpf_jit_free(aux->func[i]);
 	}
-	if (aux->real_func_cnt) {
+	if (aux->func_cnt) {
 		kvfree(aux->func);
 		bpf_prog_unlock_free(aux->prog);
 	} else {
@@ -3612,7 +3612,7 @@ static void bpf_prog_free_deferred(struct work_struct *work)
 	 * A prog that still runs when its last reference goes needs its symbols,
 	 * by which its exception table is found.  It has ended by now.
 	 */
-	ksyms = aux->real_func_cnt || !list_empty(&aux->ksym.lnode);
+	ksyms = aux->func_cnt || !list_empty(&aux->ksym.lnode);
 	bpf_prog_kallsyms_del_all(aux->prog);
 #ifdef CONFIG_BPF_SYSCALL
 	bpf_free_kfunc_btf_tab(aux->kfunc_btf_tab);
@@ -4042,11 +4042,6 @@ int __weak bpf_arch_text_invalidate(void *dst, size_t len)
 	return -ENOTSUPP;
 }
 
-bool __weak bpf_jit_supports_exceptions(void)
-{
-	return false;
-}
-
 bool __weak bpf_jit_supports_private_stack(void)
 {
 	return false;
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 91aba7d99290..97e147cc73ab 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -2177,7 +2177,6 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 		 */
 		func[i]->aux->func = func;
 		func[i]->aux->func_cnt = env->subprog_cnt;
-		func[i]->aux->real_func_cnt = env->subprog_cnt;
 	}
 	for (i = 0; i < env->subprog_cnt; i++) {
 		old_bpf_func = func[i]->bpf_func;
@@ -2238,7 +2237,6 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 	prog->aux->fault_pad = func[0]->aux->fault_pad;
 	prog->aux->func = func;
 	prog->aux->func_cnt = env->subprog_cnt;
-	prog->aux->real_func_cnt = env->subprog_cnt;
 	prog->aux->exception_callback_subprog = env->exception_callback_subprog;
 	bpf_prog_jit_attempt_done(prog);
 	return 0;
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index d59b1d27324d..1c637c70b1da 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -3509,53 +3509,14 @@ __bpf_kfunc void bpf_rcu_read_unlock(void)
 	rcu_read_unlock();
 }
 
-struct bpf_throw_ctx {
-	struct bpf_prog_aux *aux;
-	u64 sp;
-	u64 bp;
-	int cnt;
-};
-
-static bool bpf_stack_walker(void *cookie, u64 ip, u64 sp, u64 bp)
+/*
+ * Never called: the verifier replaces each call with a jump to a landing pad, see
+ * kernel/bpf/pads.c. The function stays so that programs find it in BTF.
+ */
+__bpf_kfunc void bpf_throw(u64 cookie)
 {
-	struct bpf_throw_ctx *ctx = cookie;
-	struct bpf_prog *prog;
-
-	/*
-	 * The RCU read lock is held to safely traverse the latch tree, but we
-	 * don't need its protection when accessing the prog, since it has an
-	 * active stack frame on the current stack trace, and won't disappear.
-	 */
-	rcu_read_lock();
-	prog = bpf_prog_ksym_find(ip);
-	rcu_read_unlock();
-	if (!prog)
-		return !ctx->cnt;
-	ctx->cnt++;
-	if (bpf_is_subprog(prog))
-		return true;
-	ctx->aux = prog->aux;
-	ctx->sp = sp;
-	ctx->bp = bp;
-	return false;
-}
-
-/* It does not return. What a tracer keeps for the return would stay behind, redzones too. */
-__bpf_kfunc notrace __no_sanitize_address void bpf_throw(u64 cookie)
-{
-	struct bpf_throw_ctx ctx = {};
-
-	arch_bpf_stack_walk(bpf_stack_walker, &ctx);
-	WARN_ON_ONCE(!ctx.aux);
-	if (ctx.aux)
-		WARN_ON_ONCE(!ctx.aux->exception_boundary);
-	WARN_ON_ONCE(!ctx.bp);
-	WARN_ON_ONCE(!ctx.cnt);
-	/* arm64 drops one entry of the shadow call stack, don't move the call to a callee */
-	ctx.aux->bpf_exception_cb(cookie, ctx.sp + ctx.aux->stack_arg_sp_adjust, ctx.bp, 0, 0);
-	WARN(1, "A call to BPF exception callback should never return\n");
-}
-NOKPROBE_SYMBOL(bpf_throw);
+	WARN_ON_ONCE(1);
+}
 
 __bpf_kfunc int bpf_wq_init(struct bpf_wq *wq, void *p__const_map, unsigned int flags)
 {
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 198438b95849..70112c2c1e40 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3216,7 +3216,7 @@ static int bpf_prog_load(union bpf_attr *attr, bpfptr_t uattr, struct bpf_log_at
 	 * period before we can tear down JIT memory since symbols
 	 * are already exposed under kallsyms.
 	 */
-	__bpf_prog_put_noref(prog, prog->aux->real_func_cnt);
+	__bpf_prog_put_noref(prog, prog->aux->func_cnt);
 	return err;
 
 free_prog:
@@ -5071,7 +5071,7 @@ static int bpf_prog_map_addrs(const struct bpf_prog *prog, struct maple_tree *mt
 /* the id of the subprog that starts at insn 'start' */
 static u32 bpf_prog_find_func(const struct bpf_prog *prog, u32 start)
 {
-	u32 l = 0, r = prog->aux->real_func_cnt, m;
+	u32 l = 0, r = prog->aux->func_cnt, m;
 
 	while (r - l > 1) {
 		m = (l + r) / 2;
diff --git a/scripts/gdb/linux/bpf.py b/scripts/gdb/linux/bpf.py
index 1870534ef6f9..3a6d69d7ed5b 100644
--- a/scripts/gdb/linux/bpf.py
+++ b/scripts/gdb/linux/bpf.py
@@ -88,8 +88,8 @@ def list_progs():
         # func[0] is the current prog.
         aux = prog["aux"]
         func = aux["func"]
-        real_func_cnt = int(aux["real_func_cnt"])
-        for i in range(1, real_func_cnt):
+        func_cnt = int(aux["func_cnt"])
+        for i in range(1, func_cnt):
             progs.append(func[i])
     return progs
 
-- 
2.53.1-Meta

