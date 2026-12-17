Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528694;
	b=C/X9N0GNsCW7qzt9nGCd7MDnagy4klSxlrURfgij8J7ZdIpF+UV9oVb2ytTZj+EQLVNS
	 CpibP8jxcs0tkhfJGF7v2dDOQfJBPzPhvEJyluoctydAlogQGBwJIhoyq/tTa1nrfX23Z
	 kY4m4wDGjLZltI6xWuuYCRh1leawxRjzpyZF5mBQX49FE5vw/Igz5JuHn2A+VFN48rDys
	 7etGTZZur16/QZxcd4se4XdGBeWe8Xc+95Y7T0x6y5/V1flEYwlIGAYhXbL5JGGtqnrI1
	 1vLzJmtojJjm1lxJ3AZVX9S8UmY4BaCrghz+/TS6NqeN9kZGbHyh1CgFS9DoMQY8jgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uYZ4XlrbysHv8bQ6sH0jyf4KV7eOgSSqljdybKYTy8k=;
	b=Dm/OJR8AJ2nDJ9IN0FArtHzPHlh6SSt7sro/CdOB7N72Z6vtykkmbq9Um/Tljl5d/Dfn
	 VrM4Sm33A1ZJxBBpAj2KB7tgvHJfopSVYBTUO4JRc4A7KSmYArjVZ+QJTmZtX+4fL5URq
	 +ioTABl3H+DVT6/e2eZ7ogfE0QgiTM2gftEVCpS3+DHdYGCNMoNTjdjmxMc1QBa/rFr3D
	 VX8gnSfcfWRV8y/by/63iYGhSZ0XLcmO2uYmIr6xnc4FrLHq1yR/593HQux29m3hA8dw4
	 JSTbeT8MPzwBObWm0BQQZ4yc05gHUV6mOFUTqWYWnY+3IEkmFT9HpbEG6YPfVM/DLKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOIfCvjA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CFC606A696
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOIfCvjA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9C21F00AC4;
	Thu, 17 Dec 2026 17:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528694;
	bh=uYZ4XlrbysHv8bQ6sH0jyf4KV7eOgSSqljdybKYTy8k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QOIfCvjAsQjeEs7g3R8TF8LpqV7ykHAdTsYTGxB7l7/IidF63Ppy2zD5PdQPpfYiP
	 ZI4vgtDs0MnFx7f4r+CKgpNJ29/7PxLBVpkw8fwtzdNoZ7xNWBG9TRpoHII7EDdnxe
	 gXCBi2mefT7xZbC0JyHjpj178yTNlox1yVA7xDTC9tX2cU5MamHGTebtcK0xmQSVNJ
	 Vkpn721hCXR06RjAdALCr2CQGt/wwTFc2+xDc6wns3xGuakVWkG3hRkxsUQvNfdR8Q
	 0BAgjkp1AfN3W9Cb1B0YlmaCdq6CANm6wZWxuVegA4YNuzh8oQBbtRj6or3s32w0pS
	 ttDj/OmzIZbyA==
Message-ID: <sashiko-outbox-275773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 24/36] bpf: Name the struct when kernel code
 faults in a typed arena
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <5954e9278885eb5875146e84c6bf294a8a975a04.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <5954e9278885eb5875146e84c6bf294a8a975a04.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:31:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: typed_struct_name() returns empty string for anonymous BTF
  structs
--

commit c7f756d84f3b1874850c4192530a920cc4b4d8bf
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Name the struct when kernel code faults in a typed arena

This commit updates arena fault reporting to pass the typed arena region
to __bpf_prog_report_arena_violation() and include the struct name and
offset in both BPF stderr reports and kernel fault logs.

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> index 2c89add2745d0..5e1c08fb4a86b 100644
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c
> @@ -1855,22 +1855,35 @@ static int __init kfunc_init(void)
>  }
>  late_initcall(kfunc_init);
> =20
> -static void __bpf_prog_report_arena_violation(struct bpf_prog *prog, boo=
l write,
> -					      unsigned long addr, unsigned long fault_ip,
> -					      bool unwound)
> +/* The name of the struct of the typed arena @r, or "" for the raw arena=
. */
> +static const char *typed_struct_name(const struct typed_region *r)
> +{
> +	if (!r)
> +		return "";
> +	return btf_name_by_offset(r->ta.btf, btf_type_by_id(r->ta.btf, r->ta.bt=
f_id)->name_off);
> +}
> +
> +/*
> + * @addr is the offset of the access in @r, or in the raw arena when @r =
is
> + * NULL. The program knows an address in the raw arena as a user address.
> + */
> +static void __bpf_prog_report_arena_violation(struct bpf_prog *prog, str=
uct typed_region *r,
> +					      bool write, unsigned long addr,
> +					      unsigned long fault_ip, bool unwound)
>  {
>  	struct bpf_stream_stage ss;
> -	u64 user_vm_start;
> +	const char *name =3D typed_struct_name(r);
> =20
>  	/* Use main prog for stream access */
>  	prog =3D bpf_prog_find_main(prog);
> =20
> -	user_vm_start =3D bpf_arena_get_user_vm_start(prog->aux->arena);
> -	addr +=3D clear_lo32(user_vm_start);
> +	if (!r)
> +		addr +=3D clear_lo32(bpf_arena_get_user_vm_start(prog->aux->arena));
> =20
>  	bpf_stream_stage(ss, prog, BPF_STDERR, ({
> -		bpf_stream_printk(ss, "ERROR: Arena %s access at unmapped address 0x%l=
x%s\n",
> -				  write ? "WRITE" : "READ", addr,
> +		bpf_stream_printk(ss, "ERROR: Arena %s access%s%s at unmapped %s 0x%lx=
%s\n",
> +				  write ? "WRITE" : "READ", r ? " to struct " : "", name,
> +				  r ? "offset" : "address", addr,
>  				  unwound ? ". The program is unwound" : "");

[Severity: Low]
What happens if the typed arena uses an anonymous BTF struct (for example,
via a typedef to an unnamed struct)?

btf_struct_check_meta() and bpf_typed_arena_get() accept structs with
name_off =3D=3D 0, where btf_name_by_offset() returns "".  Both callers pri=
nt
the "struct " prefix whenever the typed region is non-NULL, leaving a
blank name ("access to struct  at unmapped offset").

Returning "(anon)" from typed_struct_name() when name_off is 0 would keep
the fault messages well-formed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D24
