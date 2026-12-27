Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338916;
	b=0m811RgQa8rtlbuXSH5nGaeVJ05H2sftDhjYUQKLx3vuP4dQp9JVifo5SbXTlg0me2BW
	 b1Von+IJI5k9bU335F18khtol7e0JGLiz5RW/1SF0W2DMGj42QQIF+f7TnceW9cMnuqvN
	 ftL0D6ZDqJ+7OrXVYOu0pctqVulN+U0vjQwgvQv12Y3xtO/ydQIy93JAjVYC7SdTyol0R
	 sFMD1lBNj/H6jLiuTgI7g804o+FhRHSFVXa88QtW1ab4+BBUd7hdEWLBCfBnEJiXI+liS
	 AsPSlCRJnRzanX3ZFkxAk40Eg62lndddrfEvCvshEldd3Mj/Qb2R0poIVBtxWnpvzhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338916;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Ttz5Meuqlr2MVOawahlThMqpd+sVrWfNmoB4AcW1Vu4=;
	b=zrvS5HA6kFNonpZMuYMotWY+XFnQycokp3zn3CTCOoTVAJQld52R+SBaFu7aLDcLocYw
	 RTueE5+40R4MdoREdz/QuVeodWTMfjFb5WacEl66dPOzmP+qDcRp37thNbmSZAMYE0r5x
	 hlozUA05FjFeP9XTgB1mPQltLt4A/Fou8pNEPu1wjI3Zu4jUaNRfWrAr3cYUO01twLHpg
	 GiwOkCNUyYZCcs4GZ85e12cpxhBL1EnPJl4QuKVe/Yel/hMFA3+/spDmmxuQbm6phNeuD
	 UnKGfNkpEP2e7a/vLAB90aaadnwMzdKUMMUUygmtwY9PDug9Wre6X8kenpdFS6KvWBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0mATFzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2831C606A32A;
	Sun, 27 Dec 2026 02:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0mATFzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 737771F000DA;
	Sun, 27 Dec 2026 02:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338915;
	bh=Ttz5Meuqlr2MVOawahlThMqpd+sVrWfNmoB4AcW1Vu4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=C0mATFzjCPWBGQMJp4LLeJL5am12qfowCi55TwbafSCfGA4qvfla2N37UVV3c75fU
	 HNZAmy83lqwV8ezLsEdcZhAa8Zcw5A7xshQVsPaZq8s1aUN7xZGlFWcqY/Rgrd6Z/j
	 WrVchG3KrUpZXtHOuekeVuKYj2GUiodnaKdDZg1e7Dpvma8C7PG2xnZBg/eSdVxaVv
	 Y1De1G8E6BNq6NMPfVulVjYshTS+0CKl7MYeCbyEHjuNhwf8bvL/+wAWckg7/LX74P
	 3hj067hLJ3BgeI+GCjSFxNSUt+rUP5hUCxn27sUNmFkywI0afz38ECcyyatZEsI1Wo
	 0wF9sjSgMvf4w==
Content-Type: multipart/mixed; boundary="===============2564820463876873386=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <f820af78d8d220fd5b3f665f6b2b0bd27dd1202575fc50a6284ad69e7136162c@mail.kernel.org>
In-Reply-To: <20261227014533.2705394-5-surenb@google.com>
References: <20261227014533.2705394-5-surenb@google.com>
Subject: Re: [PATCH v3 4/6] mm/vma: add trylock_next_vma() for iterating without mmap_lock
From: bot+bpf-ci@kernel.org
To: surenb@google.com,akpm@linux-foundation.org
Cc: david@kernel.org,ljs@kernel.org,liam@infradead.org,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,jannh@google.com,rppt@kernel.org,mhocko@suse.com,hanchuanhua802@gmail.com,baohua@kernel.org,wangzicheng@honor.com,ast@kernel.org,song@kernel.org,jolsa@kernel.org,ihor.solodrai@linux.dev,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,yonghong.song@linux.dev,emil@etsalapatis.com,brauner@kernel.org,jack@suse.cz,adobriyan@gmail.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,surenb@google.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,linux-fsdevel@vger.kernel.org,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 27 Dec 2026 02:35:11 +0000 (UTC)

