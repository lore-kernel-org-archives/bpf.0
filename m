Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899192;
	b=tb1d4XqJWyVEEWmzUulVXROkdL/1AhVorBDlp95J0rjpEh6SUWSTxIuvUlHILKmFIQLk
	 vJngn4oyWoun527ncq4ZVsCHg3quWhWP2daPKcWmYSGW0tyPLpvsicpPyFkaY9LQ/R0zn
	 mMgjxQogqx0CjNSrw798fQlWAyVJoooWujkVG3wPYxv+aWmdb3nIHiAbHnLMIr7JFIpbw
	 Kd7GfbQQQ48TwaDDmuIRCwk9xcp5joG48tcwqwoRLcjgio/SiO3UrolnO3zcMXzoYqyUb
	 Dmtlwp06DLSx1AFHfr8jwxqjImSOQRLZ6E+l9kiEBBWaP/f37U3DWQms8WkxmmaWYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vz8LhhMcBMBX6K16+Hda4S1RDY+wUvtf50R2wUlB+tk=;
	b=5HeqSZ29Qb24XOPezH52z+b17HL17FTbs5tHfPIqiZpbqFog1a244PZb1UB9cUE+/DlP
	 SNyIgVo8gK3tZfMizwU5EmtY3rWzEbss614QjJ/IosexTXvZLUBOwXuH0zG2Sbpo+7wIE
	 aczuGl2jcH1dfpbzKbzPpNhDjlPBl9coLrY3gJ2oxxlHHEo96fSHysHAxXxZenfexcEXB
	 AxrTS2zwYtlofSKkG4QjPmvDLsH8Bh9+McJ/G7uUUJBquzHI3z5YEzL4+t1XjR7SPD2f5
	 Hp8UTQBzho5MkHEmNrrt5o8sJOW+g2xLHj9L7v8XJLtjswWZ+FYZCZWDcNtbTHRSWCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsthDF8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C796606A339
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 00:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsthDF8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C311F000DA;
	Tue, 22 Dec 2026 00:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899191;
	bh=vz8LhhMcBMBX6K16+Hda4S1RDY+wUvtf50R2wUlB+tk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CsthDF8CkNU0LjUV0EmCbePjohtU1bNeBwD2k96Rk6qOrjROrZtng8cysYEwbvUo7
	 dKUrB7E1bG4TjOFEcXO+pjCV+5YK+9WMXRlOIvXIOazjijXp6Iuk4fyIv/m/+v2rbu
	 rFXuuLPHE9tIKwiIRqOjApSJobUfxfAufDEr+17IzNm3qjz88TgbvVmcS/oxk/y+P2
	 6pRhY6ppHah/LjLiYq4YOr4oY+agrncJEpZxjDSa2uQEyQ5o3kWcicRoEok5yj/vVi
	 fYunpa2POiGPtscfRpe0wYj3jDYOvxaSNvDEhLVMrqV67fUMplnYmPdDsUgDbxf0A+
	 0YjGytjoA3Xcw==
Message-ID: <sashiko-outbox-283544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei-chung Hsu" <weihsu@google.com>, "Russell King" <linux@armlinux.org.uk>, "Vlastimil
 Babka" <vbabka@kernel.org>
Cc: "Harry Yoo" <harry@kernel.org>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Hao
 Li" <hao.li@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261222001419.2966196-1-weihsu@google.com>
References: <20261222001419.2966196-1-weihsu@google.com>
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
Date: Tue, 22 Dec 2026 00:26:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: Fixes tag cites later BPF commit instead of kmalloc_nolock
  origin
--

commit b2e10e4db83d8c290fbf7e0117ac835cb77b78a7
Author: Wei-chung Hsu <weihsu@google.com>

> ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
>
> Commit 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local
> storage") switched all BPF local storage allocations (socket, inode,
> task, and cgroup storage) to kmalloc_nolock(), joining bpf_timer and
> bpf_wq allocations in kernel/bpf/helpers.c.
>
> On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
> both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
> enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
> unconditionally returns NULL on non-debug caches. That breaks
> kmalloc_nolock() callers (including BPF_MAP_TYPE_SK_STORAGE, bpf_timer,
> and bpf_wq) on 32-bit ARM.
>
> ARMv6K and ARMv7-A (CONFIG_CPU_32v6K && !CONFIG_CPU_V6 && CONFIG_AEABI)
> already provide lock-free hardware 64-bit ldrexd/strexd compare-exchange
> via arch_cmpxchg64_relaxed() in arch/arm/include/asm/cmpxchg.h and
> already select ARCH_HAVE_NMI_SAFE_CMPXCHG. Guarding with
> CPU_32v6K && !CPU_V6 && AEABI matches the exact inverse of
> CONFIG_GENERIC_ATOMIC64 in arch/arm/Kconfig.
>
> Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
> CPU_32v6K && !CPU_V6 && AEABI so SLUB enables __CMPXCHG_DOUBLE and
> native NMI-safe kmalloc_nolock().
>
> struct page size impact (measured on ARMv7 multi_v7_defconfig):
> - CONFIG_MEMCG=3Dn, CONFIG_SLAB_OBJ_EXT=3Dn: sizeof(struct page) stays
>   32 bytes (already 8-byte aligned; 0 bytes overhead).
> - CONFIG_MEMCG=3Dy or CONFIG_SLAB_OBJ_EXT=3Dy: sizeof(struct page) grows
>   from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).
>
> Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
> CONFIG_SLUB_KUNIT_TEST=3Dy: slub_test passes (9 passed, 0 failed, 3
> skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
> kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
> Compile-tested mm/slub.o across ARMv7 (ARM, Thumb-2, UP, with/without
> CONFIG_MEMCG), ARMv5 (multi_v5_defconfig), and OABI (assabet_defconfig).
>
> Fixes: 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local stor=
age")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

[Severity: Low]
Should the Fixes tag point to af92793e52c3 ("slab: Introduce
kmalloc_nolock() and kfree_nolock().") instead of 5063e7758899 ("bpf: Use
kmalloc_nolock() universally in local storage")?

The __CMPXCHG_DOUBLE check that makes __kmalloc_nolock_noprof() return
NULL on 32-bit ARM came from that slab commit, and BPF callers first hit
it in 5fb750e8a9ae ("bpf: Replace bpf_map_kmalloc_node() with
kmalloc_nolock() to allocate bpf_async_cb structures.").

Citing the much later local-storage commit causes stable backport
tracking to skip earlier stable trees that already carry those commits,
leaving kmalloc_nolock() broken on 32-bit ARM there.

Also, the first paragraph credits that commit with switching all four
local storage types, whereas task and cgroup storage were already moved
in f484f4a3e058 ("bpf: Replace bpf memory allocator with kmalloc_nolock()
in local storage").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222001419.2966=
196-1-weihsu@google.com?part=3D1
