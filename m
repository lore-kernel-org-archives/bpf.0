Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100070;
	b=Xkq8P/eJMks2fWfgxm8h/4s3BXeJ8u39fM15lcWVp4UYJ2p3lCbXrD364+GCnpUzJbPt
	 n3+Z58/bkvMZC1NhbokaB7vunA/o1AtyJnhTjNKQHo1Cust5tVA/lfZfhw6xADQmlBZpY
	 GTUhXo+ShfjlH4Z82Ba3JE0s3YAxi2Oua4agtLEaDSDXE/yW23hjcHKuGyFvN+TvaHNo+
	 V9lavgwOvjv1rmaMTP5gSirRj15pzfbAh8QWrHoc10IlxEPYabRNKgBleNrhKHftlabHh
	 y6gmZgLjcSfVVUoSwYVjCAHzPjpaYEFIwRUjVNEQVCzEVKfNlqoLCQV3NAXK2dNNUEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Ori3Q97o38GtbP7YNUyBYmiiLAxicjjCGKl74j9GFus=;
	b=HHS8M4zjUCKgrFUo0IwMFW2ujWGYtYPhfBmweD7bOXOpNfkXgRin7UVbUMOgTpA+CPLO
	 CLMM26+jDqMj29kMVE7ivgT4181eG9dkQPO5LAHALLxmPHetGhMXuSvt4LiRomMOKbaUV
	 puPp0irZx6XSrZnJtjeM4wiERxBwSc75FTzPESO7yJvEDunVgsqSmZqH18zBYAJe00opG
	 VwBXhsoXhLInduetYemppOznTopfsQgTdQQ7FBADJQOsD3PQMVMhB6lND4n8KEUPy3dv3
	 5l1lzW9jB1fsZwGSlp3oP73E/W9xt4kJzjb4Tx2In4ODChy/jqNpPEDXGwaNNv2rkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nL30zaSl;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D437B606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D437B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nL30zaSl
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-4adade2ee63so1691730fac.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100068; x=1796704868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ori3Q97o38GtbP7YNUyBYmiiLAxicjjCGKl74j9GFus=;
        b=nL30zaSlvh1/TJ9usZWL7uSjTEdR9Ni/GP5LrIlxfXpZ0g2nd/OXNiYFjoCx3E57YG
         tUzrYd4szpgg2x1YVJCA6MoXD7z7Vhq2ft+xjKHgkAXNnJdeoP4KqALpD+3OG46C1nq0
         t8SabYgMVwCLceRBMrwXeZ7kTxaN5d4nqaN8Mwzsz+dGcRpHFNFY91yzWcYMWI58qcXJ
         /hwEp/8p01Y4F2dRdgxZVnjq9kwS7TH8GO4TJnb4YxL8QaHCeopiKRo+kM3gulQWMrMJ
         ledkPN/r6cWKyDbDm7HQzOL7fUJQNjJYxXKKrHj76lstUAULmMWZNCjwdpuva1rxMDjd
         Ds+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100068; x=1796704868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ori3Q97o38GtbP7YNUyBYmiiLAxicjjCGKl74j9GFus=;
        b=pc0ekK+g47XnM2ndq63cxiI9KkzVE5W87Mroog2xwnyeZaTQhlDdnTitAQJcRmL7dJ
         Ynp+j/7W1lokP8ZdeFak53ZcUgMuyMzKB9O9o/vzXqo1qoC1uPjh2olYNzFzRDgOLtWa
         5OEmTo6RFtIAibf6Eo4EfJerPnkjXtdrtUzKHkSEaU0o4hQ9c6VD0seiq1N4rNKKCrai
         2ICY60C3NAzqYjuA/zQbblUKqkVUIlGZbLUovkDAL18ocrCmM6VEIICQoTaOdUB7vy1y
         TwcxIbE0m+qn1Bw4rLnp407uIjoNhNuUWUe0e/Tk0vw02fkUcNt/ww9O3enclSHPzohn
         HROw==
X-Gm-Message-State: APuU4Z84qd9g5smnnmQ4KFGY/2sVS21rj7RC/8/4hEswiNGdcyT9DFBS
	fDpMSfOXwsLeJ058fc4Ctrf3Idihi5xLbgrHFCJebKzXyRbv+GMgm1DRIp7s404LV+s=
X-Gm-Gg: AZFdTZdl3fpiaN67GxZK4PpwRTtbETtkK/TvwfOQkTOhqPfAVmSxRYclIfho/mMqwg+
	z22hnmuB3uFPODXaancnc0rw6hKMWkysCQ7NLv4QuYgRKNixDpbjKKIeIe/3efZwubHRarUb4GA
	EJMIXPEDYOc1bbYKOr/bqkDgm1ZnRdMztYWwepJddNz6Y9BmShyLx9PPTyG2aghApViEpU49edm
	ruQYU4kEKD0eTC+6jAGHJFyUXKFZGCoCx9N4gZCIueY7SWI5Trcv2lwb3ji6j3F5mIkNc2o9jKN
	MmVniD2nMRm0m3oTdwn2QBXg/d7ORnmRzSCzgRzfaaVI0V46N5Zx+VlmkoeTGR3gRNoClQVjELC
	I+2SRApBGAV7mX8cLsJZckZBiJLdmBYktxMEaKfdnnvMbuqY0rzz7A5u/0cdIeZFsCi7SO6LGAl
	KB8CbWIOMeZ4X3MjI4dtLFUKm1IKGtb/q1rqFQFxTVY1t77s0iD8b28UJWAdp7zpzqG0MU3ZjFM
	qQnz1VDLvhD890uu+Q1456wDg/Zw8+IfaCj27YQ41TddIxra1BMwAdkZwll4b/2F7a7Vzh0+t45
	vYiiFXGEGHZ6iMnWF/i+6hh2XDR0YsbDXhpT3Y9EzRCUd08EW3cgnIjILkHevqY1R2qsWLxPobw
	3Wzo7um4JMznZGI9CkS8Cj2fLupboHcpaHB9ELA==
X-Received: by 2002:a05:6871:4406:b0:4d3:7b7a:c820 with SMTP id 586e51a60fabf-4d37b7b348fmr8266669fac.39.1796100066836;
        Mon, 30 Nov 2026 20:41:06 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:40::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5ebdbb4fsm29273309fac.5.2026.11.30.20.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:06 -0800 (PST)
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
Subject: [PATCH bpf-next v1 22/73] bpf: Let a may_goto that the verifier adds go to its landing pad only
Date: Tue,  1 Dec 2026 05:38:49 +0100
Message-ID: <597464264538bb260baa90d8cc6b6e600bb39c9b.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=72871; i=memxor@gmail.com; h=from:subject:message-id; bh=0TANT6q0+T6b8jI9aPIlW/gy8EgtE4/vGLWb4OSNEYA=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb276m5+XQ1WTJPdyT3qyZVthY4fENIWXR0NcLygoPj8d qBXTUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgInUzWD4p7m6I2yucGihnPmpxtqIU0 7ZBqtlVxlve7xUYMvs64K35jMyvFyv5fD86Lzjq9e1FJg5sfs9lk9WvdHItFVgb1PolfhkXgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

Currently a may_goto that the verifier adds to a loop has two possible
targets, and so has the stack check of a recursive subprog:

                 the kernel can cancel    it cannot
                 the frame
  may_goto       landing pad              the exit of the loop
  stack check    landing pad              r0 = 0; exit

The right column is behaviour that the program does not have. The code
after the loop runs as if the loop had ended, and the caller of the
subprog continues with a result that nobody computed.

By now the kernel can cancel a frame in subprogs and in callbacks, so
remove the right column. A may_goto of the program itself is not changed.
A site in a frame that the kernel cannot cancel is rejected, and the log
gives the reason:

- "the function has no exit": it has neither an exit insn nor a call of
  bpf_throw();
- "the program is loaded without CAP_PERFMON";
- "the JIT or the helper that calls the function cannot unwind it": a
  subprog or a callback where the JIT is off or has no unwind_exit, which
  only x86-64 and arm64 have, an offloaded program, or the callback of a
  helper without an unwind label.

What changes for programs that load today:

- A program with such a site is rejected. Before, the may_goto left the
  loop there, and the stack check returned 0 from the subprog.
- Without CAP_PERFMON a program has no trip counts, and a loop that
  nothing else stops got a may_goto of the verifier. Now the verifier
  walks such a loop trip by trip, which costs load time in proportion to
  the trips, and the program loads only if the loop ends that way.

One point needs care. Every edge of may_goto that a pass takes now
cancels a frame, and the first pass takes more of them than the program
has in the end, because it does not know the trip counts yet. So a missing
pad counts only at a site that the program keeps (bpf_site_is_used()).
During a pass it is an error only at a site that cannot disappear any more
(site_is_certain()). At any other site the state just ends.

The second target goes away with its special cases. These are guard_to
and bpf_head_guard_target(), for an edge that the control flow graph did
not have, the 'r0 = 0; exit' of a subprog with its nospec barrier, and the
guess of a path-sensitive run about the target.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/verifier.rst                | 135 ++++++++++----
 include/linux/bpf_verifier.h                  |  39 +---
 kernel/bpf/const_fold.c                       |  11 +-
 kernel/bpf/failing_path.c                     |   8 +-
 kernel/bpf/fixups.c                           |  81 ++++----
 kernel/bpf/flow.c                             | 107 ++++-------
 kernel/bpf/liveness.c                         |  14 --
 kernel/bpf/pads.c                             |  40 +++-
 kernel/bpf/precision.c                        |   3 -
 kernel/bpf/verifier.c                         | 175 ++++++++----------
 .../bpf/progs/compute_live_registers.c        |   8 +-
 .../selftests/bpf/progs/plain_c_arena_htab.c  |   2 +
 .../bpf/progs/plain_c_arena_strsearch.c       |   2 +
 .../bpf/progs/plain_c_verifier_arena_large.c  |   2 +
 .../selftests/bpf/progs/verifier_barrier.c    |  73 ++------
 .../selftests/bpf/progs/verifier_budget.c     |  12 +-
 .../selftests/bpf/progs/verifier_loop_walk.c  |   2 +
 .../selftests/bpf/progs/verifier_passes.c     |   2 +-
 18 files changed, 333 insertions(+), 383 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index 0bffb2b1476a..21c92b7e829a 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -756,27 +756,18 @@ none of these holds                    the verifier adds ``may_goto``
 =====================================  =========================================
 
 *may_goto* is a jump that is taken when the program has looped too long. The
