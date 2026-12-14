Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252107;
	b=RgzuWvr8wcUGoc1GOK1EYG4Q0u4tWlGi0Wolq5XVxOQ8Mbaxc1JBjyghnEUOVD2hwOtW
	 wEvXNb/JQb/SEMuelbjKSfGgDJ4grfurB5SJnag0DsEv7T4ynIX151HsuTP8C+DZuXd/r
	 rPK7hBVXGgXVtImAn+emYmlirJrYlAwosZEicu9njbJtzb6NUkyzWknTV2ZKRwrIMrtf8
	 u3uEeqwgZZuG2lNGXG/01pc1HRvI89FM818vBR4frtnbkGbqHDy+l85wOaTWsOGYEVMjq
	 H+RFuF9gf89PYuMVgvpzqw8ub6FNphkeh95xFc0+rjXayNmIt8IsHTT/d/1ONk1ydCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252107;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MIUv2WSBPKEQ7SnQg4ie8P/TtmUhnGIr4u8XP6WbGHQ=;
	b=2IbinBxdqybUaeC7XslisrLH4sGyOfdtRNYIxHGxSCzIaKCyIOtlFfEvE+tiCgXSxqcd
	 Adr+fi39DAWLxSrWx7hcHovibkOfdRukCdi9w/LuyGyTs7GNPrjLgiiT1w2EeGHlpHS7U
	 k2AX7tlvPnbkk4t8JmFUuhGmgrvyKy04DjeQS8/J65pNc03vMi8A7XgAGwpAtrcRGx+9P
	 8PJz/mZqQaVA1fuaWRZTB2+xGh2U7oFOQ0QwDs9cxwNqqsNY+Lk+EKV3l2tNgGl73N6nd
	 rB0OzW75QUeP2PCTdUmaTowvRaGfNe730zDzF+Qjg8ZFiMyPnzcq3xvkaJXNMrgbqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXSTDedL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06C9606A31D;
	Mon, 14 Dec 2026 12:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXSTDedL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801B61F00936;
	Mon, 14 Dec 2026 12:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797252106;
	bh=MIUv2WSBPKEQ7SnQg4ie8P/TtmUhnGIr4u8XP6WbGHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WXSTDedLYjb5b2B8tVJFpCP3p0+Q7+0VHhx5Gx+LBYAShioasLZ1SywRJfSnz6doq
	 RoviTy8dBSNNw0ko5L6CagqrOt6qeZTWjO2W+rtZ5Sj+eUG9KNX5hDz8DQxfdILlmt
	 VVU6hV4qLRzcIYTViVEYtMpQtFlENHKfYFLNIOPRwroJ9BmZVaXGNeiS3eVn0r7Eql
	 18+QN29OKtDXVL1hxivDvEYg5geYW8wUGlnAHZiutMmGsagwovSuDWATrfOy6sIWow
	 j3YPMU2ABk/kbC09WVsBBcUbLO5PYNVlfm+b/nr+7yzfWg6vET1swqmRnEmrLju+ho
	 I56b6d6DI5Uqw==
Date: Mon, 14 Dec 2026 12:41:36 +0000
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
Subject: Re: [PATCH 1/4] mm/vma: do not drop the RCU read lock in
 vma_start_read()
Message-ID: <ax_iNXG7NLCezZ9v@gremlin>
References: <20261214022125.150073-1-surenb@google.com>
 <20261214022125.150073-2-surenb@google.com>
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
In-Reply-To: <20261214022125.150073-2-surenb@google.com>

On Sun, Dec 13, 2026 at 06:21:22PM -0800, Suren Baghdasaryan wrote:
> vma_start_read() must be called with the RCU read lock held, but it
> releases that lock if it fails to lock the VMA. Callers therefore
> have to track whether they are still inside an RCU read-side critical
> section depending on the return value, and the two callers compensate
> in different ways: lock_vma_under_rcu() drops the RCU lock only on
> success, while lock_next_vma() has to re-acquire it before retrying a
> detached VMA.
>
> The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
> vma_start_read() to drop RCU lock on failure") because mmdrop() had to be
> called outside of the RCU read-side critical section. In the current
> code, the mm is dropped via mmdrop_async(), so this is no longer needed.
>
> Make vma_start_read() always keep the RCU read lock locked. This makes
> the locking simpler. Simplify its users.
>
> No functional change intended.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

