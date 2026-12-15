Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338589;
	b=EPP+bz0qSb3iSWzb3E1gztkwe5JT42NHLyuEFUSxdXLHxcLYZyprRXVo4PG9zMxol1yh
	 4HjwlQJKDcB+9IywwtEd0t9jGF9svgE+FjxuUJR+94xscGvqgBVGqQcWEoFFHlTpCJDfj
	 pPHpCImaQ30TjWAuJluBRKIbZTVvUHb7JjUR+jER+/mKPX6AJw5icxCCiP9EifMk648gc
	 fyO+wJAQylMEhsH991lPrHzG4Y7yBf0z3weGW2zka4HYlZYvURanxeJD8YpA1es+CyfAe
	 tqezp3msGeaZvZKw2wxKSdMm4mevT1yChIAcDb5vbbb/ue/MzU/3uSQdPGfcLqGtHNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338589;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sfNsPwpYo1s9ciXmF/Y1C1FK/AUDHE8HRdfnzGR64q4=;
	b=SmZjRiamn+osnnRXXzCsaKHacZXK4APsKSsw6GLptkGcKzpz2sPG9AI/MaCLDnmKKcLp
	 AgbAux9Ty83+ASFLce1q5TcXuMytHtV30GLd1h+gBME4ydExVqkE+TjfUL33KQeUD/J/e
	 dOlYwkbIPQlgtynmpxBhfdAU0HlxmdPkpPZrMRdwE5R/Z29oMl0ibE+vRRr9v1KWo9uZy
	 tEjxfmIrWuGFG6z8tuH6vm4U0mE2RgME3tB6FKpFUubFvSClJStoau+BtEGDEs5GtzGat
	 WdZ7G1tO76J9IV9YYcQjbTmZJTulg5Xlx6cx1u97SgP51t7JUxC861D54adO3fsBWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QLN/JC3V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD7C606A322;
	Tue, 15 Dec 2026 12:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLN/JC3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50A91F00936;
	Tue, 15 Dec 2026 12:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338589;
	bh=sfNsPwpYo1s9ciXmF/Y1C1FK/AUDHE8HRdfnzGR64q4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QLN/JC3VuvRzp1xAY7h2/Oj97bJ0QsOQ/zTm5QBeYcRumCYB9mqY5gAzltpILtUA/
	 qDp3n+uYT78yHnC+mDWEp4L80g7Oy3EGjmIYBzSrJfzjFsY7J02Wb8eWEK8iiXr9Ib
	 ZalBQJp3Rywd5Eit6AsNJab+xyHcXtE6clpTMnH83RGSt0Rq6hTfgdZfuTrcLkRfVf
	 Fdr92zpfFy3EbfE0HNOD/EH54uO4kUufnSDq+B4eOm4YhNkeGCPGXBshvJ3+TzrXUd
	 Nj0qvTniMMAh7PWVTkZOCIUI9SpqM7/MPieOKMYi0NugKRovTd8ePCy0lfUqleJDUb
	 Z30OQkmaJDlEA==
Date: Tue, 15 Dec 2026 12:43:00 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH RFC 05/10] mm: tell lockdep about page faults in kernel
 mode
Message-ID: <ayEwt50fJJelS42B@gremlin>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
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
In-Reply-To: <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>

On Mon, Dec 14, 2026 at 07:38:18PM +0100, Christian Brauner wrote:
> A page fault in kernel mode takes mmap_lock with mmap_read_trylock()
> and only sleeps on it when that fails. Lockdep doesn't record a
> dependency for a trylock. So it only learns that the locks of the
> faulting task are held across mmap_lock when the fault happens to race
> with a writer.
>
> Use might_lock_read() before the trylock. The fault may sleep on
> mmap_lock after all.

It's only really by convention that kernel-mode faults take the mmap lock
via get_mmap_lock_carefully() (though I don't imagine that's going to
change).

But if VMA locks were used this assumption would break, is worth saying so
in the commit msg in any case.

>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  mm/mmap_lock.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 83b7d3ded0dc..9cf9706c872b 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c

This file has listed maintainers who weren't cc'd :)

> @@ -536,6 +536,10 @@ EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
>
>  static inline bool get_mmap_lock_carefully(struct mm_struct *mm, struct pt_regs *regs)
>  {
> +	/* A fault in kernel mode sleeps on mmap_lock if the trylock fails. */

Only if there's an exception table entry.

> +	if (regs && !user_mode(regs))
> +		might_lock_read(&mm->mmap_lock);
> +

I think you should only do this if it's not a kernel bug i.e. only if
there's an exception table entry.

Because, otherwise, you get a confusing, spurious lockdep report ahead of
the oops every time that happens in a kernel with lockdep enabled.

Also obviously, you can't sleep in that situation:

>  	if (likely(mmap_read_trylock(mm)))
>  		return true;

	if (regs && !user_mode(regs)) {
		unsigned long ip = exception_ip(regs);
		if (!search_exception_tables(ip))
			return false;
	}

>
>
> --
> 2.53.0
>
>

--
Cheers, Lorenzo
