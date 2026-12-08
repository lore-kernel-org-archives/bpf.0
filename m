Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767780;
	b=sjI6LCC6o+Eicp6rELNay4LSbQ7BxMnXJmGh3n4A1uJqhGr0umf8V7DFkSzrOfgZtgkc
	 ECtMHTA/LSjKNBdhTGTRM8s/IcvMB4Xmc6kHzABktJ3UynN/P9qF9ZznEfYc7SeHtNLmR
	 lwIm0zPBa/RIu3P3b5Ne9harO/qK+jOr0EBlmusCuEnjr4Hb9pxaJRkU1zmXpcB0O16up
	 omFan2N1UJ4WoSvzEKxZHLSwsAbJeIlKqLF8X9fFQhDY1de+5vPB8QtMwfb70ZRm9wci+
	 3EGGIVjNFkom1p7otLiGOmltAbd0G659KPM/b8cUZ7ErZyD8abELd8HZr/tegb0/4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767780;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=XiBH4AR4a8xQ8TTEFAO8vAZD0rc33ySNFv9kECpGV48=;
	b=s+q/RaAj0OQ40jCe9Hhr1IqjM5GjOXDE07qJOj2mu3xG2gfAcwhMHGFpEDE/gyZPAHZr
	 GzhJMkRES+dGCgl2H/oNcA0WuQdBOJE3yM5z/ZNaYtMgIfQEP9uxMCwjdkclM0OGDxu1I
	 ky9nifeAeIhFYI5WH1TUauGfiJnfbhpibFAN4aroNAZpdENel7Im/yfgzXNtPZvVqujuC
	 JfZMjYEu9fQjNec+TIpDdm7P14ZaUG2EWjNg1DTOVPsa1NvfE0GeDHAMmI9byZbF9LyYY
	 8z4EaAT9XC+sIfagP0nW+s9k75BoT19mS+KgCQdMW2LhWyu2L9kdXthbPD/mYos+rog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNOhrCgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36608606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 22:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNOhrCgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A823D1F00936;
	Tue,  8 Dec 2026 22:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767779;
	bh=XiBH4AR4a8xQ8TTEFAO8vAZD0rc33ySNFv9kECpGV48=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=QNOhrCgZjiaBcTxa4YGvrgKzv1+ILstWNmIt9Pei583mz18z41T86DylwgwLezE+o
	 Gw6OSwL4jbeXIy0OUFUYDKcR5XJgXGdQOiEAsY2uwVbx+ccXu032hqwisJdQLqFzFs
	 AHW1mwuxnqFL2mjjlQ02+1Hv7hpwyPOugH/VCPRbPmIG9GPyALYZz/MC+yrrfPOGFd
	 Ai0EV93/U5rq/rIGrFVf6kQj7MDrur7i1OaOiMxYcZQW2DoGFEvIcXe3OkkVVv07Qw
	 bFdsHFju7iXaKMdByTffjoZATXV8/+j1Fwk5J4pdNcOwqlWDdj4H2ow8VekvjhhHFJ
	 3l1C9pT2zeJnQ==
Content-Type: multipart/mixed; boundary="===============0833443679957960788=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <5177d553bf71a0601d0c33b8a9cc9fefcb550e520d207fc552600abc294bbba0@mail.kernel.org>
In-Reply-To: <20261208212621.1900721-2-andrey.grodzovsky@crowdstrike.com>
References: <20261208212621.1900721-2-andrey.grodzovsky@crowdstrike.com>
Subject: Re: [PATCH bpf-next 1/5] libbpf: Reject bpf_map__set_type() on maps with static slots
From: bot+bpf-ci@kernel.org
To: andrey.grodzovsky@crowdstrike.com,bpf@vger.kernel.org
Cc: andrii@kernel.org,ast@kernel.org,slava.imameev@crowdstrike.com,martin.kelly@crowdstrike.com,linux-open-source@crowdstrike.com,jp.kobryn@crowdstrike.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  8 Dec 2026 22:09:39 +0000 (UTC)

--===============0833443679957960788==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Reject bpf_map__set_type() on maps with static slots

TL;DR: Behaviour question: bpf_map__set_type() now returns -EINVAL for
harmless same-side calls (no-op, ARRAY_OF_MAPS<->HASH_OF_MAPS) on maps with
static slots, possibly breaking out-of-tree users. Narrow the check or explain
in the changelog?

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c
> @@ -12144,6 +12144,9 @@ int bpf_map__set_type(struct bpf_map *map, enum bpf_map_type type)
>  {
>  	if (map_is_created(map))
>  		return libbpf_err(-EBUSY);
> +	/* The static slots point to maps or to programs, depending on the type. */
> +	if (map->init_slots_sz)
> +		return libbpf_err(-EINVAL);
>  	map->def.type = type;
>  	return 0;
>  }

Does this reject more calls than the commit message justifies?

The consumer of init_slots depends only on whether the type is
BPF_MAP_TYPE_PROG_ARRAY:

  bpf_object__create_maps():
	if (map->init_slots_sz && map->def.type != BPF_MAP_TYPE_PROG_ARRAY) {
		err = init_map_in_map_slots(obj, map);

  bpf_object_init_prog_arrays():
	if (!map->init_slots_sz || map->def.type != BPF_MAP_TYPE_PROG_ARRAY)
		continue;

The confusion only occurs when a call moves the map from one side of that
test to the other.  These calls stay on the same side but now fail with
-EINVAL, where they used to return 0 and the object loaded:

- bpf_map__set_type(map, bpf_map__type(map)), a no-op that sets the type
  the map already has.

- ARRAY_OF_MAPS <-> HASH_OF_MAPS with .values.  init_slots still holds
  struct bpf_map pointers, and init_map_in_map_slots() handles both types.

For example, with outer_arr from progs/test_btf_map_in_map.c
(init_slots_sz is 3 after open),
bpf_map__set_type(skel->maps.outer_arr, BPF_MAP_TYPE_ARRAY_OF_MAPS) or
(..., BPF_MAP_TYPE_HASH_OF_MAPS) now returns -EINVAL.

No in-tree caller does this, since they all use hash, LRU or percpu maps,
which cannot have init_slots.  Out-of-tree users of this public API could be
affected.

Should the check be narrowed to the unsafe case, for example rejecting only
when the new type would send the slots to the other consumer?  Otherwise,
could the changelog say why the broader rejection is intended?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48169146868
--===============0833443679957960788==--
