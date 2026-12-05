Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441920;
	b=bpKc5Zoo4epLqGiw1IF0AHVNLklOBKZI4I5UE/eARI9DZHVxKqF7YrVjNxzKbLQaSq3A
	 m9/95hvzkHQ/wz8DaOM6KhhiIPni9x1U2eeA0H9HGKL+R/XviE47HOryCs4TA1vZoTVVQ
	 5h5sZ0NyPcIAJiB9A86dlDSEhFcpIWcqBfL+e0ovm2IvCzjdVOayaUDaZnXQfnrstvy0S
	 /BWZ+rz6mI+eD6eJCX30RNmgSm/JCPoM9NElQtiifFLoPl9L0LNNTKSKkgbKafOsbPB/c
	 j/i4dKL7ig/yDx1PSSLikiJ1U7Pw53uq1FThqITFaBsFisRK7fnR9OOtUXPrTsiG2og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FeSkxNN+xelaorOpSgfUfWqjzNB+2dZDmb18QeAqrZQ=;
	b=0U0mJC1Hw4QFA/TqlDgTQkMLjc3lEH/sskOKmwiXXsU4o4GKmO++eZzEZVcCg7kjB3/u
	 fQhZyRBtBvR/DZjdpoShoMc3u5+xTv+xnn1vgBBrG80KXuBSN/BlUnTgnu+mbP9T68sZx
	 ISveMpLU3kzazdt/L17ZIfhrLQTdE7lmdrKQP3IOnjs4Tfkc9oOsYZ0YYLNBQQDVyB0ET
	 k40WzC7Y0HGlgQlJy6VjK/j7AVBHrge14VgBDdA583tN/I7HLMpm0Im1HO5jzZOcrT4LC
	 KXutvQqTaay7ColWXUDt500UOeeei4Cy83UlimfUTCAW9EoeggXxe7uK2W3fEyfC/gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dquc6GGW;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEAB606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 03:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEAB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dquc6GGW
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0481b35c9so11957695ad.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 19:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796441919; x=1797046719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeSkxNN+xelaorOpSgfUfWqjzNB+2dZDmb18QeAqrZQ=;
        b=Dquc6GGWaP2sr68JWm7vOEaNwjfIB/Y9kbSniDDP/zf4F6fh6mIhsXOS0rhPDFDEst
         wmd5yM2igMVLtTfjcOHDFsYIAB4i2f+jyWE39YR+wGs9R4qMbDWQwKux5e8P7hd98PWF
         eyoZzQK2lDLDLBzh8psg6QhlNzvI6BDp/6uTaeike968ZqRT7YgF/LsoFlF037mXcjKh
         wgn04jH4u9Vvzquni+M0plEL7owzGLIs2fGc1iMmSdm67Hi2Qt7ldBv0zLVnNYkNJvvd
         ZNdCq8izZLALU/A71BryO/93zEsNJhB4LJuHl7Bxp7ZOXW0Cm9nWnqSyvukV9WFO8zHe
         6eNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441919; x=1797046719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FeSkxNN+xelaorOpSgfUfWqjzNB+2dZDmb18QeAqrZQ=;
        b=z0WZGAhD4vAD+aDN78aofsyty1zt9HrZ2wZIi74wiC1cRpYJnRf3fRvxZYw9XCUCl/
         u3iDvnzpYvRVJrVmgs2MeEBYOpVtimy40CHt1nRbpUbisz5YxB8NKW1VYDCSTGgqqa7+
         R1NLOW4UB5VuvRO1x9YE7uw7BMwg+1ZB69J3I5GXzRe/sJJwtaq/86sk9mu1fzvJrkOZ
         yhC7ywcnpVq/GVfBHE1NAG2GsYLH/X+FSBBfP19m73RWK83IK8CNAZnsf3cHqgFzqAN2
         E7XeJSKNGq9WocXHL1v2FYHmDSEvHR86ty7WAuL5JXSsjk6OThEK9dYzxGVZsjNjNtle
         xTGQ==
X-Gm-Message-State: AB4q+uH8IodGCpP6lIFaca0fqT/16UNCCGnyfuLv023tosJwqu8L0lrK
	SqpvyyhJ8z5TCUTZTeu2b8hIL4XsIz/S2cZ7OgD9JO/2TItr1leKate179v5Mg==
X-Gm-Gg: AZFdTZeK4nBKP+1Fqd5vnltM4oB8CbHXBVE84xSkps4oP8EFAtGxwlFcm5EElLIiDvn
	0pmu7pFODdi6nCYdDckoVUcfr5bKnP5jZ/BJmBVM215lHNsTskKlE8S5oMpKqH7/xn9CEAzc2t8
	8ScARqYth8oKviJwoUZWQNdOBdj3MyiWDYt4yMXtCJe9BF8UU9rKm4tVVy1zYMJsLFmqkZ25bj0
	TcZNbFtMKdR0I5M4JO56rlDFKY0bank4rUPecftADmHitSvTyFuhe7iZTjEKXdMi0R44GzaHzC8
	b/O4HWTJBgAQMSuvgShC3kpmKKG7DnymtxCM1ttJMJ6TU70pSXvFD9kjbLhyQDyEvIy1WIDID1o
	NW9sD3vsKDUhahsKUhiZ5HMLizHLktx1gv0UWbnjeVnzKmgHUvK5/AE6+VOHpmXAANkYqZ0KWyS
	4wxMald6yOqyTXghsiqGhipvydpuY2UqLrXvotx0VS+1gdR6+01JnlajQH2dGkC25OtOfHB1Cox
	N405tlHYJJHBvjIA6FDsfTweC1w82WkbRsG2gggE7fgowTvqXSY6JQ2+SG55fZ+QSzL52GIFuFh
	eY2nQYqvVQhXMUTHwOeQs7JI3Rw2d0rOC/mkb2myfx2srDbrSqBDbUHQzshnorYtQbEY8vczEpp
	lseqLure6Mx/rzmUo9jNrpi2JLex1Ypjnvcf/MnaABCAeApYbkAvyDx0emgALGMzCPXheiNHBl7
	Bl19McI1QUKZFrso+yLgrC
X-Received: by 2002:a17:90b:2590:b0:3ac:a11a:7c7f with SMTP id 98e67ed59e1d1-3b5e0622a0fmr3044236a91.23.1796441918583;
        Fri, 04 Dec 2026 19:38:38 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm6534585a91.6.2026.12.04.19.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:38:38 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 6/7] bpf: Keep the state of may_goto in the task on other archs
