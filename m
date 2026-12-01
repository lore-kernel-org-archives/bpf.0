Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100135;
	b=zYh9inR5/C9r1C95m29i0x4UKH6sGXP+0qd6hj8DJvrSHzGpSBGJtzcysuKO8jJHCPP3
	 OsX9SHmrc4/QXREXYAH1cPEmiu41/l7rZF5M19aSNnemDfeBjSjKvfYHFNBLgOAUnAqhX
	 UxCYKMDzNIaZYr6FGLOlHE7SlFAjlo981wGyJno6I9CuTVhfky8jnlmHQ2aWye+O0OgKe
	 oChQH/nxK4UoOmf//QH/qkkLYYgmBn1oRrSb5K6YFuSo9tihirZlPl3G+w+v3mHGbLpXv
	 B+ww/IY0o6pc5e186GLlddjn5p709St1/H5+ncm+l0NYcFUOQykf6rGD3SamLGaCnlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=nSi10bJI9kkqYqLB2IWPyOv1FnI5imkPJcq1e8QlAT8=;
	b=yboZiB8m3v6feOvA5EYriaDvL6NqM024z/i407Pcyq0TOEA/NyWGgSs1z0nn9p4sD1qh
	 hhVVUQSjkPx9vpkFnSkO78zoxnA8f3tzT+3hcH/dSlPSQdOh83OgDhYCRvXD+R2IDXhVp
	 fw+q2mN/d+ALq0iw0PFlntVUWSRNFOFaf1vxn4BKnMaNDMdJhZSAw50r4ObySGx8yplws
	 rRYKkOU7bknpDRts8OmJHWCfDdiPX8hsOelylcy0dKCAR+S6PsMH8ewBoI13QBoifOeDE
	 ExvfDBwoUbWgGKj4QVD+/6nSNaB8rMXTaCjR7aqw1NL5NlzxWWvPhX2sIZRn/mSYhWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt1xvSJx;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D09606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt1xvSJx
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-47bb3ddaaf6so3340903fac.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100133; x=1796704933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSi10bJI9kkqYqLB2IWPyOv1FnI5imkPJcq1e8QlAT8=;
        b=Lt1xvSJxMpOc5Ey87YbLKW+3FjqpOkSRBzKttSwpIogH6sy382F4Oo9F45gbL5RIX3
         hEatBuId3F/zLhjRPjlznlzBlC/M09xemilc/rekkTphXhFO1h8gjShCW5lfF+74Jprs
         bHCcuuEjC9hgZP7X4pqxi4EDKA65TnHc06XjuI+iHI0Xa+oFV+jehNNUiXciKdeS6th3
         UjlC6+KkkAkJ7nkPxKVJOsGzHixTobfva2S1pTrJKj9EJMSo/oHcQWAuXGOTuatVCLNd
         P9R8fVcCCNwhraRgbBz1o2nzAKRKZ4I4iKDXQoQJ5zmOmWIOnW7UmjU1QBWrFC3yDNdS
         SxNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100133; x=1796704933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nSi10bJI9kkqYqLB2IWPyOv1FnI5imkPJcq1e8QlAT8=;
        b=mBL9CizsayHp5J85JB8TSIiBct1Ut+vkXMIy5Sd0/rILMBhvg7H/1iVbg4LGY7A4Pd
         xsr73f+5E0plAnqQV41AWTkrvFPrsJW/FvdFiGSZCWR5jZOOlDvvSCwPzyqYe7cR+rpH
         cRGWIKe9VFLfbC3oSbPNtWuFXRFDq+5DsY1Yx1QGGNELR3sUL2B1w3CvkdCM9FmgWxCJ
         IZ4qaRGnIRgeRwR770l+0FmpOjWrMwXPXzQuKB/CtNj6UzruUq2W/+lEJ7ENY533yL5i
         2SwZ0M9loQS+1/DG1ZWf8IQoU/oZxjb2YhRFX4yzB1yxxDgOoVno/jm+yob2MVVrLcbZ
         p79g==
X-Gm-Message-State: APuU4Z+aY+cmCBLdrucwsWD1A4Ma/HYnjxgKiJ7NAqnUDUXs+6A2hHTO
	eRnWShE/4KloRf+g3yR8tozN2CXpcwjwFeYq/G+T8mx6z9o68JE4vdqT96X782eIAQg=
X-Gm-Gg: AZFdTZfKbsV+OakXenuygtt5F2DXmAaYUd1BaX7SWCBYhGZB4AwvgGMxuTWD11/wZjH
	favzseK0rxmiduqRPdRie90j+d3YNB5hykRJQKc14MEGgFHhp0C6DUnc4R7eLE1TCyQQV4guYLk
	lNcclYXMxnvC9kwW6XubaPEZIFGUFBqbaILuboj8aEbK+YYIMfEruwQXPaMI7bdPWcH2K1PlEwo
	fvvaeuQu4aoj7TTFi8VdRLPFGsZtrlMMEOjFMpNbvIOOToNn/9LUzuHSXkZsL8WSTHSAWquzEjc
	HEkaMZ6Y8hz6DZ5rZfAU1aewslQeT54CREILNncc7GKY3ppIrIJ7Jve/PxLEtooXoKvaRW/V2m2
	mQn+mjiArFn0naAlirl7vbK3l8JKAtEXdKCd2SJP1vf7jIV87UP9uTYuG98EBVR/8fs1Ww3HAxi
	VgFn7zQDflBzY/D+n3lokETZ6JK9I2kDRHqE+EXteA7rGZ1ni0Tt2eeUi1JO679qbWDb5/6iPcR
	P6+Qb3KmDfrKT8qKazGzad5gqHsSoxUxnUnmy4C4h8vcBwGWU8Fmm77ozFy3DMdRwpu5ksi/n0+
	nrk3wNC+mW2eYRjnhet7b6rWFAKN/oO7soeFbRH36T1TSKOFg05gCIfdmYGLRR2CvqofhzQgDFl
	R8/ChxhXM1ljBUtCw8kRRMxCSqxDyZoB0716I
X-Received: by 2002:a05:6870:d684:b0:471:3325:80ca with SMTP id 586e51a60fabf-4bc7d66531bmr33928222fac.5.1796100131745;
        Mon, 30 Nov 2026 20:42:11 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:50::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm29579084fac.8.2026.11.30.20.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:10 -0800 (PST)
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
Subject: [PATCH bpf-next v1 42/73] bpf: Make bpf_throw() cancel the program through landing pads
Date: Tue,  1 Dec 2026 05:39:09 +0100
Message-ID: <9f9cdb72e790f401e478cde3ef95cbe42d953427.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=75795; i=memxor@gmail.com; h=from:subject:message-id; bh=m6Cc1L2PvHeGvFahw3Z3HzMRkQ7DXCPcpXX2z/is8E4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb4HLj6/X1TW+6Z4UP9G3kF2nla1a++GkqHURzxSvWscs 5LDtKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwESyJRkZGtR3c2z813pk864brPrHF5 82P9mqatB2sP77wRe+9fOubmZk+O900vea6/65L4VlWFc43l1+wyUhUuj/qb8RPA3fshyfcAMA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently bpf_throw() is a kfunc that walks the stack up to the main
program and calls the exception callback, or a default one that returns
the argument of bpf_throw(), the cookie. The main program is the
exception boundary: it saves every callee-saved register in each
invocation, and the callback takes over its frame and restores them. No
frame on the way runs any code, so the verifier rejects a throw while the
program holds anything, in a callback and under a bpf_spin_lock.

Make a call of bpf_throw() a site. The kfunc is never called: the
verifier replaces the call by a jump to the landing pad, which releases
what the frame holds and passes on the cookie as the value:

  before                         now
       r6 = r0                        r6 = r0            <- a task
       if r7 < 16 goto +2             if r7 < 16 goto +2
       r1 = 0                         r1 = 0
       call bpf_throw                 gotol pad
       r1 = r6                        r1 = r6
       call bpf_task_release          call bpf_task_release
       ...                            ...
                                 pad: *(u64 *)(r10 - 8) = r1
                                      r1 = r6
                                      call bpf_task_release
                                      r0 = *(u64 *)(r10 - 8)
                                      exit

In a subprog the pad ends in unwind_exit, and the landing pads of the
callers pass the value on. A sync callback is cancelled through the
unwind label of its helper. An async callback exits, and the value is
dropped. The main program, also that of an extension, returns the value.
If it has an exception callback, it passes the value to the callback in
R1 and returns what the callback returns.

Every landing pad of the main program calls the exception callback after
its releases, like any global subprog, and the hidden subprog of the
default callback is removed. So the callback also runs when the kernel
cancels the program at a loop, a recursion or a fault in arena, with the
value of the program type as its argument. That is intended: the callback
is where a program chooses what it returns when it did not run to its
end. It cannot resume the program, and what it returns is checked like R0
at the exit of the main program, as before. On an LSM hook the value of
the program type is -EPERM, and a callback that returns 0 for it allows
the operation.

Three cases need care:

 - The callback itself can be cancelled. It is not called a second time,
   and the program returns the value of that cancellation. So the cookie
   of a throw in the callback, or in a function that it can reach, is
   checked like R0 at the exit of the main program. A program is rejected
   if the callback reaches a function only because a helper calls it
   through an address that was taken elsewhere.
 - The call of the callback has an unwind_goto after it only where the
   callback can leave with unwind_exit. Without it the landing pad stays
   code that the interpreter and every JIT can run.
 - bpf_throw() cannot return, so a program is rejected when the verifier
   cannot generate the landing pad of a throw. That includes a throw in
   the callback of a helper without an unwind label.

What changes for programs:

 - A program can throw while it holds references, locks or irq flags, in
   an RCU or preempt section, in a callback and under a bpf_spin_lock.
 - A caller keeps nothing over a call of a noreturn function that throws,
   so a pointer that it holds gets a hidden slot. Such a function stays
   rejected where its call is the last insn of a function, and where it
   is global, because it returns as far as the verifier knows.
 - A program with bpf_throw() needs CAP_PERFMON, because a landing pad
   has no speculation barrier, and a JIT that has unwind_exit and
   unwind_goto. One that is loaded with CAP_BPF alone, or on s390x or
   powerpc64, is rejected now.
 - An exception callback is also called when the kernel cancels the
   program. Because a landing pad calls it, it shares the stack limit
   with the main program and cannot use the stack in arena.
 - freplace is refused on a function that can throw, on its callers and
   on a main program that can throw, as on any function that can unwind.
   fexit and fsession were refused on such a subprog already.
 - A main program that can throw no longer saves every callee-saved
   register. Its landing pad ends in exit, so gen_epilogue() runs and a
   stack in arena is given back, which the stack walk did not do.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/verifier.rst                |  29 ++-
 include/linux/bpf.h                           |   2 +-
 include/linux/bpf_verifier.h                  |  23 +-
 include/linux/filter.h                        |   8 +-
 kernel/bpf/failing_path.c                     |   3 +-
 kernel/bpf/fixups.c                           |  94 +++-----
 kernel/bpf/helpers.c                          |   2 +-
 kernel/bpf/pads.c                             |  18 +-
 kernel/bpf/verifier.c                         | 206 ++++++++----------
 tools/testing/selftests/bpf/DENYLIST.s390x    |   1 +
 .../testing/selftests/bpf/bpf_experimental.h  |  20 +-
 .../selftests/bpf/prog_tests/arena_stack.c    |   6 +-
 .../selftests/bpf/prog_tests/exceptions.c     |  34 +--
 .../selftests/bpf/prog_tests/unwind_attach.c  |   6 +-
 .../selftests/bpf/progs/arena_stack_throw.c   |   1 -
 .../selftests/bpf/progs/exceptions_fail.c     |  37 ++--
 .../selftests/bpf/progs/res_spin_lock_fail.c  |   2 +
 .../bpf/progs/verifier_arena_stack.c          |  33 +--
 .../selftests/bpf/progs/verifier_barrier.c    |  16 +-
 .../bpf/progs/verifier_jumps_ahead.c          |   2 +-
 .../selftests/bpf/progs/verifier_passes.c     |   3 +
 .../bpf/progs/verifier_private_stack.c        |  36 +--
 22 files changed, 249 insertions(+), 333 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index 447df36c380b..ed72a57ed27b 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -908,20 +908,20 @@ A recursion in frames is not joined. It has to end in ``MAX_CALL_FRAMES``.
 
 An async callback, for example of a timer, runs later. It starts as a new state
 with an empty stack. ``callx`` is checked as a call of each function that the
