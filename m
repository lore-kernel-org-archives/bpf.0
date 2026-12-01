Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100096;
	b=L2Xo1sS4c67m54xKMvkHCvgtE9uAwlY3UCkZCzEAs42D6DGMN2tkPLn/jROmvFaHBmCP
	 AwUeWEIRDl/D//mYseUXVPWiJBg/0us13l/xkcnClbSeqw1OoH7OkdIOqsqNDkuEkO9Sf
	 tlIL/Oi7ztiz8PxeL5XyLOMxlQ6forHml8UWSa5q2RyvaBfduR8Hdv/980ywLrZa/8KJE
	 VEqKyDJHIE4fk9i86g0H4DMpIC07GkqOzF0CzpvMz29Mx2tN4+R19IaGnOG8Nb8aWdQpR
	 /IHJHreyRL0GLQ45ySq+w9ofXkaeQAm+i4AAoSBD5c1kU4lq80JdUl7pEE/yqkXrb8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=q4zh8LsrftEM1PGs9y0LRvhsPkNYpLHzrSE4FojMB1Q=;
	b=XjD57qVEnRSGTsk5dMX5J3VyJqh14WpmYB9edQpTExKSLi/rlt8MWUHNCNJ9nprU5zhm
	 ztyxbkWx9iO/0wVaUZvOgnOeCmzyR6KhMFLGMw0YT03Zc/324wOi82RM02q4fe7sAkfSl
	 n95pRewrCYs8AO04tP9I8SKI9MZdTPT7JZj8OucQoiQltQ8B3/OEoR2M4x/J2MFW7oIoG
	 tjs+TL0AMBsHzN7Uua+o5FKvn2Jif4h/6vtVUSC7r2UUGYgR1e0lSJTagsudV4dbcCO73
	 GI1/5MQtQn0jFxvekvqVX93GIiLwN6SIBr1gyKRCduVXC8MVUiRkUgohnT6Y22uRZFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jhbL1xb;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C552606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C552606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jhbL1xb
Received: by mail-oo2-f2.google.com with SMTP id 006d021491bc7-71ad760fdddso3837754eaf.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100094; x=1796704894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4zh8LsrftEM1PGs9y0LRvhsPkNYpLHzrSE4FojMB1Q=;
        b=0jhbL1xbtZjsnxo0pNi8OAMnuW5wpencc9Wf/xWEdJCLIYYD4m3T0XEv3KoGYdreuz
         wH7XHA7NGrPv2sZinDGQfJKskTva3sa61UXV+PXd4YHEKS6xEb4NrdZ5Kwqp4IF0Zq2T
         7bhtI6njq2aKIVt1WhdsXgh9FJdGOm/KVUuVws+WlafFIp6jbFPUfrEPnPTmviFi8j11
         6g7iTxuSINv11kmEKXdV8TbeK1DigvhrbGV8iceXjemjfOjapBe/8785IhRtox4OQ2+G
         M6FyDEmE4JKNlvAuuV9bik8HNEqeZCFz5qyRyCZUlq05OnsM5tIUQQ7ueG8MErWv2IlW
         K7ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100094; x=1796704894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4zh8LsrftEM1PGs9y0LRvhsPkNYpLHzrSE4FojMB1Q=;
        b=vB6tOtifwp7wW7HmjstSv3gFrYdgmbY0PtJhN48W0moYiLtiBMyaFMvzC3uX6qtnu8
         nH9UIo0aF6r6yBhsg4ZZTGRQGSZkAJ96vcxZSegxgQ0AKL06CS8lwgqQoE13AHQR3GRN
         uucdWeq1CHqTNT6sFgr90XS4lJzF2mi6gD8Rpe+fhf1iLJiovaSVegLak6x2WLu9e9Se
         nstOplu3XPPt+HDvL+LWZ9UJAjpXQjTe+btLNp0uCrFVONWPDyD5k5sVbKh8WsqBfLvv
         TdMQDb0wuchTojx/e0PXAG45UyCOTmgHsbEOFG5ThkpMiCfdggiZb0nUZn78gp48rXkn
         24Kg==
X-Gm-Message-State: APuU4Z8FP2rL0hQzE8E+IrE+ENvss+VNCyuZyaNXQM0xVFRbNkhyJyrF
	/iZixWsIYgVvMW9BhBC1bxJnu/vMOs9pT4gbXj3etYeOxUi/MUg56mcbJ0w5hiy3Fvw=
X-Gm-Gg: AZFdTZeQdKuuTGsOWkhTvOcrL0sQHJzS8U5xHt5b4lAkGKkw016EN/hIZUpKobhCm87
	fib1wz7zyDINh6xD4J6hvUEMGYJirpeXt4UwaDskq5Z6eArGY1wb19DB3RAdjwNhxewTAA1byy3
	LK+zUJeECRVCqZQATKByQ+FoQMPbTgN0s8AJN6HThvHlG9xYzTSIhEHcaMjXAijuFq5Tx+LaF6f
	jsWWfYtevtbbgPuehoP+0fxXZtuYp1Rk9Xf7ajHGihuK+TV1PoaDZoW1QB1bTcWKsLh7lrAYU6G
	xDmptlk3/lXAU1A1AZXyz1Xyz3MPdIWPemTZgax9/B5QGT5dOu6s2n9kOYdHREjLgV7OnR+PsI+
	GDb5ByELYWd8M+YvkBQrl/1pIZNUH078lJVQ8DAWFYloPSp/uzlU4FATXeXU7MaO5F1idV9Mz/O
	/kIp4cKrTTYLXFF/5qwPosNJIFOQ1+9Egab66xwn7UaQVOz1YQpB6raj8JRDiWpt3cQGe4aFH+d
	BZ75iuFOQUyjR8DZf9wLKSXV1kGJQkWfURGNWURe1+pC5dnbogcvdTKXJ0hdjjkF75VtKsPGXSO
	KMv+2NuR8M2eMKKJ2HoVxfkP600TRtAO2vMQagwgt+me2ICnihr6B/t3yKdSxpe9nx3EDzhsl8O
	9/Jr/aZKaGz8QdjsjKG3CV5JaVpOvDdno6o8HVoawTT7JzaeOzZyJ7TbJ
