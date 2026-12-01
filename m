Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099994;
	b=Kx4h9sLOdmaKxJblhBfJJCI1BvriOwTK2C0KUi0+fZ2E66FzPKgcbnWeq5l5omcbs7vt
	 9OdiuM6mQuWXS6J/kUj0m1EjLvhn0PVrQVGyUNlAU8Bl03Yb8Hn38RLLenUu7XiZ1DR3r
	 7b9Ee21oyFt9i2MpbHZFSHHdmazdJtWJU4j0nX+WBvAkhm6gpvUWKo4gWUCbz1qIp5ZU2
	 IZFSheZPz3XYEOD2//qDLkWwe84yvpGrHco/nz543NINUl1aixTFnR2FWT44Wx6kkdE2N
	 kUt+FAn+GYNQ8SLrrQb5FGtmlVE3/jzxLldJcjTIjTt/SrMDSeCl3LeDxCRJlTCY5Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=CNCyL0AOlVUCfSPe54ralh+Z/EEXhuhJugT+uNYY1vs=;
	b=VVCBFPwDkhqLj5RG5IlzVp9mrTWToPBTlQeG5ONuqocU+kzHFNShhhEQPhWQhgZQJlwQ
	 OQ+wOb9NkhxuXZJPj5ByVY78b/5lL2zQXfY2Dv3ZUc42wt9TIOANEf8JFS15WqqAakNiA
	 O2uRBXvAbW2t2hAJPu2kDPjn8nGez3rFNZBruQ/NZfPmxvxwBQpZOkda7x9vDN0Q6+LTa
	 q4/B2JlEz3OSaD0PrBQiCxlUS2Rdf2+HVC0MQ8QUqEjSPkb6c+Ly1r8tFL3LqpL4cqYaC
	 TGCmqPhmf6Svobu2HCUr1l9sC/GjDSpvhGb/PKi/c211Yc2+FQEMe72qStMmOWL6rkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrunHQcD;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1458C606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1458C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrunHQcD
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-863208c7496so3426178a34.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796099992; x=1796704792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CNCyL0AOlVUCfSPe54ralh+Z/EEXhuhJugT+uNYY1vs=;
        b=qrunHQcDqIHVSrIEDf4Ho6fmdWuARicU7M2eM2EzpMVSfhzmQP8YGGcRMZqO/C21UI
         +czFQ0X0fTgiTi4xcJM981pPFdfRTVRN81oDrs2jCrQ6xnNPMELfb9bjvKhRtnOu1m44
         ZHiNJKy4UVRhy+pb/9SbBMYQLzGQKhegA9I7SvVKwG3kVJvAkRK2pJNh3fwdlvtfwbZj
         rGQcN8SBFD1ayg2GHz1zSrZUlcosKzwMVXPmb5NnUORpncvG0dTs8hyBZeCnnjooMTO1
         PzA5H7wTBPzl13qEbbmUlaDUl716x+ef/PwoIySBuLVXkpWXP4KY51I3Z5LOaK48d+jb
         vujw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099992; x=1796704792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CNCyL0AOlVUCfSPe54ralh+Z/EEXhuhJugT+uNYY1vs=;
        b=HYJiwzPlDiVTlTeTV2V+0Nd/JgFrqso5KPsbHdlQXKF960Q+5slOruEZUkbnkfud4x
         jKUO0bTmoPBtWL2kWYGcqZg+923soNRsNVIBtyONxjEDJwgw2GN+oecCFNxgXteCUCU1
         YnfPEYAo184s9tchvj2YARhHKB4cBhTl8O9Yv1pshySWZVksHBNEBjS0ZZjmKPFqc/vC
         hWGYf9T2PB83HcFguuFNKUwmVVD53NIp9d2C0oHv6K+J0n3s28KYuiufttK/s0kxe3gs
         rypHZxNB5/1QwJc25sgJujxyo54iOpWe84Ws9XXMUOPEy+P0t2+W2IR5DY26gTFtS/qe
         NlPA==