-register can hold. ``bpf_throw()`` ends the program from any frame, so nothing
-can be held there.
+register can hold. ``bpf_throw()`` cancels the program from any frame, see
+`Cancellation`_.
 
 Cancellation
 ============
 
 The kernel *cancels* a program when it has to end the program before the
-program returns by itself: a ``may_goto`` of the verifier is taken, or the
-stack check of a recursive function fails. Each frame of the program then
-releases what it holds, and the program returns a value that the kernel
-chooses.
+program returns by itself: a ``may_goto`` of the verifier is taken, the stack
+check of a recursive function fails, an access to arena faults, or the program
+calls ``bpf_throw()``. Each frame of the program then releases what it holds,
+and the program returns a value that the kernel chooses.
 
 An insn at which the kernel can cancel the program is a *site*: one of these
-two insns, or a call whose callee can be cancelled. For each site the verifier
+four insns, or a call whose callee can be cancelled. For each site the verifier
 generates a landing pad after the last insn of the function. The pad releases
 what the frame holds at the site and leaves the frame::
 
@@ -943,7 +943,9 @@ The pad of a function that the kernel called ends in ``exit``. The main
 function returns the value that the kernel chooses for the program type, see
 ``bpf_cancelled_retval()``: the one that refuses, drops or changes nothing,
 such as ``TC_ACT_SHOT`` for tc or ``-EPERM`` for an LSM hook that returns an
-errno. It is 0 in the listings here.
+errno. It is 0 in the listings here. After ``bpf_throw()`` it is the argument
+of ``bpf_throw()``. If the program has an exception callback, the pad of the
+main function calls it with the value and returns what the callback returns.
 
 The pad of a function that the program called ends in ``unwind_exit``. That
 insn returns to the ``unwind_goto`` after the call, which jumps to the landing
@@ -956,7 +958,10 @@ A function *cannot be cancelled* if it has neither ``exit`` nor a call of
 function that the program calls cannot be cancelled either if the JIT lacks
 ``unwind_exit``, which only the JITs of x86-64 and arm64 have, or if its caller
 is a helper that cannot pass a cancellation on. In such a function a loop that
-needs a ``may_goto`` of the verifier and a recursion reject the program.
+needs a ``may_goto`` of the verifier, a recursion and ``bpf_throw()`` reject
+the program. An access to arena that faults is skipped there, in every function
+on a JIT without ``unwind_exit``, and where the verifier cannot generate a
+landing pad for it.
 
 Landing pads
 ------------
@@ -1444,9 +1449,9 @@ only speculative states.
 
 A landing pad has no barrier, and no speculative state is checked on the way to
 one. So only a program that is loaded with ``CAP_PERFMON`` gets landing pads