Date: Sat,  5 Dec 2026 03:38:00 +0000
Message-ID: <20261205033801.1046411-7-alexei.starovoitov@gmail.com>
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

riscv, powerpc, loongarch and s390 still count in per-cpu memory that
invocations of the prog share. Count in current->bpf_may_goto_state
instead. The main prog saves it at entry and restores it at exit, so
invocations can nest.

Remove the per-cpu memory and the code that saved and restored it.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/loongarch/net/bpf_timed_may_goto.S       |   9 +-
 arch/powerpc/net/bpf_timed_may_goto.S         |  10 +-
 arch/riscv/net/bpf_timed_may_goto.S           |   8 +-
 arch/s390/net/bpf_timed_may_goto.S            |   2 +-
 include/linux/bpf.h                           |   4 +-
 include/linux/filter.h                        |  15 --
 kernel/bpf/core.c                             |  63 ------
 kernel/bpf/fixups.c                           | 209 +++++++++---------
 kernel/bpf/helpers.c                          |  15 +-
 kernel/bpf/stream.c                           |   4 +-
 .../selftests/bpf/prog_tests/timed_may_goto.c |   2 +-
 .../selftests/bpf/progs/timed_may_goto.c      |  14 +-
 .../bpf/progs/verifier_bpf_fastcall.c         |  35 ++-
 .../selftests/bpf/progs/verifier_budget.c     |   5 +-
 .../selftests/bpf/progs/verifier_may_goto_1.c |  52 +++--
 .../selftests/bpf/progs/verifier_patch_list.c |  24 +-
 16 files changed, 192 insertions(+), 279 deletions(-)

diff --git a/arch/loongarch/net/bpf_timed_may_goto.S b/arch/loongarch/net/bpf_timed_may_goto.S
index 4aaca029404b..91bec021f141 100644
--- a/arch/loongarch/net/bpf_timed_may_goto.S
+++ b/arch/loongarch/net/bpf_timed_may_goto.S
@@ -21,13 +21,10 @@ SYM_FUNC_START(arch_bpf_timed_may_goto)
 	st.d		a3, sp, 40
 	st.d		a4, sp, 48
 
-	/*
-	 * BPF_REG_AX (t0) holds the pointer to the count and timestamp;
-	 * pass it as the first argument in a0.
-	 */
+	/* BPF_REG_AX (t0) holds the state of may_goto; pass it as the first argument in a0. */
 	move		a0, t0
-	bl		bpf_check_timed_may_goto
-	/* BPF_REG_AX (t0) will be stored into count, so move the return value to it. */
+	bl		bpf_may_goto_slowpath
+	/* BPF_REG_AX (t0) will be stored into the state, so move the return value to it. */
 	move		t0, a0
 
 	ld.d		ra, sp, 56
diff --git a/arch/powerpc/net/bpf_timed_may_goto.S b/arch/powerpc/net/bpf_timed_may_goto.S
index b8ae9885eb31..1d9dbc6abdd1 100644
--- a/arch/powerpc/net/bpf_timed_may_goto.S
+++ b/arch/powerpc/net/bpf_timed_may_goto.S
@@ -8,11 +8,11 @@
  * arch_bpf_timed_may_goto() trampoline for powerpc64
  *
  * Custom BPF convention (verifier/JIT):
- *	- input:  pointer to count and timestamp in BPF_REG_AX (r12)
- *	- output: updated count in BPF_REG_AX (r12)
+ *	- input:  state of may_goto in BPF_REG_AX (r12)
+ *	- output: updated state in BPF_REG_AX (r12)
  *
- * Call bpf_check_timed_may_goto(ptr) with normal powerpc64 ABI:
- * 	- r3 = ptr, return in r3
+ * Call bpf_may_goto_slowpath(state) with normal powerpc64 ABI:
+ * 	- r3 = state, return in r3
  *
  * Preserve BPF regs R0-R5 (mapping: r8, r3-r7).
  */
@@ -33,7 +33,7 @@ SYM_FUNC_START(arch_bpf_timed_may_goto)
 
 	/* r3 = BPF_REG_AX (r12) */
 	mr      r3, r12
-	bl      CFUNC(bpf_check_timed_may_goto)
+	bl      CFUNC(bpf_may_goto_slowpath)
 
 	/* Put return value back into AX */
 	mr      r12, r3
diff --git a/arch/riscv/net/bpf_timed_may_goto.S b/arch/riscv/net/bpf_timed_may_goto.S
index 2ce1c89c913e..61af456151a1 100644
--- a/arch/riscv/net/bpf_timed_may_goto.S
+++ b/arch/riscv/net/bpf_timed_may_goto.S
@@ -6,10 +6,10 @@
 
 /*
  * Trampoline for the BPF timed may_goto loop bound. Custom calling convention:
- *	- input:  pointer to count and timestamp in BPF_REG_AX (t0)
- *	- output: updated count in BPF_REG_AX (t0)
+ *	- input:  state of may_goto in BPF_REG_AX (t0)
+ *	- output: updated state in BPF_REG_AX (t0)
  *
- * Calls bpf_check_timed_may_goto(ptr) with the standard RISC-V ABI. BPF R0-R5
+ * Calls bpf_may_goto_slowpath(state) with the standard RISC-V ABI. BPF R0-R5
  * (t6, a0-a4) and stack arguments 6-8 (a5-a7) are saved across the call.
  */
 
@@ -32,7 +32,7 @@ SYM_FUNC_START(arch_bpf_timed_may_goto)
 	REG_S	a7, 8*SZREG(sp)
 
 	mv	a0, t0
-	call	bpf_check_timed_may_goto
+	call	bpf_may_goto_slowpath
 	mv	t0, a0
 
 	/* Restore BPF registers R0-R5 */
diff --git a/arch/s390/net/bpf_timed_may_goto.S b/arch/s390/net/bpf_timed_may_goto.S
index 05f532f8c639..e910209e0047 100644
--- a/arch/s390/net/bpf_timed_may_goto.S
+++ b/arch/s390/net/bpf_timed_may_goto.S
@@ -34,7 +34,7 @@ SYM_FUNC_START(arch_bpf_timed_may_goto)
 	stg %r1,__SF_BACKCHAIN(%r15)
 
 	lgr %r2,%r12