--===============2564820463876873386==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vma: add trylock_next_vma() for iterating without mmap_lock

TL;DR: Commit message only: the closing "subsequent fixes" sentence describes
revision history and implies the benchmark wasn't run on the committed code.
No code issues raised.

> The BPF task_vma iterator cannot use lock_next_vma() because it can
> be called from contexts which must not sleep and which might have
> interrupted a holder of the mmap lock, so it cannot fall back to that
> lock.
> bpf_iter_task_vma_find_next() therefore reimplements the lookup without
> the fallback, by walking the VMA tree under RCU, remembering the bounds of
> the VMA it found and then looking it up again by address with
> lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does not
> hold a lock on, has to step by PAGE_SIZE when those turn out to be stale,
> and has none of the checks lock_next_vma() performs to avoid missing
> VMAs when the address space is modified concurrently.
> Provide trylock_next_vma(), which is lock_next_vma() without
> the fallback. It never drops the RCU read lock. To avoid ERR_PTR()
> returns, have both trylock_next_vma() and lock_next_vma() return an int
> error code (0 on success) and pass the read-locked VMA back via an output
> parameter (updating lock_next_vma() callers in fs/proc/task_mmu.c).
> Where lock_next_vma() would take the mmap lock, trylock_next_vma()
> returns an error instead:
> - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
>   iterator left at that VMA so that the caller can skip it using the
>   new vma_rcu_iter_last_end();
> - -EAGAIN if the VMA tree changed during the lookup (leaving the slot
>   or locked VMA at or behind from_addr, or potentially skipping an
>   earlier VMA, checked via vma_outside_or_skipped()) and it should be
>   repeated;
> - -EOPNOTSUPP if VMA locks are not available (!CONFIG_MMU).
> lock_next_vma() is now a wrapper around it which adds the mmap lock
> fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
> is now called before the RCU read lock is dropped when falling back,
> rather than after. This is safe, vma_start_read() does the same
> (calls vma_refcount_put()) on its own error paths.
> Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
> it cannot lock, but now takes the end of the skipped VMA from the VMA
> tree instead of from the unlocked VMA, and retries the lookup instead of
> returning a VMA when one might have been missed. Also return NULL in
> bpf_iter_task_vma_find_next() when data->next_addr exceeds ULONG_MAX, so
> 32-bit kernels do not truncate the u64 address to unsigned long and wrap
> into lower-address VMAs after removing the prior 64-bit comparison.
> Chuanhua Han timed the lookup and locking in bpf_iter_task_vma_find_next()
> before and after this patch with a debugfs benchmark over a task with
> one-page VMAs (the worst case), running both versions back to back in one
> kernel. On an Intel Core i7-14700 (turbo on, pinned to a P-core), median
> of 24 runs over 8 boots [min-max]:
>   VMAs   before               after                change
>   50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
>   5023   344 us [342-346]     199 us [197-200]    -42%
>   523    31 us [30-31]        17 us [17-18]      -45%
> With turbo off, the change is -41% to -44%, and BPF task_vma selftests
> passed during testing. Subsequent fixes for the -EBUSY/-EOVERFLOW
> lookup-validation path and the 32-bit ULONG_MAX guard do not change the
> uncontended 64-bit fast path and should not affect these benchmarked
> numbers, so they are kept.
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

This isn't a bug, but the last sentence of the changelog describes the
revision history of the patch:

> Subsequent fixes for the -EBUSY/-EOVERFLOW
> lookup-validation path and the 32-bit ULONG_MAX guard do not change the
> uncontended 64-bit fast path and should not affect these benchmarked
> numbers, so they are kept.

Once applied, "subsequent fixes" has nothing to refer to in git history, and
the sentence also says the numbers in the table were not measured on the
code being committed.

Could the note about "subsequent fixes" move below the --- line, or could
the benchmark be re-run on this version so the changelog only describes the
committed code?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52041955563
--===============2564820463876873386==--
