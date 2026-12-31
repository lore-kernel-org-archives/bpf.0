Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719566;
	b=YqxQHOFrFkGS3guJcPLzYxAKDa3Q8s9kyeQdUXzIZFNYG46t4TxWuzdHuinnQSMtiStt
	 ++/jNihd5jk8nt84ayjUliC1jnYBnVPDY0CPv5xrdg+dnOW30tL7g3PBrEXF2wBuHM7D+
	 JcTjKxQ31v0kNlR7+sO66meBH4b3cn+nX7YPr0s7+2QdQxF9sviX2CylE0AOxIA4Zkjzc
	 7kArpUELF3VOpPFtRCXg5jcyuMHoi0mO+jJuxnx/YwvXU44iVylb3x1KJDDKs4hhG7LJf
	 IEJTXDXQEMEOugkILlX/l/xnXuVyfRGXb2YyA3KN4F9p0+K91wOAynQ3URgalzZgiYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719566;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hEHDpJrLMLgfSzTtk3DLxjFMQJIsD5agJjr/f2A//BE=;
	b=qIyOs1KKpAlf+DojvPCtvn+HZ2Zpcjmj/aT5jqK+rtwcUqFiH2HVQtP3hwuprnVPG/4j
	 rGDcBU/hbavoIUdfbBc5Rxl6jULqrjdpTGQc/bBsTK9i9SpvDJX1oCWX8W6uubNPROQSk
	 lDJxk5cHIaLYX95nlL3bMj2ce+XW7wgRMbh7nPHNf7gfrkrWLy4CWazkpB7Qt8A58/E2V
	 pDOTHxtf/V5Xt9ZS2rufhdsoPOnfk12CmJMbFutzmkkLzNb34FSd+tqnbHKLqVDf1hjz/
	 mzjUHnO7vC8p4EEjPnH99t0UyTc2FbxvwUzSLgGefsb7sbL4O0jNFp05jDLWlVW97xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcKuCs+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2261606A31F;
	Thu, 31 Dec 2026 12:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcKuCs+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B46D1F000DB;
	Thu, 31 Dec 2026 12:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798719566;
	bh=hEHDpJrLMLgfSzTtk3DLxjFMQJIsD5agJjr/f2A//BE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EcKuCs+x8LN+tbMzBCRZrWbIkiyxSr4ixb4LZnc83gnNaeIYD4jroGdYxIhA+3Zcu
	 /g2dEB7f2Wy44/qvtnk5AUvQu+Fb92Ho062OROBrPYNBLqAq8lPeZjAwBqAqqFH5oX
	 PQ79rJ+xhf/Z5W0Z+ye2NOBRyjMfr81XOb4iL6xds+bXxxlqs+w2rE/yzj7aCHEHp4
	 SlB1wZgkQ/gAzM09wW2Sm5PwzFlDzTpZO7a6McQLj/hBGl9aX+7m+WMVwI00fgcjQz
	 KiPsZ/RKubC3J2W5fAFCOEZMO29dJFd9ZZViljHRTP6waOXh6/5XVoPwGWxGJUtWaJ
	 3L9DjBqNNZ4rQ==
Date: Thu, 31 Dec 2026 12:19:24 +0000
From: Harry Yoo <harry@kernel.org>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
Message-ID: <azZDQfz06_GdF76s@kernel.org>
References: <20261222001419.2966196-1-weihsu@google.com>
 <20261222231206.482365-1-weihsu@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222231206.482365-1-weihsu@google.com>

On Tue, Dec 22, 2026 at 11:12:06PM +0000, Wei-chung Hsu wrote:
> Commit af92793e52c3 ("slab: Introduce kmalloc_nolock() and
> kfree_nolock().") introduced lockless slab allocation backed by 64-bit
> freelist cmpxchg. BPF subsequently adopted kmalloc_nolock() for
> bpf_timer and bpf_wq allocations in commit 5fb750e8a9ae ("bpf: Replace
> bpf_map_kmalloc_node() with kmalloc_nolock() to allocate bpf_async_cb
> structures."), for task and cgroup local storage in commit f484f4a3e058
> ("bpf: Replace bpf memory allocator with kmalloc_nolock() in local
> storage"), and for socket and inode local storage in commit 5063e7758899
> ("bpf: Use kmalloc_nolock() universally in local storage").
> 
> On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
> both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
> enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
> unconditionally returns NULL on non-debug caches. That breaks
> kmalloc_nolock() callers (including BPF local storage, bpf_timer,
> bpf_wq, and BPF program streams) on 32-bit ARM.

Just commenting on the underlying problem, for context.

There are a couple of different problems involved here.

First, kmalloc_nolock() is currently not supported on architectures
without double-width compare-and-swap (or LL/SC) operations.

On 32-bit ARM, yeah, adding support for system_has_cmpxchg64() would
fix that. On architecture that truely lacks such an atomic
operation, I think we could loosen the restriction as demonstrated in
https://lore.kernel.org/linux-mm/1315d145-49ee-412f-ad91-0f6c61c4c2c9@kxxt.dev
(Sorry. This fell through the cracks).

Second, kmalloc_nolock() is never menat to provide reliable memory
allocation. That said, even always-returning-NULL kmalloc_nolock()
should not _break_ anything, but the reality is harsh I guess.

Third, kmalloc() should be used instead of kmalloc_nolock() when we
know it is safe.
https://lore.kernel.org/linux-mm/CABFh=a6izEGZiQP=d2KC9AWBVPzq7HGeachEZ9L4jxtOuUNCbw@mail.gmail.com

> ARMv6K and ARMv7-A (!CONFIG_GENERIC_ATOMIC64, i.e., CPU_32v6K && !CPU_V6
> && !CPU_V7M && AEABI) already provide lock-free hardware 64-bit
> ldrexd/strexd compare-exchange via arch_cmpxchg64_relaxed() in
> arch/arm/include/asm/cmpxchg.h and already select
> ARCH_HAVE_NMI_SAFE_CMPXCHG.
> 
> Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
> !CONFIG_GENERIC_ATOMIC64 (matching arch/arm/include/asm/atomic.h) so
> SLUB enables __CMPXCHG_DOUBLE and native NMI-safe kmalloc_nolock().
> 
> struct page size impact (measured on ARMv7 multi_v7_defconfig):
> - CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
>   32 bytes (already 8-byte aligned; 0 bytes overhead).
> - CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
>   from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).
> 
> Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
> CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
> skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
> kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
> Verified Kconfig and compile-tested mm/slub.o across ARMv7 (ARM,
> Thumb-2, UP, with/without CONFIG_MEMCG), ARMv6K (bcm2835_defconfig),
> ARMv5 (multi_v5_defconfig), ARMv7-M (stm32_defconfig), and OABI
> (assabet_defconfig).
> 
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

-- 
Cheers,
Harry / Hyeonggon