-	brasl %r14,bpf_check_timed_may_goto
+	brasl %r14,bpf_may_goto_slowpath
 	lgr %r12,%r2
 
 	lg %r15,FRAME_SIZE+FRAME_OFF+R15_OFF(%r15)
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 40e42e8caa92..4f8d419fd824 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2000,9 +2000,7 @@ struct bpf_prog_aux {
 	bool arena_stack_entry;
 	struct bpf_prog **func;
 	struct bpf_prog_aux *main_prog_aux;
-	/* main prog: there when the prog has timed may_goto */
-	struct bpf_timed_may_goto __percpu *timed_may_goto;
-	/* main prog: the JIT gets may_goto as an insn */
+	/* main prog: the prog has timed may_goto */
 	bool has_may_goto;
 	/* the function keeps the state of may_goto in the cpu register */
 	bool may_goto_in_reg;
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 6fe38197cbbc..66dcdc86240f 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -900,17 +900,6 @@ struct bpf_binary_header {
 	u8 image[] __aligned(BPF_IMAGE_ALIGNMENT);
 };
 
-/*
- * Per-cpu memory of a prog. All may_goto of one invocation of the prog use it. An invocation is
- * one call from the kernel into the main prog, with the subprogs and sync callbacks it reaches.
- */
-struct bpf_timed_may_goto {
-	u64 count;
-	u64 timestamp;
-	/* the async callback that has set count and timestamp, see bpf_timed_may_goto_save() */
-	void *owner;
-};
-
 struct sk_filter {
 	refcount_t	refcnt;
 	struct rcu_head	rcu;
@@ -1550,12 +1539,8 @@ u32 bpf_jit_plan_arg_moves(const struct bpf_jit_arg_abi *abi,
 u64 bpf_arch_uaddress_limit(void);
 void arch_bpf_stack_walk(bool (*consume_fn)(void *cookie, u64 ip, u64 sp, u64 bp), void *cookie);
 u64 arch_bpf_timed_may_goto(void);
-u64 bpf_check_timed_may_goto(struct bpf_timed_may_goto *);
 u64 bpf_may_goto_slowpath(u64 state);
 void bpf_may_goto_clear_cnt(const struct bpf_prog *prog);
-void bpf_timed_may_goto_check_time(const struct bpf_prog *prog);
-void bpf_timed_may_goto_save(const struct bpf_prog *prog, struct bpf_timed_may_goto *saved);
-void bpf_timed_may_goto_restore(const struct bpf_prog *prog, struct bpf_timed_may_goto *saved);
 u64 bpf_prog_report_recursion(void);
 u64 bpf_prog_report_cancelled(struct bpf_prog_aux *aux);
 void bpf_prog_cancelled_to_kernel(unsigned long ip);
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 933c19556725..4249abbf6ae4 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -294,7 +294,6 @@ void __bpf_prog_free(struct bpf_prog *fp)
 		mutex_destroy(&fp->aux->used_maps_mutex);
 		mutex_destroy(&fp->aux->dst_mutex);
 		kfree(fp->aux->poke_tab);
-		free_percpu(fp->aux->timed_may_goto);
 		kfree(fp->aux);
 	}
 	free_percpu(fp->stats);
@@ -4203,68 +4202,6 @@ void bpf_prog_cancelled_to_kernel(unsigned long ip)
 		st_ops->cancelled(prog);
 }
 
-u64 bpf_check_timed_may_goto(struct bpf_timed_may_goto *p)
-{
-	u64 time = ktime_get_mono_fast_ns();
-
-	/* Populate the timestamp for this stack frame, and refresh count. */
-	if (!p->timestamp) {
-		p->timestamp = time;
-		return BPF_MAX_TIMED_LOOPS;
-	}
-	/*
-	 * Check if we've exhausted our time slice, and zero count. An invocation that preempted
-	 * this one after the clock was read could have stored a later timestamp.
-	 */
-	if (unlikely((s64)(time - p->timestamp) >= (s64)(NSEC_PER_SEC / 4))) {
-		bpf_prog_report_may_goto_violation();
-		return 0;
-	}
-	/* Refresh the count for the stack frame. */
-	return BPF_MAX_TIMED_LOOPS;
-}
-
-/*
- * The main prog sets count and timestamp in its first insns. A call of an async callback is an
- * invocation of its own too, but it can interrupt an invocation of the prog on this cpu, or go on
- * next to one that is preempted. So its caller sets count and timestamp, and puts the old ones
- * back at the end. Not when another invocation has set them in the meantime: they are for that
- * one now.
- * The caller has disabled migration.
- */
-void bpf_timed_may_goto_save(const struct bpf_prog *prog, struct bpf_timed_may_goto *saved)
-{
-	struct bpf_timed_may_goto *cur;
-
-	if (!prog->aux->timed_may_goto)
-		return;
-	cur = this_cpu_ptr(prog->aux->timed_may_goto);
-	*saved = *cur;
-	cur->count = BPF_MAX_TIMED_LOOPS;
-	cur->timestamp = 0;
-	cur->owner = saved;
-}
-
-void bpf_timed_may_goto_restore(const struct bpf_prog *prog, struct bpf_timed_may_goto *saved)
-{
-	struct bpf_timed_may_goto *cur;
-
-	if (!prog->aux->timed_may_goto)
-		return;
-	cur = this_cpu_ptr(prog->aux->timed_may_goto);
-	if (cur->owner == saved)
-		*cur = *saved;
-}
-
-/* A walk of the stack is too long for BPF_MAX_TIMED_LOOPS trips. The next one looks at the time. */
-void bpf_timed_may_goto_check_time(const struct bpf_prog *prog)
-{
-	struct bpf_timed_may_goto __percpu *tmg = prog->aux->main_prog_aux->timed_may_goto;
-
-	if (tmg && this_cpu_read(tmg->count))
-		this_cpu_write(tmg->count, 1);
-}
-
 /* The count in @state ran out. Bit 1 of the state is 2^22 ns. The time slice is 256 ms. */
 u64 bpf_may_goto_slowpath(u64 state)
 {
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 9d4f89269711..58238249fce4 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -281,8 +281,6 @@ static void patch_list_adj_aux(struct bpf_prog *prog, struct bpf_insn_patch *p,
 		slot[i].seen = last->seen ?: i > p->self;
 		/* messages name the insn of the original program */
 		slot[i].orig_idx = last->orig_idx;
-		/* for may_goto before the insn, see bpf_insert_sites() */
-		slot[i].live_regs_before = last->live_regs_before;
 		slot[i].zext_dst = bpf_insn_def32(prog, &patch[i]) >= 0;
 		/*
 		 * A copy of the patched insn keeps its marking. Any other
@@ -1016,10 +1014,6 @@ static int insert_slot_stores(struct bpf_verifier_env *env, struct bpf_insn *buf
  * pad:	the releases		each site has its own pad, see collect_pads()
  *	r0 = bpf_cancelled_retval()
  *	cancel_exit		or exit, see unwind_exit_insn()
- *
- * bpf_do_misc_fixups() keeps the address of the count of may_goto in a register that is
- * dead at the may_goto. What is live in front of the insn is live in front of its guard.
- * Nothing else is: a landing pad reads only locations that are live before the insn.
  */
 int bpf_insert_sites(struct bpf_verifier_env *env)
 {
@@ -1218,17 +1212,7 @@ int bpf_insert_recursion_checks(struct bpf_verifier_env *env)
 		if (err)
 			return err;
 	}
-	err = bpf_patch_list_commit(env);
-	if (err)
-		return err;
-	/* may_goto keeps the address of its count in a register that is dead: R0 */
-	for (s = 1; s < env->subprog_cnt; s++) {
-		if (!si[s].recursive)
-			continue;
-		n = si[s].start + is_arena_sp_adj(&env->prog->insnsi[si[s].start]);
-		env->insn_aux_data[n].live_regs_before = (u16)~BIT(BPF_REG_0);
-	}
-	return 0;
+	return bpf_patch_list_commit(env);
 }
 
 static void free_loop(struct bpf_loop *loop)
@@ -2692,38 +2676,61 @@ int bpf_fixup_call_args(struct bpf_verifier_env *env)
 }
 
 /*
- * Timed may_goto. All may_goto of a prog use one count and one timestamp: per-cpu memory of the
- * prog, set in the first insns of the main prog, and by the callers of async callbacks.
- * @reg holds the address. It is a register that is dead at the may_goto, or R0 that is saved at
- * @save_off in the stack. @jmp is the insn that goes where may_goto goes.
+ * Timed may_goto for a JIT without bpf_jit_supports_may_goto_insn(). The state of the invocation
+ * is in current->bpf_may_goto_state all the time. The JIT inlines the call that gets the task,
+ * which writes R0 only. Constant blinding of 'r0 += imm' uses AX, so the address of the state is
+ * computed before the state is loaded into AX.
  */
-static int may_goto_expand_timed(struct bpf_insn *insn_buf, int *jmp,
-				 struct bpf_timed_may_goto __percpu *tmg, int reg, int save_off)
+#define CALL_GET_CURRENT_TASK	\
+	BPF_RAW_INSN(BPF_JMP | BPF_CALL, 0, 0, 0, BPF_FUNC_get_current_task)
+#define ADD_MAY_GOTO_STATE_OFF	\
+	BPF_ALU64_IMM(BPF_ADD, BPF_REG_0, offsetof(struct task_struct, bpf_may_goto_state))
+
+/*
+ * Main prog @sub saves the state that it finds in the task, inits its own and restores the saved
+ * one at each exit. A tail call can fall through: swap the two before it and after it.
+ */
+static int insert_may_goto_save_restore(struct bpf_verifier_env *env,
+					struct bpf_subprog_info *sub)
 {
-	struct bpf_insn ld_tmg[] = { BPF_LD_IMM64(reg, (__force unsigned long)tmg) };
-	int cnt = 0;
+	int i, err, off = -(round_up(sub->stack_depth, 8) + 8);
+	/* R0 is dead at the entry */
+	const struct bpf_insn prologue[] = {
+		CALL_GET_CURRENT_TASK,
+		ADD_MAY_GOTO_STATE_OFF,
+		BPF_LDX_MEM(BPF_DW, BPF_REG_AX, BPF_REG_0, 0),
+		BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_AX, off),
+		BPF_MOV64_IMM(BPF_REG_AX, BPF_MAY_GOTO_INIT_STATE >> BPF_MAY_GOTO_CNT_SHIFT),
+		BPF_ALU64_IMM(BPF_LSH, BPF_REG_AX, BPF_MAY_GOTO_CNT_SHIFT),
+		BPF_STX_MEM(BPF_DW, BPF_REG_0, BPF_REG_AX, 0),
+	};
+	/* R4 and R5 are dead at exit and around a tail call */
+	struct bpf_insn swap[] = {
+		BPF_MOV64_REG(BPF_REG_4, BPF_REG_0),
+		CALL_GET_CURRENT_TASK,
+		ADD_MAY_GOTO_STATE_OFF,
+		BPF_LDX_MEM(BPF_DW, BPF_REG_5, BPF_REG_0, 0),
+		BPF_LDX_MEM(BPF_DW, BPF_REG_AX, BPF_REG_FP, off),
+		BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_5, off),
+		BPF_STX_MEM(BPF_DW, BPF_REG_0, BPF_REG_AX, 0),
+		BPF_MOV64_REG(BPF_REG_0, BPF_REG_4),
+		{},
+	};
+	const int n = ARRAY_SIZE(swap) - 1;
 