-verifier puts it before a jump that leaves the loop, or at the header. It
-checks the new edge like any other edge::
+verifier puts it before a jump that leaves the loop, or at the header. The new
+edge goes to a *landing pad* that the verifier generates after the last insn of
+the function::
 
   do {                          do {
           p = lookup();                 p = lookup();
-  } while (!p);                         may_goto leave;
+  } while (!p);                         may_goto pad;
   use(p);                       } while (!p);
                                 use(p);
-                                ...
-                                leave: return 0;
 
-Where does the edge go? The verifier takes the first line that is possible:
-
-- In the main function: ``return 0``, if nothing has to be released and 0 is a
-  valid result.
-- In another function: *unwind*, if nothing has to be released and each call has
-  an ``unwind_goto`` after it. The function leaves with ``unwind_exit``, and
-  ``unwind_goto`` jumps to the code of the caller that cleans up.
-- The exit of the loop. The code there has to be safe. From a header the edge
-  leaves the outer loops too. If the code there reads a register that is not
-  set, the function returns 0.
+When the jump is taken, the kernel cancels the program: the pad releases what
+the function holds, and ``use(p)`` does not run. See `Cancellation`_.
 
 A loop without an exit is an error.
 
@@ -911,7 +902,7 @@ recursion           the start of the function     a check at run time
 ==================  ============================  ==============================
 
 A recursive function starts with ``may_goto`` and a test of the free stack. If
-there is no room, it returns 0 or unwinds. The verifier checks that edge too.
+there is no room, the program is cancelled. The verifier checks that edge too.
 A recursion in frames is not joined. It has to end in ``MAX_CALL_FRAMES``.
 
 An async callback, for example of a timer, runs later. It starts as a new state
@@ -919,6 +910,79 @@ with an empty stack. ``callx`` is checked as a call of each function that the
 register can hold. ``bpf_throw()`` ends the program from any frame, so nothing
 can be held there.
 
+Cancellation
+============
+
+The kernel *cancels* a program when it has to end the program before the
+program returns by itself: a ``may_goto`` of the verifier is taken, or the
+stack check of a recursive function fails. Each frame of the program then
+releases what it holds, and the program returns a value that the kernel
+chooses.
+
+An insn at which the kernel can cancel the program is a *site*: one of these
+two insns, or a call whose callee can be cancelled. For each site the verifier
+generates a landing pad after the last insn of the function. The pad releases
+what the frame holds at the site and leaves the frame::
+
+  bpf_rcu_read_lock();                       call bpf_rcu_read_lock
+  do {                                    1: ...
+          p = bpf_map_lookup_elem(...);      call bpf_map_lookup_elem
+  } while (!p);                              may_goto pad
+  v = *p;                                    if r0 == 0 goto 1b
+  bpf_rcu_read_unlock();                     ...
+  return v;                                  exit
+                                        pad: call bpf_rcu_read_unlock
+                                             r0 = 0
+                                             exit
+
+When the time is up, ``may_goto`` jumps to the pad, and the program ends without
+getting to ``*p``.
+
+The pad of a function that the kernel called ends in ``exit``. The main
+function returns the value that the kernel chooses for the program type, see
+``bpf_cancelled_retval()``: the one that refuses, drops or changes nothing,
+such as ``TC_ACT_SHOT`` for tc or ``-EPERM`` for an LSM hook that returns an
+errno. It is 0 in the listings here.
+
+The pad of a function that the program called ends in ``unwind_exit``. That
+insn returns to the ``unwind_goto`` after the call, which jumps to the landing
+pad of the call in the caller. So the frames are cancelled one by one. When a
+callback is cancelled, its helper returns to the ``unwind_goto`` after its own
+call. The verifier adds the ``unwind_goto`` where the program has none.
+
+A function *cannot be cancelled* if it has neither ``exit`` nor a call of
+``bpf_throw()``, or if the program is loaded without ``CAP_PERFMON``. A
+function that the program calls cannot be cancelled either if the JIT lacks
+``unwind_exit``, which only the JITs of x86-64 and arm64 have, or if its caller
+is a helper that cannot pass a cancellation on. In such a function a loop that
+needs a ``may_goto`` of the verifier and a recursion reject the program.
+
+Landing pads
+------------
+
+A state that gets to a site leaves its frame there, see ``unwind_frame()``. The
+verifier does not check the insns of the landing pad. The pad is a fixed list
+of calls, so it has to be right for all states at its site. It makes at most 8
+releases, and it calls only what the program could call at the site, for
+example under a lock of a caller. For each release the pad has to know two
+things:
+
+- Where the pointer is that the release takes. The pad loads it from a
+  *location*: a register or a stack slot of the program that is live at the
+  site and holds the pointer in all states. For a task that the program keeps
+  in ``R6`` the pad is ``r1 = r6; call bpf_task_release``. After a call only
+  ``R6`` - ``R9`` and the stack are locations.
+- Whether the frame holds it. If all states at the site hold it, the site
+  tells. If some do not, the pad tests the location for NULL, as the program
+  does. The location has to be 0 in the states that do not hold it.
+
+If the verifier cannot generate one pad for all states at a site, that is an
+error of the pass, like an unproven insn: a later pass that keeps more states
+apart may not have it. If the error stays, the program is rejected, and the log
+says why::
+
+  landing pad of may_goto at 7: conflict: the number of sections differs
+
 After an error
 ==============
 
@@ -1071,7 +1135,7 @@ The run has the same checks as a pass, and other rules:
   insn.
 - If only the jump on the iv depends on the xregs that moved in a trip, and all
   other live xregs are the same, the path skips trips.
-- If a loop does not end, the path continues where ``may_goto`` leaves it.
+- If a loop does not end, the frame is cancelled at its ``may_goto``.
 
 The path can end only at an unproven insn of the last pass. This includes an
 insn that was unproven because of another one. An error at any other insn drops
@@ -1082,7 +1146,7 @@ is something new: after ADD_DEPS, after a partition helped, after the budget
 grew, and before the final reject. It does not start again when there is a
 failing path.
 
-Three guesses of the run can make a path that the program cannot take. If such
+Two guesses of the run can make a path that the program cannot take. If such
 a path cuts the budget, a valid program can be rejected. So a path of such a
 run, a *path with a guess*, goes to the log, but the budget is not cut. If a
 pass has a real error, the log has that error.
@@ -1124,19 +1188,6 @@ also for a ring index. The same function finds it::
 The next runs keep this answer. So it is also a guess if the run made a guess
 before it.
 
-The third guess is the target of ``may_goto``. All states have the same one::
-
-  large = x > 7;
-  while (...) {
-          if (large && x <= 7) lock();        only a join gets here
-          do { p = lookup(); } while (!p);    gets may_goto
-          *p
-  }
-
-With no lock the target is ``return 0``. The joined state gets to ``lock()``, so
-the pass selects the code after the loop. A path with no lock goes there too,
-and ``*p`` fails.
-
 The run accepts nothing: it drops states and skips trips. It is not the verdict
 either: a path has ranges too, and it can fail at an insn that a pass proves.
 
@@ -1276,13 +1327,18 @@ A barrier has to stop each edge that leads to the insn::
 
   fall-through, jump, call, return     barrier before the insn
   exit of a callback --> helper        barrier at the exit
-  may_goto --> r0 = 0; exit            barrier before r0 = 0
   call --> recursion in frames         barrier at the call
   return --> dead code                 goto -1 replaces the code
 
 A speculative state is joined only with speculative states, and it subsumes
 only speculative states.
 
+A landing pad has no barrier, and no speculative state is checked on the way to
+one. So only a program that is loaded with ``CAP_PERFMON`` gets landing pads
+and can have ``unwind_exit`` and ``unwind_goto``. Without it no function can be
+cancelled, see `Cancellation`_: a loop that needs a ``may_goto`` of the
+verifier and a recursion are rejected.
+
 Some mechanisms depend on a capability. The last line is there because the cpu
 can go past the jump that a proof needs:
 
@@ -1292,14 +1348,15 @@ can go past the jump that a proof needs:
                                    full `Limits`_
 ``CAP_PERFMON``                    trip count, reads of stack that is not
                                    written, pointers as numbers, access to BTF
-                                   objects, arena, recursion
+                                   objects, arena, recursion, landing pads
 ``CAP_PERFMON`` or no mitigations  equations of pointers, equations that a join
                                    makes from constants, the end of infeasible
                                    states, skipped first trips, stack access
                                    with many offsets, pointers out of the object
 =================================  =============================================
 
-Without a trip count a loop gets ``may_goto``, or it is peeled.
+Without a trip count a loop gets ``may_goto``, which needs ``CAP_PERFMON`` as
+well, or it is peeled.
 
 Limits
 ======
@@ -1459,6 +1516,10 @@ Common errors
 ``loop at insn 2 never exits``
   The loop has no edge that leaves it.
 
+``landing pad of may_goto at 7: conflict: the number of sections differs``
+  The verifier cannot generate one landing pad for all states that get to the
+  site. The text after "conflict:" says why, see `Landing pads`_.
+
 ``BPF program is too complex``, ``the limit on cost or memory ended pass 6``
   The load is over a limit. If a pass had an error before, the log has that
   error, or a path with a guess. That path can be false.
@@ -1470,6 +1531,8 @@ Words
 barrier             the ``nospec`` insn, it stops speculative execution
 basic block         a run of insns without a jump into it or out of it
 budget              a limit on the cost of one step
+cancel              the kernel ends the program before it returns by itself, and
+                    each frame releases what it holds
 checked             the bytes of a packet that are known to be before its end
 control_deps        xregs whose value flows to a jump that can skip an unproven
                     insn
@@ -1502,8 +1565,11 @@ iv                  induction variable: each trip adds a constant to it
 join                two states become one that has the values of both
 join point          an insn where states can meet
 join_key            what has no join: states with two join_keys never meet