-and can have ``unwind_exit`` and ``unwind_goto``. Without it no function can be
-cancelled, see `Cancellation`_: a loop that needs a ``may_goto`` of the
-verifier and a recursion are rejected.
+and can have ``unwind_exit``, ``unwind_goto`` and ``bpf_throw()``. Without it
+no function can be cancelled, see `Cancellation`_: a loop that needs a
+``may_goto`` of the verifier and a recursion are rejected.
 
 Some mechanisms depend on a capability. The last line is there because the cpu
 can go past the jump that a proof needs:
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index e981d486a337..88dd179ff712 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1919,6 +1919,7 @@ struct bpf_prog_aux {
 	u32 id;
 	u32 func_cnt; /* used by non-func prog as the number of func progs */
 	u32 real_func_cnt; /* includes hidden progs, only used for JIT and freeing progs */
+	u32 exception_callback_subprog; /* index in func[], 0 if there is none */
 	u32 func_idx; /* 0 for non-func prog, the index in func array for func prog */
 	u32 attach_btf_id; /* in-kernel BTF type id to attach to */
 	u32 attach_st_ops_member_off;
@@ -1955,7 +1956,6 @@ struct bpf_prog_aux {
 	bool changes_pkt_data;
 	bool has_prologue;
 	bool might_sleep;
-	bool might_throw;
 	bool can_unwind;
 	/* frames of recursive subprogs can be on the stack when it is called */
 	bool in_recursion;
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 4582dddd5e28..46cb7baa46bc 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -461,6 +461,7 @@ enum bpf_site_kind {
 	/* a call without unwind_goto whose callee left with unwind_exit */
 	BPF_SITE_CALL,
 	BPF_SITE_FAULT,		/* an access to arena that faults */
+	BPF_SITE_THROW,		/* a call of bpf_throw() */
 };
 
 /* The classes of resources that a landing pad releases */
@@ -500,13 +501,13 @@ enum bpf_pad_conflict {
 
 /*
  * The limits of a landing pad. BPF_PAD_MAX_INSNS: a release is two insns per argument, a test and
- * the call. The 4 are one insn that saves the value and three that leave the frame.
+ * the call. The 5 are one insn that saves the value and four that leave the frame.
  */
 #define BPF_PAD_MAX_SECTIONS	8
 #define BPF_PAD_MAX_ENTS	8
 #define BPF_PAD_MAX_ARGS	2
 #define BPF_PAD_MAX_INSNS	(BPF_PAD_MAX_ENTS * (2 * BPF_PAD_MAX_ARGS + 2) + \
-				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 4)
+				 BPF_PAD_NR_SECTIONS * BPF_PAD_MAX_SECTIONS + 5)
 #define BPF_PAD_MAX_CANDS	6
 /*
  * The most insns that keep hidden slots up to date at one call: nine for each of at most
@@ -1484,8 +1485,7 @@ struct bpf_subprog_info {
 	 */
 	s16 fastcall_stack_off;
 	bool has_tail_call: 1;
-	bool might_throw: 1;
-	bool throws: 1; /* as the main pass found it, callx included */
+	bool might_throw: 1; /* it calls bpf_throw(), or what it calls does, see may_not_return() */
 	/*
 	 * It has an unwind_exit, or a landing pad of it leaves with one, see
 	 * bpf_mark_subprogs_that_unwind(). Subprog 0 has the bit for such a site, for freplace.
@@ -1500,6 +1500,7 @@ struct bpf_subprog_info {
 	bool is_cb: 1;
 	bool is_async_cb: 1;
 	bool is_exception_cb: 1;
+	bool in_exception_cb: 1; /* it is the exception callback, or the callback can reach it */
 	/* bpf_loop() or bpf_for_each_map_elem() call it in a loop */
 	bool is_loop_cb: 1;
 	/* another helper or a kfunc calls it */
@@ -1799,7 +1800,6 @@ struct bpf_verifier_env {
 	bool seen_direct_write;
 	/* a register may point to the stack and is not PTR_TO_STACK, see bpf_reg_state::buf */
 	bool seen_stack_slice;
-	bool seen_exception;
 	bool sleepable_async_cb;
 	u32 id_gen;			/* used to generate unique reg IDs */
 	u32 max_stack_depth;		/* maximum combined stack depth */
@@ -1817,7 +1817,6 @@ struct bpf_verifier_env {
 	u32 used_map_cnt;		/* number of used maps */
 	u32 used_btf_cnt;		/* number of used BTF objects */
 	u32 insn_array_map_cnt;		/* number of used maps of type BPF_MAP_TYPE_INSN_ARRAY */
-	u32 hidden_subprog_cnt;		/* number of hidden subprogs */
 	int exception_callback_subprog;
 	bool allow_ptr_leaks;
 	/* Allow access to uninitialized stack memory. Writes with fixed offset are
@@ -2282,11 +2281,18 @@ int bpf_insert_recursion_checks(struct bpf_verifier_env *env);
 
 /*
  * Is the landing pad of a site of @kind entered with the value that the program is to return?
- * Only in a program with bpf_throw(), after a call whose callee did not return.
+ * Only in a program with bpf_throw(): at the call of bpf_throw(), and after a call whose callee
+ * did not return.
  */
 static inline bool bpf_site_has_value(const struct bpf_verifier_env *env, enum bpf_site_kind kind)
 {
-	return env->has_throw && kind == BPF_SITE_CALL;
+	return env->has_throw && (kind == BPF_SITE_CALL || kind == BPF_SITE_THROW);
+}
+
+/* The register that has the value when the landing pad of a site of @kind is entered */
+static inline int bpf_site_value_reg(enum bpf_site_kind kind)
+{
+	return kind == BPF_SITE_THROW ? BPF_REG_1 : BPF_REG_0;
 }
 
 struct bpf_pad_plan *bpf_pad_plan(const struct bpf_insn_aux_data *aux, enum bpf_site_kind kind);
@@ -2939,7 +2945,6 @@ static inline void bpf_free_kfunc_tab(struct bpf_kfunc_desc_tab *tab)
 }
 
 /* Functions exported from verifier.c, used by fixups.c */
-void bpf_mark_subprog_exc_cb(struct bpf_verifier_env *env, int subprog);
 bool bpf_allow_tail_call_in_subprogs(struct bpf_verifier_env *env);
 bool bpf_verifier_inlines_helper_call(struct bpf_verifier_env *env, s32 imm);
 int bpf_add_kfunc_call(struct bpf_verifier_env *env, u32 func_id, u16 offset);
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 3ce4609af05f..c2ebd258e275 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -317,15 +317,9 @@ static inline bool bpf_is_unwind_exit(const struct bpf_insn *insn)
 	return insn->code == (BPF_JMP | BPF_EXIT) && insn->src_reg == BPF_UNWIND_EXIT;
 }
 
-/*
- * The caller of the main prog doesn't tell unwind_exit from exit.
- * An exception callback returns from the frame of the main prog. After freplace
- * or a tail call it returns to a prog that wasn't verified with the callback.
- */
+/* The caller of the main prog doesn't tell unwind_exit from exit */
 static inline bool bpf_prog_can_unwind(const struct bpf_prog *prog)
 {
-	if (prog->aux->exception_cb)
-		return false;
 	return bpf_is_subprog(prog);
 }
 
diff --git a/kernel/bpf/failing_path.c b/kernel/bpf/failing_path.c
index 3c7dfb3270f9..1d5a5782835d 100644
--- a/kernel/bpf/failing_path.c
+++ b/kernel/bpf/failing_path.c
@@ -71,7 +71,8 @@ static int compute_hops(struct bpf_verifier_env *env)
 				 * A frame can leave its function here, see check_loop_guard(),
 				 * check_recursion_guard() and unwind_frame().
 				 */
-				if ((aux->guard_place || (sub[s].cycle && n == sub[s].start)) &&
+				if ((aux->guard_place || (sub[s].cycle && n == sub[s].start) ||
+				     bpf_is_throw_kfunc(&env->prog->insnsi[n])) &&
 				    sub[s].exit_idx != U32_MAX)
 					changed |= shorter(&prec->hops_to_exit[n], 0);
 				if (!bpf_calls_function(env, n))
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 233eca6e0df0..91aba7d99290 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -415,9 +415,7 @@ static bool patch_list_subprog_gone(const struct bpf_subprog_info *info, u32 cnt
 }
 
 /*
- * Remove the subprogs whose insns are all removed, with their func_info. The
- * passes that remove insns run before the hidden subprog, which has no
- * func_info, is added.
+ * Remove the subprogs whose insns are all removed, with their func_info.
  */
 static void patch_list_del_subprogs(struct bpf_verifier_env *env,
 				    const u32 *new_off)
@@ -608,14 +606,27 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
  * The landing pad of a site in subprog @s. The only exit of a pad is its last insn. Nothing in a
  * pad is hardened against a cpu that mispredicts: only a program that is loaded with CAP_PERFMON
  * gets one, see frame_cannot_unwind().
- * Returns the number of insns, BPF_PAD_MAX_INSNS + 1 at most.
+ * The main program returns what the exception callback makes of the value. The pad has no index
+ * yet: bpf_insert_sites() sets the offset of the call. The callback is not called a second time:
+ * its unwind_exit gets to the exit of the pad like its exit does. unwind_goto says so, to
+ * bpf_unwind_target(): a return address in a program without an entry is a lost unwind_exit.
+ * Only a callback that can leave with unwind_exit gets it, and such a program needs a JIT that
+ * knows both insns already. A pad of any other program is plain BPF: the interpreter and the other
+ * JITs run it. bpf_mark_subprogs_that_unwind() ran, so it is known which callback that is.
+ * Returns the number of insns, BPF_PAD_MAX_INSNS + 2 at most.
  */
 static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_plan *plan,
 		    struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
 {
+	int cb = env->exception_callback_subprog;
 	int n = 0;
 
 	n += bpf_pad_insns(env, plan, s, buf + n, aux + n);
+	if (!s && cb) {
+		buf[n++] = BPF_CALL_REL(0);
+		if (bpf_subprog_unwinds(&env->subprog_info[cb]))
+			buf[n++] = BPF_RAW_INSN(BPF_JMP32 | BPF_JCOND, 0, BPF_UNWIND_GOTO, 0, 0);
+	}
 	buf[n++] = unwind_exit_insn(env, s);
 	return n;
 }
@@ -633,6 +644,8 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 		return env->insn_aux_data[i].loop_guard;
 	case BPF_SITE_RECURSION:
 		return bpf_find_containing_subprog(env, i)->recursive;
+	case BPF_SITE_THROW:
+		return true;
 	case BPF_SITE_CALL:
 		if (!plan->visited)
 			return false;
@@ -865,9 +878,9 @@ static int insert_slot_stores(struct bpf_verifier_env *env, struct bpf_insn *buf
 
 /*
  * Emit what the main pass decided about the sites: may_goto before the insns that it
- * marked, see check_loop_guard(), unwind_goto after calls and after accesses to arena, the landing
- * pads, and the stores to the hidden slots that the pads read. What a pad does it did to the states
- * that left the frame at the site, see unwind_frame().
+ * marked, see check_loop_guard(), unwind_goto after calls and after accesses to arena, a jump in
+ * place of a call of bpf_throw(), the landing pads, and the stores to the hidden slots that the pads
+ * read. What a pad does it did to the states that left the frame at the site, see unwind_frame().
  *
  *	may_goto pad		before an insn of a loop, see check_loop_guard(). A may_goto
  *	insn			of the program that is a site jumps to its pad too.
@@ -896,9 +909,9 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 
 	/* how many insns the pads after the subprog have */
 	added = kvzalloc_objs(int, env->subprog_cnt, BPF_VERIFIER_GFP);
-	new = kvzalloc_objs(*new, max(BPF_PAD_MAX_INSNS + 1, BPF_PAD_MAX_SLOT_INSNS),
+	new = kvzalloc_objs(*new, max(BPF_PAD_MAX_INSNS + 2, BPF_PAD_MAX_SLOT_INSNS),
 			    BPF_VERIFIER_GFP);
-	pad_aux = kvzalloc_objs(*pad_aux, BPF_PAD_MAX_INSNS + 1, BPF_VERIFIER_GFP);
+	pad_aux = kvzalloc_objs(*pad_aux, BPF_PAD_MAX_INSNS + 2, BPF_VERIFIER_GFP);
 	if (!added || !new || !pad_aux) {
 		err = -ENOMEM;
 		goto out;
@@ -952,8 +965,17 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 				emit_pad(env, s, plan, new, &aux[cnt]);
 				if (plan->kind == BPF_SITE_FAULT && aux[i].fault_unwinds)
 					sub->fault_pad = cnt;
+				/* no call is made, see check_kfunc_call() */
+				if (plan->kind == BPF_SITE_THROW)
+					env->prog->insnsi[i] = BPF_RAW_INSN(BPF_JMP32 | BPF_JA, 0, 0, 0,
+									    cnt - i - 1);
 			}
 		}
+		/* a pad calls no subprog but the exception callback, see emit_pad() */
+		for (insn = &env->prog->insnsi[i]; added[s] && i < sub[1].start; i++, insn++)
+			if (bpf_pseudo_call(insn))
+				insn->imm = env->subprog_info[env->exception_callback_subprog].start -
+					    i - 1;
 	}
 	err = insert_slot_stores(env, new, added);
 	err = err ?: insert_unwind_gotos(env, added);
@@ -1260,7 +1282,6 @@ void bpf_lower_cast_mov(struct bpf_verifier_env *env)
  *  - the main program takes a stack when it starts and returns it when it exits:
  *    the stack of the cpu when it's free, without a call.
  *    See struct bpf_arena_cpu_stack. So does a callback.
- *    bpf_throw() doesn't return it: the stack stays taken until the arena is freed.
  *  - a function that has a frame drops it before exit.
  *  - 'rX = r12' gives the address like user space sees it, as other addresses
  *    in arena are.
@@ -2120,15 +2141,11 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 		}
 		func[i]->aux->num_exentries = num_exentries;
 		func[i]->aux->tail_call_reachable = env->subprog_info[i].tail_call_reachable;
-		func[i]->aux->exception_cb = env->subprog_info[i].is_exception_cb;
-		func[i]->aux->might_throw = env->subprog_info[i].throws;
 		func[i]->aux->changes_pkt_data = env->subprog_info[i].changes_pkt_data;
 		func[i]->aux->might_sleep = env->subprog_info[i].might_sleep;
 		func[i]->aux->can_unwind = env->subprog_info[i].can_unwind;
 		func[i]->aux->in_recursion = env->subprog_info[i].in_recursion;
 		func[i]->aux->token = prog->aux->token;
-		if (!i)
-			func[i]->aux->exception_boundary = env->seen_exception;
 		func[i] = bpf_int_jit_compile(env, func[i]);
 		if (!func[i]->jited) {
 			err = -ENOTSUPP;
@@ -2159,7 +2176,7 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 		 * the imm field of a call has the subprog id, an index for this list
 		 */
 		func[i]->aux->func = func;
-		func[i]->aux->func_cnt = env->subprog_cnt - env->hidden_subprog_cnt;
+		func[i]->aux->func_cnt = env->subprog_cnt;
 		func[i]->aux->real_func_cnt = env->subprog_cnt;
 	}
 	for (i = 0; i < env->subprog_cnt; i++) {
@@ -2220,11 +2237,9 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 	prog->aux->ksym.fp_ret = func[0]->aux->ksym.fp_ret;
 	prog->aux->fault_pad = func[0]->aux->fault_pad;
 	prog->aux->func = func;
-	prog->aux->func_cnt = env->subprog_cnt - env->hidden_subprog_cnt;
+	prog->aux->func_cnt = env->subprog_cnt;
 	prog->aux->real_func_cnt = env->subprog_cnt;
-	prog->aux->bpf_exception_cb = (void *)func[env->exception_callback_subprog]->bpf_func;
-	prog->aux->exception_boundary = func[0]->aux->exception_boundary;
-	prog->aux->stack_arg_sp_adjust = func[0]->aux->stack_arg_sp_adjust;
+	prog->aux->exception_callback_subprog = env->exception_callback_subprog;
 	bpf_prog_jit_attempt_done(prog);
 	return 0;
 out_free:
@@ -2415,31 +2430,6 @@ int bpf_fixup_call_args(struct bpf_verifier_env *env)
 	return err;
 }
 
-static int add_hidden_subprog(struct bpf_verifier_env *env, struct bpf_insn *patch, int len)
-{
-	struct bpf_subprog_info *info = env->subprog_info;
-	int err, cnt = env->subprog_cnt;
-	struct bpf_prog *prog;
-
-	/* We only reserve one slot for hidden subprogs in subprog_info. */
-	if (env->hidden_subprog_cnt) {
-		verifier_bug(env, "only one hidden subprog supported");
-		return -EFAULT;
-	}
-	err = bpf_patch_list_append(env, env->prog->len - 1, patch, len) ?:
-	      bpf_patch_list_commit(env);
-	if (err)
-		return err;
-	prog = env->prog;
-	info[cnt + 1].start = info[cnt].start;
-	info[cnt].start = prog->len - len;
-	/* The patch ends with the exit. */
-	info[cnt].exit_idx = prog->len - 1;
-	env->subprog_cnt++;
-	env->hidden_subprog_cnt++;
-	return 0;
-}
-
 /*
  * Timed may_goto. All may_goto of a prog use one count and one timestamp: per-cpu memory of the
  * prog, set in the first insns of the main prog, and by the callers of async callbacks.
@@ -2683,22 +2673,6 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 	bool timed_may_goto = prog->jit_requested && bpf_jit_supports_timed_may_goto();
 	struct bpf_timed_may_goto __percpu *tmg = NULL;
 
-	if (env->seen_exception && !env->exception_callback_subprog) {
-		struct bpf_insn *patch = insn_buf;
-
-		*patch++ = BPF_MOV64_REG(BPF_REG_0, BPF_REG_1);
-		*patch++ = BPF_EXIT_INSN();
-		ret = add_hidden_subprog(env, insn_buf, patch - insn_buf);
-		if (ret < 0)
-			return ret;
-		prog = env->prog;
-		insn = prog->insnsi;
-
-		env->exception_callback_subprog = env->subprog_cnt - 1;
-		/* Don't update insn_cnt, as add_hidden_subprog always appends insns */
-		bpf_mark_subprog_exc_cb(env, env->exception_callback_subprog);
-	}
-
 	for (i = 0; i < insn_cnt;) {
 		if (is_addr_space_cast32(env->prog, insn)) {
 			/* convert to 32-bit mov that clears upper 32-bit */
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 1b55e9158332..d59b1d27324d 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -5352,7 +5352,7 @@ BTF_ID_FLAGS(func, bpf_task_get_cgroup1, KF_ACQUIRE | KF_RCU | KF_RET_NULL)
 #endif
 BTF_ID_FLAGS(func, bpf_task_from_pid, KF_ACQUIRE | KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_task_from_vpid, KF_ACQUIRE | KF_RET_NULL)
-BTF_ID_FLAGS(func, bpf_throw)
+BTF_ID_FLAGS(func, bpf_throw, KF_SPINLOCK_SAFE)
 #ifdef CONFIG_BPF_EVENTS
 BTF_ID_FLAGS(func, bpf_send_signal_task, KF_PERFMON)
 #endif
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index ba402a4e10e9..8f675995da71 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -7,6 +7,7 @@
  *   - a may_goto that the verifier adds, when the time of the program is up (BPF_SITE_GUARD)
  *   - the stack check at the start of a recursive function (BPF_SITE_RECURSION)
  *   - an access to arena that faults (BPF_SITE_FAULT)
+ *   - a call of bpf_throw() (BPF_SITE_THROW)
  *   - a call whose callee was cancelled (BPF_SITE_CALL)
  * A LANDING PAD is code that the verifier generates for a site. It releases what the frame holds at
  * the site and leaves the frame. Here the loop gets a may_goto, which jumps to the pad when the
@@ -98,8 +99,8 @@
  * A helper that calls a callback is a C frame between the callback and its caller. It passes a
  * cancellation on from its unwind label to the unwind_goto after its own call, see bpf_call_cb().
  * The frame that the kernel called leaves with exit, and the program returns the value of the
- * cancellation: bpf_cancelled_retval(), which goes by the program type.
- * In a program with bpf_throw() the pad after a call passes on the R0 that it is
+ * cancellation: bpf_cancelled_retval(), which goes by the program type, or the argument of
+ * bpf_throw(). In a program with bpf_throw() the pad after a call passes on the R0 that it is
  * entered with, and keeps it over its calls in a hidden word, the value word.
  *
  * A frame can be in fewer sections than it was called in. Its pad enters the sections that the
@@ -2286,10 +2287,14 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 		  struct bpf_insn *buf, struct bpf_insn_aux_data *aux)
 {
 	int value_off = env->subprog_info[subprog].value_off;
+	int src = bpf_site_value_reg(plan->kind), dst = BPF_REG_0;
 	int class, i, n = 0;
 
+	/* the main program hands the value to the exception callback */
+	if (!subprog && env->exception_callback_subprog)
+		dst = BPF_REG_1;
 	if (plan_saves_value(env, plan))
-		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_0, value_off);
+		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, src, value_off);
 	n += release_ents(env, plan, PAD_TURN_RCU_ITERS, &buf[n], &aux[n]);
 	n += release_ents(env, plan, PAD_TURN_LOCKS, &buf[n], &aux[n]);
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
@@ -2301,9 +2306,11 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 		for (i = 0; i < pad_enters(plan, class); i++)
 			buf[n++] = enter_call(class);
 	if (plan_saves_value(env, plan))