X-Gm-Message-State: APuU4Z8zOayavjaMfK7BVry0xhc03GG2j2MBnIghIsWlByCJJAGP/x9C
	filim9Dim+I0Eg79jtmQRy7PKp1Nxq6LmKqKs8b4YPH+jvDdP9eu6aU9FAMyyvWedlQ=
X-Gm-Gg: AZFdTZcrzdGKpHRgfBuriiOwnmpP4u4rmik6HEpibOwD+Fq6jTql6Sm5jzdB0StRcin
	0ZYwKnU5L4+aatEryJmB+6UrwuXcD2OEZqL1rXGIO1LycVDW4EfNAnOyzAOMzVgtFQOfZcdeViS
	UobsgB759kiqqGCTOrAW1b3o5OaVo8d/igsQr9x+5DZZqKPY/1HLpfDIYMV3+EBnFo5o3zj2qGv
	aZAor4zJ9tIAI4w3yvbbqAAz0hfo1u0sU/kaflPnJG9OSgZxTh6PoWBhFu49yePaiNQ4CXjlL7E
	AzJnH7ki0LLsPG1HNW1sU56kdVJ3ifaQ0Z5Km7tqgERFItrFpKRsl7ZIN3Wk95s2z4ASXvTHSLT
	qYmj+IZcPRTC2vFpS+Hqy9XQi9JpI3cT47NIt59XD8Q5Vs7nIazsZZ+vH5XX31bw27/O3PGVkgH
	McpWxNVueNzlvF+2hBkPeIkBSiGyOQbwbv/SK125+ad98qHoVOmf6Y6Y7mWVh+CgqAIzcjQeC09
	V4GLYgjYg8R3LRhd6cJuxure3JhvU1DQ7ZMB+uGsMUH/hevhy2rz86ocROLWsOHwn9Otmn9USfx
	WdnvDoPolW13tMh5rhmZ/817bs3hiAq8xHjRnG4zodtYMecQSq1UAdAm9YupkfOmecx9dwSzjOJ
	YAB9MKnk94tlMoYFlX5f/RMzi95WfsS9lH/dS
X-Received: by 2002:a05:6830:4103:b0:862:7ba1:9b35 with SMTP id 46e09a7af769-8631597709bmr42173386a34.11.1796099992481;
        Mon, 30 Nov 2026 20:39:52 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86385358ca2sm10887333a34.21.2026.11.30.20.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:39:51 -0800 (PST)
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
Subject: [PATCH bpf-next v1 00/73] Cancellations
Date: Tue,  1 Dec 2026 05:38:27 +0100
Message-ID: <cover.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=16036; h=from:subject:message-id; bh=o51kdkncoAe3Kj1suU8BIcI/u0BtYI4lVSEIeyceorE=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb9YjDVUerSNz2Ce0VESundXooc24LXzp3z2hX/+2+Z4z cXXqKGVhEONikBVTZCn5v4/J+ETl70DbZdwwc1iZQIYwcHEKwESYuxkZJngXvch+O+Xr1QP/f3aFzL H5Xx50wzqjTc+M+cKnROHZTYwMrwqW8UlOE/vYND33j2Quk37sGtatCYH/XjLd1e/cocTICwA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The BPF runtime today uses a mix of static analysis and bespoke runtime
checks to guarantee safety while reducing proof obligations for BPF
programs, in order to permit more flexibility. Often, the runtime
encounters cases where the program has entered an error state, and
continuing it is futile. Examples of such instances include a loop runs
past its time slice, a recursion gets too deep, an access to arena
faults, or the program calls bpf_throw().

Today, every case is handled differently. A may_goto that the verifier
adds to a loop only leaves the loop, so the code after the loop has to
be safe without the loop's result. A may_goto of the program (can_loop,
cond_break) jumps to code that continues with half a result.  A load
from arena that faults reads 0 and the program continues.  bpf_throw()
is rejected while the program holds anything.  Recursion checks also do
not halt the execution of a program.

