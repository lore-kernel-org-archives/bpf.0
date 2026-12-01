Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100183;
	b=GH/uiWu81MA0yhjsL2JBxxuw0MqtrnLOgnmQmSQqEBrsaFdsIrN8OlXhbW3vWKHe3cOe
	 ck1BB1prOOij63ZROMZee7p0AjGSLVjwbdyGXxUuc8lIxSDyoxQoNINK+0ouqgx+YFyEl
	 l28UQsGC88K17zD5hEx8/XvHqTioLlvO/Ol6sFb+tC5LwtG+EKBShzDPmr5JgZIo+7/Yo
	 PB2jREBmRSI/AysJGyoF8mHZTU/2LtTc1rZ/6TSt55uG3NXay1NBiPlRplqvk6vUhtgzd
	 4kNoMYoOAtte1ONUmlhA9Euzpgn5sTZsQbaVzcmvE5iQ+p7uMgvGLsNwuB0H5vLA+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=sMSiMKwgAsAEfrHUUBzfs0cywamKCQQ4Qy9cqrqRPzY=;
	b=5RmwEyeUAu4FC1KAMQkE+fvy6DDA/aknd5y/AlvLFs4PVTONqrbjpZKKgCACF+QSzoY2
	 7fBCz2LgvrQvexp4hWvhY4aFgjpcSAdfSQn2vBaHreSvDIfMWWTXJv+S/O9DlGi7esOhI
	 3CUvEmt/fWlhmWP/8Jsw0TlnSym1jYDLLY4JgV6cMVaqy6ByNO948Dz35CbhKcGzt6i+b
	 hal1ma9grb5JmlB4F/0I6XG4V3uOX1TzcDH5ST/SNooYxrwkQHVOaxhILjHtN/uTqrcJp
	 MKdotFHt99RaqtfwCkdQrcKOhkz8UzdlOxIRDJCzGHi8sizvyH166NFT734QT1X5RBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2XNprgD;
	arc=none smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0AE606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2XNprgD
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2566b798so1031189eaf.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100181; x=1796704981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMSiMKwgAsAEfrHUUBzfs0cywamKCQQ4Qy9cqrqRPzY=;
        b=t2XNprgDegdSIlsWU3D9jAptjc9Pp2i0VpRTGzO7L5gG26s3tl0RfDVbmJfr9Itn4F
         /qBA3QWW3Is0iKxjMca1ykbW/YLX2JSO9NZymVLPoFISmSwmqIt0mDl5dwUYYhmTUH5E
         l6BxK0s9b4D8Xjtg97ojgEc+1N5EPgTM950UH7reEIJQpABCTD4HiPuXbkKv9NplTDJg
         kEeSRB3vzJZnrj+y+QKW79e2zx9ov4fB/hiFFNfqObNcnTT3kjBlMacjJeBzVOyR5hqe
         JaDvvmaTWM9Iw3XSVTCacqYMiVTDpH1iAmWffMctvxe+20LHG2OWcsnMB3ywY2aPgdk3
         lIcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100181; x=1796704981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sMSiMKwgAsAEfrHUUBzfs0cywamKCQQ4Qy9cqrqRPzY=;
        b=Mj2wo2v2gT662h8gyy2gjalZb61BBX9Cpr0NY3XKB044mwNBzMZUq/zvqPxdHktMDZ
         esjjSdD3Dd9JMkRKK5wtHwG1nUDSjHnZG84kYf+DcP/MzEtTWgHZHuXCIz91SBBMYKPJ
         wlR7XkgtFQmsedei+lz5cP6aIDbIIvVQL9LqXYHk4o5z5JMWLoCOSVdGZEbl2m3mKZ3h
         nBbcDtPei8+sPWOEO6n9Xz/Y32BykDJ35mFiSP3t91sTL/AbqK0Uj0rudFoLpTuEqJeh
         8SE1CI2WDoIJnS9pYLhxDn8cpStNVhfQcuOTpSrxWyh3YRABYgLYQgeiILpNdLFpUloT
         MWXg==
X-Gm-Message-State: APuU4Z/NDXp/Fqnt7hsbJ0kqBB5ZScHx1AOGIuq6ckD8dNSlDLxW8izM
	PAgx9XnzHJ0nuYqn2kfMJEWvXSl+Om35uN2qdOHIfmqp1OiWl7KpuaIJFohFCAjcECU=
X-Gm-Gg: AZFdTZeupX3nKcqs8Lr7bG4pWuvoX91zSF7Lbfq8zk3KyVfVhRmBxc3YgRJlK6HS/SG
	9RZ5LPZFSMsJ1lvGFBDFcwoL2CG5MZ3NCX55GDZXtjOLJ0J9xX66z2GmWDykndZEeF9v1tNNy3+
	Q+qEeSwNKG0jqOEyoTgMigWZQ6rG8X18ceqLzdCmRAEaoXW5Wpl0Y9vz7cm3BzNYuUcQt7zzVd9
	/j3DEUgtftpEkwUgGqDv1MbH6vRNHb9N+dqnE7stA0y0K9WOVVBSvlH8m5jzvKXV7lR2TU/cxc3
	z+6eY+Fxp+JhdDKK38B6enACAty2CjDuzO2EI9mlhw40e5VZ0huMKCGtUum75v5q7DXt+KTs/sN
	bFySw9vxXjrOLI3t+UrKddHZvPJWCs/sUqiiyjRsFWCEZnjDtp5sod7rVbNstdtFbZenIWPRMIQ
	wJZ5sOtOje10TzU/tFd3OVwYuZPiUlGHLNBGcpVu94euTn7x7NuccFWOuCfzvbkdMEPaZy98tYr
	XxUQU0er/NpuLcZgav9hzrtdYbTzfm3Hq8naP9PIqUQqPNz2HEDy9qLJWNn53cS2NvlH+LEmf3V
	tgoAZSkNAOxx7KjjnkhXNB63cfL7AWMiT7z/qjTZhNV8Pp8BOd0nuwmlNMZWkNajPewLMzFwX6q
	rumbBMK7+fzsHWZyZuRAKXFJ0Lwq2y3jj8xGc
X-Received: by 2002:a05:6820:83dc:10b0:70d:77b7:686b with SMTP id 006d021491bc7-71b394966c8mr19483203eaf.40.1796100178679;
        Mon, 30 Nov 2026 20:42:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:53::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b8590ba0fsm11745434eaf.2.2026.11.30.20.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:42:56 -0800 (PST)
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
Subject: [PATCH bpf-next v1 57/73] bpf: Use cancel_exit to leave a frame that the kernel cancels
Date: Tue,  1 Dec 2026 05:39:24 +0100
Message-ID: <c5e56b187b3084f1dfbe6e87cb20bc59a8102015.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=123190; h=from:subject:message-id; bh=nWeIa24p2UmgDxflhsW2LxmgkFnJGVUsOxBkuf8NwoI=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb5Gz+XOJjZGnrna17Gsxfqp49aZq5+2yTdMmT6s1ljm7 bK9oRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACbyUJDhD+96XafpQufXrZ3TulT4tT NTvs2MXU+ufA9fujZVLYVpdiYjw5m++yXTnq9+s6SvuPaswrzLj2ME5p39/3x3jT+HvjjLSy4A
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently the generated pads leave a function with unwind_exit. So where
a caller has an unwind_goto of its own after the call, a cancellation
enters the program's landing pad, and the program can continue running.

Emit cancel_exit and cancel_goto instead:

 - A generated pad at a site leaves with cancel_exit, and so does the
   stack check of a recursive function. A function that only the kernel
   calls still leaves with exit.
 - The verifier adds a cancel_goto after each call whose callee can be
   cancelled. It jumps to the generated pad of that call. Where the
   program has an unwind_goto after the call, the cancel_goto follows
   it.

  try {                       call wait
          v = wait();         unwind_goto catch  <- wait() threw on its own
  } catch (...) {             cancel_goto pad    <- wait() was cancelled
          v = 0;              ...
  }                    catch: ...
                              exit
                         pad: r0 = 0
                              exit

cancel_exit returns to a cancel_goto only, and unwind_exit to an
unwind_goto only. So a cancellation enters no landing pad of the program,
and none can end it. The program returns the value that the kernel
chooses for its type.

What changes for programs that load today:

 - A landing pad of the program that ran when a callee was cancelled no
   longer runs then, not even one that only cleans up and continues
   unwinding, such as a C++ destructor. The generated pad releases what
   the verifier knows the frame to hold. Later patches let a
   cancellation run such cleanup pads again.
 - A call above a site is now a site itself, also where the program has
   an unwind_goto after it. A program is rejected if a frame holds
   something there that no generated pad can release.

In the main pass, a state whose callee did not return carries a mark.
The new value BPF_CANCELLED says that the callee was cancelled. Such a
state never takes the program's unwind_goto. Its frame is cancelled in
turn at the call, a site of the new kind BPF_SITE_CANCEL_CALL. The verifier
does not merge two states that differ in the mark, and the bits that
record whether a function can unwind (did_unwind, can_unwind,
must_unwind, unwinds_for_sure) each get a twin for cancellation.

The pads that the verifier generates for the program's own unwinding stay
(BPF_SITE_CALL). Where a callee leaves with unwind_exit and the caller
has no unwind_goto after the call, the verifier adds one, with a pad that
leaves with unwind_exit in turn. Such a pad no longer serves a
cancellation, so it is always on the way to a landing pad of the program.
Until now it passed R0 on only in a program with bpf_throw(). Now the
rule is the same in every program, and verifier.rst has it as a table:

 - In a static function the pad passes on R0, a pointer as well as a
   number, and R2 if the function returns two registers.
 - In a global function the pad passes nothing on, because the callers
   are verified separately and only see a scalar return value. R0 is
   the value that the kernel chooses for the program type.

These cases need care:

 - R2 is 0 at every cancel_exit, so that the code after a cancel_goto
   reads nothing of the cancelled frame.
 - The program's unwind_goto takes its 32 bit form where a cancel_goto
   follows it, so that the patch list never puts a jump between the
   two. If no state reached the program's unwind_goto, it is dead code,
   and the cancel_goto goes right after the call.
 - Neither insn may be the target of a jump, because a JIT may put a
   landing where the insn is. bpf_check_unwind_gotos() reports as a
   verifier bug an unwind_goto or cancel_goto that jumps to one of the
   two, and any jump to a cancel_goto after an unwind_goto.
 - The inlined bpf_loop() passes on a cancelled callback like one that
   left with unwind_exit, with four more insns.

The tests that expected the program's landing pad to catch a cancellation
now expect the value that the kernel chooses. pad_forgets of
verifier_budget loads, because the landing pad of the program that made
it fail is no longer entered.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/verifier.rst                |  92 ++++-
 include/linux/bpf_verifier.h                  | 149 ++++++-
 kernel/bpf/const_fold.c                       |  11 +-
 kernel/bpf/core.c                             |  20 +-
 kernel/bpf/fixups.c                           | 374 +++++++++++++-----
 kernel/bpf/pads.c                             | 235 +++++++----
 kernel/bpf/verifier.c                         | 372 +++++++++++------
 .../bpf/progs/pro_epilogue_arena_stack.c      |   2 +-
 .../bpf/progs/verifier_arena_stack.c          |  27 +-
 .../selftests/bpf/progs/verifier_budget.c     |  75 ++--
 .../selftests/bpf/progs/verifier_patch_list.c |   5 +-
 11 files changed, 956 insertions(+), 406 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index ed72a57ed27b..8555d023dbaf 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -749,7 +749,7 @@ if                                     the loop ends because
 =====================================  =========================================
 k of s is at most 2^32                 k grows in each trip and has a bound;
                                        the largest k + 1 is the *trip count*
-each trip runs ``may_goto``            it leaves the loop after some time or
+each trip runs ``may_goto``            it stops the loop after some time or
                                        some number of trips
 each trip takes from an iterator       an iterator has an end
 none of these holds                    the verifier adds ``may_goto``
@@ -915,10 +915,10 @@ Cancellation
 ============
 
 The kernel *cancels* a program when it has to end the program before the
-program returns by itself: a ``may_goto`` of the verifier is taken, the stack
-check of a recursive function fails, an access to arena faults, or the program
-calls ``bpf_throw()``. Each frame of the program then releases what it holds,
-and the program returns a value that the kernel chooses.
+program returns by itself: a ``may_goto`` is taken, the stack check of a
+recursive function fails, an access to arena faults, or the program calls
+``bpf_throw()``. Each frame of the program then releases what it holds, and the
+program returns a value that the kernel chooses.
 
 An insn at which the kernel can cancel the program is a *site*: one of these
 four insns, or a call whose callee can be cancelled. For each site the verifier
@@ -937,7 +937,9 @@ what the frame holds at the site and leaves the frame::
                                              exit
 
 When the time is up, ``may_goto`` jumps to the pad, and the program ends without
-getting to ``*p``.
+getting to ``*p``. A ``may_goto`` of the program is a site too, where a JIT
+gives it a time limit: when the time is up, the code at its target does not
+run. Where it counts trips, it stays a plain jump.
 
 The pad of a function that the kernel called ends in ``exit``. The main
 function returns the value that the kernel chooses for the program type, see
@@ -947,21 +949,22 @@ errno. It is 0 in the listings here. After ``bpf_throw()`` it is the argument
 of ``bpf_throw()``. If the program has an exception callback, the pad of the
 main function calls it with the value and returns what the callback returns.
 
-The pad of a function that the program called ends in ``unwind_exit``. That
-insn returns to the ``unwind_goto`` after the call, which jumps to the landing
+The pad of a function that the program called ends in ``cancel_exit``. That
+insn returns to the ``cancel_goto`` after the call, which jumps to the landing
 pad of the call in the caller. So the frames are cancelled one by one. When a
-callback is cancelled, its helper returns to the ``unwind_goto`` after its own
-call. The verifier adds the ``unwind_goto`` where the program has none.
+callback is cancelled, its helper returns to the ``cancel_goto`` after its own
+call. Only the verifier emits these two insns. ``cancel_goto`` is an entry of
+the exception table and no code, so a call that returns pays nothing for it.
 
 A function *cannot be cancelled* if it has neither ``exit`` nor a call of
 ``bpf_throw()``, or if the program is loaded without ``CAP_PERFMON``. A
-function that the program calls cannot be cancelled either if the JIT lacks
-``unwind_exit``, which only the JITs of x86-64 and arm64 have, or if its caller
-is a helper that cannot pass a cancellation on. In such a function a loop that
-needs a ``may_goto`` of the verifier, a recursion and ``bpf_throw()`` reject
-the program. An access to arena that faults is skipped there, in every function
-on a JIT without ``unwind_exit``, and where the verifier cannot generate a
-landing pad for it.
+function that the program calls cannot be cancelled either if the JIT lacks the
+two insns, which only the JITs of x86-64 and arm64 have, if its caller is a
+helper that cannot pass a cancellation on, or if its caller cannot be
+cancelled. In such a function a loop that needs a ``may_goto`` of the verifier,
+a recursion and ``bpf_throw()`` reject the program, and a ``may_goto`` of the
+program is a plain jump. An access to arena that faults is skipped there, and
+in every function on a JIT without the two insns.
 
 Landing pads
 ------------
@@ -1022,7 +1025,8 @@ callee returns with it, the caller holds it again, see ``hand_over_refs()``::
                                       pad: r1 = r6
                                            call bpf_task_release
                                            r0 = 0
-                                           unwind_exit
+                                           r2 = 0
+                                           cancel_exit
 
 The landing pad of the call releases nothing, and nothing is added at run time.
 A call hands over a pointer in one of ``R1`` - ``R5`` that the callee reads and
@@ -1078,6 +1082,55 @@ landing pad needs them, in these cases:
 Both are tried only where the program would be rejected without them, see
 `All passes`_.
 
+The program's own unwinding
+---------------------------
+
+A program can unwind by itself, as C++ and Rust do. ``unwind_exit`` leaves a
+function, and the ``unwind_goto`` after the call jumps to a landing pad that
+the program has. "Landing pad" alone is always one that the verifier generates.
+The program's landing pad is code like any other: it can catch and continue
+running. A cancelled program must not continue. So ``cancel_exit`` returns to a
+``cancel_goto`` only, and ``unwind_exit`` to an ``unwind_goto`` only. Where the
+program has an ``unwind_goto`` after a call, the ``cancel_goto`` follows it::
+
+  try {                       call wait
+          v = wait();         unwind_goto catch  <- wait() threw on its own
+  } catch (...) {             cancel_goto pad    <- wait() was cancelled
+          v = 0;              ...
+  }                    catch: ...
+                              exit
+                         pad: r0 = 0
+                              exit
+
+A cancellation enters no landing pad of the program, so the program cannot
+catch it.
+
+Where a callee leaves with ``unwind_exit`` and the caller has no
+``unwind_goto`` after the call, the verifier adds one, with a landing pad that
+releases what the frame holds and leaves with ``unwind_exit`` in turn. What a
+landing pad of the program further up reads depends on the functions in
+between:
+
+=====================================  =========================================
+the function in between                what gets through it
+=====================================  =========================================
+a static function                      ``R0`` as ``unwind_exit`` left it, a
+                                       pointer as well as a number, and ``R2``
+                                       if the function returns two registers
+a global function that has a landing   what that pad leaves at its
+pad of its own at the call             ``unwind_exit``: a number, or a pointer
+                                       to arena
+a global function without one          nothing: ``R0`` is the value that the
+                                       kernel chooses, see
+                                       ``bpf_cancelled_retval()``, and ``R2``
+                                       is 0 if the function returns two
+                                       registers
+=====================================  =========================================
+
+A global function is different because its callers are checked without it and
+only see a number as its return value. A compiler that wants an object to get
+through a global function gives the call there a landing pad of its own.
+
 After an error
 ==============
 