-		buf[n++] = BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_FP, value_off);
+		buf[n++] = BPF_LDX_MEM(BPF_DW, dst, BPF_REG_FP, value_off);
 	else if (!bpf_site_has_value(env, plan->kind))
-		buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env));
+		buf[n++] = BPF_MOV64_IMM(dst, bpf_cancelled_retval(env));
+	else if (src != dst)
+		buf[n++] = BPF_MOV64_REG(dst, src);
 	if (bpf_ret_reg_pair(env, subprog))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
 	return n;
@@ -3012,6 +3019,7 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 		[BPF_SITE_RECURSION]		= "recursion check",
 		[BPF_SITE_CALL]			= "call",
 		[BPF_SITE_FAULT]		= "arena access",
+		[BPF_SITE_THROW]		= "bpf_throw",
 	};
 	static const char * const why[] = {
 		[BPF_CONFLICT_SECTIONS_DIFFER]	= "the number of sections differs",
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 6ede9f5d6aa1..f5bc401bce87 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -483,13 +483,15 @@ const char *bpf_subprog_name(const struct bpf_verifier_env *env, int subprog)
 	return btf_type_name(env->prog->aux->btf, info->type_id);
 }
 
-void bpf_mark_subprog_exc_cb(struct bpf_verifier_env *env, int subprog)
+static void mark_subprog_exc_cb(struct bpf_verifier_env *env, int subprog)
 {
 	struct bpf_subprog_info *info = subprog_info(env, subprog);
 
 	info->is_cb = true;
 	info->is_async_cb = true;
 	info->is_exception_cb = true;
+	/* The landing pads of the main program call it. */
+	info->is_called = true;
 }
 
 static bool subprog_is_exc_cb(struct bpf_verifier_env *env, int subprog)
@@ -3218,9 +3220,9 @@ static int add_subprogs(struct bpf_verifier_env *env)
 	if (ret < 0)
 		return ret;
 
-	/* + 2 for the fake and the hidden subprogs */
+	/* + 1 for the fake subprog */
 	cnt = bitmap_weight(starts, insn_cnt);
-	subprog = env->subprog_info = kvcalloc(cnt + 2, sizeof(*subprog), BPF_VERIFIER_GFP);
+	subprog = env->subprog_info = kvcalloc(cnt + 1, sizeof(*subprog), BPF_VERIFIER_GFP);
 	env->subprog_topo_order = kvcalloc(cnt, sizeof(int), BPF_VERIFIER_GFP);
 	if (!subprog || !env->subprog_topo_order)
 		return -ENOMEM;
@@ -3238,7 +3240,7 @@ static int add_subprogs(struct bpf_verifier_env *env)
 
 	if (ex_cb_insn) {
 		env->exception_callback_subprog = bpf_find_subprog(env, ex_cb_insn);
-		bpf_mark_subprog_exc_cb(env, env->exception_callback_subprog);
+		mark_subprog_exc_cb(env, env->exception_callback_subprog);
 	}
 
 	if (env->log.level & BPF_LOG_LEVEL2)
@@ -3489,7 +3491,11 @@ static int check_unwind_insns(struct bpf_verifier_env *env)
 			bpf_find_containing_subprog(env, i)->can_unwind = true;
 			seen = true;
 		}
-		env->has_throw |= bpf_is_throw_kfunc(insn);
+		/* bpf_throw() cancels the program through landing pads, see kernel/bpf/pads.c */
+		if (bpf_is_throw_kfunc(insn)) {
+			env->has_throw = true;
+			seen = true;
+		}
 		if (!bpf_is_unwind_goto(insn))
 			continue;
 		seen = true;
@@ -5600,7 +5606,7 @@ enum {
 	CG_ARENA_SP	= BIT(5), /* subprogs that get to r12 */
 	CG_CB		= BIT(6),
 	CG_GLOBAL	= BIT(7),
-	CG_THROW	= BIT(8), /* subprogs that get to bpf_throw() */
+	CG_IN_EXC_CB	= BIT(8), /* the exception callback and what it gets to */
 };
 
 #define for_each_marked_subprog(cg, s, mark) \
@@ -5641,16 +5647,15 @@ static int build_call_graph(struct bpf_verifier_env *env, struct bpf_call_graph
 	bpf_call_graph_mark_callees(cg, CG_LIVE);
 	for_each_marked_subprog(cg, s, CG_LIVE)
 		cg->marks[s] |= (si[s].is_cb ? CG_CB | CG_IN_CB : 0) |
+				(si[s].is_exception_cb ? CG_IN_EXC_CB : 0) |
 				(si[s].is_async_cb ? CG_IN_ASYNC_CB : 0) |
 				(bpf_call_graph_recursive(cg, s) ? CG_IN_RECURSION : 0) |
 				(si[s].has_tail_call ? CG_TAIL_CALL : 0) |
-				(si[s].throws ? CG_THROW : 0) |
 				(si[s].uses_arena_sp ? CG_ARENA_SP : 0) |
 				(bpf_subprog_is_global(env, s) ? CG_GLOBAL : 0);
-	bpf_call_graph_mark_callees(cg, CG_IN_CB | CG_IN_ASYNC_CB | CG_IN_RECURSION);
-	bpf_call_graph_mark_callers(cg, CG_TAIL_CALL | CG_THROW, 0);
-	for_each_marked_subprog(cg, s, CG_THROW)
-		si[s].throws = true;
+	bpf_call_graph_mark_callees(cg, CG_IN_CB | CG_IN_ASYNC_CB | CG_IN_RECURSION |
+					CG_IN_EXC_CB);
+	bpf_call_graph_mark_callers(cg, CG_TAIL_CALL, 0);
 	return 0;
 }
 
@@ -5681,18 +5686,33 @@ static int find_call_insn(struct bpf_verifier_env *env, int caller, int callee)
 	return i;
 }
 
-/* The exception callback is an async callback, so only a call is an edge to it */
+/*
+ * Only the landing pads of the main program call the exception callback: reject a call of it in the
+ * program. A value that is thrown in the callback, or in a function that it reaches, is what the
+ * program returns, and check_unwound_value() checks it only in the functions that were marked
+ * in_exception_cb before the main pass. So reject a function that the callback reaches only
+ * through an address that the main pass found.
+ */
 static int check_exception_cb(struct bpf_verifier_env *env, struct bpf_call_graph *cg)
 {
 	int cb = env->exception_callback_subprog, s;
 
+	if (!cb)
+		return 0;
 	for_each_marked_subprog(cg, s, CG_LIVE) {
-		if (!cb || !subprog_calls(cg, s, cb))
+		if (!subprog_calls(cg, s, cb))
 			continue;
 		verbose(env, "insn %d cannot call exception cb directly\n",
 			find_call_insn(env, s, cb));
 		return -EINVAL;
 	}
+	for_each_marked_subprog(cg, s, CG_IN_EXC_CB) {
+		if (env->subprog_info[s].in_exception_cb)
+			continue;
+		verbose(env, "exception cb gets to %s(), whose address is taken elsewhere\n",
+			bpf_subprog_name(env, s));
+		return -EINVAL;
+	}
 	return 0;
 }
 
