Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155567;
	b=lGvLF1dCi73gP5H28r646waCWr0T6+Iq3GjeN3oyfk1cyDYve35wv8R3fSL4/3taO31D
	 J0RVtArT60zJ4XVDClxvbTeguuErowbAi03Y1P0aPD241EETZb3BVgLVHFM1lU2uwPmDJ
	 qOrwu+e5oRn9yOL65YTh5kQgu3zXjqFbXeeCU9nltqIRYsRXx3StLgy58lP8WTITUdwfy
	 YrglWOLCyIOaClyPlQCWRPY3sobMgj/yD2Fo3l2yxd+lBxe33nZFX7kYwLhMcNzcpOYqk
	 d+47pbADV18PdMiBDRK6WTHS4+JTbPvkkgtnCbbBiwkBhL4mZECZXCL1I0Si0wKNpdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m+5LfALga65Ryh9x6iIr0fEgFpiR6obCkXU3mlFlX3k=;
	b=aV5I7N8Mh8niYKrwrhRTgsHMAqmATf5zH8xirLduW90TTuN9xVqxt559TL9LKldl2DMM
	 hZL8CEUkB2nYzAMk+BxwKQko/l3vrII/HWX+fn0g0377smrQmC4OuBy2CpYhhiG8dryDF
	 Jz4WUBXpKO4C1tzsfvhro72EwFPoHtNbOaRLKyM7AiMUv587wPSgTTCu9iI/jg9+a3abD
	 I71iK6zO52H2DCZmB3SA1hnoqiRW4wyDv521q9zISfsIS147iL5jFrJzNpuADOpmA6nhQ
	 Lz8xUuOU1+nsIqD9O++mzpcbc81gAT9ygUI5Ir8TjEdn70tluK2z7tP7DeX2xsO1zOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjIoLX3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122A3606A31A
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 23:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjIoLX3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE84B1F000D9;
	Thu, 24 Dec 2026 23:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155566;
	bh=m+5LfALga65Ryh9x6iIr0fEgFpiR6obCkXU3mlFlX3k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RjIoLX3W04ZOSg4+Lyc8vmj038k99zIOtk/OFleQptFQkjMcwavkux4//eu5wyICv
	 ZuyAMf//xDyMZsXXMPu7Ce0INqCpcDD61aO9qYRTWwh/sBtmKBdiyZSZiCo5cpdr7d
	 9Uz+PpG1LHgGJacgKaUQgK6+sj02v4LzWCuI7jjJKft4zmZQt85ezEFzYwFwxb/Aip
	 evXMAaRVcWXmTi/WkrRMNhN9jxzxYIAAjwQa5oNLsz8Zd/AjFB5+gS5T9uxzjCDk8V
	 Nh/SAjIzo1+nPbsgepBshN1bkDfS8s5qfdzQuubRFgk8qTq5iuyZ9m59ltlSvNvbgE
	 ZBXFDrVAf7jjQ==
Message-ID: <sashiko-outbox-287753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 1/2] bpf: Reject nullable helper buffers for
 non-zero sizes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xu Yunxiang" <xyx2021@mail.ustc.edu.cn>, bpf@vger.kernel.org
In-Reply-To: <20261224232846.904025-2-xyx2021@mail.ustc.edu.cn>
References: <20261224232846.904025-1-xyx2021@mail.ustc.edu.cn>
 <20261224232846.904025-2-xyx2021@mail.ustc.edu.cn>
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
Date: Thu, 24 Dec 2026 23:39:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: non-standard multi-line comment style in check_func_arg()
--

commit b51ee4fdbb38e80868931f9546e200780de57ce4
Author: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>

bpf: Reject nullable helper buffers for non-zero sizes

This commit rejects PTR_MAYBE_NULL buffer registers passed to classic BPF
helpers with a potentially non-zero paired size in check_func_arg(),
exempting bpf_read_branch_records().

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 03817f2f7ab4c..6d369eb740089 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -10586,14 +10587,26 @@ static int check_func_arg(struct bpf_verifier_e=
nv *env, u32 arg, u32 slot, u32 p
>  		if (meta->btf && bpf_register_is_null(buff_reg))
>  			break;
> =20
> -		access_type =3D func_arg_access_type(fn->arg_type[arg - 1]);
> +		buff_arg_type =3D fn->arg_type[arg - 1];
> +		access_type =3D func_arg_access_type(buff_arg_type);
> =20
>  		zero_size_allowed =3D meta->btf || base_type(arg_type) =3D=3D ARG_MEM_=
SIZE_OR_ZERO;
> =20
>  		err =3D check_mem_size_reg(env, buff_reg, reg, buff_argno, argno,
>  					 access_type, zero_size_allowed, meta, &failure);
> -		if (!err)
> +		if (!err) {
> +			/* Classic helpers other than bpf_read_branch_records()
> +			 * accept a NULL buffer only for size zero.
> +			 */

[Severity: Low]
BPF code uses the modern kernel multi-line comment style, with the opening
/* on its own line and the comment text starting on the next line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224232846.9040=
25-1-xyx2021@mail.ustc.edu.cn?part=3D1