+landing pad         code that the verifier generates for a site: it releases
+                    what the frame holds and leaves the frame
 leftover            all trips that are not peeled
 live                read later, before it is written
+location            a register or a stack slot that holds a pointer at a site
 may_goto            a jump that is taken when the program has looped too long
 on its own          a function is checked without the frames of its callers
 partition           keep more states apart in the next pass
@@ -1517,6 +1583,7 @@ proven              an insn whose check did not fail in a state of the pass
 prune               drop a state that another state subsumes
 refine              remove values that a jump excludes
 seed                an insn whose reads start the backward slice
+site                an insn at which the kernel can cancel the program
 snapshot            a copy of the fixups and bounds that a pass writes
 speculative         the cpu can have the state only after a wrong prediction
 spill               a store of a register to a stack slot
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 2853a463df52..f548d38d8708 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -484,6 +484,8 @@ enum bpf_pad_conflict {
 	BPF_CONFLICT_NO_PLACE,
 	BPF_CONFLICT_ORDER_DIFFERS,
 	BPF_CONFLICT_CANNOT_UNWIND,
+	BPF_CONFLICT_NO_EXIT,
+	BPF_CONFLICT_NO_PERFMON,
 	BPF_CONFLICT_CALLER_SAVED,
 };
 
@@ -548,6 +550,7 @@ struct bpf_pad_plan {
 	u8 kind;			/* enum bpf_site_kind */
 	u8 conflict;			/* enum bpf_pad_conflict */
 	bool visited;
+	bool used;			/* the program keeps the site, see bpf_pads_mark_used() */
 	u8 sections[BPF_PAD_NR_SECTIONS]; /* how many of each class the frame has entered */
 	u8 nr_ents;
 	bool ordered;			/* see order_ents() */
@@ -1008,8 +1011,6 @@ struct bpf_loop {
 	bool rt_bounded;
 	/* insns in the loop, nested loops included */
 	u32 nr_insns;
-	/* not rt_bounded: there are places for may_goto, see guard_to in bpf_insn_aux_data */
-	bool has_guards;
 
 	/* What one pass gives to the next pass */
 	struct_group_tagged(bpf_loop_precision, precision,
@@ -1111,7 +1112,6 @@ struct bpf_insn_aux_data {
 	u64 cast_arena:1; /* addr_space_cast of an address in arena */
 	u64 cast_mov:1; /* addr_space_cast of a pointer that is not in arena, it's a move */
 	u64 loop_guard:1; /* may_goto is added in front of this instruction */
-	u64 guard_unwinds:1; /* it leaves the subprog */
 	u64 speculative_first:1; /* a speculative state came to it first */
 	u64 call_recorded:1; /* see record_call_fixup() */
 	u64 pessimized:1; /* see bpf_partition_for_pessimized() */
@@ -1138,8 +1138,6 @@ struct bpf_insn_aux_data {
 	);
 
 	/* what one pass gives to the next pass, see bpf_flow_new_pass() */
-	u32 guard_no_unwind:1; /* it cannot unwind from here, at least sometimes */
-	u32 guard_unset_reg:1; /* where it goes a register is read that is not set here */
 	u32 non_speculative_first:1; /* speculative states end here, their fixups did not fit */
 	u32 acquires:1; /* a reference or a lock */
 	u32 releases:1;
@@ -1147,7 +1145,6 @@ struct bpf_insn_aux_data {
 	/* below flags are initialized once */
 	u32 bb_end:1; /* last instruction of a basic block */
 	u32 guard_place:1; /* it is the place for may_goto if the loop needs one */
-	u32 guard_at_header:1; /* there is no better place than the header of the loop */
 	/* true if instruction is a call to a helper function that
 	 * accepts callback function as a parameter.
 	 */
@@ -1201,8 +1198,6 @@ struct bpf_insn_aux_data {
 	 * stop, -1 if none was found. It doesn't stop the loops around that one either.
 	 */
 	s32 not_stopped;
-	/* where may_goto in front of this instruction goes */
-	s32 guard_to;
 	/* additional information about the loop if this instruction is a loop header */
 	struct bpf_loop *loop;
 	/* the call of a callback, or the first insn of a recursive function */
@@ -1369,6 +1364,8 @@ struct bpf_subprog_info {
 	 * to, see mark_unwind_above(). For a global subprog the bit goes to the next pass.
 	 */
 	bool did_unwind: 1;
+	/* it did so at a site that the program keeps for sure, see site_is_certain() */
+	bool unwinds_for_sure: 1;
 	u8 code_stack_args;
 	u16 stack_arg_cnt; /* incoming + max outgoing */
 	u16 max_out_stack_arg_cnt;
@@ -2018,7 +2015,7 @@ void bpf_flow_put_header_state(struct loop_stack_entry *entry);
 int bpf_flow_deliver(struct bpf_verifier_env *env, struct bpf_verifier_state *st,
 		     int insn_idx, int prev_insn_idx, bool again);
 int bpf_flow_next(struct bpf_verifier_env *env, int *prev_insn_idx, u64 *log_pos, u64 *diag_pos);
-int bpf_flow_needs_guard(struct bpf_verifier_env *env, struct bpf_loop *loop);
+void bpf_flow_needs_guard(struct bpf_verifier_env *env, struct bpf_loop *loop);
 int bpf_flow_call(struct bpf_verifier_env *env, struct bpf_verifier_state *caller,
 		  struct bpf_verifier_state *entry, int subprog, int call_idx);
 int bpf_flow_exit(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int exit_idx);
@@ -2026,6 +2023,7 @@ void bpf_flow_next_is_no_bound(struct bpf_verifier_env *env, int insn_idx, int h
 bool bpf_flow_loops_lost_bound(struct bpf_verifier_env *env);
 void bpf_flow_new_pass(struct bpf_verifier_env *env);
 void bpf_flow_drop_guards(struct bpf_verifier_env *env);
+bool bpf_flow_guard_is_guess(struct bpf_verifier_env *env, int idx);
 int bpf_flow_place_guards(struct bpf_verifier_env *env);
 /* verifier.c, for flow.c */
 int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge_loop,
@@ -2038,6 +2036,7 @@ int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *cal
 		    const struct bpf_verifier_state *exit, int call_idx);
 int bpf_insert_sites(struct bpf_verifier_env *env);
 void bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env);
+bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan);
 bool bpf_insn_is_iter_next(struct bpf_verifier_env *env, struct bpf_insn *insn);
 bool bpf_insn_leaves_loop(struct bpf_verifier_env *env, int h, int n);
 int bpf_insert_recursion_checks(struct bpf_verifier_env *env);
@@ -2057,6 +2056,7 @@ struct bpf_pad_plan *bpf_pad_visit(struct bpf_verifier_env *env,
 int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan, int subprog,
 		  struct bpf_insn *buf, struct bpf_insn_aux_data *aux);
 void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pad_plan *plan);
+void bpf_pads_mark_used(struct bpf_verifier_env *env);
 int bpf_pads_settle(struct bpf_verifier_env *env);
 bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux);
 bool bpf_pad_can_be_shared(const struct bpf_pad_plan *plan);
@@ -2367,27 +2367,6 @@ const char *bpf_subprog_name(const struct bpf_verifier_env *env, int subprog);
 int bpf_jmp_offset(struct bpf_insn *insn);
 struct bpf_iarray *bpf_insn_successors(struct bpf_verifier_env *env, u32 idx);
 
-/*
- * Where the program goes from may_goto and from the checks that the verifier adds:
- * - May_goto before a jump goes where the jump goes, with the registers and the stack
- *   as they are before the jump. bpf_insn_successors() has that edge.
- * - A subprog that is out of budget is left at once, see unwind_frame(). No insn of it follows.
- * - May_goto before the header of a loop goes to where the loops around it are left: from
- *   @idx to what is returned here, -1 if there is none. No such edge. The registers and the
- *   stack are what they are before @idx.
- *
- * The main pass looks at the states that go there. What is computed from the graph before
- * the main pass has to take these edges into account where the main pass relies on it:
- * - Against the direction of the edges, liveness: what is live at the target is live at @idx.
- * - In the direction of the edges, bpf_compute_const_regs() and compute_subprog_args(): what
- *   holds on all edges of the graph to the target doesn't hold on this one.
- */
-static inline int bpf_head_guard_target(const struct bpf_verifier_env *env, int idx)
-{
-	const struct bpf_insn_aux_data *aux = &env->insn_aux_data[idx];
-
-	return aux->guard_at_header ? aux->guard_to : -1;
-}
 bool bpf_subprog_is_global(const struct bpf_verifier_env *env, int subprog);
 int bpf_cancelled_retval(struct bpf_verifier_env *env, int subprog);
 bool bpf_prog_may_run_in_nmi(const struct bpf_verifier_env *env);
diff --git a/kernel/bpf/const_fold.c b/kernel/bpf/const_fold.c
index 1a7e521a4b92..1a84ba1d27bf 100644
--- a/kernel/bpf/const_fold.c
+++ b/kernel/bpf/const_fold.c
@@ -253,7 +253,7 @@ int bpf_compute_const_regs(struct bpf_verifier_env *env)
 	struct const_arg_info ci_out[MAX_BPF_REG];
 	struct bpf_iarray *succ;
 	bool changed;
-	int i, r, t, err;
+	int i, r, err;
 
 	/* kvzalloc zeroes memory, so all entries start as CONST_ARG_UNVISITED (0) */
 	env->mem += insn_cnt * sizeof(*ci_in);
@@ -268,15 +268,6 @@ int bpf_compute_const_regs(struct bpf_verifier_env *env)
 		for (r = 0; r < MAX_BPF_REG; r++)
 			ci_in[start][r] = unknown;
 	}
-	/*
-	 * The program gets from the head of a loop to where the loop is left, once the loops are
-	 * known. That is not an edge of the graph.
-	 */
-	for (i = 0; i < insn_cnt; i++) {
-		t = bpf_head_guard_target(env, i);
-		for (r = 0; r < MAX_BPF_REG && t >= 0; r++)
-			ci_in[t][r] = unknown;
-	}
 
 redo:
 	err = bpf_add_cost_and_check(env, env->cfg.cur_postorder * 2ULL, BPF_COST_XREG);
diff --git a/kernel/bpf/failing_path.c b/kernel/bpf/failing_path.c
index 26469e41f04a..3c7dfb3270f9 100644
--- a/kernel/bpf/failing_path.c
+++ b/kernel/bpf/failing_path.c
@@ -67,10 +67,10 @@ static int compute_hops(struct bpf_verifier_env *env)
 				succ = bpf_insn_successors(env, n);
 				iarray_for_each(t, succ)
 					changed |= shorter_via(prec, n, t);
-				/* see check_loop_guard() and check_recursion_guard() */
-				if (aux->guard_place)
-					changed |= shorter_via(prec, n, aux->guard_to);
-				/* the function is left there, see unwind_frame() */
+				/*
+				 * A frame can leave its function here, see check_loop_guard(),
+				 * check_recursion_guard() and unwind_frame().
+				 */
 				if ((aux->guard_place || (sub[s].cycle && n == sub[s].start)) &&
 				    sub[s].exit_idx != U32_MAX)
 					changed |= shorter(&prec->hops_to_exit[n], 0);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 25c0b0552b4d..97a885c077ee 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -591,8 +591,6 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
 {
 	int n = 0;
 
-	if (!env->bypass_spec_v1)
-		buf[n++] = BPF_ST_NOSPEC();
 	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env, s));
 	if (bpf_ret_reg_pair(env, s))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
@@ -603,7 +601,7 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
 /*
  * The landing pad of a site in subprog @s. The only exit of a pad is its last insn. Nothing in a
  * pad is hardened against a cpu that mispredicts: only a program that is loaded with CAP_PERFMON
- * gets one, see frame_can_unwind().
+ * gets one, see frame_cannot_unwind().
  * Returns the number of insns, BPF_PAD_MAX_INSNS + 1 at most.
  */
 static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_plan *plan,
@@ -616,23 +614,21 @@ static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_pl
 	return n;
 }
 
