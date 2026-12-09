Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856673;
	b=5SMcXeO05aeUUglMYa/v+psRxb1tC2liwVKotm+tpomhZMzdq8vS5F4Sv/ifsensNkoU
	 LL19xPc+R70TwOF/8C/jfqkuxQy6unQj+gtjbdEqiAS+rJIgVo7sdpp6loSrCPltqkN4X
	 XB2CPAjgVPx6lAsby3I/C2j2wrgs1GjJkIxRn8htqVQ4HsDGB5rx5gwD1qVbKxLjjpE01
	 ISvR2TA1CO738ip2XdM3lT/h3Nd4e0yTdd5STABMlbxZTSNYgCZ2O5ZUn/M5vjf+y8Bit
	 1OuBqo+WLMPnCVpDWFxR+T5tJgF/O1woIYkwDitfuaaOpy77wU0JSaLJ/DSqp7bhsGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ilJd3Wj5DpfcR3Mjz2FZprHTg6zDmsOYE/Aje14KNgg=;
	b=YMgph/b3Et61jn4klmopa/1+U1gj/AFZStA08Eep0nLYtOYyWY1NKKwJ4z5oYllZCc6F
	 cC15fkVICcGSfXK4DbKMq5DG3kNGlzLhgkFaeK9vmGKkBlVJa5hcmz7nDPzsZpgbMR+IN
	 aEQplSKSSIK82ZHgt7eVREb8AITBVgJ4JRwRtR+xagQp5YTMwoS6AI6gKBlI/OdEKBSYp
	 bQ1UT/JnJDIV1Uep7bb2K0y5x/XZjVNhAlWLtjGpCaGuvO0dXBfmMjTVk3BiNxd82TtvA
	 D6owALZhct6SmFbVbAgya7VcTFWhT5cTlJ9OBm04u8U+3uqZcFMkb2ZRcP5Nx8LW8Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5DT7QPv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E68606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5DT7QPv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBADD1F00A04;
	Wed,  9 Dec 2026 22:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856673;
	bh=ilJd3Wj5DpfcR3Mjz2FZprHTg6zDmsOYE/Aje14KNgg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K5DT7QPv3xekPsqllLcf+/tJHFlDUOZnKEL9VccMRXhNKCEzSo5oiNszCfH/MCXdl
	 PrbvM8JocgCr7jRsmxjFaWYg730+YLqPfJQ5N//E+XxTznck4KKP6ex7Qeetz/fkr0
	 dhzJITqRGaIsBj5cfFABg16l+kTAsee7A2+HRBbEUBNZQmWkuwNIxMRZzIiPxgCNY3
	 TGOBh7vXgt5huEXjCNdV4YmmJ9PpoPKnxjltkHYiox9Qb0ZPdNYurk1tW2Bc/Go435
	 c/MEZsteIvBgAcctsTaQTFPkzokPAKKuPHdLAwVcUyUuFihxO55zcbAamxMqWMoqkP
	 4QwdPn03i5b+A==
Message-ID: <sashiko-outbox-259823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] bpf, btf: allow pointer-sized ctx loads for
 bpf_iter on 32-bit kernels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei-chung Hsu" <weihsu@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261209223740.3960875-1-weihsu@google.com>
References: <20261209223740.3960875-1-weihsu@google.com>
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
Date: Wed, 09 Dec 2026 22:51:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: btf_ctx_access() matches struct_ops member 28 without
  prog->type check
- [Low] bpf: missing Fixes trailer for commit 659b9ba7cb2d
--

commit 62e03d1b4509abc2126ee5aa6219b6dd0eb71ca2
Author: Wei-chung Hsu <weihsu@google.com>

> bpf, btf: allow pointer-sized ctx loads for bpf_iter on 32-bit kernels
>
> BPF iterator context structs (struct bpf_iter__*) wrap pointer fields with
> __bpf_md_ptr(), an 8-byte-aligned union placing the native pointer at
> offset 0. When a 64-bit CO-RE BPF iterator program is relocated against a
> 32-bit kernel's vmlinux BTF (ptr_sz =3D=3D 4), libbpf rewrites context po=
inter
> loads from 8 bytes (BPF_DW) to 4 bytes (BPF_W).
>
> btf_ctx_access() currently rejects any pointer-argument load whose size is
> not sizeof(u64), failing with "func 'bpf_iter_dmabuf' size 4 must be 8" on
> 32-bit kernels even though btf_struct_walk() already validates against
> btf->ptr_sz and BPF_LDX_MEM(BPF_W) zero-extends cleanly into the 64-bit
> BPF register.
>
> Permit sizeof(void *) non-sign-extending loads for BPF_TRACE_ITER pointer
> arguments in btf_ctx_access(), leaving 64-bit kernels and all non-iterator
> program types unchanged.
>
> Verified on 32-bit ARM (armv7l) running both iter/dmabuf and iter/bpf_map
> BPF iterator programs.
>
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

[Severity: Low]
This fixes the 32-bit bpf_iter regression introduced when btf_ctx_access()
started requiring 8-byte pointer loads.  Should this include:

  Fixes: 659b9ba7cb2d ("bpf: Check size for BTF-based ctx access of pointer=
 members")

> diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> index 3597ba1b55943..fbffb872a7e51 100644
> --- a/kernel/bpf/btf.c
> +++ b/kernel/bpf/btf.c
> @@ -7621,7 +7621,16 @@ bool btf_ctx_access(int off, int size, enum bpf_ac=
cess_type type,
>  		return false;
>  	}
> =20
> -	if (size !=3D sizeof(u64)) {
> +	/*
> +	 * On 32-bit kernels, BPF iter context structs wrap pointers with
> +	 * __bpf_md_ptr() (8-byte aligned union with the native pointer at
> +	 * offset 0). CO-RE relocates loads of those fields from 8 bytes to
> +	 * sizeof(void *), which zero-extends cleanly into the 64-bit BPF
> +	 * register as long as it is not a sign-extending load.
> +	 */
> +	if (size !=3D sizeof(u64) &&
> +	    !(prog->expected_attach_type =3D=3D BPF_TRACE_ITER &&
> +	      size =3D=3D sizeof(void *) && !info->is_ldsx)) {
>  		bpf_log(log, "func '%s' size %d must be 8\n",
>  			tname, size);
>  		return false;

[Severity: Medium]
Can this match BPF_PROG_TYPE_STRUCT_OPS callbacks at member index 28?

For BPF_PROG_TYPE_STRUCT_OPS, prog->expected_attach_type holds the 0-based
BTF member index, and BPF_TRACE_ITER is 28.  For example, cgroup_set_idle
in struct sched_ext_ops (with CONFIG_EXT_GROUP_SCHED) is at index 28 and
takes a struct cgroup * argument.

Since struct_ops passes arguments in 8-byte u64 slots rather than
__bpf_md_ptr() unions, allowing 4-byte pointer loads on 32-bit kernels
would read the upper zero half as a trusted pointer on a 32-bit big-endian
trampoline.  Checking prog->type =3D=3D BPF_PROG_TYPE_TRACING avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209223740.3960=
875-1-weihsu@google.com?part=3D1
