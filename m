Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845189;
	b=N/iZa48YY/7yLKusDLXrSa9KQMzIqswIC3fioYxOumLASJi6yBrBCVvwHqpf9sUQlvYu
	 fgiy0mbLIS0Uqu2/kINS0oB/9YZChZUcrxFik9DYHEHnOPCPHaROVWzxPop0KfTvn6zan
	 uwt4YLPCyWo1957Ij8F4ViEn6+GXzhdp7t9edzz0vue5yzgJcgjwD97A/jxDtNWcv5l8G
	 I2KrddZHVUT0mCvDxlOpAyy1ORbR9kGJ6YgZZwpjRTd8ZznPIgMyiHnOi8Rf/bn8x1DCr
	 6VwzxNduXLorAqDFIOQRey/a+TJTpY0GRQ0H3+qrME43oXaKlwMQw4rgBWNNxIkTnQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=STKt7b3+L4KHJY7iNEBjQ6AhxeYL2rS9bVylQKK9Rh4=;
	b=Ndo+koyy+J7DpU/k4/xDEtE17qBzU40ewY5x79PVvyQRUGY08jWCYlFkEX8N0hXEXOmr
	 AUmiVaB7dCxz2+jwE2KHKdKy52TglkQ4ldydp+H8xTFtGrvBMzrTqyDQVxBH8rR0nx2OU
	 7KryihWquQj/v+Z+1/p87GA6iy2a/nH7yMO7zn5hc+lDyqlmjbbwLEaTVkZb7TUa9A1AB
	 LF2TxHzVrA/89DdEGFmBOuxHPQOk88c4DMie6FQv0jfNYwWx8kZ0oJ4SwWMpgdDm8sk7Z
	 PQcJzfLdJtTA48fRo508sdj0mlAccyKya04VsaWxaby7u5E33n6sDTAYQUNTtf/llHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBjKLMz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60143606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 09:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBjKLMz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D391F000D9;
	Mon, 21 Dec 2026 09:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845188;
	bh=STKt7b3+L4KHJY7iNEBjQ6AhxeYL2rS9bVylQKK9Rh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KBjKLMz9Wef3K467bCfXzsdn1M2S+KQf1jsyBkPAqqoLH2k9EDmgK1moDRogaH+GN
	 j9FOumRbEJwjxenyLvDVm9bbTXIkn96UV5GYxGjrJVyM0TMqzUBI6K2/XY4RhRxq1/
	 2Oijw9mgDx5XdIbO0AcRF43C42OX8hyUgrYstngOt/+Q4Sm/ocPNE5D7oNTYUSt9vp
	 55s+6TRJPXtaWiDvb8DDgZ2/b2vIno7L9ML8HObiwyQcSv1YhMZ3iJUBJKEHSVhryO
	 UkmZ0vcvCBfPuNoGXiFaFv8kEvpQegExRxzjo03lOuNbcRiOU/VMOSPoH9froXr6iL
	 sQBisBFU97ZLg==
Message-ID: <sashiko-outbox-281337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf: Charge map allocations made in ->map_alloc()
 to the creator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221-fix-bpf-map-alloc-memcg-v1-1-c21419799ded@linux.dev>
References: <20261221-fix-bpf-map-alloc-memcg-v1-1-c21419799ded@linux.dev>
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
Date: Mon, 21 Dec 2026 09:26:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: data race on map->objcg after bpf_map_alloc_id() in
  map_create()
--

commit f97f903f20bdff4494e725cbc82d58820daf02b5
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

bpf: Charge map allocations made in ->map_alloc() to the creator

This commit saves map->objcg whenever memcg is enabled, checks
memcg_bpf_enabled() in bpf_map_get_memcg(), and falls back to
get_mem_cgroup_from_current() when map->objcg is NULL so that allocations
made during ->map_alloc() are charged to the creating task.

> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> index 91d078bb13d2d..c1ad8cfb5e8d9 100644
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c
> @@ -485,12 +485,7 @@ void bpf_map_free_id(struct bpf_map *map)
>  #ifdef CONFIG_MEMCG
>  static void bpf_map_save_memcg(struct bpf_map *map)
>  {
> -	/* Currently if a map is created by a process belonging to the root
> -	 * memory cgroup, get_obj_cgroup_from_current() will return NULL.
> -	 * So we have to check map->objcg for being NULL each time it's
> -	 * being used.
> -	 */
> -	if (memcg_bpf_enabled())
> +	if (!mem_cgroup_disabled())
>  		map->objcg =3D get_obj_cgroup_from_current();
>  }
> =20
> @@ -502,10 +497,17 @@ static void bpf_map_release_memcg(struct bpf_map *m=
ap)
> =20
>  static struct mem_cgroup *bpf_map_get_memcg(const struct bpf_map *map)
>  {
> +	if (!memcg_bpf_enabled())
> +		return root_mem_cgroup;
> +
>  	if (map->objcg)
>  		return get_mem_cgroup_from_objcg(map->objcg);
> =20
> -	return root_mem_cgroup;
> +	/*
> +	 * Charge what ->map_alloc() allocates to the task creating the map,
> +	 * as map_create() saves the memcg only after ->map_alloc() returns.
> +	 */
> +	return get_mem_cgroup_from_current();
>  }

[Severity: Low]
Can bpf_map_get_memcg() observe a NULL map->objcg after the map is already
published, racing with bpf_map_save_memcg()?

In map_create(), bpf_map_alloc_id() inserts the map into map_idr before
bpf_map_save_memcg() runs.  A concurrent CAP_SYS_ADMIN task can look up
the map via bpf_map_get_fd_by_id() and trigger a map allocation in that
window:

CPU0                              CPU1
map_create()
  bpf_map_alloc_id(map)
                                  bpf_map_get_fd_by_id()
                                    idr_find(&map_idr, id)
                                  map_update_elem()
                                    ...
                                      bpf_map_get_memcg(map)
                                        if (map->objcg)  <-- data race
  bpf_map_save_memcg(map)
    map->objcg =3D ...

This is an unlocked data race on map->objcg, and if CPU1 sees NULL it
now falls back to get_mem_cgroup_from_current(), charging the allocation
to the concurrent caller's cgroup instead of the map creator's memcg.

Calling bpf_map_save_memcg() before bpf_map_alloc_id() and releasing
map->objcg on the error path would avoid both the data race and the
post-publication NULL window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-bpf-ma=
p-alloc-memcg-v1-1-c21419799ded@linux.dev?part=3D1