-static bool guard_leaves_subprog(const struct bpf_insn_aux_data *aux)
-{
-	return aux->loop_guard && aux->guard_unwinds;
-}
-
-/* Does the program leave the frame at the site of @plan, which is at insn @i? */
-static bool site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
+/*
+ * Does the program keep the site of @plan at insn @i? The main pass records more sites than that:
+ * a loop that turns out to have a trip count gets no may_goto, for example.
+ */
+bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
 {
 	int s;
 
 	switch (plan->kind) {
 	case BPF_SITE_GUARD:
-		return guard_leaves_subprog(&env->insn_aux_data[i]);
+		return env->insn_aux_data[i].loop_guard;
 	case BPF_SITE_RECURSION:
 		return bpf_find_containing_subprog(env, i)->recursive;
 	case BPF_SITE_CALL:
-		if (!plan->visited || plan->conflict)
+		if (!plan->visited)
 			return false;
 		bpf_pad_for_each_callee(plan, s)
 			if (env->subprog_info[s].can_unwind)
@@ -662,9 +658,9 @@ void bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env)
 			if (sub->can_unwind || !sub->bail_unwinds)
 				continue;
 			for (i = sub->start; i < sub[1].start && !sub->can_unwind; i++) {
-				sub->can_unwind = guard_leaves_subprog(&aux[i]);
+				sub->can_unwind = aux[i].loop_guard;
 				for (plan = aux[i].pad_plans; plan; plan = plan->next)
-					sub->can_unwind |= site_is_used(env, i, plan);
+					sub->can_unwind |= bpf_site_is_used(env, i, plan);
 			}
 			changed |= sub->can_unwind;
 		}
