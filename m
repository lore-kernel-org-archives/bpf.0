Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804331;
	b=Q4vnTEBnYtHsECJtXJDFI3vPkiI6K+DgGcRhgk9kvYQAeZQxcU6kfbOZsJkQmaa8Rk28
	 zQvWLEnzcWy45MpVvnBq7v2CNtReVpwyOW5mPEvRFCiih4Ulrp7O4T4Q15WIjjQ/94u7T
	 I/TzQj4r6gPtqQdr6ULQsOsQZbmRpy9Y37nNtrHC11pfVXraZq87iKT1md8Gjrf5uFdv1
	 EC0mnvAe/rxUjkXyx3lD0g83cKMn2DSMmaIrSGpiBlOXc1SW48eQpDUfUExAQbvEFn7d0
	 U+niI2muYftspKaR7pckVzjUmRrMySwPG4ANTdBoi3ErX1/Nwnn3pS4+CNyUW7p1JsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wD8W3bTC1I3C+8G2ya/uPXrULVmRiL/hzULTvukmUsk=;
	b=Wir8zjyeVFhDE6TGBBUZpSgxPW/1JaKBodS1a0miBP2PCMkxXzGzEP+FL6k1m+tbxEP7
	 cYR+Y/+pW4ILHtqTLjQLGSI7JEEEG1VZYEbLkGYo1k6GZgUbMLguJhAvsOalFRyiCI6dY
	 W5dxXF8N6AD/6P7U0v56vQ3hDtPq0fxfmVabxFlg+/Jh2Uk4+8symVXxXbyQt2yMEB1/P
	 qqIdE1RByILBTHcefmUmJQCHj83UC9Fa9pikhA9aQt5h7IoyJeoo5+uzdLFmp+MrnWMnm
	 NQ2yDcZQ0RqPWIYK710udAiOprzD6knQW/GFxm9ZFsxj0jobYNWMvwZWWn2LddllL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTPy9ybD;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002EB606A31A
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 22:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTPy9ybD
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f156ce1844so1775234b3a.1
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 14:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804329; x=1798409129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wD8W3bTC1I3C+8G2ya/uPXrULVmRiL/hzULTvukmUsk=;
        b=pTPy9ybDpmMnFgog/BlHSLfklZPeeV16ODIhsCivlNLZLWcsNr/5JFcF6cSU383FMN
         kQhxII2ek8EuUCKJiuhF9Sg2TrkfVt6HL+W09mVtCjfM0AJBI5Cx3Cena8yk9OJA3lzG
         PgsP1mvDlJEV14Ig3rMIDaqIjEEsbdNQ0Pg/FwioSr3HSGetSw/6L+9jOrzOytT99Sog
         bKTjrAeM86M4QTZVOZMNz22NsQeruLJoYyIjCPTW+bh2W16K5V8AcRikeSJhZF4sU6yp
         1hPhOTgWaeuDBOLbXvkjkAs8xVA9bFgKgn4WLNtWwrLyiKyfWwnoZmigYPgKA200whs/
         xIVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804329; x=1798409129;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wD8W3bTC1I3C+8G2ya/uPXrULVmRiL/hzULTvukmUsk=;
        b=bZNZFa8f0lPjsv0zBklI7ysE0Oze7deYfWpNCOzMC4m90ApJp0hGV/1lJlzHxdHnB3
         2oGk/HdKNRZlvhTR+Y175JQXFQuFQO0sbUSR3extwtOuXjsuzDTfC4mKzl+quiVTru+7
         h5XdxoBEhmM6UzaExuJFgLzmF4MaVIsjIlEVwWUatlcmDkuHy4cFS+Yz9+5skgOKLW6b
         /B5hmoF0QjmSwIzd0EeJUdYBg8qQ4oII/jatOzPO7s71jXID63Vnk+c3pTbwYjuPFhNJ
         WRWEB5x907ICEvDDrCtw43rmjrUg6uoVrGMk1btNsjRsSgxHRE6gWENWYiQn+Ci9TuKK
         OI+w==
X-Gm-Message-State: AB4q+uFi6KwnX6otkGR2OHKJaHSE7aesH+13HKXJ5lVKSj7e/CnRtFy+
	SMzjzsgIJ+jIxRjO2A+i4OCCNmAUB/QiF+DW+pZz+hvudtI46Bagcar1
X-Gm-Gg: AZFdTZepKi5Pewmvl9S/2LgfYovZximXnQ7zDlfz3FnNL0molXNGMhVXV7dwKghdIYp
	LofsVR8vcgQ+GoZves2LUV0A9Eq0bhJl9/s115iPabSn3XOjGhTQEgPa578S14salvehJqobYmt
	Ve5fGXXmzoNtdr2gXB+3EqrtDmhgVVcJJTixb1KwurTAmJvFc17EM2JmEUv8ZANA0vb9cLfIi/t
	kFypUSZIaFRpWZ3KEdDwQwre+Yg7+2x/3yb3r4w2ACSkS7HM1LR5jIIN+coma3Jo2+M1qa+j7sU
	WIparGAWLlyW4SXqLG4g6ICH3BvYQNc0Mct16hq6E+lu0IiOD9WdOJ1jmux6XIISDnmDLjYi5nb
	Jybsik+nUtpzvitkYo+Bx63nlZsIIWWqLJIUczs9HVaVEHD/hyWS5XXS+fG+w8DSaHXRfJObXjG
	PivSGrXxQP2KzU9oeKM3D3F7emRSyc+fzFBW9l9+4a87vk4pX5OHvFKb5s74MS0KqZpgIs7rNfh
	oiG05oz9Uo+Mu+T0ucKVL0VYxMRGRpyH1IYj1vyHmw+Jadvt2z5o93IJaQ+plhDecR/oGCVa0Q/
	Srzrkc4x3uM2ZoSrzXnWoEtmc4vv6qN9nJf0CN+sTh4rYcoKi9oYqL51Fun+2gS0tjPrzNP8i0v
	w03qBoZ8GoAyj6S8eSjGqv3IS+skPcPeuA6C7jIQtTyJEWqujWPkySfQsmtX6LqLesMbOKZ7vyG
	blKvnpZD+wL6ZBVBwIfisYuIX6gy2SPPmGswS1bNcR
X-Received: by 2002:a05:6a00:c3c2:b0:8f2:5229:49db with SMTP id d2e1a72fcca58-8f2522952efmr1903170b3a.23.1797804328496;
        Sun, 20 Dec 2026 14:05:28 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm3702467b3a.7.2026.12.20.14.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:05:27 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: torvalds@linux-foundation.org
Cc: bpf@vger.kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [GIT PULL] BPF changes for 7.5
Date: Sun, 20 Dec 2026 22:05:22 +0000
Message-ID: <20261220220522.3340437-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

This pull is much bigger than usual: 90k lines added, 26k removed, and
440 commits from me (356 patches and 84 merges). Half of the new lines
are selftests. Most of the rest is the verifier.