-	if (save_off)
-		insn_buf[cnt++] = BPF_STX_MEM(BPF_DW, BPF_REG_10, reg, save_off);
-	insn_buf[cnt++] = ld_tmg[0];
-	insn_buf[cnt++] = ld_tmg[1];
-	insn_buf[cnt++] = BPF_MOV64_PERCPU_REG(reg, reg);
-	insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, BPF_REG_AX, reg, 0);
-	if (save_off) {
-		insn_buf[cnt++] = BPF_JMP_IMM(BPF_JNE, BPF_REG_AX, 0, 2);
-		insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, reg, BPF_REG_10, save_off);
+	sub->stack_depth = -off;
+	/* jumps to the first insn of the subprog skip the prologue */
+	err = bpf_patch_list_insert(env, sub->start, prologue, ARRAY_SIZE(prologue));
+	for (i = sub->start; i < sub[1].start && !err; i++) {
+		swap[n] = env->prog->insnsi[i];
+		if (swap[n].code != (BPF_JMP | BPF_EXIT) &&
+		    swap[n].code != (BPF_JMP | BPF_TAIL_CALL))
+			continue;
+		err = PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, swap, n + 1));
+		if (!err && swap[n].code == (BPF_JMP | BPF_TAIL_CALL))
+			err = bpf_patch_list_append(env, i, swap, n);
 	}
