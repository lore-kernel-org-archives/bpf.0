Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528284;
	b=LGvy5avxc610ljHL06y8gyWygVWPA5ydSQtXSK7jCQq6RRXTK1M16672ROGp6TO5fRsj
	 BZGkK43u/7JTkBipS6h2D6SXYuN6uv5A0hQUv9dttdr0VWAtPRRLPEqk3n28VbJbaddYR
	 ai8FA6uYGWlo+XGBIG6xBP7qz3j0T1QfnR6GjGBLFC3OCKw5e//NnGgKgph0o5duKr2jq
	 kg2zVUx1LoAOSaTCg5j6zSmlm48Q0elfhThbq/6FYFFgqNgOVMSvhcRS8tYQAZBkIfLsg
	 ptiCcbCy4P1z5bii+8LRSmB7Bt19VlaW0izdc+Nqzll79rn+lSgMCluLpqj5S1Hi6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=voo+n4dQzVwaUtD6D300/YzvtAo68zB0LmvtjxQ4hqg=;
	b=WdMwJ/zaj1T83zJFK+94D49YxsC/6vhPkpPlEzj4YgKUW/hAJyw+/F8t+HD+xwsNsfab
	 LIo3Pj6YH0fhp9ptNO0ShDr80416AP7NZ7yBxlU5bCINpI4mI5JQJhC62dVpaBvho4fwm
	 G8Hf/fmcH8wBfPZw2KJi/LBt/PNlXpAvXfTCPytIZCY0OSGhakQpWfIU89Ur7Ywu4z/Hb
	 23NXXY/bVv6s7N8SZTT5TVExXWi6WzsfzQMfRptMKpy7N+oFJuvTQQhr999v3ySNLvoP7
	 C5OVPHigo7kcw75tUjERyMUN7c9EqlG7pPkY7B+9gjs4ERUyK4ugA/O/4IODIdTRvUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YINyEKNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931EC606A683
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YINyEKNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19FAF1F000D9;
	Thu, 17 Dec 2026 17:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528284;
	bh=voo+n4dQzVwaUtD6D300/YzvtAo68zB0LmvtjxQ4hqg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YINyEKNjYFP1QUArfx6nXjOCFDWLLUEQO89hOmMEieWloOct1f66N1lTO+s3qbxjW
	 ALTkHTwOHjeOaVLAQ0gi//C6UD2u6eziaYLc0e4KzXL5QvUpIQAPBdhj7uJ3VGtEWh
	 cBkrquqjWPyxPZUp8VXrND3UyjiModCWPkIIzn2rrgoaMUMv0/VfPZzMF075C3c1/7
	 TsCx8Kv5Eikkkfb8dHulHhIHT/JzC9hSOGQy2YpeB1/fpHSY5UpqLYBCoVm1RQ5cuW
	 Mjq826gf0GiYKI9d5mAKew/LZFLpID8PsyaH34aelfupN6EcqMhfueNp4pDFcL2BPh
	 zKHQR3UfCYNpg==
Message-ID: <sashiko-outbox-275762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 09/36] selftests/bpf: Check that a kfunc
 fault in arena cancels the program
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <5a5588668a48590181da57de7a5b3221ef45b204.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <5a5588668a48590181da57de7a5b3221ef45b204.1797527075.git.memxor@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:24:43 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] bpf: arena_arg_softirq_fault fails on PREEMPT_RT task-stack
  softirq
- [Medium] selftests/bpf: arena_kfunc_trace fails without arena address
  space
- [Medium] selftests/bpf: static bpf_testmod_arena_read can fold via
  IPA-ICF
- [Medium] selftests/bpf: unguarded musttail in
  bpf_kfunc_arena_tail_test
- [Medium] selftests/bpf: tasklet TOCTOU UAF in
  bpf_kfunc_arena_softirq_test()
- [Medium] selftests/bpf: NULL/dangling deref in
  bpf_kfunc_arena_stash_read()
- [Low] selftests/bpf: arena_kfunc_trace bare offset can collide with
  ASLR
- [Low] selftests/bpf: missing KF_SLEEPABLE on
  bpf_kfunc_arena_softirq_test()
--

