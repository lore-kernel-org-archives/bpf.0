Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205241;
	b=qEiuxMvESx5vJWwpCsMY/Z1FV1kz02zdTDm/3LotyDouDntfwTXlZ74aPCOuZ2EeoQc2
	 87LiBKeuOgxPEWNKfoyufDw3w9XTuALA5lzhsDQeAbTPgr7AeCAmWL2QNhG1KoM/zc8Wd
	 uHNFjsrsJTdopt1LMOixbh71E8uk6zeOEu48RQKDA8KrbwZszjs2zjPpQK2HiU84iT94a
	 IY4a7avzAro2T9Iiakp7nQTFYwXNlWSivIHMqcSJU2sxgykel33m3UP4mEsZ/C0sBl+L0
	 B62Pm1o2960NxE/SHDae46gL5uWVKz0X1Nw3QFDkThhQoWnO1h87FTYw3u6VQn0X90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205241;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=5DetWRRsP3oRpAH3HSQIdhxF0PrmSejjFw0yceVPxvc=;
	b=EklqJQXkwfk3aEgV6NJ4rFx4QZFnFhlqVRjUEyE/yLnrk3TVsObvpSOv+fs6kSzNZKwO
	 qD+frzlqst90h4srqVdIymzTW+ca0xycoLb+3hSE6CPQeFMShgLNadg6O5RsXXyAhhbn5
	 Ye2fDhbsxGGzScQdt9+beiO7r79EWLAGcav4JZytK01k9VwqRjky+hAUpaxbIE4P5aqjT
	 upZ6BQHnIE7gdRxDpBc8rsj5U0H97O2TRwlReMlJvfw4hS0h3zY4KR9bLijryjSG0zwYA
	 dUE8p8sjfG5BvLpB7tEgZI6BM3Mg1fCJOnv1VBZApP7FRJZSypvFTlKTyQlCLBjyfeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="egNOOLs/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A4A606A31D;
	Sun, 13 Dec 2026 23:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egNOOLs/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F411F00936;
	Sun, 13 Dec 2026 23:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205241;
	bh=5DetWRRsP3oRpAH3HSQIdhxF0PrmSejjFw0yceVPxvc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=egNOOLs/B8l6hAOGPGD8J0JPL0dI0+QtJtduP/lwExi2DkaiO6XHXAbPFJ1ikenJy
	 rbVVOgh3Wb1vtc5I+c9bDw5uu1W5wJYtq7F5ZdpGOKhS9idAkdDrcrWH4yLpE9LGJA
	 Wlf+d6maYnHq4/O0s5XY6zRS0LtK+EnRGkD4THgQueRriaVqyfOoE9vjaXO1MLeSGL
	 p7eF8P2YMnAhPOcX/E13tOupDNG93RvHa+b+c9Kw2cw+J3C7LTZC3Ie1yghUia2bl+
	 WKLPLrwlPqv4IJ4XM3LqsGZ2L8mXJ9lCJ0EHHoLdJFH0ZtURwmN+aifK1gccYJZ8oD
	 SuaTnTYUCpkrQ==
Content-Type: multipart/mixed; boundary="===============3353697960469347247=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <4d6a390eb5e98eaceea808c1e968a369c843fb39a8907cb1a04fae4ca0e2e1e1@mail.kernel.org>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-2-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-2-9d0de5194925@enzoventuri.com>
Subject: Re: [PATCH 2/4] mm/vmalloc: use shared shadow for sparse areas
From: bot+bpf-ci@kernel.org
To: rx@enzoventuri.com,ryabinin.a.a@gmail.com,glider@google.com,andreyknvl@gmail.com,dvyukov@google.com,vincenzo.frascino@arm.com,akpm@linux-foundation.org,corbet@lwn.net,rdunlap@infradead.org,urezki@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org
Cc: kasan-dev@googlegroups.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,rx@enzoventuri.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 23:40:37 +0000 (UTC)

--===============3353697960469347247==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vmalloc: use shared shadow for sparse areas

TL;DR: Commit message only: it should open with the problem (large sparse
reservations' KASAN shadow cost), drop the function-by-function walkthrough,
and explain the eligibility mask and why the shared page is read-only.

> mm/vmalloc: use shared shadow for sparse areas
>
> Use reservation-private shared KASAN shadow pages for externally backed
> VM_SPARSE reservations without adding a public vmalloc flag or modifying
> existing sparse callers (BPF arenas and s390 ultravisor variable
> storage).
> Restrict eligibility to VM_SPARSE reservations that exclude VM_ALLOC,
> VM_MAP, VM_IOREMAP, VM_DMA_COHERENT, VM_KASAN, VM_FLUSH_RESET_PERMS, and
> VM_MAP_PUT_PAGES. Reservations that require per-subrange shadow updates
> (such as VM_SPARSE | VM_ALLOC) retain ordinary writable shadow.
> Track installed shared backing with an internal VMAP_KASAN_SHARED bit
> (0x4) in vmap_area->flags, outside VMAP_FLAGS_MASK and below the encoded
> vmap_node ID, published under vn->busy.lock so fallback to ordinary
> shadow remains unambiguous across activation, removal, and purge. Reuse
> struct vmap_area's state-dependent union without growing the object
> (72 B object_size, 104 B slab_size, 39 objs_per_slab): subtree_max_size
> in the free tree, vm in the busy tree, and kasan_shared_shadow on the
> lazy and purge lists.
> In remove_vm_area(), after unlinking va from the busy tree, store the
> page returned by kasan_poison_vmalloc_shared() in
> va->kasan_shared_shadow. In purge_vmap_node(), release that owner
> reference inside the existing purge_list loop after
> kasan_release_vmalloc_node() clears the alias PTEs and flushes shadow
> TLBs.
> On x86-64 Generic KASAN (page_owner=on), private leaf shadow per 4 GiB
> BPF arena drops from 131,106 pages (512.1 MiB) to 2 pages (8 KiB).
>
> Signed-off-by: Enzo Venturi <rx@enzoventuri.com>

this isn't a bug, but could the changelog open with the problem being
solved?

The cost for large VM_SPARSE reservations only shows up as a measurement in
the last paragraph:

> On x86-64 Generic KASAN (page_owner=on), private leaf shadow per 4 GiB
> BPF arena drops from 131,106 pages (512.1 MiB) to 2 pages (8 KiB).

while the middle of the message walks through which function stores and
releases the page:

> In remove_vm_area(), after unlinking va from the busy tree, store the
> page returned by kasan_poison_vmalloc_shared() in
> va->kasan_shared_shadow. In purge_vmap_node(), release that owner
> reference inside the existing purge_list loop after
> kasan_release_vmalloc_node() clears the alias PTEs and flushes shadow
> TLBs.

Could the remove_vm_area()/purge_vmap_node() walk-through be replaced with
the reasons behind the eligibility mask?

For example, the message never says why the shared page has to be
read-only, or why VM_FLUSH_RESET_PERMS and VM_MAP_PUT_PAGES make a
reservation ineligible.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49177752880
--===============3353697960469347247==--
