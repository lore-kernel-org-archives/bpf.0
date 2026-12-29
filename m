Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555002;
	b=jsWB9Tt2EJilo1bXgsgwd7Fkr57PNZwzJnEnFBpIRDeRL86WggRva0EPhbjchVH6FSdx
	 wEKnq9/QjA7/8ZnPl0q7KD3j642196vPQusmOs/nd1UV8dl6dx258zXW/AHiBe7PN9oSi
	 sL1i42XRacg1kooLB4uwHRiZxJe5/OFPZhpa4+45QNOmkcZQSbsrhAT9/wiH0K/HOXuwx
	 N/4VMAPVUieNkdCU4DYpzRzLIaLsqVjlYlvTInMXleJB3jg6HzpW9Mrh7GtuwPzbKGHX6
	 jamsexapo7VH8Q8wr0nztRl7d4i9ukA0PFSWg2knNw6HBQ4PWZruCueMOLyMv6JDWQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HpJGIMD4M48/CGx8UF2GJxr6VOYh25Msy+GMF7s92qo=;
	b=e/WyWDV42Di4WtqKYNFiLv1tbIrw6HuoWT/qj8l1TQ+tWFFTf2lt44Jl5RpkT/Q8qrBO
	 4ZRPlucPvYrtshBZMBGxd2vcexwObcjOe/q8gbut+qCKySFjeIdtdwyCElQpP5DcN2CfE
	 g6q64rVmyLGdQsMrjAK2yv1kWmC7wrF1Lr8q8DsP3k2n5DL+6NGWOhwDS4WyX1JB2CpyM
	 +eLXhnmtq29Ccd4LT9swv3NbiesZ6iSdTfheTuAC39a4Q3fDl+DiF8chaef822RXvMp5h
	 JH/UbRUWG9uuckGmxjgmS49F8sttO7lX8u5hyJhlWspq6dqGtYIPHjuSkxi5oT5dgsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyPr1hLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91489606A683
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyPr1hLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8AA1F000DA;
	Tue, 29 Dec 2026 14:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555002;
	bh=HpJGIMD4M48/CGx8UF2GJxr6VOYh25Msy+GMF7s92qo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WyPr1hLvm3y+d6xVbCF4jmCH+/Mqb97t8CSy4A0su1eGhVC34ZmBWfMSpLSfnENGl
	 vuHuNx1xUMDjV+2s1tyapX+0/WNePANjXdB4QRndTMIR2SlJxO4aTQP5xJRBeIVwxm
	 tjq2jccGaWPTCtmrJaSNoT0V+nGZlIj3FQ5Xcp9rlKsLDt76qkV84R796jLmRRtJH+
	 CzVgc9yBVGSLEVco9h4UgStjtwE+dnG7y6+oHeJ5XrK5LY+JqPO6AxOvGA5TFyRk2X
	 WpO95RfA+qYcHLMykW2OM/1mQEORqlHDkdeKbMi73J8lKCEcUMuD4/41LkT+Cg/Ksg
	 v3odSlmeZdqYA==
Message-ID: <sashiko-outbox-291658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] bpf: percpu cgroup storage lookup copies
 round_up(value_size, 8) bytes per CPU out of a 4-byte-aligned allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junzhe Yu" <junzheyu1@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261229223002.850499986-1-junzheyu1@gmail.com>
References: <20261229223002.850499986-1-junzheyu1@gmail.com>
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
Date: Tue, 29 Dec 2026 14:36:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: missing Signed-off-by trailer in commit message
--

commit 60c5ae22c68b900e8d0fd5ded89e0831f41c6cd5
Author: Junzhe Yu <junzheyu1@gmail.com>