@@ -5756,22 +5776,13 @@ static int check_recursion(struct bpf_verifier_env *env, struct bpf_call_graph *
 static int check_callbacks(struct bpf_verifier_env *env, struct bpf_call_graph *cg)
 {
 	struct bpf_subprog_info *si = env->subprog_info;
-	struct bpf_insn *insn = env->prog->insnsi;
-	int i, s;
+	int s;
 
 	for_each_marked_subprog(cg, s, CG_IN_CB) {
 		if (si[s].has_ld_abs) {
 			verbose(env, "cannot use BPF_LD_[ABS|IND] within callback\n");
 			return -EINVAL;
 		}
-		for (i = si[s].start; i < si[s + 1].start; i++) {
-			if (!bpf_is_throw_kfunc(insn + i) || !env->insn_aux_data[i].seen)
-				continue;
-			verbose(env,
-				"bpf_throw kfunc (insn %d) cannot be called from callback subprog %d\n",
-				i, s);
-			return -EINVAL;
-		}
 	}
 	return 0;
 }
@@ -5871,6 +5882,12 @@ static void compute_call_depth(struct bpf_verifier_env *env, struct bpf_call_gra
 	int frame;
 
 	memset(dinfo, 0, cg->cnt * sizeof(*dinfo));
+	/* A landing pad of the main program calls the exception callback. */
+	s = env->exception_callback_subprog;
+	if (s) {
+		dinfo[s].calls = 1;
+		dinfo[s].depth = subprog_stack_size(env, 0);
+	}
 	bpf_call_graph_sort(cg, 0);
 	for (end = cg->cnt; end; end = start) {
 		start = cg->cycle[cg->order[end - 1]];
@@ -6094,7 +6111,7 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 	int cnt = env->subprog_cnt, i, j, s, err;
 	struct bpf_call_graph cg;
 	/* CALLED: the program can call the subprog, with a call insn or through its address */
-	enum { CALLED = 1 };
+	enum { CALLED = 1, IN_EXC_CB = 2 };
 
 	/* callx calls node 'cnt', which calls each subprog whose address is taken */
 	err = bpf_call_graph_init(&cg, cnt + 1);
@@ -6146,6 +6163,15 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 
 	bpf_call_graph_sort(&cg, 0);
 
+	/* what the exception callback can reach, see check_unwound_value(), check_exception_cb() */
+	j = env->exception_callback_subprog;
+	if (j) {
+		cg.marks[j] |= IN_EXC_CB;
+		bpf_call_graph_mark_callees(&cg, IN_EXC_CB);
+	}
+	for (s = 1; s < cnt; s++)
+		si[s].in_exception_cb = cg.marks[s] & IN_EXC_CB;
+
 	/*
 	 * A function that the program calls can leave with unwind_exit or cancel_exit, if the JIT
 	 * supports them and the loader has CAP_PERFMON. A function that only the kernel calls, like
@@ -11829,8 +11855,6 @@ enum {
 	INSN_IDX_UPDATED = 2,
 };
 
-static int process_bpf_exit_full(struct bpf_verifier_env *env,
-				 bool *do_print_state, bool exception_exit);
 static void account_current_path(struct bpf_verifier_env *env);
 
 /*
@@ -12357,17 +12381,6 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 						 BPF_REG_0);
 		}
 
-		if (env->subprog_info[subprog].might_throw) {
-			struct bpf_verifier_state *branch;
-
-			branch = push_stack(env, *insn_idx + 1, *insn_idx, false);
-			if (IS_ERR(branch)) {
-				verbose(env, "failed to push state for global subprog exception path\n");
-				return PTR_ERR(branch);
-			}
-			return process_bpf_exit_full(env, NULL, true);
-		}
-
 		/* continue with next insn after call */
 		return 0;
 	}
@@ -12950,8 +12963,7 @@ static int prepare_func_exit(struct bpf_verifier_env *env, int *insn_idx)
 		print_verifier_state(env, state, caller->frameno, true);
 	}
 	account_processed_insns(env, callee, caller);
-	/* clear everything in the callee. In case of exceptional exits using
-	 * bpf_throw, this will be done by do_check_block() for extra frames. */
+	/* clear everything in the callee */
 	free_func_state(callee);
 	state->frame[state->curframe--] = NULL;
 	invalidate_outgoing_stack_args(env, caller);
@@ -13144,26 +13156,23 @@ static bool returns_to_kernel(const struct bpf_verifier_state *state)
 	return !frame->subprogno || frame->in_exception_callback_fn;
 }
 
-static int check_reference_leak(struct bpf_verifier_env *env, bool exception_exit)
+static int check_reference_leak(struct bpf_verifier_env *env)
 {
 	struct bpf_verifier_state *state = env->cur_state;
 	struct bpf_reg_state *reg = reg_state(env, BPF_REG_0);
 	bool refs_lingering = false;
 	int i;
 
-	if (!exception_exit && cur_func(env)->frameno)
+	if (cur_func(env)->frameno)
 		return 0;
 
 	for (i = 0; i < state->acquired_refs; i++) {
 		if (state->refs[i].type != REF_TYPE_PTR)
 			continue;
-		/* found NULL on this path, see ref_of_caller(): a throw leaks nothing */
-		if (exception_exit && state->refs[i].found_null)
-			continue;
 		/* Allow struct_ops programs to return a referenced kptr back to
 		 * kernel. Type checks are performed later in check_return_code.
 		 */
-		if (!exception_exit && reg->id == state->refs[i].id &&
+		if (reg->id == state->refs[i].id &&
 		    env->prog->insnsi[env->insn_idx].code == (BPF_JMP | BPF_EXIT) &&
 		    st_ops_returns_ptr(env->prog) && returns_to_kernel(state))
 			continue;
@@ -13175,7 +13184,7 @@ static int check_reference_leak(struct bpf_verifier_env *env, bool exception_exi
 	return refs_lingering ? -EINVAL : 0;
 }
 
-static int check_resource_leak(struct bpf_verifier_env *env, bool exception_exit, bool check_lock, const char *prefix)
+static int check_resource_leak(struct bpf_verifier_env *env, bool check_lock, const char *prefix)
 {
 	int err;
 
@@ -13186,7 +13195,7 @@ static int check_resource_leak(struct bpf_verifier_env *env, bool exception_exit
 		return -EINVAL;
 	}
 
-	err = check_reference_leak(env, exception_exit);
+	err = check_reference_leak(env);
 	if (err) {
 		verbose(env, "%s would lead to reference leak\n", prefix);
 		return err;
@@ -13519,7 +13528,7 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 
 	switch (func_id) {
 	case BPF_FUNC_tail_call:
-		err = check_resource_leak(env, false, true, "tail_call");
+		err = check_resource_leak(env, true, "tail_call");
 		if (err)
 			return err;
 		break;
@@ -16224,7 +16233,8 @@ static int check_special_kfunc(struct bpf_verifier_env *env, struct bpf_call_arg
 	return 1;
 }
 
-static int check_return_code(struct bpf_verifier_env *env, int regno, const char *reg_name);
+static int check_unwound_value(struct bpf_verifier_env *env, int regno, const char *reg_name);
+static int push_unwind_edge(struct bpf_verifier_env *env, enum bpf_site_kind kind);
 
 /*
  * Does freeing an object of this type run code that a program may not call under a lock? The
@@ -16562,23 +16572,11 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 		}
 	}
 
+	/* bpf_throw() is never called. The frame is cancelled here, see unwind_frame(). */
 	if (meta.func_id == special_kfunc_list[KF_bpf_throw]) {
-		if (!bpf_jit_supports_exceptions()) {
-			verbose(env, "JIT does not support calling kfunc %s#%d\n",
-				func_name, meta.func_id);
-			return -ENOTSUPP;
-		}
-		env->seen_exception = true;
-		env->subprog_info[cur_func(env)->subprogno].throws = true;
-
-		/* In the case of the default callback, the cookie value passed
-		 * to bpf_throw becomes the return value of the program.
-		 */
-		if (!env->exception_callback_subprog) {
-			err = check_return_code(env, BPF_REG_1, "R1");
-			if (err < 0)
-				return err;
-		}
+		err = check_unwound_value(env, BPF_REG_1, "R1");
+		err = err ?: push_unwind_edge(env, BPF_SITE_THROW);
+		return err ?: PROCESS_BPF_EXIT;
 	}
 
 	bpf_diag_record_caller_saved(env, regs);
@@ -16834,9 +16832,6 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 	if (meta.func_id == special_kfunc_list[KF_bpf_session_cookie])
 		env->prog->call_session_cookie = true;
 
-	if (bpf_is_throw_kfunc(insn))
-		return process_bpf_exit_full(env, NULL, true);
-
 	return 0;
 }
 
@@ -20204,7 +20199,7 @@ static int check_ld_abs(struct bpf_verifier_env *env, struct bpf_insn *insn)
 	 * gen_ld_abs() may terminate the program at runtime, leading to
 	 * reference leak.
 	 */
-	err = check_resource_leak(env, false, true, "BPF_LD_[ABS|IND]");
+	err = check_resource_leak(env, true, "BPF_LD_[ABS|IND]");
 	if (err)
 		return err;
 
@@ -20899,8 +20894,7 @@ static void adjust_btf_func(struct bpf_verifier_env *env)
 	if (!aux->func_info)
 		return;
 
-	/* func_info is not available for hidden subprogs */
-	for (i = 0; i < env->subprog_cnt - env->hidden_subprog_cnt; i++)
+	for (i = 0; i < env->subprog_cnt; i++)
 		aux->func_info[i].insn_off = env->subprog_info[i].start;
 }
 
@@ -21001,23 +20995,26 @@ static int save_aux_ptr_type(struct bpf_verifier_env *env, enum bpf_reg_type typ
 
 /*
  * The program starts to unwind with the value in R@regno. In a program with bpf_throw() the landing
- * pads that the verifier emits pass the value on, and the main program returns it. Nobody
- * looks at what an async callback returns.
+ * pads pass it on and the main program returns it, so check it like R0 at the exit of the main
+ * program. Two cases are skipped: an async callback, whose return value nobody reads, and a
+ * program with an exception callback, which gets the value. The callback is not called a second
+ * time, so a value that is thrown in the callback or in a function that it reaches is checked.
  */
 static int check_unwound_value(struct bpf_verifier_env *env, int regno, const char *reg_name)
 {
 	if (env->cur_state->frame[0]->in_async_callback_fn)
 		return 0;
+	if (env->exception_callback_subprog &&
+	    !env->subprog_info[cur_func(env)->subprogno].in_exception_cb)
+		return 0;
 	return check_return_code(env, regno, reg_name);
 }
 
-static int process_bpf_exit_full(struct bpf_verifier_env *env,
-				 bool *do_print_state,
-				 bool exception_exit)
+static int process_bpf_exit_full(struct bpf_verifier_env *env, bool *do_print_state)
 {
 	struct bpf_func_state *cur_frame = cur_func(env);
 
-	if (!exception_exit && !env->cur_state->curframe && env->cur_state->instance_id)
+	if (!env->cur_state->curframe && env->cur_state->instance_id)
 		return exit_func_on_its_own(env, env->insn_idx);
 
 	/* We must do check_reference_leak here before
@@ -21026,25 +21023,11 @@ static int process_bpf_exit_full(struct bpf_verifier_env *env,
 	 * for which reference_state must match caller reference
 	 * state when it exits.
 	 */
-	int err = check_resource_leak(env, exception_exit,
-				      exception_exit || !env->cur_state->curframe,
-				      exception_exit ? "bpf_throw" :
+	int err = check_resource_leak(env, !env->cur_state->curframe,
 				      "BPF_EXIT instruction in main prog");
 	if (err)
 		return err;
 
-	/* The side effect of the prepare_func_exit which is
-	 * being skipped is that it frees bpf_func_state.
-	 * Typically, process_bpf_exit will only be hit with
-	 * outermost exit. do_check_block() frees the state with
-	 * any extra bpf_func_state left over
-	 * from not processing all nested function exits. We
-	 * also skip return code checks as they are not needed
-	 * for exceptional exits.
-	 */
-	if (exception_exit)
-		return PROCESS_BPF_EXIT;
-
 	if (env->cur_state->curframe) {
 		/* exit from nested function */
 		err = prepare_func_exit(env, &env->insn_idx);
@@ -21373,7 +21356,7 @@ static int do_check_insn(struct bpf_verifier_env *env, bool *do_print_state)
 				if (err)
 					return err;
 			}
-			return process_bpf_exit_full(env, do_print_state, false);
+			return process_bpf_exit_full(env, do_print_state);
 		}
 		return check_cond_jmp_op(env, insn, &env->insn_idx);
 	}
@@ -21880,8 +21863,8 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
 }
 
 /*
- * What the program returns when the verifier unwinds it, see unwind_frame(). No code of the program
- * chooses that value, so it is the one that refuses, drops or changes nothing. That is 0, but:
+ * The value that a cancelled program returns to the kernel. No code of the program chose it, so it
+ * is the value that refuses, drops or changes nothing. That is 0, except for:
  *
  *	tc					TC_ACT_SHOT, 0 is TC_ACT_OK
  *	lwt, flow dissector			BPF_DROP, 0 is BPF_OK
@@ -21896,6 +21879,7 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
  * is not complete.
  * An extension returns into the program that it extends, with the value of that program.
  * A subprog is left with the same value: its callers may pass it on, see bpf_site_has_value().
+ * The exception callback gets it and decides. A landing pad that the program has can replace it.
  */
 int bpf_cancelled_retval(struct bpf_verifier_env *env)
 {
@@ -21962,12 +21946,9 @@ static bool frame_holds_resources(const struct bpf_verifier_state *st)
 }
 
 /*
- * A loop or a recursion is out of budget in the current frame of @st, or what it called came back
- * with unwind_exit. What the program computed so far is not what it was meant to compute, so it's
- * better not to go on. The way to stop is to unwind: 'r0 = 0; unwind_exit'. The landing
- * pads that the callers have in the program are code like any other. They release what
- * the callers hold, or the program is rejected. Where a caller has none the verifier emits it.
- * There is no other way out. Returns why the frame cannot unwind, 0 if it can.
+ * Returns why the current frame of @st cannot be cancelled, or 0 if it can: its function has no
+ * exit, the program is loaded without CAP_PERFMON, or the frame has a caller in the program and
+ * its function cannot leave with cancel_exit.
  */
 static enum bpf_pad_conflict frame_cannot_unwind(struct bpf_verifier_env *env,
 						 const struct bpf_verifier_state *st)
@@ -22269,7 +22250,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		if (!plan->conflict)
 			plan->conflict = frame_cannot_unwind(env, st);
 		if (!plan->conflict && bpf_site_has_value(env, kind) &&
-		    frame->regs[BPF_REG_0].type != SCALAR_VALUE)
+		    frame->regs[bpf_site_value_reg(kind)].type != SCALAR_VALUE)
 			plan->conflict = BPF_CONFLICT_NO_VALUE;
 		certain = site_is_certain(env, plan, insn_idx);
 		/* there is no other way out */
@@ -22291,6 +22272,9 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	if (!bpf_site_has_value(env, kind)) {
 		bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0], bpf_cancelled_retval(env));
 		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
+	} else if (bpf_site_value_reg(kind) != BPF_REG_0) {
+		frame->regs[BPF_REG_0] = frame->regs[bpf_site_value_reg(kind)];
+		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
 	}
 	if (bpf_ret_reg_pair(env, frame->subprogno))
 		__mark_reg_const_zero(&frame->regs[BPF_REG_2]);
@@ -22327,7 +22311,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		}
 		err = exit_func_on_its_own(env, sub->exit_idx);
 	} else {
-		err = process_bpf_exit_full(env, &print_state, false);
+		err = process_bpf_exit_full(env, &print_state);
 	}
 	if (err == INSN_IDX_UPDATED)
 		err = bpf_flow_deliver(env, st, env->insn_idx, insn_idx, false);