The following changes since commit db76e4b3b62c3466ba829ce49da26324be6ae1f2:

  Merge tag 'bpf-fixes' of git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf (2026-12-16 08:55:11 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git tags/bpf-next-7.5

for you to fetch changes up to 6eb627effe3d01088c29ad34b9d9434141efd8a3:

  Merge branch 'bpf-fewer-and-shorter-rcu-waits-for-tcx-and-netkit' (2026-12-19 21:07:38 +0000)

There are no conflicts with your current tree. There will be two trivial
conflicts with other trees, and maybe a third that needs a build fix.

1. With vfs tree (tag vfs-7.5-rc1.procfs), in include/linux/filter.h

  be3b1d4466a6 ("bpf: Add bpf_kallsyms_query_name()")
from vfs tree adds a prototype right below bpf_get_kallsym(), and
  eb7f20bd44b7 ("bpf: Speed up kallsyms dumps")
from bpf-next changes the arguments of bpf_get_kallsym().
Keep both changes:

  int bpf_get_kallsym(struct bpf_kallsym_cursor *cursor, loff_t pos,
                      bool first, unsigned long *value, char *type, char *sym);
  int bpf_kallsyms_query_name(unsigned int *symnum,
                              const struct kallsyms_name_query *q,
                              unsigned long *value, char *sym);

2. With arm64 tree, in arch/arm64/include/asm/insn.h

  91df52e0ba0a ("arm64: insn: clean-up memory barrier types")
from arm64 tree rewrites enum aarch64_insn_mb_type, and
  5e78ba604d50 ("arm64, insn: Drop the unused outer shareable barrier types")
from bpf-next removes three values from it. Take the enum from arm64
tree as is. That's what Mark did:
https://lore.kernel.org/linux-next/ayAPBqgTKrRA8nLB@sirena.org.uk/

3. With cgroup tree, if Tejun applies this patch for 7.5:
https://lore.kernel.org/bpf/20261215205342.1042564-13-tj@kernel.org/

In kernel/bpf/helpers.c keep the bpf_task_from_signal line and drop the
bpf_throw line. kernel/bpf/verifier.c will merge cleanly, but won't
build, since mark_chain_precision() is gone. Delete the call and 'err'.

Four commits that move AF_XDP tests to selftests/net are shared with
net-next.

----------------------------------------------------------------
Major changes:

- Rewrite the verifier, so that programs can be written in plain C or Rust.

  The old verifier walked every path, gave up after 1M insns and had to
  prove that every loop ends. People worked around it with bpf_for(),
  can_loop, barrier_var() and __always_inline. The new one does data
  flow analysis like a compiler and accepts normal code, like this hash
  table lookup from selftests:
    list_for_each_entry(l, head, hash_node)
            if (l->hash == hash && l->key == key)
                    return l;
  The old verifier couldn't prove that this loop ends and rejected it.
  The new one adds a run-time check.

  The limits of 1M processed insns, 256 functions and 64 maps are gone,
  and so is SCEV that was added in 7.4. Average verification time of
  programs from Cilium, Tetragon, Datadog, etc drops from 23 to 5 ms

- Cancel a program when such a loop runs for too long or an arena access
  faults. The kernel releases the locks and references that the program
  holds. Then LSM returns -EPERM, sched_ext disables the scheduler.
  bpf_throw() now works from any point in the program and releases
  locks and references. (Kumar Kartikeya Dwivedi)

- Let subsystems call struct_ops programs as normal C functions, without
  a trampoline, BPF_PROG() and (void *) casts.

- Add a second stack, in arena, for locals whose address is taken.
  Rust-bpf needs it.

- Share functions between programs instead of copying them into each.

- Let fmod_ret programs return errors from kernel functions that
  already return errors, to block a security bug in a live system.
  It works as a binary decompiler over vmlinux. Currently for x86-64 and
  arm64 only. Gated by CONFIG_BPF_FMODRET_SCAN and is off by default.
  (Anton Protopopov, Alexei Starovoitov)

- Add UHMUL and SHMUL insns: the high half of a 64-bit multiplication
  (Tianci Cao, Yazhou Tang, Shenghao Yuan). Use them to divide by
  constants (Daniel Borkmann)

Other features and fixes:

- Remove samples/bpf that selftests/bpf cover (Alexis Lothoré)

- Emit shorter and faster code in arm64 JIT. Reject invalid operands
  in arm64 insn encoders (Daniel Borkmann)

- Add per-CPU caches to the libarena allocator. Fix quadratic dump of
  BPF symbols in /proc/kallsyms (Emil Tsalapatis)

- Various features and fixes (Ihor Solodrai):
    - Let the kernel keep the old prototype of a kfunc as a variant
    - Emit CO-RE attributes per record in vmlinux.h, so that they work
      with GCC
    - Don't let callback arguments outlive the callback

- Add kfuncs to map, unmap and write user memory of the current task.
  Describe more arguments of inlined functions in BTF (Jiri Olsa)

- Don't skip BPF header option parsing for the ACK of passive TCP Fast
  Open (Kuniyuki Iwashima)

- Report in a log why BPF_LINK_CREATE failed for XDP, tracing and cgroup
  links. Remove bpf_xdp_link_attach_failed tracepoint (Leon Hwang)

- Add bpf_ksock_bind() kfunc. Report memory used by local storage
  elements (Mahe Tardy)

- Check recursion of fentry, fexit and raw_tp programs per task instead
  of per CPU, so that preemption doesn't lose events (Mike Bazov)

- Fix uprobe_multi pid filter after the leader exits and remove
  inherited breakpoints from forked children (Odin Bjerke)

- Add private stack to riscv64 JIT and remove stop_machine() from its
  text poke (Pu Lehui, Chen Pei)

- Build constants inline in arm32 JIT (Ramin Moussavi)

- Support struct_ops in light skeletons (Siddharth Nayyar)

- Fewer and shorter RCU waits in tcx and netkit (Valentin D'Emmanuele,
  Qi Wu)

- Reduce IBPB flushes in the JIT allocator (Viktor Malik, Xu Kuohai)

- Many more fixes and cleanups

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
----------------------------------------------------------------
Ahmad Wicaksono (3):
      Documentation/bpf: Update sockmap docs for mutation restrictions
      Documentation/bpf: Fix stale selftests file references
      selftests/bpf: Remove accidentally committed default.profraw

Alan Maguire (1):
      resolve_btfids: Match the arm64 NOP opcode for LLVM 24 in text_mc

Alejandro Colomar (1):
      bpf: Add missing const

Alexander Mikhalitsyn (1):
      bpf: Use FS_USERNS_DELEGATABLE for bpffs

Alexei Starovoitov (440):
      Merge branch 'bpf-add-uhmul-and-shmul-instructions'
      selftests/bpf: Test the tables that follow patched and removed instructions
      Merge branch 'bpf-replace-bpf_patch_insn_data-with-a-list-of-deferred-patches'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf 7.4-rc1
      bpf: The register of an implicit kfunc argument is not live
      selftests/bpf: Test liveness of an implicit kfunc argument
      Merge branch 'bpf-the-register-of-an-implicit-kfunc-argument-is-not-live'
      bpf: A lookup in an array is not NULL when the largest key is below max_entries
      selftests/bpf: Test array lookups with a key that is not a constant
      Merge branch 'bpf-a-lookup-in-an-array-is-not-null-when-the-largest-key-is-below-max_entries'
      Merge branch 'selftests-bpf-let-the-arena-tests-build-with-gcc'
      Merge branch 'bpftool-make-the-llvm-disassembler-an-optional-runtime-dependency'
      Merge branch 'bpf-fix-three-bugs-around-constant-blinding-and-nop-removal'
      Merge branch 'bpf-follow-up-on-the-patch-list'
      bpf: Keep the range of a packet pointer when a number >= 0 is added
      selftests/bpf: Test range of a packet pointer after a number is added
      bpf: Refuse fexit on an unreliable static subprog that returns in R0: R2
      bpf: Don't trust BTF of a static subprog that reads more registers
      selftests/bpf: Test trampolines on subprogs that take more than BTF says
      bpf: Count stack arguments of a static subprog from its code
      selftests/bpf: Test static subprogs that don't take what BTF says
      bpf: Don't treat a partial spill as widened in scalar evolution
      selftests/bpf: Test loops that change a partial spill
      bpf: Let scalar evolution see loads from read-only maps
      selftests/bpf: Test scalar evolution with a loop bound in .rodata
      bpf: Helpers don't write through ARG_ANYTHING
      selftests/bpf: Test scalar evolution with stack address as ARG_ANYTHING
      bpf: Fold sums of constants and two shifts by 32 in scalar evolution
      selftests/bpf: Test sums of constants and shifts by 32 in scalar evolution
      bpf: Count loops whose first value or bound is a range
      selftests/bpf: Test loops whose first value or bound is a range
      bpf: Describe more registers of a counted loop
      selftests/bpf: Test more registers of a counted loop
      bpf: Compute scev for a loop that has more than 256 exits
      selftests/bpf: Test a loop with 301 exits
      bpf: Describe a 32-bit counter that lives on the stack
      selftests/bpf: Test a 32-bit counter that lives on the stack
      bpf: Count a loop with several back edges
      selftests/bpf: Test loops with several back edges
      bpf: Compute bounds for a shift, a division and a remainder by a range
      selftests/bpf: Test a shift, a division and a remainder by a range
      bpf: Count a loop whose latch is false in the first iteration
      bpf: Count '!=' across 0 in 32 bits and loops that go down
      bpf: Count a loop whose latch tests a flag that a jump sets
      selftests/bpf: Test more latches of counted loops
      bpf: Allow BPF_MAX_SUBPROGS targets of a read from a table of functions
      bpf: Keep the frame of analyze_subprog() small
      bpf: Allow 24 arguments of static subprogs
      selftests/bpf: Test a static subprog with 24 arguments
      bpf: Bump BPF_MAX_SUBPROGS to 1024
      selftests/bpf: Make room in veristat for the stats of 1024 subprogs
      Merge branch 'bpf-more-precision-more-counted-loops-larger-limits'
      bpf: Force BPF_JIT_ALWAYS_ON on x86-64 and arm64
      bpf, arm64: Filter user addresses of BPF_PROBE_MEM loads in the JIT
      selftests/bpf: Test a load from a tagged user address
      Merge branch 'bpf-arm64-keep-bpf_probe_mem-loads-away-from-tagged-user-addresses'
      libbpf: Make arena 4 Gbyte when max_entries is not set
      selftests/bpf: Test the default size of arena
      bpf: Treat addr_space_cast of a pointer that is not in arena as a move
      selftests/bpf: Test addr_space_cast of pointers that are not in arena
      libbpf: Support .bss.addr_space.1 section
      libbpf: Relocate pointers that are stored in arena
      selftests/bpf: Test pointers in arena and .bss.addr_space.1
      bpf: Introduce bpf register BPF_REG_ARENA_SP
      bpf: Add stacks for programs to arena
      bpf, x86: Add BPF_ATOMIC_LOCAL
      bpf: Support BPF_REG_ARENA_SP in the verifier
      bpf, x86: Support BPF_REG_ARENA_SP
      bpf, arm64: Support BPF_REG_ARENA_SP
      selftests/bpf: Add tests for BPF_REG_ARENA_SP
      Merge branch 'bpf-a-stack-in-arena'
      selftests/bpf: Fix bpf_gotox with noipa global func
      bpf: Build the call graph of a prog after the main verification pass
      bpf: Use the call graph to find what runs in a callback
      bpf: Use the call graph to find what gets to a tail call
      bpf: Use the call graph to find callbacks that take a stack in arena
      bpf: Use the call graph to choose subprogs with a private stack
      bpf: Use the call graph to compute the depth of chains of calls
      selftests/bpf: Test what follows from the chains of calls
      bpf: Bump MAX_CALL_FRAMES to 32
      selftests/bpf: Test 32 call frames
      Merge branch 'bpf-check-chains-of-calls-over-the-call-graph-allow-32-frames'
      Merge branch 'bpf-add-user-memory-kfuncs'
      Merge branch 'bpf-disable-private-stacks-for-uprobe-programs'
      bpf: Add may_goto to the loops that the verifier marks
      bpf: Limit depth and time of recursive subprogs at run time
      bpf: Add union and widening of the range of a register
      bpf: Add join of registers and stack slots
      bpf: Add join of verifier states
      bpf: Tell which arguments of a call a join must leave alone
      bpf: Add the data structures of the main pass over the control flow graph
      bpf: Order the insns, find what stops a loop and where may_goto can go
      bpf: Find the registers that hold a number or a pointer to arena
      bpf: Find the registers and stack slots that later checks depend on
      bpf: Add the sets of states at an insn and the entries of functions
      bpf: Compare states of different iterations of a loop
      bpf: Decide which states are not joined
      bpf: Merge the state that arrives into the set at an insn
      bpf: Move states along edges, into loops and subprogs and out of them
      bpf: Make the state after a call from the caller's state and an exit state
      bpf: Enter and leave loops in the main pass, build flow.c
      bpf: Tell the passes over the graph where an added may_goto goes
      bpf: Verify programs as a fixpoint over the control flow graph
      bpf: Keep the count of a loop when a register has no closed form
      bpf: Verify static subprogs on their own
      bpf: Allow recursive subprogs
      bpf: Remove is_state_visited(), bpf_compute_scc() and iter.depth
      bpf: Remove precision tracking
      bpf: Remove prune points, levels of state comparison and pop_stack()
      bpf: Update comments about paths, pruning and explored states
      bpf: Track a pointer to one of a set of functions
      bpf: Callx reads what the subprogs whose address is taken read
      bpf: Keep the first iteration of a counted loop apart
      bpf: What a call returns in each iteration is like what the loop loads
      bpf: Find where the jumps of a loop stop a number
      bpf: A loop is one iteration shorter behind the jump that counts it
      bpf: Give the places of a back edge to the jumps that count
      bpf: Count a loop whose exit tests a copy of the counter
      bpf: Allow tail calls and LD_ABS in subprogs that return void
      bpf: A part of a pointer that is spilled is a number
      bpf: 32-bit add to a pointer and pointer op pointer make a number
      selftests/bpf: Adjust tests to log lines that are gone
      selftests/bpf: Adjust tests to new verdicts, messages and order
      selftests/bpf: Test states that are not joined
      selftests/bpf: Test static subprogs that are verified on their own
      selftests/bpf: Test loops that are counted, walked or widened
      selftests/bpf: Test progs that run out of budget
      selftests/bpf: Test callx of one of a set of functions
      selftests/bpf: Test pointers that become numbers and subprogs that return void
      selftests/bpf: Test progs without bpf_for(), zero, can_loop and such
      Merge branch 'bpf-a-verifier-that-joins-states'
      bpf: Leave a number alone that wraps in front of the jump that counts
      selftests/bpf: Test a number that wraps in front of the jump that counts
      selftests/bpf: Skip the stack walker of verifier_loop_latch with GCC
      selftests/bpf: Skip plain_c_test_wakeup_source without the kfuncs
      selftests/bpf: Expect GCC's first error in test_alloc_double_release
      selftests/bpf: Skip plain_c_arena_race without zap_vma_range() in BTF
      selftests/bpf: Run the plain C tests with an arena serially
      bpf: A join must leave the cookie of bpf_throw() alone
      selftests/bpf: Test a flag that goes with the cookie of bpf_throw()
      Merge branch 'bpf-fixes-for-the-verifier-that-joins-states'
      bpf: Don't attach to a subprog that is called in a recursion
      bpf: Walk a short loop for what it loads if something looks at it
      selftests/bpf: Test short loops that carry what they load
      bpf: Take the end of the verifier log out and append it later
      bpf: Keep one basic block in the level 1 log and print the way to it
      Merge branch 'bpf-one-basic-block-and-the-way-to-it-in-the-level-1-log'
      selftests/bpf: Don't include <linux/ptrace.h> in BPF progs
      Merge branch 'bpf-various-arm64-bpf-jit-improvements'
      bpf: Model 32-bit shifts and divisions exactly in scalar evolution
      bpf: Construct scalar evolution expressions without allocations
      bpf: Don't join dead registers in scalar evolution
      bpf: Simplify scalar evolution expressions at construction
      bpf: Give SSA names to the values that scalar evolution does not track
      bpf: Compute scalar evolution expressions for whole subprogs
      bpf: Mark the attr argument of bpf_sys_bpf() as MEM_WRITE
      bpf: Include older frames in a fill through an imprecise stack pointer
      bpf: Detect a dead branch when a range and var_off don't overlap
      bpf: Don't treat half of a 64-bit spill as a 32-bit spill on big endian
      bpf: Refine registers linked by scalar evolution at conditional jumps
      bpf: Value number the phis of scalar evolution
      selftests/bpf: Test registers linked by scalar evolution
      bpf: Recompute a pointer after the jump that bounds its index
      selftests/bpf: Test a pointer computed before its index is bounded
      bpf: Promote memory behind a pointer to SCEV registers
      selftests/bpf: Test the memory of a caller that a jump tests
      bpf: Find a copy of an induction variable without scalar ids
      bpf: Compute scalar evolution expressions in irreducible loops
      bpf: Remove sync_linked_regs(), refine by scalar evolution only
      bpf: Recognize copies of a scalar by their ranges in flow_join_makes_up()
      bpf: Stop assigning ids to scalars
      bpf: Remove scalar ids from regsafe()
      bpf: Remove scalar ids from the join of states
      bpf: Remove scalar ids from the log and from bpf_verifier.h
      bpf: Support sign-extended 32-bit linear scalar evolution
      selftests/bpf: Test loops with a sign-extended 32-bit induction variable
      Merge branch 'bpf-find-linked-registers-by-scalar-evolution-remove-scalar-ids'
      bpf: Don't WARN on a register invariants violation
      bpf: Add const, sub, zext32 and sext32 operations to cnum
      bpf: Add struct scalar
      bpf: Add scalar_add() and four more operations on struct scalar
      bpf: Compute the backedge-taken count on cnum, in one function
      bpf: Count a '!=' latch if the step divides the distance
      selftests/bpf: Test the backedge-taken count on struct scalar
      Merge branch 'bpf-struct-scalar-and-one-backedge-taken-count-on-it'
      bpf: Don't keep a spilled pointer for a read that sees only bytes
      selftests/bpf: Test spilled pointers that only bytewise reads can reach
      bpf: Don't leave map_ptr in the address of an arena variable
      bpf: Make the operations on a scalar take struct scalar
      bpf: Split scalar_alu() out of adjust_scalar_min_max_vals()
      selftests/bpf: Test a jump that compares two pointers
      bpf: Take the outermost common base of two linked expressions
      bpf: Treat 'r1 &= 0xff' as a zero extension in scalar evolution
      bpf: Add scalar_intersect()
      bpf: Evaluate expressions by the transfer functions of the main pass
      bpf: Evaluate the expression of a linked register
      selftests/bpf: Test the evaluation of linked expressions
      Merge branch 'bpf-evaluate-scalar-evolution-expressions-in-the-state-after-a-jump'
      Merge branch 'bpf-libarena-allocator-improvements'
      Merge branch 'normalize-enum-values-in-libbpf-and-bpftool'
      Merge https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux 7.4-rc2+
      Merge tag 'bpf-net-xsk-move' of https://git.kernel.org/pub/scm/linux/kernel/git/kuba/linux
      Merge branch 'bpf-scope-callback-arguments-to-their-frame'
      selftests/bpf: Don't depend on the width of a BTF id in verifier_live_stack
      resolve_btfids: Describe machine instructions with LLVM's MC layer
      resolve_btfids: Fold the constants of a select without a branch
      resolve_btfids: Say which registers an instruction reads
      resolve_btfids: Don't list an error that follows work on an argument
      Merge branch 'bpf-fmod_ret-for-each-function-that-returns-errors'
      bpf: Quiet two smatch warnings in the verifier
      resolve_btfids: Don't list -EBUSY next to -EINPROGRESS
      bpf: Stop a load only when the loader is killed or has to freeze
      bpf: Fail the load when there is no memory
      bpf: Give a syscall program the largest context when it does tail calls
      bpf: Do not inline bpf_loop() when its callback is dead code
      bpf: Dump programs that have more than 524288 insns
      bpf: Resolve BTF structs and arrays first
      bpf: Remove the limits on maps, BTFs and fd_array of a program
      bpf: Do not scan all maps for each insn and each subprog
      bpf: Remove the limits on kfuncs of a program
      bpf: Remove the limits on tables of functions
      libbpf: Size the tables of the loader program from the object
      bpf: Relax jumps that patches push out of range
      bpf: Keep the call graph in lists of edges
      bpf: Find the effects of callees on the call graph
      bpf: Link the decl tags of a type
      bpf: Remove BPF_MAX_SUBPROGS
      bpf: Walk each type once when looking for special fields
      bpf: Raise the limit on the length of BTF names
      bpf: Find dominators in O(n log n)
      selftests/bpf: Test programs above the old limits
      selftests/bpf: Test limits of the load with raw programs
      Merge branch 'bpf-remove-the-limits-on-maps-kfuncs-subprogs-and-special-fields'
      bpf, x86: Count the size of a trampoline, do not emit it
      selftests/bpf: Don't use BPF_MAX_TRAMP_LINKS
      bpf: Remove BPF_MAX_TRAMP_LINKS
      bpf, x86, arm64: Fit the return value of a prog to the return type
      selftests/bpf: Test the width of the value of an fmod_ret program
      Merge branch 'bpf-trampolines-the-size-of-the-image-the-type-of-the-return-value'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf 7.4-rc3
      bpf: Look for bpf_clone_redirect() once in check_recursion()
      bpf: Make stack liveness faster
      bpf: Delete the old main pass of the verifier
      bpf: Delete scalar evolution
      bpf: Limit the cost and the memory of a load
      bpf: Record what each insn reads and writes
      bpf: Name an id after the xreg that has it
      bpf: Do not fail a check because a state has fewer values
      bpf: Check fixups in the main pass and keep a snapshot of them
      bpf: Reject a program with a call that needs two rewrites
      bpf: Put a barrier where no mask fits
      bpf: Keep more of what is known about a number
      bpf: Remember how many bytes of a packet are checked
      bpf: Mark a state that no run of the program has
      bpf: Peel the first trips of a loop and join the other trips
      bpf: Add equations and their arithmetic
      bpf: Keep a table of equations in each state
      bpf: Refine all related numbers after a jump
      bpf: Make equations from ALU, spill, fill and call insns
      bpf: Delete the equations that say nothing
      bpf: Compare states by join_key, then by value
      bpf: Continue a pass after an unproven insn
      bpf: Find the xregs that an unproven insn depends on
      bpf: Keep two states apart if data and control deps differ
      bpf: Join any two states that have the same join_key
      bpf: Check the equations when a state is pruned or joined
      bpf: Guess the equations of a join
      bpf: Prune or join each state that arrives
      bpf: Order the pending states and free the states that are done
      bpf: Get the trip count from the trip index
      bpf: Give a loop a checked trip count or may_goto
      bpf: Use the equations in the join rule
      bpf: Verify a static function once for each instance
      bpf: Partition the states after an error
      bpf: Reproduce an error on one path, with no joins
      bpf: Do not let a join raise what a program requires
      bpf: Verify in passes
      bpf: Make a returned pointer to the stack unreadable
      bpf: Keep two states apart if a live xreg has two types
      bpf: Check the body of a counted loop once
      bpf: Refine the copies of a number that AND or OR splits
      bpf: Allow a range of offsets for a constant string
      bpf: Keep spilled pointers at a range of stack offsets
      selftests/bpf: Adjust tests to the new log text
      selftests/bpf: Adjust tests that get another verdict or may_goto
      selftests/bpf: Test barriers and far pointers
      selftests/bpf: Test passes, instances, precision and the failing path
      selftests/bpf: Test equations
      bpf, docs: Rewrite verifier.rst
      Merge branch 'bpf-verify-in-passes-with-equations-in-the-state'
      bpf: Fix the build without CONFIG_NET
      bpf: Do not skip trips if the bound moves
      bpf: Mark a skip of trips as a guess if a 32-bit value wraps
      bpf: Do not lose the failing path if only an equation differs
      bpf: Drop a path of a path-sensitive run that is out of frames
      bpf: Return -ENOMEM if the next partition has no memory
      bpf: Replay an offloaded program with the precision of the good pass
      Merge branch 'bpf-fixes-for-the-verifier-passes'
      Merge branch 'libbpf-fix-co-re-relocations-of-unsigned-32-bit-enum-values'
      bpf: Force BPF_JIT on x86-64 and arm64
      Merge branch 'documentation-bpf-fix-stale-references-in-map-docs'
      Merge branch 'bpf-use-an-on-stack-pt_regs-in-the-raw-tracepoint-helpers'
      Merge branch 'riscv-bpf-add-bpf-private-stack-support'
      Merge branch 'do-not-tag-selected-functions-as-fmodret-targets'
      Merge branch 'fix-unaligned-enum-values-in-btf_dump'
      Merge branch 'bpf-add-log-support-for-tracing-link_create'
      bpf: Count outgoing stack arguments in the combined stack size
      bpf: Require CAP_PERFMON for recursion
      bpf: Fix reference leaks in struct_ops programs
      bpf: Allow only fentry on a subprog that can throw
      Merge branch 'bpf-fixes-for-calls-struct_ops-and-bpf_throw'
      Merge branch 'bpf-fix-8-byte-alignment-of-map-values'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf 7.4-rc4
      selftests/bpf: Fix build with clang 24
      Merge branch 'bpf-fix-async-callback-use-after-free-on-map-deletion'
      Merge branch 'bpf-account-for-local-storage-map-elements-memory'
      Merge branch 'tag-fmod_ret-functions-that-return-err_ptr'
      Merge branch 'selftests-bpf-fix-uprobe_autoattach-test'
      Merge branch 'bpf-do-not-follow-__iomem-pointers'
      Merge branch 'bpf-support-struct_ops-in-light-skeletons'
      Merge branch 'bpf-check-recursion-per-task-for-preemptible-programs'
      bpf: Drop the edge after bpf_throw() from the control flow graph
      bpf: Let a state leave its frame at may_goto without an exit insn
      bpf: Emit landing pads that leave RCU sections
      bpf: Release locks and irq flags in landing pads
      bpf: Add unwind_goto after calls of subprogs
      bpf: Let the kernel cancel a program in a global subprog
      bpf: Let the kernel cancel a frame that holds references
      bpf: Let a may_goto that the verifier adds go to its landing pad only
      bpf: Use hidden slots for a pointer that has no location at a site
      bpf: Give unwind_goto a 32 bit offset and prepare it for arena accesses
      bpf, arm64: Go to the landing pad when an access to arena faults
      bpf: Let a register be the location of a lock in a global variable
      bpf: Share one landing pad among accesses to arena where nothing is held
      bpf: Refuse freplace on a function that can unwind
      bpf: Let landing pads pass on the value of unwind_exit
      bpf: Make bpf_throw() cancel the program through landing pads
      bpf, x86: Remove the exception boundary
      bpf, arm64: Remove the exception boundary
      s390/bpf: Remove the exception boundary
      powerpc64/bpf: Remove the exception boundary
      bpf: Remove the stack walk of bpf_throw()
      Merge branch 'cancellations'
      Merge branch 'bpf-per-task-recursion-follow-ups-for-struct_ops-and-preempt_rt'
      bpf: Prepare for many main programs in one load
      bpf: Check many main programs in one set of insns
      bpf: Generate landing pads for many main programs
      bpf: Take entries at BPF_PROG_LOAD
      libbpf, bpftool: Share subprogs between programs
      libbpf: Share subprogs in light skeletons
      selftests/bpf: Test programs that share subprogs
      Merge branch 'bpf-share-subprogs-between-programs'
      Merge branch 'libbpf-skip-host-proc-kallsyms-for-typeless-ksyms-in-gen_loader'
      Merge branch 'riscv-bpf-miscellaneous-jit-optimizations'
      Merge branch 'selftests-bpf-fix-flaky-verifier_arena_large-big_alloc3'
      bpf: Remove unused fields of struct bpf_map_owner
      bpf: Limit the passes of an entry to the functions that it calls
      bpf: Check a global function once for all entries
      selftests/bpf: Test global functions that are checked once
      Merge branch 'bpf-speed-up-loads-with-entries'
      bpf: Keep the lowest offset of a stack pointer that moves up
      bpf: Let bpf_dynptr_from_mem() take memory that nothing invalidates
      bpf: Join pointers to values of two maps
      selftests/bpf: Test walks over the stack and joins of map values
      Merge branch 'bpf-keep-fewer-states-apart-because-of-pointers'
      Merge branch 'bpf-move-ipis-out-of-pack_mutex-and-reduce-ibpb-flushes'
      libbpf, bpftool: Keep places of programs and maps in light skeletons
      libbpf: Do not map an arena in gen_loader
      libbpf: Clear the stack of a loader without a helper
      selftests/bpf: Test places of programs and maps in a light skeleton
      Merge branch 'libbpf-fixes-for-light-skeletons'
      selftests/bpf: Don't depend on the expansion of may_goto
      selftests/bpf: Wait longer in parallel tests of libarena
      bpf: Keep the state of may_goto per invocation
      bpf, x86: Keep the state of may_goto in %r11
      bpf, arm64: Keep the state of may_goto in x24
      bpf: Keep the state of may_goto in the task on other archs
      selftests/bpf: Test may_goto state across calls and clobbers of %r11
      Merge branch 'bpf-keep-the-state-of-may_goto-in-a-register'
      libbpf: Bind the arena to programs of a light skeleton
      selftests/bpf: Test that a light skeleton binds the arena
      Merge branch 'libbpf-bind-the-arena-to-programs-of-a-light-skeleton'
      bpf: Load the arena base once per invocation
      bpf, x86: Emit short prologue for subprogs
      bpf, x86: Turn calls in tail position into jumps
      bpf, x86: Use return thunk for ITS only where it's needed
      bpf, x86: Combine pairs of insns
      bpf, arm64: Emit short frames for subprogs
      selftests/bpf: Test JITed calls of subprogs
      Merge branch 'bpf-make-calls-of-subprogs-cheaper-on-x86-and-arm64'
      bpf: Factor out the state of a register loaded from ctx
      bpf: Let struct_ops programs take arguments
      bpf, x86, arm64: Emit the CFI hash of a struct_ops member
      bpf: Call struct_ops programs without trampolines
      selftests/bpf: Test struct_ops programs that are called directly
      Merge branch 'bpf-call-struct_ops-programs-without-trampolines'
      Merge branch 'bpf-use-gcc-s-__arena-keyword-for-the-bpf-arena'
      Merge branch 'kallsyms-speed-up-bpf-kallsyms-dumps'
      Merge branch 'follow-ups-for-cancellations'
      bpf: Recover from misaligned atomics on PTR_TO_MEM
      selftests/bpf: Test a misaligned atomic on PTR_TO_MEM
      resolve_btfids: Ignore padding symbols
      resolve_btfids: Scan the functions in threads
      resolve_btfids: Decode compares and conditions
      resolve_btfids: Untag functions whose result is ignored
      resolve_btfids: Keep the tags of entry points
      resolve_btfids: Untag functions that must not fail
      resolve_btfids: Remove the status errnos that a caller tests for
      resolve_btfids: Follow an errno through a spill
      resolve_btfids: Treat a store through an argument as a side effect
      resolve_btfids: Check indirect call sites
      resolve_btfids: Do not tag functions that return size_t
      resolve_btfids: Remove -EINTR and -EEXIST from all tags
      resolve_btfids: Move the excluded names to a deny list file
      selftests/bpf: Test the rules that remove errnos from fmod_ret tags
      selftests/bpf: Prepare the fmod_ret tag tests for more rules
      resolve_btfids: Untag teardown and completion functions
      resolve_btfids: Untag functions that are not expected to fail
      selftests/bpf: Test the heuristics for fmod_ret tags
      resolve_btfids: Untag filesystem transaction and writeback functions
      selftests/bpf: Test fmod_ret tags in transactions and writeback
      resolve_btfids: Add more functions to the fmod_ret deny list
      Merge branch 'resolve_btfids-untag-fmod_ret-targets-that-are-unsafe-to-skip'
      Merge branch 'samples-bpf-drop-perf-event-samples'
      Merge branch 'bpf-reject-a-pointer-as-the-offset-register-of-bpf_ld_ind'
      Merge branch 'bpf-tcp-don-t-skip-parsing-3whs-ack-of-passive-tfo'
      Merge git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf 7.4-rc7
      Merge branch 'libbpf-set-map-in-map-slots-after-all-maps-are-created'
      Merge branch 'bpf-extend-btf_kind_loc_param-address'
      Merge branch 'bpf-add-log-support-for-perf-link_create'
      bpf: Don't speculate past fd type checks
      Merge branch 'bpftool-make-per-cgroup-struct_ops-visible'
      Merge branch 'samples-bpf-drop-many-kprobe-based-samples'
      Merge branch 'bpf-x86-skip-ibpb-flush-on-cpus-without-unprivileged-cbpf'
      Merge branch 'selftests-bpf-a-few-small-follow-up-fixes-for-perf_event_helpers'
      Merge branch 'bpf-reject-a-negative-ctx-offset-in-tracepoint-programs'
      Merge branch 'bpf-remove-uprobe_multi-breakpoints-from-forked-children'
      Merge branch 'bpf-fix-rhash-batch-cursor-loss'
      Merge branch 'bpf-keep-the-upper-half-of-32-bit-results-zero'
      Merge branch 'bpf-fewer-and-shorter-rcu-waits-for-tcx-and-netkit'

Alexis Lothoré (eBPF Foundation) (18):
      selftests/bpf: Port test_ftrace.sh to test_progs
      samples/bpf: Drop stale test_overhead build rule
      selftests/bpf: Rename pe_preserve_elems test to perf_event_helpers
      selftests/bpf: Add tests for other bpf_perf_ helpers
      samples/bpf: Drop the trace_event sample
      samples/bpf: Drop the tracex6 sample
      samples/bpf: Drop sampleip example
      samples/bpf: remove already dropped tests from gitignore
      samples/bpf: drop the trace_output sample
      samples/bpf: drop the tracex1 sample
      samples/bpf: drop the tracex3 sample
      samples/bpf: drop the tracex4 sample
      samples/bpf: drop the tracex5 sample
      samples/bpf: drop the offwaketime sample
      samples/bpf: drop the lathist sample
      selftests/bpf: use proper assert on returned fd
      selftests/bpf: make sure that the tested perf program had the opportunity to run once
      selftests/bpf: drop duplicate close in perf_event_helpers test

Andrea Parri (1):
      bpf, lsm: Fix cgroup shim selection for socket hooks

Andrey Grodzovsky (6):
      libbpf: Reject gen_loader set after PREPARE step.
      libbpf: Free func_info, line_info and subprogs in bpf_program__exit()
      libbpf: Support declarative manual load via SEC("!...") prefix
      selftests/bpf: Convert veristat to BPF_PROG_LOAD_STRATEGY_MANUAL
      selftests/bpf: Test arena autobind with BPF_PROG_LOAD_STRATEGY_MANUAL
      libbpf: Clean up BPF program manual loading

Andrii Nakryiko (13):
      Merge branch 'selftests-bpf-libarena-compatibility-fixups'
      Merge branch 'bpf-add-syscall-common-attrs-support-for-xdp-link_create'
      Merge branch 'libbpf-fix-struct-and-union-zero-detection-in-btf-dumper'
      Merge branch 'selftests-bpf-make-strobemeta-and-pyperf-robust-to-branch-reordering'
      Merge branch 'libbpf-bpf-program-manual-loading'
      Merge branch 'libbpf-follow-ups-to-bpf-program-manual-loading'
      Merge branch 'bpftool-per-record-co-re-attributes-in-the-c-dump'
      Merge branch 'selftests-bpf-fix-d_path-check_mem_access-and-drop-check'
      Merge branch 'set-the-minimum-required-pahole-version-to-v1-24'
      Merge branch 'improvements-to-access-module-btf-with-bpf_token'
      Merge branch 'libbpf-fix-co-re-integer-type-matching'
      Merge branch 'libbpf-poison-an-alu-relocation-whose-value-does-not-fit-in-the-imm'
      Merge branch 'libbpf-support-kernel-side-kfunc-variants'

Anton Protopopov (26):
      resolve_btfids: Read the code of an ELF file by address
      resolve_btfids: Find the definitions that reach the return value
      resolve_btfids: Tag the functions that return errors
      bpf: Allow fmod_ret on tagged functions and check the return value
      bpf: Require the JIT for fmod_ret programs on tagged 64-bit targets
      selftests/bpf: Test fmod_ret on tagged functions
      selftests/bpf: Test the tag of vmlinux with do_epoll_create()
      resolve_btfids: Do not tag functions which work on BPF objects
      resolve_btfids: Do not tag kfuncs and helpers
      resolve_btfids: Exclude a set of functions by name
      resolve_btfids: Exclude bpf_*() and __bpf_*() of vmlinux
      resolve_btfids: Exclude the code of kernel/bpf and of the JIT
      selftests/bpf: Test functions which must have no fmod_ret tag
      bpf: Require the JIT for fmod_ret programs on 64-bit functions
      bpf: Remove a wrong comment about fmod_ret targets
      bpf: Allow only NULL or ERR_PTR() from fmod_ret on pointer functions
      bpf: Check fmod_ret return values of tagged pointer targets in 64 bits
      resolve_btfids: Do not count errors translated to NULL
      resolve_btfids: Tag the functions that return ERR_PTR()
      resolve_btfids: Do not tag seq_file operations
      resolve_btfids: Do not tag functions whose callers break on a skip
      selftests/bpf: Test fmod_ret on functions that return a pointer
      libbpf: Do not merge FUNCs of split BTF into base BTF
      selftests/bpf: Test FUNCs of split BTF in dedup
      bpf: Reject fmod_ret programs on functions which return void
      selftests/bpf: Test fmod_ret on a security hook which returns void

Arnd Bergmann (1):
      bpf: Reduce kernel stack usage in bpf_guess_first_trips()

Arsalan Yavari (1):
      bpftool: Fix address comparison in kernel_syms_cmp()

Chen Pei (3):
      riscv: bpf: Add BPF private stack support
      selftests/bpf: Enable private stack tests for riscv64
      selftests/bpf: Test a private stack together with stack arguments

Chris Mason (3):
      bpf: Don't let the task iterator reach freed tasks
      bpf: Add bpf_task_real_parent()
      selftests/bpf: Test bpf_task_real_parent()

Daniel Borkmann (30):
      bpf, arm64: Remove unused A64_BL, A64_BTI_C and A64_LDR32LIT
      bpf, arm64: Free the offset table of a subprog in bpf_jit_free
      bpf, arm64: Free the private stack when a pass over the image fails
      bpf, arm64: Emit ISB SY in the speculation barriers
      arm64, insn: Reject sign extending loads of 64 bits
      bpf, arm64: Keep the ll/sc atomics address apart from the old value
      bpf, arm64: Measure backward branches from the branch itself
      arm64, insn: Reject invalid and unpredictable operands in the encoders
      bpf, arm64: Widen the branch offsets before scaling them to bytes
      arm64, insn: Add the LDUR/STUR and TBZ/TBNZ encodings
      bpf: Divide by constants via uhmul and shmul in the verifier
      bpf, arm64: Consolidate the load and store emission into a helper
      bpf, arm64: Use the unscaled forms for negative and unaligned offsets
      bpf, arm64: Store zero immediates from the zero register
      bpf, arm64: Zero extend the arena offset in register offset accesses
      bpf, arm64: Adjust compares with unencodable immediates by one
      bpf, arm64: Materialize immediates with fewer instructions
      bpf, arm64: Shorten the tail call sequence
      bpf, arm64: Use mov or mvn for AND, OR and XOR with all ones
      bpf, arm64: Use cbz, cbnz, tbz and tbnz for zero, sign and bit tests
      bpf, arm64: Multiply by constants with shifts, adds and subs
      selftests/bpf: Let the arm64 private stack check skip the BTI pad
      selftests/bpf: Test the verifier's division by constants
      selftests/bpf: Extend the JIT instruction tests for arm64 encodings
      bpf: Orphan prefetched sk on skb_do_redirect
      arm64, insn: Reject ADRP offsets that wrap in the encoder
      arm64, insn: Reject a status register for the exclusive loads
      arm64, insn: Drop the unused outer shareable barrier types
      arm64, insn: Widen the ADRP offset helpers to the reach of ADRP
      arm64, insn: Reject offsets out of reach in aarch64_set_branch_offset()

Eduard Zingerman (1):
      selftests/bpf: increase timeout for timed_may_goto/nested

Eishun KONDOH (shun159) (1):
      bpf: Report RCU-tasks quiescent states in array and hash map alloc/free loops

Emil Tsalapatis (16):
      libarena: Remove in-code licenses
      selftests/bpf: libarena: Make allocator growth on alloc failure optional
      selftests/bpf: libarena: Add explicit buddy_grow() call
      selftests/bpf: libarena: Make zero variable type __u32 instead of u32
      bpf: Recover page faults across all arenas
      selftests/bpf: libarena: Add bulk buddy allocation helpers
      selftests/bpf: Add a parallel buddy allocator benchmark
      selftests/bpf: libarena: Make spinlock trylock match arena_spin_unlock
      selftests/bpf: libarena: Raise arena spinlock CPU limits
      selftests/bpf: libarena: Add buddy per-CPU caches
      selftests/bpf: libarena: Handle NMI reentrancy
      selftests/bpf: libarena: Refill local caches in batches
      selftests/bpf: libarena: Add a transfer cache
      selftests/bpf: libarena: Cover buddy cache fast paths
      rbtree_latch: Add lower-bound lookup
      bpf: Speed up kallsyms dumps

Felix Fietkau (1):
      bpf: Fix alignment of memory allocator objects on 32-bit archs

Feng Yang (2):
      bpf: Add sleepable version of bpf_get_stack in raw_tp_prog_func_proto and tp_prog_func_proto
      selftests/bpf: Test faulting build IDs from a sleepable raw tracepoint

Hang Zhengyang (1):
      selftests/bpf: Fix file_reader/on_open_non_sleepable_first on overlayfs

Haowen Deng (2):
      libbpf: Fix integer matching in CO-RE relocations
      selftests/bpf: Cover CO-RE integer type differences

Hungyu Lin (10):
      bpftool: Avoid sign extension in unsigned enum JSON dumps
      selftests/bpf: Account for zero extensions in patch list expectations
      bpf: Use 64-bit writes when inlining bpf_loop
      libbpf: Normalize enum values according to signedness
      bpftool: Preserve unsigned enum values in data dumps
      selftests/bpf: Cover enum signedness in data dumps and map fields
      libbpf: Fix dumping enum bitfields on big-endian
      libbpf: Fix sign extension of unaligned enums in btf_dump_get_enum_value()
      libbpf: Fix zero detection of enum bitfields in BTF dumper
      selftests/bpf: Dump unaligned enums and a zeroed fs_context

Ihor Solodrai (32):
      Revert "libbpf: Render the arena type tag with its address space"
      libbpf: Look up BTF strings without making BTF modifiable
      bpftool: Dump C through a split BTF
      selftests/bpf: Build BTF fixtures in btf_to_tmpfile()
      selftests/bpf: Cover unknown BTF header-extension bytes in bpftool C dumps
      libbpf: Let decl tags override how btf_dump renders type tags
      libbpf, bpftool, resolve_btfids: Dump kflagged BTF tags as is
      selftests/bpf: Cover type tag rendering overrides in btf_dump
      selftests/bpf: Cover legacy arena type tags in bpftool C dumps
      bpftool: Apply __bpf_relocatable per record on BTF dump
      bpftool: Skip __bpf_relocatable on verifier-rewritten context types
      bpftool: Emit __bpf_static_offset on verifier-rewritten context types
      selftests/bpf: Cover record attributes in bpftool BTF dumps
      selftests/bpf: Cover context and socket accesses through vmlinux.h
      bpftool: Document __bpf_relocatable and __bpf_static_offset
      bpftool: Render the arena type tag as __bpf_arena
      selftests/bpf: Cover the arena type tag in bpftool C dumps
      Revert "libbpf: Fix use-after-free in btf__add_type"
      libbpf: Drop btf_dump details from the BTF docs
      bpftool: Replace the type tag override table with two checks
      bpf: Share map-backed callback register setup
      bpf: Rely on callback frame initialization defaults
      bpf: Scope the bpf_user_ringbuf_drain() dynptr to its callback frame
      selftests/bpf: Cover the user ringbuf callback dynptr lifetime
      bpf: Scope the bpf_for_each_map_elem() array key to the callback frame
      selftests/bpf: Cover callback-frame map key lifetime
      resolve_btfids: Include libbpf_internal.h in main.c
      sched_ext: Prefer ___v2 kfunc names in compat.bpf.h
      libbpf: Resolve kfunc variants by prototype
      selftests/bpf: Test kfunc variant selection by prototype
      resolve_btfids: Reject ambiguous kfunc variants
      docs/bpf: Describe how to change a kfunc's prototype

Jared Kangas (1):
      bpf: fix incorrect type_id example in comment

Jiayuan Chen (8):
      libbpf: Fix stale raw data after btf__relocate()
      bpftool: Fix exit code of "link show" for a single link
      bpftool: Show the cgroups a struct_ops is attached to
      bpf: Allow querying all struct_ops attached to a cgroup
      selftests/bpf: Test cgroup struct_ops query without type_id
      bpftool: Show struct_ops attached to a cgroup
      bpf: lwt: fix NULL deref in IPv6 reroute
      selftests/bpf: test lwt_xmit reroute of an IPv4-in-IPv6 encap

Jiri Olsa (17):
      bpf: Honor const on generic kfunc memory arguments
      bpf: Add user memory kfuncs
      selftests/bpf: Add get_procmap_info helper
      selftests/bpf: Test const kfunc memory arguments
      selftests/bpf: Test user memory mmap kfuncs
      selftests/bpf: Test user memory page exec
      selftests/bpf: Test bpf_copy_to_user kfunc
      selftests/bpf: Test user memory kfunc errors
      bpf: Reject multi kprobe programs in perf event attach
      bpf: Disable private stacks for untagged kprobe programs
      bpf: Allow section name for BTF_KIND_LOC_PARAM address
      bpf: Allow dereference of BTF_KIND_LOC_PARAM address
      libbpf: Add btf__add_loc_param_opts function
      bpftool: Show section of section-relative address location
      selftests/bpf: Add section-relative address to bpftool btf dump test
      selftests/bpf: Add dereferenced address to bpftool btf dump test
      libbpf: Make flags a parameter of btf__add_loc_param_opts

Jonathan Bastari Thamrin (4):
      selftests/bpf: Wait for wq callback before checking ok_sleepable
      selftests/bpf: Replace d_path CHECK() with ASSERT_*()
      selftests/bpf: Use memfd_create instead of mkstemp in d_path
      bpftool: Skip cgroups removed during cgroup tree walk

Jose Fernandez (Anthropic) (1):
      bpf: Make bpf_lsm_get_retval_range() return void

Kumar Kartikeya Dwivedi (63):
      selftests/bpf: Cap the CPUs taking part in the rqspinlock stress test
      Merge branch 'fix-ring-buffer-callback-consumption'
      rqspinlock: Keep claiming the lock while the queue head is still the tail
      compiler_types: Emit a BTF type tag for __iomem
      bpf: Treat __iomem pointers as scalars
      selftests/bpf: Test loads through __iomem pointers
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
      bpf: Record why a callee is cancelled when its call gets no landing pad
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
      bpf: Find at a site that a frame holds more than a landing pad releases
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
      bpf: Don't let hidden stack words turn on the private stack
      bpf: Tell struct_ops when a program was cancelled
      bpf: Tell struct_ops when cancel_exit returns to the kernel
      bpf: Let a struct_ops say what a cancelled program returns
      bpf: Give cancelled tcp_congestion_ops programs values that TCP can take
      sched_ext: Treat a cancelled program as a scheduler error
      Merge branch 'follow-up-fixes-for-arm64-insn-encoder'
      bpf: Don't repeat a pass because the main program can be cancelled
      bpf: Mark R0 as a scalar after a void global subprog unwinds
      bpf: Don't mark R2 live at a bpf_throw() call that ends a subprog
      bpf: Don't log a limit that a failed pass did not hit
      bpf: Keep the cache of checked unwind labels across passes
      bpf: Fix the reason logged for a callback that cannot be cancelled
      bpf: Fix kCFI failure on bpf_prog_report_cancelled() in the interpreter
      bpf: Drop the unused state argument of sub_no_slots()
      HID: bpf: Fail the operation when the kernel cancels a program
      selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
      bpf: Drop the unused aux data buffer of bpf_insert_sites()
      bpf: Raise the limit of releases in a landing pad to 64
      bpf: Read the clock for run time stats in program order

Kuniyuki Iwashima (2):
      bpf: tcp: Don't skip bpf_skops_parse_hdr() for 3WHS ACK of Passive TFO.
      bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr() for 3WHS ACK of Passive TFO.

Kurt Lin (1):
      selftests/bpf: Keep memcg test page cache off overlayfs

Langston Barrett (1):
      bpf: Size the tail call frame when selecting the runtime

Leon Hwang (16):
      bpf: Add syscall common attrs support for link_create
      bpf: Add syscall common attrs support for xdp link_create
      bpf: Retire tracepoint bpf_xdp_link_attach_failed
      libbpf: Factor out __sys_bpf_fd helper
      libbpf: Add log_opts support for bpf_link_create
      selftests/bpf: Add tests to verify link_create logs
      bpf: Add log support for tracing link_create
      bpf: Add log support for tracing_multi link_create
      bpf: Add log support for iter link_create
      bpf: Add log support for cgroup prog link_create
      libbpf: Add log_opts support for BPF_TRACE_ITER
      selftests/bpf: Test tracing and cgroup link creation logs
      bpf: Log invalid flags and target fds for perf link_create
      bpf: Add log support for kprobe_multi link_create
      bpf: Add log support for uprobe_multi link_create
      selftests/bpf: Test perf event and multi-probe link creation logs

Luis Gerhorst (2):
      bpf: Reject a pointer as the offset register of BPF_LD_IND
      selftests/bpf: Test a pointer as the offset register of BPF_LD_IND

Luis Vieira (2):
      libbpf: Fix struct and union zero detection in BTF dumper
      selftests/bpf: Add regression test for BTF dump zero detection

Maciej Fijalkowski (4):
      selftests/bpf: drop the test_progs AF_XDP wrapper
      selftests: net: add a generic rule for BPF skeletons
      selftests: xsk: move the AF_XDP test suite to selftests/net
      selftests: net: move xdp_hw_metadata from selftests/bpf

Mahe Tardy (7):
      libbpf: Reject excessive program counts in generated loaders
      libbpf: Enforce program limit only for loaded programs
      bpf: Add bpf_ksock_bind() kfunc
      selftests/bpf: Test bpf_ksock_bind() kfunc
      bpf: Reuse local storage map link and unlink helpers
      bpf: Account for local storage map elements memory
      selftests/bpf: Test task storage memory accounting

Mark Korenberg (3):
      bpftool: Fix disposal of the LLVM disassembler context
      bpftool: Don't require a disassembler to dump a JITed program to a file
      bpftool: Make the LLVM disassembler an optional runtime dependency

Mehmet Rıfat Özkal (2):
      libbpf: Fix elf_resolve_syms_offsets() for binaries without .symtab
      libbpf: Validate the return type of FUNC_PROTO

Mike Bazov (12):
      bpf: Don't WARN when bpf_perf_event_output() nests too deep
      bpf: Limit nesting of mmap_read_trylock() in BPF helpers
      bpf: Use an on-stack pt_regs in the raw tracepoint helpers
      bpf: Avoid per-CPU private stack in preemptible tracing progs
      bpf: Mark programs that keep per-CPU state
      bpf: Check program recursion per task via bpf_ctx
      bpf: Remove the per-CPU recursion counter of programs
      selftests/bpf: Add preemption recursion test for tracing programs
      bpf: Refuse struct_ops programs with a private stack in prog arrays
      bpf: Keep a per-CPU counter for marked programs on PREEMPT_RT
      selftests/bpf: Test private-stack struct_ops progs in prog arrays
      selftests/bpf: Expect marked programs to drop B on PREEMPT_RT

Mykyta Yatsenko (6):
      selftests/bpf: Check the strobemeta variable read instead of its location
      selftests/bpf: Keep payload offset for missing strobemeta strings
      selftests/bpf: Exit the pyperf frame loop once frame_ptr is NULL
      bpf: Specialize inlined lookups for more htab types
      selftests/bpf: Let __skip() report SKIP for a return value
      selftests/bpf: Fix flaky verifier_arena_large/big_alloc3

Odin Bjerke (4):
      bpf: Fix uprobe_multi pid filter once the thread group leader exits
      selftests/bpf: Add uprobe_multi leader exit test
      bpf: Remove inherited uprobe_multi breakpoints outside the target
      selftests/bpf: Add uprobe_multi fork removal test

Paul Moses (1):
      bpf: check and set TCP congestion control from the same name

Pu Lehui (4):
      riscv, bpf: Fix forward jump offset calculation during JIT passes
      riscv, bpf: Reuse tailcall epilogue across tailcall sites
      riscv, bpf: Eliminate stop_machine in bpf_arch_text_poke with per-image PLT
      riscv, bpf: Remove arch_bpf_trampoline_skip

Puranjay Mohan (1):
      bpf: Invalidate freed prog pack memory without holding pack_mutex

Qi Wu (1):
      bpf, mprog: Defer RCU synchronization until peer reuse

Qiliang Yuan (21):
      bpf: Add a list of deferred instruction patches
      bpf: Remap the verifier state through the patch list
      bpf: Queue the rewrites of bpf_do_misc_fixups()
      bpf: Let the patch list remove instructions
      bpf: Move the bpf_opt_*() passes to the patch list
      bpf: Allow patching an instruction twice through the patch list
      bpf: Teach the patch list to insert in front of an instruction
      bpf: Move bpf_convert_ctx_accesses() to the patch list
      bpf: Move the remaining verifier rewrites to the patch list
      bpf: Blind constants through the patch list
      bpf: Remove the old instruction patching code
      selftests/bpf: Test jumps around patched instructions
      bpf: Put the line info back when the JIT falls back after blinding
      bpf: Keep the barrier of a nospec insn when removing nops
      bpf: Finalize the verifier log after the runtime is selected
      selftests/bpf: Cover a nospec jump that becomes a nop
      selftests/bpf: Test log_true_size with an error from blinding
      bpf: Document the aux data rules of patched instructions
      selftests/bpf: Run the patch list tests with bpf_jit_harden off
      selftests/bpf: Match the insn number of the out-of-range message
      selftests/bpf: Cover a second patch with a jump behind a barrier

Quan Sun (1):
      bpf, lsm: Mark nullable hook arguments in BTF

Ramin Moussavi (1):
      bpf, arm32: Build constants inline instead of using a literal pool

Ricardo B. Marlière (SUSE) (1):
      selftests/bpf: Fix kallsyms parsing with long Rust symbols

Roman Gushchin (1):
      libbpf: Fix return value on memory allocation failure

Sanghyun Park (1):
      bpf: Do not trust arguments of post-callback tracepoints

Sechang Lim (1):
      bpf: Reject sleepable struct_ops programs without check_member

Shihuang Liu (2):
      bpf: Reject offloaded maps as map-in-map inner maps
      bpf: Reject maps without iter_seq_info in bpf_iter_attach_map

Siddharth Nayyar (4):
      bpf: Support struct_ops with object BTF
      libbpf: Support struct_ops in light skeleton loader
      bpftool: Generate attach and detach for struct_ops in light skeletons
      selftests/bpf: Add light skeleton struct_ops tests

Slava Imameev (3):
      libbpf: BPF program load strategy enum
      libbpf: BPF programs manual loading and attaching
      selftests/bpf: Cover BPF program load strategies and manual loading

Swarn Priya (2):
      bpf: Zero-extend 32-bit ALU results whose range is not computed
      selftests/bpf: Test 32-bit results whose range is not computed

Tamir Duberstein (6):
      libbpf: Honor zero consume bounds
      libbpf: Prevent NULL callback crash
      libbpf: Reject overwrite callback use
      selftests/bpf: Test ring buffer consumption with a zero bound
      selftests/bpf: Test the ring buffer consumer with a NULL sample callback
      selftests/bpf: Test that callbacks reject an overwritable ring buffer

Thiébaud Weksteen (3):
      libbpf: Skip BPF token preparation when generating loader
      libbpf: Skip reading /proc/kallsyms for typeless ksyms in gen_loader
      selftests/bpf: Test missing strong typeless ksym in light skeleton

Thorsten Blum (1):
      bpf: Use isdigit() in bpf_bprintf_prepare()

Tianci Cao (3):
      bpf: Add UHMUL and SHMUL instructions
      bpf, x86: JIT UHMUL and SHMUL on x86-64
      bpf: Add verifier support for UHMUL and SHMUL

Tianyi Chen (4):
      selftests/bpf: Look up unpinned maps by ID in bpftool_maps_access
      selftests/bpf: Check returned keys in map batch validators
      bpf: Report lost RHASH batch traversal keys as EAGAIN
      selftests/bpf: Cover RHASH batch cursor loss

Tiezhu Yang (4):
      selftests/bpf: Enable signed overflow and small value tests for LoongArch
      selftests/bpf: Fix uprobe_autoattach test
      selftests/bpf: Define FUNC_REG_ARG_CNT for LoongArch
      selftests/bpf: Remove unused arch macros in bpf_misc.h

Tobias Philipp (3):
      bpf: Align lpm_trie map values to 8 bytes
      bpf: Align devmap values to 8 bytes
      selftests/bpf: Check that map values are 8-byte aligned

Toke Høiland-Jørgensen (6):
      bpf: Allow BPF_*_GET_NEXT_ID permission checks to pass with bpf_token
      libbpf: Add bpf_get_next_id_opts() function
      libbpf: Call bpf_object_prepare_token() when setting attach target
      libbpf: Pass in token_fd when iterating kernel BTF objects
      selftests/bpf: Explicitly disable token in token/obj_priv_freplace_prog_fail test
      selftests/bpf: Add test for attaching fentry to a module with bpf_token

Valentin D'Emmanuele (3):
      bpf: Use synchronize_net() in tcx_entry_sync() and netkit_entry_sync()
      netkit: Do not wait for a grace period in netkit_release_all()
      bpf, tcx: Do not wait for a grace period in tcx_uninstall()

Viktor Malik (3):
      bpf: Put unprivileged cBPF in separate packs for JIT-spraying mitigation
      bpf, x86: Skip IBPB flush on CPUs without unprivileged cBPF
      bpf: Keep one cBPF pack allocated for systems with nohz_full CPUs

Vineet Gupta (19):
      selftests/bpf: Don't count skipped reg_bounds cases as skipped tests
      selftests/bpf: Build callx tests with GCC that defines __BPF_FEATURE_CALLX
      selftests/bpf: Don't pass clang-only warning flags to GCC
      selftests/bpf: Make arena_base() opaque to GCC's -Warray-bounds
      selftests/bpf: Spell the addr_space_cast address spaces in decimal
      selftests/bpf: Write the mixed arena/scalar ALU tests in asm
      selftests/bpf: Drop the arena guards and tag the tests that need arena
      selftests/bpf: Cast explicitly in the struct_ops arena triggers
      selftests/bpf: Cast explicitly in the arena subprog and callback faults
      bpf: Keep the 32-bit range across a no-op sign extension
      selftests/bpf: Test sign extensions of a range and of a linked register
      bpftool, selftests/bpf: Use GCC's __arena keyword for the BPF arena
      selftests/bpf: Run the arena tests with GCC's __arena keyword
      percpu: Do not put btf_type_tag on per-cpu variable declarations
      libbpf: Set map-in-map slots after all maps are created
      libbpf: Reject a map-in-map slot that holds a map not created
      selftests/bpf: Link an outer map ahead of its inner map
      bpf: Reject a negative ctx offset in tracepoint programs
      selftests/bpf: Test tracepoint ctx reads at a negative insn offset

Wei-chung Hsu (1):
      bpf, btf: allow pointer-sized ctx loads for bpf_iter on 32-bit kernels

Xu Kuohai (1):
      bpf: Reduce branch predictor flush and move it out of pack_mutex

Yazhou Tang (4):
      bpf, arm64: JIT UHMUL and SHMUL
      bpf, riscv: JIT UHMUL and SHMUL on RV64
      bpf: Refactor ALU instruction variant validation
      selftests/bpf: Add bytecode tests for UHMUL and SHMUL

Yonghong Song (8):
      libbpf: Fix CO-RE relocations of unsigned 32-bit enum values
      selftests/bpf: Test CO-RE relocations of unsigned 32-bit enum values
      lib/Kconfig.debug: Set the minimum required pahole version to v1.24
      kbuild, bpf: Remove CONFIG_PAHOLE_HAS_LANG_EXCLUDE
      libbpf: Fix ALU relocation check for a local value with bit 31 set
      libbpf: Poison an ALU relocation whose value does not fit in the imm
      selftests/bpf: Test enum value relocations of an ALU imm
      selftests/bpf: Fix arena_htab segfault when the program fails

Yun Lu (7):
      bpf: Mark task work FREED before detaching it
      bpf: Check task work value membership before scheduling
      selftests/bpf: Test task work scheduling on a deleted value
      bpf: Invalidate async callbacks before detaching them
      bpf: Check async callback membership and user references
      selftests/bpf: Test wq callback setup after deletion and user release
      selftests/bpf: Run all summarization freplace cases

Zhenwen Liang (1):
      bpf: Clear rb node owner with release in bpf_rbtree_remove

 Documentation/admin-guide/sysctl/net.rst           |     3 +
 Documentation/bpf/bpf_design_QA.rst                |    13 +-
 Documentation/bpf/btf.rst                          |    29 +-
 Documentation/bpf/kfuncs.rst                       |   130 +-
 Documentation/bpf/linux-notes.rst                  |     4 +-
 Documentation/bpf/llvm_reloc.rst                   |     4 +-
 Documentation/bpf/map_lpm_trie.rst                 |     6 +-
 Documentation/bpf/map_sockmap.rst                  |    18 +-
 .../bpf/standardization/instruction-set.rst        |    37 +-
 Documentation/bpf/verifier.rst                     |  2288 +++-
 Documentation/networking/af_xdp.rst                |     6 +-
 Documentation/networking/filter.rst                |     3 +-
 Documentation/networking/xsk-tx-metadata.rst       |     2 +-
 Documentation/process/changes.rst                  |     4 +-
 MAINTAINERS                                        |     4 +-
 arch/arm/net/bpf_jit_32.c                          |   119 +-
 arch/arm/net/bpf_jit_32.h                          |     3 +
 arch/arm64/Kconfig                                 |     1 +
 arch/arm64/include/asm/insn.h                      |    36 +-
 arch/arm64/kernel/alternative.c                    |     4 +-
 arch/arm64/lib/insn.c                              |   241 +-
 arch/arm64/net/bpf_jit.h                           |    78 +-
 arch/arm64/net/bpf_jit_comp.c                      |  1690 ++-
 arch/arm64/net/bpf_timed_may_goto.S                |    20 +-
 arch/loongarch/net/bpf_timed_may_goto.S            |     9 +-
 arch/powerpc/net/bpf_jit.h                         |     2 -
 arch/powerpc/net/bpf_jit_comp.c                    |     7 -
 arch/powerpc/net/bpf_jit_comp64.c                  |   145 +-
 arch/powerpc/net/bpf_timed_may_goto.S              |    10 +-
 arch/riscv/net/bpf_jit.h                           |    26 +-
 arch/riscv/net/bpf_jit_comp32.c                    |     5 +-
 arch/riscv/net/bpf_jit_comp64.c                    |   257 +-
 arch/riscv/net/bpf_jit_core.c                      |   133 +-
 arch/riscv/net/bpf_timed_may_goto.S                |     8 +-
 arch/s390/net/bpf_jit_comp.c                       |    65 +-
 arch/s390/net/bpf_timed_may_goto.S                 |     2 +-
 arch/sparc/net/bpf_jit_comp_64.c                   |     7 +-
 arch/x86/Kconfig                                   |     1 +
 arch/x86/kernel/cpu/bugs.c                         |     8 +-
 arch/x86/net/bpf_jit_comp.c                        |  1696 ++-
 arch/x86/net/bpf_timed_may_goto.S                  |    17 +-
 drivers/hid/bpf/hid_bpf_struct_ops.c               |    18 +
 drivers/net/netkit.c                               |    11 +-
 include/linux/bpf-cgroup.h                         |     6 +-
 include/linux/bpf.h                                |   467 +-
 include/linux/bpf_lsm.h                            |     9 +-
 include/linux/bpf_mprog.h                          |    27 +-
 include/linux/bpf_unwind.h                         |   342 +
 include/linux/bpf_verifier.h                       |  2321 +++-
 include/linux/btf.h                                |     6 +
 include/linux/cnum.h                               |     5 +
 include/linux/compiler_types.h                     |    10 +-
 include/linux/filter.h                             |   380 +-
 include/linux/netdevice.h                          |     3 +-
 include/linux/percpu-defs.h                        |     2 +-
 include/linux/rbtree_latch.h                       |    43 +-
 include/linux/sched.h                              |     2 +
 include/linux/tnum.h                               |     2 -
 include/linux/trace_events.h                       |    19 +-
 include/net/tcx.h                                  |     2 +-
 include/trace/events/xdp.h                         |    17 -
 include/uapi/linux/bpf.h                           |    63 +-
 include/uapi/linux/btf.h                           |    10 +-
 init/Kconfig                                       |     2 +-
 kernel/bpf/Kconfig                                 |    31 +-
 kernel/bpf/Makefile                                |     8 +-
 kernel/bpf/arena.c                                 |   288 +-
 kernel/bpf/arraymap.c                              |    50 +-
 kernel/bpf/backtrack.c                             |  1052 --
 kernel/bpf/bpf_insn_array.c                        |    36 +-
 kernel/bpf/bpf_iter.c                              |    68 +-
 kernel/bpf/bpf_local_storage.c                     |    41 +-
 kernel/bpf/bpf_lsm.c                               |    21 +-
 kernel/bpf/bpf_lsm_proto.c                         |   112 +
 kernel/bpf/bpf_struct_ops.c                        |   320 +-
 kernel/bpf/btf.c                                   |   663 +-
 kernel/bpf/cfg.c                                   |   651 +-
 kernel/bpf/cgroup.c                                |    96 +-
 kernel/bpf/check_btf.c                             |    23 +-
 kernel/bpf/cnum.c                                  |     8 +
 kernel/bpf/cnum_defs.h                             |    11 +
 kernel/bpf/const_fold.c                            |    33 +-
 kernel/bpf/core.c                                  |  1322 ++-
 kernel/bpf/devmap.c                                |     3 +-
 kernel/bpf/diagnostics.c                           |    83 +-
 kernel/bpf/diagnostics.h                           |     7 +-
 kernel/bpf/disasm.c                                |    53 +-
 kernel/bpf/equation.c                              |  2423 ++++
 kernel/bpf/equation.h                              |   199 +
 kernel/bpf/equation_join.c                         |  1505 +++
 kernel/bpf/failing_path.c                          |   271 +
 kernel/bpf/fixups.c                                |  3453 ++++--
 kernel/bpf/flow.c                                  |  1871 +++
 kernel/bpf/hashtab.c                               |   187 +-
 kernel/bpf/helpers.c                               |   370 +-
 kernel/bpf/inode.c                                 |    68 +-
 kernel/bpf/join.c                                  |   281 +
 kernel/bpf/liveness.c                              |   709 +-
 kernel/bpf/log.c                                   |    58 +-
 kernel/bpf/loops.c                                 |   550 +-
 kernel/bpf/lpm_trie.c                              |    22 +-
 kernel/bpf/map_in_map.c                            |     7 +-
 kernel/bpf/map_iter.c                              |     4 +
 kernel/bpf/memalloc.c                              |     8 +-
 kernel/bpf/mmap_unlock_work.h                      |    16 +-
 kernel/bpf/offload.c                               |     3 +
 kernel/bpf/pads.c                                  |  3846 +++++++
 kernel/bpf/precision.c                             |  1855 +++
 kernel/bpf/precision.h                             |   139 +
 kernel/bpf/ringbuf.c                               |    23 +-
 kernel/bpf/rqspinlock.c                            |    37 +-
 kernel/bpf/scev.c                                  |  2945 -----
 kernel/bpf/states.c                                |  1842 +--
 kernel/bpf/stream.c                                |    38 +-
 kernel/bpf/syscall.c                               |   687 +-
 kernel/bpf/task_iter.c                             |    25 +-
 kernel/bpf/tcx.c                                   |    13 +-
 kernel/bpf/tnum.c                                  |    11 -
 kernel/bpf/token.c                                 |    12 +-
 kernel/bpf/trampoline.c                            |    99 +-
 kernel/bpf/verifier.c                              | 11296 ++++++++++++-------
 kernel/events/core.c                               |    13 +-
 kernel/fork.c                                      |     4 +-
 kernel/kallsyms.c                                  |     9 +-
 kernel/sched/ext/ext.c                             |    21 +
 kernel/trace/bpf_trace.c                           |   337 +-
 lib/Kconfig.debug                                  |    13 +-
 net/bpf/test_run.c                                 |    29 +-
 net/core/bpf_ksock.c                               |    32 +
 net/core/dev.c                                     |     8 +-
 net/core/filter.c                                  |    14 +-
 net/core/lwt_bpf.c                                 |     6 +-
 net/ipv4/bpf_tcp_ca.c                              |    31 +
 net/ipv4/bpf_tcp_ops.c                             |    20 +-
 net/ipv4/tcp_input.c                               |    10 +-
 net/netfilter/xt_bpf.c                             |     2 +-
 net/sched/bpf_qdisc.c                              |    40 +
 samples/bpf/.gitignore                             |    14 -
 samples/bpf/Makefile                               |    40 -
 samples/bpf/lathist_kern.c                         |    99 -
 samples/bpf/lathist_user.c                         |   130 -
 samples/bpf/offwaketime.bpf.c                      |   141 -
 samples/bpf/offwaketime_user.c                     |   153 -
 samples/bpf/sampleip_kern.c                        |    38 -
 samples/bpf/sampleip_user.c                        |   234 -
 samples/bpf/syscall_nrs.c                          |    24 -
 samples/bpf/trace_event_kern.c                     |    79 -
 samples/bpf/trace_event_user.c                     |   352 -
 samples/bpf/trace_output.bpf.c                     |    29 -
 samples/bpf/trace_output_user.c                    |   105 -
 samples/bpf/tracex1.bpf.c                          |    47 -
 samples/bpf/tracex1_user.c                         |    50 -
 samples/bpf/tracex3.bpf.c                          |   100 -
 samples/bpf/tracex3_user.c                         |   183 -
 samples/bpf/tracex4.bpf.c                          |    54 -
 samples/bpf/tracex4_user.c                         |    96 -
 samples/bpf/tracex5.bpf.c                          |    93 -
 samples/bpf/tracex5_user.c                         |    98 -
 samples/bpf/tracex6.bpf.c                          |    81 -
 samples/bpf/tracex6_user.c                         |   222 -
 scripts/Makefile.btf                               |     3 +-
 scripts/gdb/linux/bpf.py                           |     4 +-
 scripts/gen-btf.sh                                 |    10 +
 tools/bpf/bpftool/Documentation/bpftool-btf.rst    |    78 +-
 tools/bpf/bpftool/Documentation/bpftool-cgroup.rst |     4 +
 .../bpftool/Documentation/bpftool-struct_ops.rst   |     3 +-
 tools/bpf/bpftool/Documentation/common_options.rst |    10 +-
 tools/bpf/bpftool/Makefile                         |    16 +-
 tools/bpf/bpftool/btf.c                            |   223 +-
 tools/bpf/bpftool/btf_dumper.c                     |    23 +-
 tools/bpf/bpftool/cfg.c                            |     4 +
 tools/bpf/bpftool/cgroup.c                         |    61 +-
 tools/bpf/bpftool/common.c                         |    26 +-
 tools/bpf/bpftool/gen.c                            |    77 +-
 tools/bpf/bpftool/jit_disasm.c                     |    88 +-
 tools/bpf/bpftool/link.c                           |     7 +-
 tools/bpf/bpftool/main.h                           |     2 +
 tools/bpf/bpftool/prog.c                           |    41 +-
 tools/bpf/bpftool/struct_ops.c                     |   109 +-
 tools/bpf/bpftool/xlated_dumper.c                  |     7 +-
 tools/bpf/resolve_btfids/.gitignore                |     1 +
 tools/bpf/resolve_btfids/Build                     |    22 +
 tools/bpf/resolve_btfids/Makefile                  |    26 +-
 tools/bpf/resolve_btfids/btf_colors.c              |    11 -
 tools/bpf/resolve_btfids/btf_colors.h              |     4 -
 tools/bpf/resolve_btfids/fmodret.c                 |   425 +
 tools/bpf/resolve_btfids/fmodret.h                 |    12 +
 tools/bpf/resolve_btfids/fmodret_calls.c           |   511 +
 tools/bpf/resolve_btfids/fmodret_deny.list         |   307 +
 tools/bpf/resolve_btfids/fmodret_scan.c            |   399 +
 tools/bpf/resolve_btfids/fmodret_scan.h            |    92 +
 tools/bpf/resolve_btfids/image.c                   |   255 +
 tools/bpf/resolve_btfids/image.h                   |    66 +
 tools/bpf/resolve_btfids/llvm-mc.sh                |    59 +
 tools/bpf/resolve_btfids/main.c                    |    93 +-
 tools/bpf/resolve_btfids/text_flow.c               |   293 +
 tools/bpf/resolve_btfids/text_flow.h               |   106 +
 tools/bpf/resolve_btfids/text_insn.h               |   124 +
 tools/bpf/resolve_btfids/text_mc.cpp               |   493 +
 tools/bpf/resolve_btfids/text_mc.h                 |   129 +
 tools/bpf/resolve_btfids/text_mc_arm64.c           |   162 +
 tools/bpf/resolve_btfids/text_mc_x86.c             |   186 +
 tools/bpf/resolve_btfids/text_retval.c             |   174 +
 tools/include/uapi/linux/bpf.h                     |    63 +-
 tools/include/uapi/linux/btf.h                     |    10 +-
 tools/lib/bpf/bpf.c                                |   140 +-
 tools/lib/bpf/bpf.h                                |    25 +-
 tools/lib/bpf/bpf_gen_internal.h                   |    15 +-
 tools/lib/bpf/btf.c                                |   232 +-
 tools/lib/bpf/btf.h                                |    25 +-
 tools/lib/bpf/btf_dump.c                           |    53 +-
 tools/lib/bpf/elf.c                                |     4 +-
 tools/lib/bpf/gen_loader.c                         |   342 +-
 tools/lib/bpf/libbpf.c                             |  1074 +-
 tools/lib/bpf/libbpf.h                             |   111 +-
 tools/lib/bpf/libbpf.map                           |     6 +
 tools/lib/bpf/libbpf_internal.h                    |     6 +
 tools/lib/bpf/linker.c                             |    21 +-
 tools/lib/bpf/relo_core.c                          |    66 +-
 tools/lib/bpf/ringbuf.c                            |    50 +-
 tools/sched_ext/include/scx/compat.bpf.h           |    48 +-
 tools/testing/selftests/bpf/.gitignore             |     3 +-
 tools/testing/selftests/bpf/DENYLIST.s390x         |     1 +
 tools/testing/selftests/bpf/Makefile               |    41 +-
 tools/testing/selftests/bpf/Makefile.buildvars     |    12 +-
 tools/testing/selftests/bpf/Makefile.skel          |    10 +-
 tools/testing/selftests/bpf/bench.c                |     4 +
 .../testing/selftests/bpf/benchs/bench_libarena.c  |   118 +-
 .../selftests/bpf/benchs/run_bench_libarena.sh     |    16 +
 tools/testing/selftests/bpf/bpf_experimental.h     |    20 +-
 .../selftests/bpf/bpftool_btf_dump_sorted.expected |    59 +-
 .../bpf/bpftool_btf_dump_unsorted.expected         |    59 +-
 tools/testing/selftests/bpf/build_id.h             |    13 +
 tools/testing/selftests/bpf/config                 |     2 +
 tools/testing/selftests/bpf/default.profraw        |   Bin 160 -> 0 bytes
 .../bpf/libarena/benchs/bench_malloc.bpf.c         |   112 +
 .../bpf/libarena/include/bpf_arena_common.h        |    28 +-
 .../bpf/libarena/include/bpf_arena_spin_lock.h     |    42 +-
 .../bpf/libarena/include/libarena/buddy.h          |    60 +
 .../bpf/libarena/include/libarena/common.h         |     6 +-
 .../bpf/libarena/selftests/test_buddy.bpf.c        |   265 +
 .../libarena/selftests/test_parallel_bitmap.bpf.c  |     2 +-
 .../libarena/selftests/test_parallel_spmc.bpf.c    |     2 +-
 .../testing/selftests/bpf/libarena/src/asan.bpf.c  |     2 -
 .../selftests/bpf/libarena/src/bitmap.bpf.c        |    16 +-
 .../testing/selftests/bpf/libarena/src/buddy.bpf.c |   681 +-
 .../selftests/bpf/libarena/src/common.bpf.c        |     4 +-
 .../testing/selftests/bpf/libarena/src/spmc.bpf.c  |     4 +-
 .../selftests/bpf/map_tests/array_map_batch_ops.c  |    11 +-
 .../selftests/bpf/map_tests/htab_map_batch_ops.c   |    12 +-
 .../bpf/map_tests/lpm_trie_map_batch_ops.c         |    29 +-
 tools/testing/selftests/bpf/network_helpers.c      |    48 -
 tools/testing/selftests/bpf/network_helpers.h      |     2 -
 .../selftests/bpf/prog_tests/arena_data_ptrs.c     |    70 +
 .../selftests/bpf/prog_tests/arena_default_size.c  |    22 +
 .../testing/selftests/bpf/prog_tests/arena_htab.c  |     9 +-
 .../testing/selftests/bpf/prog_tests/arena_memcg.c |     8 +-
 .../testing/selftests/bpf/prog_tests/arena_stack.c |   323 +
 .../selftests/bpf/prog_tests/blinding_far_jump.c   |    51 +
 .../selftests/bpf/prog_tests/bpf_attr_size.c       |     2 +-
 .../testing/selftests/bpf/prog_tests/bpf_tcp_ops.c |    10 +
 .../selftests/bpf/prog_tests/bpf_verif_scale.c     |     4 +-
 .../selftests/bpf/prog_tests/bpftool_btf_dump.c    |   301 +-
 .../selftests/bpf/prog_tests/bpftool_map_dump.c    |    76 +
 .../selftests/bpf/prog_tests/bpftool_maps_access.c |    31 +-
 .../selftests/bpf/prog_tests/btf_dedup_split.c     |    77 +
 tools/testing/selftests/bpf/prog_tests/btf_dump.c  |   152 +-
 tools/testing/selftests/bpf/prog_tests/btf_tag.c   |    55 +
 tools/testing/selftests/bpf/prog_tests/build_id.c  |    88 +
 tools/testing/selftests/bpf/prog_tests/call_rcu.c  |     2 +-
 .../selftests/bpf/prog_tests/callx_rodata_lskel.c  |     2 +-
 .../bpf/prog_tests/cgroup_skb_egress_ret.c         |    23 +
 .../testing/selftests/bpf/prog_tests/core_reloc.c  |     4 +
 .../selftests/bpf/prog_tests/core_reloc_raw.c      |    49 +
 .../testing/selftests/bpf/prog_tests/ctx_rewrite.c |    14 +-
 tools/testing/selftests/bpf/prog_tests/d_path.c    |    74 +-
 .../testing/selftests/bpf/prog_tests/exceptions.c  |    38 +-
 .../selftests/bpf/prog_tests/far_map_value.c       |    38 +
 tools/testing/selftests/bpf/prog_tests/fd_array.c  |    36 +-
 .../selftests/bpf/prog_tests/fexit_stress.c        |    29 +-
 .../selftests/bpf/prog_tests/fmodret_retval.c      |   194 +
 .../selftests/bpf/prog_tests/fmodret_untagged.c    |    58 +
 tools/testing/selftests/bpf/prog_tests/jit_insns.c |   753 +-
 .../testing/selftests/bpf/prog_tests/kfunc_call.c  |     2 +
 tools/testing/selftests/bpf/prog_tests/ksock.c     |    22 +-
 tools/testing/selftests/bpf/prog_tests/ksyms_btf.c |    19 +
 tools/testing/selftests/bpf/prog_tests/link_log.c  |   104 +
 .../testing/selftests/bpf/prog_tests/linked_maps.c |    19 +-
 tools/testing/selftests/bpf/prog_tests/log_buf.c   |     4 +-
 tools/testing/selftests/bpf/prog_tests/log_fixup.c |     6 +-
 .../testing/selftests/bpf/prog_tests/lwt_reroute.c |    20 +-
 .../testing/selftests/bpf/prog_tests/manual_load.c |   507 +
 tools/testing/selftests/bpf/prog_tests/map_extra.c |    19 +
 .../selftests/bpf/prog_tests/map_value_align.c     |    51 +
 .../selftests/bpf/prog_tests/may_goto_far.c        |    26 +-
 .../selftests/bpf/prog_tests/may_goto_priv_stack.c |     6 +-
 .../bpf/prog_tests/memcg_proactive_reclaim.c       |     6 +-
 .../selftests/bpf/prog_tests/modify_return.c       |    83 +
 tools/testing/selftests/bpf/prog_tests/no_limits.c |   465 +
 .../testing/selftests/bpf/prog_tests/patch_list.c  |   284 +
 .../selftests/bpf/prog_tests/pe_preserve_elems.c   |    66 -
 .../selftests/bpf/prog_tests/perf_event_helpers.c  |   123 +
 tools/testing/selftests/bpf/prog_tests/plain_c.c   |   180 +
 .../selftests/bpf/prog_tests/pro_epilogue.c        |     2 +
 .../testing/selftests/bpf/prog_tests/reg_bounds.c  |    35 +-
 .../selftests/bpf/prog_tests/resolve_btfids.c      |     4 +-
 tools/testing/selftests/bpf/prog_tests/rhash.c     |   191 +
 .../testing/selftests/bpf/prog_tests/rhash_timer.c |    24 +-
 tools/testing/selftests/bpf/prog_tests/ringbuf.c   |   145 +
 .../testing/selftests/bpf/prog_tests/send_signal.c |     2 +-
 .../selftests/bpf/prog_tests/share_subprogs.c      |   223 +
 .../selftests/bpf/prog_tests/signed_loader.c       |    32 +
 tools/testing/selftests/bpf/prog_tests/spin_lock.c |    12 +-
 tools/testing/selftests/bpf/prog_tests/stream.c    |     3 +-
 .../selftests/bpf/prog_tests/struct_ops_direct.c   |    38 +
 .../selftests/bpf/prog_tests/struct_ops_lskel.c    |   232 +
 .../bpf/prog_tests/struct_ops_private_stack.c      |    37 +-
 .../selftests/bpf/prog_tests/summarization.c       |     6 +-
 .../testing/selftests/bpf/prog_tests/task_kfunc.c  |     1 +
 .../selftests/bpf/prog_tests/task_local_storage.c  |    61 +
 .../bpf/prog_tests/test_struct_ops_arena.c         |    90 +-
 .../bpf/prog_tests/test_struct_ops_refcounted.c    |     4 +
 .../selftests/bpf/prog_tests/timed_may_goto.c      |   142 +-
 tools/testing/selftests/bpf/prog_tests/token.c     |    53 +-
 .../selftests/bpf/prog_tests/tracing_multi.c       |    35 +-
 .../selftests/bpf/prog_tests/tracing_struct.c      |    30 +-
 .../selftests/bpf/prog_tests/trampoline_count.c    |    89 -
 .../selftests/bpf/prog_tests/trampoline_preempt.c  |   408 +
 .../selftests/bpf/prog_tests/unwind_attach.c       |    19 +-
 .../selftests/bpf/prog_tests/uprobe_autoattach.c   |    25 +-
 .../selftests/bpf/prog_tests/uprobe_multi_test.c   |   293 +
 tools/testing/selftests/bpf/prog_tests/user_mem.c  |   349 +
 tools/testing/selftests/bpf/prog_tests/verifier.c  |   106 +-
 .../selftests/bpf/prog_tests/verifier_hmul_arena.c |    19 +
 tools/testing/selftests/bpf/prog_tests/wq.c        |   129 +-
 .../testing/selftests/bpf/prog_tests/xdp_attach.c  |    65 -
 tools/testing/selftests/bpf/prog_tests/xdp_link.c  |   102 +
 tools/testing/selftests/bpf/prog_tests/xsk.c       |   170 -
 .../selftests/bpf/progs/aggregate_ret_func.c       |    25 +-
 .../selftests/bpf/progs/aggregate_ret_kfunc.c      |     7 -
 tools/testing/selftests/bpf/progs/arena_atomics.c  |   128 +-
 .../testing/selftests/bpf/progs/arena_data_ptrs.c  |   138 +
 .../selftests/bpf/progs/arena_data_ptrs_fail.c     |    25 +
 .../selftests/bpf/progs/arena_default_size.c       |    21 +
 tools/testing/selftests/bpf/progs/arena_kfunc.c    |    18 +-
 .../testing/selftests/bpf/progs/arena_kfunc_jit.c  |     5 +-
 tools/testing/selftests/bpf/progs/arena_noarena.c  |    14 +
 .../testing/selftests/bpf/progs/arena_spin_lock.c  |     2 +-
 tools/testing/selftests/bpf/progs/arena_stack.c    |   334 +
 .../selftests/bpf/progs/arena_stack_fentry.c       |    13 +
 .../testing/selftests/bpf/progs/arena_stack_grow.c |   151 +
 .../testing/selftests/bpf/progs/arena_stack_loop.c |    77 +
 .../selftests/bpf/progs/arena_stack_nomem.c        |    41 +
 .../selftests/bpf/progs/arena_stack_throw.c        |   109 +
 tools/testing/selftests/bpf/progs/bpf_gotox.c      |     3 +-
 tools/testing/selftests/bpf/progs/bpf_loop.c       |     8 +-
 tools/testing/selftests/bpf/progs/bpf_misc.h       |    42 +-
 .../bpf_qdisc_fail__invalid_dynptr_cross_frame.c   |     4 +-
 .../selftests/bpf/progs/btf_type_tag_iomem.c       |    49 +
 tools/testing/selftests/bpf/progs/callx_rodata.c   |     4 +-
 .../selftests/bpf/progs/cgroup_skb_egress_ret.c    |    12 +
 .../selftests/bpf/progs/compute_live_registers.c   |    25 +-
 .../testing/selftests/bpf/progs/core_reloc_types.h |    12 +-
 tools/testing/selftests/bpf/progs/cpumask_common.h |     3 -
 .../testing/selftests/bpf/progs/cpumask_failure.c  |    10 +-
 tools/testing/selftests/bpf/progs/dynptr_fail.c    |    32 +-
 tools/testing/selftests/bpf/progs/err.h            |     5 +
 .../selftests/bpf/progs/exceptions_assert.c        |    24 +-
 .../testing/selftests/bpf/progs/exceptions_fail.c  |    37 +-
 tools/testing/selftests/bpf/progs/file_reader.c    |     8 +-
 tools/testing/selftests/bpf/progs/fmodret_retval.c |   220 +
 .../selftests/bpf/progs/fmodret_retval_ext.c       |    18 +
 .../selftests/bpf/progs/freplace_attach_probe.c    |     3 +-
 tools/testing/selftests/bpf/progs/iters.c          |   114 +-
 .../selftests/bpf/progs/iters_state_safety.c       |     8 +-
 .../selftests/bpf/progs/iters_testmod_seq.c        |    12 +-
 .../testing/selftests/bpf/progs/jit_insns_arena.c  |   464 +-
 .../testing/selftests/bpf/progs/kfunc_call_fail.c  |    10 +
 .../testing/selftests/bpf/progs/kfunc_call_test.c  |    14 +
 .../selftests/bpf/progs/kfunc_implicit_args.c      |    55 +
 tools/testing/selftests/bpf/progs/kfunc_variants.c |    32 +
 tools/testing/selftests/bpf/progs/ksock_common.h   |     2 +
 tools/testing/selftests/bpf/progs/ksock_lsm.c      |    18 +-
 .../testing/selftests/bpf/progs/linked_list_peek.c |     2 +-
 tools/testing/selftests/bpf/progs/linked_maps1.c   |    13 +
 .../testing/selftests/bpf/progs/local_kptr_stash.c |     3 +
 tools/testing/selftests/bpf/progs/many_progs.c     |    36 +
 tools/testing/selftests/bpf/progs/map_kptr_fail.c  |     2 +-
 .../testing/selftests/bpf/progs/map_value_align.c  |    48 +
 .../selftests/bpf/progs/may_goto_priv_stack.c      |    22 +-
 .../selftests/bpf/progs/mem_rdonly_untrusted.c     |    32 +-
 .../selftests/bpf/progs/modify_return_width.c      |    39 +
 tools/testing/selftests/bpf/progs/patch_list.c     |   136 +
 .../selftests/bpf/progs/plain_c_arena_htab.c       |   224 +
 .../selftests/bpf/progs/plain_c_arena_htab_asm.c   |     5 +
 .../selftests/bpf/progs/plain_c_arena_list.c       |   181 +
 .../selftests/bpf/progs/plain_c_arena_race.c       |    45 +
 .../selftests/bpf/progs/plain_c_arena_strsearch.c  |   265 +
 .../selftests/bpf/progs/plain_c_bpf_ma_ttrace.c    |    53 +
 .../selftests/bpf/progs/plain_c_bpf_nop_bench.c    |    75 +
 .../selftests/bpf/progs/plain_c_bpf_qdisc_fifo.c   |   132 +
 .../selftests/bpf/progs/plain_c_bpf_qdisc_fq.c     |   728 ++
 .../selftests/bpf/progs/plain_c_cpumask_success.c  |    83 +
 .../selftests/bpf/progs/plain_c_dynptr_success.c   |   175 +
 tools/testing/selftests/bpf/progs/plain_c_iters.c  |   147 +
 .../bpf/progs/plain_c_mem_rdonly_untrusted.c       |    24 +
 .../selftests/bpf/progs/plain_c_mptcp_subflow.c    |   116 +
 .../selftests/bpf/progs/plain_c_rbtree_search.c    |   136 +
 .../bpf/progs/plain_c_rbtree_search_kptr.c         |   258 +
 .../bpf/progs/plain_c_strobemeta_bpf_loop.c        |   582 +
 .../bpf/progs/plain_c_tailcall_bpf2bpf2.c          |    40 +
 .../progs/plain_c_tailcall_bpf2bpf_hierarchy1.c    |    44 +
 .../progs/plain_c_tailcall_bpf2bpf_hierarchy2.c    |    81 +
 .../progs/plain_c_tailcall_bpf2bpf_hierarchy3.c    |    74 +
 .../bpf/progs/plain_c_tailcall_callback.c          |    80 +
 .../bpf/progs/plain_c_test_wakeup_source.c         |    93 +
 .../progs/plain_c_tracing_stack_arg_tailcall_tgt.c |    55 +
 .../bpf/progs/plain_c_verifier_arena_large.c       |   124 +
 .../progs/plain_c_verifier_iterating_callbacks.c   |    25 +
 .../bpf/progs/plain_c_verifier_loop_as_is.c        |    40 +
 .../selftests/bpf/progs/plain_c_xdp_lb_bench.c     |   723 ++
 tools/testing/selftests/bpf/progs/priv_module.c    |    15 +
 tools/testing/selftests/bpf/progs/pro_epilogue.c   |     4 +-
 .../selftests/bpf/progs/pro_epilogue_arena_stack.c |   201 +
 tools/testing/selftests/bpf/progs/pyperf.h         |    33 +-
 tools/testing/selftests/bpf/progs/rbtree_fail.c    |     2 +-
 tools/testing/selftests/bpf/progs/rbtree_search.c  |     4 +-
 tools/testing/selftests/bpf/progs/rcu_read_lock.c  |    12 +-
 .../selftests/bpf/progs/refcounted_kptr_fail.c     |     4 +-
 .../selftests/bpf/progs/res_spin_lock_fail.c       |     2 +
 tools/testing/selftests/bpf/progs/rhash_timer.c    |    26 +-
 tools/testing/selftests/bpf/progs/share_subprogs.c |   313 +
 .../selftests/bpf/progs/share_subprogs_arena.c     |    41 +
 .../selftests/bpf/progs/share_subprogs_signed.c    |    87 +
 .../selftests/bpf/progs/stack_arg_precision.c      |    48 +-
 tools/testing/selftests/bpf/progs/stream.c         |    78 +-
 tools/testing/selftests/bpf/progs/strobemeta.h     |    13 +-
 .../testing/selftests/bpf/progs/struct_ops_arena.c |     3 +-
 .../bpf/progs/struct_ops_arena_autobind.c          |     6 +-
 .../selftests/bpf/progs/struct_ops_arena_light.c   |    18 +
 .../selftests/bpf/progs/struct_ops_arena_member.c  |     3 +-
 .../bpf/progs/struct_ops_arena_member_render.c     |    10 +-
 .../selftests/bpf/progs/struct_ops_direct.c        |    38 +
 .../selftests/bpf/progs/struct_ops_direct_fail.c   |    19 +
 tools/testing/selftests/bpf/progs/struct_ops_mod.c |    53 +
 .../selftests/bpf/progs/struct_ops_places.c        |    63 +
 .../bpf/progs/struct_ops_private_stack_tail_call.c |    49 +
 .../struct_ops_refcounted_fail__arena_stack.c      |    61 +
 .../progs/struct_ops_refcounted_fail__ref_leak.c   |     2 +-
 .../bpf/progs/struct_ops_refcounted_subprog.c      |    30 +
 .../selftests/bpf/progs/struct_ops_vmlinux.c       |    42 +
 tools/testing/selftests/bpf/progs/summarization.c  |     4 +-
 .../selftests/bpf/progs/task_kfunc_common.h        |     1 +
 .../selftests/bpf/progs/task_kfunc_success.c       |    23 +
 tools/testing/selftests/bpf/progs/task_work_fail.c |    26 +
 tools/testing/selftests/bpf/progs/test_build_id.c  |    52 +
 .../testing/selftests/bpf/progs/test_core_extern.c |     1 -
 .../selftests/bpf/progs/test_core_reloc_enumval.c  |    23 +
 .../selftests/bpf/progs/test_core_reloc_kernel.c   |    15 +
 .../selftests/bpf/progs/test_get_stack_rawtp.c     |    20 +-
 .../selftests/bpf/progs/test_global_func15.c       |     5 -
 .../selftests/bpf/progs/test_global_func3.c        |   315 +-
 .../bpf/progs/test_global_func_deep_stack.c        |    93 +
 .../bpf/progs/test_ksyms_strong_typeless.c         |    16 +
 .../testing/selftests/bpf/progs/test_lwt_reroute.c |    24 +
 .../testing/selftests/bpf/progs/test_manual_load.c |    70 +
 tools/testing/selftests/bpf/progs/test_map_extra.c |    12 +
 .../selftests/bpf/progs/test_perf_branches.c       |     1 -
 .../testing/selftests/bpf/progs/test_perf_buffer.c |     1 -
 ..._preserve_elems.c => test_perf_event_helpers.c} |    35 +
 .../testing/selftests/bpf/progs/test_rdonly_maps.c |     1 -
 .../selftests/bpf/progs/test_trampoline_count.c    |    24 -
 .../selftests/bpf/progs/test_uprobe_autoattach.c   |     2 +-
 .../selftests/bpf/progs/test_xdp_attach_fail.c     |    54 -
 tools/testing/selftests/bpf/progs/timed_may_goto.c |   424 +-
 .../selftests/bpf/progs/timed_may_goto_ext.c       |    40 +-
 .../selftests/bpf/progs/timed_may_goto_user.c      |   222 +-
 tools/testing/selftests/bpf/progs/timer.c          |     5 +-
 tools/testing/selftests/bpf/progs/timer_failure.c  |    15 +-
 .../bpf/progs/tracing_struct_int128_tgt.c          |    22 +-
 .../bpf/progs/tracing_struct_int128_tracer.c       |     6 +-
 .../selftests/bpf/progs/trampoline_preempt.c       |   382 +
 tools/testing/selftests/bpf/progs/user_mem.c       |   101 +
 .../selftests/bpf/progs/user_ringbuf_fail.c        |   161 +
 tools/testing/selftests/bpf/progs/verifier_align.c |    22 +-
 .../selftests/bpf/progs/verifier_alu_range.c       |   193 +
 tools/testing/selftests/bpf/progs/verifier_and.c   |   156 +-
 tools/testing/selftests/bpf/progs/verifier_arena.c |   250 +-
 .../selftests/bpf/progs/verifier_arena_cast.c      |   800 ++
 .../selftests/bpf/progs/verifier_arena_globals1.c  |     6 +-
 .../selftests/bpf/progs/verifier_arena_globals2.c  |     3 +-
 .../selftests/bpf/progs/verifier_arena_large.c     |    79 +-
 .../selftests/bpf/progs/verifier_arena_stack.c     |  1408 +++
 .../selftests/bpf/progs/verifier_array_access.c    |   183 +-
 .../testing/selftests/bpf/progs/verifier_barrier.c |   761 ++
 .../testing/selftests/bpf/progs/verifier_bounds.c  |   226 +-
 .../bpf/progs/verifier_bounds_deduction.c          |    28 +-
 .../selftests/bpf/progs/verifier_bounds_step.c     |   169 +-
 .../selftests/bpf/progs/verifier_bpf_fastcall.c    |   103 +-
 .../bpf/progs/verifier_btf_array_access.c          |    53 +
 .../testing/selftests/bpf/progs/verifier_budget.c  |  1421 +++
 .../selftests/bpf/progs/verifier_calls_in_a_row.c  |   223 +
 tools/testing/selftests/bpf/progs/verifier_callx.c |   133 +-
 .../selftests/bpf/progs/verifier_callx_dead_cb.c   |    60 +
 .../selftests/bpf/progs/verifier_callx_many.c      |   142 +
 .../selftests/bpf/progs/verifier_callx_rodata.c    |   402 +-
 tools/testing/selftests/bpf/progs/verifier_cfg.c   |    12 +-
 tools/testing/selftests/bpf/progs/verifier_ctx.c   |    29 +
 .../selftests/bpf/progs/verifier_ctx_rewritten.c   |    60 +
 .../bpf/progs/verifier_direct_packet_access.c      |   271 +-
 .../verifier_direct_stack_access_wraparound.c      |    10 +-
 .../selftests/bpf/progs/verifier_div_const.c       |   225 +
 .../selftests/bpf/progs/verifier_div_mod_bounds.c  |    28 +
 .../selftests/bpf/progs/verifier_equations.c       |  1588 +++
 .../selftests/bpf/progs/verifier_global_subprogs.c |    11 +-
 .../bpf/progs/verifier_helper_value_access.c       |     8 +-
 tools/testing/selftests/bpf/progs/verifier_hmul.c  |   235 +
 .../selftests/bpf/progs/verifier_hmul_arena.c      |    59 +
 tools/testing/selftests/bpf/progs/verifier_idoms.c |     9 +-
 .../bpf/progs/verifier_iterating_callbacks.c       |   188 +-
 .../bpf/progs/verifier_jeq_infer_not_null.c        |    33 +
 .../selftests/bpf/progs/verifier_jit_inline.c      |     4 +-
 .../selftests/bpf/progs/verifier_jit_subprog.c     |   184 +
 .../selftests/bpf/progs/verifier_jumps_ahead.c     |   727 ++
 .../selftests/bpf/progs/verifier_large_stack.c     |    19 +-
 .../testing/selftests/bpf/progs/verifier_ld_ind.c  |    53 +-
 tools/testing/selftests/bpf/progs/verifier_ldsx.c  |    50 +-
 .../selftests/bpf/progs/verifier_linked_scalars.c  |   165 +-
 .../selftests/bpf/progs/verifier_live_stack.c      |   246 +-
 .../selftests/bpf/progs/verifier_liveness_exp.c    |    59 +-
 .../selftests/bpf/progs/verifier_load_acquire.c    |    19 +
 .../selftests/bpf/progs/verifier_loop_as_is.c      |   510 +
 .../selftests/bpf/progs/verifier_loop_hierarchy.c  |   138 +-
 .../selftests/bpf/progs/verifier_loop_latch.c      |   541 +
 .../selftests/bpf/progs/verifier_loop_need.c       |   454 +
 .../selftests/bpf/progs/verifier_loop_walk.c       |   310 +
 .../testing/selftests/bpf/progs/verifier_loops1.c  |    16 +-
 tools/testing/selftests/bpf/progs/verifier_lsm.c   |    34 +
 .../selftests/bpf/progs/verifier_map_in_map.c      |    31 +
 .../testing/selftests/bpf/progs/verifier_map_ptr.c |    18 +-
 .../selftests/bpf/progs/verifier_map_ret_val.c     |     2 +-
 .../selftests/bpf/progs/verifier_may_goto_1.c      |    94 +-
 .../selftests/bpf/progs/verifier_mem_size_reg.c    |    52 +-
 .../selftests/bpf/progs/verifier_meta_access.c     |     2 +-
 tools/testing/selftests/bpf/progs/verifier_movsx.c |   213 +-
 .../selftests/bpf/progs/verifier_no_limits.c       |   224 +
 .../selftests/bpf/progs/verifier_partition.c       |  1801 +++
 .../testing/selftests/bpf/progs/verifier_passes.c  |  3794 +++++++
 .../selftests/bpf/progs/verifier_patch_list.c      |   604 +
 .../selftests/bpf/progs/verifier_precision.c       |   191 +-
 .../selftests/bpf/progs/verifier_private_stack.c   |   223 +-
 .../testing/selftests/bpf/progs/verifier_ptr_off.c |   279 +
 .../selftests/bpf/progs/verifier_ref_tracking.c    |     7 +-
 .../selftests/bpf/progs/verifier_reg_equal.c       |    11 +-
 .../selftests/bpf/progs/verifier_regalloc.c        |     2 +-
 .../selftests/bpf/progs/verifier_scalar_ids.c      |   369 +-
 tools/testing/selftests/bpf/progs/verifier_scev.c  |  4121 -------
 tools/testing/selftests/bpf/progs/verifier_sdiv.c  |    80 +-
 .../selftests/bpf/progs/verifier_search_pruning.c  |    40 +-
 tools/testing/selftests/bpf/progs/verifier_sock.c  |     4 +-
 .../selftests/bpf/progs/verifier_spill_fill.c      |   350 +-
 .../selftests/bpf/progs/verifier_spin_lock.c       |     4 +-
 .../selftests/bpf/progs/verifier_stack_arg.c       |   596 +-
 .../selftests/bpf/progs/verifier_stack_arg_order.c |     8 +-
 .../selftests/bpf/progs/verifier_stack_ptr.c       |    23 +-
 .../selftests/bpf/progs/verifier_subprog_callers.c |   543 +
 .../bpf/progs/verifier_subprog_insn_stats.c        |    30 +-
 .../bpf/progs/verifier_subprog_precision.c         |   353 +-
 .../selftests/bpf/progs/verifier_tailcall.c        |   174 +
 .../selftests/bpf/progs/verifier_trip_count.c      |  5666 ++++++++++
 .../testing/selftests/bpf/progs/verifier_uninit.c  |     2 +-
 .../testing/selftests/bpf/progs/verifier_unpriv.c  |    64 +-
 .../selftests/bpf/progs/verifier_unpriv_perf.c     |     4 +-
 .../testing/selftests/bpf/progs/verifier_unwind.c  |    97 +-
 .../bpf/progs/verifier_value_illegal_alu.c         |    49 +-
 .../selftests/bpf/progs/verifier_value_or_null.c   |     2 +-
 .../selftests/bpf/progs/verifier_value_ptr_arith.c |   131 +-
 .../testing/selftests/bpf/progs/verifier_var_off.c |   252 +-
 tools/testing/selftests/bpf/progs/verifier_xadd.c  |    22 +
 tools/testing/selftests/bpf/progs/verifier_zext.c  |     4 -
 tools/testing/selftests/bpf/progs/wq.c             |   109 +-
 tools/testing/selftests/bpf/test_ftrace.sh         |    44 -
 tools/testing/selftests/bpf/test_kmods/Makefile    |    16 +
 .../selftests/bpf/test_kmods/bpf_test_rqspinlock.c |    21 +-
 .../testing/selftests/bpf/test_kmods/bpf_testmod.c |   133 +-
 .../testing/selftests/bpf/test_kmods/bpf_testmod.h |     8 +
 .../selftests/bpf/test_kmods/bpf_testmod_kfunc.h   |     5 +
 .../selftests/bpf/test_kmods/bpf_testmod_retval.c  |   432 +
 tools/testing/selftests/bpf/test_loader.c          |    35 +-
 tools/testing/selftests/bpf/test_progs.c           |    37 -
 tools/testing/selftests/bpf/test_progs.h           |     2 -
 tools/testing/selftests/bpf/trace_helpers.c        |    44 +-
 tools/testing/selftests/bpf/trace_helpers.h        |     1 +
 tools/testing/selftests/bpf/uprobe_multi.c         |    39 +-
 .../testing/selftests/bpf/verifier/basic_stx_ldx.c |     4 +-
 tools/testing/selftests/bpf/verifier/calls.c       |   149 +-
 tools/testing/selftests/bpf/verifier/map_kptr.c    |     2 +-
 tools/testing/selftests/bpf/verifier/precise.c     |    69 +-
 tools/testing/selftests/bpf/veristat.c             |    27 +-
 tools/testing/selftests/net/.gitignore             |     2 +
 tools/testing/selftests/net/Makefile               |    22 +
 tools/testing/selftests/net/bpf.mk                 |    13 +-
 tools/testing/selftests/net/config                 |     1 +
 tools/testing/selftests/net/lib/.gitignore         |     2 +
 tools/testing/selftests/net/lib/Makefile           |    25 +
 .../{bpf/prog_tests => net/lib/xsk}/test_xsk.c     |     2 +-
 .../{bpf/prog_tests => net/lib/xsk}/test_xsk.h     |     5 +-
 tools/testing/selftests/{bpf => net/lib/xsk}/xsk.c |    49 +-
 tools/testing/selftests/{bpf => net/lib/xsk}/xsk.h |     4 +
 .../{bpf => net/lib/xsk}/xsk_xdp_common.h          |     0
 .../lib/xsk/xsk_xdp_progs.bpf.c}                   |     2 +-
 .../selftests/{bpf => net/lib/xsk}/xskxceiver.c    |    17 +-
 .../selftests/{bpf => net/lib/xsk}/xskxceiver.h    |     0
 tools/testing/selftests/{bpf => net}/test_xsk.sh   |     5 +
 .../xdp_hw_metadata.bpf.c}                         |    35 +-
 .../selftests/{bpf => net}/xdp_hw_metadata.c       |    81 +-
 tools/testing/selftests/net/xdp_metadata.h         |    67 +
 .../testing/selftests/{bpf => net}/xsk_prereqs.sh  |     2 +-
 618 files changed, 90205 insertions(+), 26045 deletions(-)
 create mode 100644 include/linux/bpf_unwind.h
 delete mode 100644 kernel/bpf/backtrack.c
 create mode 100644 kernel/bpf/equation.c
 create mode 100644 kernel/bpf/equation.h
 create mode 100644 kernel/bpf/equation_join.c
 create mode 100644 kernel/bpf/failing_path.c
 create mode 100644 kernel/bpf/flow.c
 create mode 100644 kernel/bpf/join.c
 create mode 100644 kernel/bpf/pads.c
 create mode 100644 kernel/bpf/precision.c
 create mode 100644 kernel/bpf/precision.h
 delete mode 100644 kernel/bpf/scev.c
 delete mode 100644 samples/bpf/lathist_kern.c
 delete mode 100644 samples/bpf/lathist_user.c
 delete mode 100644 samples/bpf/offwaketime.bpf.c
 delete mode 100644 samples/bpf/offwaketime_user.c
 delete mode 100644 samples/bpf/sampleip_kern.c
 delete mode 100644 samples/bpf/sampleip_user.c
 delete mode 100644 samples/bpf/syscall_nrs.c
 delete mode 100644 samples/bpf/trace_event_kern.c
 delete mode 100644 samples/bpf/trace_event_user.c
 delete mode 100644 samples/bpf/trace_output.bpf.c
 delete mode 100644 samples/bpf/trace_output_user.c
 delete mode 100644 samples/bpf/tracex1.bpf.c
 delete mode 100644 samples/bpf/tracex1_user.c
 delete mode 100644 samples/bpf/tracex3.bpf.c
 delete mode 100644 samples/bpf/tracex3_user.c
 delete mode 100644 samples/bpf/tracex4.bpf.c
 delete mode 100644 samples/bpf/tracex4_user.c
 delete mode 100644 samples/bpf/tracex5.bpf.c
 delete mode 100644 samples/bpf/tracex5_user.c
 delete mode 100644 samples/bpf/tracex6.bpf.c
 delete mode 100644 samples/bpf/tracex6_user.c
 create mode 100644 tools/bpf/resolve_btfids/fmodret.c
 create mode 100644 tools/bpf/resolve_btfids/fmodret.h
 create mode 100644 tools/bpf/resolve_btfids/fmodret_calls.c
 create mode 100644 tools/bpf/resolve_btfids/fmodret_deny.list
 create mode 100644 tools/bpf/resolve_btfids/fmodret_scan.c
 create mode 100644 tools/bpf/resolve_btfids/fmodret_scan.h
 create mode 100644 tools/bpf/resolve_btfids/image.c
 create mode 100644 tools/bpf/resolve_btfids/image.h
 create mode 100755 tools/bpf/resolve_btfids/llvm-mc.sh
 create mode 100644 tools/bpf/resolve_btfids/text_flow.c
 create mode 100644 tools/bpf/resolve_btfids/text_flow.h
 create mode 100644 tools/bpf/resolve_btfids/text_insn.h
 create mode 100644 tools/bpf/resolve_btfids/text_mc.cpp
 create mode 100644 tools/bpf/resolve_btfids/text_mc.h
 create mode 100644 tools/bpf/resolve_btfids/text_mc_arm64.c
 create mode 100644 tools/bpf/resolve_btfids/text_mc_x86.c
 create mode 100644 tools/bpf/resolve_btfids/text_retval.c
 create mode 100644 tools/testing/selftests/bpf/build_id.h
 delete mode 100644 tools/testing/selftests/bpf/default.profraw
 create mode 100644 tools/testing/selftests/bpf/prog_tests/arena_data_ptrs.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/arena_default_size.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/arena_stack.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/blinding_far_jump.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/cgroup_skb_egress_ret.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/far_map_value.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/link_log.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/manual_load.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/map_extra.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/map_value_align.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/no_limits.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/patch_list.c
 delete mode 100644 tools/testing/selftests/bpf/prog_tests/pe_preserve_elems.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/perf_event_helpers.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/plain_c.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/share_subprogs.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/struct_ops_direct.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/struct_ops_lskel.c
 delete mode 100644 tools/testing/selftests/bpf/prog_tests/trampoline_count.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/trampoline_preempt.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/user_mem.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/verifier_hmul_arena.c
 delete mode 100644 tools/testing/selftests/bpf/prog_tests/xsk.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_data_ptrs.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_data_ptrs_fail.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_default_size.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_stack.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_stack_fentry.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_stack_grow.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_stack_loop.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_stack_nomem.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_stack_throw.c
 create mode 100644 tools/testing/selftests/bpf/progs/btf_type_tag_iomem.c
 create mode 100644 tools/testing/selftests/bpf/progs/cgroup_skb_egress_ret.c
 create mode 100644 tools/testing/selftests/bpf/progs/fmodret_retval.c
 create mode 100644 tools/testing/selftests/bpf/progs/fmodret_retval_ext.c
 create mode 100644 tools/testing/selftests/bpf/progs/kfunc_variants.c
 create mode 100644 tools/testing/selftests/bpf/progs/many_progs.c
 create mode 100644 tools/testing/selftests/bpf/progs/map_value_align.c
 create mode 100644 tools/testing/selftests/bpf/progs/modify_return_width.c
 create mode 100644 tools/testing/selftests/bpf/progs/patch_list.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_arena_htab_asm.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_arena_list.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_arena_race.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_arena_strsearch.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_bpf_ma_ttrace.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_bpf_nop_bench.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_bpf_qdisc_fifo.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_bpf_qdisc_fq.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_cpumask_success.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_dynptr_success.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_iters.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_mem_rdonly_untrusted.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_mptcp_subflow.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_rbtree_search.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_rbtree_search_kptr.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_strobemeta_bpf_loop.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_tailcall_bpf2bpf2.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_tailcall_bpf2bpf_hierarchy1.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_tailcall_bpf2bpf_hierarchy2.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_tailcall_bpf2bpf_hierarchy3.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_tailcall_callback.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_test_wakeup_source.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_tracing_stack_arg_tailcall_tgt.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_verifier_arena_large.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_verifier_iterating_callbacks.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_verifier_loop_as_is.c
 create mode 100644 tools/testing/selftests/bpf/progs/plain_c_xdp_lb_bench.c
 create mode 100644 tools/testing/selftests/bpf/progs/priv_module.c
 create mode 100644 tools/testing/selftests/bpf/progs/pro_epilogue_arena_stack.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs_arena.c
 create mode 100644 tools/testing/selftests/bpf/progs/share_subprogs_signed.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_arena_light.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_direct.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_direct_fail.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_mod.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_places.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_private_stack_tail_call.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_refcounted_fail__arena_stack.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_refcounted_subprog.c
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_vmlinux.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_ksyms_strong_typeless.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_manual_load.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_map_extra.c
 rename tools/testing/selftests/bpf/progs/{test_pe_preserve_elems.c => test_perf_event_helpers.c} (51%)
 delete mode 100644 tools/testing/selftests/bpf/progs/test_trampoline_count.c
 delete mode 100644 tools/testing/selftests/bpf/progs/test_xdp_attach_fail.c
 create mode 100644 tools/testing/selftests/bpf/progs/trampoline_preempt.c
 create mode 100644 tools/testing/selftests/bpf/progs/user_mem.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_alu_range.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_arena_cast.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_arena_stack.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_barrier.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_budget.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_calls_in_a_row.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_callx_dead_cb.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_callx_many.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_div_const.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_equations.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_hmul.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_hmul_arena.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_jit_subprog.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_jumps_ahead.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_loop_as_is.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_loop_latch.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_loop_need.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_loop_walk.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_no_limits.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_partition.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_passes.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_patch_list.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_ptr_off.c
 delete mode 100644 tools/testing/selftests/bpf/progs/verifier_scev.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_subprog_callers.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_trip_count.c
 delete mode 100755 tools/testing/selftests/bpf/test_ftrace.sh
 create mode 100644 tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
 rename tools/testing/selftests/{bpf/prog_tests => net/lib/xsk}/test_xsk.c (99%)
 rename tools/testing/selftests/{bpf/prog_tests => net/lib/xsk}/test_xsk.h (99%)
 rename tools/testing/selftests/{bpf => net/lib/xsk}/xsk.c (95%)
 rename tools/testing/selftests/{bpf => net/lib/xsk}/xsk.h (97%)
 rename tools/testing/selftests/{bpf => net/lib/xsk}/xsk_xdp_common.h (100%)
 rename tools/testing/selftests/{bpf/progs/xsk_xdp_progs.c => net/lib/xsk/xsk_xdp_progs.bpf.c} (98%)
 rename tools/testing/selftests/{bpf => net/lib/xsk}/xskxceiver.c (96%)
 rename tools/testing/selftests/{bpf => net/lib/xsk}/xskxceiver.h (100%)
 rename tools/testing/selftests/{bpf => net}/test_xsk.sh (98%)
 rename tools/testing/selftests/{bpf/progs/xdp_hw_metadata.c => net/xdp_hw_metadata.bpf.c} (75%)
 rename tools/testing/selftests/{bpf => net}/xdp_hw_metadata.c (92%)
 create mode 100644 tools/testing/selftests/net/xdp_metadata.h
 rename tools/testing/selftests/{bpf => net}/xsk_prereqs.sh (98%)
