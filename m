Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891937;
	b=QybkQz6vqW0juzY2WauZYSAF6LeH5ZbkmM9/Q5o3GCO2asn90x2qvZVWS6RdfgZcX1XJ
	 clIRBjLKTIjxrrrP/go4MwaJp8puAtyxrgr0o75TeV0PhJSNZyMe2MHXUpNovGh2XGpm6
	 +rtW4m4ZDT8PsS7JhsIhlmJrqF9wwEAIaJBxD5byvzceWBMVSuWZNj6wniNoVipPlqivH
	 6/i+DOGf13nwfzW8pjF/K0vFG+Bhus8W4U0S8T91Q04o7++g189LzaqrD6X5UiqAgeZIw
	 D80ZV0TPtjPE7XgSnHv9NGmJIrdjtaafHcPnoMeKS+y2o+AzQMza0LUKDr0i/yfbR/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891937;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iG9Y+tON9N1H2xfoz3mIk+VSxGxkKhhiH7LhZthldFA=;
	b=HqFpIdbXXonOS89KrdZqc/0k9f3FkwQUkFAVOdtzFekJBJ+FeQlETeJbYZGmSKI7Z26K
	 tdT6ExMXf1eYcqGFHrySEmgkCMXFHfLXhgGlC6nMNQ0v5EiLqoosQpHcHHsnNJxFncown
	 Zy1nIG7sMC8qh4PXi636e8pvr9CwnmMADXHXMyp6LvzqicauCSDDwliKy7mMIbSjw5vwK
	 LCu58zmjxcD9Kwu6TADHYoh/VJbpFzbYZTX+JuF+FuserfwZvhCAs5oYF+nZzDEp4gIwh
	 JM4qnZ5TvBjzxV1I5MEG6zONbT/L5zDRzIBTjwHqTL8/xi31a+pBQqLcedc+P1aSmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkG0MwTN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25163606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 22:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkG0MwTN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F151F000D9;
	Mon, 21 Dec 2026 22:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891936;
	bh=iG9Y+tON9N1H2xfoz3mIk+VSxGxkKhhiH7LhZthldFA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gkG0MwTNmCwzkE/UDWCzHWNzcCwlvSoyt00MCahle4AT7Ke0Sd900tSx+82k0T+WC
	 6A25bxWwf3IS0i4CzZGc2Xcdx83hXcBKB54Dcel0Lo4LCQZXguARD5EY1ndvmQXCeV
	 JX4Am8QYon1zgdL7wA4OE4U4g3DNE5FCyzaiohdERkKc8tOw9Fua0EH8xxWfwN9HE1
	 McTcE7oHG6SXwAmBxyY2ld8h4GOtZ1UTz3//oznkVv0DsmDqYBhHH0SGz92ircXWFN
	 x0npTDBDGUiZVJgaCK+FGF3d8NZxFudkalkQOmwCsykGzD1vJHeiUfrFM0Pcsos8J2
	 GwYhfXOILN0NA==
Message-ID: <sashiko-outbox-283398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 1/2] bpf: Add kfunc to read user
 floating-point registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
In-Reply-To: <20261221220819.3618546-2-deparker@redhat.com>
References: <20261221220819.3618546-1-deparker@redhat.com>
 <20261221220819.3618546-2-deparker@redhat.com>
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
Date: Mon, 21 Dec 2026 22:25:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: bpf_get_user_fpregs() passes unaligned buffer to
  regset_get()
--

commit a415a91ace78c51cbf3f67b15c399e1ec1f31b82
Author: Derek Parker <deparker@redhat.com>

bpf: Add kfunc to read user floating-point registers

This commit adds the sleepable bpf_get_user_fpregs() kfunc so uprobe
programs can copy the current task's NT_PRFPREG register set via
find_regset() and regset_get().

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 97d8f35fdfa94..bf0c97eb592df 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c

[ ... ]

> @@ -3569,6 +3570,34 @@ __bpf_kfunc __u64 *bpf_session_cookie(void *ctx)

[ ... ]

> +__bpf_kfunc int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz)
> +{
> +	const struct user_regset *regset;
> +
> +	/* bpf_wq and bpf_task_work callbacks don't run in a uprobe */
> +	if (bpf_in_async_cb())
> +		return -EPERM;
> +
> +	regset =3D find_regset(task_user_regset_view(current), NT_PRFPREG);
> +	if (!regset)
> +		return -EOPNOTSUPP;
> +
> +	return regset_get(current, regset, dst__sz, dst__uninit);
> +}

[Severity: Medium]
Can dst__uninit violate membuf_store()'s alignment requirement when passed
directly to regset_get()?

The BPF verifier does not enforce alignment on dst__uninit, so a uprobe
can pass a 1-byte-aligned buffer of 260 bytes or more.  membuf_store()
requires s->p to be aligned for the scalar it stores and does a direct
typed write, which riscv_fpr_get() uses for the 4-byte fcsr on RISC-V:

arch/riscv/kernel/ptrace.c:riscv_fpr_get() {
	...
	membuf_write(&to, fstate, offsetof(struct __riscv_d_ext_state, fcsr));
	membuf_store(&to, fstate->fcsr);
	...
}

With a misaligned dst__uninit on RISC-V, that store triggers a UBSAN
misaligned-access warning under CONFIG_UBSAN=3Dy, and causes a kernel oops
via do_trap_misaligned() -> do_trap_error() when kernel.unaligned-trap
is 0 on hardware that traps misaligned stores to S-mode.

Using put_unaligned() in membuf_store() would make regset_get() safe for
arbitrarily aligned buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221220819.3618=
546-1-deparker@redhat.com?part=3D1