@@ -24253,8 +24237,9 @@ static int do_check_subprogs(struct bpf_verifier_env *env)
 		return 0;
 
 	/*
-	 * Callbacks cannot throw, so the exception callback always runs in the
-	 * main program's context. It is presumed to be always called.
+	 * A landing pad of the main program calls the exception callback after its
+	 * releases, so the callback runs in the context of the main program. It is
+	 * presumed to be always called.
 	 */
 	if (env->exception_callback_subprog) {
 		sub_aux = subprog_aux(env, env->exception_callback_subprog);
@@ -24953,8 +24938,7 @@ static void add_insns_of_callees(struct bpf_verifier_env *env)
 
 static void print_verification_stats(struct bpf_verifier_env *env)
 {
-	/* Skip over hidden subprogs which are not verified. */
-	int i, subprog_cnt = env->subprog_cnt - env->hidden_subprog_cnt;
+	int i, subprog_cnt = env->subprog_cnt;
 
 	if (env->log.level & BPF_LOG_STATS) {
 		verbose(env, "verification time %lld usec\n",
@@ -25513,7 +25497,7 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 				BPF_REG_ARENA_SP);
 			return -EOPNOTSUPP;
 		}
-		if (aux->func && aux->func[subprog]->aux->exception_cb) {
+		if (subprog && subprog == aux->exception_callback_subprog) {
 			bpf_log(log,
 				"%s programs cannot attach to exception callback\n",
 				prog_extension ? "Extension" : "Tracing");
@@ -25530,12 +25514,6 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 			bpf_log(log, "Only fentry can attach to %s, which can unwind\n", tname);
 			return -EINVAL;
 		}
-		/* bpf_throw() would have to skip the trampoline that called the target */
-		if (subprog && aux->func && aux->func[subprog]->aux->might_throw &&
-		    !prog_extension && prog->expected_attach_type != BPF_TRACE_FENTRY) {
-			bpf_log(log, "Only fentry can attach to %s, which can throw\n", tname);
-			return -EINVAL;
-		}
 		/* What it takes of the stack is not counted, see bpf_insert_recursion_checks() */
 		if (aux->func && aux->func[subprog]->aux->in_recursion) {
 			bpf_log(log, "Cannot attach to %s, which is called in a recursion\n", tname);
diff --git a/tools/testing/selftests/bpf/DENYLIST.s390x b/tools/testing/selftests/bpf/DENYLIST.s390x
index f7e1e5f5511c..92786c6a9071 100644
--- a/tools/testing/selftests/bpf/DENYLIST.s390x
+++ b/tools/testing/selftests/bpf/DENYLIST.s390x
@@ -1,5 +1,6 @@
 # TEMPORARY
 # Alphabetical order
+exceptions                               # JIT does not support unwinding                                              (bpf_throw)
 exe_ctx                                  # execution context check (e.g., hardirq, softirq, etc)
 get_stack_raw_tp                         # user_stack corrupted user stack                                             (no backchain userspace)
 stacktrace_build_id                      # compare_map_keys stackid_hmap vs. stackmap err -2 errno 2                   (?)
diff --git a/tools/testing/selftests/bpf/bpf_experimental.h b/tools/testing/selftests/bpf/bpf_experimental.h
index 2893bf06ff25..92ed34e8233f 100644
--- a/tools/testing/selftests/bpf/bpf_experimental.h
+++ b/tools/testing/selftests/bpf/bpf_experimental.h
@@ -26,21 +26,21 @@ extern void bpf_iter_task_vma_destroy(struct bpf_iter_task_vma *it) __ksym;
 /* Description
  *	Throw a BPF exception from the program, immediately terminating its
  *	execution and unwinding the stack. The supplied 'cookie' parameter
- *	will be the return value of the program when an exception is thrown,
- *	and the default exception callback is used. Otherwise, if an exception
- *	callback is set using the '__exception_cb(callback)' declaration tag
- *	on the main program, the 'cookie' parameter will be the callback's only
- *	input argument.
+ *	will be the return value of the program when an exception is thrown.
+ *	Otherwise, if an exception callback is set using the
+ *	'__exception_cb(callback)' declaration tag on the main program, the
+ *	'cookie' parameter will be the callback's only input argument.
  *
- *	Thus, in case of default exception callback, 'cookie' is subjected to
+ *	Thus, without an exception callback, 'cookie' is subjected to
  *	constraints on the program's return value (as with R0 on exit).
  *	Otherwise, the return value of the marked exception callback will be
  *	subjected to the same checks.
+ *	A throw in an async callback ends that callback alone. A throw in the
+ *	exception callback ends the program with 'cookie', checked like R0.
  *
- *	Note that throwing an exception with lingering resources (locks,
- *	references, etc.) will lead to a verification error.
- *
- *	Note that callbacks *cannot* call this helper.
+ *	Each frame releases the resources that it holds (locks, references,
+ *	etc.) on the way, in a landing pad that the verifier emits. If it
+ *	cannot tell what a frame holds there is a verification error.
  * Returns
  *	Never.
  * Throws
diff --git a/tools/testing/selftests/bpf/prog_tests/arena_stack.c b/tools/testing/selftests/bpf/prog_tests/arena_stack.c
index 20950a8df3d8..d0d42b7a600f 100644
--- a/tools/testing/selftests/bpf/prog_tests/arena_stack.c
+++ b/tools/testing/selftests/bpf/prog_tests/arena_stack.c
@@ -118,7 +118,7 @@ static void test_nesting(struct arena_stack *skel)
 	sched_setaffinity(0, sizeof(old), &old);
 }
 
-/* bpf_throw() doesn't return the stack. Programs run when all stacks of the cpu are taken. */
+/* The landing pad of bpf_throw() ends in an exit, which returns the stack */
 static void test_throw(struct arena_stack *skel)
 {
 	cpu_set_t old;
@@ -264,8 +264,8 @@ static void test_no_memory(void)
 }
 
 /*
- * bpf_throw() in a main program that has stack arguments. The exception callback restores the
- * registers of the caller.
+ * bpf_throw() in a main program that has stack arguments. The registers of the caller are as they
+ * were.
  */
 static void test_throw_stack_args(void)
 {
diff --git a/tools/testing/selftests/bpf/prog_tests/exceptions.c b/tools/testing/selftests/bpf/prog_tests/exceptions.c
index fc36cd226fb1..b3997022bae7 100644
--- a/tools/testing/selftests/bpf/prog_tests/exceptions.c
+++ b/tools/testing/selftests/bpf/prog_tests/exceptions.c
@@ -266,7 +266,7 @@ static void test_exceptions_success(void)
 		}), "", 0);
 
 	if (test__start_subtest("non-throwing fexit -> throwing subprog"))
-		/* non-throwing fexit -> throwing subprog : BAD */
+		/* non-throwing fexit -> throwing subprog : BAD (it unwinds past the trampoline) */
 		RUN_EXT(-EINVAL, true, ({
 			prog = eskel->progs.pfexit;
 			bpf_program__set_autoload(prog, true);
@@ -274,10 +274,10 @@ static void test_exceptions_success(void)
 				       bpf_program__fd(skel->progs.exception_throw_subprog),
 				       "throwing_subprog"), "set_attach_target"))
 				goto done;
-		}), "Only fentry can attach to throwing_subprog, which can throw", 0);
+		}), "Only fentry can attach to throwing_subprog", 0);
 
 	if (test__start_subtest("throwing fexit -> throwing subprog"))
