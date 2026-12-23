Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996341;
	b=GW7VtjzB8UBcaBx9z3f0Bw3LKqyND/dOoGiQgrkcs17wtt3rNST3UCBuKRPOf31q0mtK
	 8XwB0XfwKwGybnCScCRRG9aGXSD21ZqbDp+f8xFoUcf59zJRfswhiSm4pHsdejmVboo5a
	 eQ8XuROS9lmJoumwgW3d3vs8P7/s3ZFx02ln03dYZ0N+rAczKTa/upriLHGl7SAA2gWfE
	 fpDsI8DSwcS2jox7bkxs0nabh+r+f6DNoiIgEvHaRVDQ7B37Bb+l10NA4cVORyMrks8cQ
	 fACSgcZdxUMTWcz71tI8Q1o1EeoRfs5qGthOLbzKnrIz+RX+lNlLb/vK2Dy9h8Nx3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=keiSglxt1hyl7AVVziI8x2+M3ms70ZVt8y1EO789pK0=;
	b=Y8hMsBatL9y8skX/R9yRtdXRFvdBlA+P+/NZayhbFz4DZo4dlkc2M7KuNcAK+oKReIW5
	 6ab3V421+Kxh4OPUv2WL047hKl2e/YFHv+eg4FVoSFDWOtt0Rk88cOiDhNn3VFMRC/GUr
	 9D+BS0hgfcDa2wTaLwjPy+E8OzVLS8niHMWKkPJlCaVj2hKWhHyepnJonPpB7SpH8wNQL
	 HHf9iA2CInY4/etfrjTsiSDIZ9KYKY+/XlT44QPMDp4nMYlWTYc+v5k17fdc6Mp/5XKOX
	 WZdrQ+85Yfx/Xo8IwWiIp4Gir9LWQyw8IRfNQrIyPgBSTEX0wHMowxrRD5pLfmaVTEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a080Y0A2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC11D606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a080Y0A2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291021F000DA;
	Wed, 23 Dec 2026 03:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996341;
	bh=keiSglxt1hyl7AVVziI8x2+M3ms70ZVt8y1EO789pK0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=a080Y0A2RVfZNX4woF583+BCIBzo68zsgi48b9y1GhDwuBUBxG0M5qp1Z+Q4CmBG2
	 /hAWdj6DyRDsIiM7ThPRtW4EV6YlMNHi49TxG2Z5QCPoufc62bfGbyVEFifJ27HME5
	 juNNLQxlHE/wvMcfuf+x8ydEConJwuvyGdwq5Ns69i1oGVW7nWf4nFeo3rDkmcTItJ
	 4YTyBgc5WLcls92fceDVa99N2aw3KW/caHPCWvILG/IqvVRfwbHQ1Zg4wcPXQBsmcx
	 vMjJEyWYfy6H0hry3msQwFjoTqJZAI21eY4StA1+IdqE95OulE3TRkcsi1MRQOZb9H
	 DTsA9yBWmzXDQ==
Message-ID: <sashiko-outbox-285388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC bpf-next] Read-only BPF instruction pages during
 verification and JIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jorgee Kratos" <jorgeekratos@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <CABFT46b9QZ28K+sUxbgPEUQv=nkH5xVN-LppZGT_zxvtL5E3gg@mail.gmail.com>
References: <CABFT46b9QZ28K+sUxbgPEUQv=nkH5xVN-LppZGT_zxvtL5E3gg@mail.gmail.com>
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
Date: Wed, 23 Dec 2026 03:25:40 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] bpf: missing Signed-off-by trailer in commit message
- [High] bpf: direct write to read-only patch-list insns in
  bpf_do_misc_fixups()
- [Medium] bpf: unbatched bpf_arch_text_copy() calls cause lock and IPI
  storms
- [Medium] bpf: sealing transient verifier allocations amplifies TLB and
  vmap stalls
- [Medium] bpf: bpf_convert_ctx_accesses() clobbers zext_dst via
  bpf_patch_list_add()
- [Low] bpf: off-by-one range_overflows() check in
  patch_list_reserve_insns()
--

commit d8232a59dbaef1d3086d9223734fe914fc273347
Author: Jorgee Kratos <jorgeekratos@gmail.com>

