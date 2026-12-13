Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203820;
	b=haGd6O3JYO+yCfgmQJFOCCWrZVEOTXBvMCbC/gnjUXAa1zI4eLGTgpF2/C3rSJ3QFvzJ
	 V1ZJL8eGaiMx6rSGpaLsZL9re2EET0jOLxA5xdhwE1o4MksVNmzz18VKUs3yLQg6Xt0yT
	 h/BYhXlZIdD1qTZCgwtZL62pymmdvL4dsYy1X6Q9e8y/aSYEGKwURTtDgD3um12RPIpOF
	 zBl+8WoAqdVee0MqwAb35tp9Ytxc68gXAsliAPOQHbsYuPpKg/WGLou6UjSCofxtFI+yb
	 LuEfjnkQldtDKR00eNDMqgoi94ZCYc6z1YZlFkwMlLB9PO0rnANWzT1QkRSbTtJD0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Veu4iMJciHRfMY7aU+cjvsi+68QBFCLbrMLAM2NlkQ=;
	b=W0h1PeVo3BT4+5nGy8zD650nXezB52ky2bAKX7FOnEAdUPOdX+hQMsaFSM8iqonTGLnE
	 /+mgqsErffV4k11nXEHHVoBH+ZcTBPnzmv1GAM7BgXWDUux+mTx2a9qJE4CC1TidPm6FN
	 3Dxskyjt69DO0luNidUcsWkEZsFWtLGHo6J8ANLQIQYPe4U0NTzdfwOknc/QjcFfZ5M1+
	 pXHAN8Veun00WF8MCk92/Cu2/ILx/metufPuxqd8AKDa1+OVRKSDTqFbvjIZO1WMSTxw6
	 BfUUUTV27pwnZKkIGBn3v42dPJqq934Y13ws+XdGNwqj+vYAvXAqwLAx8KDGvw1utww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhItJZzH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C02606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 23:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhItJZzH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D79D1F00936;
	Sun, 13 Dec 2026 23:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203819;
	bh=6Veu4iMJciHRfMY7aU+cjvsi+68QBFCLbrMLAM2NlkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QhItJZzHqG8OIrDZIRfY1Vm6Simh2+w7Lz1ec0lLk3b2/vRHHEP/vdf7AQnEwBq25
	 oO+NIUZYyZW4vSmFc2EVLa9q5ip4+/WZYjsi+uUKEuctF15vflIWl5J8TCNdBqS1rz
	 DEQyLhEaVNEkipwDX8xNtopWd3DPzDpnCmfthtBtH5PJM0HiilooSxpu4rLm8gdPQQ
	 TG73KW3jycAxk7rlDLIYsMnoYxHzEjxhQJpjl0nUhxKEeWo2XOQg75WhCFwdYuGeMG
	 f/VnDzgyNQg9POFxzZNuhL2g3HVx94PXbyNzDuXN5EKULbHxDRrOjMgYvfCNkxb9Ms
	 myHG61rdcZ2vw==
Message-ID: <sashiko-outbox-267426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] kasan: support shared vmalloc shadow pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enzo Venturi" <rx@enzoventuri.com>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Alexander
 Potapenko" <glider@google.com>, "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Vincenzo Frascino" <vincenzo.frascino@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jonathan Corbet" <corbet@lwn.net>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261213-kasan-sparse-shadow-v1-1-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
 <20261213-kasan-sparse-shadow-v1-1-9d0de5194925@enzoventuri.com>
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
Date: Sun, 13 Dec 2026 23:16:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kasan: over-broad TLB flush in
  kasan_reap_stale_vmalloc_shadow()
- [Medium] kasan: unchunked PTE walks without cond_resched() in shared
  vmalloc shadow
--

commit 808c276c4f565b54caa2c5bb6a212ae0aa3608ec
Author: Enzo Venturi <rx@enzoventuri.com>

kasan: support shared vmalloc shadow pages

This commit adds Generic KASAN helpers to back the shadow-page-aligned
interior of a sparse vmalloc reservation with a single reference-counted
shadow page mapped read-only across its interior shadow PTEs.

> diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
> index d286e0a045437..d2781e5405913 100644
> --- a/mm/kasan/shadow.c
> +++ b/mm/kasan/shadow.c

[ ... ]

> +static void kasan_reap_stale_vmalloc_shadow(unsigned long shadow_start,
> +					    unsigned long shadow_end)
> +{
> +	struct vmalloc_reap_data reap =3D {
> +		.pages =3D LIST_HEAD_INIT(reap.pages),
> +	};
> +	struct page *page, *next;
> +
> +	apply_to_existing_page_range(&init_mm, shadow_start,
> +				     shadow_end - shadow_start,
> +				     kasan_depopulate_vmalloc_pte, &reap);
> +	if (!reap.cleared)
> +		return;
> +
> +	flush_tlb_kernel_range(shadow_start, shadow_end);

[Severity: Medium]
Should this flush only the reaped shadow PTEs rather than the entire
[shadow_start, shadow_end) range?

When a large sparse reservation such as a 4 GiB BPF arena reuses vmalloc
space from an unaligned allocation, kasan_release_vmalloc_node() leaves
boundary shadow PTEs mapped.

Reaping even one stale PTE then passes the full interior to
flush_tlb_kernel_range(), exceeding the single-page flush ceiling on x86
(33 pages) and arm64 and escalating to a full-system TLB flush.

Tracking the cleared bounds, or flushing individual reaped pages when few
PTEs are cleared, would avoid the shootdown.

[ ... ]

> +	kasan_reap_stale_vmalloc_shadow(sh_shared_start, sh_shared_end);
> +
> +	data.page =3D page;
> +	data.pte =3D pte_wrprotect(pfn_pte(page_to_pfn(page), PAGE_KERNEL));
> +	data.mapped_end =3D sh_shared_start;
> +
> +	flags =3D memalloc_apply_gfp_scope(gfp_mask);
> +	ret =3D apply_to_page_range(&init_mm, sh_shared_start,
> +				  sh_shared_end - sh_shared_start,
> +				  kasan_populate_vmalloc_shared_pte, &data);

[Severity: Medium]
Can these unchunked walks over [sh_shared_start, sh_shared_end) cause
scheduling latency spikes or softlockups under PREEMPT_NONE and
PREEMPT_VOLUNTARY?

Unlike __kasan_populate_vmalloc_do(), which processes 512-page batches with
might_alloc() between them, kasan_reap_stale_vmalloc_shadow(), this
apply_to_page_range() call, and the error rollback walk the full interior
without a cond_resched().

When PTE tables already exist in init_mm from earlier vmalloc ranges,
pte_alloc_kernel_track() skips __pte_alloc_kernel(), removing even
incidental might_alloc() preemption points.

For a 4 GiB BPF arena in arena_map_alloc(), the CPU runs 131,072 PTE checks
and then 131,072 try_get_page() and init_mm.page_table_lock acquisitions
without yielding, risking RCU stalls or softlockups.

Chunking these walks and calling cond_resched() between chunks when
gfpflags_allow_blocking(gfp_mask) is true would bound the non-preemptible
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-kasan-spar=
se-shadow-v1-0-9d0de5194925@enzoventuri.com?part=3D1