-	*jmp = cnt;
-	insn_buf[cnt++] = save_off ? BPF_JMP32_A(0) : BPF_JMP_IMM(BPF_JEQ, BPF_REG_AX, 0, 0);
-	insn_buf[cnt++] = BPF_ALU64_IMM(BPF_SUB, BPF_REG_AX, 1);
-	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JNE, BPF_REG_AX, 0, 2);
-	/* AX is the argument and the return value */
-	insn_buf[cnt++] = BPF_MOV64_REG(BPF_REG_AX, reg);
-	insn_buf[cnt++] = BPF_EMIT_CALL(arch_bpf_timed_may_goto);
-	insn_buf[cnt++] = BPF_STX_MEM(BPF_DW, reg, BPF_REG_AX, 0);
-	if (save_off)
-		insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, reg, BPF_REG_10, save_off);
-	return cnt;
+	return err;
 }
 
 /* Only bpf_loop() or bpf_for_each_map_elem() call it. Their loop ends when it returns 1. */
@@ -3130,7 +3137,6 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 	/* arch_bpf_timed_may_goto() has a calling convention of its own: for JITs only */
 	bool timed_may_goto = prog->jit_requested && bpf_jit_supports_timed_may_goto();
 	bool may_goto_insn = timed_may_goto && bpf_jit_supports_may_goto_insn();
-	struct bpf_timed_may_goto __percpu *tmg = NULL;
 
 	for (i = 0; i < insn_cnt;) {
 		env->insn_aux_data[i].calls_sync_cb = bpf_is_sync_callback_calling_insn(insn);
@@ -3372,32 +3378,32 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 			prog->aux->has_may_goto = true;
 			goto next_insn;
 		} else if (bpf_is_may_goto_insn(insn) && timed_may_goto) {
-			u16 live = env->insn_aux_data[i].live_regs_before;
-			int reg, jmp, save_off = 0, to = i + insn->off + 1;
+			int stack_off = -stack_depth - 8, to = i + insn->off + 1;
 
-			/* a register that is dead here holds the address of the count */
-			for (reg = BPF_REG_0; reg <= BPF_REG_9; reg++)
-				if (!(live & BIT(reg)))
-					break;
-			if (reg > BPF_REG_9) {
-				reg = BPF_REG_0;
-				save_off = -stack_depth - 8;
-				stack_depth_extra = 8;
-			}
-			if (!tmg) {
-				tmg = alloc_percpu_gfp(struct bpf_timed_may_goto,
-						       BPF_VERIFIER_GFP);
-				if (!tmg)
-					return -ENOMEM;
-				prog->aux->timed_may_goto = tmg;
-			}
+			if (verifier_bug_if(!bpf_jit_inlines_helper_call(BPF_FUNC_get_current_task),
+					    env, "JIT does not inline current"))
+				return -EFAULT;
+			stack_depth_extra = 8;
+			insn_buf[0] = BPF_STX_MEM(BPF_DW, BPF_REG_10, BPF_REG_0, stack_off);
+			insn_buf[1] = CALL_GET_CURRENT_TASK;
+			insn_buf[2] = ADD_MAY_GOTO_STATE_OFF;
+			insn_buf[3] = BPF_LDX_MEM(BPF_DW, BPF_REG_AX, BPF_REG_0, 0);
+			insn_buf[4] = BPF_ALU64_IMM(BPF_SUB, BPF_REG_AX, BPF_MAY_GOTO_CNT_ONE);
+			insn_buf[5] = BPF_JMP_IMM(BPF_JSGE, BPF_REG_AX, 0, 2);
+			/* Expired: skip the store. AX stays negative on this path only. */
+			insn_buf[6] = BPF_JMP_IMM(BPF_JSET, BPF_REG_AX, BPF_MAY_GOTO_EXPIRED, 2);
+			/* AX is the argument and the return value */
+			insn_buf[7] = BPF_EMIT_CALL(arch_bpf_timed_may_goto);
+			insn_buf[8] = BPF_STX_MEM(BPF_DW, BPF_REG_0, BPF_REG_AX, 0);
+			insn_buf[9] = BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_10, stack_off);
+			insn_buf[10] = BPF_JMP_IMM(BPF_JSLT, BPF_REG_AX, 0, 0);
 			prog->jit_required = 1;
-			cnt = may_goto_expand_timed(insn_buf, &jmp, tmg, reg, save_off);
+			prog->aux->has_may_goto = true;
 
-			insn = bpf_patch_list_add(env, i, insn_buf, cnt);
+			insn = bpf_patch_list_add(env, i, insn_buf, 11);
 			if (IS_ERR(insn))
 				return PTR_ERR(insn);