X-Received: by 2002:a05:6820:340a:10b0:71a:df61:2f8 with SMTP id 006d021491bc7-71b39624064mr22100755eaf.85.1796100093739;
        Mon, 30 Nov 2026 20:41:33 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b38015c51sm24228344eaf.3.2026.11.30.20.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:32 -0800 (PST)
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
Subject: [PATCH bpf-next v1 30/73] bpf: Let a call clear the hidden slot of what its callee releases
Date: Tue,  1 Dec 2026 05:38:57 +0100
Message-ID: <95d7f16ef4483a76c6301815e9c1331bb9bb2a7c.1796099737.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=39830; h=from:subject:message-id; bh=PRy9+fn3h5nMa5d8i1Ve/mYL2iuMqXackuBKCiFIdz8=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb96lnn9F+vYlLX2xer+fvV5rvsL2d/PvvxNO1qiufLNg s3ZsRykLgxgXg6yYIkvJ/31MxicqfwfaLuOGmcPKBDKEgYtTACayXZHhn9p634SdC4r0CtYGyhVISX 8+sXzdLsPS2eKv871lj69ojGH4K3ZKLfZ1wG3+1jabp1v3Kj6wDtmue6T8gcMLjZvcBmsaGAE=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently a function gets no hidden slots for references once a static
subprog that it calls releases one of them, because no store of the caller
follows the release. A hand-over does not help where the caller needs the
slot at a site of its own:

        t = bpf_task_from_pid(pid);
        put = put_if(t, x);             /* releases t on some returns */
        do { ... } while (!p);
        if (!put)
                bpf_task_release(t);

At the loop only 'put' says whether the frame still holds t, and the
program is rejected.

Let the call stand for the release, as it does for a lock that a callee
unlocks. The argument register waits in the pending word of the function
over the call. After the call the slot that has the same pointer is
cleared, if R0 says that the callee released:

        *(u64 *)(r10 - 16) = r1
        call put_if
        if w0 == 0 goto 1f
        r1 = *(u64 *)(r10 - 16)
        ax = *(u64 *)(r10 - 8)
        if ax != r1 goto 1f
        *(u64 *)(r10 - 8) = 0
     1:

A callee that releases on some returns only has to tell by R0: its lower
half is 0 on all returns of one kind and not 0 on all others. The insn
that releases gets no stores in the callee.

These are stores on the normal path, which a hand-over does not need, so
they come last. Where the passes would end in a reject, try_more() goes
through three steps, each when the one before it has nothing more to give:

1. Calls hand over what the last pass with an error asks for, as before.
2. Calls clear hidden slots. Once that is on, it stays on for the load.
3. What was handed over is taken back, once. A callee that owns a
   reference can be what stands in the way, for example where its landing
   pad would release under a lock of the caller. The caller then releases
   out of its hidden slot, and calls hand over again what the following
   passes ask for.

Steps 2 and 3 are tried only if a callee released a reference that its
call had in a register, and the last pass with an error failed at a
landing pad that has no location for a reference, cannot tell whether it
is held, or can call nothing that releases it. Any other program is
rejected as before.

Each step starts a round of passes. A round starts from what is kept apart
and ends as soon as the program loads, so a step costs at most about as
many passes as the round before it took. A program whose calls hand over
again after the take-back pays those rounds a second time.

The caller still gets no slots for references, and is rejected where a
landing pad needs them, if:

- the callee does not return to the store after the call: it is cancelled
  after the release, by itself or in a function that it calls, it leaves
  with unwind_exit, or a callback is between the caller and the release,
- the call did not have the pointer in one of R1-R5 at offset 0, or the
  reference is one that a call does not hand over either, such as a
  pointer that can be NULL,
- R0 does not tell whether the callee released,
- one call releases two references, or also saves irq flags for the
  caller: a function has one pending word.

Two more cases need care:

- The frame of the callee records which reference each argument had and
  which one it has released. That is not part of the join key. The
  verifier may merge two states that differ in it. A caller that would
  need the store after such a call then gets no hidden slots for
  references.
- When the verifier checks a function separately from its callers, a
  reference released by the function belongs to no frame, and the function
  gets no slots for its own references in that pass. Only a function that
  is verified in the frames of its callers on every call releases for its
  caller and has such slots.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 Documentation/bpf/verifier.rst |  61 +++++++--
 include/linux/bpf_verifier.h   |  46 ++++++-
 kernel/bpf/join.c              |   3 +
 kernel/bpf/pads.c              | 229 ++++++++++++++++++++++++++-------
 kernel/bpf/states.c            |   6 +-
 kernel/bpf/verifier.c          |  75 +++++++++--
 6 files changed, 349 insertions(+), 71 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index 03bf363b3d30..d2ea1b4c2a61 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -1034,7 +1034,39 @@ Where a call hands over, the caller and the functions above it get no hidden
 slots for references: a slot of the caller would keep the pointer that the
 callee releases. The callee gets none either.
 