-		/* throwing fexit -> throwing subprog : BAD */
+		/* throwing fexit -> throwing subprog : BAD (it unwinds past the trampoline) */
 		RUN_EXT(-EINVAL, true, ({
 			prog = eskel->progs.throwing_fexit;
 			bpf_program__set_autoload(prog, true);
@@ -285,7 +285,7 @@ static void test_exceptions_success(void)
 				       bpf_program__fd(skel->progs.exception_throw_subprog),
 				       "throwing_subprog"), "set_attach_target"))
 				goto done;
-		}), "Only fentry can attach to throwing_subprog, which can throw", 0);
+		}), "Only fentry can attach to throwing_subprog", 0);
 
 	/* fmod_ret not allowed for subprog - Check so we remember to handle its
 	 * throwing specification compatibility with target when supported.
@@ -333,7 +333,7 @@ static void test_exceptions_success(void)
 				       bpf_program__fd(skel->progs.exception_throw_subprog),
 				       "throwing_subprog"), "set_attach_target"))
 				goto done;
-		}), "Cannot replace static functions", 0);
+		}), "Only fentry can attach to throwing_subprog", 0);
 
 	if (test__start_subtest("non-throwing extension -> non-throwing subprog"))
 		/* non-throwing extension -> non-throwing global subprog : OK */
@@ -347,26 +347,26 @@ static void test_exceptions_success(void)
 		}), "", 0);
 
 	if (test__start_subtest("non-throwing extension -> throwing global subprog"))
-		/* non-throwing extension -> throwing global subprog : OK */
-		RUN_EXT(0, false, ({
+		/* non-throwing extension -> throwing global subprog : BAD (its callers have landing pads) */
+		RUN_EXT(-EINVAL, true, ({
 			prog = eskel->progs.extension;
 			bpf_program__set_autoload(prog, true);
 			if (!ASSERT_OK(bpf_program__set_attach_target(prog,
 				       bpf_program__fd(skel->progs.exception_throw_subprog),
 				       "throwing_global_subprog"), "set_attach_target"))
 				goto done;
-		}), "", 0);
+		}), "Only fentry can attach to throwing_global_subprog", 0);
 
 	if (test__start_subtest("throwing extension -> throwing global subprog"))
-		/* throwing extension -> throwing global subprog : OK */
-		RUN_EXT(0, false, ({
+		/* throwing extension -> throwing global subprog : BAD (its callers have landing pads) */
+		RUN_EXT(-EINVAL, true, ({
 			prog = eskel->progs.throwing_extension;
 			bpf_program__set_autoload(prog, true);
 			if (!ASSERT_OK(bpf_program__set_attach_target(prog,
 				       bpf_program__fd(skel->progs.exception_throw_subprog),
 				       "throwing_global_subprog"), "set_attach_target"))
 				goto done;
-		}), "", 0);
+		}), "Only fentry can attach to throwing_global_subprog", 0);
 
 	if (test__start_subtest("throwing extension -> non-throwing global subprog"))
 		/* throwing extension -> non-throwing global subprog : OK */
@@ -380,26 +380,26 @@ static void test_exceptions_success(void)
 		}), "", 0);
 
 	if (test__start_subtest("non-throwing extension -> main subprog"))
-		/* non-throwing extension -> main subprog : OK */
-		RUN_EXT(0, false, ({
+		/* non-throwing extension -> main subprog : BAD (it throws) */
+		RUN_EXT(-EINVAL, true, ({
 			prog = eskel->progs.extension;
 			bpf_program__set_autoload(prog, true);
 			if (!ASSERT_OK(bpf_program__set_attach_target(prog,
 				       bpf_program__fd(skel->progs.exception_throw_subprog),
 				       "exception_throw_subprog"), "set_attach_target"))
 				goto done;
-		}), "", 0);
+		}), "Only fentry can attach to exception_throw_subprog", 0);
 
 	if (test__start_subtest("throwing extension -> main subprog"))
-		/* throwing extension -> main subprog : OK */
-		RUN_EXT(0, false, ({
+		/* throwing extension -> main subprog : BAD (it throws) */
+		RUN_EXT(-EINVAL, true, ({
 			prog = eskel->progs.throwing_extension;
 			bpf_program__set_autoload(prog, true);
 			if (!ASSERT_OK(bpf_program__set_attach_target(prog,
 				       bpf_program__fd(skel->progs.exception_throw_subprog),
 				       "exception_throw_subprog"), "set_attach_target"))
 				goto done;
-		}), "", 0);
+		}), "Only fentry can attach to exception_throw_subprog", 0);
 
 done:
 	exceptions_ext__destroy(eskel);
diff --git a/tools/testing/selftests/bpf/prog_tests/unwind_attach.c b/tools/testing/selftests/bpf/prog_tests/unwind_attach.c
index 5ec96f478493..6e3733aef105 100644
--- a/tools/testing/selftests/bpf/prog_tests/unwind_attach.c
+++ b/tools/testing/selftests/bpf/prog_tests/unwind_attach.c
@@ -111,9 +111,9 @@ void test_unwind_attach(void)
 	ASSERT_EQ(run(tgt_fd), 15, "retval");
 
 	/*
-	 * An exception callback returns from the frame of the main prog. Here
-	 * that's a return to a call that unwind_goto follows. unwind_exit of
-	 * the callback has to be exit: the pad wasn't verified with it.
+	 * The pad of the main prog calls the exception callback and leaves with
+	 * exit. unwind_exit of the callback gets to that exit like its exit
+	 * does: nothing unwinds into the prog that is extended.
 	 */
 	shared_fd = bpf_program__fd(tgt->progs.shared_pad);
 	attach(shared_fd, "global_never_unwinds", "freplace_throws", NULL, 3);
diff --git a/tools/testing/selftests/bpf/progs/arena_stack_throw.c b/tools/testing/selftests/bpf/progs/arena_stack_throw.c
index ac14139fb901..82a1fdb05c76 100644
--- a/tools/testing/selftests/bpf/progs/arena_stack_throw.c
+++ b/tools/testing/selftests/bpf/progs/arena_stack_throw.c
@@ -26,7 +26,6 @@ long never, throws, regs[4];
 
 /*
  * r6-r9 are in registers that a callee keeps. What the kfunc returns with is stored in regs[].
- * A program that can throw saves all such registers, so its own caller is not affected.
  */
 SEC("syscall")
 __naked int calls_kfunc(void)
diff --git a/tools/testing/selftests/bpf/progs/exceptions_fail.c b/tools/testing/selftests/bpf/progs/exceptions_fail.c
index 22503cf62e9f..9481ee97767d 100644
--- a/tools/testing/selftests/bpf/progs/exceptions_fail.c
+++ b/tools/testing/selftests/bpf/progs/exceptions_fail.c
@@ -106,12 +106,12 @@ int reject_exception_cb_type_5(struct __sk_buff *ctx)
 __noinline
 static int timer_cb(void *map, int *key, struct bpf_timer *timer)
 {
-	bpf_throw(0);
+	bpf_throw(1);
 	return 0;
 }
 
 SEC("?tc")
-__failure __msg("cannot be called from callback subprog")
+__success __retval(0)
 int reject_async_callback_throw(struct __sk_buff *ctx)
 {
 	struct hmap_elem *elem;
@@ -129,11 +129,12 @@ __noinline static int subprog_lock(struct __sk_buff *ctx)
 	bpf_spin_lock(&lock);
 	if (ctx->len)
 		bpf_throw(0);
+	bpf_spin_unlock(&lock);
 	return ret;
 }
 
 SEC("?tc")
-__failure __msg("function calls are not allowed while holding a lock")
+__success __retval(0)
 int reject_with_lock(void *ctx)
 {
 	bpf_spin_lock(&lock);
@@ -142,14 +143,14 @@ int reject_with_lock(void *ctx)
 }
 
 SEC("?tc")
-__failure __msg("function calls are not allowed while holding a lock")
+__success __retval(0)
 int reject_subprog_with_lock(void *ctx)
 {
 	return subprog_lock(ctx);
 }
 
 SEC("?tc")
-__failure __msg("bpf_throw cannot be used inside bpf_rcu_read_lock-ed region")
+__success __retval(0)
 int reject_with_rcu_read_lock(void *ctx)
 {
 	bpf_rcu_read_lock();
@@ -165,7 +166,7 @@ __noinline static int throwing_subprog(struct __sk_buff *ctx)
 }
 
 SEC("?tc")
-__failure __msg("bpf_throw cannot be used inside bpf_rcu_read_lock-ed region")
+__success __retval(0)
 int reject_subprog_with_rcu_read_lock(void *ctx)
 {
 	bpf_rcu_read_lock();
@@ -181,7 +182,7 @@ static bool rbless(struct bpf_rb_node *n1, const struct bpf_rb_node *n2)
 }
 
 SEC("?tc")
-__failure __msg("function calls are not allowed while holding a lock")
+__success __retval(0)
 int reject_with_rbtree_add_throw(void *ctx)
 {
 	struct foo *f;
@@ -196,7 +197,7 @@ int reject_with_rbtree_add_throw(void *ctx)
 }
 
 SEC("?tc")
-__failure __msg("Unreleased reference")
+__success __retval(0)
 int reject_with_reference(void *ctx)
 {
 	struct foo *f;
@@ -216,7 +217,7 @@ __noinline int global_subprog_may_throw(struct __sk_buff *ctx)
 }
 
 SEC("?tc")
-__failure __msg("Unreleased reference")
+__success __retval(0)
 int reject_global_subprog_throw_with_reference(struct __sk_buff *ctx)
 {
 	struct foo *f;
@@ -248,7 +249,7 @@ __noinline static int subprog_cb_ref(u32 i, void *ctx)
 }
 
 SEC("?tc")
-__failure __msg("Unreleased reference")
+__success __retval(0)
 int reject_with_cb_reference(void *ctx)
 {
 	struct foo *f;
@@ -262,7 +263,7 @@ int reject_with_cb_reference(void *ctx)
 }
 
 SEC("?tc")
-__failure __msg("cannot be called from callback")
+__success __retval(0)
 int reject_with_cb(void *ctx)
 {
 	bpf_loop(5, subprog_cb_ref, NULL, 0);
@@ -270,7 +271,7 @@ int reject_with_cb(void *ctx)
 }
 
 SEC("?tc")