@@ -1451,7 +1504,8 @@ A landing pad has no barrier, and no speculative state is checked on the way to
 one. So only a program that is loaded with ``CAP_PERFMON`` gets landing pads
 and can have ``unwind_exit``, ``unwind_goto`` and ``bpf_throw()``. Without it
 no function can be cancelled, see `Cancellation`_: a loop that needs a
-``may_goto`` of the verifier and a recursion are rejected.
+``may_goto`` of the verifier and a recursion are rejected, and a ``may_goto``
+of the program is a plain jump.
 
 Some mechanisms depend on a capability. The last line is there because the cpu
 can go past the jump that a proof needs:
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index a143c7685cc2..c500504cbfe1 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -454,7 +454,11 @@ static inline u64 bpf_xreg(u32 frameno, u32 xregno)
  */
 /* Landing pads that the verifier generates, see the head comment of kernel/bpf/pads.c */
 
-/* The kinds of site. An insn has at most one site of a kind. */
+/*
+ * The kinds of site. An insn has at most one site of a kind. At BPF_SITE_CALL the frame is on the
+ * way of the program's own unwinding. At every other kind the kernel cancels the frame, see
+ * bpf_site_is_cancel(). A call can be a site of both kinds, with a landing pad for each.
+ */
 enum bpf_site_kind {
 	BPF_SITE_GUARD,		/* a may_goto that the verifier adds before the insn */
 	BPF_SITE_RECURSION,	/* the stack check at the first insn of a recursive subprog */
@@ -463,8 +467,22 @@ enum bpf_site_kind {
 	BPF_SITE_FAULT,		/* an access to arena that faults */
 	BPF_SITE_THROW,		/* a call of bpf_throw() */
 	BPF_SITE_MAY_GOTO,	/* a may_goto of the program, see check_may_goto_site() */
+	/* a call whose callee was cancelled, with or without an unwind_goto of the program */
+	BPF_SITE_CANCEL_CALL,
 };
 
+/* The site is a call whose callee did not return: it left with unwind_exit or was cancelled */
+static inline bool bpf_site_is_call(enum bpf_site_kind kind)
+{
+	return kind == BPF_SITE_CALL || kind == BPF_SITE_CANCEL_CALL;
+}
+
+/* The kernel cancels the frame at a site of @kind */
+static inline bool bpf_site_is_cancel(enum bpf_site_kind kind)
+{
+	return kind != BPF_SITE_CALL;
+}
+
 /* The classes of resources that a landing pad releases */
 enum bpf_pad_class {
 	/* Sections. A state only counts them. */
@@ -513,7 +531,8 @@ enum bpf_stuck_by {
 
 /*
  * The limits of a landing pad. BPF_PAD_MAX_INSNS: a release is two insns per argument, a test and
- * the call. The 5 are one insn that saves the value and four that leave the frame.
+ * the call. The 5 are two insns that save the value, two that load the value, and 'r2 = 0'.
+ * emit_pad() adds the insn that leaves the frame, or the call of the exception callback.
  */
 #define BPF_PAD_MAX_SECTIONS	8
 #define BPF_PAD_MAX_ENTS	8
@@ -602,7 +621,7 @@ struct bpf_pad_plan {
 	/* before[i]: bits of the entries that entry i must stand before, see put_before() */
 	u8 before[BPF_PAD_MAX_ENTS];
 	struct bpf_pad_nulls nulls;	/* in all states so far */
-	/* the subprogs that came back to the call with unwind_exit, in ascending order */
+	/* the subprogs that came back to the call in the way of 'kind', in ascending order */
 	u32 *callee;
 	u32 nr_callees;
 	/* the pad starts that many insns after the last insn of the subprog, once it is emitted */
@@ -875,8 +894,32 @@ enum {
 	BPF_UNWOUND = 1,
 	/* The same out of a callback. The next insn is the call of its helper once more. */
 	BPF_UNWOUND_CB,
+	/*
+	 * It was cancelled and left with cancel_exit. The state takes no unwind_goto of the
+	 * program: the verifier adds a cancel_goto, see check_unwound_arrival().
+	 */
+	BPF_CANCELLED,
+	BPF_CANCELLED_CB,	/* the same out of a callback */
 };
 
+static inline bool bpf_unwound_cancelled(u8 unwound)
+{
+	return unwound == BPF_CANCELLED || unwound == BPF_CANCELLED_CB;
+}
+
+static inline bool bpf_unwound_cb(u8 unwound)
+{
+	return unwound == BPF_UNWOUND_CB || unwound == BPF_CANCELLED_CB;
+}
+
+/* The mark of a state whose callee was cancelled (@kernel) or left with unwind_exit */
+static inline u8 bpf_unwound_mark(bool kernel, bool cb)
+{
+	if (kernel)
+		return cb ? BPF_CANCELLED_CB : BPF_CANCELLED;
+	return cb ? BPF_UNWOUND_CB : BPF_UNWOUND;
+}
+
 struct bpf_verifier_state {
 	struct bpf_equations equations;
 	/* call stack tracking */
@@ -909,7 +952,7 @@ struct bpf_verifier_state {
 	);
 	u32 curframe;
 	bool in_sleepable;
-	u8 unwound;	/* BPF_UNWOUND or BPF_UNWOUND_CB: the callee did not return */
+	u8 unwound;	/* BPF_UNWOUND, BPF_CANCELLED or a _CB form: the callee did not return */
 	/*
 	 * A function that is verified on its own changed packet data. Its callers
 	 * and their packet pointers are not in the state, see bpf_flow_return().
@@ -1310,6 +1353,7 @@ struct bpf_insn_aux_data {
 	u64 fault_empty:1; /* in this pass a state that holds nothing passed without a record */
 	u64 fault_unwinds:1; /* in the final program a fault goes to 'fault_pad' of the subprog */
 	u64 unwind_goto_follows:1; /* the verifier added an unwind_goto after the insn */
+	u64 cancel_goto_follows:1; /* the verifier added a cancel_goto after the insn */
 	);
 
 	/* what one pass gives to the next pass, see bpf_flow_new_pass() */
@@ -1505,6 +1549,8 @@ struct bpf_subprog_info {
 	 * bpf_mark_subprogs_that_unwind(). Subprog 0 has the bit for such a site, for freplace.
 	 */
 	bool can_unwind: 1;
+	/* the same for cancel_exit: it has a site at which the kernel cancels it */
+	bool can_cancel: 1;
 	bool recursive: 1; /* on a cycle of the call graph */
 	bool in_recursion: 1; /* recursive, or a recursive subprog gets to it */
 	bool addr_taken: 1; /* callx calls nothing else */
@@ -1548,8 +1594,8 @@ struct bpf_subprog_info {
 	/* a call of it was verified on its own: its insns are not in insns_total of the caller */
 	bool on_its_own: 1;
 	/*
-	 * It can leave with unwind_exit: the verifier adds the unwind_goto that its calls lack. Not
-	 * if a helper without an unwind label calls it, see subprog_cannot_unwind().
+	 * It can leave with unwind_exit and cancel_exit: the verifier adds the gotos that its calls
+	 * lack. Not if a helper without an unwind label calls it, see subprog_cannot_unwind().
 	 */
 	bool bail_unwinds: 1;
 	/* bail_unwinds as it was before the first pass, see check_funcs() */
@@ -1559,14 +1605,18 @@ struct bpf_subprog_info {
 	 * to, see mark_unwind_above(). For a global subprog the bit goes to the next pass.
 	 */
 	bool did_unwind: 1;
+	/* the same for a cancellation of one of its frames, in this pass or expected */
+	bool did_cancel: 1;
 	/*
 	 * It did so at a site with no other way out, see bpf_pads_must_unwind(). A fault in arena
 	 * and a may_goto of the program have one: in a stuck subprog the fault is skipped and the
 	 * may_goto jumps.
 	 */
 	bool must_unwind: 1;
+	bool must_cancel: 1;
 	/* it did so at a site that the program keeps for sure, see site_is_certain() */
 	bool unwinds_for_sure: 1;
+	bool cancels_for_sure: 1;
 	/*
 	 * soft_unwinds: in this pass a frame of it was cancelled at a may_goto of the program or at
 	 * an access to arena.
@@ -1596,7 +1646,7 @@ struct bpf_subprog_info {
 	 */
 	bool arg_refs_differ: 1;
 	/* where it is cancelled or unwinds, callees included: bits by enum bpf_site_kind */
-	u8 left_at;
+	u16 left_at;
 	/* in this pass it cannot have hidden slots for these groups, bits by enum bpf_pad_group */
 	u8 no_slots: 4;
 	/* the groups that it has hidden slots for. Each bpf_pads_settle() decides again. */
@@ -1621,13 +1671,22 @@ struct bpf_subprog_info {
 };
 
 /*
- * The subprog can leave with unwind_exit, so a helper that calls it needs an unwind label, see
- * check_cb_unwind(). A recursive subprog counts before it has the insn: its stack check gets one
- * after the main pass.
+ * The subprog can leave with cancel_exit: at a landing pad, or at the stack check that a recursive
+ * subprog gets, see bpf_insert_recursion_checks(). Each call of it needs a cancel_goto.
+ */
+static inline bool bpf_subprog_cancels(const struct bpf_subprog_info *sub)
+{
+	return sub->can_cancel || (sub->recursive && sub->bail_unwinds);
+}
+
+/*
+ * The subprog can leave with unwind_exit or with cancel_exit, so a helper that calls it needs an
+ * unwind label, see check_cb_unwind(). A recursive subprog counts before it has such an insn: its
+ * stack check gets one after the main pass.
  */
 static inline bool bpf_subprog_unwinds(const struct bpf_subprog_info *sub)
 {
-	return sub->can_unwind || (sub->recursive && sub->bail_unwinds);
+	return sub->can_unwind || bpf_subprog_cancels(sub);
 }
 
 /* Mark @sub as stuck. The log names the first insn that marked it, see bpf_pads_log(). */
@@ -1726,6 +1785,8 @@ struct bpf_insn_patch {
 	u32 jmp_back;		/* or to that many insns in front of the patch of it */
 	u32 jmp2;		/* 1 + one more insn of the patch, which goes to 'jmp2_to' */
 	u32 jmp2_to;
+	u32 jmp3;		/* and a third one */
+	u32 jmp3_to;
 	struct bpf_insn orig;	/* the replaced insn when the patch was queued */
 };
 
@@ -2322,7 +2383,7 @@ int bpf_flow_edge_unproven(struct bpf_verifier_env *env, struct bpf_verifier_sta
 int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *caller,
 		    const struct bpf_verifier_state *exit, int call_idx);
 int bpf_insert_sites(struct bpf_verifier_env *env);
-void bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env);
+int bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env, bool in_pass);
 bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan);
 bool bpf_insn_is_iter_next(struct bpf_verifier_env *env, struct bpf_insn *insn);
 bool bpf_insn_leaves_loop(struct bpf_verifier_env *env, int h, int n);
@@ -2330,14 +2391,53 @@ int bpf_insert_recursion_checks(struct bpf_verifier_env *env);
 
 /* pads.c */
 
+bool bpf_subprog_is_global(const struct bpf_verifier_env *env, int subprog);
+
+/*
+ * The landing pad of a site of @kind in @subprog continues the program's own unwinding and leaves
+ * with unwind_exit. In a function that only the kernel calls, it ends the program with exit.
+ */
+static inline bool bpf_pad_rethrows(const struct bpf_verifier_env *env, int subprog,
+				    enum bpf_site_kind kind)
+{
+	const struct bpf_subprog_info *sub = &env->subprog_info[subprog];
+
+	return kind == BPF_SITE_CALL && subprog && !sub->is_exception_cb && sub->bail_unwinds;
+}
+
+/*
+ * Such a pad passes on the R0 that the callee left with, a pointer as well as a number, for a
+ * landing pad of the program in a caller. A global subprog is different: its callers only see a
+ * scalar return value, so its pad leaves with bpf_cancelled_retval().
+ */
+static inline bool bpf_pad_passes_on(const struct bpf_verifier_env *env, int subprog,
+				     enum bpf_site_kind kind)
+{
+	return bpf_pad_rethrows(env, subprog, kind) && !bpf_subprog_is_global(env, subprog);
+}
+
+/*
+ * Is the landing pad of a site of @kind in @subprog entered with the value that the program is to
+ * return? Only in a program with bpf_throw(): at the call of bpf_throw(), and after a call whose
+ * callee did not return. A pad that continues the program's own unwinding has none, see
+ * bpf_pad_passes_on().
+ */
+static inline bool bpf_site_has_value(const struct bpf_verifier_env *env, int subprog,
+				      enum bpf_site_kind kind)
+{
+	if (bpf_pad_rethrows(env, subprog, kind))
+		return false;
+	return env->has_throw && (bpf_site_is_call(kind) || kind == BPF_SITE_THROW);
+}
+
 /*
- * Is the landing pad of a site of @kind entered with the value that the program is to return?
- * Only in a program with bpf_throw(): at the call of bpf_throw(), and after a call whose callee
- * did not return.
+ * The landing pad of a site of @kind in @subprog leaves with cancel_exit. In a function that only
+ * the kernel calls, such as the main program, it leaves with exit.
  */
-static inline bool bpf_site_has_value(const struct bpf_verifier_env *env, enum bpf_site_kind kind)
+static inline bool bpf_pad_cancel_exits(const struct bpf_verifier_env *env, int subprog,
+					enum bpf_site_kind kind)
 {
-	return env->has_throw && (kind == BPF_SITE_CALL || kind == BPF_SITE_THROW);
+	return bpf_site_is_cancel(kind) && subprog && env->subprog_info[subprog].bail_unwinds;
 }
 
 /* The register that has the value when the landing pad of a site of @kind is entered */
@@ -2349,7 +2449,9 @@ static inline int bpf_site_value_reg(enum bpf_site_kind kind)
 struct bpf_pad_plan *bpf_pad_plan(const struct bpf_insn_aux_data *aux, enum bpf_site_kind kind);
 struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx,
 				      enum bpf_site_kind kind);
-int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee);
+int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee,
+			enum bpf_site_kind kind);
+bool bpf_pad_passes_r2(struct bpf_verifier_env *env, int subprog, enum bpf_site_kind kind);
 void bpf_pad_no_slots(struct bpf_verifier_env *env, enum bpf_pad_group group);
 void bpf_pad_note_acquire(struct bpf_verifier_env *env, const struct bpf_reg_state *reg);
 void bpf_pad_note_release(struct bpf_verifier_env *env, int idx);
@@ -2379,7 +2481,7 @@ void bpf_pad_log_handed_over(struct bpf_verifier_env *env, int subprog, u8 args)
 void bpf_pad_note_left(struct bpf_verifier_env *env, struct bpf_subprog_info *sub,
 		       const struct bpf_pad_plan *plan, enum bpf_site_kind kind);
 bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan);
-void bpf_pads_must_unwind(struct bpf_verifier_env *env);
+int bpf_pads_must_unwind(struct bpf_verifier_env *env);
 void bpf_pads_mark_used(struct bpf_verifier_env *env);
 int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 			int insn_idx);