LGTM, so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/mmap_lock.c | 49 ++++++++++++++++++-------------------------------
>  1 file changed, 18 insertions(+), 31 deletions(-)
>
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index cadd85b304ea..e2651ebfd689 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -220,8 +220,7 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
>   * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
>   * detached.
>   *
> - * IMPORTANT: RCU lock must be held upon entering the function, but upon error
> - *            IT IS RELEASED. The caller must handle this correctly.
> + * The RCU read lock must be held by the caller.
>   */
>  static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  					     struct vm_area_struct *vma)
> @@ -241,10 +240,8 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	 */
>  	vma_seq = READ_ONCE(vma->vm_lock_seq);
>  	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
> -	if (vma_seqcount_is_write_locked(vma_seq, mm_seq)) {
> -		vma = NULL;
> -		goto err;
> -	}
> +	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
> +		return NULL;
>
>  	/*
>  	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
> @@ -257,8 +254,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
>  							      VM_REFCNT_LIMIT))) {
>  		/* return EAGAIN if vma got detached from under us */
> -		vma = oldcnt ? NULL : ERR_PTR(-EAGAIN);
> -		goto err;
> +		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
>  	}
>
>  	__vma_lockdep_acquire_read(vma);
> @@ -288,14 +284,9 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
>  	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
>  		vma_refcount_put(vma);
> -		vma = NULL;
> -		goto err;
> +		return NULL;
>  	}
>
> -	return vma;
> -err:
> -	rcu_read_unlock();
> -
>  	return vma;
>  err_unstable:
>  	/*
> @@ -309,7 +300,6 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
>  	mmgrab(other_mm);
>  	vma_refcount_put(vma);
>  	mmdrop_async(other_mm);
> -	rcu_read_unlock();
>
>  	return NULL;
>  }
> @@ -328,14 +318,13 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  	if (!IS_ENABLED(CONFIG_MMU))
>  		return NULL;
>  retry:
> +	/* RCU is only required for the lookup and the lock attempt. */
>  	rcu_read_lock();
>  	vma = mas_walk(&mas);
> -	if (!vma) {
> -		rcu_read_unlock();
> -		goto inval;
> -	}
> +	if (vma)
> +		vma = vma_start_read(mm, vma);
> +	rcu_read_unlock();
>
> -	vma = vma_start_read(mm, vma);
>  	if (IS_ERR_OR_NULL(vma)) {
>  		/* Check if the VMA got isolated after we found it */
>  		if (PTR_ERR(vma) == -EAGAIN) {
> @@ -345,18 +334,18 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
>  			goto retry;
>  		}
>
> -		/* Failed to lock the VMA */
> +		/* No VMA at this address, or we failed to lock it */
>  		goto inval;
>  	}
> +
>  	/*
>  	 * At this point, we have a stable reference to a VMA: The VMA is
>  	 * locked and we know it hasn't already been isolated.
>  	 * From here on, we can access the VMA without worrying about which
>  	 * fields are accessible for RCU readers.
> +	 *
> +	 * Check if the vma we locked is the right one.
>  	 */
> -	rcu_read_unlock();
> -
> -	/* Check if the vma we locked is the right one. */
>  	if (unlikely(address < vma->vm_start || address >= vma->vm_end)) {
>  		vma_end_read(vma);
>  		goto inval;
> @@ -473,7 +462,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
>  			return NULL;
>
> -		rcu_read_unlock();
>  		goto fallback;
>  	}
>
> @@ -486,7 +474,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  		 */
>  		if (PTR_ERR(vma) == -EAGAIN) {
>  			/* reset to search from the last address */
> -			rcu_read_lock();
>  			vma_iter_set(vmi, from_addr);
>  			goto retry;
>  		}
> @@ -496,7 +483,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>
>  	/* Verify the vma is not behind the last search position. */
>  	if (unlikely(from_addr >= vma->vm_end))
> -		goto fallback_unlock;
> +		goto fallback;
>
>  	/*
>  	 * vma can be ahead of the last search position but we need to verify
> @@ -506,14 +493,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
>  	 */
>  	if (from_addr < vma->vm_start &&
>  	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
> -		goto fallback_unlock;
> +		goto fallback;
>
>  	return vma;
>
> -fallback_unlock:
> -	rcu_read_unlock();
> -	vma_end_read(vma);
>  fallback:
> +	rcu_read_unlock();
> +	if (!IS_ERR_OR_NULL(vma))
> +		vma_end_read(vma);
>  	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
>  	rcu_read_lock();
>  	/* Reinitialize the iterator after re-entering rcu read section */
> --
> 2.56.1.987.g2ec0ab4260-goog
>

--
Cheers, Lorenzo