-__failure __msg("Unreleased reference")
+__success __retval(0)
 int reject_with_subprog_reference(void *ctx)
 {
 	return subprog_ref(ctx) + 1;
@@ -304,7 +305,7 @@ __noinline int global_func(struct __sk_buff *ctx)
 
 SEC("?tc")
 __exception_cb(throwing_exception_cb)
-__failure __msg("cannot be called from callback subprog")
+__success __retval(0)
 int reject_throwing_exception_cb(struct __sk_buff *ctx)
 {
 	return 0;
@@ -370,7 +371,7 @@ __noinline static int loop_cb2(u32 index, int *ctx)
 }
 
 SEC("?tc")
-__failure __msg("cannot be called from callback")
+__success __retval(0)
 int reject_exception_throw_cb(struct __sk_buff *ctx)
 {
 	bpf_loop(5, loop_cb1, NULL, 0);
@@ -378,7 +379,7 @@ int reject_exception_throw_cb(struct __sk_buff *ctx)
 }
 
 SEC("?tc")
-__failure __msg("cannot be called from callback")
+__success __retval(0)
 int reject_exception_throw_cb_diff(struct __sk_buff *ctx)
 {
 	if (ctx->protocol)
@@ -417,7 +418,7 @@ __noinline static int rcu_lock_then_throw(void)
 }
 
 SEC("?tc")
-__failure __msg("bpf_throw cannot be used inside bpf_rcu_read_lock-ed region")
+__success __retval(0)
 int reject_subprog_rcu_lock_throw(void *ctx)
 {
 	rcu_lock_then_throw();
@@ -425,7 +426,7 @@ int reject_subprog_rcu_lock_throw(void *ctx)
 }
 
 SEC("?tc")
-__failure __msg("bpf_throw cannot be used inside bpf_preempt_disable-ed region")
+__success __retval(0)
 int reject_subprog_throw_preempt_lock(void *ctx)
 {
 	bpf_preempt_disable();
@@ -435,7 +436,7 @@ int reject_subprog_throw_preempt_lock(void *ctx)
 }
 
 SEC("?tc")
-__failure __msg("bpf_throw cannot be used inside bpf_local_irq_save-ed region")
+__success __retval(0)
 int reject_subprog_throw_irq_lock(void *ctx)
 {
 	unsigned long flags;
diff --git a/tools/testing/selftests/bpf/progs/res_spin_lock_fail.c b/tools/testing/selftests/bpf/progs/res_spin_lock_fail.c
index 8fd591bd1f6c..2f180c99590b 100644
--- a/tools/testing/selftests/bpf/progs/res_spin_lock_fail.c
+++ b/tools/testing/selftests/bpf/progs/res_spin_lock_fail.c
@@ -203,6 +203,8 @@ int res_spin_lock_bad_off(struct __sk_buff *ctx)
 }
 
 SEC("?tc")
+__arch_x86_64
+__arch_arm64
 __failure __msg("R1 doesn't have constant offset. bpf_res_spin_lock has to be at the constant offset")
 int res_spin_lock_var_off(struct __sk_buff *ctx)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
index 63697cbd5a92..ca7bdbd7e1ce 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
@@ -501,38 +501,7 @@ __naked void kfunc_stack_args(void)
 	: __clobber_all);
 }
 
-/*
- * bpf_throw() finds the registers that the main program saved from its stack pointer at the
- * call. x86 moves rsp for a kfunc that has stack arguments. bpf_throw() is not one of them.
- */
-SEC("syscall")
-__description("arena stack: no move of the stack pointer in front of bpf_throw()")
-__success
-__arch_x86_64
-__jited("	movq	%r9, {{.*}}(%rbp)")
-__jited("	callq	{{.*}}")
-__naked void throw_stack_args_jit(void)
-{
-	asm volatile (
-	".8byte %[adj];"
-	"r1 = 1;"
-	"r2 = 2;"
-	"r3 = 3;"
-	"r4 = 4;"
-	"r5 = 5;"
-	"*(u64 *)(r11 - 16) = 7;"
-	"*(u64 *)(r11 - 8) = 6;"
-	"call callee_7args;"
-	"r1 = r0;"
-	"call %[bpf_throw];"
-	"exit;"
-	:
-	: __imm(bpf_throw),
-	  __imm_insn(adj, ADJ(16))
-	: __clobber_all);
-}
-
-/* The caller of the program goes on with the registers that the exception callback restores */
+/* The landing pad leaves through the epilogue of the program, like any exit */
 SEC("syscall")
 __description("arena stack: the main program has stack arguments and throws")
 __success __retval(675)
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index cb6ae13141ae..0982873ed0c5 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -310,16 +310,14 @@ static __naked __noinline __used int throw_if_zero(void)
 	"exit;");
 }
 
-/* The code after the first call is dead. The load must not replace it. */
+/*
+ * The code after the first call is dead. bpf_throw() unwinds through the landing pad of the call,
+ * and a prog that is loaded without CAP_PERFMON gets none.
+ */
 SEC("tc")
-__description("barrier: after a call that never returns")
-__success SPECULATES __success_unpriv
-#ifdef SPEC_V1
-__xlated_unpriv("r1 = 0")
-__xlated_unpriv("call pc+")
-__xlated_unpriv("nospec")
-__xlated_unpriv("goto pc-2")
-#endif
+__description("bpf_throw() needs CAP_PERFMON")
+__success SPECULATES __failure_unpriv
+__msg_unpriv("CAP_PERFMON is required to unwind")
 __naked void never_returns(void)
 {
 	ASM(START
diff --git a/tools/testing/selftests/bpf/progs/verifier_jumps_ahead.c b/tools/testing/selftests/bpf/progs/verifier_jumps_ahead.c
index 7fc4a3c2acdc..1d49346f1466 100644
--- a/tools/testing/selftests/bpf/progs/verifier_jumps_ahead.c
+++ b/tools/testing/selftests/bpf/progs/verifier_jumps_ahead.c
@@ -541,7 +541,7 @@ void __kfunc_btf_root(void)
  * far ahead to keep 0 and 1 of the flag apart.
  */
 #define FLAG_AND_COOKIE(name, no, yes)			\
-__arch_x86_64 __arch_arm64 __arch_s390x			\
+__arch_x86_64 __arch_arm64				\
 __naked void name(void)					\
 {							\
 	asm volatile (					\
diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/testing/selftests/bpf/progs/verifier_passes.c
index 8b6db6898570..d17254990744 100644
--- a/tools/testing/selftests/bpf/progs/verifier_passes.c
+++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
@@ -1087,6 +1087,9 @@ int calls_hold_other_things(struct __sk_buff *skb)
  * a recursive function is verified on its own, also with an argument that can be NULL. When its
  * check of the stack fails it is unwound, and the landing pad of the caller drops the object: it
  * returns only with a pointer that it has tested.
+ * bpf_throw() unwinds through the callers as well. On the path with NULL the function still has
+ * the reference of its caller, who tests the pointer: it stays on its own.
+ * The progs call kfuncs and are unwound, which takes a JIT: without one they are not loaded.
  */
 static __noinline struct pair *throw_if_null(struct pair *p, long depth)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_private_stack.c b/tools/testing/selftests/bpf/progs/verifier_private_stack.c
index ed2a40475125..8f689ca69871 100644
--- a/tools/testing/selftests/bpf/progs/verifier_private_stack.c
+++ b/tools/testing/selftests/bpf/progs/verifier_private_stack.c
@@ -308,21 +308,8 @@ SEC("fentry/bpf_fentry_test9")
 __description("Private stack, exception in main prog")
 __success __retval(0)
 __arch_x86_64
-__jited("	pushq	%r9")
-__jited("...")
-__jited("	callq")
-__jited("	popq	%r9")
+__jited("	movq	%rdi, -0x200(%r9)")
 __arch_arm64
-__jited("	stp	x29, x30, [sp, #-0x10]!")
-__jited("	mov	x29, sp")
-__jited("	stp	xzr, x26, [sp, #-0x10]!")
-__jited("	mov	x26, sp")
-__jited("...")
-__jited("	stp	x19, x20, [sp, #-0x10]!")
-__jited("	stp	x21, x22, [sp, #-0x10]!")
-__jited("	stp	x23, x24, [sp, #-0x10]!")
-__jited("	stp	x25, x26, [sp, #-0x10]!")
-__jited("	stp	x27, x28, [sp, #-0x10]!")
 __jited("	mov	x27, {{.*}}")
 __jited("	movk	x27, {{.*}}, lsl #16")
 __jited("	movk	x27, {{.*}}")
@@ -331,10 +318,6 @@ __jited("	add	x27, x27, x10")
 __jited("	add	x25, x27, {{.*}}")
 __jited("	mov	x0, #0x2a")
 __jited("	str	x0, [x27]")
-__jited("	mov	x0, #0x0")
-__jited("	bl	0x{{.*}}")
-__jited("	mov	x8, x0")
-__jited("	ldp	x27, x28, [sp], #0x10")
 int private_stack_exception_main_prog(void)
 {
 	asm volatile ("			\
@@ -362,7 +345,6 @@ __jited("...")
 __jited("	callq")
 __jited("	popq	%r9")
 __arch_arm64
-__jited("	stp	x27, x28, [sp, #-0x10]!")
 __jited("	mov	x27, {{.*}}")
 __jited("	movk	x27, {{.*}}, lsl #16")
 __jited("	movk	x27, {{.*}}")
@@ -371,9 +353,6 @@ __jited("	add	x27, x27, x10")
 __jited("	add	x25, x27, {{.*}}")
 __jited("	mov	x0, #0x2a")
 __jited("	str	x0, [x27]")
-__jited("	bl	0x{{.*}}")
-__jited("	mov	x8, x0")
-__jited("	ldp	x27, x28, [sp], #0x10")
 int private_stack_exception_sub_prog(void)
 {
 	asm volatile ("			\
@@ -387,8 +366,8 @@ int private_stack_exception_sub_prog(void)
 
 /*
  * Nothing attaches the two fentry progs above, so they are loaded, but never
- * run. BPF_PROG_TEST_RUN does run a raw_tp prog. The default exception callback
- * returns the cookie of bpf_throw().
+ * run. BPF_PROG_TEST_RUN does run a raw_tp prog. It returns the cookie of
+ * bpf_throw().
  */
 SEC("raw_tp")
 __description("Private stack, run, exception in main prog")
@@ -396,9 +375,8 @@ __success __retval(1)
 __arch_x86_64
 __jited("	movq	%rdi, -0x200(%r9)")
 __jited("	movl	$0x1, %edi")
-__jited("	pushq	%r9")
-__jited("...")
-__jited("	callq")
+__jited("	movq	%rdi, %rax")
+__jited("	leave")
 __naked void private_stack_run_exception_main_prog(void)
 {
 	asm volatile ("			\
@@ -461,7 +439,7 @@ __naked static void private_stack_subprog_throw(void)
 	: __clobber_all);
 }
 
-/* Only the frame of the main prog counts, and it has nothing pushed at the call */
+/* The frame that throws has a private stack, the one that it unwinds to has none */
 SEC("raw_tp")
 __description("Private stack, run, exception in subprog, no private stack in main prog")
 __success __retval(3)
@@ -472,7 +450,7 @@ __jited("func #1")
 __jited("...")
 __jited("	movq	%rdi, -0x200(%r9)")
 __jited("	movl	$0x3, %edi")
-__jited("	pushq	%r9")
+__jited("	movq	%rdi, %rax")
 __naked void no_private_stack_run_exception_sub_prog(void)
 {
 	asm volatile ("				\
-- 
2.53.1-Meta