> bpf: percpu cgroup storage lookup copies round_up(value_size, 8) bytes pe=
r CPU out of a 4-byte-aligned allocation
>
> Hello,
>
> BPF_MAP_LOOKUP_ELEM on a BPF_MAP_TYPE_PERCPU_CGROUP_STORAGE map whose
> value_size is not a multiple of 8 leaks 4 bytes of foreign percpu chunk
> memory per CPU to userspace, for value_size % 8 in 1..4. The bug has been
> there since the map type was introduced (b741f1630346, "bpf: introduce
> per-cpu cgroup local storage").
>
> The allocation side sizes each CPU's buffer with the raw value size:
>
>   kernel/bpf/local_storage.c:499-500 (bpf_cgroup_storage_calculate_size)
>         } else {
>                 size =3D map->value_size;
>         ...
>         storage->percpu_buf =3D bpf_map_alloc_percpu(map, size, 8, gfp);
>
> The dynamic percpu allocator rounds the request to PCPU_MIN_ALLOC_SIZE
> (4 bytes on x86_64, mm/percpu.c:1773) and, on __GFP_ZERO, zeroes exactly
> those ALIGN(value_size, 4) bytes (mm/percpu.c:1900). So a value_size of 1
> gets a 4-byte, fully zeroed allocation.
>
> The lookup side copies more than that:
>
>   kernel/bpf/local_storage.c:206-210 (bpf_percpu_cgroup_storage_copy)
>         size =3D round_up(_map->value_size, 8);
>         for_each_possible_cpu(cpu) {
>                 copy_map_value_long(_map, value + off,
>                                     per_cpu_ptr(storage->percpu_buf, cpu)=
);
>                 off +=3D size;
>         }
>
> copy_map_value_long() copies round_up(map->value_size, 8) bytes
> (include/linux/bpf.h). The in-kernel comment above the loop ("per_cpu
> areas are zero-filled ... so copying rounded areas will not leak any
> kernel data") assumes the allocation covers the rounded size, but it does
> not: for value_size % 8 in 1..4, round_up(value_size, 8) is 4 bytes
> larger than what was allocated and zeroed. The other percpu map types
> avoid exactly this by allocating the rounded size -- array_map_alloc()
> uses elem_size =3D round_up(value_size, 8) (kernel/bpf/arraymap.c:93),
> htab percpu maps likewise (kernel/bpf/hashtab.c:2711).
>
> Reproduced on c44104f3642d (v7.4-rc3-803), KASAN build, as root in a QEMU
> guest: fill freed percpu slots with a 0xBB marker (percpu array maps,
> value then close), create a percpu cgroup storage map with value_size=3D1,
> attach a CGROUP_SOCK program that uses it to the root cgroup, and call
> BPF_MAP_LOOKUP_ELEM. The kernel returns, per CPU:
>
>   00 00 00 00 bb bb bb bb
>
> Bytes 4..7 are outside the allocation and are the planted marker --
> un-zeroed percpu chunk memory (contents of freed or neighbouring percpu
> allocations), copied verbatim to userspace. With value_size=3D5, where the
> allocation covers the full rounded size, the padding comes back all zero,
> which pins the mechanism. Generic KASAN does not instrument percpu
> memory, so nothing splats.
>
> Fix (one line, what the other percpu map types do):
>
> Program-side bpf_get_local_storage() accesses stay bounded by value_size
> (verifier), so the larger allocation changes nothing else.
> kernel/bpf/local_storage.c is identical on master ec4bfec84a86
> (2026-12-29).
>
> The trigger needs the privileges to create the map and attach a cgroup
> program, so this is a leak to a privileged user; the exposure is 4 bytes
> per CPU of uninitialised percpu memory per lookup.
>
> I can send the reproducer and the full log if you want them.
>
> Thanks,
> Junzhe Yu
> junzheyu1@gmail.com
>
> Fixes: b741f1630346 ("bpf: introduce per-cpu cgroup local storage")

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required to
certify the Developer's Certificate of Origin before it can be merged.
Should this include:

  Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229223002.8504=
99986-1-junzheyu1@gmail.com?part=3D1
