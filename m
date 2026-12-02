Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247923;
	b=MxUgwkNCeKhIJAkJx7uE/bSqyRlLLUrC5CbT40m0vLlSbt4IDkyWzZs6ITULBTe/wHqM
	 v8sdiKtnzKxZVrfekdYCsAVUT1hsL/shh9wOevNDkTCRxLqLrRypeWVUvMhn9RzXb5OfD
	 Pz3Y/Vky0fxoxHLgmoTTKffFgD7tL7JRYdhvV0U/sA8y2W+v17KJHfHFlt3MgTw2rnKfP
	 LRmC3078/V0kHiNE54WAe0ixODyZp1Q5gfmmhNxIggoTXgkAnW/szijnMafTcsOAgAxnC
	 EG+xOLqZb5l/7H8aAxBxNfADZ/eug9RVa3sn+1oJrw28/biGKNW10BbYiUFt6+wUkTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sRDOSU13AtAvTMzo8Tprs9/kw0QdCm7/AYp9atSZTGE=;
	b=tQJes03klY1ECAhfwqyzLcnS32YuD9N79arUUcfBL3jeB6mnA+KMyO4dv7vzmquJ9m7R
	 gwKxM8dm1+5nFYQV8hHw0kD4oqz61PTJoVnNBJfsqNN0+1iitJ09TV9Bn/+mPguFnoVI5
	 paHf+Pl+cjOgxNoGGlPrrXY0ICqZmjpLvAHTfBpoxWyBkt/riLLHu79QrpKGLBygxr8aI
	 XO3nipg9oP/GiJw1CapctTeKmrOcJYXsB18ZPje5vwk8msNYmLbF91l/dNIi6OzeinqE0
	 z1utTX/RxdzzRK2iZx8jF/yvhCXPRAkcmekDYGQJ3AmdkBtEOJIB/GZrmyqb8eUYlnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coxPQJCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F593606A32C
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 21:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coxPQJCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840D11F000C1;
	Wed,  2 Dec 2026 21:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247922;
	bh=sRDOSU13AtAvTMzo8Tprs9/kw0QdCm7/AYp9atSZTGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=coxPQJCqRAB6dsWr12aXUv6UQMajqMoeyn65P3QAq5wamehyhgXICE60HKjzyuuKv
	 mW764vXfSsSWhsuWRWhgSN3fNOfowMehrJv1he4s3bHxueT5KYoXKG+H+4tuBLkOSt
	 aC15cTT9m3tEajTUkTsmPP545qmhBa5kulycQ0rLYYpT0yfrpSDQ3HFuFY69Z/XaPA
	 s5HftrLARJJcnfLrej80cQg3P09W2Cocf8Nm/7QOvgbE7eo53/pfW7W/xPQvhLK0bg
	 zpK+XfLzBNL74J99d4wtW/7Z4YtOhxvbbxF7NJG/Ay2nzreO6mJ3Rn4Fgq+PMe05XN
	 Nkph6+riQYDQw==
Message-ID: <sashiko-outbox-246659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 15/17] mm, bpf: introduce
 bpf_mem_cgroup_raise_max() kfunc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, "Muchun
 Song" <muchun.song@linux.dev>, mkoutny@suse.com
In-Reply-To: <20261202210415.517651-16-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
 <20261202210415.517651-16-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:45:21 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: memcontrol-v1: lock ordering inversion in
  memcg1_raise_max() under oom_lock
--

commit d797e91b36bda7b1b912733cac44ec80ba2bf974
Author: Ben Gardon <bgardon@google.com>

mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc

This commit introduces the bpf_mem_cgroup_raise_max() kfunc and
mem_cgroup_raise_max() helper to allow BPF OOM handlers and proactive
programs to increase a non-root memory cgroup's hard limit.

> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index b7f2868885071..d50fe775f1f3e 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -1418,6 +1418,22 @@ void vmpressure_unregister_event(struct mem_cgroup=
 *memcg,
> =20
>  static DEFINE_MUTEX(memcg_max_mutex);
> =20
> +int memcg1_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
> +{
> +	int ret =3D 0;
> +
> +	mutex_lock(&memcg_max_mutex);
> +	if (max_pages <=3D memcg->memory.max || max_pages > memcg->memsw.max)
> +		ret =3D -EINVAL;
> +	else
> +		WRITE_ONCE(memcg->memory.max, max_pages);
> +	mutex_unlock(&memcg_max_mutex);
> +
> +	if (!ret)
> +		memcg1_oom_recover(memcg);
> +	return ret;
> +}

[Severity: Medium]
Can locking memcg_max_mutex here cause a lock ordering inversion when
bpf_mem_cgroup_raise_max() is called from a bpf_oom_ops
handle_out_of_memory() callback under oom_lock?

memcg_update_tcp_max() holds memcg_max_mutex across static_branch_inc(),
which acquires cpu_hotplug_lock via cpus_read_lock():

mm/memcontrol-v1.c:memcg_update_tcp_max() {
	mutex_lock(&memcg_max_mutex);
	...
	if (!memcg->tcpmem_active) {
		static_branch_inc(&memcg_sockets_enabled_key);
		memcg->tcpmem_active =3D true;
	}
out:
	mutex_unlock(&memcg_max_mutex);
}

Elsewhere, cpu_hotplug_lock nests outside cgroup_threadgroup_rwsem and
oom_lock:

CPU0                              CPU1
----                              ----
lock(cpu_hotplug_lock)
lock(cgroup_threadgroup_rwsem)
                                  lock(memcg_max_mutex)
                                  lock(cpu_hotplug_lock)
lock(oom_lock)
lock(memcg_max_mutex)

 *** DEADLOCK ***

CPU0: copy_process() -> cgroup_can_fork() -> futex_hash_allocate_default()
      -> try_charge_memcg() -> mem_cgroup_out_of_memory()
      -> bpf_handle_oom() -> bpf_mem_cgroup_raise_max()
      -> memcg1_raise_max()
      (with cpu_hotplug_lock -> cgroup_threadgroup_rwsem established by
      cgroup_attach_lock())
CPU1: memcg_update_tcp_max() -> static_branch_inc()
      -> static_key_slow_inc() -> cpus_read_lock()

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202210415.5176=
51-1-bgardon@google.com?part=3D15