@@ -2454,15 +2556,20 @@ static inline u32 bpf_frame_insn_idx(const struct bpf_verifier_state *st, u32 fr
 
 /*
  * The registers of @frame that are live where @st is. A state whose callee did not return goes to
- * a landing pad that is not in the program yet and that reads R0, see bpf_site_has_value().
+ * a landing pad that is not in the program yet and that reads R0, or R0 and R2: see
+ * bpf_site_has_value() and bpf_pad_passes_on().
  */
 static inline u16 bpf_frame_live_regs(const struct bpf_verifier_env *env,
 				      const struct bpf_verifier_state *st, u32 frame)
 {
 	u16 live = env->insn_aux_data[bpf_frame_insn_idx(st, frame)].live_regs_before;
 
-	if (st->unwound && env->has_throw && frame == st->curframe)
+	if (!st->unwound || frame != st->curframe)
+		return live;
+	if (env->has_throw)
 		live |= BIT(BPF_REG_0);
+	if (!bpf_unwound_cancelled(st->unwound))
+		live |= BIT(BPF_REG_0) | BIT(BPF_REG_2);
 	return live;
 }
 
diff --git a/kernel/bpf/const_fold.c b/kernel/bpf/const_fold.c
index 17d208f1ed0e..2a5f15d22474 100644
--- a/kernel/bpf/const_fold.c
+++ b/kernel/bpf/const_fold.c
@@ -300,13 +300,12 @@ int bpf_compute_const_regs(struct bpf_verifier_env *env)
 			struct const_arg_info *c = &ci[r];
 
 			/*
-			 * The revisit of a call with a callback that unwound
-			 * carries the r0 of the callback, see check_helper_call():
-			 * r0 is no constant of that insn.
+			 * A callback that unwinds goes back to the call of its helper with its own
+			 * R0, see check_helper_call(), so R0 is no constant before such a call. An
+			 * unwind_goto of the program need not follow: a generated pad passes R0 on
+			 * too, see bpf_pad_passes_on().
 			 */
-			if (r == BPF_REG_0 && i + 1 < insn_cnt &&
-			    bpf_is_sync_callback_calling_insn(&insns[i]) &&
-			    (bpf_is_unwind_goto(&insns[i + 1]) || env->has_throw))
+			if (r == BPF_REG_0 && bpf_is_sync_callback_calling_insn(&insns[i]))
 				continue;
 			switch (c->state) {
 			case CONST_ARG_CONST: {
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 25fd3213d000..288963919afd 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -437,6 +437,8 @@ static int patch_insn_target(const struct bpf_patch_image *img, const struct bpf
 		tgt = p->jmp_to;
 	} else if (idx + 1 == p->jmp2) {
 		tgt = p->jmp2_to;
+	} else if (idx + 1 == p->jmp3) {
+		tgt = p->jmp3_to;
 	} else if (idx == p->self) {
 		tgt = p->off + rel + 1;
 	} else {
@@ -561,6 +563,7 @@ int __bpf_patch_list_insert(struct bpf_patch_list *pl, const struct bpf_prog *pr
 		p->self += cnt;
 		p->jmp += p->jmp ? cnt : 0;
 		p->jmp2 += p->jmp2 ? cnt : 0;
+		p->jmp3 += p->jmp3 ? cnt : 0;
 	}
 	memcpy(insn, insns, cnt * sizeof(*insns));
 	p->len += cnt;
@@ -571,7 +574,7 @@ int __bpf_patch_list_insert(struct bpf_patch_list *pl, const struct bpf_prog *pr
 /*
  * 'insn' of the last patch goes to insn 'to' of the old image, however far that is.
  * With 'back' it goes to the last insns of the patch of insn 'to - 1'.
- * A patch has two such jumps at most, and the second one has no 'back'.
+ * A patch has three such jumps at most, and only the first one has 'back'.
  */
 void bpf_patch_list_jump(struct bpf_patch_list *pl, const struct bpf_insn *insn, u32 to, u32 back)
 {
@@ -580,13 +583,18 @@ void bpf_patch_list_jump(struct bpf_patch_list *pl, const struct bpf_insn *insn,
 
 	if (p->jmp) {
 		/*
-		 * There is no room for a third one, nor for 'back' of the second one. Such a jump
-		 * goes out of the program: bpf_patch_list_build() fails for it.
+		 * A patch has no room for a fourth jump, nor for 'back' of a later one. Make such a
+		 * jump lead out of the program, so that bpf_patch_list_build() fails.
 		 */
-		if (WARN_ON_ONCE(p->jmp2 || back))
+		if (WARN_ON_ONCE(p->jmp3 || back))
 			to = U32_MAX;
-		p->jmp2 = jmp;
-		p->jmp2_to = to;
+		if (p->jmp2) {
+			p->jmp3 = jmp;
+			p->jmp3_to = to;
+		} else {
+			p->jmp2 = jmp;
+			p->jmp2_to = to;
+		}
 		return;
 	}
 	p->jmp = jmp;
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index 1ce65bc8ca46..7a913f5b5df6 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -576,13 +576,22 @@ int bpf_patch_list_commit(struct bpf_verifier_env *env)
 	return err;
 }
 
-/* The insn that subprog @s leaves with when it has to stop: unwind_exit if it can do that */
-static struct bpf_insn unwind_exit_insn(struct bpf_verifier_env *env, int s)
+/*
+ * The insn that ends a landing pad of subprog @s at a site of @kind. A cancelled frame leaves with
+ * cancel_exit. A frame that the program's own unwinding passes through (BPF_SITE_CALL) leaves with
+ * unwind_exit. A function that cannot leave that way leaves with exit: the kernel called it.
+ */
+static struct bpf_insn unwind_exit_insn(struct bpf_verifier_env *env, int s,
+					enum bpf_site_kind kind)
 {
 	struct bpf_subprog_info *sub = &env->subprog_info[s];
 	struct bpf_insn insn = BPF_EXIT_INSN();
 
-	if (sub->bail_unwinds) {
+	if (bpf_pad_cancel_exits(env, s, kind)) {
+		insn.src_reg = BPF_CANCEL_EXIT;
+		sub->can_cancel = true;
+		env->prog->jit_required = 1;
+	} else if (!bpf_site_is_cancel(kind) && sub->bail_unwinds) {
 		insn.src_reg = BPF_UNWIND_EXIT;
 		sub->can_unwind = true;
 		env->prog->jit_required = 1;
@@ -590,15 +599,16 @@ static struct bpf_insn unwind_exit_insn(struct bpf_verifier_env *env, int s)
 	return insn;
 }
 
-/* How subprog @s leaves when it has to stop, see unwind_frame(). Returns the length. */
+/* Emit how subprog @s leaves when its recursion check fails. Returns the number of insns. */
 static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn *buf)
 {
 	int n = 0;
 
 	buf[n++] = BPF_MOV64_IMM(BPF_REG_0, bpf_cancelled_retval(env));
-	if (bpf_ret_reg_pair(env, s))
+	/* R2 is 0 as at the end of a landing pad, see bpf_pad_insns() */
+	if (bpf_pad_cancel_exits(env, s, BPF_SITE_RECURSION) || bpf_ret_reg_pair(env, s))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
-	buf[n++] = unwind_exit_insn(env, s);
+	buf[n++] = unwind_exit_insn(env, s, BPF_SITE_RECURSION);
 	return n;
 }
 
@@ -608,11 +618,12 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
  * gets one, see frame_cannot_unwind().
  * The main program returns what the exception callback makes of the value. The pad has no index
  * yet: bpf_insert_sites() sets the offset of the call. The callback is not called a second time:
- * its unwind_exit gets to the exit of the pad like its exit does. unwind_goto says so, to
- * bpf_unwind_target(): a return address in a program without an entry is a lost unwind_exit.
- * Only a callback that can leave with unwind_exit gets it, and such a program needs a JIT that
- * knows both insns already. A pad of any other program is plain BPF: the interpreter and the other
- * JITs run it. bpf_mark_subprogs_that_unwind() ran, so it is known which callback that is.
+ * its unwind_exit gets to the exit of the pad like its exit does, and so does its cancel_exit.
+ * unwind_goto and cancel_goto say so, to bpf_unwind_target() and bpf_cancel_target(): a return
+ * address in a program without an entry is a lost unwind_exit or cancel_exit. Only a callback that
+ * can leave that way gets the insn, and such a program needs a JIT that knows it already. A pad of
+ * any other program is plain BPF: the interpreter and the other JITs run it.
+ * bpf_mark_subprogs_that_unwind() ran, so it is known which callback that is.
  * Returns the number of insns, BPF_PAD_MAX_INSNS + 2 at most.
  */
 static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_plan *plan,
@@ -623,11 +634,20 @@ static int emit_pad(struct bpf_verifier_env *env, int s, const struct bpf_pad_pl
 
 	n += bpf_pad_insns(env, plan, s, buf + n, aux + n);
 	if (!s && cb) {
+		bool cancels = bpf_subprog_cancels(&env->subprog_info[cb]);
+
 		buf[n++] = BPF_CALL_REL(0);
-		if (bpf_subprog_unwinds(&env->subprog_info[cb]))
-			buf[n++] = BPF_RAW_INSN(BPF_JMP32 | BPF_JCOND, 0, BPF_UNWIND_GOTO, 0, 0);
+		/*
+		 * Both lead to the exit, so the callback is not called a second time. No jump may
+		 * lead to a cancel_goto after an unwind_goto, so the unwind_goto skips it.
+		 */
+		if (env->subprog_info[cb].can_unwind)
+			buf[n++] = BPF_RAW_INSN(BPF_JMP32 | BPF_JCOND, 0, BPF_UNWIND_GOTO, 0,
+						cancels);
+		if (cancels)
+			buf[n++] = BPF_RAW_INSN(BPF_JMP32 | BPF_JCOND, 0, BPF_CANCEL_GOTO, 0, 0);
 	}
-	buf[n++] = unwind_exit_insn(env, s);
+	buf[n++] = unwind_exit_insn(env, s, plan->kind);
 	return n;
 }
 
@@ -653,6 +673,13 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 			if (env->subprog_info[s].can_unwind)
 				return true;
 		return false;
+	case BPF_SITE_CANCEL_CALL:
+		if (!plan->visited)
+			return false;
+		bpf_pad_for_each_callee(plan, s)
+			if (env->subprog_info[s].can_cancel)
+				return true;
+		return false;
 	case BPF_SITE_FAULT:
 		return !env->insn_aux_data[i].fault_skips;
 	case BPF_SITE_MAY_GOTO:
@@ -663,34 +690,53 @@ bool bpf_site_is_used(struct bpf_verifier_env *env, int i, const struct bpf_pad_
 
 /*
  * The main pass looked at more ways to unwind than the program has in the end: a loop that has a
- * trip count after all has no may_goto. Find the subprogs that get unwind_exit: those that are
- * left at a site. A call is a site if it calls one of them. The main pass asks the same when a
- * global subprog unwinds, see settle_late_unwinds(). The main program leaves with exit: it is
- * marked for bpf_check_attach_target(), see bpf_insert_sites().
+ * trip count after all has no may_goto. Find the subprogs that get cancel_exit: those that are left
+ * at a site where the kernel unwinds. And those that get unwind_exit: they have a call with no
+ * unwind_goto, to which unwind_exit of the program comes back. A call is a site if it calls one of
+ * them: of one kind, of the other, or of both. The main pass asks the same when a global subprog
+ * unwinds, see settle_late_unwinds(). The main program leaves with exit: it is marked for
+ * bpf_check_attach_target(), see bpf_insert_sites().
  */
-void bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env)
+int bpf_mark_subprogs_that_unwind(struct bpf_verifier_env *env, bool in_pass)
 {
 	const struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	const struct bpf_pad_plan *plan;
 	struct bpf_subprog_info *sub;
-	bool changed;
-	int i, s;
+	bool changed, unwinds, cancels;
+	int i, k, s, err;
 
 	do {
 		changed = false;
-		for (s = 0; s < env->subprog_cnt; s++) {
+		/* callees come first: only callx and a cycle of calls take more than one round */
+		err = in_pass ? bpf_add_cost_and_check(env, env->prog->len, BPF_COST_SCAN) :
+		      bpf_must_abort() ? -EINTR : 0;
+		if (err)
+			return err;
+		for (k = 0; k < env->subprog_cnt; k++) {
+			s = env->subprog_topo_order[k];
 			sub = &env->subprog_info[s];
-			if (sub->can_unwind || (s && !sub->bail_unwinds))
+			if ((sub->can_unwind && sub->can_cancel) || (s && !sub->bail_unwinds))
 				continue;
-			for (i = sub->start; i < sub[1].start && !sub->can_unwind; i++) {
-				sub->can_unwind = aux[i].loop_guard ||
-						  (aux[i].fault_empty && !aux[i].fault_skips);
-				for (plan = aux[i].pad_plans; plan; plan = plan->next)
-					sub->can_unwind |= bpf_site_is_used(env, i, plan);
+			unwinds = sub->can_unwind;
+			cancels = sub->can_cancel;
+			for (i = sub->start; i < sub[1].start && !(unwinds && cancels); i++) {
+				cancels |= aux[i].loop_guard ||
+					   (aux[i].fault_empty && !aux[i].fault_skips);
+				for (plan = aux[i].pad_plans; plan; plan = plan->next) {
+					if (!bpf_site_is_used(env, i, plan))
+						continue;
+					if (bpf_site_is_cancel(plan->kind))
+						cancels = true;
+					else
+						unwinds = true;
+				}
 			}
-			changed |= sub->can_unwind;
+			changed |= unwinds != sub->can_unwind || cancels != sub->can_cancel;
+			sub->can_unwind = unwinds;
+			sub->can_cancel = cancels;
 		}
 	} while (changed);
+	return 0;
 }
 
 /* Does the site of @plan at insn @i get a landing pad after its subprog? */
@@ -770,50 +816,93 @@ static int collect_pads(struct bpf_verifier_env *env, int s, struct bpf_insn *ne
 	return cnt;
 }
 
-/* The plan of insn @i if it is a site that has unwind_goto after it: a call, an access to arena */
-static const struct bpf_pad_plan *unwind_goto_plan(struct bpf_verifier_env *env, int i)
+/* The plan of the site of @kind at insn @i if it has unwind_goto or cancel_goto after it */
+static const struct bpf_pad_plan *goto_plan(struct bpf_verifier_env *env, int i,
+					    enum bpf_site_kind kind)
 {
 	const struct bpf_insn_aux_data *aux = &env->insn_aux_data[i];
-	const struct bpf_pad_plan *plan;
+	const struct bpf_pad_plan *plan = bpf_pad_plan(aux, kind);
 
-	plan = bpf_pad_plan(aux, BPF_SITE_CALL) ?: bpf_pad_plan(aux, BPF_SITE_FAULT);
 	return plan && bpf_site_is_used(env, i, plan) && !aux->fault_unwinds ? plan : NULL;
 }
 
 /*
- * Add unwind_goto after the calls that are sites, see check_unwound_arrival(), and after the
- * accesses to arena that are, see check_arena_site(). Nothing stands between such an insn and its
- * unwind_goto, and jumps to the insn that follows it go past unwind_goto.
- * The pads are in the program: a call that has may_goto before it would need two jumps of one
- * patch, see bpf_patch_list_jump(). @added: how many insns the pads after each subprog have.
+ * Add unwind_goto and cancel_goto after the sites, now that the pads are in the program. @added is
+ * the number of insns appended to each subprog, @stubbed the number of its unwind_gotos with a
+ * stub. An access to arena that is a site gets an unwind_goto, and so does a call without one to
+ * which unwind_exit of a callee comes back. A call whose callee can be cancelled gets a
+ * cancel_goto, after its unwind_goto:
  *
- * unwind_goto is no code, the jumps that take a conditional jump to a target that is too far for
- * 16 bits would be, see patch_image_relax(). So it has 32 bits for the offset.
+ *	call foo		call foo		call foo
+ *	cancel_goto cancel_pad	unwind_goto pad		unwind_goto P	of the program
+ *				cancel_goto cancel_pad	cancel_goto cancel_pad
+ *
+ * unwind_goto of the program takes the form that has 32 bits there: a jump that is taken around
+ * its target would put two insns between it and cancel_goto. Where no state got to that unwind_goto
+ * it is dead code, and a trap is going to stand in its place, or nothing at all: cancel_goto goes
+ * in front of it, behind the call.
  */
 static int insert_unwind_gotos(struct bpf_verifier_env *env, const int *added)
 {
 	struct bpf_insn unwind_goto = BPF_RAW_INSN(BPF_JMP32 | BPF_JCOND, 0, BPF_UNWIND_GOTO, 0, 0);
+	struct bpf_insn cancel_goto = BPF_RAW_INSN(BPF_JMP32 | BPF_JCOND, 0, BPF_CANCEL_GOTO, 0, 0);
 	struct bpf_patch_list *pl = &env->patch_list;
+	const struct bpf_pad_plan *plan, *cancel_plan;
 	const struct bpf_subprog_info *sub;
-	const struct bpf_pad_plan *plan;
 	const struct bpf_insn_patch *p;
-	int i, s, err;
+	struct bpf_insn *insn;
+	int i, s, pads, err;
 
 	for (s = 0; s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
-		for (i = sub->start; added[s] && i < sub[1].start - added[s]; i++) {
-			plan = unwind_goto_plan(env, i);
-			if (!plan)
+		pads = sub[1].start - added[s];
+		for (i = sub->start; added[s] && i < pads; i++) {
+			plan = goto_plan(env, i, BPF_SITE_CALL) ?: goto_plan(env, i, BPF_SITE_FAULT);
+			cancel_plan = goto_plan(env, i, BPF_SITE_CANCEL_CALL);
+			if (!plan && !cancel_plan)
+				continue;
+			if (bpf_must_abort())
+				return -EINTR;
+			insn = &env->prog->insnsi[i + 1];
+			if (cancel_plan && bpf_is_unwind_goto(insn) &&
+			    env->insn_aux_data[i + 1].seen) {
+				/* the program has unwind_goto there: no plan for unwind_exit */
+				unwind_goto.imm = 0;
+				insn = __bpf_patch_list_add(pl, env->prog, i + 1, &unwind_goto, 1);
+				if (IS_ERR(insn))
+					return PTR_ERR(insn);
+				bpf_patch_list_jump(pl, insn,
+						    i + 2 + bpf_jmp_offset(&env->prog->insnsi[i + 1]),
+						    0);
+				err = bpf_patch_list_append(env, i + 1, &cancel_goto, 1);
+				if (err)
+					return err;
+				p = &pl->patches[pl->cnt - 1];
+				bpf_patch_list_jump(pl, &pl->insns[p->start + p->len - 1],
+						    pads + cancel_plan->pad, 0);
+				env->insn_aux_data[i].cancel_goto_follows = true;
 				continue;
+			}
 			/* what is appended to the site is not dead code, the next insn may be */
-			err = bpf_patch_list_append(env, i, &unwind_goto, 1);
-			if (err)
-				return err;
-			/* for bpf_check_unwind_gotos() */
-			env->insn_aux_data[i].unwind_goto_follows = true;
-			p = &pl->patches[pl->cnt - 1];
-			bpf_patch_list_jump(pl, &pl->insns[p->start + p->len - 1],
-					    sub[1].start - added[s] + plan->pad, 0);
+			if (plan) {
+				err = bpf_patch_list_append(env, i, &unwind_goto, 1);
+				if (err)
+					return err;
+				/* for bpf_check_unwind_gotos() */
+				env->insn_aux_data[i].unwind_goto_follows = true;
+				p = &pl->patches[pl->cnt - 1];
+				bpf_patch_list_jump(pl, &pl->insns[p->start + p->len - 1],
+						    pads + plan->pad, 0);
+			}
+			if (cancel_plan) {
+				err = bpf_patch_list_append(env, i, &cancel_goto, 1);
+				if (err)
+					return err;
+				env->insn_aux_data[i].cancel_goto_follows = true;
+				p = &pl->patches[pl->cnt - 1];
+				bpf_patch_list_jump(pl, &pl->insns[p->start + p->len - 1],
+						    pads + cancel_plan->pad, 0);
+			}
 		}
 	}
 	return bpf_patch_list_commit(env);
@@ -949,8 +1038,11 @@ int bpf_insert_sites(struct bpf_verifier_env *env)
 		err = -ENOMEM;
 		goto out;
 	}
-	bpf_mark_subprogs_that_unwind(env);
-	env->prog->aux->can_unwind = env->subprog_info[0].can_unwind;
+	err = bpf_mark_subprogs_that_unwind(env, false);
+	if (err)
+		goto out;
+	env->prog->aux->can_unwind = env->subprog_info[0].can_unwind ||
+				     env->subprog_info[0].can_cancel;
 	for (s = 0; s < env->subprog_cnt && !err; s++) {
 		sub = &env->subprog_info[s];
 		cnt = collect_pads(env, s, new, pad_aux, &pads);
@@ -1455,7 +1547,7 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env)
 	struct bpf_insn *insn_buf = env->insn_buf, *patch, *insn;
 	struct bpf_prog_aux *aux = env->prog->aux;
 	struct bpf_insn ld_aux[2] = { BPF_LD_IMM64(BPF_REG_1, (long)aux) };
-	int i, cur = 0, err;
+	int i, cur = 0, err, reg;
 
 	if (!env->uses_arena_sp)
 		return 0;
@@ -1486,11 +1578,15 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env)
 				*patch++ = BPF_ALU32_IMM(BPF_ADD, BPF_REG_ARENA_SP,
 							 -(int)subprogs[cur].arena_stack_depth);
 			if (!cur || subprogs[cur].arena_stack_entry) {
-				/* r1-r5 are free */
+				/*
+				 * r1-r5 are free, except R2 before cancel_exit: it is 0 there, see
+				 * bpf_pad_insns(), and stays 0 on both paths.
+				 */
+				reg = bpf_is_cancel_exit(insn) ? BPF_REG_1 : BPF_REG_2;
 				*patch++ = BPF_JMP32_IMM(BPF_JSET, BPF_REG_ARENA_SP,
 							 BPF_ARENA_STACK_SLOW, 5);
-				patch = emit_arena_stack_percpu(env, patch, BPF_REG_2);
-				*patch++ = BPF_ST_MEM(BPF_DW, BPF_REG_2, CPU_STACK_OFF(busy), 0);
+				patch = emit_arena_stack_percpu(env, patch, reg);
+				*patch++ = BPF_ST_MEM(BPF_DW, reg, CPU_STACK_OFF(busy), 0);
 				*patch++ = *insn;
 				*patch++ = BPF_MOV64_REG(BPF_REG_6, BPF_REG_0);
 				*patch++ = ld_aux[0];
@@ -1498,6 +1594,8 @@ int bpf_insert_arena_stack(struct bpf_verifier_env *env)
 				*patch++ = BPF_MOV64_REG(BPF_REG_2, BPF_REG_ARENA_SP);
 				*patch++ = BPF_EMIT_KERNEL_CALL(bpf_arena_stack_put);
 				*patch++ = BPF_MOV64_REG(BPF_REG_0, BPF_REG_6);
+				if (bpf_is_cancel_exit(insn))
+					*patch++ = BPF_MOV64_IMM(BPF_REG_2, 0);
 			}
 			if (patch != insn_buf)
 				*patch++ = *insn;
@@ -2215,7 +2313,9 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 		func[i]->aux->tail_call_reachable = env->subprog_info[i].tail_call_reachable;
 		func[i]->aux->changes_pkt_data = env->subprog_info[i].changes_pkt_data;
 		func[i]->aux->might_sleep = env->subprog_info[i].might_sleep;
-		func[i]->aux->can_unwind = env->subprog_info[i].can_unwind;
+		/* bpf_check_attach_target() asks whether it can unwind, not with which insn */
+		func[i]->aux->can_unwind = env->subprog_info[i].can_unwind ||
+					   env->subprog_info[i].can_cancel;
 		func[i]->aux->in_recursion = env->subprog_info[i].in_recursion;
 		func[i]->aux->token = prog->aux->token;
 		func[i] = bpf_int_jit_compile(env, func[i]);
@@ -2416,25 +2516,53 @@ static bool can_have_unwind_goto(const struct bpf_insn *insn)
 }
 
 /*
- * unwind_goto is no code. It is an entry of the exception table, which a JIT keys at the end of
- * the insn in front: a call, or an access to arena. No pass may put anything between the two.
- * After a call that would be a lost unwind_exit, which bpf_unwind_target() warns about when it
- * happens. After an access nothing would tell: a fault finds no entry, see
- * bpf_fault_unwind_target(), and the access is skipped as if no pad had been planned for it.
- * So look at the insns once they are final, from both sides: unwind_goto has such an insn in
- * front, and such an insn that the verifier gave unwind_goto still has it behind. An insn that a
- * pass has replaced by other code is no site any more: the inlined bpf_loop() has unwind_goto of
- * its own, see inline_bpf_loop().
- * cancel_goto is the same for cancel_exit. It stands behind a call, or behind unwind_goto of a
- * call. Not behind an access to arena: the handler of a fault looks for unwind_goto there.
- * cancel_exit is in no frame that the kernel calls: the main program leaves with exit.
+ * Is @insn a jump with an offset, see bpf_jmp_offset()? That includes may_goto, unwind_goto and
+ * cancel_goto, but not gotox and the tail call insn of bpf_do_misc_fixups(), which have none.
+ */
+static bool insn_goes_to(const struct bpf_insn *insn)
+{
+	u8 class = BPF_CLASS(insn->code), op = BPF_OP(insn->code);
+
+	if (class != BPF_JMP && class != BPF_JMP32)
+		return false;
+	return op != BPF_CALL && op != BPF_EXIT && op != BPF_TAIL_CALL &&
+	       !(op == BPF_JA && BPF_SRC(insn->code) == BPF_X);
+}
+
+/*
+ * Check unwind_goto and cancel_goto once the insns are final. A JIT makes each an exception table
+ * entry that is keyed at the end of the insn before it. If a pass put an insn between the two,
+ * unwind_exit or cancel_exit of a callee would find no entry, and a fault in an access to arena
+ * would be skipped without a warning. So it is a verifier bug unless:
+ *   - unwind_goto follows a call or an access to arena, and cancel_goto follows a call or the
+ *     unwind_goto of a call.
+ *   - A call or an access that the verifier gave one of the two still has it. An insn that a pass
+ *     replaced is not checked: the inlined bpf_loop() has gotos of its own.
+ *   - cancel_exit is not in the main program, which the kernel calls.
+ *   - No unwind_goto or cancel_goto jumps to one of the two, and no jump leads to a cancel_goto
+ *     after an unwind_goto. A JIT may emit a landing where the insn is, which redoes the code
+ *     after the native call, and a jump to it would run that code twice.
  */
 int bpf_check_unwind_gotos(struct bpf_verifier_env *env)
 {
-	const struct bpf_insn *insn = env->prog->insnsi;
-	int i, len = env->prog->len;
+	const struct bpf_insn *insns = env->prog->insnsi, *insn = insns;
+	int i, to, len = env->prog->len;
+	bool bad;
 
 	for (i = 0; i < len; i++, insn++) {
+		if (insn_goes_to(insn)) {
+			to = i + 1 + bpf_jmp_offset(insn);
+			bad = to < 0 || to >= len;
+			if (!bad && bpf_is_pad_goto(insn))
+				bad = bpf_is_pad_goto(&insns[to]);
+			else if (!bad)
+				bad = to && bpf_is_cancel_goto(&insns[to]) &&
+				      bpf_is_unwind_goto(&insns[to - 1]);
+			if (verifier_bug_if(bad, env,
+					    "insn %d goes to unwind_goto or cancel_goto at insn %d",
+					    i, to))
+				return -EFAULT;
+		}
 		if (bpf_is_unwind_goto(insn) &&
 		    verifier_bug_if(!i || !can_have_unwind_goto(insn - 1), env,
 				    "unwind_goto at insn %d follows no call and no access to arena",
@@ -2454,6 +2582,13 @@ int bpf_check_unwind_gotos(struct bpf_verifier_env *env)
 		    verifier_bug_if(i + 1 == len || !bpf_is_unwind_goto(insn + 1), env,
 				    "insn %d has lost its unwind_goto", i))
 			return -EFAULT;
+		if (env->insn_aux_data[i].cancel_goto_follows && is_call(insn) &&
+		    verifier_bug_if(i + 1 == len ||
+				    !(bpf_is_cancel_goto(insn + 1) ||
+				      (bpf_is_unwind_goto(insn + 1) && i + 2 < len &&
+				       bpf_is_cancel_goto(insn + 2))), env,
+				    "insn %d has lost its cancel_goto", i))
+			return -EFAULT;
 	}
 	return 0;
 }
@@ -3659,40 +3794,59 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
 }
 
 /*
- * When the callback can unwind and unwind_goto follows the call of bpf_loop,
- * unwind_goto follows the call of the callback, and the pad restores r6-r8 and
- * jumps to the pad after the call of bpf_loop with the r0 of the callback, which
- * the verifier has checked with the state of that r0. The callback may have no
- * unwind_exit yet: bpf_insert_recursion_checks() adds the one of the check of a
- * recursive callback when the loop is inlined already. That pad has to be one the
- * verifier saw: a loop of no rounds never runs its callback, and an unwind_exit
- * may sit on a path never taken, so the pad can be dead, and dead code is
- * removed after the inlining, which sends a jump into it to whatever follows.
- * The unwind_goto that followed the call of bpf_loop doesn't follow a call
- * anymore and becomes a no-op jump either way. A loop of no rounds may have no
- * unwind_goto at all, since the verifier asked for none, and then the insn after
- * the call is some other insn.
+ * Inline the call of bpf_loop() at @position. The inlined loop has no helper that passes on a
+ * callback that unwinds or is cancelled, so it does that itself. '+' marks what unwind_exit needs:
+ *
+ *		if r1 <= BPF_MAX_LOOPS goto 1f
+ *		r0 = -E2BIG
+ *		goto end
+ * +	pad:	fill r6 - r8
+ * +		gotol <target of the unwind_goto after the call of bpf_loop>
+ *	1:	spill r6 - r8
+ *		...
+ *		call cb
+ * +		unwind_goto pad
+ *		...
+ *		fill r6 - r8
+ *	end:
+ *
+ * The pad restores R6-R8, which hold the variables of the loop, and keeps R0 as the callback left
+ * it. A cancel_goto after the call of bpf_loop() gives a second pad and a cancel_goto after the
+ * call of the callback. The pad for unwind_goto is added only if a state reached its target: a
+ * target that is dead code is removed after the inlining. bpf_subprog_cancels() is asked because
+ * a recursive callback gets its cancel_exit later, in bpf_insert_recursion_checks().
  */
 static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 			   s32 stack_base, u32 callback_subprogno)
 {
+	const struct bpf_subprog_info *cb = &env->subprog_info[callback_subprogno];
 	s32 r6_offset = stack_base + 0 * BPF_REG_SIZE;
 	s32 r7_offset = stack_base + 1 * BPF_REG_SIZE;
 	s32 r8_offset = stack_base + 2 * BPF_REG_SIZE;
 	int reg_loop_max = BPF_REG_6;
 	int reg_loop_cnt = BPF_REG_7;
 	int reg_loop_ctx = BPF_REG_8;
-	struct bpf_insn *unwind_goto = &env->prog->insnsi[position + 1];
+	struct bpf_insn *unwind_goto = &env->prog->insnsi[position + 1], *cancel_goto;
 	bool has_unwind_goto = bpf_is_unwind_goto(unwind_goto);
 	int pad_off = bpf_jmp_offset(unwind_goto);
-	bool pad = has_unwind_goto &&
-		   bpf_subprog_unwinds(&env->subprog_info[callback_subprogno]) &&
+	bool pad = has_unwind_goto && cb->can_unwind &&
 		   env->insn_aux_data[position + 2 + pad_off].seen;
+	bool has_cancel_goto, cancel_pad;
+	/* the target of each pad, an insn of the old image */
+	int to[2], npads = 0, i, off;
 
 	struct bpf_insn *insn_buf = env->insn_buf;
 	struct bpf_insn *last;
 	u32 cnt = 0, call;
 
+	cancel_goto = unwind_goto + has_unwind_goto;
+	has_cancel_goto = bpf_is_cancel_goto(cancel_goto);
+	cancel_pad = has_cancel_goto && bpf_subprog_cancels(cb);
+	if (pad)
+		to[npads++] = position + 2 + pad_off;
+	if (cancel_pad)
+		to[npads++] = cancel_goto - env->prog->insnsi + 1 + bpf_jmp_offset(cancel_goto);
+
 	/* This represents an inlined version of bpf_iter.c:bpf_loop,
 	 * be careful to modify this code in sync.
 	 */
@@ -3700,14 +3854,11 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	/* Return error and jump to the end of the patch if
 	 * expected number of iterations is too big.
 	 */
-	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JLE, BPF_REG_1, BPF_MAX_LOOPS, pad ? 6 : 2);
+	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JLE, BPF_REG_1, BPF_MAX_LOOPS, 2 + 4 * npads);
 	insn_buf[cnt++] = BPF_MOV64_IMM(BPF_REG_0, -E2BIG);
-	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JA, 0, 0, pad ? 21 : 16);
-	if (pad) {
-		/*
-		 * The pad: r0 is what the callback unwound with. Nothing falls through to this
-		 * place, so no jump around the pad is needed.
-		 */
+	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JA, 0, 0, 16 + 5 * npads);
+	for (i = 0; i < npads; i++) {
+		/* A pad keeps R0 as the callback left it. No insn falls through to a pad. */
 		insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, BPF_REG_6, BPF_REG_10, r6_offset);
 		insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, BPF_REG_7, BPF_REG_10, r7_offset);
 		insn_buf[cnt++] = BPF_LDX_MEM(BPF_DW, BPF_REG_8, BPF_REG_10, r8_offset);
@@ -3725,19 +3876,25 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	/* loop header,
 	 * if reg_loop_cnt >= reg_loop_max skip the loop body
 	 */
-	insn_buf[cnt++] = BPF_JMP_REG(BPF_JGE, reg_loop_cnt, reg_loop_max, pad ? 6 : 5);
+	insn_buf[cnt++] = BPF_JMP_REG(BPF_JGE, reg_loop_cnt, reg_loop_max, 5 + npads);
 	/* callback call, the offset is set below */
 	insn_buf[cnt++] = BPF_MOV64_REG(BPF_REG_1, reg_loop_cnt);
 	insn_buf[cnt++] = BPF_MOV64_REG(BPF_REG_2, reg_loop_ctx);
 	call = cnt;
 	insn_buf[cnt++] = BPF_CALL_REL(0);
-	if (pad)
-		/* to the pad above when the callback left with unwind_exit */
-		insn_buf[cnt++] = BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, BPF_UNWIND_GOTO, -15, 0);
+	/* The gotos to the pads above: the first pad is insn 3 of the patch, each has 4 insns */
+	if (pad) {
+		off = 3 - (int)cnt - 1;
+		insn_buf[cnt++] = BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, BPF_UNWIND_GOTO, off, 0);
+	}
+	if (cancel_pad) {
+		off = 3 + 4 * (npads - 1) - (int)cnt - 1;
+		insn_buf[cnt++] = BPF_RAW_INSN(BPF_JMP32 | BPF_JCOND, 0, BPF_CANCEL_GOTO, 0, off);
+	}
 	/* increment loop counter */
 	insn_buf[cnt++] = BPF_ALU64_IMM(BPF_ADD, reg_loop_cnt, 1);
 	/* jump to loop header if callback returned 0 */
-	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JEQ, BPF_REG_0, 0, pad ? -7 : -6);
+	insn_buf[cnt++] = BPF_JMP_IMM(BPF_JEQ, BPF_REG_0, 0, -6 - npads);
 	/* return value of bpf_loop,
 	 * set R0 to the number of iterations
 	 */
@@ -3754,15 +3911,16 @@ static int inline_bpf_loop(struct bpf_verifier_env *env, int position,
 	bpf_patch_list_jump(&env->patch_list, last - (cnt - 1 - call),
 			    env->subprog_info[callback_subprogno].start, 0);
 	/*
-	 * insn_buf[6] goes where the unwind_goto after the call of bpf_loop goes, whichever side
-	 * of the call that is. A long jump, since an unwind_goto may jump as far as a jump can.
+	 * The last insn of each pad jumps where the unwind_goto or the cancel_goto after the call
+	 * of bpf_loop() jumps. It is a gotol, because that target can be far.
 	 */
-	if (pad)
-		bpf_patch_list_jump(&env->patch_list, last - (cnt - 1 - 6),
-				    position + 2 + pad_off, 0);
-	/* The unwind_goto after the call of bpf_loop follows no call anymore. */
+	for (i = 0; i < npads; i++)
+		bpf_patch_list_jump(&env->patch_list, last - (cnt - 1 - (6 + 4 * i)), to[i], 0);
+	/* The unwind_goto and the cancel_goto after the call of bpf_loop follow no call anymore. */
 	if (has_unwind_goto)
 		*unwind_goto = BPF_JMP_A(0);
+	if (has_cancel_goto)
+		*cancel_goto = BPF_JMP_A(0);
 	return 0;
 }
 
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index ffdae8ba5c35..4ab3df74b97a 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -9,7 +9,7 @@
  *   - the stack check at the start of a recursive function (BPF_SITE_RECURSION)
  *   - an access to arena that faults (BPF_SITE_FAULT)
  *   - a call of bpf_throw() (BPF_SITE_THROW)
- *   - a call whose callee was cancelled (BPF_SITE_CALL)
+ *   - a call whose callee was cancelled (BPF_SITE_CANCEL_CALL)
  * A LANDING PAD is code that the verifier generates for a site. It releases what the frame holds at
  * the site and leaves the frame. Here the loop gets a may_goto, which jumps to the pad when the
  * time is up, and the program ends without reading '*p'. '+' marks what the verifier adds:
@@ -65,7 +65,7 @@
  *	if (!t)					   +	   *(u64 *)(r10 - 8) = r0
  *		t = bpf_get_current_task_btf();		   ...
  *	v = wait(t);					   call wait
- *	if (own)				   +	   unwind_goto pad
+ *	if (own)				   +	   cancel_goto pad
  *		bpf_task_release(t);			   ...
  *						   +	   ax = *(u64 *)(r10 - 8)
  *						   +	   if ax != r1 goto +1
@@ -85,25 +85,31 @@
  * pads then release that group through the slots alone.
  *
  * The frames of a program are cancelled one at a time. The pad of a function that the program calls
- * ends in unwind_exit. That returns to the unwind_goto after the call, which leads to the pad of
- * the caller. The verifier adds the unwind_goto, which is an exception table entry and no code:
+ * ends in cancel_exit. That returns to the cancel_goto after the call, which leads to the pad of
+ * the caller. Like unwind_goto, cancel_goto is an exception table entry and no code:
  *
  *       wait:                                   main:
  *         1: ...                                        call bpf_rcu_read_lock
  *    +       may_goto pad ------.                       call wait
- *            if r0 == 0 goto 1b |          .---> +      unwind_goto pad -----------.
+ *            if r0 == 0 goto 1b |          .---> +      cancel_goto pad -----------.
  *            ...                |          |            ...                        |
  *            exit               |          |            exit                       |
- *    + pad:  r0 = 0 <-----------'          |     + pad: call bpf_rcu_read_unlock <-'
- *    +       unwind_exit ------------------'     +      r0 = 0; exit
+ *    + pad:  r0 = 0; r2 = 0 <---'          |     + pad: call bpf_rcu_read_unlock <-'
+ *    +       cancel_exit ------------------'     +      r0 = 0; exit
  *
  * A helper that calls a callback is a C frame between the callback and its caller. It passes a
- * cancellation on from its unwind label to the unwind_goto after its own call, see bpf_call_cb().
+ * cancellation on from its unwind label to the cancel_goto after its own call, see bpf_call_cb().
  * The frame that the kernel called leaves with exit, and the program returns the value of the
  * cancellation: bpf_cancelled_retval(), which goes by the program type, or the argument of
  * bpf_throw(). In a program with bpf_throw() the pad after a call passes on the R0 that it is
  * entered with, and keeps it over its calls in a hidden word, the value word.
  *
+ * A program has its own insns for unwinding, in C++ or Rust: unwind_exit returns to the unwind_goto
+ * after the call, where the program has a landing pad of its own. cancel_exit never returns to an
+ * unwind_goto, so no landing pad of the program can catch a cancellation and continue running.
+ * Where a callee leaves with unwind_exit and the call has no unwind_goto (BPF_SITE_CALL), the
+ * verifier adds one, with a pad that leaves with unwind_exit in turn.
+ *
  * A frame can be in fewer sections than it was called in. Its pad enters the sections that the
  * frame left, so that the caller is in the sections of its call wherever the callee is cancelled.
  * Here grow() is called with preemption disabled, and its load from arena can fault. The fault
@@ -117,7 +123,7 @@
  *		lock(pool);				   call bpf_preempt_disable
  *		return p;				   exit
  *	}					   + pad:  call bpf_preempt_disable
