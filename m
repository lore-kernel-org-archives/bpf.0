Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988151;
	b=XKaYJGJZ2mbfTdYK+FyfmT9K1strj5uOg5+ABNj6JBrYdR3Hmv1i4dC9Q05HbGjsRAiC
	 aSS69BBiS8AJ8GRCbjxIGDFRKahaQF1pBE3+SrhjeRBPXhAdt7DmzGeqWAbRECKktiv8m
	 WNF2PtZkxH9ysJQjULZsUv9tR1ufHMlZEsgeXT21UYRmT8kz1HP5m5vp/uwuLwPCrwgGR
	 qzLQCWTM3O/ZW5XS8kbFgsMSKNEk7jEHYyCj8clbK/65W36mT1L99h+ZXCgtECwdRRiPR
	 Ll4MVoQ4+N+bt/UZvK/9pxi7I9UIgvgLqRlQo5Bhshg9N2eAQt/BH6/xDq6d3K884iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988151;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=bvXQvAxcgIeambxbYvzxfrRC2qwgDx9BAS7yZVCXGw4=;
	b=5AATW19CEKY8wmXtLNzk8eqKVE6mpqz00rOPkOq+ekBuDOrVRIBkn+txQ1cq9dxXZZTq
	 D5CC8idmzmTZVpZKPGHz1pl3nMDGCEDUOXpwKuq+WZYjRku2e+WRFYgUtJEt4o79t2VJU
	 bAY/tCrDUxGJlHnVWPmXzSF0LfIzUUjoRv6bqLyDTQqp9B9SYucJd0hJTkrGtf/6FhybM
	 9vzurI5vHaEmbuSbE+3U8X8NnUkRW6WboayEP9LbeT51va9iGy/wVKj03SV7cImwcX4ca
	 +SFp5ARytik06ENYvSRj9cmrchQQK849740hFDv94URkhNgDofBnv0VgzUHpZy77EHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FU6HjYO2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94052606A31A;
	Wed, 23 Dec 2026 01:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FU6HjYO2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15EC91F000D9;
	Wed, 23 Dec 2026 01:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988151;
	bh=bvXQvAxcgIeambxbYvzxfrRC2qwgDx9BAS7yZVCXGw4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=FU6HjYO22XAyUYu+nkVHUAEzFHuJqaGfqTvxAek3+bNiZnDR7SlDRnC/FxltK/VMY
	 agdyOJuJsrkLsktEBTE6aVHaHSigrgLp8CJAmj8Cpk9LGD5G/8QHHu1bbwL7QkwfHp
	 g2yahtIo6fN2Ekw17Sdb199RJ8MvnMo2pSnIbv2bfaI1G4MHtQMRfYBw9G2lAJTnuh
	 EctxBxLohEcLCaa107l/7RplY6EzrbZ6MMWVgAqaLtwplFv0ONvoy0hf/Qj3DkJHgF
	 WlnOnYjTwgCb7IoAwZC9XMD5nz0IzU+lwr7rg0WQIaUAAOBya2NCQoS+9fwpgpdcnh
	 qUqBENLOu866g==
Content-Type: multipart/mixed; boundary="===============6101101385890930005=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <dcfe723c2acafe056d7b888aed09bc0dc09f27da0d3fc725102df3e0e77f00df@mail.kernel.org>
In-Reply-To: <20261217155756.3506853-6-surenb@google.com>
References: <20261217155756.3506853-6-surenb@google.com>
Subject: Re: [PATCH v2 5/5] mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers
From: bot+bpf-ci@kernel.org
To: surenb@google.com,akpm@linux-foundation.org
Cc: david@kernel.org,ljs@kernel.org,liam@infradead.org,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,jannh@google.com,rppt@kernel.org,mhocko@suse.com,hanchuanhua802@gmail.com,baohua@kernel.org,wangzicheng@honor.com,ast@kernel.org,song@kernel.org,jolsa@kernel.org,ihor.solodrai@linux.dev,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,yonghong.song@linux.dev,emil@etsalapatis.com,brauner@kernel.org,jack@suse.cz,adobriyan@gmail.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,surenb@google.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,linux-fsdevel@vger.kernel.org,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 01:09:07 +0000 (UTC)

--===============6101101385890930005==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

TL;DR: Design question, not a bug: vma_read_context_trylock() still duplicates
vma_start_read_unlocked() and keeps the mmap_locked fallback, though v2 review
agreed to share a helper and drop it. Was that meant to be included?

> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c

[ ... ]

> +struct vm_area_struct *
> +vma_read_context_trylock(struct vma_read_context *context,
> +		unsigned long address)
> +{
> +	struct mm_struct *mm = context->mm;
> +	struct vm_area_struct *vma;
> +
> +	VM_WARN_ON_ONCE(context->locked_vma || context->mmap_locked);
> +
> +	/* Fast path: the VMA read lock, without touching the mmap lock. */
> +	vma = lock_vma_under_rcu(mm, address);
> +	if (vma) {
> +		context->locked_vma = vma;
> +		return vma;
> +	}
> +
> +	if (!mmap_read_trylock(mm))
> +		return NULL;
> +
> +	vma = vma_lookup(mm, address);
> +	if (!vma) {
> +		mmap_read_unlock(mm);
> +		return NULL;
> +	}
> +
> +	/*
> +	 * Trade the mmap lock for the VMA read lock if we can. This cannot be
> +	 * done without VMA locks or if the VMA has too many readers, in which
> +	 * case the mmap lock is what keeps the VMA stable for the caller.
> +	 */
> +	if (vma_start_read_locked(vma)) {
> +		mmap_read_unlock(mm);
> +		context->locked_vma = vma;
> +	} else {
> +		context->mmap_locked = true;
> +	}
> +
> +	return vma;
> +}

This isn't a bug, but in the v2 discussion Lorenzo Stoakes pointed out that
vma_read_context_trylock() is very close to vma_start_read_unlocked():

  This is so close to what vma_start_read_unlocked() does that it'd be nice
  to avoid the duplication. ... Then this simplifies to
  'vma_start_read_unlocked() but with a try lock' ... And also you can just
  eliminate the mmap_locked stuff altogether, since you're _never_ holding
  the mmap lock.

The suggestion was to fail when the VMA cannot be read-locked, as is already
done for mmap lock contention, and to factor out a shared
__vma_start_read_unlocked(mm, address, try_lock) helper.

That was agreed to for the next revision, but this version still open-codes
the lookup and locking sequence and still keeps the mmap_locked fallback in
vma_read_context_trylock().

Was this change meant to be picked up here?

---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51210123307
--===============6101101385890930005==--
