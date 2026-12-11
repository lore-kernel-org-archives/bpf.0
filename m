Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996462;
	b=G6b+SP/EZIZ1J3UZkzNMAaZ+fhqvASwr7AjqWt+LXg9mcXceSN/XE7gTkHwRrXzSwNIK
	 ZAc6x+nVCt2Ki3sH94dT8hN61LAI/WHOpsitTNM3ZyTHoGEVeFDslJznxAHH2cbUxQns6
	 od9pzCQ9LvvNtWxy8no9cKfIrpxhwIWbf/5dcEqZPVDSAWSCvEYHZ1tBcr/RX1IyDH5ca
	 PF91e2ogWccQG0wFvBbi7GOkv+lz6KdmRIdWNWSkCtUx6Zfce63+gr+aVl+TGuYHAsdKJ
	 GykM6TrkjXZ2vf4tMi/GT0SOhpK3apvhBoYLY8Aal//6NVq+hHLodJ5J2sggfW/QllQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AUvTvB/mvPdPUa9hp9TZaTNQl+c9pD9Vg0oe0QaUJKE=;
	b=s3mpvTxYTWlNx9+9oBPyiBReAhB2MBAvvFDwrShvMb8uCiacr0tqK2iI5ZpH/zsIgdPT
	 4pq25x27X6jrjwM3EacU4eQSd6wDceqBJ3obsatSFuJ2DewiUXp/egVI5ufwAWEC+9KO0
	 FpMhmMSLafIsuYE3Ewqxfy410fBTIpPLkQv0Q/A2m8E0QZ/q0v4WuM6my9/qa/Zlq9O9s
	 Ya4QWzW6EUB9/hV4WUEcuyfZt/qisXpB10xSOMzwnxCM9p1JhUVFcFtPvoYSD90vzEyAd
	 ighlzYM5rNmxgCjNQyQUdehLWi3i5MRv75nT3N5fVwLb+FJAfarfihTpNS7cqCIQpvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1RpSTQr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89C2606A334
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1RpSTQr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B611F0092B;
	Fri, 11 Dec 2026 13:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996461;
	bh=AUvTvB/mvPdPUa9hp9TZaTNQl+c9pD9Vg0oe0QaUJKE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=h1RpSTQrff2SjM/uPDi8PL00aYpSaf0PsHPXET8kNRGwBlCYVRLfcIjNsCaa3cAPd
	 GDvtX68eOjHPdDCn3loWp0bG1gWMy1b1xIXxa+6HzhZE/PKY/51D9UgnqQUp2sb2T0
	 eXPAZUgKBwne96b1i02I9LrzmDuhH86EM44Pbtb0dFa/LszQwf9c7uFXstMSbgexxO
	 4BBiPJ3CNQoNuq2/nSbbjhRxhHB0CDAdhvDMUOM/U94Q4s2J0n0IVVw+K1r9UcmANU
	 BcfGmrrdpJS1H2V+xgROgO3oZfEoDhitnzOr0Zi/8z98kSkaIH6nvavd/kLRzPyv32
	 fnCxBtl+POpXg==
Message-ID: <sashiko-outbox-263540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3] bpf, arm64: Reduce instruction sync IPIs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, bpf@vger.kernel.org
In-Reply-To: <20261211125914.3246905-1-xukuohai@huaweicloud.com>
References: <20261211125914.3246905-1-xukuohai@huaweicloud.com>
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
Date: Fri, 11 Dec 2026 13:41:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf, arm64: migration window between isb() and
  kick_all_cpus_sync()
--

commit 9aadcd8bc3dd83685af11b7912e0da3cb6643d7a
Author: Xu Kuohai <xukuohai@huawei.com>

bpf, arm64: Reduce instruction sync IPIs

This commit adds nosync arm64 text patching helpers and introduces
bpf_arch_text_synchronize() to batch instruction synchronization IPIs
across BPF subprograms, struct_ops trampoline pages, and image freeing.

> diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
> index 0b4c2d5601eab..09bc07f1e8f3a 100644
> --- a/arch/arm64/net/bpf_jit_comp.c
> +++ b/arch/arm64/net/bpf_jit_comp.c

[ ... ]

> @@ -3440,11 +3440,18 @@ bool bpf_jit_supports_arena_args(void)
> =20
>  void *bpf_arch_text_copy(void *dst, void *src, size_t len)
>  {
> -	if (!aarch64_insn_copy(dst, src, len))
> +	if (!aarch64_insn_copy_nosync(dst, src, len))
>  		return ERR_PTR(-EINVAL);
>  	return dst;
>  }
> =20
> +void bpf_arch_text_synchronize(void)
> +{
> +	/* The task may have migrated since the last text copy */
> +	isb();
> +	kick_all_cpus_sync();
> +}

[Severity: Medium]
Can task migration between isb() and kick_all_cpus_sync() leave the
destination CPU without a context synchronization event?

CPU0                              CPU1
bpf_arch_text_synchronize()
  isb()
  <preempt / migrate to CPU1>
                                  kick_all_cpus_sync()
                                    smp_call_function_many_cond()
                                      this_cpu =3D get_cpu()  (CPU1)
                                      clear CPU1 from IPI mask
                                      send IPI to remote CPUs only
                                  execute new text  <-- no isb() on CPU1

All callers invoke bpf_arch_text_synchronize() with preemption enabled.
Because kick_all_cpus_sync() calls smp_call_function_many_cond() without
SCF_RUN_LOCAL, the current CPU is cleared from the IPI mask.

Switching onto CPU1 does not guarantee an isb(): switch_mm() is skipped
when prev and next share an mm, and __switch_to() only emits dsb(ish).
Sending remote IPIs does not guarantee one either, as GICv2 uses
dmb(ishst) and writel_relaxed(), and IPIs are skipped if queues are busy.

CPU1 can then fetch stale prefetched instructions from a recycled
bpf_prog_pack slot, such as AARCH64_BREAK_FAULT or prior trampoline code
when bpf_struct_ops_test_run() calls dummy_ops_call_op() immediately after
arch_protect_bpf_trampoline().

Disabling preemption across isb() and kick_all_cpus_sync(), or using
on_each_cpu() to run the local isb() in the same get_cpu() section, would
ensure the CPU excluded from remote IPIs is the one that ran isb().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211125914.3246=
905-1-xukuohai@huaweicloud.com?part=3D1