commit b714d6eaa257a1f185dd2af76754f6431eb2de08
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

selftests/bpf: Check that a kfunc fault in arena cancels the program

This commit adds BPF selftests and bpf_testmod kfuncs to verify that a
kernel-side arena page fault cancels the calling BPF program with -ECANCELE=
D,
including through nested calls, reference cleanup, and return tracers, while
faults in softirq or fexit context do not cancel it.

> diff --git a/tools/testing/selftests/bpf/progs/arena_kfunc.c b/tools/test=
ing/selftests/bpf/progs/arena_kfunc.c
> index 757aa06185717..e74af480d46cc 100644
> --- a/tools/testing/selftests/bpf/progs/arena_kfunc.c
> +++ b/tools/testing/selftests/bpf/progs/arena_kfunc.c

[ ... ]

> +/*
> + * The fault is in a softirq that the kfunc lets run, which runs on the =
stack of
> + * the kfunc but not on its behalf, so the program is not cancelled. The=
 kfunc
> + * returns 1 if the softirq did not run while it waited.
> + */
> +SEC("syscall")
> +__arch_x86_64
> +__arch_arm64
> +__success __retval(0)
> +int arena_arg_softirq_fault(void *ctx)
> +{
> +	u64 __arena *val;
> +	int ret;
> +
> +	val =3D bpf_arena_alloc_pages(&arena, NULL, 1, NUMA_NO_NODE, 0);
> +	if (!val)
> +		return 2;
> +	stash =3D (u64)val + 2 * PAGE_SIZE;
> +	ret =3D bpf_kfunc_arena_softirq_test((u64 *)stash);
> +	bpf_arena_free_pages(&arena, (void __arena *)val, 1);
> +	return ret;
> +}

[Severity: Medium]
Does arena_arg_softirq_fault fail with -ECANCELED on CONFIG_PREEMPT_RT
kernels?

Under CONFIG_PREEMPT_RT, CONFIG_SOFTIRQ_ON_OWN_STACK is disabled and
__local_bh_enable_ip() runs __do_softirq() directly on the task stack.
Because bpf_prog_find_arena_caller() does not check in_serving_softirq(),
and both bpf_arch_cancel_caller() on x86_64 and arena_ret_walk() on arm64
rely on a stack switch to reject softirq faults, the tasklet fault rewrites
the kfunc return address and cancels the BPF program.

> diff --git a/tools/testing/selftests/bpf/progs/arena_kfunc_trace.c b/tool=
s/testing/selftests/bpf/progs/arena_kfunc_trace.c
> new file mode 100644
> index 0000000000000..730229b37a8a8
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/arena_kfunc_trace.c

[ ... ]

> +/* A global in page 0, through which the program uses the arena */
> +u64 __arena calls;

[Severity: Medium]
Will arena_kfunc_trace fail verification when built with a BPF compiler that
lacks arena address-space support, such as test_progs-bpf_gcc?

Without __BPF_FEATURE_ADDR_SPACE_CAST or __BPF_FEATURE_ARENA, __arena in
bpf_arena_common.h expands only to a BTF type tag and places calls in .bss
instead of .addr_space.1.  Since calls++ is the only arena reference in the
four syscall programs, env->prog->aux->arena remains NULL and
check_kfunc_args() rejects them with -EINVAL when
serial_test_arena_kfunc_trace() loads the skeleton unconditionally.
Associating the arena via bpf_arena_alloc_pages() or skipping when compiler
arena support is absent would avoid this failure.

> +/* Where the kfunc touches the arena, in pages from its start. No page i=
s there. */
> +volatile u64 page;
> +int traced;
> +
> +SEC("syscall")
> +int touch_unpopulated(void *ctx)
> +{
> +	calls++;
> +	bpf_kfunc_arena_arg_test((u64 *)(page * PAGE_SIZE));
> +	return 0;
> +}

[Severity: Low]
Can passing the bare offset page * PAGE_SIZE collide with the populated
calls page under ASLR?

