Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284318;
	b=WQGWoQDb8RXnBM8Rl/Er7Pe6VQ0uW1Ev5ctrSvjQac6dXLmoH04PFzrFW4bt5pOqq5KS
	 HH/79WQBjmTKFcwstJ3qEDqHVtzMKr4G0rD/TSfNVRHUvv1Z6qlduAMQCRO2exWyn8CiG
	 Pw8tf+YrbTPpUMZMcWIauI8BXo+eFQdIijR2O1UUr59FF9zZ3Ko1ruUGbFQDqdjunAnbI
	 Z44FPwk5FSQKu8H1CLTQ72W+dF1sez7JJsb94X/5l4yh0PzXT4JT7hdg8SLrUrDjc6cPs
	 AdXe6mkSWsR5X5mi0rhYq9pjtMvRDkQ4B5nZhQ7M3s4lJ/A97UEQ3XlBNwbtePua/2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jynhn1jQ3jBDm+4UTgXVSeIfGWRNSkpPs9W/WXKq6As=;
	b=jDQtWBSxcuui1M9irjoh3pBCmL93xDGbEdIea3z9QlRXUKeiNmrhTRYhc+449IhYRtLI
	 QDv2K22Ypt4G/cFXfKbMZLvgEkUjYxqIfOpRXNv9VjDvEqfbr1Xd4nttqWmU9+18gLW23
	 d4PjhaHXcHW0tlNRSqxcWIRXjgkwPzJOKowv4Klaie3I1sJrT3WN58ldYprRbxiNxOZ5V
	 BRaHtZDfb2vuKbWcYpi2bWVbkIR3NBuGXf0f1hn7UIasgZmbbt4KoxUvXwZ4rWZ6ja1sj
	 DvK0W4VDWIgQ6JaRCe5nvJkY1dWlvUJ5LDdB8Oc1it5g565VMFmgnEloib9hY5zN2Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PztVpaiM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C041606A68F
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PztVpaiM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00C71F00936;
	Mon, 14 Dec 2026 21:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284318;
	bh=jynhn1jQ3jBDm+4UTgXVSeIfGWRNSkpPs9W/WXKq6As=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PztVpaiMxj3BnARzwP7gfTjUePRrSA7qYE97mbJBq/pJxV+lHv1u9Y7hkGebRqjyK
	 Q5hlIqknWqUmmTVFstF+IVFbgNTTwFuZot/sEhEEzAmdtlN1E7G/FjTJlJDU0Tri3i
	 Vk9OI4Y4A6BazOhH/Dg6+sfl0Ti0k3KN0GeuLKUGZuXwFh7eYsDbyT6XSVzZXKIDF5
	 uEb/iDvbIPBYvj54NOH81uwi+vQ0o1DL1eNFeuyXAVsn/2A8It7T8YD5jsPB6TkSym
	 5iZ71ry87BEuq1mGoi+DkJ50JbUhP0siTc56LWly7lW6+sKtY9E9MhPcmj4I6oYfyW
	 NxrznpiwWj7qQ==
Message-ID: <sashiko-outbox-269497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/2] libbpf: Set map-in-map slots after all
 maps are created
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Gupta" <vineet.gupta@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261214212818.2845650-2-vineet.gupta@linux.dev>
References: <20261214212818.2845650-1-vineet.gupta@linux.dev>
 <20261214212818.2845650-2-vineet.gupta@linux.dev>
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
Date: Mon, 14 Dec 2026 21:38:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] libbpf: outer map auto-pinned before map-in-map slots are
  populated
--

commit 48fdbbc50fd5a03d8d27d01cfbee4f740cac68b9
Author: Vineet Gupta <vineet.gupta@linux.dev>

libbpf: Set map-in-map slots after all maps are created

This commit moves init_map_in_map_slots() out of the main map-creation
loop in bpf_object__create_maps() into a second pass so that outer maps
can reference inner maps that appear later in .maps.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> index 11768129e5dbf..c8739b8013280 100644
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -5959,11 +5959,6 @@ bpf_object__create_maps(struct bpf_object *obj)
>  					relocate_arena_ptrs(obj, map);
>  				}
>  			}
> -			if (map->init_slots_sz && map->def.type !=3D BPF_MAP_TYPE_PROG_ARRAY)=
 {
> -				err =3D init_map_in_map_slots(obj, map);
> -				if (err < 0)
> -					goto err_out;
> -			}
>  		}
> =20
>  		if (map->pin_path && !map->pinned) {
> @@ -5980,6 +5975,22 @@ bpf_object__create_maps(struct bpf_object *obj)
>  		}
>  	}
> =20
> +	/*
> +	 * An inner map can come after its outer map in .maps, so set the
> +	 * slots only once every map has been created.
> +	 */
> +	for (i =3D 0; i < obj->nr_maps; i++) {
> +		map =3D &obj->maps[i];
> +		if (!map->autocreate || map->reused || !map->init_slots_sz ||
> +		    map->def.type =3D=3D BPF_MAP_TYPE_PROG_ARRAY)
> +			continue;
> +		err =3D init_map_in_map_slots(obj, map);
> +		if (err < 0) {
> +			i =3D obj->nr_maps;
> +			goto err_out;
> +		}
> +	}

[Severity: Medium]
Can this publish an unpopulated outer map to bpffs before its inner-map
slots are initialized?

Before this patch, init_map_in_map_slots() ran before bpf_map__pin(), so
a pinned outer map was only visible in bpffs once its static slots were
set.  Moving slot initialization to the second loop lets pass 1 pin the
empty outer map while remaining maps are still being created.

Loader 1                          Loader 2
bpf_object__create_maps()
  bpf_object__create_map()
  bpf_map__pin()
                                  bpf_object__create_maps()
                                    bpf_object__reuse_map()
                                      map->reused =3D true
                                    /* skips pass 2: map->reused */
                                    <-- uses empty outer map
  init_map_in_map_slots()

A concurrent loader that opens the pinned map marks map->reused =3D true
and skips the second pass, running its programs against an empty outer
map.  If the first loader then fails and unpins the path, the reused
map stays permanently unpopulated for the concurrent loader.

Deferring auto-pinning (and its retry/reuse path) for outer maps with
pending init_slots until after init_map_in_map_slots() succeeds would
preserve the previous ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214212818.2845=
650-1-vineet.gupta@linux.dev?part=3D1