@@ -675,7 +671,21 @@ void bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env)
 static bool plan_has_pad(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
 {
 	/* bpf_insert_recursion_checks() emits the pad of the check */
-	return plan->kind != BPF_SITE_RECURSION && site_is_used(env, i, plan);
+	return plan->kind != BPF_SITE_RECURSION && bpf_site_is_used(env, i, plan);
+}
+
+/* The record of the site of @kind at insn @i. An empty one is made if no state reached the site. */
+static struct bpf_pad_plan *unvisited_plan(struct bpf_verifier_env *env, int i,
+					   enum bpf_site_kind kind)
+{
+	struct bpf_pad_plan *plan = bpf_pad_plan(&env->insn_aux_data[i], kind);
+
+	if (plan)
+		return plan;
+	plan = bpf_pad_plan_get(env, i, kind);
+	if (plan)
+		plan->used = true;
+	return plan;
 }
 
 /*
@@ -692,12 +702,15 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 	struct bpf_pad_plan *plan;
 
 	for (i = env->subprog_info[s].start; i <= last; i++) {
-		/* no state got there in the pass: the empty plan will do */
-		if (guard_leaves_subprog(&aux[i]) && !bpf_pad_plan_get(env, i, BPF_SITE_GUARD))
+		if (aux[i].loop_guard && !unvisited_plan(env, i, BPF_SITE_GUARD))
 			return -ENOMEM;
 		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
 			if (!plan_has_pad(env, i, plan))
 				continue;
+			/* bpf_pads_settle() settled every site that the program keeps */
+			if (verifier_bug_if(!plan->used || plan->conflict, env,
+					    "the landing pad of insn %d was not settled", i))
+				return -EFAULT;
 			n = emit_pad(env, s, plan, new, new_aux);
 			for (pad = bpf_pad_can_be_shared(plan) ? 0 : cnt; pad < cnt; pad += len) {
 				for (len = 1; buf[pad + len - 1].code != (BPF_JMP | BPF_EXIT);
@@ -740,7 +753,7 @@ static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)
 		sub = &env->subprog_info[s];
 		for (i = sub->start; added[s] && i < sub[1].start - added[s]; i++) {
 			plan = bpf_pad_plan(&aux[i], BPF_SITE_CALL);
-			if (!plan || !site_is_used(env, i, plan))
+			if (!plan || !bpf_site_is_used(env, i, plan))
 				continue;
 			/* the insn that follows the call may be dead code, what is appended is not */
 			err = bpf_patch_list_append(env, i, &unwind_goto, 1);
@@ -756,25 +769,23 @@ static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)
 
 /*
  * Emit what the main pass decided about the sites: may_goto before the insns that it
- * marked, see check_loop_guard(), unwind_goto after calls, and the landing pads. It verified the
- * edge from the insn to where may_goto goes. What a pad does it did to the states that left the
- * frame at the site, see unwind_frame().
+ * marked, see check_loop_guard(), unwind_goto after calls, and the landing pads. What a pad does it
+ * did to the states that left the frame at the site, see unwind_frame().
  *
- *	may_goto to		or	may_goto pad
- *	insn				insn
- *					...
- *					last insn of the subprog
- *				pad:	the releases
- *					r0 = bpf_cancelled_retval()
- *					exit
+ *	may_goto pad		before an insn of a loop, see check_loop_guard(). A may_goto
+ *	insn			of the program that is a site jumps to its pad too.
+ *	call foo		or an access to arena
+ *	unwind_goto pad		or cancel_goto, or both, see insert_unwind_gotos()
+ *	gotol pad		in place of a call of bpf_throw()
+ *	...
+ *	last insn of the subprog
+ * pad:	the releases		each site has its own pad, see collect_pads()
+ *	r0 = bpf_cancelled_retval()
+ *	cancel_exit		or exit, see unwind_exit_insn()
  *
  * bpf_do_misc_fixups() keeps the address of the count of may_goto in a register that is
  * dead at the may_goto. What is live in front of the insn is live in front of its guard.
- * Nothing else is:
- *  - The guard of a jump goes where the jump goes.
- *  - What is live where the guard at the head of a loop goes is live at the head,
- *    see bpf_head_guard_target().
- *  - A landing pad reads places, which are live before the insn.
+ * Nothing else is: a landing pad reads only locations that are live before the insn.
  */
 int bpf_insert_sites(struct bpf_verifier_env *env)
 {
@@ -819,10 +830,6 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 				err = PTR_ERR(insn);
 				goto out;
 			}
-			if (!aux[i].guard_unwinds) {
-				bpf_patch_list_jump(&env->patch_list, insn - 1, aux[i].guard_to, 0);
-				continue;
-			}
 			/* however far the pad is, see bpf_patch_list_jump() */
 			plan = bpf_pad_plan(&aux[i], BPF_SITE_GUARD);
 			bpf_patch_list_jump(&env->patch_list, insn - 1, sub[1].start,
diff --git a/kernel/bpf/flow.c b/kernel/bpf/flow.c
index 33e50e1ad8cb..0a464969d9de 100644
--- a/kernel/bpf/flow.c
+++ b/kernel/bpf/flow.c
@@ -252,29 +252,15 @@ static bool flow_is_bound(struct bpf_verifier_env *env, int h, int idx)
  * an iterator that is older than the loop, that every trip goes through. A loop without
  * it gets may_goto unless the number of its trips turns out to be known.
  *
- * The place for it is in front of a conditional jump that leaves the loop, with
- * the same target. The registers and the stack are what they are when
- * the program leaves the loop there. One such jump that every trip goes
- * through is enough. Otherwise every back edge needs one.
+ * The may_goto goes before a conditional jump that leaves the loop. One such jump that every trip
+ * goes through is enough. Otherwise every back edge needs one, and if a back edge has no such
+ * jump, the may_goto goes before the head of the loop.
  */
-static void flow_set_guard(struct bpf_verifier_env *env, int h, int n)
-{
-	struct bpf_insn_aux_data *aux = env->insn_aux_data;
-	int t = n + env->prog->insnsi[n].off + 1;
-	int i = bpf_loop_at_index(env, t);
-
-	if (i == h || bpf_is_nested_loop(env, i, h))
-		t = n + 1;
-	aux[n].guard_place = true;
-	aux[n].guard_to = t;
-	aux[h].loop->has_guards = true;
-}
-
 static void flow_place_guards(struct bpf_verifier_env *env, int h)
 {
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	struct bpf_loop *loop = aux[h].loop;
-	int i, n, o, t;
+	int i, n;
 
 	if (loop->backedges_overflow)
 		goto header;
@@ -290,42 +276,26 @@ static void flow_place_guards(struct bpf_verifier_env *env, int h)
 			if (loop->backedges[i].latch != loop->backedges[i].from)
 				goto header;
 		for (i = 0; i < loop->backedges_cnt; i++)
-			flow_set_guard(env, h, loop->backedges[i].from);
+			aux[loop->backedges[i].from].guard_place = true;
 		return;
 	}
 
-	for (n = bpf_loop_spine_end(env, loop); n >= 0; n = n == h ? -1 : env->idoms[n])
-		if (bpf_insn_leaves_loop(env, h, n))
-			return flow_set_guard(env, h, n);
+	for (n = bpf_loop_spine_end(env, loop); n >= 0; n = n == h ? -1 : env->idoms[n]) {
+		if (bpf_insn_leaves_loop(env, h, n)) {
+			aux[n].guard_place = true;
+			return;
+		}
+	}
 
 	for (i = 0; i < loop->backedges_cnt; i++)
 		if (loop->backedges[i].latch < 0)
 			goto header;
 	for (i = 0; i < loop->backedges_cnt; i++)
-		flow_set_guard(env, h, loop->backedges[i].latch);
+		aux[loop->backedges[i].latch].guard_place = true;
 	return;
 
 header:
-	/*
-	 * In front of a jump may_goto goes where the jump goes. From the head to where the loop
-	 * is left is not an edge of the program: it skips what is in the loop. If that is what
-	 * stops a loop around this one, bpf_iter_*_next() or i++, and the exit leads back to
-	 * the head of that loop, the program goes round and round from may_goto to may_goto.
-	 * So leave all loops.
-	 *
-	 * What is derived from the graph in the direction of the edges has to know about this
-	 * one, see bpf_head_guard_target().
-	 */
-	for (o = h; aux[o].loop_header >= 0; o = aux[o].loop_header)
-		;
-	/* a loop that has no exit can only be stopped together with the program */
-	t = aux[o].loop->exit_to;
-	if (t < 0)
-		return;
 	aux[h].guard_place = true;
-	aux[h].guard_at_header = true;
-	aux[h].guard_to = t;
-	loop->has_guards = true;
 }
 
 /* Does every trip of the loop @h go through an insn that stops it? */
@@ -388,20 +358,15 @@ bool bpf_flow_loops_lost_bound(struct bpf_verifier_env *env)
  * got to the end of the loop in a peeled trip. A loop before this one can use up the budget
  * of may_goto. So if a state did not take the edges of may_goto, the pass restarts.
  */
-int bpf_flow_needs_guard(struct bpf_verifier_env *env, struct bpf_loop *loop)
+void bpf_flow_needs_guard(struct bpf_verifier_env *env, struct bpf_loop *loop)
 {
 	if (loop->rt_bounded)
-		return 0;
+		return;
 	loop->no_first_trips_guess = true;
-	if (!loop->has_guards) {
-		verbose(env, "loop at insn %d never exits\n", loop->header);
-		return -EINVAL;
-	}
 	if (!loop->this_pass.needs_guard && (env->log.level & BPF_LOG_LEVEL2))
 		verbose(env, "loop at %d has no trip count\n", loop->header);
 	loop->this_pass.needs_guard = loop->guarded = true;
 	env->guards_late |= loop->this_pass.no_guard_edges;
-	return 0;
 }
 
 /* This pass peels more trips. What the last pass found about @loop can be wrong. */
@@ -415,7 +380,6 @@ static void flow_forget_loop(struct bpf_verifier_env *env, struct bpf_loop *loop
 	for (i = loop->header; n--; i = bpf_flow_insn_after(env, i)) {
 		if (bpf_loop_at_index(env, i) != loop->header)
 			continue;
-		aux[i].guard_no_unwind = aux[i].guard_unset_reg = false;
 		aux[i].not_stopped = -1;
 	}
 	loop->rt_bounded = flow_loop_is_bounded(env, loop->header);
@@ -465,13 +429,25 @@ void bpf_flow_drop_guards(struct bpf_verifier_env *env)
 }
 
 /*
- * Which loops have something that stops them at run time, and where may_goto goes in the others.
- * Returns 1 if a place is at the head of a loop.
+ * Is the may_goto before the insn at @idx only a guess of this pass? A pass takes the edge of
+ * may_goto in every loop that may need one before it knows the trip counts. Until a state of the
+ * pass has gone around the loop without a trip count ('needs_guard'), the program may turn out to
+ * have no may_goto there, see bpf_flow_drop_guards(). A path-sensitive run does not guess: it takes
+ * the edge only in a loop that it found to be infinite, see check_loop_guard().
  */
+bool bpf_flow_guard_is_guess(struct bpf_verifier_env *env, int idx)
+{
+	int h = bpf_loop_at_index(env, idx);
+
+	return !env->path_sensitive && h >= 0 &&
+	       !env->insn_aux_data[h].loop->this_pass.needs_guard;
+}
+
+/* Find the loops that something stops at run time, and the places for may_goto in the others */
 int bpf_flow_place_guards(struct bpf_verifier_env *env)
 {
 	struct bpf_insn_aux_data *aux = env->insn_aux_data;
-	int len = env->prog->len, h, i, ret = 0, err = 0;
+	int len = env->prog->len, h, i, err = 0;
 	struct bpf_loop *loop;
 
 	for (i = 0; i < len; i++) {
@@ -492,11 +468,9 @@ int bpf_flow_place_guards(struct bpf_verifier_env *env)
 		/* also when it's bounded: the main pass may find that it's not */
 		flow_place_guards(env, h);
 		/* pass 0 does not know the trip count before it ends */
-		loop->guarded = loop->has_guards && !bpf_prog_is_offloaded(env->prog->aux);
-		if (aux[h].guard_at_header)
-			ret = 1;
+		loop->guarded = !bpf_prog_is_offloaded(env->prog->aux);
 	}
-	return err ?: ret;
+	return err;
 }
 
 static bool flow_may_load_pkt_end(struct bpf_verifier_env *env, const struct bpf_insn *insn)
@@ -1134,13 +1108,12 @@ static bool flow_same_entry(struct bpf_loop *loop, const struct flow_state *t,
  * A loop that can run longer than that gets may_goto.
  * There is no trip count without CAP_PERFMON (allow_uninit_stack).
  */
-static int flow_check_trip_counts(struct bpf_verifier_env *env, const struct flow_state *t,
-				  const struct flow_state *s)
+static void flow_check_trip_counts(struct bpf_verifier_env *env, const struct flow_state *t,
+				   const struct flow_state *s)
 {
 	const struct loop_stack_entry *e;
 	u32 fr, i;
 	u64 max_trip;
-	int err;
 
 	for (fr = 0; fr <= s->st.curframe && !s->st.speculative; fr++) {
 		e = s->st.frame[fr]->loop_stack;
@@ -1156,12 +1129,9 @@ static int flow_check_trip_counts(struct bpf_verifier_env *env, const struct flo
 						e->loop->header, max_trip + 1);
 				continue;
 			}
-			err = bpf_flow_needs_guard(env, e->loop);
-			if (err)
-				return err;
+			bpf_flow_needs_guard(env, e->loop);
 		}
 	}
-	return 0;
 }
 
 /* @t is from an earlier walk over a leftover. The header state of @s subsumes that of @t. */
@@ -1224,14 +1194,12 @@ static int flow_prune_or_join(struct bpf_verifier_env *env, struct flow_state *s
 		if (subsumed) {
 			if (env->log.level & BPF_LOG_LEVEL2)
 				verbose(env, "from %d to %d: pruned\n", prev, insn_idx);
-			err = flow_check_trip_counts(env, t, s);
+			flow_check_trip_counts(env, t, s);
 			goto free;
 		}
 		/* what grows in a loop is widened, it is not replaced */
 		if (!leftover_loop && bpf_state_subsumes(env, &s->st, &t->st)) {
-			err = flow_check_trip_counts(env, s, t);
-			if (err)
-				goto free;
+			flow_check_trip_counts(env, s, t);
 			/* it goes on with the leftover that @t started */
 			if (s->kind == FLOW_LEFTOVER)
 				bpf_top_loop(s->st.frame[s->st.curframe])->entry_id =
@@ -1310,7 +1278,8 @@ static int flow_prune_peeled(struct bpf_verifier_env *env, struct flow_state *s,
 		if (env->log.level & BPF_LOG_LEVEL2)
 			verbose(env, "from %d to %d: pruned\n", s->prev_insn_idx, s->st.insn_idx);
 		entry->trip = trip;
-		ret = flow_check_trip_counts(env, t, s) ?: 1;
+		flow_check_trip_counts(env, t, s);
+		ret = 1;
 		break;
 	}
 	s->kind = FLOW_AT;
diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index 28044f12e9c7..aac5f2860121 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -422,7 +422,6 @@ static inline bool update_insn(struct bpf_verifier_env *env, struct func_instanc
 	unsigned long *may_read, *must_write, *live_before;
 	struct frame_masks *fm = instance->frames[frame];
 	u32 rel = relative_idx(instance, insn_idx);
-	int t = bpf_head_guard_target(env, insn_idx);
 	struct bpf_iarray *succ;
 	bool changed = false;
 	u32 s, w;
@@ -450,8 +449,6 @@ static inline bool update_insn(struct bpf_verifier_env *env, struct func_instanc
 	for (w = 0; w < fm->words; w++) {
 		unsigned long new_before = (new_after[w] & ~must_write[w]) | may_read[w];
 
-		if (t >= 0)
-			new_before |= rel_mask(fm, relative_idx(instance, t), before)[w];
 		if (new_before != live_before[w]) {
 			live_before[w] = new_before;
 			changed = true;
@@ -2188,12 +2185,6 @@ static noinline_for_stack int compute_subprog_args(struct bpf_verifier_env *env,
 		memcpy(at_out, at_in[i], sizeof(at_out));
 		memcpy(at_stack_out, &at_stack_in[(size_t)i * nslots], nslots * sizeof(*at_stack_out));
 
-		ti = bpf_head_guard_target(env, idx) - start;
-		if (ti >= 0 && arg_track_join_all(env, idx, start + ti, at_in[ti],
-						  &at_stack_in[(size_t)ti * nslots],
-						  at_out, at_stack_out, nslots))
-			__set_bit(ti, changed);
-
 		arg_track_xfer(env, insn, idx, at_out, at_stack_out, nslots,
 			       at_stack_arg_entry, instance, callsites);
 		arg_track_log(env, insn, idx, at_in[i], &at_stack_in[(size_t)i * nslots], at_out,
@@ -2946,7 +2937,6 @@ int bpf_compute_live_registers(struct bpf_verifier_env *env)
 			u32 new_out = 0;
 			u32 new_in = 0;
 			u32 use;
-			int t;
 
 			succ = bpf_insn_successors(env, insn_idx);
 			for (int s = 0; s < succ->cnt; ++s)
@@ -2963,10 +2953,6 @@ int bpf_compute_live_registers(struct bpf_verifier_env *env)
 			if (bpf_is_callx(&insns[insn_idx]))
 				use |= callx_use;
 			new_in = (new_out & ~live->def) | use;
-			/* may_goto that is added at the head of a loop goes there */
-			t = bpf_head_guard_target(env, insn_idx);
-			if (t >= 0)
-				new_in |= state[t].in;
 			if (new_out != live->out || new_in != live->in) {
 				live->in = new_in;
 				live->out = new_out;
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index 4e3a7894af84..464e26a67819 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -26,8 +26,8 @@
  *      its frame holds to the record of the site (struct bpf_pad_plan). unwind_frame() in
  *      verifier.c does to the state what the pad will do, and the state continues in the caller,
  *      whose call is a site in turn.
- *   2. When a pass ends without an error, bpf_pads_settle() decides for each site whether one
- *      landing pad serves all states that reached it. If none does, that is an error of
+ *   2. When a pass ends without an error, bpf_pads_settle() decides for each site that the program
+ *      keeps whether one pad serves all states that reached it. If none does, that is an error of
  *      the pass, like an insn that the pass could not prove: a later pass that keeps more states
  *      apart may not have it, and if it stays, the program is rejected.
  *   3. After the main pass, bpf_insert_sites() in fixups.c emits the pads after the last insn of
@@ -1380,7 +1380,10 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 		[BPF_CONFLICT_NOT_ALWAYS_HELD]	= "a resource is held on some paths only",
 		[BPF_CONFLICT_NO_PLACE]		= "no place has the handle on all paths",
 		[BPF_CONFLICT_ORDER_DIFFERS]	= "the order of the releases differs",
-		[BPF_CONFLICT_CANNOT_UNWIND]	= "the frame cannot unwind",
+		[BPF_CONFLICT_CANNOT_UNWIND]	=
+			"the JIT or the helper that calls the function cannot unwind it",
+		[BPF_CONFLICT_NO_EXIT]		= "the function has no exit",
+		[BPF_CONFLICT_NO_PERFMON]	= "the program is loaded without CAP_PERFMON",
 		[BPF_CONFLICT_CALLER_SAVED]	= "a handle is in R0-R5 only",
 	};
 	int j;
@@ -1401,10 +1404,28 @@ void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pa
 	print_plan(env, insn_idx, plan);
 }
 
+/*
+ * Mark the records of the sites that the program keeps ('used'). The main pass cancels states at
+ * more sites than that: the first pass takes the edge of may_goto in every loop that nothing else
+ * stops, and a loop that turns out to have a trip count gets no may_goto. The states that were
+ * cancelled there went on to the callers and were recorded at the calls. Only the records that are
+ * marked here are settled, and what a state found at any other site does not count.
+ */
+void bpf_pads_mark_used(struct bpf_verifier_env *env)
+{
+	struct bpf_pad_plan *plan;
+	int i;
+
+	for (i = 0; i < env->prog->len; i++)
+		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next)
+			plan->used = bpf_site_is_used(env, i, plan);
+}
+
 /*
  * A pass that counts is over: all states have visited the plans. A state whose visit made a
- * conflict was unproven at the site, see unwind_frame(). A conflict that shows only now is an
- * error of the pass as well, and its site is an unproven insn for the next one, see
+ * conflict ended at the site, see unwind_frame(): as an unproven insn if the program has the site
+ * for sure. A conflict that shows only now, at a site that the program has, is an error of the
+ * pass as well, and its site is an unproven insn for the next one, see
  * bpf_find_unproven_after_pass().
  */
 int bpf_pads_settle(struct bpf_verifier_env *env)
@@ -1424,6 +1445,8 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 		if (env->insn_aux_data[i].pad_plans && bpf_must_abort())
 			return -EINTR;
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
+			if (!plan->used)
+				continue;
 			err = settle_plan(env, plan);
 			if (err < 0)
 				return err;
@@ -1443,12 +1466,12 @@ bool bpf_pads_conflict(const struct bpf_insn_aux_data *aux)
 	const struct bpf_pad_plan *plan;
 
 	for (plan = aux->pad_plans; plan; plan = plan->next)
-		if (plan->conflict)
+		if (plan->used && plan->conflict)
 			return true;
 	return false;
 }
 
-/* The plans of the program */
+/* The plans of the sites that the program has */
 void bpf_pads_log(struct bpf_verifier_env *env)
 {
 	const struct bpf_pad_plan *plan;
@@ -1458,5 +1481,6 @@ void bpf_pads_log(struct bpf_verifier_env *env)
 		return;
 	for (i = 0; i < env->prog->len; i++)
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next)
-			print_plan(env, i, plan);
+			if (plan->used)
+				print_plan(env, i, plan);
 }
diff --git a/kernel/bpf/precision.c b/kernel/bpf/precision.c
index 042ae3ddef92..75e4e25ec7db 100644
--- a/kernel/bpf/precision.c
+++ b/kernel/bpf/precision.c
@@ -932,9 +932,6 @@ int bpf_compute_deps(struct bpf_verifier_env *env, unsigned long *masks,
 					bitmap_or(in, in, mask_at(env, masks, s, t), bits);
 					held |= test_bit(t, prec->held_insns);
 				}
-				t = bpf_head_guard_target(env, idx);
-				if (t >= 0)
-					bitmap_or(in, in, mask_at(env, masks, s, t), bits);
 				changed |= compute_insn_deps(env, masks, ret, s, idx,
 							     test_bit(idx, seed_insns), in, held);
 				if (idx == prec->loop_carried_at) {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 21c90ab2972d..074a5fa4cf13 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6124,7 +6124,7 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 				     (s && env->prog->jit_requested && bpf_jit_supports_unwind() &&
 				      !bpf_prog_is_offloaded(env->prog->aux) && bpf_may_unwind(env) &&
 				      (cg.marks[s] & CALLED));
-		si[s].did_unwind = si[s].can_unwind;
+		si[s].did_unwind = si[s].unwinds_for_sure = si[s].can_unwind;
 	}
 
 	for (s = 0; s < cnt; s++) {
@@ -16880,7 +16880,6 @@ static void sanitize_mark_insn_seen(struct bpf_verifier_env *env)
  * edges have their own barrier, and a speculative state does not take them:
  *
  *	exit of a callback --> call of the helper	barrier at the exit
- *	may_goto --> r0 = 0; exit			see emit_unwind_exit()
  *	return --> dead code				see bpf_opt_hard_wire_dead_code_branches()
  */
 static void need_nospec(struct bpf_verifier_env *env, u32 idx)
@@ -21449,7 +21448,8 @@ static int failing_path_trip(struct bpf_verifier_env *env, struct loop_stack_ent
 			loop->infinite = true;
 			/* the next runs keep it */
 			loop->infinite_is_guess = env->run_has_guess;
-			return bpf_flow_needs_guard(env, loop);
+			bpf_flow_needs_guard(env, loop);
+			return 0;
 		} else if (err && !bpf_values_grew_in_deps(env, old, cur)) {
 			return 1;
 		}
@@ -21690,44 +21690,23 @@ static bool frame_holds_resources(const struct bpf_verifier_state *st)
  * better not to go on. The way to stop is to unwind: 'r0 = 0; unwind_exit'. The landing
  * pads that the callers have in the program are code like any other. They release what
  * the callers hold, or the program is rejected. Where a caller has none the verifier emits it.
- *
- * False when it cannot:
- * - The subprog cannot leave with unwind_exit, see bail_unwinds.
- * - A helper that has no pad for its callback doesn't expect it to unwind.
- * Then the program goes on along a path that it has, like after may_goto of
- * its own. It releases what it holds there.
- *
- * @or_exit: there is no such path. 'r0 = 0; exit' has to do where the subprog
- * cannot unwind, and the caller goes on with 0 in place of the result.
+ * There is no other way out. Returns why the frame cannot unwind, 0 if it can.
  */
-static bool frame_can_unwind(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
-			     bool or_exit)
+static enum bpf_pad_conflict frame_cannot_unwind(struct bpf_verifier_env *env,
+						 const struct bpf_verifier_state *st)
 {
 	const struct bpf_func_state *frame = st->frame[st->curframe];
 	const struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
 
 	/* unwind_frame() needs an insn at which the state leaves the function. */
 	if (sub->exit_idx == U32_MAX)
-		return false;
+		return BPF_CONFLICT_NO_EXIT;
 	/* A landing pad has no nospec barrier, so only a loader with CAP_PERFMON gets one. */
 	if (!bpf_may_unwind(env))
-		return false;
-	if (frame->in_callback_fn && !sub->bail_unwinds)
-		return false;
-	return frame_is_top(st) || sub->bail_unwinds || or_exit;
-}
-
-/* May_goto at the head of a loop skips the body. Does it go to code that reads what is not set? */
-static bool guard_reads_unset_reg(struct bpf_verifier_env *env,
-				  const struct bpf_insn_aux_data *aux)
-{
-	u16 live = env->insn_aux_data[aux->guard_to].live_regs_before;
-	int r;
-
-	for (r = BPF_REG_0; r < BPF_REG_FP; r++)
-		if ((live & BIT(r)) && cur_regs(env)[r].type == NOT_INIT)
-			return true;
-	return false;
+		return BPF_CONFLICT_NO_PERFMON;
+	if (!frame_is_top(st) && !sub->bail_unwinds)
+		return BPF_CONFLICT_CANNOT_UNWIND;
+	return BPF_NO_CONFLICT;
 }
 
 /* This insn is a site of @kind. Push a copy of the current state that leaves its frame here. */
@@ -21746,8 +21725,8 @@ static int push_unwind_edge(struct bpf_verifier_env *env, enum bpf_site_kind kin
 
 /*
  * A loop has no trip count, and nothing stops it at run time. It gets may_goto
- * before this insn. When may_goto is out of budget, the program goes to its
- * target with the registers and the stack that it has here.
+ * before this insn. When the time of may_goto is up, the frame is cancelled here,
+ * with the registers and the stack as they are, see unwind_frame().
  * Every state that goes through the loop does that, see bpf_flow_needs_guard().
  */
 static int check_loop_guard(struct bpf_verifier_env *env)
@@ -21777,55 +21756,16 @@ static int check_loop_guard(struct bpf_verifier_env *env)
 		return -EINVAL;
 	}
 
-	/*
-	 * A guard has one way out, and only that one is verified.
-	 *
-	 * Leave the subprog, if that is possible every time the program gets here:
-	 *	do { p = lookup(); } while (!p); *p
-	 * The code after the loop relies on the result of the jump that leaves it.
-	 *
-	 * Otherwise leave the loop:
-	 *	lock(); do { ... } while (...); unlock();
-	 * The code after the loop releases what is held.
-	 *
-	 * The program has no edge from the header of a loop to the exit of the loop:
-	 *	for (;;) { c = *s++; if (!c) return 0; if (c == '*') return 1; }
-	 * The loop is left to 'exit', and only its body sets r0. Then leave the subprog. Use
-	 * a plain exit if it cannot unwind, like check_recursion_guard().
-	 *
-	 * All states that get here take the same way, or the pass starts again.
-	 * A speculative state does not select the way.
-	 */
-	if (env->cur_state->speculative)
-		goto out;
-	if (aux->guard_at_header && !aux->guard_unset_reg && guard_reads_unset_reg(env, aux)) {
-		aux->guard_unset_reg = true;
-		env->guards_late |= aux->guard_no_unwind && aux->loop_guard;
-		aux->guard_no_unwind = false;
-	}
-	if (!aux->guard_no_unwind &&
-	    !frame_can_unwind(env, env->cur_state, aux->guard_unset_reg)) {
-		env->guards_late |= aux->loop_guard;
-		aux->guard_no_unwind = true;
-	}
-	/* another state selected the target, possibly a state that only a join makes */
-	env->run_has_guess |= aux->guard_no_unwind &&
-			      frame_can_unwind(env, env->cur_state, aux->guard_unset_reg);
-out:
 	aux->loop_guard = true;
-	aux->guard_unwinds = !aux->guard_no_unwind;
-	if (aux->guard_no_unwind)
-		err = PTR_ERR_OR_ZERO(push_stack(env, aux->guard_to, env->insn_idx, false));
-	else
-		err = push_unwind_edge(env, BPF_SITE_GUARD);
+	err = push_unwind_edge(env, BPF_SITE_GUARD);
 	/* more peeled trips can show that the edge is dead */
 	if (!err && env->head)
 		env->head->st.suspect_loops |= loop->suspect_bit;
 	/*
-	 * The state on that edge leaves the subprog. So far it left the loop, and the code that
-	 * follows the loop had the suspect of its errors from there.
+	 * The state on that edge leaves the function and never gets to the code after the loop.
+	 * So the state that stays carries the loop as a suspect for errors in that code.
 	 */
-	if (!err && env->head && !aux->guard_no_unwind && !frame_is_top(env->cur_state))
+	if (!err && env->head && !frame_is_top(env->cur_state))
 		env->cur_state->suspect_loops |= loop->suspect_bit;
 	return err;
 }
@@ -21893,18 +21833,46 @@ static int release_frame_resources(struct bpf_verifier_env *env)
 	return 0;
 }
 
+/*
+ * Does the program have the site of @plan at @insn_idx for sure? Pass 0 takes the edge of may_goto
+ * in every loop that nothing stops, a later pass in every loop that had no trip count before, and
+ * a loop that turns out to have a trip count gets no may_goto, see bpf_flow_drop_guards() and
+ * bpf_flow_guard_is_guess(). A call is a site only if a callee is left at one.
+ * bpf_pads_settle() knows them all. Until then a conflict at a site that may go is no error.
+ */
+static bool site_is_certain(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
+			    int insn_idx)
+{
+	int s;
+
+	switch (plan->kind) {
+	case BPF_SITE_GUARD:
+		return !bpf_flow_guard_is_guess(env, insn_idx);
+	case BPF_SITE_CALL:
+		bpf_pad_for_each_callee(plan, s)
+			if (env->subprog_info[s].unwinds_for_sure)
+				return true;
+		return false;
+	default:
+		return true;
+	}
+}
+
 /*
  * The current frame of @st is left at @insn_idx, a site of @kind. The program has no code for
  * that: the verifier emits a landing pad after the main pass, see kernel/bpf/pads.c. No insn
  * stands for it in the main pass. @st visits the plan of the site, which notes what the pad has to
  * do. Then what the pad does to a state is done to @st: the releases, see
- * release_frame_resources(), the value in place of the result, then unwind_exit if the subprog can
- * do that, exit otherwise. What is left of @st goes where the frame returns to, through the
+ * release_frame_resources(), the value in place of the result, then unwind_exit, or exit in a frame
+ * that the kernel called. What is left of @st goes where the frame returns to, through the
  * worklist like every other state. @st is taken.
  *
  * With a conflict there is no pad: the site is an unproven insn in @st, which ends here. The pass
  * goes on, and a pass that keeps more apart may have no such state.
- * A frame that cannot unwind and waits in a call that comes back with unwind_exit is a conflict.
+ * A frame that cannot unwind is a conflict.
+ * Nor is it one at a site that the program may not have in the end, see site_is_certain(): @st is
+ * dropped, the plan keeps the conflict, and bpf_pads_settle() makes it an error of the pass if the
+ * site is still there.
  */
 static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int insn_idx,
 			enum bpf_site_kind kind)
@@ -21914,29 +21882,28 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	struct bpf_verifier_state *cur = env->cur_state;
 	int cur_idx = env->insn_idx, err;
 	struct bpf_pad_plan *plan;
-	bool print_state;
+	bool print_state, certain;
 	u32 cnt;
 
 	env->cur_state = st;
 	env->insn_idx = insn_idx;
 	/* its suspects are those of a conflict that only bpf_pads_settle() finds */
 	env->insn_aux_data[insn_idx].suspect_loops |= st->suspect_loops;
-	/* there is no other way out of a call */
-	if (kind == BPF_SITE_CALL && !frame_can_unwind(env, st, false)) {
-		plan = bpf_pad_plan_get(env, insn_idx, kind) ?: ERR_PTR(-ENOMEM);
-		if (!IS_ERR(plan))
-			plan->conflict = BPF_CONFLICT_CANNOT_UNWIND;
-	} else {
-		plan = bpf_pad_visit(env, st, insn_idx, kind);
-	}
+	plan = bpf_pad_visit(env, st, insn_idx, kind);
 	err = PTR_ERR_OR_ZERO(plan);
 	if (err)
 		goto out;
-	if (plan->conflict) {
+	/* there is no other way out */
+	if (!plan->conflict)
+		plan->conflict = frame_cannot_unwind(env, st);
+	certain = site_is_certain(env, plan, insn_idx);
+	if (plan->conflict && certain) {
 		bpf_pad_log(env, insn_idx, plan);
 		err = -EINVAL;
 		goto unproven;
 	}
+	if (plan->conflict)
+		goto out;
 
 	err = release_frame_resources(env);
 	if (err)
@@ -21959,6 +21926,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		env->pads_late = true;
 	}
 	sub->did_unwind |= st->unwound;
+	sub->unwinds_for_sure |= st->unwound && certain;
 	if (env->log.level & BPF_LOG_LEVEL2)
 		verbose(env, "from %d to %s of func#%d\n", insn_idx,
 			st->unwound ? "unwind_exit" : "exit", frame->subprogno);
@@ -22028,8 +21996,7 @@ static int flow_drain(struct bpf_verifier_env *env)
 /*
  * A subprog on a cycle of the call graph checks the stack at run time, see
  * bpf_insert_recursion_checks(). When there is no room, or the time slice is over, it leaves
- * at once with 0 in place of the result: it unwinds if it can, see bail_unwinds, otherwise
- * it returns and callers have to be fine with that.
+ * at once: the frame is cancelled here, see unwind_frame().
  */
 static int check_recursion_guard(struct bpf_verifier_env *env)
 {
@@ -24120,6 +24087,22 @@ static void settle_late_unwinds(struct bpf_verifier_env *env, const struct bpf_s
 	env->pads_late = late;
 }
 
+/*
+ * The pass has no error so far. Mark the sites that the program keeps, as bpf_insert_sites() will
+ * see them: a loop that turned out to have a trip count has no may_goto, and a call is no site if
+ * its callees leave at no site. can_unwind and can_cancel are restored afterwards.
+ */
+static void mark_used_sites(struct bpf_verifier_env *env, const struct bpf_snapshot *initial)
+{
+	int s;
+
+	bpf_flow_drop_guards(env);
+	bpf_mark_subprogs_that_unwind(env);
+	bpf_pads_mark_used(env);
+	for (s = 0; s < env->subprog_cnt; s++)
+		env->subprog_info[s].can_unwind = initial->subprogs[s].can_unwind;
+}
+
 /* Returns the first error */
 static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
 {
@@ -24156,6 +24139,7 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
 	if (ret || pass_needs_restart(env))
 		return ret;
 	/* a state that never gets to a site makes no conflict there */
+	mark_used_sites(env, initial);
 	ret = check_after_pass(env) ?: bpf_pads_settle(env);
 	if (ret)
 		bpf_find_unproven_after_pass(env);
@@ -26499,14 +26483,7 @@ int bpf_check(struct bpf_prog **prog, union bpf_attr *attr, bpfptr_t uattr,
 	if (ret < 0)
 		goto skip_full_check;
 
-	/*
-	 * It took the constants to remove dead branches and find the loops. Now it's known
-	 * which edges the verifier may add, see bpf_head_guard_target(). What follows
-	 * believes the constants.
-	 */
 	ret = bpf_flow_place_guards(env);
-	if (ret > 0)
-		ret = bpf_compute_const_regs(env);
 	if (ret < 0)
 		goto skip_full_check;
 
diff --git a/tools/testing/selftests/bpf/progs/compute_live_registers.c b/tools/testing/selftests/bpf/progs/compute_live_registers.c
index f1a0c2187c6c..9a6580bca311 100644
--- a/tools/testing/selftests/bpf/progs/compute_live_registers.c
+++ b/tools/testing/selftests/bpf/progs/compute_live_registers.c
@@ -316,15 +316,11 @@ __naked void gotol(void)
 }
 #endif
 
-/*
- * If the verifier had to add may_goto to this loop it would be at the head, insn 0, and go to
- * insn 3. What is live at 3 is live at 0.
- */
 SEC("socket")
 __log_level(2)
-__msg("0: .1........ (b7) r1 = 1")
+__msg("0: .......... (b7) r1 = 1")
 __msg("1: .1........ (e5) may_goto pc+1")
-__msg("2: .1........ (05) goto pc-3")
+__msg("2: .......... (05) goto pc-3")
 __msg("3: .1........ (bf) r0 = r1")
 __msg("4: 0......... (95) exit")
 __naked void may_goto(void)
diff --git a/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c b/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
index 10a50b5058dd..7122815667e9 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
@@ -184,6 +184,8 @@ char __arena arr1[100000];
 char arr2[1000];
 
 SEC("syscall")
+__arch_x86_64
+__arch_arm64
 __success __retval(0)
 #if !defined(__clang__) && defined(BPF_ARENA_FORCE_ASM)
 __skip("GCC calls htab_init(): a global function gets an arena pointer as a scalar")
diff --git a/tools/testing/selftests/bpf/progs/plain_c_arena_strsearch.c b/tools/testing/selftests/bpf/progs/plain_c_arena_strsearch.c
index f05cf023c4d2..ebec872aa9a1 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_arena_strsearch.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_arena_strsearch.c
@@ -231,6 +231,8 @@ static const char __arena glob_tests[] =
 	"0" "*ab*cd*\0" "abcabcabcabcefg\0";
 
 SEC("syscall")
+__arch_x86_64
+__arch_arm64
 __success __retval(0) __skip_without_arena
 int arena_strsearch(void *ctx)
 {
diff --git a/tools/testing/selftests/bpf/progs/plain_c_verifier_arena_large.c b/tools/testing/selftests/bpf/progs/plain_c_verifier_arena_large.c
index 4c5339edb06f..411e9afaa3f3 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_verifier_arena_large.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_verifier_arena_large.c
@@ -54,6 +54,8 @@ __noinline int alloc_pages(int page_cnt, int pages_atonce, bool first_pass,
 }
 
 SEC("syscall")
+__arch_x86_64
+__arch_arm64
 __success __retval(0) __skip_without_arena
 int big_alloc2(void *ctx)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index b012235a76a4..302dccd68de9 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -129,10 +129,15 @@ __naked void exit_of_callback(void)
 	"exit;");
 }
 
+/*
+ * The loop gets may_goto, which goes to a landing pad. A pad has no barrier, so a prog that is
+ * loaded without CAP_PERFMON gets none: nothing ends its loop.
+ */
 SEC("tc")
-__description("barrier: on the way out of a loop that is out of budget")
-__success SPECULATES __success_unpriv
-__naked void unwind_exit(void)
+__description("a loop that needs may_goto of the verifier needs CAP_PERFMON")
+__success SPECULATES __failure_unpriv
+__msg_unpriv("landing pad of may_goto at 4: conflict: the program is loaded without CAP_PERFMON")
+__naked void guard_needs_perfmon(void)
 {
 	ASM(START
 "1:	r1 = *(u64 *)(r6 + 8);"
@@ -141,61 +146,6 @@ __naked void unwind_exit(void)
 	"exit;");
 }
 
-SEC("tc")
-__description("barrier: before may_goto")
-__success SPECULATES __success_unpriv
-#ifdef SPEC_V1
-__xlated_unpriv("r1 = *(u64 *)(r6 +8)")
-__xlated_unpriv("nospec")
-__xlated_unpriv("...")
-__xlated_unpriv("if r1 > 0x7 goto")
-#endif
-__naked void in_front_of_guard(void)
-{
-	ASM(START
-"1:	r1 = r6;"
-	NEVER("2f")
-	"r1 = *(u64 *)(r6 + 8);"
-"2:	if r1 > 7 goto 1b;"
-	"r0 = 0;"
-	"exit;");
-}
-
-static __naked __noinline __used int recurse(void)
-{
-	ASM(START
-	"r8 = r1;"
-	"if r8 == 0 goto 2f;"
-	"r9 = r7;"
-	"r9 &= 1;"
-	"if r9 == 0 goto 1f;"
-	"call bpf_rcu_read_lock;"
-"1:	r1 = r8;"
-	"r1 += -1;"
-	"call recurse;"
-	"if r9 == 0 goto 2f;"
-	"call bpf_rcu_read_unlock;"
-"2:	r0 = 0;"
-	"exit;");
-}
-
-SEC("tc")
-__description("barrier: a speculative state holds more in a recursion")
-__failure __msg("loop at insn 12 acquires more than it releases")
-SPECULATES
-__failure_unpriv __msg_unpriv("recursive recurse() is allowed only to CAP_PERFMON")
-__naked void recursion(void)
-{
-	ASM(START
-	"call bpf_rcu_read_lock;"
-	NEVER("1f")
-	"call bpf_rcu_read_unlock;"
-"1:	r1 = 1;"
-	"call recurse;"
-	"r0 = 0;"
-	"exit;");
-}
-
 /* It releases what its caller holds */
 static __naked __noinline __used int recurse_in_frames(void)
 {
@@ -218,13 +168,14 @@ static __naked __noinline __used int recurse_in_frames(void)
  * fails the prog is in the section that it entered. When a deeper one does the pad of the function
  * has left the only section there is. A pad is a fixed number of calls, and no store of the prog
  * can count what its callee leaves: a hidden slot follows the insns of its own frame.
- * Without CAP_PERFMON a recursion is refused.
+ * Without CAP_PERFMON there is no pad, and no way out of a recursion that is too deep.
  */
 SEC("tc")
-__description("barrier: at the call of a recursion in the frames of the callers")
+__description("a recursion needs CAP_PERFMON")
 __failure __msg("landing pad of call at 2: conflict: the number of sections differs")
 SPECULATES
-__failure_unpriv __msg_unpriv("recursive recurse_in_frames() is allowed only to CAP_PERFMON")
+__failure_unpriv
+__msg_unpriv("landing pad of recursion check at 6: conflict: the program is loaded without CAP_PERFMON")
 __naked void recursion_in_frames(void)
 {
 	ASM("call bpf_rcu_read_lock;"
diff --git a/tools/testing/selftests/bpf/progs/verifier_budget.c b/tools/testing/selftests/bpf/progs/verifier_budget.c
index a6e1cd22f35b..7f6bb13b5d16 100644
--- a/tools/testing/selftests/bpf/progs/verifier_budget.c
+++ b/tools/testing/selftests/bpf/progs/verifier_budget.c
@@ -7,10 +7,10 @@
 /*
  * The verifier adds may_goto to a loop that it cannot count and a check of
  * the stack to a recursive subprog. What the program does when it is out of budget:
- * - it unwinds, frame by frame, up to the main prog or an async callback, which end. The landing
- *   pads that the callers have in the program are verified. Where a caller has none the verifier
- *   adds unwind_goto after the call. What a frame holds takes a landing pad, which it emits.
- * - a frame for which there is no landing pad yet leaves the loop
+ * it unwinds, frame by frame, up to the main prog or an async callback, which end. The landing
+ * pads that the callers have in the program are verified. Where a caller has none the verifier
+ * adds unwind_goto after the call. What a frame holds takes a landing pad, which it emits.
+ * If no landing pad will do the program is rejected.
  *
  * It takes unwinding, per-cpu insns and timed may_goto in JIT. Some of the progs never end
  * on their own.
@@ -924,9 +924,7 @@ __naked void insn_of_dropped_round(void)
 
 /*
  * The loop at 3: spins. It has no jump that every trip goes through, so may_goto is at its head.
- * The first way out of it, from 2: to 1:, is the back edge of the loop at 1:, which
- * has no may_goto of its own: bpf_iter_num_next() stops it. From the head of 3: to 1: there is
- * no bpf_iter_num_next().
+ * The loop at 1: around it has no may_goto of its own: bpf_iter_num_next() stops it.
  */
 SEC("socket")
 __description("budget: may_goto at the head of a loop leaves the loops around it too")
diff --git a/tools/testing/selftests/bpf/progs/verifier_loop_walk.c b/tools/testing/selftests/bpf/progs/verifier_loop_walk.c
index cd834d776d8a..0327597a902d 100644
--- a/tools/testing/selftests/bpf/progs/verifier_loop_walk.c
+++ b/tools/testing/selftests/bpf/progs/verifier_loop_walk.c
@@ -287,6 +287,8 @@ static __naked __noinline __used int long_loop(void)
  */
 SEC("socket")
 __description("walk: no other try for a loop that is too long")
+__arch_x86_64
+__arch_arm64
 __success __log_level(4) __msg("processed {{[0-9][0-9]}} insns")
 __naked void walk_fails_once(void)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/testing/selftests/bpf/progs/verifier_passes.c
index 523931868e65..708e35fcceb4 100644
--- a/tools/testing/selftests/bpf/progs/verifier_passes.c
+++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
@@ -1544,7 +1544,7 @@ __naked void ctx_moves(void)
 
 /*
  * The verifier can't tell that the loop ends. It adds may_goto, which unwinds the function: no
- * path continues with r7 = 0. Where a subprog cannot unwind may_goto leaves the loop.
+ * path continues with r7 = 0.
  */
 SEC("tc")
 __description("failing_path: no path continues where may_goto ends an infinite loop")
-- 
2.53.1-Meta

