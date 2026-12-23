Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003851;
	b=oPEwb/VIdPbbEyjX9BL/k1s5TDF3gclESeFqC7znmIvi6kdzJCWfBR2ulXGasgbHW2Ri
	 2tbVOB8aQ043hqR0SO0Egvh1MT+C4CxYcWytPC/3hBAWA3A7BZyXIZMAol+9bETOixGwf
	 t2M36yzgo4nt3j/Fp6ONCGBMbGFIBg+LTWnuD7cveTcOWUU5quyWD+Wj/sAKqrwI6oPbG
	 HlIT3VLaiBfjl2HUaFSUSTPSXIe7t/ivlcGTKWrRmaSF6SMjxlItGS2AzxV+IWNTIOj6K
	 bLF5UwCm4OBw6krx8tMwzwo/71I0QafTYska7BD00CsdG8qU6cXvvXcQiY+/pZEsBvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FgclSrb9KxvyAXkDkccwuGImuWd3Kk+XVSEe9R4A8rs=;
	b=nOHga28fGAgY4Fev6NgQPxTlMSd4js1gLRepQ1ImcQ/Wggf16coyvsLtwCNWk42xcRa3
	 SNT7ZyjMr+AiT+gw0y2w4lcd9rwH2cOFZUp/oDJcQaUO6WAaj/Uqq4JuNs/vj/LzPgK51
	 XKGd5YFcZXCSmW7tVwozc/FfibRBjcGnIs9b4RhuY9Kojplw/cBG1YhurSnlZgVTnTEgj
	 dSNFJhh5dWSdiswdpJWxYAjtTmU2AdFjka+ywfCCywhaNR1UUeecynaKb47TmYNqUevIM
	 +586zL34UFrrzncLuBq0QEyLIiAd9hVK5rPgLXR8ZxSemyXQIzCyNrPDfy3zLjy687Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsdZN2Aw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2A3606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsdZN2Aw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E011F000D9;
	Wed, 23 Dec 2026 05:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003851;
	bh=FgclSrb9KxvyAXkDkccwuGImuWd3Kk+XVSEe9R4A8rs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JsdZN2AwfcPog3cmetuX3BC7WNxscwHapIj5qlcmse1yDOUQEuri34O/kvMyZbAQ2
	 ZpfjsSCJ5slXPrnyg7ONaPfqXcejFkg5fP++rTmkfKchy+6KUkllDIMcSMuoxuK1gA
	 1pRj0qfU3V4DxAYQ2fk4KzJbTX+/HzZm1zK/urNy0pybGkl16LsLwbV9aGC/tzoreP
	 Y6m8HwSGZRuCAAJuXgde5CSbBlL79JA9PMnV230MgAQ8hFo2mSmf8jSMV33gOijR6I
	 O0y/r1mR7E3mWc1DuBh/l6blu59AP5E2yxN3TZoomWV8A+56vi49ztQvecYjxn7VT1
	 VDXtlMi9bXWHw==
Message-ID: <sashiko-outbox-285578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next v2 4/6] bpf: Protect loaded instruction
 pages before verification
Reply-To: sashiko-reviews@lists.linux.dev
To: nullKratos <jorgeekratos@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <c7c57b57436c4e7be7a345655a2637a4e0b60bdb.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
 <c7c57b57436c4e7be7a345655a2637a4e0b60bdb.1798001241.git.jorgeekratos@gmail.com>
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
Date: Wed, 23 Dec 2026 05:30:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] bpf: missing arm64 bpf_arch_copy_insns() triggers broadcast
  IPIs on RO edits
- [Medium] bpf: jit_subprogs() patches frozen maps before fallible dump
  rewrite
- [Medium] bpf: bpf_prog_alloc_entries() causes O(N) TLB shootdowns
  sealing placeholders
- [Low] bpf: jit_subprogs() mixes __free() cleanup helpers with goto
  unwinding
--

commit 0769a8040876d4714f08d49ebc3989001bb407ea
Author: nullKratos <jorgeekratos@gmail.com>

bpf: Protect loaded instruction pages before verification

This commit adds CONFIG_BPF_PROG_INSN_RO to make loaded BPF instruction
pages read-only before verification, packs JIT subprograms so their
instruction pages are sealed in one operation, and adds a riscv64
bpf_arch_copy_insns() implementation.

Link: https://github.com/KSPP/linux/issues/154

> diff --git a/kernel/bpf/Kconfig b/kernel/bpf/Kconfig
> index 307aa5a2b2938..5baca86e90cce 100644
> --- a/kernel/bpf/Kconfig
> +++ b/kernel/bpf/Kconfig
> @@ -84,6 +84,22 @@ config BPF_JIT_DEFAULT_ON
>  	def_bool ARCH_WANT_DEFAULT_BPF_JIT || BPF_JIT_ALWAYS_ON
>  	depends on HAVE_EBPF_JIT && BPF_JIT
> =20
> +config BPF_PROG_INSN_RO
> +	bool "Protect BPF instruction pages during verification and JIT compila=
tion"
> +	depends on BPF_SYSCALL && BPF_JIT && ARCH_HAS_SET_MEMORY
> +	depends on X86_64 || ARM64 || (RISCV && 64BIT)

[Severity: Medium]
Should arm64 provide its own bpf_arch_copy_insns() override like riscv64
does?

Without one, arm64 falls back to the weak bpf_arch_copy_insns() ->
bpf_arch_text_copy() -> aarch64_insn_copy() -> __text_poke() for every
16 KiB chunk in bpf_prog_write_insns().  __text_poke() unconditionally
calls flush_icache_range() -> kick_all_cpus_sync(), issuing a synchronous
all-CPU broadcast IPI on non-executable BPF instruction data.

