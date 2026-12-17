Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527206;
	b=mHry/F4sR/CHPoyhBoy3+/Q+u/i3yDQ52PJcN7Tf5DkS7iI15jNRXMulUbDNSAfmdh/O
	 doqR3zRHWDmVJt7zvq8kFFqmJaJzmi2FYuVnoujJnUGSbUIcs5UPRt92I6UUqOn9NKLLR
	 yT7RMu6O27q+uRWMP7M3HHuhr8LqMF70gTaowC2IOeWt3q2Y5YRsVKRWkjQUOIkcMlX4s
	 o2kv8/0vThspW9rrEB6Gt67TXbYjAd16ZzByZoAm2NWP3VQk67EJhVdDpLUXwovNjkcu9
	 bf22JwCH0P7tsEhNW/XcBd5ebStOYolizer3TU4lJ6/EtWWWLHl3UI4PKh/BSR4Ps8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=ARiiVmWrzCKapfgENP/+CjvyzkGDeGpuJR8ZjFR8dFI=;
	b=JwsRbDpROi5DNNrIxExnYw3Gy6V3XhbkSQKy3Vb9wrrcSK+oGpVK4JeavY0S07YTcfEK
	 eCOLkop9HHP8B9ZjrA5byPq+uvvnko14aoUQrZB+I+3pRpTfQ31Bq/hntK2PxtnAzCwLZ
	 gj7jZlQp4JyQg+tG7B4b7j9U3M8d8lCBPK4hAkXaqwfF925Vgg4s7ZXJkQsfLoUTc9gVM
	 dWjLIGDb2NXO/8yYLNLBAdN+/xcJHoh7rwCWDDc52ZHhKsSzk86mY0PdoGbD77ADkbHDn
	 dz4k8VITvnbj3+jquj/y0YTR96YYGxnBcXexMOTJhUWMFPjPD1nM2Vzs6fRQzM6rk2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2tIKF0;
	arc=none smtp.remote-ip=74.125.227.7