- *						   +	   r0 = 0; unwind_exit
+ *						   +	   r0 = 0; r2 = 0; cancel_exit
  *
  * A subprog can acquire or release for its caller, as lock() and unlock() functions do. Where the
  * caller has hidden slots, the call stands for what the subprog does, like the call of a kfunc. The
@@ -436,10 +442,11 @@ struct bpf_pad_plan *bpf_pad_plan_get(struct bpf_verifier_env *env, int insn_idx
 	return plan;
 }
 
-/* @callee was left with unwind_exit and comes back to the call at @call_idx, which is a site */
-int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee)
+/* Record that @callee came back to the call at @call_idx, a site of @kind, without returning */
+int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee,
+			enum bpf_site_kind kind)
 {
-	struct bpf_pad_plan *plan = bpf_pad_plan_get(env, call_idx, BPF_SITE_CALL);
+	struct bpf_pad_plan *plan = bpf_pad_plan_get(env, call_idx, kind);
 
 	if (!plan)
 		return -ENOMEM;
@@ -1246,7 +1253,7 @@ static int visit_refs(struct bpf_verifier_env *env, struct bpf_pad_plan *plan,
 	int i, j, arg, pass, pos, err;
 
 	/* the pad of a call runs after it: its locations are what is live at the next insn */
-	insn_idx += plan->kind == BPF_SITE_CALL;
+	insn_idx += bpf_site_is_call(plan->kind);
 	for (i = 0; i < plan->nr_ents; i++)
 		plan->ents[i].ref = -1;
 	/*
@@ -2288,13 +2295,25 @@ static int release_ents(struct bpf_verifier_env *env, const struct bpf_pad_plan
 	return n;
 }
 
-/* The calls of the pad of @plan clobber the value that it has to pass on */
-static bool plan_saves_value(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
+/*
+ * Does the pad of a site of @kind in @subprog pass R2 on with R0, see bpf_pad_passes_on()? Only in
+ * a subprog that returns two registers. Its other pads leave with 0 in R2.
+ */
+bool bpf_pad_passes_r2(struct bpf_verifier_env *env, int subprog, enum bpf_site_kind kind)
+{
+	return bpf_pad_passes_on(env, subprog, kind) && bpf_ret_reg_pair(env, subprog);
+}
+
+/* Does the pad of @plan keep the value in the value word, because its calls clobber R0? */
+static bool plan_saves_value(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
+			     int subprog)
 {
-	return bpf_site_has_value(env, plan->kind) &&
+	return (bpf_site_has_value(env, subprog, plan->kind) ||
+		bpf_pad_passes_on(env, subprog, plan->kind)) &&
 	       (plan->nr_ents || plan->sections[BPF_PAD_RCU] || plan->sections[BPF_PAD_PREEMPT]);
 }
 
+
 /*
  * Emit the insns of the pad of @plan, a site in @subprog, except the last one, which leaves the
  * frame. The main pass does not see these insns, so the aux data that later passes look up for them
@@ -2305,13 +2324,19 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 {
 	int value_off = env->subprog_info[subprog].value_off;
 	int src = bpf_site_value_reg(plan->kind), dst = BPF_REG_0;
+	bool passes_on = bpf_pad_passes_on(env, subprog, plan->kind);
+	bool pair = bpf_pad_passes_r2(env, subprog, plan->kind);
 	int class, i, n = 0;
 
 	/* the main program hands the value to the exception callback */
 	if (!subprog && env->exception_callback_subprog)
 		dst = BPF_REG_1;
-	if (plan_saves_value(env, plan))
+	if (plan_saves_value(env, plan, subprog)) {
 		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, src, value_off);
+		if (pair)
+			buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, BPF_REG_2,
+					       value_off + BPF_REG_SIZE);
+	}
 	n += release_ents(env, plan, PAD_TURN_RCU_ITERS, &buf[n], &aux[n]);
 	n += release_ents(env, plan, PAD_TURN_LOCKS, &buf[n], &aux[n]);
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
@@ -2322,13 +2347,25 @@ int bpf_pad_insns(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++)
 		for (i = 0; i < pad_enters(plan, class); i++)
 			buf[n++] = enter_call(class);
-	if (plan_saves_value(env, plan))
+	if (plan_saves_value(env, plan, subprog)) {
 		buf[n++] = BPF_LDX_MEM(BPF_DW, dst, BPF_REG_FP, value_off);
-	else if (!bpf_site_has_value(env, plan->kind))
+		if (pair)
+			buf[n++] = BPF_LDX_MEM(BPF_DW, BPF_REG_2, BPF_REG_FP,
+					       value_off + BPF_REG_SIZE);
+	} else if (passes_on) {
+		/* no call: R0 and R2 are what unwind_exit left */
+	} else if (!bpf_site_has_value(env, subprog, plan->kind)) {
 		buf[n++] = BPF_MOV64_IMM(dst, bpf_cancelled_retval(env));
-	else if (src != dst)
+	} else if (src != dst) {
 		buf[n++] = BPF_MOV64_REG(dst, src);
-	if (bpf_ret_reg_pair(env, subprog))
+	}
+	/*
+	 * R2 is 0 at every cancel_exit, so that the code after a cancel_goto reads nothing of the
+	 * cancelled frame. Every other pad of a subprog that returns two registers also clears R2,
+	 * unless it passes R2 on.
+	 */
+	if (bpf_pad_cancel_exits(env, subprog, plan->kind) ||
+	    (!pair && bpf_ret_reg_pair(env, subprog)))
 		buf[n++] = BPF_MOV64_IMM(BPF_REG_2, 0);
 	return n;
 }