> Read-only BPF instruction pages during verification and JIT
>
> Hi all,
>
> KSPP issue 154 asks whether the kernel can make BPF instruction pages
> read-only before verification [1]. The verifier still needs to relocate
> map references and apply fixups, so the attached patch routes those
> edits through bpf_prog_replace_insns().
>
> The patch adds CONFIG_BPF_PROG_INSN_RO to bpf-next 6eb627effe3d. The
> option defaults to off. When enabled, BPF_PROG_LOAD puts the writable
> program header at the end of one page and starts the instructions on
> the next. The loader makes the instruction mapping read-only
> immediately after copying in the program.
>
> The helper checks the offset and count against both the program length
> and the allocation before calling bpf_arch_text_copy(). Edits that
> change the layout build a replacement image first. Finalization closes
> the edit path for the program and its JIT subprograms.
>
> The tradeoff I'd like feedback on is the direct map fragmentation that
> commit e1608f3fa857 sought to avoid [2]. On x86-64 under QEMU, the
> total memory reported in fdinfo for 64 two-instruction programs rose
> from 256 KiB to 512 KiB with protection enabled. That's one extra 4 KiB
> page per program.
>
> In three fresh boots with protection enabled, DirectMap4k was still 2
> MiB above its starting value 30 seconds after closing all 64 program
> fds. It stayed at its initial value on the original kernel and with the
> option off.
>
> All eight KUnit cases passed on x86-64, arm64 and riscv64 with the JIT
> enabled at boot. They check page permissions before and after rewrites,
> including an edit that spans two pages.
>
> The patch keeps the instruction mapping read-only until release. For
> JITed programs, would you end protection once compilation finishes?
> Which workloads would you use to measure the cost of frequent program
> loads and teardown on hardware?
>
> [1] https://github.com/KSPP/linux/issues/154
> [2] https://git.kernel.org/linus/e1608f3fa857

[Severity: High]
This patch is missing a Signed-off-by trailer.

