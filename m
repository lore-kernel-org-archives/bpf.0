Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001159;
	b=Qeb07YJmqoBZ7pOgjxUvJiAysWAdhydJkfemyW4YkLmIrsHIulF8E1WwXCq7DsV9NPpG
	 LKlkedAjoddmkgsytlE/gaDOn2Hjuy9y8+EzUkquMmH+P8jWVSvqkj4xK/4gTwpHp/9zU
	 WrT2DP20yTKVkw5UiJDp06uCACdsIWHrvXFgcbQkQOcTSgq2+t30Q1EhR9nHs+XJb/LJi
	 9QVdx4KBMTb1cg1W0mkXWU8FdxBT/RFIUtTlsLUJCocYCX1dy0P0DEdQX0106J35KdlKv
	 sCCXktl1oUCGOPJknRtclY27/Ub3jmaiMU9twVLqODNfJQa8hLLgGdPtWIAslg3rKCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001159;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=08wlpKZ/SAN0hNeeWlvqFo/lYx0K9wMMMOgh0jmAHrM=;
	b=MnxaERMEHNmJHXy2iKs9eoM8COaco+MiBWsYrCDerPpMwD4x6wu9X3urCilOlk/QaGam
	 x6AxV2jkxVSo11gvADLFvp7jMKlNHvKoVMq0N3s9rf68W2NNCpF/jddrpT/PcHEaNJsyX
	 WwppTzSMW4uEhQkT7VVw57yiH4yu4TYtm7uUeA3QjjwO/EMR445ljPpmamG5X/gEw7snS
	 Cw2oZPo8vYqWrPH9uNrn5wT2ROhHTFir6xY9LEfcLtRTts/aXc8hozR/z2nX0EPNtyczs
	 Qy9dRIKGWuvUrAikqa7LN7SmWl03ICGZzPmpu6diEzIgaGa/jpljJ7FHMtLrVfZe1fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRi1BtRz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22762606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRi1BtRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CDCB1F01562;
	Fri, 11 Dec 2026 14:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001158;
	bh=08wlpKZ/SAN0hNeeWlvqFo/lYx0K9wMMMOgh0jmAHrM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YRi1BtRz/r77rPEqypYId0fp7x37dHzGFPSnQGCTTAv8sQ7Vu703JKJoZL17Eqn9I
	 PPOuTyjltRlw8fhEe+ZOQ8hZrQ+HuPimHVSBRV9dNeFLV4yjH7hb2FmUa6Gx8SCq6i
	 aOBW2DJ/tgPVOj3M6XsIt/jSxzTUjdsTGNwlvmz0/USSJ6jRXBkwlE1jlsSNVBrIci
	 W7WKIsbSRGgJ1+Sd3x6h+nXJ/6yWam4OkOO76879cBRz3Xq6hbGYpBaAD7SOvnCI3L
	 hC5V6oMlAtRp3hUFa3OOOqmjbDqeauBZ0aRwkYuCD8N7pBU68ftX0jrRcQ0p5aXgAA
	 VIAnhwHKSb2Ag==
Message-ID: <sashiko-outbox-263756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viktor Malik" <vmalik@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
References: <cover.1796999810.git.vmalik@redhat.com>
 <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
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
Date: Fri, 11 Dec 2026 14:59:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] bpf: write to read-only prog page in bpf_prepare_filter()
- [High] bpf: missing CONFIG_BPF_JIT=3Dn stub for bpf_flush_pred_local()
  breaks build
- [High] bpf: bpf_flush_pred_local() forward declaration omits
  __always_inline
- [Medium] bpf: gating nohz_full flush on unpriv_cbpf leaves stale-BTB
  mitigation gap
- [Medium] bpf: bpf_flush_pred_local() adds hot-path overhead on
  non-nohz_full systems
--

commit 8d803a38d08fd6c71d853a47b1385662adbe1626
Author: Viktor Malik <vmalik@redhat.com>

bpf: Flush branch predictors before classic progs on nohz_full CPUs

This commit adds a bpf_arch_pred_flush_local() static call hook and calls
bpf_flush_pred_local() in __bpf_prog_run() to flush local branch
predictors before running unprivileged classic BPF programs on nohz_full
CPUs.

> diff --git a/include/linux/filter.h b/include/linux/filter.h
> index c70b9f5400804..dbcdd077eb7ed 100644
> --- a/include/linux/filter.h
> +++ b/include/linux/filter.h
> @@ -959,6 +959,8 @@ typedef unsigned int (*bpf_dispatcher_fn)(const void =
*ctx,
>  					  unsigned int (*bpf_func)(const void *,
>  								   const struct bpf_insn *));
> =20
> +static void bpf_flush_pred_local(const struct bpf_prog *prog);

[Severity: High]
Should this forward declaration include __always_inline?

__bpf_prog_run() calls bpf_flush_pred_local() immediately below, while the
definition later in this header uses static __always_inline.  GCC emits a
"declared inline after being called" warning for every translation unit
that includes include/linux/filter.h, which breaks builds with
CONFIG_WERROR=3Dy.

