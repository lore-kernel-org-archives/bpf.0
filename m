Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895701;
	b=kX+L6JMcdqvq52UMs/t3Ujovyvghxpp8MjY7zmvNl+GUrml8VJmRi7UX2LUF356zCEoA
	 kJtQOKp1JGWqxL7DzKhjZquDJ9qpz57RB7UFzJltQDftjsPFfzUbXLG86NydyzCpUDvc4
	 FshwIYaKUfSfV0vRhWm7L6XDU3LscmnR9TundaTpzYgKSp+XFaqYPzppPAOKXXUMaoENs
	 c4X1tuTnyuFeFZ2laD7KJucmyS/grmSw1N4bE6NuLOYIpEcX4qzFvkxOjvAhdksZ4I9/Z
	 8c0L51izEeGVC8oqSN4TaWkGqyD8Ld8u84q5LqNoIQoJBcn7XGBdy6Ed3rdBC7KBiCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PsXYcK/Z180r5POuvq7aNEw1wXn+ZYrJqz7QZkDt0uw=;
	b=3pgDwDNYG/TyqbUA3rl/0Jkt/MWve7qRlsLrI5sf1fwGvL6M+nDDjsqu9q4yI/KqTksM
	 zAM4dD35Kb/mg9decFf1yffjtjK0XNYovHNeYT21IgguIE6jn3kDxlgCZucg09jr7l6zS
	 OYN9UAoDaXLZlR606rutYK33tv1JGW+3nauqGlTD9kiGVynnZyRwBz67sOUgGB6Sq0lNV
	 QLV34Y1i3siVIbUIzdhCakWEoXEwVrXayNLhRlODMUVrvhYpNRcwtnnjvw+2RHvHH6Efs
	 QFOZ32vRaXFFahEmuLQmZtZ99s4I99Xz2b7JgG9ZN0Awyaz5nQGoAbQ9JdmU5KcDdeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgbaM21W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D45606A336
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgbaM21W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8A81F000DA;
	Mon, 21 Dec 2026 23:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895701;
	bh=PsXYcK/Z180r5POuvq7aNEw1wXn+ZYrJqz7QZkDt0uw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HgbaM21WuLCsZyLQqH5z76dWEvoHnQjEP9if+EdsfijfgzT8hQFycVoFLYsuMRysI
	 9PyDMsG8katl3MxQwA9O1gcvxOFEIhEPcDk1iDYu4j7xR2c1VSzY2b79nbL0sJ937z
	 6lJw1N8LjXvZz3EPclpED6dZoF6tNRP32jhex3IdB7N+X7WCK/DYi0WHEtd+ZcT98r
	 274Jt3ISE6ZIkMUgPbs9ATwbcwTJmRCg6p0TtDG6GupU3OiJPeTMlD880fYXdUr7x4
	 lY9Vz5xcefAH7YG+o51PNphPQY5Q+8bjPkUx4f3E3Vro+ZMf/pMxJg/hWQ2vyUqyIj
	 kOFKmOTb+B1IA==
Message-ID: <sashiko-outbox-283483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 2/6] bpf: Bound the key of an array map read in
 a callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261221231643.4148390-3-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
 <20261221231643.4148390-3-priya13swarn@gmail.com>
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
Date: Mon, 21 Dec 2026 23:28:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] bpf: mark_array_key_range() misses BPF_F_INNER_MAP check,
  causing OOB access
- [Medium] bpf: check_mem_access() clobbers reg before checking array
  key bounds
- [Low] bpf: multi-line comment above mark_array_key_range() violates
  BPF style
--

commit a24ab6fe23e3b45d34d071ea0e85b9c8c24ecfcc
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Bound the key of an array map read in a callback

This commit bounds a 4-byte read at offset 0 of a PTR_TO_MAP_KEY register
to [0, max_entries - 1] when the map is an array or per-CPU array map.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 9dac2c117d020..d78bd74afd2f1 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -7804,6 +7804,19 @@ static int check_map_mem_read(struct bpf_verifier_=
env *env, struct bpf_reg_state
>  	return 0;
>  }
> =20
> +/* The key of an array map is an index below max_entries. Callbacks of
> + * bpf_for_each_map_elem() and of timers get a pointer to it.
> + */

[Severity: Low]
BPF code uses the multi-line comment style with the opening /* on its own
line, even where surrounding comments still use the older style.

> +static void mark_array_key_range(struct bpf_map *map, struct bpf_reg_sta=
te *reg)
> +{
> +	if (map->map_type !=3D BPF_MAP_TYPE_ARRAY &&
> +	    map->map_type !=3D BPF_MAP_TYPE_PERCPU_ARRAY)
> +		return;
> +	reg_set_urange64(reg, 0, map->max_entries - 1);
> +	reg_set_urange32(reg, 0, map->max_entries - 1);
> +	reg_bounds_sync(reg);
> +}

[Severity: Critical]
Can this bound keys using inner_map_meta->max_entries for inner array maps
with BPF_F_INNER_MAP set?

For a template with BPF_F_INNER_MAP, array_map_meta_equal() skips the
max_entries check, so userspace can insert a larger inner array map.
bpf_for_each_map_elem() then passes keys above inner_map_meta->max_entries
- 1, breaking the verifier's range and allowing out-of-bounds access.

Like can_elide_value_nullness(), mark_array_key_range() should bail out
when map->map_flags & BPF_F_INNER_MAP is set.

[ ... ]

> @@ -7839,8 +7852,12 @@ static int check_mem_access(struct bpf_verifier_en=
v *env, int insn_idx, struct b
>  					      reg->map_ptr->key_size, false);
>  		if (err)
>  			return err;
> -		if (value_regno >=3D 0)
> +		if (value_regno >=3D 0) {
>  			mark_reg_unknown(env, regs, value_regno);
> +			if (size =3D=3D sizeof(u32) && tnum_is_const(reg->var_off) &&
> +			    off + reg->var_off.value =3D=3D 0)
> +				mark_array_key_range(reg->map_ptr, &regs[value_regno]);
> +		}

[Severity: Medium]
Does mark_reg_unknown() clobber reg before reg->var_off and reg->map_ptr
are read when dst_reg =3D=3D src_reg?

check_load_mem() passes regs + insn->src_reg as reg, so an in-place load
like w2 =3D *(u32 *)(r2 + 0) makes reg alias &regs[value_regno].
mark_reg_unknown() then sets reg->var_off to tnum_unknown, so
tnum_is_const(reg->var_off) is false and mark_array_key_range() is skipped.

Evaluating the offset check and saving reg->map_ptr before calling
mark_reg_unknown() would avoid the aliasing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221231643.4148=
390-1-priya13swarn@gmail.com?part=3D2
