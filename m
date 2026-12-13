Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203561;
	b=cVNoa/i2TitPrcWFSZG8RTOy6v4SStlDdBzy7zzyaw+KjGBVTqPVy+XL+oJK4VSWWOUt
	 idaIJa0romBQNOwQssGzDe99JkmEGBYrFm4AP1iWgxSCIcCREd65YoGnca/uO6hIETA77
	 chxq4afCRjEf7qwEU2sYg1QThjmN5fsGWvmoLPpU3BGc9V3gpDKWDpqlCXagBwdnysvJf
	 IIwA5v2Rq/NYyMTV8KvrMVOmb/ywMKnr5iByXqUIW874rsftU1FDd0u7JJppR6KgAJLrs
	 xHu+NFYHjqW9n1LxyG8zT0UbCxKI4qHKTZDk6lW5PrgAhSaOyINBeTFVthQRXlqXMrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=70HGDkc5E8CKqU0np9wU3hLvi+q39nmNBGDdXA35YyQ=;
	b=wJDn1XFK/wqOp89u46T95vmpYhwBe5ZiCH851yeKfGQLExZC7oP/o6VHhh9Wpe3GBeji
	 U6MzkScNxtK//xqxjbxk9hIcuIHpEPW2+whOHbOPprdRKoz8++9Ls4tid9ymO+TuPngfV
	 bH9im5efT7LXgKoLiEde761SSfONopSgWezfm3w3C34DRTjpbEfyxG2TOLklPLYA/ppar
	 3q8O9/uN9pUu4BYFzvXpKHy755eqqG1iA+Leni5SilsxJf5OVcGwoFc6w1ECGXYFoXL2+
	 85utM4qkiffKCfHvxfWjQbD9L6TuB2FR9wXUkQ08ZFevaoaVp6IqaFvb4lOQxdm3ulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQ87LcwJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE31606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 23:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQ87LcwJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C6641F00936;
	Sun, 13 Dec 2026 23:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203560;
	bh=70HGDkc5E8CKqU0np9wU3hLvi+q39nmNBGDdXA35YyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dQ87LcwJu3kuzg7TZjtPCunGTuLh7TDU0eHToBhpmQH8CTC5I2mW/1qT2JU+RnvRf
	 uP67vF0mk7w2hIuh7HHAW21nYLLKDL/5OkTs9mHxDkK448jgqJ9GEXs7Nvpx+jyjsd
	 YMIjuvAQDJY4cxKBFjKjjhZPvvgGU1NRQwfnpHIWWOn0GPSieoq1LneJNrdLelpY6k
	 WP0K+gAg1S4Y6Xjm1aOd7GlgFxi6Scu1tA13D8MnyS4bZ7sRnb3Ij7f4sDWoVQeNo8
	 iY2c8/ehE6hl6LgZc9kfpTF0bFOke3hXyQ6pegKftjc4FK1PN92pzbGFjaVlIdKKgC
	 MBTsC0dooOWHg==
Message-ID: <sashiko-outbox-267415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] mm/vmalloc: use shared shadow for sparse areas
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
In-Reply-To: <20261213-kasan-sparse-shadow-v1-2-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
 <20261213-kasan-sparse-shadow-v1-2-9d0de5194925@enzoventuri.com>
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
Date: Sun, 13 Dec 2026 23:12:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/kasan: over-broad full-TLB flush in
  kasan_reap_stale_vmalloc_shadow()
--

commit 2191febfeb8be73041a033186d7dbd9f560087d3
Author: Enzo Venturi <rx@enzoventuri.com>

mm/vmalloc: use shared shadow for sparse areas

This commit wires eligible VM_SPARSE reservations into the shared KASAN
shadow path across allocation, unpoisoning, poisoning, and lazy purge,
tracking the shared state and backing page in struct vmap_area.

> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index a4c22c569b1de..aef9cc9923144 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c

[ ... ]

> @@ -2148,7 +2167,20 @@ static struct vmap_area *alloc_vmap_area(unsigned =
long size,
>  	BUG_ON(va->va_start < vstart);
>  	BUG_ON(va->va_end > vend);
> =20
> -	ret =3D kasan_populate_vmalloc(addr, size, gfp_mask);
> +	if (vm_eligible_kasan_shared(vm)) {
> +		bool shared =3D false;
> +
> +		ret =3D kasan_populate_vmalloc_shared(addr, size,
> +						    vm->requested_size,
> +						    gfp_mask, &shared);

[Severity: Low]
Can kasan_populate_vmalloc_shared() trigger a full-TLB shootdown across
all CPUs even when only a single stale shadow page is reaped?

When a 4 GiB BPF arena allocated via arena_map_alloc() overlaps even one
leftover boundary shadow page from a previously purged vmalloc area,
kasan_reap_stale_vmalloc_shadow() flushes the entire ~512 MiB interior
shadow range:

mm/kasan/shadow.c:kasan_reap_stale_vmalloc_shadow() {
    ...
	if (!reap.cleared)
		return;

	flush_tlb_kernel_range(shadow_start, shadow_end);
    ...
}

On x86-64, flushing 512 MiB exceeds tlb_single_page_flush_ceiling and
escalates in init_flush_tlb_info() to TLB_FLUSH_ALL, causing a
synchronous full-TLB wipe on all online CPUs during allocation.  Tracking
the cleared address bounds in struct vmalloc_reap_data would allow
flushing only the reaped shadow range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-kasan-spar=
se-shadow-v1-0-9d0de5194925@enzoventuri.com?part=3D2