-			bpf_patch_list_jump(&env->patch_list, insn - (cnt - 1 - jmp), to, 0);
+			bpf_patch_list_jump(&env->patch_list, insn, to, 0);
 			goto next_insn;
 		} else if (bpf_is_may_goto_insn(insn)) {
 			int stack_off = -stack_depth - 8, to = i + insn->off + 1;
@@ -3948,18 +3954,20 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 		return ret;
 	prog = env->prog;
 
-	ret = prog->aux->has_may_goto ? bpf_insert_may_goto_spills(env) : 0;
+	ret = prog->aux->has_may_goto && may_goto_insn ? bpf_insert_may_goto_spills(env) : 0;
 	if (ret)
 		return ret;
 
-	env->prog->aux->stack_depth = subprogs[0].stack_depth;
 	for (i = 0; i < env->subprog_cnt; i++) {
 		int stack_slots = subprogs[i].stack_extra / 8;
-		/* an invocation begins, see bpf_timed_may_goto_save() for async callbacks */
-		bool main_prog = tmg && subprogs[i].main;
-		bool loop_cb = tmg && is_loop_cb_only(&subprogs[i]);
+		bool in_task = prog->aux->has_may_goto && !may_goto_insn;
 
-		if (timed_may_goto ? !main_prog && !loop_cb : !stack_slots)
+		/* an invocation begins, see bpf_run_async_cb() for async callbacks */
+		ret = in_task && subprogs[i].main ?
+		      insert_may_goto_save_restore(env, &subprogs[i]) : 0;
+		if (ret)
+			return ret;
+		if (timed_may_goto ? !in_task || !is_loop_cb_only(&subprogs[i]) : !stack_slots)
 			continue;
 		if (stack_slots > 1) {
 			verifier_bug(env, "stack_slots supports may_goto only");
@@ -3969,42 +3977,24 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 		cnt = 0;
 		stack_depth = subprogs[i].stack_depth;
 		if (timed_may_goto) {
-			struct bpf_insn ld_tmg[] = {
-				BPF_LD_IMM64(BPF_REG_0, (__force unsigned long)tmg)
-			};
-			int count_off = offsetof(struct bpf_timed_may_goto, count);
-			int timestamp_off = offsetof(struct bpf_timed_may_goto, timestamp);
-			int owner_off = offsetof(struct bpf_timed_may_goto, owner);
-
-			/* R0 has nothing at the entry */
-			insn_buf[cnt++] = ld_tmg[0];
-			insn_buf[cnt++] = ld_tmg[1];
-			insn_buf[cnt++] = BPF_MOV64_PERCPU_REG(BPF_REG_0, BPF_REG_0);
-			if (main_prog) {
-				insn_buf[cnt++] = BPF_ST_MEM(BPF_DW, BPF_REG_0, count_off,
-							     BPF_MAX_TIMED_LOOPS);
-				insn_buf[cnt++] = BPF_ST_MEM(BPF_DW, BPF_REG_0, timestamp_off, 0);
-				insn_buf[cnt++] = BPF_ST_MEM(BPF_DW, BPF_REG_0, owner_off, 0);
-			} else {
-				/*
-				 * The time is up, but the helper would call the function again and
-				 * again. End its loop. The verifier has seen that: the loop can end
-				 * after each call.
-				 *
-				 * This check is not a site, unlike a may_goto of the program, see
-				 * check_may_goto_site(). When it ends the loop, the helper returns
-				 * the number of calls that it made, and the program continues
-				 * until its next may_goto. The main pass cannot make the check a
-				 * site: no insn of the program stands for it, and only after the
-				 * pass is it known that only loop helpers call the function and
-				 * that the program has a timed may_goto.
-				 */
-				insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_0,
-							      count_off);
-				insn_buf[cnt++] = BPF_JMP_IMM(BPF_JNE, BPF_REG_0, 0, 2);
-				insn_buf[cnt++] = BPF_MOV64_IMM(BPF_REG_0, 1);
-				insn_buf[cnt++] = BPF_EXIT_INSN();
-			}
+			/*
+			 * The time is up, but the helper would call the function again and again.
+			 * End its loop. The verifier has seen that: the loop can end after each
+			 * call.
+			 *
+			 * This check is not a site, unlike a may_goto of the program, see
+			 * check_may_goto_site(). When it ends the loop, the helper returns the
+			 * number of calls that it made, and the program continues until its next
+			 * may_goto. The main pass cannot make the check a site: no insn of the
+			 * program stands for it, and only after the pass is it known that only loop
+			 * helpers call the function and that the program has a timed may_goto.
+			 */
+			insn_buf[cnt++] = CALL_GET_CURRENT_TASK;
+			insn_buf[cnt++] = ADD_MAY_GOTO_STATE_OFF;
+			insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_0, 0);
+			insn_buf[cnt++] = BPF_ALU64_IMM(BPF_AND, BPF_REG_0, BPF_MAY_GOTO_EXPIRED);
+			insn_buf[cnt++] = BPF_JMP_IMM(BPF_JEQ, BPF_REG_0, 0, 1);
+			insn_buf[cnt++] = BPF_EXIT_INSN();
 		} else {
 			/* Add ST insn to subprog prologue to init extra stack */
 			insn_buf[cnt++] = BPF_ST_MEM(BPF_DW, BPF_REG_FP, -stack_depth,
@@ -4020,6 +4010,7 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 	if (ret)
 		return ret;
 	prog = env->prog;
+	prog->aux->stack_depth = subprogs[0].stack_depth;
 
 	/* Since poke tab is now finalized, publish aux to tracker. */
 	for (i = 0; i < prog->aux->size_poke_tab; i++) {
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index dc99c35a3eb4..f8c13f75faa4 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -1236,19 +1236,16 @@ static DEFINE_PER_CPU(struct bpf_hrtimer *, hrtimer_running);
 
 static void bpf_async_refcount_put(struct bpf_async_cb *cb);
 
-static void bpf_run_async_cb(struct bpf_prog *prog, bpf_callback_t callback_fn,
-			     struct bpf_map *map, void *key, void *value)
+static void bpf_run_async_cb(bpf_callback_t callback_fn, struct bpf_map *map, void *key,
+			     void *value)
 {
 	struct bpf_run_ctx run_ctx, *old_ctx;
-	struct bpf_timed_may_goto saved;
 	u64 old_state = READ_ONCE(current->bpf_may_goto_state);
 
 	old_ctx = bpf_set_run_ctx_prog(&run_ctx, BPF_PROG_ASYNC_CB);
-	bpf_timed_may_goto_save(prog, &saved);
 	WRITE_ONCE(current->bpf_may_goto_state, BPF_MAY_GOTO_INIT_STATE);
 	callback_fn((u64)(long)map, (u64)(long)key, (u64)(long)value, 0, 0);
 	WRITE_ONCE(current->bpf_may_goto_state, old_state);
-	bpf_timed_may_goto_restore(prog, &saved);
 	bpf_reset_run_ctx(old_ctx);
 }
 
@@ -1278,7 +1275,7 @@ static enum hrtimer_restart bpf_timer_cb(struct hrtimer *hrtimer)
 	key = map_key_from_value(map, value, &idx);
 
 	/* The return value is ignored. It need not be 0 after unwind_exit or a cancellation. */
-	bpf_run_async_cb(prog, callback_fn, map, key, value);
+	bpf_run_async_cb(callback_fn, map, key, value);
 
 	this_cpu_write(hrtimer_running, NULL);
 out:
@@ -1311,7 +1308,7 @@ static void bpf_wq_work(struct work_struct *work)
 
 	migrate_disable();
 
-	bpf_run_async_cb(prog, callback_fn, map, key, value);
+	bpf_run_async_cb(callback_fn, map, key, value);
 
 	migrate_enable();
 out:
@@ -4776,7 +4773,7 @@ static void bpf_task_work_callback(struct callback_head *cb)
 	key = (void *)map_key_from_value(ctx->map, ctx->map_val, &idx);
 
 	migrate_disable();
-	bpf_run_async_cb(ctx->prog, ctx->callback_fn, ctx->map, key, ctx->map_val);
+	bpf_run_async_cb(ctx->callback_fn, ctx->map, key, ctx->map_val);
 	migrate_enable();
 
 	bpf_task_work_ctx_reset(ctx);
@@ -5049,7 +5046,7 @@ static void bpf_rcu_run_callback(struct rcu_head *rcu)
 	smp_store_release(&rh->armed, 0);
 
 	rcu_read_lock_dont_migrate();
-	bpf_run_async_cb(prog, callback_fn, map, key, value);
+	bpf_run_async_cb(callback_fn, map, key, value);
 	rcu_read_unlock_migrate();
 
 	bpf_prog_put(prog);
diff --git a/kernel/bpf/stream.c b/kernel/bpf/stream.c
index c312e74ebd57..2352ad896073 100644
--- a/kernel/bpf/stream.c
+++ b/kernel/bpf/stream.c
@@ -562,7 +562,9 @@ int bpf_stream_stage_commit(struct bpf_stream_stage *ss, struct bpf_prog *prog,
 	struct bpf_stream *stream;
 	int ret;
 
-	bpf_timed_may_goto_check_time(prog);
+	/* without the cpu register the state is always in the task */
+	if (!bpf_jit_supports_may_goto_insn())
+		bpf_may_goto_clear_cnt(prog);
 
 	stream = bpf_stream_get(stream_id, prog->aux);
 	if (!stream)
diff --git a/tools/testing/selftests/bpf/prog_tests/timed_may_goto.c b/tools/testing/selftests/bpf/prog_tests/timed_may_goto.c
index cdba18a92d4b..82f5874ea4b6 100644
--- a/tools/testing/selftests/bpf/prog_tests/timed_may_goto.c
+++ b/tools/testing/selftests/bpf/prog_tests/timed_may_goto.c
@@ -225,7 +225,7 @@ void serial_test_timed_may_goto(void)
 	if (!ASSERT_OK_PTR(skel, "open_and_load"))
 		return;
 
-	/* Count and timestamp are per-cpu: all progs of a subtest run on one cpu. */
+	/* All progs of a subtest run on one cpu. */
 	if (!ASSERT_OK(sched_getaffinity(0, sizeof(old), &old), "getaffinity"))
 		goto out;
 	CPU_ZERO(&new);
diff --git a/tools/testing/selftests/bpf/progs/timed_may_goto.c b/tools/testing/selftests/bpf/progs/timed_may_goto.c
index e01b7e727707..250ea6ca4d9e 100644
--- a/tools/testing/selftests/bpf/progs/timed_may_goto.c
+++ b/tools/testing/selftests/bpf/progs/timed_may_goto.c
@@ -546,8 +546,8 @@ int rbtree_add(void *ctx)
 }
 
 /*
- * All registers are live at the may_goto, so it saves one of them in the stack. They are the same
- * after 70000 iterations: the loop reads the clock.
+ * All registers are live at the may_goto. They are the same after 70000 iterations: the loop
+ * reads the clock.
  */
 __naked __noinline __used
 static long regs_across_may_goto(void)
@@ -593,7 +593,7 @@ __naked void regs_across_may_goto_main(void)
 }
 
 /*
- * may_goto uses a register that is dead. In live_r0_rN() R0 - RN are live at the may_goto and the
+ * may_goto keeps live registers. In live_r0_rN() R0 - RN are live at the may_goto and the
  * next one is not. The values come from memory, so the verifier doesn't know them. Return their sum
  * and the number of iterations.
  */
@@ -746,9 +746,9 @@ static long live_fall_through(void)
  * and 6. 12 * 70000 iterations: each function reads the clock.
  */
 SEC("tc")
-__description("timed may_goto: may_goto takes a register that is dead")
+__description("timed may_goto: live registers across may_goto")
 __success __retval(840180)
-__naked void dead_reg(void)
+__naked void live_regs(void)
 {
 	asm volatile (
 		"r6 = 0;"
@@ -796,9 +796,9 @@ static bool less_all_live(struct bpf_rb_node *a, const struct bpf_rb_node *b)
  * may_goto jumps) and 4 (R2 isn't stored).
  */
 SEC("tc")
-__description("timed may_goto: may_goto takes a register that is dead, the time is up")
+__description("timed may_goto: live registers across may_goto, the time is up")
 __success __retval(181)
-int dead_reg_time_is_up(void *ctx)
+int live_regs_time_is_up(void *ctx)
 {
 	return run_stuck(less_all_live) ?: stuck_ret;
 }
diff --git a/tools/testing/selftests/bpf/progs/verifier_bpf_fastcall.c b/tools/testing/selftests/bpf/progs/verifier_bpf_fastcall.c
index bdd462f2f039..c48b612a1b70 100644
--- a/tools/testing/selftests/bpf/progs/verifier_bpf_fastcall.c
+++ b/tools/testing/selftests/bpf/progs/verifier_bpf_fastcall.c
@@ -970,30 +970,25 @@ SEC("raw_tp")
 __arch_riscv64
 __arch_loongarch
 __log_level(4)
-__msg("subprog 0 (may_goto_interaction) main {{.*}} stack 8")
-/* may_goto counter and timestamp */
-__xlated("0: r0 = ")
-__xlated("2: r0 = &(void __percpu *)(r0)")
+__msg("subprog 0 (may_goto_interaction) main {{.*}} stack 24")
+__xlated("0: call bpf_get_current_task")
 __xlated("...")
-__xlated("6: r1 = 1")
-__xlated("7: call bpf_get_smp_processor_id")
-/* may_goto expansion starts, r0 and r1 are live */
-__xlated("8: r2 = ")
-__xlated("10: r2 = &(void __percpu *)(r2)")
-__xlated("11: r13 = *(u64 *)(r2 +0)")
+__xlated("7: r1 = 1")
+__xlated("8: call bpf_get_smp_processor_id")
+/* may_goto expansion starts */
+__xlated("9: *(u64 *)(r10 -16) = r0")
+__xlated("...")
+__xlated("18: r0 = *(u64 *)(r10 -16)")
 /* when the time is up may_goto goes to the landing pad of the prog */
-__xlated("12: if r13 == 0x0 goto pc+7")
-__xlated("13: r13 -= 1")
-__xlated("14: if r13 != 0x0 goto pc+2")
-__xlated("15: r13 = r2")
-__xlated("16: call unknown")
-__xlated("17: *(u64 *)(r2 +0) = r13")
+__xlated("19: if r13 s< 0x0 goto pc+10")
 /* may_goto expansion ends */
-__xlated("18: *(u64 *)(r10 -8) = r1")
-__xlated("19: exit")
+__xlated("20: *(u64 *)(r10 -8) = r1")
+__xlated("...")
+__xlated("29: exit")
 /* the landing pad */
-__xlated("20: r0 = 0")
-__xlated("21: exit")
+__xlated("30: r0 = 0")
+__xlated("...")
+__xlated("39: exit")
 __success
 __naked void may_goto_interaction(void)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_budget.c b/tools/testing/selftests/bpf/progs/verifier_budget.c
index 7e17decbf5b5..daeb3996c038 100644
--- a/tools/testing/selftests/bpf/progs/verifier_budget.c
+++ b/tools/testing/selftests/bpf/progs/verifier_budget.c
@@ -1137,10 +1137,7 @@ __naked void loop_without_exit(void)
 	);
 }
 
-/*
- * may_goto keeps the address of its count in a register that is dead. What is live in front
- * of the insn that gets may_goto is live in front of may_goto.
- */
+/* What is live in front of the insn that gets may_goto is live in front of may_goto. */
 SEC("socket")
 __description("budget: may_goto in front of a jump keeps R0")
 __arch_x86_64
diff --git a/tools/testing/selftests/bpf/progs/verifier_may_goto_1.c b/tools/testing/selftests/bpf/progs/verifier_may_goto_1.c
index 53dd54ad2762..a2e4731c2753 100644
--- a/tools/testing/selftests/bpf/progs/verifier_may_goto_1.c
+++ b/tools/testing/selftests/bpf/progs/verifier_may_goto_1.c
@@ -86,28 +86,42 @@ __load_if_JITed()
 __arch_s390x
 __arch_riscv64
 __arch_loongarch
-/* the main prog sets count, timestamp, owner */
-__xlated("0: r0 = ")
-__xlated("2: r0 = &(void __percpu *)(r0)")
-__xlated("3: *(u64 *)(r0 +0) = 65535")
-__xlated("4: *(u64 *)(r0 +8) = 0")
-__xlated("5: *(u64 *)(r0 +16) = 0")
-/* may_goto, r0 is dead. When the time is up it goes to the landing pad of the prog. */
-__xlated("6: r0 = ")
-__xlated("8: r0 = &(void __percpu *)(r0)")
-__xlated("9: r13 = *(u64 *)(r0 +0)")
-__xlated("10: if r13 == 0x0 goto pc+8")
-__xlated("11: r13 -= 1")
-__xlated("12: if r13 != 0x0 goto pc+2")
-__xlated("13: r13 = r0")
+/* the main prog saves the state in the task and inits its own */
+__xlated("0: call bpf_get_current_task")
+__xlated("1: r0 += ")
+__xlated("2: r13 = *(u64 *)(r0 +0)")
+__xlated("3: *(u64 *)(r10 -16) = r13")
+__xlated("4: r13 = 65534")
+__xlated("5: r13 <<= 23")
+__xlated("6: *(u64 *)(r0 +0) = r13")
+/* may_goto. When the time is up it goes to the landing pad of the prog. */
+__xlated("7: *(u64 *)(r10 -8) = r0")
+__xlated("8: call bpf_get_current_task")
+__xlated("9: r0 += ")
+__xlated("10: r13 = *(u64 *)(r0 +0)")
+__xlated("11: r13 -= 8388608")
+__xlated("12: if r13 s>= 0x0 goto pc+2")
+__xlated("13: if r13 & 0x1 goto pc+2")
 __xlated("14: call unknown")
 __xlated("15: *(u64 *)(r0 +0) = r13")
-__xlated("16: r0 = 1")
-__xlated("17: r0 = 2")
-__xlated("18: exit")
+__xlated("16: r0 = *(u64 *)(r10 -8)")
+__xlated("17: if r13 s< 0x0 goto pc+11")
+__xlated("18: r0 = 1")
+__xlated("19: r0 = 2")
+/* the saved state is restored */
+__xlated("20: r4 = r0")
+__xlated("21: call bpf_get_current_task")
+__xlated("22: r0 += ")
+__xlated("23: r5 = *(u64 *)(r0 +0)")
+__xlated("24: r13 = *(u64 *)(r10 -16)")
+__xlated("25: *(u64 *)(r10 -16) = r5")
+__xlated("26: *(u64 *)(r0 +0) = r13")
+__xlated("27: r0 = r4")
+__xlated("28: exit")
 /* the landing pad */
-__xlated("19: r0 = 0")
-__xlated("20: exit")
+__xlated("29: r0 = 0")
+__xlated("...")
+__xlated("38: exit")
 __success
 __naked void may_goto_batch_2(void)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_patch_list.c b/tools/testing/selftests/bpf/progs/verifier_patch_list.c
index 75da37f72721..0d6228a997da 100644
--- a/tools/testing/selftests/bpf/progs/verifier_patch_list.c
+++ b/tools/testing/selftests/bpf/progs/verifier_patch_list.c
@@ -432,20 +432,20 @@ __arch_s390x
 __arch_riscv64
 __arch_loongarch
 __success
-__xlated("23: call pc+7")
+__xlated("24: call pc+15")
 __xlated("...")
-__xlated("30: exit")
-__xlated("31: r0 = ")
-__xlated("33: r0 = &(void __percpu *)(r0)")
-__xlated("34: r0 = *(u64 *)(r0 +0)")
-__xlated("35: if r0 != 0x0 goto pc+2")
-__xlated("36: r0 = 1")
-__xlated("37: exit")
-__xlated("38: r1 += -1")
+__xlated("39: exit")
+__xlated("40: call bpf_get_current_task")
+__xlated("41: r0 += ")
+__xlated("42: r0 = *(u64 *)(r0 +0)")
+__xlated("43: r0 &= 1")
+__xlated("44: if r0 == 0x0 goto pc+1")
+__xlated("45: exit")
+__xlated("46: r1 += -1")
 __xlated("...")
-__xlated("49: if r1 != 0x0 goto pc-12")
-__xlated("50: r0 = 0")
-__xlated("51: exit")
+__xlated("58: if r1 != 0x0 goto pc-13")
+__xlated("59: r0 = 0")
+__xlated("60: exit")
 __naked void patch_list_insert_in_front_no_pads(void)
 {
 	INSERT_IN_FRONT;
-- 
2.55.0