Instead, it would be useful to have a core runtime primitive to halt the
execution of the program at a given point, reclaim all resources it has
acquired during its execution, and optionally, eject it from the system
when supported.

Prior attempts [0][1][2] have aimed at various approaches to resolve
this problem with varying semantics (short-circuiting constructs like
loops that delay program execution and steer execution to exit, or use
object tables generated during verification to feed to the runtime
unwinder).

In this series, we take the approach of treating all of the instances
above as points where a program will halt execution or abort, and treat
them using a unified cancellations mechanism.

When a program is cancelled, every frame on the stack releases what it
holds, and the program returns a value chosen for its type, such as
TC_ACT_SHOT for tc or -EPERM for an LSM hook that returns an errno. The
exception callback can be used to override the return value as a final
resort.

The verifier generates the code that cleans up. An insn at which a
program can be cancelled is a site: a may_goto, the stack check of a
recursive function, an access to arena, a call of bpf_throw(), and every
call whose callee can be cancelled. For each site the verifier emits a
landing pad after the body of the function. The pad releases what the
frame holds at the site and leaves the frame:

	bpf_rcu_read_lock();			   call bpf_rcu_read_lock
	do {					1: ...
		p = bpf_map_lookup_elem(...);	   call bpf_map_lookup_elem
	} while (!p);				   may_goto pad
	v = *p;					   if r0 == 0 goto 1b
	bpf_rcu_read_unlock();			   ...
	return v;				   exit
					      pad: call bpf_rcu_read_unlock
						   r0 = 0
						   exit

A pad takes each pointer from the register or stack slot where the
program keeps it, which costs nothing at run time. This works when every
path to the site keeps the pointer in the same location. When the paths
disagree, or only some of them hold the resource, the function gets a
hidden stack slot, and stores that the verifier emits record the resource
when it is acquired and clear the slot when it is released. When a callee
releases a reference of its caller, the call hands the reference over
where it can, and the callee owns it from its entry, without stores.

Frames are unwound one at a time, and there is no stack walk. A cancelled
frame leaves with cancel_exit and returns to the cancel_goto after its
call, which jumps to the pad of the caller. Only the verifier emits these
two insns. They mirror unwind_exit and unwind_goto, which a program uses
for its own unwinding in C++ or Rust, and like them they are exception
table entries that cost nothing when the callee returns. They are a
separate pair because a landing pad of the program is ordinary code that
may catch and continue running, and a cancelled program must not
continue. A call can therefore end in three ways: the callee returns,
unwinds, or is cancelled. The caller tells them apart by where the callee
returns to. A flag in a register would not do, because it is lost in the
C frame of a helper such as bpf_loop() that sits between a callback and
its caller.

A program with landing pads of its own still gets to clean up. A pad that
can only clean up and continue unwinding, such as a C++ destructor or
Rust drop glue, runs when its frame is cancelled, and generated code then
releases what the frame still holds. A pad that can catch is skipped, and
a generated pad runs in its place.

A struct_ops is told when one of its programs was cancelled and can say
what such a program returns. sched_ext treats a cancelled program as an
error of the scheduler.

A program is cancelled in this way only if it is loaded with CAP_PERFMON,
because landing pads are not hardened against speculation, and only on
x86-64 and arm64.

