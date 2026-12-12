Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035565;
	b=jY+asdimzwSQlQOY1A83EYMOxDU9gPnmE0tdtJL+hAy1iwXq82VeF++eHPJ0nSSSoC3J
	 7jv7y51yy/fmMeIux5HmdKGxjIoXQkliXfiugDVrZK4SCfmcK+N4tt5V71D2xS8VjnQdV
	 F6X9Cwz+FIkapbby6A0u+c2hsvzCuGmzeW5WaCJzZSJaHJ5SfOfUdiLWIczR7ks93bBbX
	 IsR8v+VEO4E5YOzxej0cMi7tpOndv/jaqqOJRu5uv32NA9DW5qvo/Ly1IQLq+AoQsIDZH
	 X+toBa5NCK9rNvaiFtawdcpfqzjRyX8qS38iDsr8WZH6U/fR+h6ltsjiX1pmOzpFETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mnw5/iLQJymgYUchdEbIkK55bI+Qj9Eo7lcpdfmjtJc=;
	b=4CTAIEozau3EWfWsbA93Q8nfEriOB0DVVhll2ZYzSIM4SgPeLuQG2NlIe0xrmHO7gqQi
	 vrFosec6WNYLpPB0/eSn3SvIEGe2mtebrBMO1bnW35I728jp1wrlxDyxc3GTKSBBG4Wuj
	 VX5shZ8RlPiRu3tiJKRgNo/D/u6m9MNYWZFwxW0Z9ww+QKR5WsVlMtKEdW1I+ERFpX9vz
	 18AJt1RdvDQyC+1SNw/1aLU9cgFeJ7DmNaJye3SpPCavchlul6ZG0L/m3TbOihltQHNlo
	 9MeCBr/iSdbOnU8g3eqT2Us3+GrfpkE+o9LnNedm01eQlDoE1akW4FykSrdbVrnuiNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alcs2v8R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22F5606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 00:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alcs2v8R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B982A1F00936;
	Sat, 12 Dec 2026 00:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035564;
	bh=Mnw5/iLQJymgYUchdEbIkK55bI+Qj9Eo7lcpdfmjtJc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=alcs2v8RXn0AR2CIrNWtC7T0QU/QmNVDvStLCMyALt3q5MSzwcSSqJfSlbCYlRDoY
	 7G9y+bmOU1RyzuiPKYvIWi7dTGXDzCKZXquNFnFL7iFCqII3pROY3FalAjPO3A4b8a
	 ZNRQvYG4MC1j8XO+9lgqAhtKLrIIC2zDsTfOF9pRalHloHwKpiukd4zQ4G/WdBkx9M
	 yu4zkrJJzKl9NL1y9opwLEukWM6y0CJMQGcZn6F+MDg27Kbc/gSlK3tR/GOoAWWUHA
	 q04UeQa5ghW5XdVRs1vjcemac1mS3fODUx3w8jrSg0GL2g+NUjymP89wAksT1AIixz
	 V/ZnEG4F5R5IA==
Message-ID: <sashiko-outbox-264815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 12/12] bpf: Raise the limit of releases in a
 landing pad to 64
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <f69f5699ef25707b13b1a2cf61fd9f73c78d5b26.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
 <f69f5699ef25707b13b1a2cf61fd9f73c78d5b26.1797033492.git.memxor@gmail.com>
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
Date: Sat, 12 Dec 2026 00:32:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: charge_plan() under-accounts retained slab memory in
  env->mem
--

commit 7cbb278b7677b3ad253b9d5bb628cd1fe662f6b9
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Raise the limit of releases in a landing pad to 64

This commit raises BPF_PAD_MAX_ENTS from 8 to 64, moves the ordering bitmask
into struct bpf_pad_ent, and grows plan->ents incrementally with
krealloc_array(). It also optimizes order_ents() and adds resched points and
verifier cost/memory limit checks for the larger plans.

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> index 2d7fbdf1a26cc..b7cb5186fd8c1 100644
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c
> @@ -379,8 +379,7 @@ static void charge_plan(struct bpf_verifier_env *env,=
 struct bpf_pad_plan *plan)
>  {
>  	u32 bytes =3D sizeof(*plan);
> =20
> -	if (plan->ents)
> -		bytes +=3D BPF_PAD_MAX_ENTS * sizeof(*plan->ents);
> +	bytes +=3D kmalloc_size_roundup(plan->nr_ents * sizeof(*plan->ents));
>  	if (plan->nr_callees)
>  		bytes +=3D roundup_pow_of_two(plan->nr_callees) * sizeof(*plan->callee=
);
>  	env->mem +=3D bytes - (s64)plan->bytes;

[Severity: Medium]
Can charge_plan() under-account retained slab memory in env->mem when
plan->nr_ents shrinks?

When plan_take_slots() replaces a group of 33 to 64 entries with fewer
hidden slots (for example, one shared lock slot), add_ent() calls
krealloc_array() which retains the existing 8192-byte slab object in place.
charge_plan() then credits up to 8064 bytes per plan back to env->mem.

This allows subsequent allocations in subprog_take_slots() to bypass
env->max_mem by up to roughly 2x during bpf_pads_settle(). Using
ksize(plan->ents) here would keep env->mem aligned with actual slab usage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797033492.gi=
t.memxor@gmail.com?part=3D12