@@ -2412,35 +2449,58 @@ static int settle_plan(struct bpf_verifier_env *env, struct bpf_pad_plan *plan)
  */
 bool bpf_pad_must_unwind(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
+	const struct bpf_subprog_info *sub;
 	int s;
 
-	if (plan->kind != BPF_SITE_CALL)
+	if (!bpf_site_is_call(plan->kind))
 		return plan->kind != BPF_SITE_FAULT && plan->kind != BPF_SITE_MAY_GOTO;
-	bpf_pad_for_each_callee(plan, s)
-		if (env->subprog_info[s].must_unwind)
+	/* the callees came back cancelled or with unwind_exit, by the kind of the site */
+	bpf_pad_for_each_callee(plan, s) {
+		sub = &env->subprog_info[s];
+		if (bpf_site_is_cancel(plan->kind) ? sub->must_cancel : sub->must_unwind)
 			return true;
+	}
 	return false;
 }
 
-/* What a subprog is left for may be found after its callers were unwound: look at them again */
-void bpf_pads_must_unwind(struct bpf_verifier_env *env)
+/*
+ * Compute 'must_unwind' and 'must_cancel' of the subprogs again from the records of their calls:
+ * the main pass can find a site in a callee after it has cancelled the callers. Callees come first,
+ * and callx and a cycle of calls need more rounds.
+ */
+int bpf_pads_must_unwind(struct bpf_verifier_env *env)
 {
 	struct bpf_subprog_info *sub;
 	const struct bpf_pad_plan *plan;
-	bool changed;
-	int i, s;
+	bool changed, must, must_cancel;
+	int i, k, err;
 
 	do {
 		changed = false;
-		for (s = 0; s < env->subprog_cnt; s++) {
-			sub = &env->subprog_info[s];
-			for (i = sub->start; i < sub[1].start && !sub->must_unwind; i++) {
-				plan = bpf_pad_plan(&env->insn_aux_data[i], BPF_SITE_CALL);
-				sub->must_unwind = plan && bpf_pad_must_unwind(env, plan);
-				changed |= sub->must_unwind;
+		err = bpf_add_cost_and_check(env, env->prog->len, BPF_COST_SCAN);
+		if (err)
+			return err;
+		for (k = 0; k < env->subprog_cnt; k++) {
+			sub = &env->subprog_info[env->subprog_topo_order[k]];
+			must = sub->must_unwind;
+			must_cancel = sub->must_cancel;
+			for (i = sub->start; i < sub[1].start && !(must && must_cancel); i++) {
+				for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
+					if (!bpf_site_is_call(plan->kind) ||
+					    !bpf_pad_must_unwind(env, plan))
+						continue;
+					if (bpf_site_is_cancel(plan->kind))
+						must_cancel = true;
+					else
+						must = true;
+				}
 			}
+			changed |= must != sub->must_unwind || must_cancel != sub->must_cancel;
+			sub->must_unwind = must;
+			sub->must_cancel = must_cancel;
 		}
 	} while (changed);
+	return 0;
 }
 
 static const char * const site_kind[] = {
@@ -2450,24 +2510,36 @@ static const char * const site_kind[] = {
 	[BPF_SITE_FAULT]		= "arena access",
 	[BPF_SITE_THROW]		= "bpf_throw",
 	[BPF_SITE_MAY_GOTO]		= "may_goto of the program",
+	[BPF_SITE_CANCEL_CALL]		= "call",
 };
 
-/* The program has unwind_exit in the subprog. No site: a bit that follows those of the kinds. */
-#define LEFT_AT_UNWIND_EXIT	BIT(BPF_SITE_MAY_GOTO + 1)
+/* A bit of 'left_at' that is no kind of site: the subprog has an unwind_exit of the program */
+#define LEFT_AT_UNWIND_EXIT	BIT(15)
+
+/*
+ * Returns the bits of @kinds, 'left_at' of a callee, that count at the call of @plan: the sites of
+ * a cancellation, or LEFT_AT_UNWIND_EXIT if the record is for the program's own unwinding
+ */
+static u16 kinds_of_plan(const struct bpf_pad_plan *plan, u16 kinds)
+{
+	return plan->kind == BPF_SITE_CANCEL_CALL ? kinds & ~LEFT_AT_UNWIND_EXIT
+						  : kinds & LEFT_AT_UNWIND_EXIT;
+}
 
 /*
- * At which kinds of site does the program leave each subprog? At its own, and at those of what
- * comes back to its calls. Bits by enum bpf_site_kind in 'left_at'. The main pass notes them as
- * the states leave, see bpf_pad_note_left(). This is what is left of that when the pass is over.
+ * Compute 'left_at' of each subprog: the kinds of site at which the program leaves it, in the
+ * subprog itself and in the callees that come back to its calls, as bits by enum bpf_site_kind. The
+ * main pass records them as states leave, see bpf_pad_note_left(). This computes them again from
+ * the sites that the program keeps. Callees come first, as in bpf_pads_must_unwind().
  */
-static void sites_of_subprogs(struct bpf_verifier_env *env)
+static int sites_of_subprogs(struct bpf_verifier_env *env)
 {
 	const struct bpf_insn_aux_data *aux = env->insn_aux_data;
 	const struct bpf_pad_plan *plan;
 	struct bpf_subprog_info *sub;
+	int i, k, s, c, err;
 	bool changed;
-	int i, s, c;
-	u8 kinds;
+	u16 kinds;
 
 	for (s = 0; s < env->subprog_cnt; s++) {
 		sub = &env->subprog_info[s];
@@ -2475,8 +2547,11 @@ static void sites_of_subprogs(struct bpf_verifier_env *env)
 	}
 	do {
 		changed = false;
-		for (s = 0; s < env->subprog_cnt; s++) {
-			sub = &env->subprog_info[s];
+		err = bpf_add_cost_and_check(env, env->prog->len, BPF_COST_SCAN);
+		if (err)
+			return err;
+		for (k = 0; k < env->subprog_cnt; k++) {
+			sub = &env->subprog_info[env->subprog_topo_order[k]];
 			kinds = sub->left_at;
 			for (i = sub->start; i < sub[1].start; i++) {
 				if (aux[i].loop_guard)
@@ -2486,27 +2561,29 @@ static void sites_of_subprogs(struct bpf_verifier_env *env)
 				for (plan = aux[i].pad_plans; plan; plan = plan->next) {
 					if (!plan->used)
 						continue;
-					if (plan->kind != BPF_SITE_CALL) {
+					if (!bpf_site_is_call(plan->kind)) {
 						kinds |= BIT(plan->kind);
 						continue;
 					}
 					bpf_pad_for_each_callee(plan, c)
-						kinds |= env->subprog_info[c].left_at;
+						kinds |= kinds_of_plan(plan,
+								       env->subprog_info[c].left_at);
 				}
 			}
 			changed |= kinds != sub->left_at;
 			sub->left_at = kinds;
 		}
 	} while (changed);
+	return 0;
 }
 
 /*
  * Returns the kinds of site at which the callees that came back to the call of @plan leave. The
  * main pass asks before sites_of_subprogs() has run, so the program's unwind_exit is added here.
  */
-static u8 sites_below(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
+static u16 sites_below(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
 {
-	u8 kinds = 0;
+	u16 kinds = 0;
 	int s;
 
 	bpf_pad_for_each_callee(plan, s) {
@@ -2514,7 +2591,7 @@ static u8 sites_below(struct bpf_verifier_env *env, const struct bpf_pad_plan *p
 		if (env->subprog_info[s].can_unwind)
 			kinds |= LEFT_AT_UNWIND_EXIT;
 	}
-	return kinds;
+	return kinds_of_plan(plan, kinds);
 }
 
 /*
@@ -2523,10 +2600,10 @@ static u8 sites_below(struct bpf_verifier_env *env, const struct bpf_pad_plan *p
  */
 static void print_sites_below(struct bpf_verifier_env *env, int i, const struct bpf_pad_plan *plan)
 {
-	u8 kinds;
+	u16 kinds;
 	int k;
 
-	if (plan->kind != BPF_SITE_CALL)
+	if (!bpf_site_is_call(plan->kind))
 		return;
 	kinds = sites_below(env, plan);
 	verbose(env, "what the call at %d calls is left at:", i);
@@ -3167,7 +3244,9 @@ static void print_plan(struct bpf_verifier_env *env, int i, const struct bpf_pad
 	};
 	int j;
 
-	verbose(env, "landing pad of %s at %d: ", site_kind[plan->kind], i);
+	/* a call has one for what the kernel unwinds, and one for unwind_exit of the program */
+	verbose(env, "landing pad of %s at %d%s: ", site_kind[plan->kind], i,
+		plan->kind == BPF_SITE_CALL ? " for unwind_exit" : "");
 	for (j = plan->nr_ents - 1; !plan->conflict && j >= 0; j--)
 		print_ent(env, &plan->ents[j]);
 	if (plan->conflict)
@@ -3218,7 +3297,7 @@ void bpf_pad_log(struct bpf_verifier_env *env, int insn_idx, const struct bpf_pa
 void bpf_pad_note_left(struct bpf_verifier_env *env, struct bpf_subprog_info *sub,
 		       const struct bpf_pad_plan *plan, enum bpf_site_kind kind)
 {
-	sub->left_at |= kind == BPF_SITE_CALL ? sites_below(env, plan) : BIT(kind);
+	sub->left_at |= bpf_site_is_call(kind) ? sites_below(env, plan) : BIT(kind);
 }
 
 /* Did bpf_pad_skip_faults() walk @sub, and has no call in or below it got a new callee since? */
@@ -3244,7 +3323,7 @@ int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan
 	unsigned long *todo, *done;
 	bool walked = true;
 
-	if (verifier_bug_if(plan->kind != BPF_SITE_CALL, env,
+	if (verifier_bug_if(!bpf_site_is_call(plan->kind), env,
 			    "a site that is no call has a frame that cannot unwind"))
 		return -EFAULT;
 	/*
@@ -3277,12 +3356,11 @@ int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan
 		env->faults_late |= !sub->stuck;
 		/* the log names the call at @insn_idx also for a subprog further down */
 		bpf_subprog_set_stuck(sub, BPF_STUCK_CAME_BACK, insn_idx);
-		for (i = sub->start; i < sub[1].start; i++) {
-			plan = bpf_pad_plan(&aux[i], BPF_SITE_CALL);
-			if (plan)
-				bpf_pad_for_each_callee(plan, c)
-					__set_bit(c, todo);
-		}
+		for (i = sub->start; i < sub[1].start; i++)
+			for (plan = aux[i].pad_plans; plan; plan = plan->next)
+				if (bpf_site_is_call(plan->kind))
+					bpf_pad_for_each_callee(plan, c)
+						__set_bit(c, todo);
 	}
 	/* a walk that got to its end has all that is below what it walked */
 	if (!err)
@@ -3295,18 +3373,20 @@ int bpf_pad_skip_faults(struct bpf_verifier_env *env, const struct bpf_pad_plan
 
 /*
  * The pads of @sub keep the value over their calls in a hidden word of the frame, below the
- * hidden slots. Nothing else writes it. Returns the reason of a conflict.
+ * hidden slots. Nothing else writes it. A subprog whose pads pass on R2 has a second word above
+ * it, see bpf_pad_passes_r2(). Returns the reason of a conflict.
  */
 static int take_value_word(struct bpf_verifier_env *env, struct bpf_subprog_info *sub)
 {
+	int words = 1 + bpf_pad_passes_r2(env, sub - env->subprog_info, BPF_SITE_CALL);
 	int err;
 
 	if (sub->value_off)
 		return 0;
-	sub->hidden_words++;
+	sub->hidden_words += words;
 	err = bpf_hidden_slots_fit(env);
 	if (err <= 0) {
-		sub->hidden_words--;
+		sub->hidden_words -= words;
 		return err ?: BPF_CONFLICT_NO_ROOM;
 	}
 	sub->value_off = -(int)bpf_stack_depth_with_slots(sub);
@@ -3343,8 +3423,9 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 	struct bpf_pad_plan *plan;
 	int i, s, err;
 
-	bpf_pads_must_unwind(env);
-	sites_of_subprogs(env);
+	err = bpf_pads_must_unwind(env) ?: sites_of_subprogs(env);
+	if (err)
+		return err;
 	/* sort the releases first: hidden slots are inserted into that order */
 	for (i = 0; i < env->prog->len; i++) {
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next) {
@@ -3363,8 +3444,9 @@ int bpf_pads_settle(struct bpf_verifier_env *env)
 			if (!plan->used)
 				continue;
 			err = settle_plan(env, plan);
-			if (!err && plan_saves_value(env, plan))
-				err = take_value_word(env, bpf_find_containing_subprog(env, i));
+			sub = bpf_find_containing_subprog(env, i);
+			if (!err && plan_saves_value(env, plan, sub - env->subprog_info))
+				err = take_value_word(env, sub);
 			if (err < 0)
 				return err;
 			plan->conflict = err;
@@ -3451,11 +3533,13 @@ static bool left_at_insn(const struct bpf_insn_aux_data *aux)
 }
 
 /*
- * The landing pad of the call of @plan has a conflict, and that is an error: what the call calls
- * is unwound. Where that is at may_goto that the verifier adds, it depends on the
- * values that got to the loop: may_goto is there because a state went around without a trip
- * count. A function is verified for its calls together, and two calls of which each has a trip
- * count can make such a state between them:
+ * The pad of @plan, the record of a site at @insn_idx, cannot be generated, and that is an error of
+ * the pass. Mark what can make the next pass succeed.
+ *
+ * The callees that were cancelled at the call are marked for note_causes_below(). A function is
+ * verified once for several of its calls, and two calls that each give a loop a trip count can be
+ * joined into a state that gives it none. The loop then gets a may_goto, and the calls become
+ * sites:
  *
  *	static long count(long step, long end)		count(1, 1000000);
  *	{						count(-1, -999993);
@@ -3486,11 +3570,12 @@ static void note_causes(struct bpf_verifier_env *env, int insn_idx, const struct
 	/* what try_more() in verifier.c is for, see 'ref_conflict' */
 	env->ref_conflict |= conflict_of_ref(env, plan) ||
 			     plan->conflict == BPF_CONFLICT_NO_RELEASE;
-	if (plan->kind == BPF_SITE_CALL && conflict_of_ref(env, plan)) {
+	if ((plan->kind == BPF_SITE_CALL || plan->kind == BPF_SITE_CANCEL_CALL) &&
+	    conflict_of_ref(env, plan)) {
 		bpf_pad_for_each_callee(plan, s)
 			sub[s].asks_args |= sub[s].releases_args;
 	}
-	if (plan->kind != BPF_SITE_CALL)
+	if (plan->kind != BPF_SITE_CANCEL_CALL)
 		return;
 	bpf_pad_for_each_callee(plan, s)
 		sub[s].below_conflict = true;
@@ -3536,7 +3621,7 @@ static void note_causes_below(struct bpf_verifier_env *env)
 			break;
 		for (i = sub[s].start; i < sub[s + 1].start; i++) {
 			for (below = aux[i].pad_plans; below; below = below->next) {
-				if (below->kind != BPF_SITE_CALL || !below->visited)
+				if (below->kind != BPF_SITE_CANCEL_CALL || !below->visited)
 					continue;
 				/*
 				 * The frame is left at this call, whatever what it calls
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index ed73f660d5ce..3cade295dd8d 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -3414,11 +3414,13 @@ static bool is_indirect_call(const struct bpf_insn *insn)
 static int subprog_cannot_unwind(struct bpf_verifier_env *env, int subprog)
 {
 	struct bpf_subprog_info *sub = &env->subprog_info[subprog];
-	bool did_unwind = sub->did_unwind && sub->bail_unwinds;
+	bool did_unwind = (sub->did_unwind || sub->did_cancel) && sub->bail_unwinds;
+	int err;
 
-	if (did_unwind)
-		bpf_pads_must_unwind(env);
-	if (did_unwind && sub->must_unwind) {
+	err = did_unwind ? bpf_pads_must_unwind(env) : 0;
+	if (err)
+		return err;
+	if (did_unwind && (sub->must_unwind || sub->must_cancel)) {
 		verbose(env, "callback cannot unwind at insn %d: %s() does\n",
 			env->insn_idx, bpf_subprog_name(env, subprog));
 		return -EINVAL;
@@ -3430,45 +3432,95 @@ static int subprog_cannot_unwind(struct bpf_verifier_env *env, int subprog)
 	return 0;
 }
 
-static bool callee_did_unwind(struct bpf_verifier_env *env, int insn_idx)
+/*
+ * Did a callee of an indirect call of @caller leave with cancel_exit (@kernel) or with unwind_exit?
+ * Only the callees that the pass has recorded so far are known.
+ */
+static bool callx_did_unwind(struct bpf_verifier_env *env, const struct bpf_subprog_info *caller,
+			     bool kernel)
 {
-	const struct bpf_insn *insn = &env->prog->insnsi[insn_idx];
-	struct bpf_subprog_info *si = env->subprog_info;
+	const struct bpf_subprog_info *sub;
 	u32 e;
 
-	if (bpf_pseudo_call(insn))
-		return si[bpf_find_subprog(env, insn_idx + insn->imm + 1)].did_unwind;
-	if (!is_indirect_call(insn))
-		return false;
-	/* the edges that the pass has so far */
-	for (e = bpf_find_containing_subprog(env, insn_idx)->callx_edge; e;
-	     e = env->callx_edges[e - 1].next)
-		if (si[env->callx_edges[e - 1].callee].did_unwind)
+	for (e = caller->callx_edge; e; e = env->callx_edges[e - 1].next) {
+		sub = &env->subprog_info[env->callx_edges[e - 1].callee];
+		if (kernel ? sub->did_cancel : sub->did_unwind)
 			return true;
+	}
 	return false;
 }
 
 /*
- * A subprog unwinds. What calls it without unwind_goto is unwound in turn, and so on. The callers
- * of a global subprog among them have to know, see unwind_frame(): one more round will do for all.
+ * Pass did_unwind and did_cancel on from callees to callers. A caller unwinds in turn if it has no
+ * unwind_goto after the call. A cancellation goes through every caller, because it never takes an
+ * unwind_goto of the program. All callers are marked at once, so a chain of global subprogs costs
+ * one more pass and not one per subprog, see unwind_frame().
  */
-static void mark_unwind_above(struct bpf_verifier_env *env)
+static int mark_unwind_above(struct bpf_verifier_env *env)
 {
+	bool changed, unwinds, cancels, did, did_cancel, xdid, xdid_cancel, asked;
+	struct bpf_subprog_info *si = env->subprog_info, *caller;
 	const struct bpf_insn *insn = env->prog->insnsi;
-	struct bpf_subprog_info *caller;
-	bool changed;
-	int i;
+	/* the first insns of the subprogs with did_unwind, and of those with did_cancel */
+	unsigned long *starts, *cancel_starts;
+	int i, k, err = 0;
 
+	starts = bitmap_zalloc(env->prog->len, BPF_VERIFIER_GFP);
+	cancel_starts = bitmap_zalloc(env->prog->len, BPF_VERIFIER_GFP);
+	if (!starts || !cancel_starts) {
+		err = -ENOMEM;
+		goto out;
+	}
+	for (k = 0; k < env->subprog_cnt; k++) {
+		if (si[k].did_unwind)
+			__set_bit(si[k].start, starts);
+		if (si[k].did_cancel)
+			__set_bit(si[k].start, cancel_starts);
+	}
 	do {
 		changed = false;
-		for (i = 0; i < env->prog->len; i++) {
-			if (!callee_did_unwind(env, i) || bpf_is_unwind_goto(&insn[i + 1]))
+		err = bpf_add_cost_and_check(env, env->prog->len + env->callx_index.cnt,
+					     BPF_COST_SCAN);
+		if (err)
+			break;
+		for (k = 0; k < env->subprog_cnt; k++) {
+			caller = &si[env->subprog_topo_order[k]];
+			unwinds = caller->did_unwind;
+			cancels = caller->did_cancel;
+			xdid = xdid_cancel = asked = false;
+			for (i = caller->start; i < caller[1].start && !(unwinds && cancels); i++) {
+				if (bpf_pseudo_call(&insn[i])) {
+					did = test_bit(i + insn[i].imm + 1, starts);
+					did_cancel = test_bit(i + insn[i].imm + 1, cancel_starts);
+				} else if (is_indirect_call(&insn[i])) {
+					if (!asked) {
+						xdid = callx_did_unwind(env, caller, false);
+						xdid_cancel = callx_did_unwind(env, caller, true);
+						asked = true;
+					}
+					did = xdid;
+					did_cancel = xdid_cancel;
+				} else {
+					continue;
+				}
+				unwinds |= did && !bpf_is_unwind_goto(&insn[i + 1]);
+				cancels |= did_cancel;
+			}
+			if (unwinds == caller->did_unwind && cancels == caller->did_cancel)
 				continue;
-			caller = bpf_find_containing_subprog(env, i);
-			changed |= !caller->did_unwind;
-			caller->did_unwind = true;
+			changed = true;
+			caller->did_unwind = unwinds;
+			caller->did_cancel = cancels;
+			if (unwinds)
+				__set_bit(caller->start, starts);
+			if (cancels)
+				__set_bit(caller->start, cancel_starts);
 		}
 	} while (changed);
+out:
+	bitmap_free(starts);
+	bitmap_free(cancel_starts);
+	return err;
 }
 
 /*
@@ -3511,7 +3563,7 @@ static int expect_may_goto_unwinds(struct bpf_verifier_env *env)
 		}
 	} while (changed);
 	for_each_set_bit(s, soft, cnt)
-		si[s].did_unwind |= si[s].bail_unwinds && bpf_subprog_is_global(env, s);
+		si[s].did_cancel |= si[s].bail_unwinds && bpf_subprog_is_global(env, s);
 	bitmap_free(soft);
 	return err;
 }
@@ -6231,14 +6283,16 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
 				      !bpf_prog_is_offloaded(env->prog->aux) && bpf_may_unwind(env) &&
 				      (cg.marks[s] & CALLED));
 		si[s].bail_unwinds_at_first = si[s].bail_unwinds;
+		/* An unwind_exit insn makes these certain. The main pass finds the cancel bits. */
 		si[s].must_unwind = si[s].unwinds_for_sure = si[s].can_unwind;
+		si[s].must_cancel = si[s].cancels_for_sure = false;
 		/*
-		 * The callers of a global subprog are verified ahead of it, see unwind_frame().
-		 * Where there is an arena expect it to unwind, that saves a pass.
+		 * The callers of a global subprog are verified before it. In a program with an
+		 * arena expect the subprog to be cancelled, which saves starting the pass again.
 		 */
-		si[s].did_unwind = si[s].can_unwind ||
-				   (env->prog->aux->arena && si[s].bail_unwinds &&
-				    bpf_subprog_is_global(env, s));
+		si[s].did_unwind = si[s].can_unwind;
+		si[s].did_cancel = env->prog->aux->arena && si[s].bail_unwinds &&
+				   bpf_subprog_is_global(env, s);
 	}
 
 	for (s = 0; s < cnt; s++) {
@@ -12071,7 +12125,9 @@ static int exit_func_on_its_own(struct bpf_verifier_env *env, int exit_idx)
 
 	hide_returned_stack_ptrs(env, bpf_ret_reg_pair(env, callee->subprogno) ? 2 : 1,
 				 callee->regs);
-	state->unwound |= bpf_is_unwind_exit(&env->prog->insnsi[env->insn_idx]);
+	/* unwind_frame() has already marked a state that it brings here. */
+	if (!state->unwound && bpf_is_unwind_exit(&env->prog->insnsi[env->insn_idx]))
+		state->unwound = BPF_UNWOUND;
 
 	/* Invalidate callee-local dynptrs and their slices before the frame goes away. */
 	err = destroy_dynptrs_in_stack_slots(env, callee, 0,
@@ -12088,15 +12144,18 @@ static int exit_func_on_its_own(struct bpf_verifier_env *env, int exit_idx)
 }
 
 /*
- * @callee was left with unwind_exit and comes back to the call at @call_idx. From there the program
- * goes to unwind_goto that follows the call. If it has none the verifier adds it, see
- * check_unwound_arrival().
+ * @callee did not return to the call at @call_idx: it left with unwind_exit, or with cancel_exit if
+ * @kernel. Record @callee at the site that the call becomes, see check_unwound_arrival(). There is
+ * no site if @callee left with unwind_exit and the program has an unwind_goto after the call.
  */
-static int check_unwound_return(struct bpf_verifier_env *env, int call_idx, int callee)
+static int check_unwound_return(struct bpf_verifier_env *env, int call_idx, int callee,
+				bool kernel)
 {
+	if (kernel)
+		return bpf_pad_note_callee(env, call_idx, callee, BPF_SITE_CANCEL_CALL);
 	if (bpf_is_unwind_goto(&env->prog->insnsi[call_idx + 1]))
 		return 0;
-	return bpf_pad_note_callee(env, call_idx, callee);
+	return bpf_pad_note_callee(env, call_idx, callee, BPF_SITE_CALL);
 }
 
 static void mark_ptr_or_null_regs(struct bpf_verifier_state *vstate, u32 regno, bool is_null);
@@ -12159,7 +12218,8 @@ int bpf_flow_return(struct bpf_verifier_env *env, struct bpf_verifier_state *cal
 		return BPF_EXIT_NEEDS_CALLER;
 	}
 	if (exit->unwound) {
-		err = check_unwound_return(env, call_idx, callee->subprogno);
+		err = check_unwound_return(env, call_idx, callee->subprogno,
+					   bpf_unwound_cancelled(exit->unwound));
 		if (err)
 			return err;
 	}
@@ -12413,18 +12473,24 @@ static int check_func_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
 			}
 		}
 
-		/* No state comes out of a global subprog, see unwind_frame() */
-		if (env->subprog_info[subprog].did_unwind &&
-		    env->subprog_info[subprog].bail_unwinds) {
+		/*
+		 * No state comes back from a global subprog. Push one for each way in which it is
+		 * known to leave without returning: with unwind_exit and with cancel_exit.
+		 */
+		for (i = 0; i < 2; i++) {
+			const struct bpf_subprog_info *sub = &env->subprog_info[subprog];
 			struct bpf_verifier_state *branch;
+			bool kernel = i;
 
-			err = check_unwound_return(env, *insn_idx, subprog);
+			if (!(kernel ? sub->did_cancel : sub->did_unwind) || !sub->bail_unwinds)
+				continue;
+			err = check_unwound_return(env, *insn_idx, subprog, kernel);
 			if (err)
 				return err;
 			branch = push_stack(env, *insn_idx + 1, *insn_idx, false);
 			if (IS_ERR(branch))
 				return PTR_ERR(branch);
-			branch->unwound = true;
+			branch->unwound = bpf_unwound_mark(kernel, false);
 			/* R0 has the value of the unwinding, also after a void function. */
 			if (env->has_throw)
 				mark_reg_unknown(env, branch->frame[branch->curframe]->regs,
@@ -12918,18 +12984,13 @@ static int prepare_func_exit(struct bpf_verifier_env *env, int *insn_idx)
 	caller = state->frame[state->curframe - 1];
 	unwinds = bpf_is_unwind_exit(&env->prog->insnsi[*insn_idx]) || state->unwound;
 	if (unwinds) {
-		/*
-		 * A callback returns into the helper that called it, and to the
-		 * pad of the helper when the helper has one. check_cb_unwind()
-		 * has seen to that. From there the helper leaves right away to
-		 * the unwind_goto after its call, with the r0 of the callback
-		 * as it is: the pad gets its state, as the pad after a subprog
-		 * call does.
-		 */
-		err = check_unwound_return(env, callee->callsite, callee->subprogno);
+		/* unwind_frame() has already marked a state that it brings here. */
+		bool kernel = bpf_unwound_cancelled(state->unwound);
+
+		err = check_unwound_return(env, callee->callsite, callee->subprogno, kernel);
 		if (err)
 			return err;
-		state->unwound = callee->in_callback_fn ? BPF_UNWOUND_CB : BPF_UNWOUND;
+		state->unwound = bpf_unwound_mark(kernel, callee->in_callback_fn);
 	}
 	bpf_pad_note_return(env, state, caller, callee->callsite,
 			    !unwinds && !callee->in_callback_fn);
@@ -19892,6 +19953,10 @@ static int check_cond_jmp_op(struct bpf_verifier_env *env,
 	if (bpf_is_unwind_goto(insn)) {
 		if (!env->cur_state->unwound)
 			return 0;
+		/* what the kernel unwinds does not get here, see check_unwound_arrival() */
+		if (verifier_bug_if(env->cur_state->unwound != BPF_UNWOUND, env,
+				    "unwind_goto at insn %d is taken for cancel_exit", *insn_idx))
+			return -EFAULT;
 		env->cur_state->unwound = false;
 		*insn_idx += insn->off;
 		return 0;
@@ -21865,6 +21930,19 @@ int bpf_flow_start_leftover(struct bpf_verifier_env *env)
 	return enter_callback(env, false, NULL);
 }
 
+/*
+ * @st came back from a call unwound and is at the insn behind the call. It does not go on there:
+ * the frame is unwound in turn, at the call, see check_unwound_arrival(). What the kernel unwound
+ * always, whatever the insn is. What left with unwind_exit of the program unless the program has
+ * unwind_goto there, which is a jump for it.
+ */
+static bool unwound_in_turn(const struct bpf_verifier_env *env, const struct bpf_verifier_state *st)
+{
+	if (st->unwound == BPF_CANCELLED)
+		return true;
+	return st->unwound == BPF_UNWOUND && !bpf_is_unwind_goto(&env->prog->insnsi[env->insn_idx]);
+}
+
 /*
  * The current state gets to env->insn_idx. Leave the loops that the insn is not in. Enter
  * the loops that it is in. Returns 1 if the state ends here.
@@ -21882,9 +21960,8 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
 	if (infeasible_state_ends(env))
 		return 1;
 
-	/* what comes back from a call with unwind_exit goes to a landing pad, not to the insn */
-	if (env->cur_state->unwound == BPF_UNWOUND &&
-	    !bpf_is_unwind_goto(&env->prog->insnsi[env->insn_idx]))
+	/* The state does not run this insn: its frame leaves at the call before it. */
+	if (unwound_in_turn(env, env->cur_state))
 		return 0;
 
 	/* The callback came back to the helper that calls it, in the same trip. */
@@ -21928,14 +22005,13 @@ int bpf_flow_loop_enter(struct bpf_verifier_env *env, struct bpf_loop **backedge
  *	lsm, the hook returns an errno		-EPERM, 0 lets the operation go on
  *	the range is [1, 1]			1, hooks that cannot refuse
  *
- * Each is a value that check_return_code() lets the program return: no state is checked there with
- * it, see unwind_frame().
+ * Each is a value that check_return_code() accepts. It has to be, because no state is checked with
+ * it. An extension returns the value for the type of the program that it extends. If the program
+ * has an exception callback, the callback gets the value and chooses what the program returns.
+ *
  * Two values can be wrong in a way that is not known at load time: a cls_bpf classifier that is not
- * in direct-action mode takes 2 for a class, a stream parser of sk_skb takes 0 for a message that
- * is not complete.
- * An extension returns into the program that it extends, with the value of that program.
- * A subprog is left with the same value: its callers may pass it on, see bpf_site_has_value().
- * The exception callback gets it and decides. A landing pad that the program has can replace it.
+ * in direct-action mode takes 2 for a class, and a stream parser of sk_skb takes 0 for a message
+ * that is not complete.
  */
 int bpf_cancelled_retval(struct bpf_verifier_env *env)
 {
@@ -22043,7 +22119,7 @@ static void stuck_frame_calls(struct bpf_verifier_env *env, int subprog)
 		return;
 	}
 	env->faults_late |= sub->soft_unwinds || sub->made_calls ||
-			    (sub->did_unwind && sub->bail_unwinds);
+			    ((sub->did_unwind || sub->did_cancel) && sub->bail_unwinds);
 	bpf_subprog_set_stuck(sub, BPF_STUCK_CALLED, env->insn_idx);
 }
 
@@ -22278,11 +22354,10 @@ static int release_frame_resources(struct bpf_verifier_env *env, const struct bp
 }
 
 /*
- * Does the program have the site of @plan at @insn_idx for sure? Pass 0 takes the edge of may_goto
- * in every loop that nothing stops, a later pass in every loop that had no trip count before, and
- * a loop that turns out to have a trip count gets no may_goto, see bpf_flow_drop_guards() and
- * bpf_flow_guard_is_guess(). A call is a site only if a callee is left at one.
- * bpf_pads_settle() knows them all. Until then a conflict at a site that may go is no error.
+ * Is it certain that the program keeps the site of @plan at @insn_idx? A pass takes the edge of
+ * may_goto also in a loop that turns out to have a trip count and gets no may_goto, and a call is
+ * a site only as long as a callee leaves at one. Until bpf_pads_settle() knows all sites, a
+ * missing landing pad is an error only at a site that is certain.
  */
 static bool site_is_certain(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan,
 			    int insn_idx)
@@ -22297,32 +22372,28 @@ static bool site_is_certain(struct bpf_verifier_env *env, const struct bpf_pad_p
 			if (env->subprog_info[s].unwinds_for_sure)
 				return true;
 		return false;
+	case BPF_SITE_CANCEL_CALL:
+		bpf_pad_for_each_callee(plan, s)
+			if (env->subprog_info[s].cancels_for_sure)
+				return true;
+		return false;
 	default:
 		return true;
 	}
 }
 
 /*
- * The current frame of @st is left at @insn_idx, a site of @kind. The program has no code for
- * that: the verifier emits a landing pad after the main pass, see kernel/bpf/pads.c. No insn
- * stands for it in the main pass. @st visits the plan of the site, which notes what the pad has to
- * do. Then what the pad does to a state is done to @st: the releases, see
- * release_frame_resources(), the value in place of the result, then unwind_exit, or exit in a frame
- * that the kernel called. What is left of @st goes where the frame returns to, through the
- * worklist like every other state. @st is taken.
- * The value was checked where it was made, see check_unwound_value(): on the way it is joined and
- * widened like any other number, and what comes out of a global subprog is not known.
+ * The current frame of @st leaves at @insn_idx, a site of @kind, and @st is consumed. No insn
+ * stands for the landing pad in the main pass: the verifier generates it afterwards, see
+ * kernel/bpf/pads.c. So record what the frame holds, see bpf_pad_visit(), and do to @st what the
+ * pad will do: release what the frame holds, put the value of the cancellation into R0 and leave
+ * the frame as an exit does, marked as cancelled. At BPF_SITE_CALL the program unwinds instead:
+ * the pad ends in unwind_exit and can pass R0 on, see bpf_pad_passes_on().
  *
- * With a conflict there is no pad: the site is an unproven insn in @st, which ends here. The pass
- * goes on, and a pass that keeps more apart may have no such state.
- * A frame that cannot unwind is a conflict. At an access to arena check_arena_site() saw to both,
- * and at may_goto of the program check_may_goto_site() saw to it: the access is skipped there,
- * the jump is taken. At a call in such a frame that is no error if what comes back to the call
- * was left at such sites only: @st is dropped, and what came back is stuck from now on, see
- * stuck_frame_calls() and bpf_pad_skip_faults().
- * Nor is a conflict an error at a site that the program may not have in the end, see
- * site_is_certain(): @st is dropped, the plan keeps the conflict, and bpf_pads_settle() makes it
- * an error of the pass if the site is still there.
+ * If the verifier cannot generate the pad, @st ends here. That is an error of the pass, recorded
+ * as an unproven insn, only at a site that the program is certain to keep, see site_is_certain().
+ * Otherwise bpf_pads_settle() raises it if the site is still there. A call in a frame that cannot
+ * be cancelled is no error if its callees can skip their sites, see bpf_pad_skip_faults().
  */
 static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state *st, int insn_idx,
 			enum bpf_site_kind kind)
@@ -22331,6 +22402,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	struct bpf_subprog_info *sub = &env->subprog_info[frame->subprogno];
 	struct bpf_verifier_state *cur = env->cur_state;
 	int cur_idx = env->insn_idx, err = 0;
+	bool kernel = bpf_site_is_cancel(kind), passes_on, late;
 	struct bpf_pad_plan *plan = NULL;
 	bool print_state, certain = true, stuck;
 	enum bpf_pad_conflict conflict;
@@ -22338,6 +22410,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 
 	env->cur_state = st;
 	env->insn_idx = insn_idx;
+	passes_on = bpf_pad_passes_on(env, frame->subprogno, kind);
 	if (kind != BPF_SITE_FAULT) {
 		/* Keep the suspects for an error that only bpf_pads_settle() raises. */
 		env->insn_aux_data[insn_idx].suspect_loops |= st->suspect_loops;
@@ -22352,7 +22425,9 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		 */
 		if (conflict && (!plan->conflict || !bpf_pad_must_unwind(env, plan)))
 			plan->conflict = conflict;
-		if (!plan->conflict && bpf_site_has_value(env, kind) &&
+		/* The value becomes the return value of the program, so it has to be a scalar. */
+		if (!plan->conflict && !passes_on &&
+		    bpf_site_has_value(env, frame->subprogno, kind) &&
 		    frame->regs[bpf_site_value_reg(kind)].type != SCALAR_VALUE)
 			plan->conflict = BPF_CONFLICT_NO_VALUE;
 		certain = site_is_certain(env, plan, insn_idx);
@@ -22375,7 +22450,7 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 		 * The frame of the call cannot be cancelled, and its callees were cancelled only at
 		 * sites that can be skipped. Mark them 'stuck', which stuck_frame_calls() missed.
 		 */
-		if (stuck && kind == BPF_SITE_CALL && !bpf_pad_must_unwind(env, plan))
+		if (stuck && bpf_site_is_call(kind) && !bpf_pad_must_unwind(env, plan))
 			err = bpf_pad_skip_faults(env, plan, insn_idx);
 		if (plan->conflict)
 			goto out;
@@ -22385,35 +22460,55 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 	err = release_frame_resources(env, bpf_pad_plan(&env->insn_aux_data[insn_idx], kind));
 	if (err)
 		goto out;
-	if (!bpf_site_has_value(env, kind)) {
+	if (passes_on) {
+		/* R0 stays as the callee left it, unless a release invalidated it. */
+	} else if (!bpf_site_has_value(env, frame->subprogno, kind)) {
 		bpf_mark_reg_known_scalar(&frame->regs[BPF_REG_0], bpf_cancelled_retval(env));
 		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
 	} else if (bpf_site_value_reg(kind) != BPF_REG_0) {
 		frame->regs[BPF_REG_0] = frame->regs[bpf_site_value_reg(kind)];
 		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_0));
 	}
-	if (bpf_ret_reg_pair(env, frame->subprogno))
-		__mark_reg_const_zero(&frame->regs[BPF_REG_2]);
-	bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_2));
+	/* A pad that does not pass R2 on clears it. R2 matters only for a returned pair. */
+	if (!bpf_pad_passes_r2(env, frame->subprogno, kind)) {
+		if (bpf_ret_reg_pair(env, frame->subprogno))
+			__mark_reg_const_zero(&frame->regs[BPF_REG_2]);
+		bpf_equations_forget_xreg(env, st, bpf_xreg(st->curframe, BPF_REG_2));
+	}
 
-	st->unwound = sub->bail_unwinds && !frame_is_top(st);
+	st->unwound = 0;
+	if (sub->bail_unwinds && !frame_is_top(st))
+		st->unwound = bpf_unwound_mark(kernel, false);
 	/*
 	 * The callers of a global subprog were verified before it. Mark them, and start the pass
 	 * again if the subprog still unwinds when the pass ends, see settle_late_unwinds().
 	 */
-	if (st->unwound && !sub->did_unwind && bpf_subprog_is_global(env, frame->subprogno)) {
+	late = st->unwound && bpf_subprog_is_global(env, frame->subprogno) &&
+	       !(kernel ? sub->did_cancel : sub->did_unwind);
+	if (st->unwound && kernel)
+		sub->did_cancel = true;
+	else if (st->unwound)
 		sub->did_unwind = true;
-		mark_unwind_above(env);
+	if (late) {
+		err = mark_unwind_above(env);
+		if (err)
+			goto out;
 		env->pads_late = true;
 	}
-	sub->did_unwind |= st->unwound;
 	if (st->unwound)
 		bpf_pad_note_left(env, sub, plan, kind);
-	sub->must_unwind |= st->unwound && plan && bpf_pad_must_unwind(env, plan);
-	sub->unwinds_for_sure |= st->unwound && certain;
+	/* Recorded per way of leaving: a caller asks about cancel_exit or about unwind_exit. */
+	if (st->unwound && kernel) {
+		sub->must_cancel |= plan && bpf_pad_must_unwind(env, plan);
+		sub->cancels_for_sure |= certain;
+	} else if (st->unwound) {
+		sub->must_unwind |= plan && bpf_pad_must_unwind(env, plan);
+		sub->unwinds_for_sure |= certain;
+	}
 	if (env->log.level & BPF_LOG_LEVEL2)
 		verbose(env, "from %d to %s of func#%d\n", insn_idx,
-			st->unwound ? "unwind_exit" : "exit", frame->subprogno);
+			!st->unwound ? "exit" : kernel ? "cancel_exit" : "unwind_exit",
+			frame->subprogno);
 	if (frame_is_top(st)) {
 		err = PROCESS_BPF_EXIT;
 	} else if (!st->curframe && st->instance_id) {
@@ -22448,14 +22543,19 @@ static int unwind_frame(struct bpf_verifier_env *env, struct bpf_verifier_state
 }
 
 /*
- * The call before this insn came back with unwind_exit, and the program has no unwind_goto
- * there. The verifier adds it: the call is a site of the current frame, which is unwound in turn.
- * The current state is taken.
+ * The callee of the call before this insn did not return, and the current frame leaves in turn, at
+ * the call. If the callee left with unwind_exit, the program has no unwind_goto after the call and
+ * the verifier adds one. If the callee was cancelled, the verifier adds a cancel_goto, whether the
+ * program has an unwind_goto there or not: a landing pad of the program could continue running, and
+ * a cancellation ends only in the frame that the kernel called. The current state is consumed.
  */
 static int check_unwound_arrival(struct bpf_verifier_env *env)
 {
+	bool kernel = bpf_unwound_cancelled(env->cur_state->unwound);
+
 	env->cur_state->unwound = false;
-	return unwind_frame(env, env->cur_state, env->insn_idx - 1, BPF_SITE_CALL);
+	return unwind_frame(env, env->cur_state, env->insn_idx - 1,
+			    kernel ? BPF_SITE_CANCEL_CALL : BPF_SITE_CALL);
 }
 
 /* Deliver the states that the insn pushed: to their next insn, or out of their frame at a site. */
@@ -22758,9 +22858,10 @@ static int do_check_block(struct bpf_verifier_env *env, int prev_insn_idx)
 		insn_aux = &env->insn_aux_data[env->insn_idx];
 
 		/* A callback unwound: the call of its helper is visited once more. */
-		if (state->unwound == BPF_UNWOUND_CB) {
-			state->unwound = BPF_UNWOUND;
-		} else if (state->unwound && !bpf_is_unwind_goto(insn)) {
+		if (bpf_unwound_cb(state->unwound)) {
+			state->unwound = bpf_unwound_mark(bpf_unwound_cancelled(state->unwound),
+							  false);
+		} else if (unwound_in_turn(env, state)) {
 			err = check_unwound_arrival(env);
 			if (err)
 				return err;
@@ -24560,24 +24661,32 @@ static int check_after_pass(struct bpf_verifier_env *env)
  * the subprog still leaves that way after the pass, as bpf_insert_sites() will see it, did_unwind
  * and did_cancel go to the next pass, in which the callers expect it.
  */
-static void settle_late_unwinds(struct bpf_verifier_env *env, const struct bpf_snapshot *initial)
+static int settle_late_unwinds(struct bpf_verifier_env *env, const struct bpf_snapshot *initial)
 {
 	struct bpf_subprog_info *sub = env->subprog_info;
-	bool unwinds, late = false;
-	int s;
+	bool unwinds, cancels, late = false;
+	int s, err;
 
 	bpf_flow_drop_guards(env);
-	bpf_mark_subprogs_that_unwind(env);
+	err = bpf_mark_subprogs_that_unwind(env, true);
 	for (s = 0; s < env->subprog_cnt; s++, sub++) {
 		unwinds = sub->can_unwind;
+		cancels = sub->can_cancel;
 		sub->can_unwind = initial->subprogs[s].can_unwind;
-		late |= unwinds && !initial->subprogs[s].did_unwind &&
-			bpf_subprog_is_global(env, s);
+		sub->can_cancel = initial->subprogs[s].can_cancel;
+		/* The walk did not finish: keep what the states of the pass found. */
+		if (err)
+			continue;
+		late |= bpf_subprog_is_global(env, s) &&
+			((unwinds && !initial->subprogs[s].did_unwind) ||
+			 (cancels && !initial->subprogs[s].did_cancel));
 		sub->did_unwind = unwinds;
+		sub->did_cancel = cancels;
 	}
-	if (late)
-		mark_unwind_above(env);
+	if (err)
+		return err;
 	env->pads_late = late;
+	return late ? mark_unwind_above(env) : 0;
 }
 
 /*
@@ -24585,27 +24694,32 @@ static void settle_late_unwinds(struct bpf_verifier_env *env, const struct bpf_s
  * see them: a loop that turned out to have a trip count has no may_goto, and a call is no site if
  * its callees leave at no site. can_unwind and can_cancel are restored afterwards.
  */
-static void mark_used_sites(struct bpf_verifier_env *env, const struct bpf_snapshot *initial)
+static int mark_used_sites(struct bpf_verifier_env *env, const struct bpf_snapshot *initial)
 {
-	int s;
+	int s, err;
 
 	bpf_flow_drop_guards(env);
-	bpf_mark_subprogs_that_unwind(env);
+	err = bpf_mark_subprogs_that_unwind(env, true);
 	bpf_pads_mark_used(env);
-	for (s = 0; s < env->subprog_cnt; s++)
+	for (s = 0; s < env->subprog_cnt; s++) {
 		env->subprog_info[s].can_unwind = initial->subprogs[s].can_unwind;
+		env->subprog_info[s].can_cancel = initial->subprogs[s].can_cancel;
+	}
+	return err;
 }
 
 /* Returns the first error */
 static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
 {
 	u32 level = env->log.level;
-	int i, ret;
+	int i, ret, err;
 
 	for (i = 1; i < env->subprog_cnt; i++) {
 		/* did_unwind and did_cancel of a global subprog go to the next pass. */
-		if (bpf_subprog_is_global(env, i))
+		if (bpf_subprog_is_global(env, i)) {
 			initial->subprogs[i].did_unwind |= env->subprog_info[i].did_unwind;
+			initial->subprogs[i].did_cancel |= env->subprog_info[i].did_cancel;
+		}
 		/*
 		 * A repeated run starts with bail_unwinds as subprog_cannot_unwind() left it. Any
 		 * other run starts from the first value: it may not get to the call that clears it.
@@ -24637,8 +24751,10 @@ static int check_funcs(struct bpf_verifier_env *env, struct bpf_snapshot *initia
 	bpf_flow_new_pass(env);
 	bpf_pads_new_round(env);
 	ret = do_check_main(env) ?: do_check_subprogs(env) ?: bpf_check_limits(env);
-	if (env->pads_late)
-		settle_late_unwinds(env, initial);
+	if (env->pads_late) {
+		err = settle_late_unwinds(env, initial);
+		ret = ret ?: err;
+	}
 	env->log.level = level;
 	env->pass_max_cost = U64_MAX;
 	return ret == -EINTR ? ret : env->err ?: ret;
@@ -24661,8 +24777,10 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
 	 * Only the sites that the program keeps count. Hidden slots add to the stack of a
 	 * function, so the landing pads are settled before the stack is checked.
 	 */
-	mark_used_sites(env, initial);
-	ret = bpf_pads_settle(env);
+	ret = mark_used_sites(env, initial) ?: bpf_pads_settle(env);
+	/* The limit on cost or a signal is no error of the program, see do_check_all(). */
+	if (ret == -EINTR || (ret && env->over_limit))
+		return ret;
 	/* bpf_pads_settle() found what a pass has to know from its start: repeat the pass. */
 	if (!ret && pass_needs_restart(env))
 		return 0;
diff --git a/tools/testing/selftests/bpf/progs/pro_epilogue_arena_stack.c b/tools/testing/selftests/bpf/progs/pro_epilogue_arena_stack.c
index e901282c53a3..2bb4261229dd 100644
--- a/tools/testing/selftests/bpf/progs/pro_epilogue_arena_stack.c
+++ b/tools/testing/selftests/bpf/progs/pro_epilogue_arena_stack.c
@@ -83,7 +83,7 @@ __xlated("*(u64 *)(r12 -8) = 10")
 __xlated("...")
 __xlated("call pc+")
 /* a fault in the stack of the subprog unwinds */
-__xlated("unwind_goto pc+")
+__xlated("cancel_goto pc+")
 /* give the stack back, then the epilogue */
 __xlated("w12 += -16")
 __xlated("if w12 & 0x10 goto pc+5")
diff --git a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
index 5d22dfc6fdcb..2a3210a50678 100644
--- a/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
+++ b/tools/testing/selftests/bpf/progs/verifier_arena_stack.c
@@ -5,6 +5,8 @@
 #include "../../../include/linux/filter.h"
 #include "bpf_misc.h"
 
+#define __exception_cb(name) __attribute__((btf_decl_tag("exception_callback:" #name)))
+
 #if defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64)
 
 struct {
@@ -218,10 +220,22 @@ static __naked __noinline __used long goes_down(void)
 	: __clobber_all);
 }
 
+/*
+ * The kernel unwinds the prog, and no code of the prog runs behind the call: what the prog returns
+ * is up to the exception callback, which runs when the frames are gone.
+ */
+__noinline int used_between_8k_and_32k(__u64 cookie)
+{
+	unsigned long used = last_r12 - first_r12;
+
+	return used >= 8192 && used <= 32736;
+}
+
 /* The check of a recursion looks at the kernel stack. It fails before 32K of arena are used. */
 SEC("syscall")
 __description("arena stack: recursion ends in the stack")
 __success __retval(1)
+__exception_cb(used_between_8k_and_32k)
 __naked void recursion(void)
 {
 	asm volatile (
@@ -230,23 +244,12 @@ __naked void recursion(void)
 	"r2 = %[first_r12] ll;"
 	"*(u64 *)(r2 + 0) = r1;"
 	"call goes_down;"
-	".8byte %[unwind_goto];"
-	"r1 = %[last_r12] ll;"
-	"r1 = *(u64 *)(r1 + 0);"
-	"r2 = %[first_r12] ll;"
-	"r2 = *(u64 *)(r2 + 0);"
-	"r1 -= r2;"
 	"r0 = 0;"
-	"if r1 < 8192 goto +2;"
-	"if r1 > 32736 goto +1;"
-	"r0 = 1;"
 	"exit;"
 	:
 	: __imm_addr(first_r12),
-	  __imm_addr(last_r12),
 	  __imm_insn(adj, ADJ(32)),
-	  __imm_insn(mov, MOV(BPF_REG_1)),
-	  __imm_insn(unwind_goto, BPF_RAW_INSN(BPF_JMP | BPF_JCOND, 0, BPF_UNWIND_GOTO, 0, 0))
+	  __imm_insn(mov, MOV(BPF_REG_1))
 	: __clobber_all);
 }
 
diff --git a/tools/testing/selftests/bpf/progs/verifier_budget.c b/tools/testing/selftests/bpf/progs/verifier_budget.c
index ddf5f9168c53..8fac2763239e 100644
--- a/tools/testing/selftests/bpf/progs/verifier_budget.c
+++ b/tools/testing/selftests/bpf/progs/verifier_budget.c
@@ -7,9 +7,10 @@
 /*
  * The verifier adds may_goto to a loop that it cannot count and a check of
  * the stack to a recursive subprog. What the program does when it is out of budget:
- * it unwinds, frame by frame, up to the main prog or an async callback, which end. The landing
- * pads that the callers have in the program are verified. Where a caller has none the verifier
- * adds unwind_goto after the call. What a frame holds takes a landing pad, which it emits.
+ * it unwinds, frame by frame, up to the main prog or an async callback, which end. No landing
+ * pad that a caller has in the program is on that way: the kernel unwinds with cancel_exit, and the
+ * verifier adds cancel_goto after each call. What a frame holds takes a landing pad, which it
+ * emits.
  * If no landing pad will do the program is rejected.
  *
  * It takes unwinding, per-cpu insns and timed may_goto in JIT. Some of the progs never end
@@ -24,6 +25,7 @@
 #define __imm_unwind_exit \
 	__imm_insn(insn_unwind_exit, \
 		   BPF_RAW_INSN(BPF_JMP | BPF_EXIT, 0, BPF_UNWIND_EXIT, 0, 0))
+#define __exception_cb(name) __attribute__((btf_decl_tag("exception_callback:" #name)))
 
 extern void bpf_rcu_read_lock(void) __ksym;
 extern void bpf_rcu_read_unlock(void) __ksym;
@@ -187,13 +189,13 @@ static unsigned long spins_caught(void)
 }
 
 SEC("socket")
-__description("budget: a loop in a subprog unwinds, the verifier adds unwind_goto")
+__description("budget: a loop in a subprog unwinds, the verifier adds cancel_goto")
 __arch_x86_64
 __arch_arm64
 __success __retval(0)
 __xlated("...")
 __xlated("call pc+4")
-__xlated("unwind_goto pc+1")
+__xlated("cancel_goto pc+1")
 __xlated("exit")
 __xlated("r0 = 0")
 __xlated("exit")
@@ -201,7 +203,8 @@ __xlated("...")
 __xlated("r0 = 7")
 __xlated("exit")
 __xlated("r0 = 0")
-__xlated("unwind_exit")
+__xlated("r2 = 0")
+__xlated("cancel_exit")
 __naked void loop_in_subprog(void)
 {
 	asm volatile (
@@ -211,11 +214,22 @@ __naked void loop_in_subprog(void)
 	);
 }
 
+/*
+ * unwind_goto of the prog is for unwind_exit, which the prog has. The kernel unwinds with
+ * cancel_exit: the landing pad of the prog is not entered, and the prog returns what the kernel
+ * says, not 42. Nothing gets to that unwind_goto: it is dead code, and so is the pad.
+ */
 SEC("socket")
-__description("budget: a loop in a subprog unwinds when there is unwind_goto")
+__description("budget: a loop in a subprog unwinds past unwind_goto of the prog")
 __arch_x86_64
 __arch_arm64
-__success __retval(42)
+__success __retval(0)
+__xlated("...")
+__xlated("call pc+")
+__xlated("cancel_goto pc+")
+__xlated("...")
+__xlated("r0 = 0")
+__xlated("exit")
 __naked void loop_in_subprog_caught(void)
 {
 	asm volatile (
@@ -245,12 +259,16 @@ static unsigned long spins_caught3(void)
 	);
 }
 
-/* Nothing in the subprog unwinds. The pad is looked at because of may_goto that is added. */
+/*
+ * Nothing in the subprog leaves with unwind_exit, and may_goto that is added does not lead to the
+ * pad of the prog, which would forget the section: the pad of the verifier leaves it. The loop
+ * ends at once here.
+ */
 SEC("socket")
-__description("budget: the pad forgets what the caller holds")
+__description("budget: the pad of the prog forgets what the caller holds, it is not entered")
 __arch_x86_64
 __arch_arm64
-__failure __msg("cannot be used inside bpf_rcu_read_lock-ed region")
+__success __retval(7)
 __naked void pad_forgets(void)
 {
 	asm volatile (
@@ -292,10 +310,10 @@ static unsigned long spins_locked(void)
 }
 
 SEC("socket")
-__description("budget: a loop in a subprog leaves the section and unwinds to the pad of the prog")
+__description("budget: a loop in a subprog leaves the section and unwinds past the pad of the prog")
 __arch_x86_64
 __arch_arm64
-__success __retval(42)
+__success __retval(0)
 __naked void loop_in_subprog_locked(void)
 {
 	asm volatile (
@@ -345,7 +363,7 @@ __naked void recursion(void)
 
 /* The one that is called too deep unwinds them all */
 SEC("socket")
-__description("budget: recursion that is too deep unwinds, the verifier adds unwind_goto")
+__description("budget: recursion that is too deep unwinds, the verifier adds cancel_goto")
 __arch_x86_64
 __arch_arm64
 __success __retval(0)
@@ -376,32 +394,30 @@ static unsigned long goes_down(void)
 	);
 }
 
+/* What the prog returns is up to the exception callback, which runs when the frames are gone */
+__noinline int lowest_is_in_the_middle(__u64 cookie)
+{
+	return ((lowest_r10 + 64) & 8191) < 256;
+}
+
 /*
  * The stack of a task is aligned to its size, 16K at least. r10 of the last frame whose body
- * runs is right above the middle.
+ * runs is right above the middle. No code of the prog runs behind the call once the kernel
+ * unwinds.
  */
 SEC("socket")
 __description("budget: recursion ends in the middle of the kernel stack")
 __arch_x86_64
 __arch_arm64
 __success __retval(1)
+__exception_cb(lowest_is_in_the_middle)
 __naked void recursion_ends_in_the_middle(void)
 {
 	asm volatile (
 		"call goes_down;"
-		unwind_goto(0)
-		"r1 = %[lowest_r10] ll;"
-		"r1 = *(u64 *)(r1 + 0);"
-		"r1 += 64;"
-		"r1 &= 8191;"
-		"r0 = 1;"
-		"if r1 < 256 goto +1;"
 		"r0 = 0;"
 		"exit;"
-		:
-		: __imm_addr(lowest_r10),
-		  __imm_unwind_goto(0)
-		: __clobber_all
+		::: __clobber_all
 	);
 }
 
@@ -475,11 +491,12 @@ __naked void recursion_caught(void)
 	);
 }
 
+/* Each frame has a landing pad of the prog, and so has the prog. The kernel unwinds past them. */
 SEC("socket")
-__description("budget: recursion that is too deep unwinds")
+__description("budget: recursion that is too deep unwinds past the pads of the prog")
 __arch_x86_64
 __arch_arm64
-__success __retval(42)
+__success __retval(0)
 __naked void recursion_too_deep_caught(void)
 {
 	asm volatile (
@@ -1083,7 +1100,7 @@ SEC("socket")
 __description("budget: a subprog is in a section on some paths")
 __arch_x86_64
 __arch_arm64
-__success __retval(42)
+__success __retval(0)
 __naked void unwinds_then_cannot(void)
 {
 	asm volatile (
diff --git a/tools/testing/selftests/bpf/progs/verifier_patch_list.c b/tools/testing/selftests/bpf/progs/verifier_patch_list.c
index 5516100dd2b0..5631df29d111 100644
--- a/tools/testing/selftests/bpf/progs/verifier_patch_list.c
+++ b/tools/testing/selftests/bpf/progs/verifier_patch_list.c
@@ -416,7 +416,7 @@ __arch_x86_64
 __arch_arm64
 __success
 __xlated("27: call pc+10")
-__xlated("28: unwind_goto pc-15")
+__xlated("28: cancel_goto pc-15")
 __xlated("...")
 __xlated("37: exit")
 __xlated("38: r0 = ")
@@ -433,7 +433,8 @@ __xlated("56: if r1 != 0x0 goto pc-12")
 __xlated("57: r0 = 0")
 __xlated("58: exit")
 __xlated("59: r0 = 0")
-__xlated("60: unwind_exit")
+__xlated("60: r2 = 0")
+__xlated("61: cancel_exit")
 __naked void patch_list_insert_in_front(void)
 {
 	INSERT_IN_FRONT;
-- 
2.53.1-Meta