Patches 1-4 are fixes and preparation. Patches 5-10 give the helpers
that call a callback an unwind label, so that a callback can be unwound
through the helper. Patches 11-22 add the landing pads: RCU and
preemption sections, locks and irq flags, references, iterators and
dynptrs, calls of subprogs and of helpers with a callback. Patches 23-31
add hidden stack slots and handle calls that acquire or release for
their caller, including the hand-over of a reference. Patches 32-37
cancel a program at a fault in arena. Patches 38-47 make bpf_throw()
cancel the program through the landing pads and remove the exception
boundary from the JITs and the stack walk. Patches 48-51 cancel a
program at its own may_goto and add verifier log lines. Patches 52-58
add cancel_goto and cancel_exit. Patches 59-68 run the cleanup pads of a
program on a cancellation. Patches 69-73 tell a struct_ops about a
cancelled program, choose return values for tcp_congestion_ops, and make
sched_ext raise a scheduler error.

  [0]: https://lore.kernel.org/bpf/20240201042109.1150490-1-memxor@gmail.com
  [1]: https://lore.kernel.org/bpf/cover.1794399387.git.memxor@gmail.com
  [2]: https://lore.kernel.org/bpf/20250907230415.289327-1-sidchintamaneni@gmail.com

Alexei Starovoitov (21):
  bpf: Drop the edge after bpf_throw() from the control flow graph
  bpf: Let a state leave its frame at may_goto without an exit insn
  bpf: Emit landing pads that leave RCU sections
  bpf: Release locks and irq flags in landing pads
  bpf: Add unwind_goto after calls of subprogs
  bpf: Let the kernel cancel a program in a global subprog
  bpf: Let the kernel cancel a frame that holds references
  bpf: Let a may_goto that the verifier adds go to its landing pad only
  bpf: Use hidden slots for a pointer that has no location at a site
  bpf: Give unwind_goto a 32 bit offset and prepare it for arena
    accesses
  bpf, arm64: Go to the landing pad when an access to arena faults
  bpf: Let a register be the location of a lock in a global variable
  bpf: Share one landing pad among accesses to arena where nothing is
    held
  bpf: Refuse freplace on a function that can unwind
  bpf: Let landing pads pass on the value of unwind_exit
  bpf: Make bpf_throw() cancel the program through landing pads
  bpf, x86: Remove the exception boundary
  bpf, arm64: Remove the exception boundary
  s390/bpf: Remove the exception boundary
  powerpc64/bpf: Remove the exception boundary
  bpf: Remove the stack walk of bpf_throw()

