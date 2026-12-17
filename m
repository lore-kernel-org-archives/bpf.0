Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529964;
	b=H4Evh6G7ENzoYTgokA68aVxeAcv+ZrScbVLk3ANIFQfYf+QY0FX090vRHjZqQb/VA+Qo
	 14d9r6zfjBwHGxacEwfWBBFASOQIwPTQ1Y6D8fW6roQ15LD5c2CEOan9OOdQnNyefqOsF
	 1kNu2mLNxac3wzq13EOWbfks0ESU1Cbhp0pT5A0a775NksLjdkUET/9jJDwjh7QVs5xA2
	 oT3VIPxH4oZihy0s+2M4UNYJ0XfNlxkKUmutee9Xw2C6YsdI3ggNwkwaBfhFZd0120Uwo
	 KvExs1ZRgJltDUN7Th068Clq4UzbHkUFeV0HAgPA/lbRAgaoUwyYY+BAqxjpXhlfMfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TB6eEHs4UHC9IcVogHNYqoe+w3PfDAf52UeLlA9O5iA=;
	b=HJ9IYRCQyxc4Le7pbKeKQiG/LUuLpjEVSm4JIzJyeYIwp2S/w4fQBft8cb2y5GiG8wCq
	 jiYSH4BABtP1cg3NZa6NCGGtluTEDqfGc/wK+5tsZuKGqXVbPXznXMqk+1Dd79spoYlsc
	 B9ZHMuHxANB2lb6nCbPOOoXeNihNLtuehBi2J6L0CkoRvMpSfNJ5yFPE54MQKG8Z0pARJ
	 ClDLISNA97rzMe7mNeefeyrL6iwp4RSzl4SOHxaOnX9Bf+p74eE3S64joaQN9eEW/nqLp
	 Q1BNPGqvtLQdGz7vfccTPXK8OvvFMlyYLCbN54wgef1M9Q+zGBUF+MePQU7lcjGy45w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNIx3293;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE954606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNIx3293
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90CF11F000D9;
	Thu, 17 Dec 2026 17:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529964;
	bh=TB6eEHs4UHC9IcVogHNYqoe+w3PfDAf52UeLlA9O5iA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FNIx3293wX6d+JWz1UY+hmCyHnWUjG2Z9ZJ7WZBVtqWgGT4HXM6zD1/YPC5K7T/uO
	 rD7R9yxZ+3/CkCfHE9F/gCfmB+b5pC2LbGv+iiWmhnWLGNNPgxTVOHkvaUfwC1TCxR
	 ZOghPph2KRRPEOBBvTCV/UgUjUKEUlwSAM7z8Z+TwNsE/mqD+o0v5TY2eEqdloFOgN
	 SjC59PRQ5aiOrn9KEmtnULtuvzm5uVn+YUR5PbgLtZO/kxtIepbqYbrMCpZHU0YtbO
	 VQDk4osQdwUQlze1CZXJ+f+/nJtA7oGUJFMxfJOLMESpdbpfQJFGgJBehgV836xnV1
	 ol8LZcPw2TlYw==
Message-ID: <sashiko-outbox-275827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 26/36] bpf: Cancel the program on a fault in
 a typed arena object
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <834bd009a69d28ed69a49fbc0de8064242d08079.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <834bd009a69d28ed69a49fbc0de8064242d08079.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:52:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: bpf_prog_has_arena_insns() emits dead arena base setup
  for typed arenas
--

commit 415a14f4322112745f7adcab3c37eb0cb3d0ddf7
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Cancel the program on a fault in a typed arena object

This commit rewrites typed arena object accesses to use BPF_PROBE_MEM32
and BPF_PROBE_ATOMIC with typed_access marked so faults cancel the
program without adding the raw arena base, and updates helper/kfunc and
inlined bpf_kptr_xchg() handling to match.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index 937f800992f3e..f75c4d85d855b 100644
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -2054,6 +2075,15 @@ int bpf_convert_ctx_accesses(struct bpf_verifier_e=
nv *env)
>  		}
> =20
>  		ptr_type =3D env->insn_aux_data[i].ptr_type;
> +		/*
> +		 * A typed arena object is accessed like the raw arena, so that
> +		 * a fault cancels the program in the same way. Its pointer is
> +		 * a kernel address, see bpf_insn_typed_access().
> +		 */
> +		if (type_is_typed_arena_obj(ptr_type)) {
> +			env->insn_aux_data[i].typed_access =3D true;
> +			ptr_type =3D PTR_TO_ARENA;
> +		}
>  		switch ((int)ptr_type) {
>  		case PTR_TO_CTX:
>  			if (!ops->convert_ctx_access)

[Severity: Medium]
Does rewriting typed arena accesses to BPF_PROBE_MEM32 and
BPF_PROBE_ATOMIC cause bpf_prog_has_arena_insns() to emit dead arena
base setup for programs that only use typed arena objects?

bpf_prog_has_arena_insns() checks for BPF_PROBE_MEM32, BPF_PROBE_MEM32SX,
and BPF_PROBE_ATOMIC without checking bpf_insn_typed_access(), so
prog->aux->uses_arena_insns becomes true even though typed accesses
never read the raw arena base register.

On x86-64 and arm64, every invocation of such a main program or
non-direct-call subprogram will then save, load the 64-bit raw arena
base into, and restore r12 or x28 in the prologue and epilogue for
nothing.

Passing env to bpf_prog_has_arena_insns() (available at all its callers
in bpf_prog_jit_compile() and jit_subprogs()) and skipping instructions
where bpf_insn_typed_access() is true would avoid the dead prologue and
epilogue code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D26