-A hand-over is tried only where the program would be rejected without it, see
+A hand-over does not help where the caller needs a hidden slot at a site of its
+own. There the call clears the slot for the callee::
+
+  t = bpf_task_from_pid(pid);           *(u64 *)(r10 - 16) = r1
+  put = put_if(t, x);                   call put_if
+  do { ... } while (!p);                if w0 == 0 goto 1f
+  if (!put)                             r1 = *(u64 *)(r10 - 16)
+          bpf_task_release(t);          ax = *(u64 *)(r10 - 8)
+                                        if ax != r1 goto 1f
+                                        *(u64 *)(r10 - 8) = 0
+                                     1: ...
+
+At the loop only ``put`` says whether the frame still holds ``t``. The argument
+register waits in a hidden word of the caller over the call. After the call the
+slot that has the same pointer is cleared, if ``R0`` says that the callee
+released. A callee that releases on some returns only has to tell by ``R0``:
+its lower half is 0 on all returns of one kind and not 0 on all others.
+
+The caller gets no slots for references, and the program is rejected where a
+landing pad needs them, in these cases:
+
+- The callee does not return to the stores after the call: it is cancelled
+  after the release, by itself or in a function that it calls, it leaves with
+  ``unwind_exit``, or a callback is between the caller and the release.
+- The pointer was not in one of ``R1`` - ``R5`` at offset 0, or the call would
+  not hand the reference over either.
+- ``R0`` does not tell whether the callee released, or the returns of the
+  callee release what was in different registers.
+- One call releases two references, or also saves irq flags for its caller.
+- The verifier merged two states of the callee that differ in what they
+  released or in what the arguments held.
+
+Both are tried only where the program would be rejected without them, see
 `All passes`_.
 
 After an error
@@ -1276,15 +1308,24 @@ The last answer is no in three cases:
 - No partition adds something.
 - The budget is used up.
 
-One more step comes before the REJECT, see ``hand_over_more()``. If the last
-pass with an error failed at a landing pad because of a reference that a callee
-releases for its caller, the passes continue with the limit of the load, and
-calls hand over what that pass asks for.
-
-`Calls that release for the caller`_ explains the hand-over. This is no
-partition: it changes which function releases a reference. So it comes last,
-and a program that loads without it loads as before, with the same landing
-pads.
+One more step comes before the REJECT, see ``try_more()``. If the last pass with
+an error failed at a landing pad because of a reference that a callee releases
+for its caller, the passes continue with the limit of the load. There are three
+steps, each when the one before it has nothing more to give:
+
+1. Calls hand over what the last pass with an error asks for.
+2. Calls clear hidden slots. These are stores on the normal path, so they come
+   after the hand-over.
+3. What was handed over is taken back, once: a callee that owns a reference can
+   be what stands in the way. Calls then hand over again what the passes ask
+   for.
+
+`Calls that release for the caller`_ explains the hand-over and the slots. This
+is no partition: it changes which function releases a reference. So it comes
+last, and a program that loads without it loads as before, with the same
+landing pads. Each step starts a round of passes, which costs at most about as
+many passes as the round before it took. A program whose calls hand over again
+after step 3 pays those rounds a second time.
 
 A pass that is over the limit of the load ends it too. The next chapter explains
 "pessimized".
diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index a7ea1433f323..0f68e01ce036 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -647,6 +647,17 @@ struct bpf_pad_note {
 	u8 group;		/* enum bpf_pad_group */
 	u8 reg;			/* the register that has the pointer plus 'delta' */
 	s16 delta;
+	/*
+	 * In the first note of the call of a subprog that released a reference of the frame: the
+	 * register that had the pointer at the call, and BPF_RET_ZERO and BPF_RET_NONZERO of the
+	 * returns on which it had released (take_r0) and had not (keep_r0).
+	 */
+	u8 take_arg: 3;
+	u8 take_cond: 2;	/* enum bpf_pad_cond, see subprog_take_slots() */
+	u8 take_r0: 2;
+	u8 keep_r0: 2;
+	/* The insn releases a reference of a caller of the frame, see took_ref_of_caller() */
+	u8 for_caller: 1;
 };
 
 /* The plans and the notes of an insn in the snapshot of a pass, see bpf_pads_move() */