For a 1M-instruction program, a single rewrite pass can emit up to 512
broadcast IPIs.  An arm64 bpf_arch_copy_insns() that writes through the
temporary fixmap without flushing the I-cache would avoid this.

[ ... ]

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index 9d914929dd12f..d7b8113f055e8 100644
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

>  static int jit_subprogs(struct bpf_verifier_env *env)
>  {
> +	struct bpf_insn_batch dump __free(bpf_insn_batch) =3D {};
>  	struct bpf_prog *prog =3D env->prog, **func, *tmp;

[ ... ]

> @@ -2475,14 +2491,21 @@ static int jit_subprogs(struct bpf_verifier_env *=
env)
>  	 * run last pass of JIT
>  	 */
>  	for (i =3D 0; i < env->subprog_cnt; i++) {
> +		struct bpf_insn_batch batch __free(bpf_insn_batch) =3D {};

[Severity: Low]
This isn't a bug, but jit_subprogs() mixes __free(bpf_insn_batch) with
its existing goto out_done and goto out_free error unwinding.  Freeing
dump and batch explicitly, or converting the rest of the function to
scope-based cleanup, would follow the Cleanup API convention.

[ ... ]

> @@ -2519,26 +2542,35 @@ static int jit_subprogs(struct bpf_verifier_env *=
env)
>  		func[i]->aux->used_map_cnt =3D 0;
>  	}
> =20
> -	/* finally lock prog and jit images for all functions and
> -	 * populate kallsysm. Begin at the first subprogram, since
> -	 * bpf_prog_load will add the kallsyms for the main program.
> -	 */
> -	for (i =3D 1; i < env->subprog_cnt; i++) {
> +	/* Finalize every JIT image, including the main function's separate cop=
y. */
> +	for (i =3D 0; i < env->subprog_cnt; i++) {
>  		err =3D bpf_prog_lock_ro(func[i]);
>  		if (err)
>  			goto out_free;
>  	}
> =20
> -	for (i =3D 1; i < env->subprog_cnt; i++)
> -		bpf_prog_kallsyms_add(func[i]);
> -
>  	/* Last step: make now unused interpreter insns from main
>  	 * prog consistent for later dump requests, so they can
>  	 * later look the same as if they were interpreted only.
>  	 */
> -	for (i =3D 0, insn =3D prog->insnsi; i < prog->len; i++, insn++)
> -		if (bpf_pseudo_func(insn))
> -			insn[1].imm =3D insn_callee(env, i);
> +	for (i =3D 0, insn =3D prog->insnsi; i < prog->len; i++, insn++) {
> +		struct bpf_insn hi;
> +
> +		if (!bpf_pseudo_func(insn))
> +			continue;
> +		hi =3D insn[1];
> +		hi.imm =3D insn_callee(env, i);
> +		err =3D bpf_prog_queue_insns(prog, &dump, i + 1, &hi, 1);
> +		if (err)
> +			goto out_free;
> +	}
> +	err =3D bpf_prog_flush_insns(prog, &dump);
> +	if (err)
> +		goto out_free;
> +
> +	/* The loader registers the main program after the last fallible edit. =
*/
> +	for (i =3D 1; i < env->subprog_cnt; i++)
> +		bpf_prog_kallsyms_add(func[i]);

[Severity: Medium]
Can a failure in this dump rewrite leave frozen maps permanently poisoned
with freed JIT function addresses?

Earlier in jit_subprogs(), resolve_func_ptrs() sets BPF_MAP_USER_PATCHED
in map->user and writes func[subprog]->bpf_func into frozen array maps.
Under CONFIG_BPF_PROG_INSN_RO, bpf_prog_queue_insns() can now fail with
-ENOMEM and jump to out_free.

When out_free frees the func[i] JIT images, __bpf_free_used_maps() runs
cmpxchg(&map->user, (unsigned long)aux, 0), which fails to match once
BPF_MAP_USER_PATCHED is set.  Every future load using that map is then
rejected in bpf_map_claim() with -EBUSY, leaving freed JIT pointers behind.

Since the dump rewrite only depends on prog->insnsi and
env->subprog_info, moving it before resolve_func_ptrs() would avoid this.

[ ... ]

> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> index 53b4d5c840fc4..b56fabd1dadf2 100644
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c

[ ... ]

> @@ -3137,7 +3138,13 @@ static struct bpf_prog *bpf_prog_alloc_attr(union =
bpf_attr *attr, bpfptr_t uattr
>  			     make_bpfptr(attr->insns, uattr.is_kernel),
>  			     bpf_prog_insn_size(prog)) !=3D 0)
>  		goto free_prog;
> +	/* Protect the submitted image before the first verifier or LSM read. */
> +	err =3D bpf_prog_seal_insns(prog);
> +	if (err)
> +		goto free_prog;

[Severity: Medium]
Does sealing every program here cause O(entry_cnt) global TLB shootdowns
during multi-entry BPF_PROG_LOAD?

bpf_prog_alloc_entries() loops entry_cnt + 1 times calling
bpf_prog_alloc_attr() with eattr.insn_cnt =3D 1 for throwaway placeholder
entries that are never verified or JITed directly.  Each call now runs
set_memory_ro() and sets VM_FLUSH_RESET_PERMS.

When finish_entry() later resizes entries larger than one page via
bpf_prog_realloc(), each one triggers another set_memory_ro() and a
vm_reset_perms() shootdown when the placeholder is freed, and
bpf_prog_free_entries() frees them individually on teardown.

Deferring sealing for placeholder entries until finish_entry() populates
them, or batching them like bpf_alloc_subprog_pack(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798001241.gi=
t.jorgeekratos@gmail.com?part=3D4
