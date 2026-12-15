Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339299;
	b=kKKvi0qRBWAi44ozucV/T9bnsYZBBCHXfh9LoCfL4g0XPO/Oam0nTAkgYMNLDP9IuzLp
	 PNkr+oSsJku50lQU015S87W6RS4WyEMLYjC3z9jBJvnuIB7bXS7m21U0lTe/ma5Dj9F7u
	 612pmgp7KT1zWcso8Hoi+L/zPCHhPcW6XzpPICR7YIhaevh16+a2eutIqAAlGjemqEdTb
	 JBm8LRnodqe9JfLlqXN647F7smkUiVDRCoHbjz/jBHgeDH+PDhiNfqHk0DLjbibFHdQ6u
	 EkaL4DlYeHLFp8UvigXvwKZDHXPqCosIYk6yFjDhB2KMNeBb+i8OcE9HsKUkf1GGdIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kqJNAiJDuQo1wV6GtnI8apa76VkjEWpq9aPwURZeSNY=;
	b=akNbOolyJPoCU4k8/w4qOPmZdQf90df8i6RIQ2sm1jKm6MjzaA6xk6qbfb4aOo/34BFd
	 R9JDFdP/yn809f3BIQT1Knoo1H9ePQe91GqUSe5EBqX6MueCqx9CMujk4JNVe+9u/ookQ
	 ravmy7YkguInT4bB1UqMiTRAPsXi1EmHHLM0m+mfe+ubNGT02l7sISKOmBYpB0lHpg9qD
	 eWG7iN42Qe+Ii0nJTnKqC9L9qtMC2MN7Vb8nU6rX/mS7kRkALiibiFKAVXcHqUobrq0Y5
	 cW4ROzzlnbFBInuwOaQb9OXD4GH++pzMlsgX3kA+89heHD+ty5Dl7ezzqnAsU4X3VKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoYhAGHf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7577606A31D;
	Tue, 15 Dec 2026 12:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoYhAGHf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB051F00936;
	Tue, 15 Dec 2026 12:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339298;
	bh=kqJNAiJDuQo1wV6GtnI8apa76VkjEWpq9aPwURZeSNY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eoYhAGHfjZ9avCIelh4rB+heZpWb3zwY0XGKSCJy+8pp/pkng36FKfkPjt1/V9K9u
	 DAb/kjaeuBeNUzpJL/BcuSLI+gmWn4tMSW8fbkKu3NZfm5KQJgYj7ZVIPtE2+72UxP
	 QNo1wfCRb4JbyQCIEP2Vbp1c5WCtEEofuz9VeJn/pM8wfjVAVMCy1SVCtoPe96vJr2
	 nI2sRJLymsM9cmWlLDxCMbwyXcR9zQXPzn6/J1uFMCS9JNe5WYzF74VGOkFJjqq4s8
	 h/KhnSvkiqng0RSAZ78wVCGm90qg0kNpZMQaukWG36Kfj3gZhofNLvzFV1J+CRlhNI
	 4K5Vv1NNtR50Q==
Date: Tue, 15 Dec 2026 12:54:50 +0000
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
Subject: Re: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
Message-ID: <ayE141yVBHzTEt52@gremlin>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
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
In-Reply-To: <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>

On Mon, Dec 14, 2026 at 07:38:21PM +0100, Christian Brauner wrote:
> might_fault() takes mmap_lock for lockdep and so does everything else
> that may fault in user memory, e.g., gup. And whoever waits for

I think 'takes mmap_lock for lockdep' isn't really quite accurate, and you
_really_ have to mention VMA locks here, as it's what most modern systems are
using for userland page faults now.

might_fault() -> __might_fault() does:

	if (current->mm)
		might_lock_read(&current->mm->mmap_lock);

Which all the userland faulting should call ahead of taking _either_ the VMA
lock or mmap lock.

And slow GUP fallback for GUP-fast in gup_fast_fallback() does:

	if (!(gup_flags & FOLL_FAST_ONLY))
		might_lock_read(&current->mm->mmap_lock);

So really just needs clarifying that the mmap_lock covers both cases :)

Actually VMA locks do some lockdep stuff themselves, but the read locks are
all trylocks (and the canonical way of ENSURING a VMA read lock is to take
an mmap read lock first then drop it after acquiring the VMA lock, and VMA
write locks require mmap write lock, so I think the VMA lock-specific
lockdep stuff can be left alone here.

> mmap_lock may wait for as long as a page fault of another task takes.
>
> Give mmap_lock LD_WAIT_FAULT as its wait type. Lockdep now complains
> when mmap_lock is taken or might_fault() is called under a lock that
> was marked with lockdep_set_nofault().
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  kernel/fork.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 8b108ed37152..4ddea7118c6e 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -1083,6 +1083,8 @@ static void mm_init_uprobes_state(struct mm_struct *mm)
>  static void mmap_init_lock(struct mm_struct *mm)
>  {
>  	init_rwsem(&mm->mmap_lock);
> +	/* Waiting for mmap_lock can take as long as a page fault. */
> +	lockdep_set_wait_type(&mm->mmap_lock, LD_WAIT_FAULT);
>  	mm_lock_seqcount_init(mm);
>  	rcuwait_init(&mm->vma_writer_wait);
>  }
>
> --
> 2.53.0
>
>

--
Cheers, Lorenzo
