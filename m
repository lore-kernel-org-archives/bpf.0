Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338904;
	b=oYUoQOflmMp+PIbPUQCAdg5QTkSCmRDfAagE9JvRiu+0OC6JR2Ol8UdsaO9Wd142uOp/
	 mMjO8f84e8n7Q3gV1roaDHs3OX/GkGHPqu092xUdRrShMp3j7i3uxV9QhOtIaoZJWLRxX
	 g0t38hyyPF+u42OK4fETNjlxUBdw54+1KI0Z1JpeG7NDXm/Tx95lu3ZOJLMqG1R86z+LU
	 qfq8oJDRKZ+uJyBvZEIHfHokcoVUJl+PvtuFVp6tIXzvdhp89MARoL69yte+NmgUJ91y4
	 D10hEJDnMhmScTDTWpmB8Qs4is6MIhTyGvR1htkbcDlYjsts8hkqsepbqlR1Bpm6BLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338904;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=wSt1cgsVzgy0MERMfZE7m5Jt9RY4c1Zo9Lxvxqz9hks=;
	b=rqurdS9813KNfAfdLPalirqs6fx6gKy7DTnJF2KvTJ9YDZGvm2DddiAc5hsHqXc41ikY
	 RRD/1OEuIVZI2ba7pQ+y412WCIN1lG9K5ODmKHd/g/uA6aPEBWoN2toA+z+AKXmKbiL66
	 GBqtzf7k8OBGZFIspEETiGWPHUzSRjtHZVbhqZWD9zMj6s71mMPXErZ1oQeBy4jbjyhNC
	 PdT8TZDknAYCLmuGtj9Yd4abrQj87NWBhgpeplKal7jIXZxC6BJFeqvCA1xgRoUgydYWV
	 iVeAZ5xk13S52e2tcSjMC+x/n08liyXW3mQS1Rp7XNDrIo0RSj30ZbKMEK0Bx1Imk9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sskj4ruw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AB1606A31A;
	Sun, 27 Dec 2026 02:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sskj4ruw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5661F000D9;
	Sun, 27 Dec 2026 02:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338903;
	bh=wSt1cgsVzgy0MERMfZE7m5Jt9RY4c1Zo9Lxvxqz9hks=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Sskj4ruwQsyYEaQj6mhPHg9x86NRWCf10RlxEH2NMfHtgsMdG8xHilQSYMniQrc0d
	 uBji/4Lumc44If/6CkEVTXMEY4swUhUG3j13FHNiCTz8DZORd5s4+br4j3DVhYIz0C
	 2z5b9HXRg3F1+Fgr+6mGGCS1bg4QNQxpt7kYCnWFh6GDdwrfQOSFTkWj0R7g+txB7r
	 nhjlRV5NzTSrkQ/O2qsfHwgd2VLhk3YEbIe5VEYI0ye/Pk0ZjuXdwO18lWuCYJQl+F
	 /59pp8KdhLd9FbcnyaX/yFNOgc7fqRHa6x2tTHH7ZaSbMsSwoZSmmllzOHCAlpr5hr
	 MKtCTyMl0EOQw==
Content-Type: multipart/mixed; boundary="===============7315274342346506069=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <8b5914058af23b0fb506785785cedc8a421c8bb27084a219564e94cb8e7f2223@mail.kernel.org>
In-Reply-To: <20261227014533.2705394-6-surenb@google.com>
References: <20261227014533.2705394-6-surenb@google.com>
Subject: Re: [PATCH v3 5/6] mm/vma: add end_addr parameter to trylock_next_vma() and lock_next_vma()
From: bot+bpf-ci@kernel.org
To: surenb@google.com,akpm@linux-foundation.org
Cc: david@kernel.org,ljs@kernel.org,liam@infradead.org,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,jannh@google.com,rppt@kernel.org,mhocko@suse.com,hanchuanhua802@gmail.com,baohua@kernel.org,wangzicheng@honor.com,ast@kernel.org,song@kernel.org,jolsa@kernel.org,ihor.solodrai@linux.dev,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,yonghong.song@linux.dev,emil@etsalapatis.com,brauner@kernel.org,jack@suse.cz,adobriyan@gmail.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,surenb@google.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,linux-fsdevel@vger.kernel.org,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 27 Dec 2026 02:34:59 +0000 (UTC)

--===============7315274342346506069==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vma: add end_addr parameter to trylock_next_vma() and lock_next_vma()

TL;DR: Commit message only: no caller in the series passes a bounded end_addr,
so the changelog could name the intended user and explain why the caller can't
apply the bound itself.

> mm/vma: add end_addr parameter to trylock_next_vma() and lock_next_vma()
>
> Add an exclusive end_addr parameter to trylock_next_vma() and
> lock_next_vma() so callers scanning a bounded range [from_addr, end_addr)
> do not acquire and immediately drop a VMA read lock on a VMA starting at
> or past end_addr.
> Return 0 with *locked_vma = NULL when from_addr >= end_addr, use
> vma_find() instead of vma_next(), bound vma_rcu_iter_may_have_skipped()
> to end_addr - 1, and return -EAGAIN if a concurrent modification leaves
> the located slot or locked VMA starting at or past end_addr.
> Update existing callers to pass ULONG_MAX for an unbounded search.
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

This isn't a bug, but could the changelog name the user that will pass a
bounded end_addr?

Every call site in this commit and in the following commit a8ffc50a6fe8
passes ULONG_MAX: get_next_vma() and query_vma_find_by_addr() in
fs/proc/task_mmu.c, bpf_iter_task_vma_find_next() in kernel/bpf/task_iter.c,
and the new vma_read_context_lock_next() callers.

That means the bounded paths (the from_addr >= end_addr early return and the
vma_start >= end_addr check in vma_outside_or_skipped()) are never exercised
in this series, so it is hard to tell from this patch alone why the bound is
needed.

The second paragraph also mostly restates the diff (vma_find() instead of
vma_next(), end_addr - 1, -EAGAIN).  Could it say why the bound cannot be
applied by the caller to the returned VMA instead?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52041955563
--===============7315274342346506069==--