Because arena has max_entries =3D 1 and map_extra =3D 0,
arena_get_unmapped_area() returns the ASLR-chosen user_vm_start without
4 GiB alignment, and arena_vm_fault() maps calls at
kbase + (u32)user_vm_start.  If (u32)user_vm_start equals page * PAGE_SIZE
(for page in 1..10), touch_unpopulated() and the other three syscall
programs access the mapped calls page instead of faulting, causing
run_traced() to fail with retval 0.  Offsetting from &calls or
arena_base(&arena) avoids the collision.

> diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools=
/testing/selftests/bpf/test_kmods/bpf_testmod.c
> index 7815dcc225764..d72b29f4d9a1f 100644
> --- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
> +++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
> @@ -315,6 +315,82 @@ __bpf_kfunc u64 bpf_kfunc_arena_arg_test(u64 *val__a=
rena)
>  	return old;
>  }
> =20
> +/* Not inlined, so that the kfunc below saves its return address before =
the access */
> +static noinline u64 bpf_testmod_arena_read(u64 *val)
> +{
> +	return READ_ONCE(*val);
> +}

[Severity: Medium]
Can GCC's -fipa-icf fold bpf_testmod_arena_read() into
bpf_testmod_arena_tail()?

bpf_testmod_arena_read() is static noinline without __noipa and has the
exact same signature and body as bpf_testmod_arena_tail() in the same
translation unit.  At -O2, GCC can merge them, either dropping
bpf_testmod_arena_read from BTF/kallsyms (breaking
arena_kfunc_trace__open_and_load()) or redirecting
bpf_kfunc_arena_arg_nested_test() directly to bpf_testmod_arena_tail() so
fexit/bpf_testmod_arena_read never runs.  Making bpf_testmod_arena_read()
non-static and marking both helpers __noipa prevents this.

[ ... ]

> +static u64 *bpf_testmod_arena_val;
> +
> +/* Keep an arena address for code that does not get it from the program =
*/
> +__bpf_kfunc void bpf_kfunc_arena_stash(u64 *val__arena)
> +{
> +	bpf_testmod_arena_val =3D val__arena;
> +}
> +
> +/* Read the address that bpf_kfunc_arena_stash() kept */
> +__bpf_kfunc u64 bpf_kfunc_arena_stash_read(void)
> +{
> +	return READ_ONCE(*bpf_testmod_arena_val);
> +}

[Severity: Medium]
Can bpf_kfunc_arena_stash_read() cause a NULL pointer dereference or a
dangling vmalloc use-after-free read?

Both kfuncs are registered under BPF_PROG_TYPE_UNSPEC, and
bpf_testmod_arena_val is never checked for NULL or cleared after the arena
is torn down.  Calling bpf_kfunc_arena_stash_read() before any stash
immediately Oopses on NULL, and calling it after the arena map is closed
dereferences a dangling vmalloc pointer after arena_map_free() has erased
it from arena_tree and scheduled free_vm_area().

> +/* set while the kfunc below runs the tasklet, and by the tasklet when i=
t ran */
> +static bool bpf_testmod_softirq_armed, bpf_testmod_softirq_ran;
> +
> +static void bpf_testmod_softirq_read(struct tasklet_struct *t)
> +{
> +	if (!READ_ONCE(bpf_testmod_softirq_armed))
> +		return;
> +	bpf_kfunc_arena_stash_read();
> +	WRITE_ONCE(bpf_testmod_softirq_ran, true);
> +}
> +
> +static DECLARE_TASKLET(bpf_testmod_softirq_tasklet, bpf_testmod_softirq_=
read);
> +
> +/*
> + * Let a softirq run that reads the arena. local_bh_enable() runs it on =
the
> + * stack of the kfunc, but not on its behalf. Return 1 if it did not run=
 there
> + * but is left to ksoftirqd, which then does not read the arena.
> + */
> +__bpf_kfunc u64 bpf_kfunc_arena_softirq_test(u64 *val__arena)
> +{
> +	bool ran;
> +
> +	bpf_kfunc_arena_stash(val__arena);
> +	WRITE_ONCE(bpf_testmod_softirq_ran, false);
> +	WRITE_ONCE(bpf_testmod_softirq_armed, true);
> +	local_bh_disable();
> +	tasklet_schedule(&bpf_testmod_softirq_tasklet);
> +	local_bh_enable();
> +	WRITE_ONCE(bpf_testmod_softirq_armed, false);
> +	ran =3D READ_ONCE(bpf_testmod_softirq_ran);
> +	return !ran;
> +}

