Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605334;
	b=3BJd/1B5JRFv8Bd0ISAp1UWKp07qsvLHM6ZRVIA2rlHZJw5rBF/XaPJaZwzr7XxOVKN8
	 CO7zzDvJqvfT+CGKy353CN1WdiAEA72338dxSVoI2g7eWpFrHPQTiBOsoJVfs+uDQHmfy
	 L9dDm3LjUvKtHGAtag/U2W0QuDq+UozgEXnY6PrWq6X9GLxD4roLDv63jl/yciL+IvHaN
	 Stbf5h1CyOWhoseHY+RYtCOOmZ0yFJ/yiMz7TDLthJ9ASWzXAzTfhHh8I87leJBgXGE6f
	 7nO3MZZPnzU49HAXhbgWl8UWs2jgEi3tZM/DltMG9KqorlLML+XK2Js/I7EoVonsVcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605334;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=skPaCWo09Mm8ZuVGy6yM55v+e4L5BFThzLRca0aDzPs=;
	b=dwFAiA0u047Z9imIA0U0zdFJY+2hJKdSw7o6/N3ap4EaxL3AYAQOdUbApcNwXJin+yF9
	 OR9gA2+wCulyQfau8JShW3gaOBYbYa/xJw0bX/pJUx5n2gCO3x/WKMbJMkpCRt0yYHg5P
	 E8+169os8crlpQjRqbbtPDwtmurmmF77XGHze6Nw4dBMGv2NC1/aLsBTuyRp8LD0mDnA+
	 QkNDO2J/z2slR+SaHfMquVcbOf//ZD90PjzCbS8jIn94/WcXON4Fe1ZX/Z6rp8nWgLPQe
	 RiyPHwIZstxUVHq7JKG6TuNlaOFlbeyeiO21RwNFvNBzkrG0k1YtpK1tZNwh3kZNYNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIdZjhDF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D39606A32D;
	Fri, 18 Dec 2026 14:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIdZjhDF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8351F000DB;
	Fri, 18 Dec 2026 14:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605334;
	bh=skPaCWo09Mm8ZuVGy6yM55v+e4L5BFThzLRca0aDzPs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XIdZjhDF0p3bb0G+MdgX/5YeWgUHDQ5iex48RQNbzB7R0Z83BwutIPMPyUxcQznAU
	 5lDOiWQ6cnEaBjkCuBoZdzQ587e7BUSJKx7vERzW2ziuC4UTlb9v+CLFcBhQ1Rf1pU
	 70fj2yHMmKjfthqR1nUB90VPWGLjArgGL49scRK6C+KW+9k3lAR1jYnjV96PKE3dU/
	 4WlzZ5mEy+5DpUHCDYVHRh+SueowgjU/ilJkGF7zzZwLAjRXie01Dg6HDy53WcRxni
	 shLVkQtys47VNPaogRWKi/6ohQsHWr9nj6tCEilAi8PMMFc1RAya/I4HCTfy2eoOwo
	 G6AbVwopRyw8g==
Date: Fri, 18 Dec 2026 14:48:42 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev, 
	emil@etsalapatis.com, brauner@kernel.org, jack@suse.cz, adobriyan@gmail.com, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA
 locking APIs
Message-ID: <ayVHNPdWoUnB2ebI@gremlin>
References: <20261217155756.3506853-1-surenb@google.com>
 <20261217155756.3506853-4-surenb@google.com>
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
In-Reply-To: <20261217155756.3506853-4-surenb@google.com>

On Thu, Dec 17, 2026 at 07:57:54AM -0800, Suren Baghdasaryan wrote:
> Per-VMA locks are not used on !CONFIG_MMU: vma_mark_attached() and
> vma_start_write() are no-ops, so vma->vm_refcnt stays zero and
> vma->vm_lock_seq is never set. Several public VMA locking APIs do not
> handle !CONFIG_MMU explicitly:
>
> - vma_start_read_locked_nested() (and vma_start_read_locked()) attempts
>   to increment vma->vm_refcnt, which always fails on !CONFIG_MMU because
>   vm_refcnt is zero, rather than returning false up front.
>
> - vma_start_read_unlocked() falls back to taking mmap_read_lock(),
>   looking up the VMA, and calling vma_start_read_locked() only to always
>   return NULL on !CONFIG_MMU.
>
> - lock_next_vma() finds a VMA and calls vma_start_read(), which sees
>   vm_refcnt == 0 and returns -EAGAIN, causing lock_next_vma() to loop
>   indefinitely on !CONFIG_MMU.
>
> - vma_end_write_all() invokes __mm_reset_vma_seqcounts() on mm_lock_seq
>   wraparound even though vma->vm_lock_seq is never used on !CONFIG_MMU.
>
> Handle !CONFIG_MMU explicitly across these APIs:
>
> - Return false from vma_start_read_locked_nested() and NULL from
>   vma_start_read_unlocked() on !CONFIG_MMU.
> - Return ERR_PTR(-EOPNOTSUPP) from lock_next_vma() on !CONFIG_MMU.
> - Skip __mm_reset_vma_seqcounts() in vma_end_write_all() on !CONFIG_MMU.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

