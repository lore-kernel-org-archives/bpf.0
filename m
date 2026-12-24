Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074974;
	b=2ZmRsfZCKwBn0DTUoqLC997MStPzHI402pAQYdMDp/93nvKJKzLgqE5LbQwE6VqZn317
	 pgIHBcwh15uN7brNCiwPLXCD31zLqfWpbMQSKLCrf3c5gzemc9bSFXxPnL2G2WAhLGK1T
	 gVRxu392HQ7hIwFtDpf/+hYtM3DKPmtsEoYdPxitDgi7ehiwwE5Z7dldB2ksE4JE65sDL
	 9dv5fayGNWL3R5WYCRiZfPF8S+/P/zYkEWZsBDo06a7Y2HqB6T/UPhbmR/H1KLjXMZOEe
	 ZwdTX5j3NaTdTy+NftIQdA2Fh2bivB3C4rw72DVY6D7WEF7TfcGDrF3fzpSyJqvNSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=UZaF2VmhBa+++P7d9RnbwYYJe+uN7o5Y3dMrYR0iTAU=;
	b=md3MbQBXT+7lAHHHFZlblBKAhsEnwR6m3l4U1UzZGO+1rKjmNCnE5yJlfkuy8nrlfSGg
	 tTtyOYeiO2HRjf+xIaN2LLq3PBh0yxrKT/EP1SjFBt94DcsL4IzKLwv2EKBHg2EnwP/zb
	 +RMM0PB7/b1Vo1ItQmfYRs83+wEDNy0W38eRQx8rwrQVbZ1dQyjbdS7GEhljBhJS/WaH1
	 XSqtybAFQVpYb5S+EBq6rLxfgPpn/EwhLgYTHEBC6+o1d1yAudiPkaSF36xYkWAjI8agl
	 xLs+Z8PzmLTpbINAB3khvkWrLZNmtpgXVB8CB4+gQ5xjaCrQuIcZtlbOhOhHT07rauA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMfP6ztt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549A1606A334
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 01:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMfP6ztt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA5DE1F000DC;
	Thu, 24 Dec 2026 01:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074973;
	bh=UZaF2VmhBa+++P7d9RnbwYYJe+uN7o5Y3dMrYR0iTAU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=hMfP6ztt4S+o/FcpiYeqnolbYPp0smLg54Fq95ZXZDoRM8oIvEIrWbWxzd/GnpYjI
	 dRoxAVWzBsAe+OpADAovzpIil3kQ6uau8wqAQOdJbyts8nvVT7g9Kv1QHKbWGCa3G4
	 +d2do8lbFgydYRe733CBWUFmZHjXQB49Wi7nFCcXjRx9+h2G1FC1pVnFeLae6WGRk0
	 xWC/JtfsupKWdkqxiqjpj8qTQfit4gXqJXlBsbWrrJhChA8iiEx5hSXBrvIBOOLQaB
	 ABejyKtj33Ioi/j3ethCC5yO/cLMgTyOlcYKI2aXh1vAn0B3kduf+JqeZUBYI4cYXq
	 5FM/9lhqy572Q==
From: Roman Gushchin <roman@kernel.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Alexei Starovoitov <ast@kernel.org>,  Daniel Borkmann
 <daniel@iogearbox.net>,  John Fastabend <john.fastabend@gmail.com>,
  Andrii Nakryiko <andrii@kernel.org>,  Eduard Zingerman
 <eddyz87@gmail.com>,  Kumar Kartikeya Dwivedi <memxor@gmail.com>,  Martin
 KaFai Lau <martin.lau@linux.dev>,  Song Liu <song@kernel.org>,  Yonghong
 Song <yonghong.song@linux.dev>,  Jiri Olsa <jolsa@kernel.org>,  Emil
 Tsalapatis <emil@etsalapatis.com>,  Ihor Solodrai
 <ihor.solodrai@linux.dev>,  Roman Gushchin <roman.gushchin@linux.dev>,
  Shakeel Butt <shakeel.butt@linux.dev>,  bpf@vger.kernel.org
Subject: Re: [PATCH bpf v2] bpf: Charge map allocations made in
 ->map_alloc() to the creator
In-Reply-To: <20261222-fix-bpf-map-alloc-memcg-v2-1-07b87da48434@linux.dev>
	(Qiliang Yuan's message of "Tue, 22 Dec 2026 04:13:55 -0500")
References: <20261222-fix-bpf-map-alloc-memcg-v2-1-07b87da48434@linux.dev>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Thu, 24 Dec 2026 01:16:13 +0000
Message-ID: <7ia4ld5fxyua.fsf@castle.c.googlers.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Qiliang Yuan <qiliang.yuan@linux.dev> writes:

> Since BPF maps are reparented on memcg offlining, bpf_map_kmalloc_node(),
> bpf_map_alloc_percpu() and the other map allocation helpers switch to
> the memcg saved in map->objcg, and use the root memcg when it is NULL.
> map_create() saves map->objcg only after ->map_alloc() has returned.
>
> Everything ->map_alloc() allocates through these helpers is therefore
> charged to the root memcg instead of the creator's memcg. That includes
> the per-CPU values of preallocated per-CPU arrays and hash maps, which
> make up most of such a map. A cgroup can create per-CPU maps many times
> larger than its memory.max, and memory.stat shows no percpu usage for
> them. This was found while trying to hit the ENOMEM path of per-CPU
> array creation with a memcg limit.
>
> Charge the current task while map->objcg has not been saved yet, as
> before the reparenting. To tell that case apart from a map created
> while BPF accounting was off, save the objcg whenever memcg is enabled
> and test memcg_bpf_enabled() in bpf_map_get_memcg() instead. Tasks in
> the root memcg get the root objcg, so a saved map->objcg is never NULL.
> Save it before bpf_map_alloc_id() publishes the map, so that a lookup
> by ID cannot charge the looking-up task.
>
> Holding a map with 1M entries of 8-byte values from a fresh cgroup on
> a 32-CPU VM, the cgroup's memory.current reads:
>
>   map type          before (MB)  after (MB)   change
>   PERCPU_ARRAY              8.5       280.9   +3202%
>   PERCPU_HASH              48.5       321.5    +563%
>   LRU_PERCPU_HASH          80.8       353.3    +337%
>
> Fixes: 4201d9ab3e42 ("bpf: reparent bpf maps on memcg offlining")
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
> V1 -> V2:
> - Save the memcg before bpf_map_alloc_id() publishes the map (Sashiko
>   review)
>
> v1: https://lore.kernel.org/r/20261221-fix-bpf-map-alloc-memcg-v1-1-c21419799ded@linux.dev
>
> This relies on tasks in the root memcg getting the root objcg, which
> came with d5aa8c1d136e ("mm: memcontrol: return root object cgroup for
> root memory cgroup") in v7.1. Kernels before v7.1 need a different
> backport.
> ---
>  kernel/bpf/syscall.c | 22 +++++++++++++---------
>  1 file changed, 13 insertions(+), 9 deletions(-)

Reviewed-by: Roman Gushchin <roman@kernel.org>

Please, add Cc: stable@vger.kernel.org # 7.1+
and/or move the dependency above --- to not miss it during the stable backport.

Thanks!
