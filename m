Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001492;
	b=0oKJK8d9cnmZmMat0rwDhD+N5cTKQeOaFT95A57K5wd0MqCgPsj3NQHuoqP16xWSa2kK
	 nmXRB2qdHnQAJm2I8ZXQxngbRVp5sP8ErPLGpleWbx2DvsgYio7d2n/ln0QFUTocygV6B
	 qJFv7riL795T+/DvOsFewoHIVtHioqQnSBfPvksnoWvwfN2k/E2uHSwrdDBySO1Wja3k4
	 DX+9iX+GxWmIazH5/VIiAxQQPjRqNL5YioFR9/+aN7LFw+EIqkxUTTjmV1LqxVjBUJqpv
	 18pHPnnyzUlBcqs1jzFLHZ+r/qZpmlmUUa52RXNiZJa2g2dic3d0GEgLfkbAta2ejDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TcYrC2Wi2dnSiK73YTK+WqoQpAgaZ0KBqSnhMm0svyg=;
	b=zTaFLkquKm6zU7gkgJw8Yp5weJxkANWVEKvuhs1zxphlNhGcx882NxDKviZ79JXAWi5x
	 Y37OLmoCd6Xr8+qvP6Eb3xgA3C258JgahzJxZV3LcYthy+dhybMNba6y73pzjG/AQyBSH
	 /b/nTiR8VdGfNAoyJpyO1nQhs3VudJ6ypeliZGSCYXOaOLhXDCKaWIbek4TEeI+Ysc7li
	 fvI5FXHzmFJlS1lR6rCRFmsMGw+UTVkl4PcsQQLBXQ7041/c3vYe20+SVWmgfVQ89cGGu
	 ONRcJ6N05afAF1MgVXJrtJQfDNISC4V3In4dhtz5XUYnoqBfyX68fvnkZz56EgrF+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izyLrOSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DD2606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izyLrOSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9935D1F01562;
	Fri, 11 Dec 2026 15:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001492;
	bh=TcYrC2Wi2dnSiK73YTK+WqoQpAgaZ0KBqSnhMm0svyg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=izyLrOSmXb73GDTIhN8bn2pljWTkVYqIPCEDUD23yLXRkIT2O39nQe42/zGNgXYHf
	 1KaXswq6YIFZRALMgVWG8N6VAuhABejtIQpT3xL4bCHqNMw7sFh60wtPhR1QcSkWyN
	 4alRYvEIlY9JrHbN3OiYxZjlNUi8wM65Z3qjBvDWz493ALtAqonL1cn+x12dRHgOfC
	 ad1uexBOeg91gPstn/LBWyBUrwFRDjHjTErcYKs4mM4ZEFJwG3dmfGYrY7G1unCChJ
	 A28wBlJ7lQ3p+cfsn0MDukzW0sdKXeA8DyUeOTI3hfsMrpv11bjI6x+GTPF4pErHy9
	 mdCKeQvMpHXOw==
Message-ID: <sashiko-outbox-263773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 4/4] x86/bugs: Limit BPF broadcast IBPB
 flush to housekeeping CPUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viktor Malik" <vmalik@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <474fdf75ca65ef2f28a6b44814744c945a563867.1796999810.git.vmalik@redhat.com>
References: <cover.1796999810.git.vmalik@redhat.com>
 <474fdf75ca65ef2f28a6b44814744c945a563867.1796999810.git.vmalik@redhat.com>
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
Date: Fri, 11 Dec 2026 15:04:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] x86/bugs: bpf_arch_ibpb() skips nohz_full CPUs, leaving stale
  BTB predictions
- [Medium] x86/bugs: preemption window in __bpf_prog_run() bypasses
  nohz_full IBPB
--

commit 87c1917096d8cad5d0ee6878e41d2bf726e12bad
Author: Viktor Malik <vmalik@redhat.com>

x86/bugs: Limit BPF broadcast IBPB flush to housekeeping CPUs

This commit restricts the broadcast IBPB flush in bpf_arch_ibpb() to
housekeeping CPUs using on_each_cpu_cond() and housekeeping_cpu(), relying
on the local IBPB flush before unprivileged cBPF execution on nohz_full
CPUs.

> diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
> index 5355078da285b..6008bdadffd3f 100644
> --- a/arch/x86/kernel/cpu/bugs.c
> +++ b/arch/x86/kernel/cpu/bugs.c

[ ... ]

> @@ -2256,9 +2257,14 @@ static void __bpf_arch_ibpb(void *unused)
>  	write_ibpb();
>  }
> =20
> +static bool bpf_ibpb_needed(int cpu, void *unused)
> +{
> +	return housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE);
> +}
> +
>  void bpf_arch_ibpb(void)
>  {
> -	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
> +	on_each_cpu_cond(bpf_ibpb_needed, __bpf_arch_ibpb, NULL, 1);
>  }
> =20
>  void bpf_arch_ibpb_local(void)

[Severity: High]
Does skipping nohz_full CPUs here leave stale BTB entries pointing into
reused BPF JIT pack memory?

bpf_prog_pack_alloc() shares a single pack_list across all BPF JIT
allocations and clears dirty_map globally after calling bpf_arch_ibpb().
On nohz_full CPUs, the replacement bpf_flush_pred_local() only flushes
when prog->unpriv_cbpf is set (unprivileged classic BPF).

If a previous BPF program ran at JIT chunk X on a nohz_full CPU via
bpf_dispatcher_nop_func() (such as in sk_filter_trim_cap()) and was
freed, an unprivileged user on a housekeeping CPU can load a crafted cBPF
program that reuses chunk X without flushing the nohz_full CPU.

A subsequent privileged eBPF or cBPF run on that nohz_full CPU skips
bpf_flush_pred_local(), allowing the shared indirect call to speculatively
jump to the newly JITed gadget at X even though the unprivileged cBPF
program never ran on that CPU.

Privileged cBPF programs (unpriv_cbpf =3D=3D 0) reusing dirty JIT chunks on
nohz_full CPUs also receive neither the allocation-time flush nor the
execution-time flush.

[Severity: Medium]
Can preemption between bpf_flush_pred_local() and dfunc() in
__bpf_prog_run() still expose stale BTB entries on nohz_full CPUs?

Even when only unprivileged cBPF programs run on a nohz_full CPU,
__bpf_prog_run() only enforces cant_migrate().  seccomp_run_filters()
uses bpf_prog_run_pin_on_cpu(), which leaves preemption enabled without
holding rcu_read_lock():

CPU0 (nohz_full)                      CPU1 (housekeeping)
T1: seccomp_run_filters()
  bpf_flush_pred_local() -> IBPB
  <preempted by T2 (same mm)>
T2: seccomp_run_filters()
  dfunc(..., P_other at Z)
  T2 exits, frees P_other (chunk Z)
                                      unpriv user loads P_evil
                                        bpf_prog_pack_alloc() reuses Z
                                        bpf_arch_ibpb() skips CPU0
  <switch back to T1, no IBPB>
T1: dfunc(..., prog->bpf_func)
  <-- stale BTB predicts Z in P_evil

Because classic BPF programs do not register kallsyms,
bpf_prog_free_deferred() returns chunk Z without an RCU grace period.
When T1 resumes on CPU0, cond_mitigation() skips IBPB for same-mm thread
switches, leaving dfunc() able to speculatively jump to P_evil at Z.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796999810.gi=
t.vmalik@redhat.com?part=3D4