One small comment below about desired follow-up but LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  include/linux/mmap_lock.h | 21 +++++++++++++++------
>  mm/mmap_lock.c            |  9 +++++++--
>  2 files changed, 22 insertions(+), 8 deletions(-)
>
> diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> index e42f391a8ab7..8013e3d6dfa4 100644
> --- a/include/linux/mmap_lock.h
> +++ b/include/linux/mmap_lock.h
> @@ -244,15 +244,20 @@ static inline void vma_refcount_put(struct vm_area_struct *vma)
>   * This functionality is used to obtain vma read lock and drop the mmap read lock.
>   *
>   * VMA can't be detached while we are holding mmap lock, therefore in practice this
> - * function can fail only when there are so many readers that vm_refcnt overflows.
> - * The failure case is very unlikely and is already annotated as such internally.
> + * function can fail only on !CONFIG_MMU or when there are so many readers that
> + * vm_refcnt overflows. The failure case is very unlikely and is already annotated
> + * as such internally.
>   *
> - * Returns true if the vma is now read-locked, false on vm_refcnt overflow.
> + * Returns true if the vma is now read-locked, false on !CONFIG_MMU or vm_refcnt
> + * overflow.
>   */
>  static inline bool vma_start_read_locked_nested(struct vm_area_struct *vma, int subclass)
>  {
>  	int oldcnt;
>
> +	if (!IS_ENABLED(CONFIG_MMU))
> +		return false;
> +
>  	mmap_assert_locked(vma->vm_mm);
>  	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
>  							      VM_REFCNT_LIMIT)))
> @@ -543,9 +548,10 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
>   * Locks next vma pointed by the iterator. Confirms the locked vma has not
>   * been modified and will retry under mmap_lock protection if modification
>   * was detected. Should be called from read RCU section.
> - * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if the
> - * process was interrupted or -EOVERFLOW if the VMA has too many readers, in
> - * which case the caller may fall back to using the mmap lock.
> + * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUPP on
> + * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if the VMA
> + * has too many readers, in which case the caller may fall back to using the
> + * mmap lock.
>   */
>  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  				     unsigned long from_addr);
> @@ -602,6 +608,9 @@ static inline void vma_end_write_all(struct mm_struct *mm)
>  	mmap_assert_write_locked(mm);
>  	mm_lock_seqcount_end(mm);
>
> +	if (!IS_ENABLED(CONFIG_MMU))
> +		return;
> +
>  	/*
>  	 * VMA seqcounts are not updated on unlock, so once the mm seqcount has
>  	 * wrapped, any VMA still carrying a sequence number from before the
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 785ebd909c18..af0f46fa7af3 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -386,14 +386,17 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>   * looked up, if a stronger guarantee is required, take an mmap_lock.
>   *
>   * Return: If a VMA exists which spans @address, return that VMA, read-locked.
> - * If no VMA is mapped there or, very unlikely, a reference count overflow
> - * occurred, return NULL.
> + * If no VMA is mapped there, VMA locks are unavailable (!CONFIG_MMU), or, very
> + * unlikely, a reference count overflow occurred, return NULL.
>   */
>  struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
>  					       unsigned long address)
>  {
>  	struct vm_area_struct *vma;
>
> +	if (!IS_ENABLED(CONFIG_MMU))
> +		return NULL;
> +
>  	/* Fast path: return stable VMA covering 'address': */
>  	vma = lock_vma_under_rcu(mm, address);
>  	if (vma)
> @@ -467,6 +470,8 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	int err;
>
>  	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> +	if (!IS_ENABLED(CONFIG_MMU))
> +		return ERR_PTR(-EOPNOTSUPP);

Again, would be nice to eliminate these things, but can be a follow up :)

>  retry:
>  	/* Only trust the iterator's position if the tree cannot have changed. */
>  	if (vma_rcu_iter_maybe_changed(rvmi)) {
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

--
Cheers, Lorenzo
