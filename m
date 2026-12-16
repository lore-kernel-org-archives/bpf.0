Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429491;
	b=1MxXkcAW1rbaDj6sirbke7gXcrS2SEt97TPUuroYRojbTAcgXjuidSoSCubzftDEQ9ij
	 p7Q4v5f/QD1e7WTCppoYTFhAHKI5DWfEYZrnpPwfRGpefC7IcHQwdAEL4BwTzQF/ITzia
	 bLC5Q3ZrmxBQoAfaLg3YSpL35uWka28Sq5v86/ZivTJoMHdgqvT33HS7oihafnV6VjJJJ
	 oRQThZwSQNE8tkW1bCj9eDua0wCgHaqS0jbpDPwzWXUq9ZwTPKTDQ/GazFm+grjOPk3xN
	 pqmQAFeNRcvTZT+WFWAgvANL0LtnCMzJmp6bGQ1JQ/kO179ayx0yStqJfn+Gy2x2c9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429491;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Ll/+RdAj719xvXS+HXGzbyQOilS7Zbknwg+TdT7nYg0=;
	b=b3yu8UU3tD8Fyrh1f4Gat67FwTF23jOUaKAMlc+LnLbXHi7GNEZxipxDdzPTLutQYOLk
	 7t7M1oHHijMFiwSMRQHz4YH2pf25yv/qi63BAtf28rp1TNe4fNNfXUfLKnGyyT3Z8n82R
	 smmDIRaNBuebo9bLGdSR/hVQQWLVY5IFjaXVkIsjBCKYglJLy4/CJCFtObZbhTd5Uzf//
	 2Z4fu9C9uVDUN8qaSGhQ+iyzO60w3SUY5+Y1Rz6AWwCX8V656KRiXRRCI+cKClzbdmHDa
	 E3akeZbwiIjjjcZLa3ReM3DqvTwdqsOa2mp6CC/FLZs67Q3mcMzutwnYM30Vg/OpMvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wb/hnLsZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9353606A32D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 13:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb/hnLsZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6F11F00936;
	Wed, 16 Dec 2026 13:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429491;
	bh=Ll/+RdAj719xvXS+HXGzbyQOilS7Zbknwg+TdT7nYg0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Wb/hnLsZFIIgqGZJ4NzCGnW2nC64Sq5l3wqcgo2hVAa6uZK/MTeOszjsh1iSc0vxR
	 2zpCdmH302kP/41hm6QUytz1yhFCFtz1ueaIRGHSEP1aVyqN706oYovIx3LFtG//+y
	 E2SL9S5uUzitdKwQUZ/R6Xhc+jLKc23YE5dOA0XOqbAgXrAPNYXoBsNAghCcmK3XiA
	 tQI7j1CVVic4vZ+Ci+6ZuUggXzHzgkojLwDcRDYWIZr+ErT/RyrWLPfIoEM9S052rS
	 26lVB+p0oQmRbIjW0lUaMH2CmE3z3gAyqbsKkfzn9XoqBR39ppUnzRPIuXp+z4N9VT
	 Ner8qy3G6zxHw==
Content-Type: multipart/mixed; boundary="===============1507501255093879212=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <76a5833868071f11267c6237bc96746a9fc4acbbb02509a5a904caa0c7e4a69b@mail.kernel.org>
In-Reply-To: <20261216131642.27619-2-a.s.protopopov@gmail.com>
References: <20261216131642.27619-2-a.s.protopopov@gmail.com>
Subject: Re: [PATCH bpf-next v5 1/5] bpf: Use the prototype of a module function for a vmlinux ID
From: bot+bpf-ci@kernel.org
To: a.s.protopopov@gmail.com,bpf@vger.kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,vmalik@redhat.com
Cc: a.s.protopopov@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 16 Dec 2026 13:58:08 +0000 (UTC)

--===============1507501255093879212==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Use the prototype of a module function for a vmlinux ID

TL;DR:
- Design question: the unconditional remap of vmlinux FUNC IDs to module IDs
  may not match the direction agreed in the v3 thread (refusing mismatches)
- Comment and commit message wrongly imply the vmlinux ID fallback is always
  correct; a module function lacking BTF keeps the vmlinux prototype

> diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> --- a/kernel/bpf/btf.c
> +++ b/kernel/bpf/btf.c

[ ... ]

> +/*
> + * The address of an attach target is looked up by name in the module. Take
> + * the FUNC of the module when it has one of that name. Otherwise the dedup
> + * merged it into the FUNC of vmlinux.
> + */
> +u32 btf_remap_func_id(const struct btf *btf, u32 id)
> +{
> +	const struct btf_type *t;
> +	s32 own_id;
> +
> +	if (id >= btf->start_id)
> +		return id;
> +
> +	t = btf_type_by_id(btf, id);
> +	if (!btf_type_is_func(t))
> +		return id;
> +
> +	own_id = btf_find_by_name_kind_own(btf, btf_name_by_offset(btf, t->name_off),
> +					   BTF_KIND_FUNC);
> +	return own_id > 0 ? own_id : id;

Is the dedup the only reason the module BTF can lack a FUNC of that name?

scripts/Makefile.btf passes pahole --btf_features=...,consistent_func (and
--skip_encoding_btf_inconsistent_proto for pahole 1.25).  With those, pahole
leaves a function out of the module BTF entirely when, for example, the
module has same-named static functions with different prototypes in
different CUs, or the parameters use unexpected registers.  Such a function
is still in the module's kallsyms.

If vmlinux has a FUNC of the same name, libbpf passes the vmlinux ID for
"mod:func".  Then btf_find_by_name_kind_own() returns -ENOENT and the
vmlinux ID is kept:

    own_id = btf_find_by_name_kind_own(btf, ..., BTF_KIND_FUNC);
    return own_id > 0 ? own_id : id;

bpf_check_attach_target() still takes the address from
find_kallsyms_symbol_value(mod, tname) and the prototype from the vmlinux
FUNC, so the program attaches to the module function with the vmlinux
prototype.  That is the situation the commit message describes.  The
behavior is not new, but the comment and the commit message ("Otherwise the
dedup of BTF merged the module function into the vmlinux FUNC of the same
prototype and the vmlinux ID is right") say the fallback is always correct.

Could they say that it is right only when the dedup merged the function,
and that a module function without BTF keeps the vmlinux prototype?

[ ... ]

> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c

[ ... ]

> @@ -3069,6 +3069,7 @@ static struct bpf_prog *bpf_prog_alloc_attr(union bpf_attr *attr, bpfptr_t uattr
>  					goto put_token;
>  				}
>  			}
> +			attach_btf_id = btf_remap_func_id(attach_btf, attach_btf_id);

In the v3 discussion Andrii Nakryiko said he is in the refuse camp: the
kernel should not guess the user's intent when a module BTF FD is paired
with a vmlinux FUNC ID.  He also pointed out that if the module has two
FUNCs of the same name, the kernel now makes an arbitrary choice, which adds
a new UAPI decision surface.

Jiri Olsa suggested accepting the pair only when the module has no FUNC of
its own or its prototype matches the vmlinux one, and refusing otherwise.
Andrii called that a decent solution, and later asked whether to fix
pahole/libbpf first or fix the kernel first with Jiri's behavior.

This version still remaps unconditionally and never refuses.  Is the
remap here the agreed direction, given that the last message in the thread
does not record an agreement?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49808010121
--===============1507501255093879212==--