Kumar Kartikeya Dwivedi (52):
  bpf: Refuse a program that is too large for bpf_prog->pages
  bpf: Require CAP_PERFMON for unwind_exit and unwind_goto
  bpf: Reject bpf_percpu_obj_drop() of a type with special fields
  bpf: Let a helper call its callback with an unwind label
  bpf, x86, arm64: Add landings that redo what follows a helper call
  bpf: Let a callback unwind out of a helper that has an unwind label
  bpf: Let the inlined bpf_loop pass on a callback that unwinds
  bpf: Give the helpers that call a callback an unwind label
  bpf: Let the comparator of bpf_rbtree_add unwind
  bpf: Choose what a cancelled program returns by its type
  bpf: Release references in landing pads
  bpf: Release iterators and dynptrs in landing pads
  bpf: Check pointers for NULL in landing pads
  bpf: Add unwind_goto after helpers with a callback
  bpf: Record why a callee is cancelled when its call gets no landing
    pad
  bpf: Record what each call acquires and releases
  bpf: Add hidden stack slots for landing pads
  bpf: Restore the sections of the call when a frame is cancelled
  bpf: Let hidden slots follow what a subprog does for its caller
  bpf: Let a callee hold a reference that its call hands over
  bpf: Let a call clear the hidden slot of what its callee releases
  bpf: Give a callee a hidden slot for the reference that it is handed
  bpf, x86: Go to the landing pad when an access to arena faults
  bpf: Cancel a program at a fault in arena
  bpf: Keep R0, R6-R9 and the stack live at a call of bpf_throw()
  bpf: Keep a reference of the caller that a function finds NULL
  bpf: Find at a site that a frame holds more than a landing pad
    releases
  bpf: Cancel the program when the time of its own may_goto is up
  bpf: Reject a program that has no landing pad for a fault in arena
  bpf: Log why a call is a site and which functions cannot be cancelled
  bpf: Add cancel_goto and cancel_exit, which only the verifier emits
  bpf: Give the unwind label of a helper a second way in
  bpf, x86: Put the landing of unwind_goto after the function
  bpf, x86: Return to cancel_goto at cancel_exit
  bpf, arm64: Return to cancel_goto at cancel_exit
  bpf: Use cancel_exit to leave a frame that the kernel cancels
  bpf: Check that a helper whose callback may unwind has an unwind label
  bpf: Find the landing pads of a program that can only clean up
  bpf: Don't let hidden stack words turn on the private stack
  bpf: Add a landing pad per site for frames that are cancelled already
  bpf: Verify a cleanup pad for a frame that is cancelled
  bpf: Reject a program whose cleanup pad a cancellation cannot enter
  bpf: Find the code that a cleanup pad can reach
  bpf: Emit the stub, the entry and the remainder of a cleanup pad
  bpf: Let the entry of a cleanup pad save the pointers of the frame
  bpf: Run the cleanup pads of a program when the kernel cancels it
  bpf: End the path at a call of a global subprog that never returns
  bpf: Tell struct_ops when a program was cancelled
  bpf: Tell struct_ops when cancel_exit returns to the kernel
  bpf: Let a struct_ops say what a cancelled program returns
  bpf: Give cancelled tcp_congestion_ops programs values that TCP can
    take
  sched_ext: Treat a cancelled program as a scheduler error

 Documentation/bpf/verifier.rst                |  420 +-
 arch/arm64/net/bpf_jit_comp.c                 |  456 +-
 arch/powerpc/net/bpf_jit.h                    |    2 -
 arch/powerpc/net/bpf_jit_comp.c               |    7 -
 arch/powerpc/net/bpf_jit_comp64.c             |  145 +-
 arch/s390/net/bpf_jit_comp.c                  |   47 +-
 arch/x86/net/bpf_jit_comp.c                   |  499 +-
 include/linux/bpf.h                           |   45 +-
 include/linux/bpf_unwind.h                    |  342 ++
 include/linux/bpf_verifier.h                  |  929 ++-
 include/linux/btf.h                           |    6 +
 include/linux/filter.h                        |   71 +-
 include/uapi/linux/bpf.h                      |   20 +-
 kernel/bpf/Makefile                           |    2 +-
 kernel/bpf/arena.c                            |   28 +-
 kernel/bpf/arraymap.c                         |   14 +-
 kernel/bpf/bpf_iter.c                         |   37 +-
 kernel/bpf/btf.c                              |   43 +
 kernel/bpf/cfg.c                              |  107 +
 kernel/bpf/const_fold.c                       |   22 +-
 kernel/bpf/core.c                             |  149 +-
 kernel/bpf/disasm.c                           |   13 +-
 kernel/bpf/failing_path.c                     |   14 +-
 kernel/bpf/fixups.c                           | 1397 ++++-
 kernel/bpf/flow.c                             |  107 +-
 kernel/bpf/hashtab.c                          |   33 +-
 kernel/bpf/helpers.c                          |  111 +-
 kernel/bpf/join.c                             |   15 +-
 kernel/bpf/liveness.c                         |   95 +-
 kernel/bpf/pads.c                             | 4958 +++++++++++++++++
 kernel/bpf/precision.c                        |   56 +-
 kernel/bpf/ringbuf.c                          |   23 +-
 kernel/bpf/states.c                           |   20 +-
 kernel/bpf/syscall.c                          |   11 +-
 kernel/bpf/task_iter.c                        |   22 +-
 kernel/bpf/verifier.c                         | 2363 ++++++--
 kernel/sched/ext/ext.c                        |   21 +
 net/ipv4/bpf_tcp_ca.c                         |   31 +
 net/sched/bpf_qdisc.c                         |   21 +
 scripts/gdb/linux/bpf.py                      |    4 +-
 tools/include/uapi/linux/bpf.h                |   20 +-
 tools/testing/selftests/bpf/DENYLIST.s390x    |    1 +
 .../testing/selftests/bpf/bpf_experimental.h  |   20 +-
 .../selftests/bpf/prog_tests/arena_stack.c    |    6 +-
 .../selftests/bpf/prog_tests/exceptions.c     |   34 +-
 .../selftests/bpf/prog_tests/may_goto_far.c   |   23 +-
 .../testing/selftests/bpf/prog_tests/stream.c |    3 +-
 .../selftests/bpf/prog_tests/timed_may_goto.c |   89 +-
 .../selftests/bpf/prog_tests/unwind_attach.c  |   15 +-
 .../selftests/bpf/progs/arena_atomics.c       |   96 +-
 .../selftests/bpf/progs/arena_stack_throw.c   |    1 -
 .../bpf/progs/compute_live_registers.c        |    8 +-
 .../selftests/bpf/progs/exceptions_fail.c     |   37 +-
 .../selftests/bpf/progs/jit_insns_arena.c     |   20 +-
 .../selftests/bpf/progs/may_goto_priv_stack.c |    8 +-
 .../selftests/bpf/progs/plain_c_arena_htab.c  |    2 +
 .../bpf/progs/plain_c_arena_strsearch.c       |    2 +
 .../bpf/progs/plain_c_rbtree_search_kptr.c    |    6 -
 .../bpf/progs/plain_c_verifier_arena_large.c  |    2 +
 .../bpf/progs/pro_epilogue_arena_stack.c      |    2 +
 .../selftests/bpf/progs/res_spin_lock_fail.c  |    2 +
 tools/testing/selftests/bpf/progs/stream.c    |   16 +-
 .../selftests/bpf/progs/timed_may_goto.c      |  332 +-
 .../selftests/bpf/progs/timed_may_goto_ext.c  |   22 +-
 .../selftests/bpf/progs/timed_may_goto_user.c |  169 +-
 .../selftests/bpf/progs/verifier_arena.c      |   38 +-
 .../bpf/progs/verifier_arena_large.c          |   51 +-
 .../bpf/progs/verifier_arena_stack.c          |   85 +-
 .../selftests/bpf/progs/verifier_barrier.c    |  141 +-
 .../bpf/progs/verifier_bpf_fastcall.c         |   12 +-
 .../selftests/bpf/progs/verifier_budget.c     |  667 +--
 .../selftests/bpf/progs/verifier_cfg.c        |    4 +-
 .../selftests/bpf/progs/verifier_equations.c  |   11 +-
 .../bpf/progs/verifier_iterating_callbacks.c  |   25 +-
 .../bpf/progs/verifier_jumps_ahead.c          |    2 +-
 .../selftests/bpf/progs/verifier_ldsx.c       |   12 +-
 .../bpf/progs/verifier_linked_scalars.c       |    7 +-
 .../selftests/bpf/progs/verifier_loop_latch.c |   14 -
 .../selftests/bpf/progs/verifier_loop_walk.c  |    2 +
 .../selftests/bpf/progs/verifier_may_goto_1.c |   17 +-
 .../selftests/bpf/progs/verifier_passes.c     |   72 +-
 .../selftests/bpf/progs/verifier_patch_list.c |  101 +-
 .../bpf/progs/verifier_private_stack.c        |   36 +-
 .../selftests/bpf/progs/verifier_stack_arg.c  |    8 +-
 .../selftests/bpf/progs/verifier_stack_ptr.c  |    2 +-
 .../selftests/bpf/progs/verifier_trip_count.c |   26 +-
 .../selftests/bpf/progs/verifier_unwind.c     |   32 +-
 tools/testing/selftests/bpf/verifier/calls.c  |    1 +
 88 files changed, 12435 insertions(+), 2573 deletions(-)
 create mode 100644 include/linux/bpf_unwind.h
 create mode 100644 kernel/bpf/pads.c


base-commit: 0dbb0bea76960c41194677d39da65cdfd9f813ad
-- 
2.53.1-Meta