@@ -751,6 +762,13 @@ struct bpf_func_state {
 	 * call can hand over, see bpf_pad_handed_ref(). 0 if none. Not compared between states.
 	 */
 	u8 arg_refs[MAX_BPF_FUNC_REG_ARGS];
+	/* bit per argument register: its pointer was not at offset 0, as a hidden slot has it */
+	u8 args_off: 5;
+	/*
+	 * The argument register whose reference the frame, or a subprog that returned to it,
+	 * released for its caller, 0 if none. Not compared either, see bpf_pad_states_meet().
+	 */
+	u8 took_arg: 3;
 	/*
 	 * Unique diagnostic identity for this function invocation. Frame depth is
 	 * reused after returns, while this ID is preserved across state clones.
@@ -1425,8 +1443,9 @@ struct bpf_subprog_info {
 	u16 arena_stack_depth; /* size of the frame in the stack in arena */
 	u32 cycle; /* the first subprog of its cycle of the call graph, 0 if it is on none */
 	/*
-	 * The pending word: the address of irq flags waits there over the call of a subprog that
-	 * saves them, see bpf_pad_note_return(). An offset from R10, 0: none.
+	 * The pending word: an argument waits there over the call of a subprog, the address of irq
+	 * flags that the subprog saves or a pointer that it releases, see bpf_pad_note_return().
+	 * An offset from R10, 0: none.
 	 */
 	s16 pend_off;
 	u32 insns_total;
@@ -1494,6 +1513,11 @@ struct bpf_subprog_info {
 	bool unwinds_for_sure: 1;
 	/* scratch of bpf_pads_note_causes(): its insns are searched for causes of the error */
 	bool below_conflict: 1;
+	/*
+	 * In this pass the verifier merged states in a callee of it that differ in which
+	 * references the arguments of the call had, see bpf_pad_states_meet()
+	 */
+	bool arg_refs_differ: 1;
 	/* in this pass it cannot have hidden slots for these groups, bits by enum bpf_pad_group */
 	u8 no_slots: 4;
 	/* the groups that it has hidden slots for. Each bpf_pads_settle() decides again. */
@@ -1684,6 +1708,21 @@ struct bpf_verifier_env {
 	bool replay;			/* the good pass, once more for the driver */
 	bool path_sensitive;		/* no joins, see run_path_sensitive() */
 	bool for_log;			/* the verdict is known, see do_check_all() */
+	/*
+	 * A call clears the hidden slot of a reference that its callee releases, see
+	 * took_ref_of_caller(). try_more() turns it on when a hand-over does not make the program
+	 * load.
+	 */
+	bool takes_refs;
+	/* with takes_refs off, a callee released a reference that its call had in a register */
+	bool could_take_refs;
+	/*
+	 * The last pass with an error had a landing pad that has no location for a reference,
+	 * cannot tell whether it is held, or can call nothing that releases what the frame holds,
+	 * see bpf_pads_note_causes(). Only then has try_more() more to try than a hand-over.
+	 */
+	bool ref_conflict;
+	bool handed_back;		/* what was handed over was taken back, see try_more() */
 	bool fallthrough_first;		/* see find_failing_path() */
 	bool run_has_guess;		/* see run_path_sensitive() */
 	u32 failing_path_budget_shift;	/* see func_failing_path_budget() */
@@ -2202,6 +2241,9 @@ int bpf_pad_note_callee(struct bpf_verifier_env *env, int call_idx, int callee);
 void bpf_pad_no_slots(struct bpf_verifier_env *env, enum bpf_pad_group group);
 void bpf_pad_note_acquire(struct bpf_verifier_env *env, const struct bpf_reg_state *reg);
 void bpf_pad_note_release(struct bpf_verifier_env *env, int idx);
+bool bpf_pad_reg_is_handle(const struct bpf_reg_state *reg, const struct bpf_reference_state *ref);
+void bpf_pad_states_meet(struct bpf_verifier_env *env, const struct bpf_verifier_state *a,
+			 const struct bpf_verifier_state *b);
 void bpf_pad_note_args(struct bpf_func_state *callee, const struct bpf_func_state *caller);
 int bpf_pad_handed_ref(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
 		       const struct bpf_func_state *caller, int subprog, int regno);
diff --git a/kernel/bpf/join.c b/kernel/bpf/join.c
index c6c250231aca..d07019e9e764 100644
--- a/kernel/bpf/join.c
+++ b/kernel/bpf/join.c
@@ -222,6 +222,8 @@ static void join_func(struct join *j, struct bpf_func_state *dst, struct bpf_fun
 	for (i = 0; i < MAX_BPF_FUNC_REG_ARGS; i++)
 		if (dst->arg_refs[i] != src->arg_refs[i])
 			dst->arg_refs[i] = 0;
+	dst->args_off |= src->args_off;
+	dst->took_arg = dst->took_arg ?: src->took_arg;
 }
 
 /*
@@ -239,6 +241,7 @@ int bpf_states_join(struct bpf_verifier_env *env, struct bpf_verifier_state *dst
 	env->pkt_pair_cnt = 0;
 	env->imprecise |= !env->err;
 	dst->suspect_loops |= src->suspect_loops;
+	bpf_pad_states_meet(env, dst, src);
 	bpf_equations_pre_join(env, dst, src, leftover_loop, leftover_loop && widen);
 	for (j.fr = 0; j.fr <= dst->curframe; j.fr++)
 		join_func(&j, dst->frame[j.fr], src->frame[j.fr],
diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index f9e959b6a3df..7d768e4aa8fd 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -111,7 +111,7 @@
  * subprog which releases it, and keeps no copy. Take 'consume(t)', where consume() waits in a loop
  * and then calls bpf_task_release(t): the pad of the loop in consume() releases t, and the pad
  * after the call of consume() releases nothing. A hand-over is tried only where the program would
- * be rejected without it, see bpf_pad_handed_ref() and hand_over_more() in verifier.c.
+ * be rejected without it, see bpf_pad_handed_ref() and try_more() in verifier.c.
  */
 #include <linux/bpf.h>
 #include <linux/bpf_verifier.h>
@@ -1314,6 +1314,34 @@ static void took_locks_no_slots(struct bpf_verifier_env *env, const struct bpf_v
 				     BIT(BPF_PAD_GROUP_LOCKS));
 }
 
+/*
+ * The verifier is about to let one of @a and @b stand for both. It does not compare what their
+ * frames recorded about the arguments of their calls and about the references that they released
+ * for their callers, and the stores after a call rely on both, see took_ref_of_caller(). Where
+ * 'took_arg' differs, the function of the caller gets no hidden slots for references. Where the
+ * arguments differ, no call of that function can clear a slot for what its callee releases
+ * ('arg_refs_differ'). bpf_state_subsumes() also calls this where no state is dropped, which only
+ * costs slots.
+ */
+void bpf_pad_states_meet(struct bpf_verifier_env *env, const struct bpf_verifier_state *a,
+			 const struct bpf_verifier_state *b)
+{
+	const struct bpf_func_state *fa, *fb;
+	struct bpf_subprog_info *sub;
+	int j;
+
+	for (j = 1; j <= a->curframe; j++) {
+		fa = a->frame[j];
+		fb = b->frame[j];
+		sub = &env->subprog_info[a->frame[j - 1]->subprogno];
+		if (fa->took_arg != fb->took_arg)
+			sub_no_slots(sub, a, BIT(BPF_PAD_GROUP_REFS));
+		if (fa->args_off != fb->args_off ||
+		    memcmp(fa->arg_refs, fb->arg_refs, sizeof(fa->arg_refs)))
+			sub->arg_refs_differ = true;
+	}
+}
+
 /*
  * The current frame of @st is about to be cancelled at the site of @kind at @insn_idx. Add what it
  * holds to the record of the site, also if it holds nothing. Returns the record, whose 'conflict'
@@ -1523,6 +1551,57 @@ static void took_lock_of_caller(struct bpf_verifier_env *env, int idx)
 		st->frame[j]->took_locks |= BIT(f);
 }
 
+/* Does @reg hold the pointer of @ref at offset 0, as a hidden slot does? See add_ref_cand(). */
+bool bpf_pad_reg_is_handle(const struct bpf_reg_state *reg, const struct bpf_reference_state *ref)
+{
+	struct bpf_pad_place place;
+	int nr = 0;
+
+	add_ref_cand(&place, &nr, reg, ref, BPF_PLACE_REG, 0);
+	return nr && !place.delta;
+}
+
+/*
+ * The current insn releases refs[@idx], a pointer that a caller of its frame holds. If the call
+ * that this caller made had the pointer in an argument register, see hand_over_refs() in
+ * verifier.c, the call is what clears the hidden slot of the caller when the callee returns, as
+ * it is for a lock, see took_lock_of_caller(): the callee notes the register, 'took_arg'. Nothing
+ * else tells the slot at run time: the register waits in the pending word of the caller, and the
+ * store behind the call looks for the slot that has the same, see bpf_pad_note_return().
+ * The callee can be left before it returns, by itself or because a frame below it is unwound.
+ * Then the slot is not cleared and the reference is gone: see bpf_pad_note_return().
+ * False if the call cannot do that: no frame of this state holds the reference, no argument had
+ * the pointer at offset 0, the call took another reference before, or a callback is on the way,
+ * which returns to a helper.
+ * And false until the program would be rejected without it: these are stores on the normal path,
+ * and a call that hands the reference over needs none, see try_more() in verifier.c.
+ */
+static bool took_ref_of_caller(struct bpf_verifier_env *env, int idx)
+{
+	struct bpf_verifier_state *st = env->cur_state;
+	struct bpf_func_state *callee;
+	int f, j, k;
+
+	for (f = st->curframe - 1; f > 0 && st->frame[f]->entry_refs > idx; f--)
+		;
+	if (f < 0 || st->frame[f]->entry_refs > idx)
+		return false;
+	callee = st->frame[f + 1];
+	for (k = 0; k < MAX_BPF_FUNC_REG_ARGS && callee->arg_refs[k] != idx + 1; k++)
+		;
+	if (k == MAX_BPF_FUNC_REG_ARGS || (callee->args_off & BIT(k)) || callee->took_arg)
+		return false;
+	for (j = f + 1; j <= st->curframe; j++)
+		if (st->frame[j]->in_callback_fn)
+			return false;
+	/* try_more() has something to turn on, if a landing pad turns out to need it */
+	env->could_take_refs = true;
+	if (!env->takes_refs)
+		return false;
+	callee->took_arg = BPF_REG_1 + k;
+	return true;
+}
+
 /*
  * Fill @ent with the release of @ref, one of refs[] of @st, through a hidden slot. The slot gets
  * what is in @reg: the pointer that the release takes, plus a constant. @by_type: no insn of the
@@ -1657,14 +1736,20 @@ static void note_release(struct bpf_verifier_env *env, struct bpf_subprog_info *
 		note->reg = reg;
 		note->delta = delta;
 	}
-	if (note->group != group || note->reg != reg || note->delta != delta)
+	/* the search for the slot is code: it would run for the reference of a caller too */
+	if (note->group != group || note->reg != reg || note->delta != delta || note->for_caller)
 		sub->no_slots |= BIT(group) | BIT(note->group);
 }
 
 /*
- * The current insn releases refs[@idx] of the current state. The slot that has the handle is found
- * at run time, by the register among R1-R5 that has it too. A register that the insn does not
- * read may have anything in a state that was not looked at.
+ * The current insn releases refs[@idx] of the current state. Record for the hidden slots which of
+ * R1-R5 holds the pointer, so that the insns before the call can find the slot at run time. Only a
+ * register that the insn reads counts: a dead one can hold anything in a state that was pruned.
+ *
+ * A resource of a caller is in no slot of this frame. The call of that caller clears the slot, see
+ * took_lock_of_caller() and took_ref_of_caller(), or no function on the stack gets slots for the
+ * group. That includes a function that is verified separately, see call_func_on_its_own() in
+ * verifier.c: what it releases for its caller belongs to no frame.
  */
 void bpf_pad_note_release(struct bpf_verifier_env *env, int idx)
 {
@@ -1675,17 +1760,27 @@ void bpf_pad_note_release(struct bpf_verifier_env *env, int idx)
 	int r, nr = 0, group = class_group(ref_class(ref));
 	const struct bpf_stack_state *obj;
 	struct bpf_pad_place place = {};
+	struct bpf_pad_note *note;
 	struct bpf_reg_state addr;
 
 	if (env->pad_releases)
 		return;
+	if (idx < frame->entry_refs && group == BPF_PAD_GROUP_LOCKS) {
+		took_lock_of_caller(env, idx);
+		return;
+	}
 	if (idx < frame->entry_refs) {
-		if (group == BPF_PAD_GROUP_LOCKS) {
-			took_lock_of_caller(env, idx);
+		if (took_ref_of_caller(env, idx)) {
+			/* no slot of this frame is cleared: it may hold the same object itself */
+			note = pad_note_get(env, env->insn_idx);
+			if (!note || note->releases)
+				sub->no_slots |= BIT(group);
+			if (note)
+				note->for_caller = true;
 		} else {
 			bpf_pad_no_slots(env, group);
-			released_arg_of_caller(env, idx);
 		}
+		released_arg_of_caller(env, idx);
 		return;
 	}
 	obj = find_obj(st, ref, &addr);
@@ -1867,25 +1962,11 @@ static int irq_arg(const struct bpf_verifier_state *st, const struct bpf_func_st
  * argument register is dead after the call, so what it had waits over the call in a hidden word of
  * the function, the PENDING WORD.
  *
- * What a call can stand for:
- *   - One pointer that is in R0 is what a kfunc returns. What releases it follows from its type:
- *     states with the same pointer from different insns are the same to the main pass. The store
- *     takes R0 as it is, so it has to be 0 when nothing comes with it.
- *   - One section more of a class.
- *   - Irq flags that the subprog saved where an argument of the call points, see irq_arg(). The
- *     argument is gone behind the call: it waits in a hidden word of the function, the PENDING
- *     WORD, which the store behind the call reads.
- *   - One section less of a class, of those that the frame itself is in. The first slot of the
- *     class that is not 0 is cleared.
- *   - The lock or the irq flags that the frame holds are released: a frame with slots for them
- *     holds one at a time, see note_acquire(), so all of those slots are cleared.
- * A subprog that returns with something on some returns only is like bpf_res_spin_lock(): R0 has
- * to tell, 0 or not 0 in its lower half on all returns of the one kind and the opposite on all
- * others. Each return is noted, and subprog_take_slots() decides when all have been here. One
- * that has released on some returns only cannot be told: no slots for the group.
- * Anything else that comes back has no store either, and the function gets no slots for its
- * group: two pointers, an iterator, a lock, a section that the frame is not in, more than one
- * section.
+ * A subprog that returns with something, or releases a pointer, on some returns only has to tell by
+ * R0: its lower half is 0 on all returns of one kind and not 0 on all others. Each return is
+ * recorded here, and subprog_take_slots() decides when all are known. What a call cannot stand for
+ * costs the function its slots for the group: two pointers, an iterator, a lock, or a lock or a
+ * section that is released on some returns only.
  */
 void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier_state *st,
 			 const struct bpf_func_state *caller, int call_idx, bool plain)
@@ -1915,6 +1996,9 @@ void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier
 		for (i = 0; i < nr; i++)
 			sub_no_slots(sub, st, BIT(class_group(ref_class(&ref[i]))));
 		took_locks_no_slots(env, st, callee->took_locks & BIT(caller->frameno));
+		/* the same for a reference that the frame has released for the caller */
+		if (callee->took_arg)
+			sub_no_slots(sub, st, BIT(BPF_PAD_GROUP_REFS));
 		goto out;
 	}
 	for (i = 0; i < nr; i++) {
@@ -1961,6 +2045,15 @@ void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier
 		takes |= BIT(BPF_PAD_GROUP_LOCKS);
 	else
 		keeps |= BIT(BPF_PAD_GROUP_LOCKS);
+	if (callee->took_arg) {
+		takes |= BIT(BPF_PAD_GROUP_REFS);
+		/* one register goes to the pending word */
+		if (head->take_arg && head->take_arg != callee->took_arg)
+			sub->no_slots |= BIT(BPF_PAD_GROUP_REFS);
+		head->take_arg = callee->took_arg;
+	} else {
+		keeps |= BIT(BPF_PAD_GROUP_REFS);
+	}
 
 	if (nr_refs == 1 && ptr->type == REF_TYPE_PTR && !ptr->parent_id)
 		add_ref_cand(&place, &in_r0, r0, ptr, BPF_PLACE_REG, BPF_REG_0);
@@ -1982,6 +2075,13 @@ void bpf_pad_note_return(struct bpf_verifier_env *env, const struct bpf_verifier
 		else
 			head->nohold_r0[i] |= cls;
 	}
+	/* two bits: one that is not known is both */
+	if (cls == BPF_RET_UNKNOWN)
+		cls = BPF_RET_ZERO | BPF_RET_NONZERO;
+	if (takes & BIT(BPF_PAD_GROUP_REFS))
+		head->take_r0 |= cls;
+	else
+		head->keep_r0 |= cls;
 	head->takes |= takes;
 	head->keeps |= keeps;
 out:
@@ -2357,8 +2457,26 @@ static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
 	for (i = sub->start; i < sub[1].start; i++) {
 		head = aux[i].pad_note;
 		/* a lock or section was released on some returns only: no store fits all returns */
-		if (head && (head->takes & head->keeps & BIT(group)))
+		if (head && (head->takes & head->keeps & BIT(group)) && group != BPF_PAD_GROUP_REFS)
 			return 0;
+		/* a pointer that the call had in a register: R0 has to tell */
+		if (head && (head->takes & BIT(group)) && group == BPF_PAD_GROUP_REFS) {
+			if (sub->arg_refs_differ)
+				return 0;
+			if (!(head->keeps & BIT(group)))
+				head->take_cond = BPF_PAD_ALWAYS;
+			else if (head->take_r0 == BPF_RET_ZERO && head->keep_r0 == BPF_RET_NONZERO)
+				head->take_cond = BPF_PAD_IF_ZERO;
+			else if (head->take_r0 == BPF_RET_NONZERO && head->keep_r0 == BPF_RET_ZERO)
+				head->take_cond = BPF_PAD_IF_NONZERO;
+			else
+				return 0;
+			/* the pending word has the address of the irq flags over this call */
+			for (note = head; note; note = note->next)
+				if (note->by_callee && note->ent.class == BPF_PAD_IRQ)
+					return 0;
+			pend_off = -1;
+		}
 		for (note = head; note; note = note->next) {
 			if (!note->acquires || class_group(note->ent.class) != group)
 				continue;
@@ -2397,8 +2515,10 @@ static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
 	}
 	if (!nr)
 		return 0;
+	/* one pending word per function: it is written before a call and read after it */
 	if (pend_off)
-		pend_off = -(int)bpf_stack_depth_with_slots(sub) - ++words * BPF_REG_SIZE;
+		pend_off = sub->pend_off ?:
+			   -(int)bpf_stack_depth_with_slots(sub) - ++words * BPF_REG_SIZE;
 	for (i = sub->start; i < sub[1].start; i++) {
 		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
 			for (j = 0, left = 0; j < plan->nr_ents; j++)
@@ -2551,13 +2671,14 @@ static int set_insns(const struct bpf_pad_note *note, int src, struct bpf_insn *
 }
 
 /*
- * The call of @rel releases: the slot of the group that has the handle is cleared, whichever call
- * filled it in this run. The first match ends the search: two references to one object are the
- * same handle in two slots, and one of them is released. No match: the call was given NULL.
- * Sections are all alike: the first slot that is not 0.
+ * Emit the insns that clear the hidden slot of what the call of @rel releases: the slot of the
+ * group that holds the same pointer, whichever call filled it. The search stops at the first match:
+ * two references to one object are the same pointer in two slots, and one of them is released.
+ * Without a match the call was given NULL. For a section the first slot that is not 0 is cleared.
+ * @scratch is a register that is dead here.
  */
 static int clear_insns(const struct bpf_pad_note **notes, int nr, const struct bpf_pad_note *rel,
-		       struct bpf_insn *buf)
+		       int scratch, struct bpf_insn *buf)
 {
 	int i, k, n = 0, off, delta, reg;
 
@@ -2566,11 +2687,10 @@ static int clear_insns(const struct bpf_pad_note **notes, int nr, const struct b
 			continue;
 		delta = rel->delta - notes[i]->ent.cand[0][0].delta;
 		/*
-		 * The delta is made of constants that the program chose, the offsets of a node in
-		 * its object. It is added in R0, which a call is about to clobber: there the JIT
+		 * The offset is a constant of the program. It is added in @scratch, where a JIT
 		 * blinds it like any other constant of the program. An insn on AX is not blinded.
 		 */
-		reg = delta ? BPF_REG_0 : BPF_REG_AX;
+		reg = delta ? scratch : BPF_REG_AX;
 		for (k = 0; k < notes[i]->nr_slots; k++) {
 			off = notes[i]->off - k * BPF_REG_SIZE;
 			buf[n++] = BPF_LDX_MEM(BPF_DW, reg, BPF_REG_FP, off);
@@ -2601,8 +2721,12 @@ int bpf_pad_insns_before(const struct bpf_subprog_info *sub, const struct bpf_pa
 {
 	int n = 0;
 
+	/* a call is about to clobber R0 */
 	if (note && note->releases && (sub->slots & BIT(note->group)))
-		n = clear_insns(notes, nr, note, buf);
+		n = clear_insns(notes, nr, note, BPF_REG_0, buf);
+	/* the pointer that the callee may release waits in the pending word */
+	if (note && (note->takes & sub->slots & BIT(BPF_PAD_GROUP_REFS)))
+		buf[n++] = BPF_STX_MEM(BPF_DW, BPF_REG_FP, note->take_arg, sub->pend_off);
 	for (; note; note = note->next) {
 		if (!note_has_slots(sub, note))
 			continue;
@@ -2620,11 +2744,11 @@ int bpf_pad_insns_before(const struct bpf_subprog_info *sub, const struct bpf_pa
 }
 
 /*
- * The insns that go after the insn of @note, the first note of the insn, which is in @sub. @notes:
- * the @nr calls with slots.
- * Behind a call of a subprog, see bpf_pad_note_return(): the slots of what the subprog has
- * released are cleared, then the slots of what it returned with are filled, if R0 says that it
- * returned with it. R1-R5 are dead there: R1 takes the address from the pending word.
+ * Emit the insns that go after the insn of @note, the first note of an insn in @sub. @notes are the
+ * @nr calls that have slots. After the call of a subprog, see bpf_pad_note_return(), the slots of
+ * what the subprog released are cleared, and then the slots of what it returned with are filled,
+ * under a test of R0 where needed. R1 and R3-R5 are dead there, and R1 takes what waited in the
+ * pending word. R2 can be the second half of what the subprog returns.
  */
 int bpf_pad_insns_after(const struct bpf_subprog_info *sub, const struct bpf_pad_note **notes,
 			int nr, const struct bpf_pad_note *note, struct bpf_insn *buf)
@@ -2640,7 +2764,20 @@ int bpf_pad_insns_after(const struct bpf_subprog_info *sub, const struct bpf_pad
 		if (!(takes & BIT(g)))
 			continue;
 		rel.group = g;
-		n += clear_insns(notes, nr, &rel, &buf[n]);
+		n += clear_insns(notes, nr, &rel, BPF_REG_3, &buf[n]);
+	}
+	if (takes & BIT(BPF_PAD_GROUP_REFS)) {
+		first = n;
+		/* the upper half of an int is not defined */
+		if (note->take_cond != BPF_PAD_ALWAYS)
+			buf[n++] = BPF_JMP32_IMM(note->take_cond == BPF_PAD_IF_ZERO ?
+						 BPF_JNE : BPF_JEQ, BPF_REG_0, 0, 0);
+		buf[n++] = BPF_LDX_MEM(BPF_DW, BPF_REG_1, BPF_REG_FP, sub->pend_off);
+		rel.group = BPF_PAD_GROUP_REFS;
+		rel.reg = BPF_REG_1;
+		n += clear_insns(notes, nr, &rel, BPF_REG_3, &buf[n]);
+		if (note->take_cond != BPF_PAD_ALWAYS)
+			buf[first].off = n - first - 1;
 	}
 	/* the frame holds one lock or set of irq flags at a time: whichever slot had it */
 	for (i = 0; (takes & BIT(BPF_PAD_GROUP_LOCKS)) && i < nr; i++) {
@@ -2923,6 +3060,9 @@ static void note_causes(struct bpf_verifier_env *env, int insn_idx, const struct
 	struct bpf_subprog_info *sub = env->subprog_info;
 	int s;
 
+	/* what try_more() in verifier.c is for, see 'ref_conflict' */
+	env->ref_conflict |= conflict_of_ref(env, plan) ||
+			     plan->conflict == BPF_CONFLICT_NO_RELEASE;
 	if (plan->kind == BPF_SITE_CALL && conflict_of_ref(env, plan)) {
 		bpf_pad_for_each_callee(plan, s)
 			sub[s].asks_args |= sub[s].releases_args;
@@ -3030,6 +3170,7 @@ void bpf_pads_note_causes(struct bpf_verifier_env *env)
 		env->subprog_info[s].below_conflict = false;
 		env->subprog_info[s].asks_args = 0;
 	}
+	env->ref_conflict = false;
 	for (i = 0; i < env->prog->len; i++)
 		for (plan = env->insn_aux_data[i].pad_plans; plan; plan = plan->next)
 			if (plan->failed || (plan->used && plan->conflict))
diff --git a/kernel/bpf/states.c b/kernel/bpf/states.c
index d80262956446..18f82546fa09 100644
--- a/kernel/bpf/states.c
+++ b/kernel/bpf/states.c
@@ -667,5 +667,9 @@ bool bpf_state_subsumes(struct bpf_verifier_env *env, const struct bpf_verifier_
 				       bpf_frame_insn_idx(old, i)))
 			return false;
 
-	return bpf_equations_subsume(env, old, cur);
+	if (!bpf_equations_subsume(env, old, cur))
+		return false;
+	/* @old may stand for @cur from here on, see bpf_pad_states_meet() */
+	bpf_pad_states_meet(env, old, cur);
+	return true;
 }
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 602d058dc107..ab7658f943bb 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12099,6 +12099,8 @@ static void hand_over_refs(struct bpf_verifier_env *env, struct bpf_verifier_sta
 		if (idx < 0)
 			continue;
 		callee->arg_refs[i] = idx < U8_MAX ? idx + 1 : 0;
+		if (!bpf_pad_reg_is_handle(&caller->regs[BPF_REG_1 + i], &state->refs[idx]))
+			callee->args_off |= BIT(i);
 		if (!(owns & BIT(i)))
 			continue;
 		ref = state->refs[idx];
@@ -24442,16 +24444,12 @@ static int log_failing_path(struct bpf_verifier_env *env, struct bpf_snapshot *i
 }
 
 /*
- * No pass is going to keep more apart, and the last one that had an error had a conflict that a
- * function which releases what its call could hand over asks for: 'asks_args', see note_causes()
- * in pads.c. From the next pass on the function owns such a reference while the call lasts, see
- * hand_over_refs(), and its landing pads release what the frame of the call has no place for.
- * That is no partition. It changes which frame releases, in every pass that follows, and a
- * program that loads without it could load with other landing pads, or not at all: a callee
- * that keeps no copy has no place either. So it is tried where the program would be rejected
- * and nowhere else: what loads without it loads as it did.
- * A function only ever owns more, so this comes to an end.
- * Returns true if a function owns more than before.
+ * Called when the load would end in a reject. A function asks for an argument ('asks_args', see
+ * note_causes() in pads.c) if it releases a reference that its caller holds and the last pass with
+ * an error failed at the landing pad of its call. From the next pass on the function owns that
+ * reference from its entry, see hand_over_refs(). A hand-over can cost a location, where the
+ * caller has one for the pointer and the callee has none, so it is tried only here: a program that
+ * loads without it loads as before. Returns true if a function owns more than before.
  */
 static bool hand_over_more(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
 {
@@ -24469,6 +24467,55 @@ static bool hand_over_more(struct bpf_verifier_env *env, struct bpf_snapshot *in
 	return more;
 }
 
+/*
+ * The answer would be REJECT. What is tried then, each step where the one before it has nothing
+ * more to give:
+ *   - Calls hand over what the last pass with an error asks for, see hand_over_more(). That
+ *     stores nothing at run time.
+ *   - A call clears the hidden slot of a reference that its callee releases, see
+ *     took_ref_of_caller() in pads.c. These are stores on the normal path, so hand-over comes
+ *     first. Once on, it stays on for the load.
+ *   - What was handed over is taken back, once: a callee that holds what it was handed can be
+ *     what stands in the way, where its landing pad would release under a lock of the caller.
+ *     The caller releases then, out of its hidden slots, and from there on calls hand over
+ *     again what the passes ask for.
+ * The last two are only for a load in which a callee released a reference that its call had in
+ * a register, and whose last pass with an error had a landing pad that has no place for a
+ * reference, cannot tell whether it is held, or can call nothing that releases what the frame
+ * holds: any other program is rejected as it was. They happen once per load, and a function
+ * only ever owns more in between, so this comes to an end.
+ * Each step costs at most about as many passes as the round before it took: a round starts from
+ * what is kept apart and ends as soon as the program loads. A program whose calls hand over
+ * again after the take-back pays those rounds a second time.
+ * Returns true if the passes are to go on.
+ */
+static bool try_more(struct bpf_verifier_env *env, struct bpf_snapshot *initial)
+{
+	bool owned = false;
+	int s;
+
+	if (hand_over_more(env, initial))
+		return true;
+	if (!env->ref_conflict || !env->could_take_refs)
+		return false;
+	if (!env->takes_refs) {
+		env->takes_refs = true;
+		if (env->log.level & BPF_LOG_LEVEL2)
+			verbose(env, "calls clear the hidden slots of what their callees release\n");
+		return true;
+	}
+	if (env->handed_back)
+		return false;
+	env->handed_back = true;
+	for (s = 1; s < env->subprog_cnt; s++) {
+		owned |= initial->subprogs[s].owns_args;
+		initial->subprogs[s].owns_args = 0;
+	}
+	if (owned && (env->log.level & BPF_LOG_LEVEL2))
+		verbose(env, "no call hands a reference over\n");
+	return owned;
+}
+
 /*
  *          pass 0: join all numbers
  *                    |
@@ -24502,9 +24549,9 @@ static bool hand_over_more(struct bpf_verifier_env *env, struct bpf_snapshot *in
  * is real, the log has the basic block of an error. Below level 2 the later passes and the
  * path-sensitive runs write no log. The one that gives the log runs once more.
  *
- * Where the answer would be REJECT and the last pass with an error had a conflict that a call
- * which hands a reference to its callee can settle, the callee owns the reference from the next
- * pass on, see hand_over_more(), and the passes go on with what is kept apart.
+ * Before the answer is REJECT, try_more() lets calls hand references over to their callees and
+ * clear hidden slots for what their callees release. If it finds something to try, the passes
+ * continue with what is kept apart.
  */
 static int do_check_all(struct bpf_verifier_env *env)
 {
@@ -24614,7 +24661,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 			continue;
 reject:
 		/* There is more to try: the passes continue, with the limit of the load. */
-		if (!limit && hand_over_more(env, initial)) {
+		if (!limit && try_more(env, initial)) {
 			path_err = 0;
 			guess = logged = false;
 			env->max_cost = load_max_cost;
-- 
2.53.1-Meta