> +
>  static __always_inline u32 __bpf_prog_run(const struct bpf_prog *prog,
>  					  const void *ctx,
>  					  bpf_dispatcher_fn dfunc)
> @@ -966,6 +968,7 @@ static __always_inline u32 __bpf_prog_run(const struc=
t bpf_prog *prog,
>  	u32 ret;
> =20
>  	cant_migrate();
> +	bpf_flush_pred_local(prog);

[Severity: High]
Does this break builds when CONFIG_BPF_JIT is disabled?

__bpf_prog_run() calls bpf_flush_pred_local() unconditionally, but its
only definition is inside #ifdef CONFIG_BPF_JIT and the #else block has no
stub.  With CONFIG_BPF=3Dy and CONFIG_BPF_JIT=3Dn, Clang fails with an
undefined internal function error and GCC fails to link translation units
that call __bpf_prog_run().

[ ... ]

> @@ -1695,8 +1698,23 @@ typedef void (*bpf_jit_fill_hole_t)(void *area, un=
signed int size);

[ ... ]

>  DECLARE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
> =20
> +void __bpf_flush_pred_local(void);
> +
> +static __always_inline void bpf_flush_pred_local(const struct bpf_prog *=
prog)
> +{
> +	if (static_branch_unlikely(&bpf_pred_flush_enabled) && prog->unpriv_cbp=
f)
> +		__bpf_flush_pred_local();
> +}

[Severity: Critical]
Can setting fp->unpriv_cbpf in bpf_prepare_filter() write to a read-only
page and oops the kernel?

In commit "bpf: Track unprivileged classic BPF programs",
bpf_prepare_filter() sets fp->unpriv_cbpf after bpf_migrate_filter()
returns.  When CONFIG_BPF_JIT_ALWAYS_ON is disabled and !fp->jited (for
example with bpf_jit_enable=3D0 or JIT fallback to the interpreter), the
call chain bpf_migrate_filter() -> bpf_prog_select_runtime() ->
__bpf_prog_select_runtime() -> bpf_prog_lock_ro() marks the struct
bpf_prog pages read-only with set_memory_ro():

net/core/filter.c:bpf_prepare_filter() {
	...
	if (!fp->jited)
		fp =3D bpf_migrate_filter(fp);

	if (!IS_ERR(fp))
		fp->unpriv_cbpf =3D !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN);

	return fp;
}

Any unprivileged user loading a classic BPF filter via seccomp() or
SO_ATTACH_FILTER then triggers a write-protection page fault on the
read-only vmalloc page.  Setting fp->unpriv_cbpf before bpf_jit_compile()
and bpf_migrate_filter() avoids this while keeping the flag across
bpf_prog_realloc() and bpf_prog_clone_create().

[Severity: Medium]
Does gating the local flush on prog->unpriv_cbpf leave a mitigation gap on
nohz_full CPUs once broadcast flushes omit them?

A privileged BPF program on a nohz_full CPU can train the BTB for the
indirect call in __bpf_prog_run() to a JIT slot address and then be freed.
If an unprivileged user on a housekeeping CPU loads a crafted cBPF program
that reuses that slot, the broadcast flush skips the nohz_full CPU.  When
the nohz_full CPU later runs another privileged BPF program
(unpriv_cbpf =3D=3D 0), bpf_flush_pred_local() skips the local flush, so the
stale BTB entry can still speculatively jump to the unprivileged cBPF
gadget.

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index 29a5dc200028a..83cb10ab902ad 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> @@ -1203,6 +1205,18 @@ DEFINE_STATIC_CALL_NULL(bpf_arch_pred_flush, bpf_a=
rch_pred_flush);
>   * static branch instead of repeatedly querying the static call target.
>   */
>  DEFINE_STATIC_KEY_FALSE(bpf_pred_flush_enabled);
> +EXPORT_SYMBOL_GPL(bpf_pred_flush_enabled);
> +
> +/*
> + * Flush the local CPU's branch predictors before running an unprivileged
> + * classic program on an isolated (nohz_full) CPU.
> + */
> +void __bpf_flush_pred_local(void)
> +{
> +	if (!housekeeping_cpu(raw_smp_processor_id(), HK_TYPE_KERNEL_NOISE))
> +		static_call_cond(bpf_arch_pred_flush_local)();
> +}
> +EXPORT_SYMBOL_GPL(__bpf_flush_pred_local);

[Severity: Medium]
Does gating bpf_flush_pred_local() on bpf_pred_flush_enabled add
unnecessary hot-path overhead when nohz_full is not in use?

On x86_64 systems with eIBRS or AutoIBRS, bpf_pred_flush_enabled is
enabled at boot regardless of nohz_full.  Every __bpf_prog_run() call
then takes the cold static_branch_unlikely jump and reads
prog->unpriv_cbpf (pulling cacheline 0 of struct bpf_prog in addition to
cacheline 1 where bpf_func lives), and every unprivileged cBPF run makes
an out-of-line call to __bpf_flush_pred_local() only to return on
housekeeping_cpu().  Using a separate static key enabled only when
housekeeping_enabled(HK_TYPE_KERNEL_NOISE) is true would keep the
non-nohz_full fast path to a single NOP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796999810.gi=
t.vmalik@redhat.com?part=3D2