[ ... ]

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index 67397b3a3aecc..62598eadf54de 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c
> @@ -103,26 +103,163 @@ enum page_size_enum {

[ ... ]

> +int bpf_prog_seal_insns(struct bpf_prog *prog)
> +{
> +#ifdef CONFIG_BPF_PROG_INSN_RO
> +	struct vm_struct *area;
> +
> +	if (!PAGE_ALIGNED(prog->insnsi) || prog->pages < 2 || !bpf_prog_fits(pr=
og, prog->len))
> +		return -EINVAL;
> +	area =3D find_vm_area(bpf_prog_base(prog));
> +	if (!area || area->nr_pages !=3D prog->pages)
> +		return -EINVAL;
> +
> +	/* Even a failed permission change can update a prefix of the range. */
> +	area->flags |=3D VM_FLUSH_RESET_PERMS;
> +	return set_memory_ro((unsigned long)prog->insnsi, prog->pages - 1);
> +#else
> +	return 0;
> +#endif
> +}

[Severity: Medium]
Does sealing every transient verifier allocation multiply TLB shootdowns
and vmap lock contention during program load?

With CONFIG_BPF_PROG_INSN_RO enabled, bpf_prog_seal_insns() runs not just
once on initial load, but on every pl->storage resize in
patch_list_reserve_insns(), every bpf_patch_list_commit() via
patch_image_alloc(), and every subprogram in jit_subprogs().  Each seal
calls set_memory_ro() (splitting direct-map huge pages and flushing TLBs
across CPUs, under init_mm's mmap_write_lock on riscv64), and each vfree()
of a VM_FLUSH_RESET_PERMS area runs vm_reset_perms() under the global
vmap_purge_lock.

On multi-pass programs with subprograms, this multiplies system-wide TLB
shootdowns and lock stalls by the number of rewrite passes and subprograms
rather than paying the cost once per program.

[ ... ]

> +int bpf_prog_replace_insns(struct bpf_prog *prog, u32 off,
> +			   const struct bpf_insn *insns, u32 cnt)
> +{

[ ... ]

> +	/* Keep the time spent in the architecture's patching section bounded. =
*/
> +	while (bytes) {
> +		size_t n =3D min(bytes, PAGE_SIZE - offset_in_page(dst));
> +
> +		ret =3D bpf_arch_text_copy(dst, (void *)insns, n);
> +		if (IS_ERR(ret))
> +			return PTR_ERR(ret);

[Severity: Medium]
Can unbatched bpf_arch_text_copy() calls cause severe lock contention and
broadcast IPI storms on non-trivial programs?

Most verifier passes (such as bpf_do_misc_fixups(), bpf_check_core_relo(),
sanitize_dead_code(), and per-patch writes into pl->storage) call
bpf_prog_replace_insns() per instruction or per patch, patch_image_emit()
flushes every 64 instructions, and the loop here further splits multi-page
copies into PAGE_SIZE chunks.

Every bpf_arch_text_copy() call acquires global text_mutex (x86_64 and
riscv64) or raw_spin_lock_irqsave(&patch_lock) (arm64), and on riscv64
patch_text_nosync() -> flush_icache_all() broadcasts a synchronous IPI to
every online CPU for non-executable BPF data.  Batching verifier rewrites
and letting multi-page copies run in a single patching pass would avoid
repeating these locks and cross-CPU flushes.

[ ... ]

> @@ -356,23 +554,81 @@ static int patch_list_reserve_patch(struct bpf_patc=
h_list *pl)
>  	return 0;
>  }
> =20
> -static int patch_list_reserve_insns(struct bpf_patch_list *pl, u32 cnt)
> +/*
> + * Blinding and verifier passes can queue replacements for most of a
> + * program. Keep the queue under the same permissions as the final image.
> + */
> +static int patch_list_reserve_insns(struct bpf_patch_list *pl, const str=
uct bpf_prog *prog,
> +				    u32 cnt)
>  {
>  	struct bpf_insn *insns;
>  	u32 cap;
> =20
> +	if (range_overflows(pl->insn_cnt, cnt, (u32)BPF_PROG_MAX_LEN))
> +		return -E2BIG;

[Severity: Low]
Is range_overflows() off by one here when cnt is 0?

range_overflows(start, size, max) rejects start =3D=3D max even when size is
0.  When __bpf_patch_list_add() overwrites the tail of an already-queued
patch with len =3D=3D 1 (such as store_access in bpf_convert_ctx_accesses()
after a nospec prefix), it calls patch_list_reserve_insns() with cnt =3D=3D=
 0
and will spuriously return -E2BIG if pl->insn_cnt is already
BPF_PROG_MAX_LEN.

Using range_end_overflows(pl->insn_cnt, cnt, (u32)BPF_PROG_MAX_LEN) (or
returning early on !cnt) would allow zero-growth reservations at the
limit.

[ ... ]

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index e8bfd89b17d2a..fce4a8346527a 100644
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -2180,6 +2217,14 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_e=
nv *env)
>  		insn =3D bpf_patch_list_add(env, i, insn_buf, cnt);
>  		if (IS_ERR(insn))
>  			return PTR_ERR(insn);
> +		continue;
> +store_access:
> +		if (memcmp(&edited, &env->prog->insnsi[i], sizeof(edited))) {
> +			/* A nospec prefix puts the instruction in the queue. */
> +			ret =3D PTR_ERR_OR_ZERO(bpf_patch_list_add(env, i, &edited, 1));
> +			if (ret)
> +				return ret;
> +		}
>  	}

[Severity: Medium]
Does calling bpf_patch_list_add() unconditionally at store_access clobber
the liveness-derived zext_dst flag when nospec is false?

When nospec is false, bpf_patch_list_add() takes its len =3D=3D 1 fast path
and overwrites env->insn_aux_data[i].zext_dst with
bpf_insn_def32(env->prog, insn) >=3D 0 (and clears non_stack_access).  For
narrow BPF_PROBE_MEM, BPF_PROBE_MEM32, and 32-bit BPF_PROBE_ATOMIC
instructions whose upper 32 bits were computed dead by
bpf_compute_live_registers(), this flips zext_dst from false to true even
when CONFIG_BPF_PROG_INSN_RO is disabled.

In bpf_opt_subreg_zext_lo32_rnd_hi32(), that skips BPF_F_TEST_RND_HI32
randomization for probed loads and arena atomics, and emits unnecessary
BPF_ZEXT_REG instructions on bpf_jit_needs_zext() architectures and for
32-bit arena BPF_CMPXCHG on all architectures.  Calling
bpf_prog_replace_insn(env->prog, i, edited) when !nospec would preserve
the aux metadata.

[ ... ]

> @@ -3998,6 +4071,12 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *en=
v)
>  		}
>  		insn->imm =3D BPF_CALL_IMM(fn->func);
>  next_insn:
> +		/* A queued replacement already owns its copy of the instruction. */
> +		if (insn =3D=3D &edited && memcmp(insn, &prog->insnsi[i], sizeof(*insn=
))) {
> +			ret =3D bpf_prog_replace_insn(prog, i, edited);
> +			if (ret)
> +				return ret;
> +		}

[Severity: High]
Will insn->imm =3D BPF_CALL_IMM(fn->func) fault on a read-only page when
reached from the aux->arg_prog or call_with_percpu_alloc_ptr branches?

Earlier in bpf_do_misc_fixups(), both branches queue a multi-instruction
patch and jump to patch_call_imm:

kernel/bpf/fixups.c:bpf_do_misc_fixups() {
	...
	insn =3D bpf_patch_list_add(env, i, insn_buf, cnt);
	if (IS_ERR(insn))
		return PTR_ERR(insn);
	goto patch_call_imm;
	...
}

With CONFIG_BPF_PROG_INSN_RO enabled, bpf_patch_list_add() returns a
pointer into the read-only pl->storage->insnsi page, so the direct store
at patch_call_imm causes an immediate kernel page fault when loading any
program that calls helpers such as bpf_timer_set_callback() or
bpf_per_cpu_ptr().  Resolving the helper immediate before queuing the
patch would avoid writing through insn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CABFT46b9QZ28K+sUxb=
gPEUQv=3DnkH5xVN-LppZGT_zxvtL5E3gg@mail.gmail.com?part=3D1