[Severity: Medium]
Is there a use-after-free if bpf_testmod_softirq_tasklet is deferred to
ksoftirqd and runs concurrently with arena teardown?

Nothing synchronizes the bpf_testmod_softirq_armed check and
bpf_kfunc_arena_stash_read() against disarming and returning from
bpf_kfunc_arena_softirq_test(), and tasklet_kill() only runs on module
unload:

CPU0 (caller)                     CPU1 (ksoftirqd)
bpf_kfunc_arena_softirq_test()
  bpf_testmod_arena_val =3D val
  bpf_testmod_softirq_armed =3D true
  tasklet_schedule(...)
  local_bh_enable()
                                  bpf_testmod_softirq_read()
                                    if (!bpf_testmod_softirq_armed) // false
  bpf_testmod_softirq_armed =3D false
  return
arena_map_free()
  latch_tree_erase(&arena->tnode)
                                    bpf_kfunc_arena_stash_read()
                                      *bpf_testmod_arena_val  <-- Oops

Once arena_map_free() erases arena->tnode from arena_tree,
bpf_arena_handle_page_fault() no longer recovers faults for that range, so
ksoftirqd hits an unhandled kernel page fault Oops.  On arm64, the missing
release/acquire ordering between bpf_testmod_arena_val and
bpf_testmod_softirq_armed also allows the tasklet to read a stale pointer.

> +/* Not static, so that tracers can find it by name */
> +noinline u64 bpf_testmod_arena_tail(u64 *val)
> +{
> +	return READ_ONCE(*val);
> +}
> +
> +/*
> + * Jump to the function above, which returns to the caller of the kfunc.=
 A tracer
> + * of either function then sees the same return address.
> + */
> +__bpf_kfunc u64 bpf_kfunc_arena_tail_test(u64 *val__arena)
> +{
> +#if __has_attribute(musttail)
> +	__attribute__((musttail))
> +#endif
> +	return bpf_testmod_arena_tail(val__arena);
> +}

[Severity: Medium]
Does the unguarded __attribute__((musttail)) break building bpf_testmod.ko
on architectures other than x86_64 and arm64?

__has_attribute(musttail) evaluates to true on Clang 13+ and GCC 15+ even on
targets whose ABI or build flags cannot emit a sibling tail call to a
non-static function, such as PowerPC64 ELFv2 (which must restore TOC/r2
after non-local calls) or s390x (built with -mbackchain).  Since
serial_test_arena_kfunc_trace() only runs on x86_64 and arm64, guarding the
attribute with defined(__x86_64__) || defined(__aarch64__) avoids the build
failure on other architectures.

[ ... ]

> @@ -1062,6 +1138,11 @@ BTF_ID_FLAGS(func, bpf_iter_testmod_current_next,
>  BTF_ID_FLAGS(func, bpf_iter_testmod_current_destroy, KF_ITER_DESTROY)
>  BTF_ID_FLAGS(func, bpf_kfunc_common_test)
>  BTF_ID_FLAGS(func, bpf_kfunc_arena_arg_test)
> +BTF_ID_FLAGS(func, bpf_kfunc_arena_arg_nested_test)
> +BTF_ID_FLAGS(func, bpf_kfunc_arena_tail_test)
> +BTF_ID_FLAGS(func, bpf_kfunc_arena_softirq_test)

[Severity: Low]
Should bpf_kfunc_arena_softirq_test be marked KF_SLEEPABLE (or bail out when
in_interrupt() || irqs_disabled())?

It unconditionally calls local_bh_disable() and local_bh_enable(), which
assert !in_hardirq() and enabled IRQs (and take a sleepable local_lock on
CONFIG_PREEMPT_RT), yet it is registered in bpf_testmod_common_kfunc_ids
under BPF_PROG_TYPE_UNSPEC without KF_SLEEPABLE.  Calling it from a tracing
or perf_event program in hardirq, NMI, or IRQ-disabled context triggers
warnings and lockdep splats.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D9
