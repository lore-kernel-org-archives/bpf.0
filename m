Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587293;
	b=3i9yVbzs5S9oLN7Yqd2qTz7llG3kKpDm32AG+GHsJ8Zlcl8v2UF77gJ0tWdivH+IEbae
	 z9bm0zO0g90s7cSfIsn0M6bNc9vSqbVC+8WApn/Mylsm8Kp+EaPBC/YbeMCO4POSdyRqt
	 EGMJHR2JD5ToqDI6GNsCzmjauRmEmZtZ50IkKir7u0mJP7YlhSi3cAxePL4HVmgLf3U8K
	 5XphiNAhTero/cx4M+dX6+Z4JlvG2SC5N9WkRlFAPXYqAG5Vn9i074skF8lgCzsJnT3mM
	 +scVbF4H9orRsjAutBJrFlFjMyOUHmN0caMLSNRCRKpbRIS6okU/S+ArJKdQCnCLaGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+PZDOmlZQFR09vnm9KV+PQ42S9I+KDYrbVJ7nRKdsCE=;
	b=0v7bKF9X16G8zzz05bEX5QovT1+jL0pu06p8bfxVKkDP1mVdmXn54MAZQfOmieenOn/b
	 YxObD+WU9ws3i/fhWHSfLv242LrPB5MQr7PMpo6kO8lhObOdGbhd1KzHpUNbn+k4u9AFz
	 JDNzsQ9R3Ztadt+niVoSr3TmwWDFq+vWEBLr7UwbOmjJatwLU+d4wFtUJUAMtDCvLQN12
	 71oaLtgenDqxC1VhC8zpo/J6TemufNg5JW4J5XHdavRS8eu6DDb/pX9kauJkidvWLf2G+
	 peNrB+me5xRKs6Rirw7iE7OFf/7+MFUiatlzeYar/IUm89cFLmKwR2yDamhhCKGBeRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q8FG/8T6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E539606A688
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 09:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8FG/8T6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9E791F000DA;
	Fri, 18 Dec 2026 09:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587292;
	bh=+PZDOmlZQFR09vnm9KV+PQ42S9I+KDYrbVJ7nRKdsCE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Q8FG/8T6QUS6zD+IzTixWQG+ZhM63jiu3hBzynalmLfNUKL0yBPZc053iVD6+a+Hm
	 NjTeEgro+0btyTYztP3RFURRX2EdDruqY4CPT/ugxYNYOFdBN7tJ0o8UwESmZXIRm/
	 KOm8GLN/sguj3/5AYsGcgLcaBFQf2PbhzzMf2AeOpzy7l7/YQEpVLzJK6nZLTIQNi2
	 2FHQVwDB2LUSkmQ6vNTasy7U3vOQEMGipJXUsZ2OMRLPYcIQrMANWhnT2Qq67Yx+6W
	 ZC7rD/Jjma70aXY6U1eiZ2JwaHH8Hya4l7Mo+U3rLzNXXulwPgGUWc3aTfdJt74pqs
	 WZafaQj3UvXzA==
Message-ID: <sashiko-outbox-277228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 2/3] bpf, x86: Skip IBPB flush on CPUs
 without unprivileged cBPF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Viktor Malik" <vmalik@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <fe59c9dcffc75536b95f4c94a2cd1c4217ce2671.1797585110.git.vmalik@redhat.com>
References: <cover.1797585110.git.vmalik@redhat.com>
 <fe59c9dcffc75536b95f4c94a2cd1c4217ce2671.1797585110.git.vmalik@redhat.com>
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
Date: Fri, 18 Dec 2026 09:48:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: pack churn and broadcast IBPB IPIs on transient
  unprivileged cBPF loads
--

commit 40d6c83cb01298278e9bcfd322db50e8d68b0335
Author: Viktor Malik <vmalik@redhat.com>

bpf, x86: Skip IBPB flush on CPUs without unprivileged cBPF

This commit adds a per-CPU bpf_pred_dirty flag set in the JIT epilogue of
unprivileged cBPF programs and uses on_each_cpu_cond() to restrict x86
IBPB flushes to CPUs that have the flag set.  It also marks all possible
CPUs dirty when a new unprivileged cBPF pack is allocated and pins xt_bpf
bpf_mt() execution with bpf_prog_run_pin_on_cpu().

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index 2a35b34d0adcb..c9069337bb466 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> @@ -1369,8 +1373,12 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_h=
ole_t bpf_fill_ill_insns, bool
>  		goto out;
> =20
>  	pos =3D 0;
> -	if (unpriv_cbpf)
> +	if (unpriv_cbpf) {
>  		pack->unpriv_cbpf =3D true;
> +		/* Any CPU could have run eBPF or a module at these addresses */
> +		for_each_possible_cpu(cpu)
> +			WRITE_ONCE(per_cpu(bpf_pred_dirty, cpu), true);
> +	}
> =20
>  found_free_area:
>  	if (unpriv_cbpf) {

[Severity: Medium]
Can marking every possible CPU dirty here cause pack churn and broadcast
IBPB IPIs on non-nohz_full systems with intermittent unprivileged cBPF
loads?

Now that commit "bpf: Put unprivileged cBPF in separate packs for
JIT-spraying mitigation" segregates unprivileged cBPF packs, when the last
active program exits (such as a short-lived seccomp-filtered process),
bpf_prog_pack_free() frees the empty pack under pack_mutex.

That runs __execmem_cache_free() with ROX permission transitions and
trapping-insn fills, and the next load allocates a new pack, marks every
CPU dirty here, and triggers a broadcast IBPB IPI via bpf_arch_ibpb().
Previously a resident privileged BPF program kept a shared pack pinned.

The follow-up commit "bpf: Keep one cBPF pack allocated for systems with
nohz_full CPUs" only pins first_cbpf_pack when
housekeeping_enabled(HK_TYPE_KERNEL_NOISE) is true, so non-nohz_full
systems still hit this churn and broadcast IBPB on every 0->1->0 cycle.

Also, the commit message claim that a new pack already runs
flush_tlb_all() via set_memory_rox() is inaccurate on x86-64
EXECMEM_ROX_CACHE hits, where bpf_jit_mem_is_rox() is true and
alloc_new_pack() skips set_memory_rox().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797585110.gi=
t.vmalik@redhat.com?part=3D2