Received: from mail-vs2-f7.google.com (mail-vs2-f7.google.com [74.125.227.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4EA606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2tIKF0
Received: by mail-vs2-f7.google.com with SMTP id ada2fe7eead31-7d2cd77c3b7so882261137.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527205; x=1798132005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ARiiVmWrzCKapfgENP/+CjvyzkGDeGpuJR8ZjFR8dFI=;
        b=UV2tIKF0rlXuJ+DEPd5Mlky18hs1GhQYpAOVX184W3cESPD0ZDwCy1sdkQB8SuV3/s
         jjzchYaHha78u+gqZ6jNIFiXJlqgNjYg/UfJKJWlB4ykEoXmrLucMGOqBt2B/b6qFyfQ
         fGixW3sRfxk8xILnSd7hzNfMktQK7glmvwSRroSUTvLSq822k4L+y0v6UwQoZ6dRrhCO
         01A/hX6hlfnnhLZDWA9dD11nWUZoqmsIl/84x1jGUhqR9wwK+qe1OHCKyBPxzwOUPirL
         vqRXTp925+WKc9siGu99E7I6p1b9CHrMevAfRR/ieha3xAbpRyuIvsFDy5wCasGbpLia
         4C/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527205; x=1798132005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARiiVmWrzCKapfgENP/+CjvyzkGDeGpuJR8ZjFR8dFI=;
        b=1enoVW4HEJWt4OP8aRVgG9QImNDcbcEVYEGcn9BXMrAba1+x5M//U2l8RB6K91kf9Q
         KDmNLMsf8tktpgCc2YQ0kr8d0P5UCuJvRFiqi20hFQ21LcOfi72oHhIjolXhSYB245GD
         IuEMooiRR6A1HA5JvDuJud+UFHtsZe5Kw9aLrQHiujj0RsxpvbDJSaFX/3gqVtacUv9V
         TD3RJLS6jX9rZcCAlarMZVAc0hPxUQrVOWtEi2KEK4FoeMoL7evcTytp8p9MGE6klSDD
         Zvb1M2qijvD9W/FVYdTc7OBs0j1WSFHYwieSz4RgGKFs9HlyeE3M3cVwrrLQVmFxCovH
         2zZw==
X-Gm-Message-State: AB4q+uEyTXSI5IlaVwe17jhmnnLMKlhHU5y1ZWaVZYoNmzhwFQHQDo6r
	WP+rNOO+2vOMYCyAI97KxnwrJbLBjplgQoaNMX7NLfJFhhy6ocsHWcNQ7DMxUt2Lv1g=
X-Gm-Gg: AZFdTZehVEpbOO1+21vmAbW5SmioSE5AsgGxveb03gMG1ZkXSDM//j5SeC8Lbi1OQx5
	+6DNe5v2W8T3LKXVvOqPvnYvJmlEoCCCE0cTvemvpWZ1Nn9OQTP6f3y5XIdYl3FbH483RFdtg36
	AvGIQerDULshoVj1V9zrWJT8WgS5m0jGWneSFsNNg7v26lpITTJlH1sJ/cO6lqmMr+FxLV9E+t2
	pBDUPC0ks9cgixX+zG8rhUwhAyfo+CACcJF0QX5guGzMzRadRZHNujU7wSmcFzpfVkQNMr56Hm/
	g1Jb+69svfRmuCh91ovMxJ14wL1LJK/G1SMtOCGsCi+laeFt+O2jitpJyiS/jfFjTgOlse0bvi4
	/LstxKE03kAobtp8jdhU+GQKp673cgyVfDwTsj7e05wPGVfr2RngO3g6kLkBTYf9vImVmB4ZmQ+
	6l4rkiYgGz+2N/9Oa46uA8FUWa0xdTswv7vaaUnqLtWNgZYCzbv0IaxCjH8ncwD9Vj2d/pV1dRH
	JsYEGWgPPF95qwJWqbRJoYezzGaW00/X23JtMV2eC1yfweZbG0kuHqJmldTXEOHwSZQWSAEwnI4
	rowHoCXNSI08DdwN4EzyMyBobvbW8Oa7w+G+PUQG3H9ETnvFwCL2UOfGfUZtk9TCXxZhRTLZ/mm
	IewMyzqeby38G/scoOJagsbaEY3slyjwmLsEGmoCl7yJOGbp9qeK6qvNahQ==
X-Received: by 2002:a05:6102:32d4:b0:7db:2e75:9dd6 with SMTP id ada2fe7eead31-7dd6c3338aamr1322034137.17.1797527205145;
        Thu, 17 Dec 2026 09:06:45 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4f::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92443d00f62sm31920386d6.28.2026.12.17.09.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:06:44 -0800 (PST)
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
Subject: [PATCH bpf-next v1 00/36] BPF typed arenas
Date: Thu, 17 Dec 2026 18:06:02 +0100
Message-ID: <cover.1797527075.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11475; h=from:subject:message-id; bh=I1VtKnzt2uXhTZh49LST7OrSDKZe0QdSz630HNHjWKc=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTMXqgI3o7E+TJ+zS3HZqw7F8oTufXu99tjbb9MGForCn IrPYOkpZGMS4GGTFFFlK/u9jMj5R+TvQdhk3zBxWJpAhDFycAjCRbx8ZGfa/unWnLnSP+P4XNR3bLd 4cc7h+t51B5l31b0bd/iNRW7cw/PeKuPF4+ZU1JxbOmuYglq2UcPPfpZUReu2vlTh8M+9sUeYEAA==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

This series introduces the concept of 'typed arenas', which is in
summary a sparsely mapped slab of objects of the same type (T, defined
by the program) which contain trusted kernel objects inside them.

Runtime SFI instrumentation is used to ensure that accesses to such
user-defined objects are type safe, and at offsets known to the verifier.
In turn, this ensures that kernel invariants that need to be upheld when
accessing trusted kernel objects within these types can continue to be
enforced by the BPF verifier. To ensure flexibility in managing the
lifetime of individual objects, the program can control the lifetime of
pages backing such types at runtime without additional constraints.

Together, this primitive allows users to construct data structures and
object graphs that freely intermix aliasing of types from arena with
types that embed kernel objects within them, without placing
restrictions on how individual objects can be aliased or restricting
control over the lifetime of extension objects.

Suppose we build a hash table in an arena and want each entry to
hold a reference to a task.

        struct entry {
                __u64 hits;
                struct task_struct __kptr *task;
                struct entry *next;
        };

We can keep the bucket array in the ordinary arena, shared with
user space. To walk a bucket chain, we read the offset of the first
entry from the bucket and cast it to a pointer to struct entry.

        struct entry *p = bpf_arena_type_cast(off, struct entry);

There are a few things we'd like to ensure here.

 * Two lookups may return pointers p and q to the same entry.
   Whatever offsets user space writes into the buckets, p->hits
   and q->task must never alias.

 * The kernel must be able to drop the task reference even if we
   lose every pointer to the entry.

 * We should be able to free a page even if we retain pointers to
   every entry on it.

We can let the program allocate and free pages independently of the
pointers it holds if we fix the layout at each virtual address for
the lifetime of the map. The map reserves a kernel-only 4 GiB region
for each type T used in a typed arena.

Confining p to the region for struct entry still allows it to point
eight bytes into *q, in which case p->hits++ overwrites q->task.
We also need p to point to the start of a slot. Rounding sizeof(T)
up to a power of two lets us bound and align the offset with a
single 32-bit AND. For struct entry we get 32-byte slots and the
cast reduces to

        base + ((u32)off & -32)

The verifier determines the base from the program's BTF and the type
ID in the cast. The offset selects an entry at runtime. Since every
entry has the same layout, the verifier can check each field access
as it would for a map value. It allows p->hits++ and rejects a direct
store to p->task.

If p and q alias, the atomic exchange in bpf_kptr_xchg(&p->task, NULL)
ensures we cannot take the same reference again through q. The
verifier tracks the returned task reference as usual.

To walk the chain we load p->next, which is a scalar to the verifier,
test it against NULL and cast it again. A cast of NULL yields the
first entry, so the test comes first. Casting a pointer that already
points to the start of an entry costs nothing.

When freeing a page or destroying the map, the kernel walks the
slots using the same BTF layout to drop any remaining references.
It never needs to follow a link in the hash table.

A stale pointer can refer to a new entry. Handling reuse is up to
the program. If the page is absent, an access by the program cancels
the program, as in an ordinary arena. For a helper or kfunc, the
fault maps in scratch storage with the same layout, and the program
is cancelled when the call returns. Scratch can itself hold kptrs, so
we leave it mapped until map destruction and skip it on allocation.

A kptr exchange touches the field once. A timer helper could start
on one timer and finish on another in scratch if we unmapped the
page between accesses. The helpers run in an RCU read-side section,
so on free we mark the pages as free, wait for a grace period, and
only then unmap them and cancel the callbacks. A callback can be set
only on an allocated object, so none is set on a freed object or in
scratch. bpf_spin_lock, lists and rbtrees are not supported yet.

Objects can span pages, but each async field must fit in one page.
This version targets x86-64 and arm64. Preparing the page tables
up front costs 8 MiB per type on x86-64 with 4 KiB pages. Allocating
them on demand is separate work.

Patches 1-2 allow the atomic exchange instruction on kptr fields.
Patches 3-9 cancel a program when kernel code it called faults in
arena. Patches 10-24 cover the arena layout and patches 25-28 the
verifier. Patch 29 adds libbpf support and patch 30 the page
allocator. Patches 31-33 add async objects and patches 34-36 are
selftests.

The selftests need no compiler change. The Clang changes that add a
builtin for the cast are at:
https://github.com/kkdwvd/llvm-project/tree/typed-arena

Changelog:
----------
RFC v1 -> v1
RFC v1: https://lore.kernel.org/bpf/20260926233503.3114147-1-memxor@gmail.com

 * Give each type in a program's BTF its own 4 GiB region per map.
   This removes the shared 4 GiB limit and the typed_arena_size tag.
 * Share the range tree, page table walks and deferred frees with
   ordinary arenas.
 * Back multi-page objects with individual pages so they no longer
   require a physically contiguous allocation.
 * Support bpf_timer, bpf_wq and bpf_task_work in addition to kptrs.
 * Cancel the program on a fault in a typed arena object, and when a
   helper or kfunc it called faults in arena.
 * Allow the atomic exchange instruction on kptr fields.
 * Run the selftests without the Clang changes by using a cast macro
   and resolving the local BTF type ID at load time.
 * Miscellaneous bug fixes.

Kumar Kartikeya Dwivedi (36):
  bpf: Allow the atomic exchange instruction on kptr fields
  selftests/bpf: Exchange a task kptr with the atomic instruction
  bpf: Cancel the program when kernel code it called faults in arena
  bpf: Read and change return addresses saved by return tracers
  bpf, x86: Return to the landing pad of a call that faulted in arena
  arm64: stacktrace: Find the BPF frame of a kfunc in
    arch_bpf_stack_walk()
  bpf, arm64: Return to the landing pad of a call that faulted in arena
  bpf, arm64: Return to the landing pad through a BPF trampoline
  selftests/bpf: Check that a kfunc fault in arena cancels the program
  mm/vmalloc: Add get_vm_area_align()
  bpf: Move the arena's kernel range into struct arena_base
  bpf: Store the start and end of an arena's kernel range
  bpf: Factor out the initialization of an arena's kernel range
  bpf: Factor out the fault lookup of an arena's kernel range
  bpf: Factor out the PTE walks that map and unmap arena pages
  bpf: Pass the kernel range and a fixed flag to arena_adjust_tree()
  bpf: Factor out queueing a deferred arena free
  bpf: Add struct bpf_typed_arena and describe its layout
  bpf: Let an arena map register typed arenas
  bpf: Free a typed arena that only failed loads have used
  bpf: Split a typed arena's field record by page
  bpf: Map scratch memory at a typed arena slot without a page
  bpf: Count typed arenas in the memory usage of an arena map
  bpf: Name the struct when kernel code faults in a typed arena
  bpf: Add a typed arena pointer type and check accesses through it
  bpf: Cancel the program on a fault in a typed arena object
  bpf: Leave a 64-bit immediate load into AX alone in constant blinding
  bpf: Add the arena_type_cast instruction
  libbpf: Relocate local BTF IDs in arena_type_cast instructions
  bpf: Add bpf_typed_arena_alloc_pages() and
    bpf_typed_arena_free_pages()
  bpf: Share the callback setup of timers, workqueues and task work
  bpf: Add bpf_obj_free_internal_structs() for an object and its record
  bpf: Allow timers, workqueues and task work in typed arena objects
  selftests/bpf: Test typed arena casts and registration
  selftests/bpf: Test typed arena objects
  selftests/bpf: Test async fields in typed arenas

 Documentation/bpf/kfuncs.rst                  |   10 +-
 Documentation/bpf/verifier.rst                |   10 +-
 arch/arm64/kernel/stacktrace.c                |   57 +-
 arch/arm64/net/bpf_jit_comp.c                 |  271 +++-
 arch/x86/net/bpf_jit_comp.c                   |  183 ++-
 include/linux/bpf.h                           |   80 ++
 include/linux/bpf_verifier.h                  |   38 +-
 include/linux/filter.h                        |   15 +
 include/linux/vmalloc.h                       |    2 +
 include/uapi/linux/bpf.h                      |   10 +
 kernel/bpf/arena.c                            | 1199 +++++++++++++++--
 kernel/bpf/btf.c                              |   12 +-
 kernel/bpf/core.c                             |  174 +++
 kernel/bpf/disasm.c                           |    9 +
 kernel/bpf/fixups.c                           |  122 +-
 kernel/bpf/helpers.c                          |   64 +-
 kernel/bpf/log.c                              |    5 +-
 kernel/bpf/pads.c                             |   49 +-
 kernel/bpf/syscall.c                          |    7 +
 kernel/bpf/verifier.c                         |  661 ++++++++-
 mm/vmalloc.c                                  |   21 +
 tools/include/uapi/linux/bpf.h                |   10 +
 tools/lib/bpf/bpf_helpers.h                   |   12 +
 tools/lib/bpf/relo_core.c                     |   11 +-
 .../testing/selftests/bpf/bpf_experimental.h  |   43 +
 .../bpf/prog_tests/arena_kfunc_trace.c        |  113 ++
 .../selftests/bpf/prog_tests/task_kfunc.c     |   37 +-
 .../selftests/bpf/prog_tests/typed_arena.c    |  662 +++++++++
 .../selftests/bpf/prog_tests/verifier.c       |    8 +
 .../testing/selftests/bpf/progs/arena_kfunc.c |   96 +-
 .../selftests/bpf/progs/arena_kfunc_trace.c   |  129 ++
 .../bpf/progs/arena_kfunc_trace_fexit.c       |   24 +
 .../selftests/bpf/progs/task_kfunc_failure.c  |  140 ++
 .../selftests/bpf/progs/task_kfunc_success.c  |   64 +
 .../testing/selftests/bpf/progs/typed_arena.c |  264 ++++
 .../selftests/bpf/progs/typed_arena_async.c   |  200 +++
 .../selftests/bpf/progs/verifier_arena.c      |   77 ++
 .../bpf/progs/verifier_typed_arena.c          |  853 ++++++++++++
 .../selftests/bpf/test_kmods/bpf_testmod.c    |   82 ++
 .../bpf/test_kmods/bpf_testmod_kfunc.h        |    5 +
 tools/testing/selftests/bpf/typed_arena.h     |   17 +
 41 files changed, 5527 insertions(+), 319 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/arena_kfunc_trace.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/typed_arena.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_kfunc_trace.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_kfunc_trace_fexit.c
 create mode 100644 tools/testing/selftests/bpf/progs/typed_arena.c
 create mode 100644 tools/testing/selftests/bpf/progs/typed_arena_async.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_typed_arena.c
 create mode 100644 tools/testing/selftests/bpf/typed_arena.h


base-commit: d4c2f1852c7e4fac2c291eb804715c485a54ac01
-- 
2.53.1-Meta

