Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338909;
	b=yk9hoSWRcwRD1rp33ndCUU6b7JazrAQvwm+qgbi/YV5quR/Mgy+JfB27gue3gVjoM1yc
	 gxrH5E+D4jXgfxpLaIANnNcmBbITvf1WA7gSvHvZSJWqTfmmgoa4DtKuOh3JByE1KQnkW
	 ms9QdCJNbV4A2Jr1R+qTI7QN4gFmF8M+dLqv39lpi7eQ/JiwQPDVEsvxOXeJTds+lUd46
	 nfpImEebNj4pz7+aNurNtVlH3mkPtzKBwOif94IT5zmB8lB5q2zPVwy60O7WMfdtldmIT
	 MPpweA/MCYjrjBPsebUzaB4XSvHr++lJ9BdS/7o5wJgVuWvkp4le/lV70f13BXtNsew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338909;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=o1ybT1S3ZL+xBvHfvzEnRJ0exp4wbU5Yl6UenyZgQ8k=;
	b=vX8ev3pBQHT4nwaXSIMeCRwAhzWMm6Bq54HRf8mZ4KFCKFSunvvijsyYVdCQGTwHhmoj
	 E26T74hnftYsqVxs6zfi/0CSzaqBv9fCz2dkmoCa8YqQQJmXFgttdodUlLf8kb4IjwldK
	 jvc1aJNFZ1yjM6yHlGUKEJdpStGNVS4ojrq9IpPuN8N8AnnSPMg/nx4olr09ZDWlcy/rJ
	 WQ0eWO9r98/+qynZdnGRk7iatVf1OWMdq1k6f0yPcDlyB5js1u324XXNUrME5/n02YWM4
	 QQTrcb9H74V/ulhvNk/PeYD/CN9XzoldBj6YNb9mYKfgg7Povr9leZC16uwn9BeVJsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfDD3eX4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC215606A31A;
	Sun, 27 Dec 2026 02:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfDD3eX4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8301F000DA;
	Sun, 27 Dec 2026 02:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338909;
	bh=o1ybT1S3ZL+xBvHfvzEnRJ0exp4wbU5Yl6UenyZgQ8k=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=OfDD3eX4TdPeb8VNi57kYL/94mwXIxXXWIjaT71GJ5evCnn3r9EW9HTpHwvNMUyB2
	 d9O1v7E0FJaSu0yLllmlpmRD7+QAHPyPIooBJPpMj/wRgeIfTZzfMF3lGsLsmtunRC
	 7i+OILpXfy87SPOF/hyPv/sD0Ho6SrKfvuYdmvZ5nQiE43mF0OwEKN3pgi8TWMyhv5
	 SS1xraOiILsIACn7yZCwUKoqEOiDgZv7sepO62iqpFJh4RgWU0+qCC4nP6jOwTXqm1
	 ysoq5zUYrr5X80bng23exnDH29GdOXsNr3ZOiYv1pXs4N/UJ6dBBX3UWzPCZNLMyG6
	 +o2b/RnXMkCNw==
Content-Type: multipart/mixed; boundary="===============0288350351501767214=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <92503398b263dd92e342cbcf2e00c98fbcfe4ffb32e933a2013c2c86e54d0d8d@mail.kernel.org>
In-Reply-To: <20261227014533.2705394-7-surenb@google.com>
References: <20261227014533.2705394-7-surenb@google.com>
Subject: Re: [PATCH v3 6/6] mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers
From: bot+bpf-ci@kernel.org
To: surenb@google.com,akpm@linux-foundation.org
Cc: david@kernel.org,ljs@kernel.org,liam@infradead.org,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,jannh@google.com,rppt@kernel.org,mhocko@suse.com,hanchuanhua802@gmail.com,baohua@kernel.org,wangzicheng@honor.com,ast@kernel.org,song@kernel.org,jolsa@kernel.org,ihor.solodrai@linux.dev,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,yonghong.song@linux.dev,emil@etsalapatis.com,brauner@kernel.org,jack@suse.cz,adobriyan@gmail.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,surenb@google.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,linux-fsdevel@vger.kernel.org,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 27 Dec 2026 02:35:05 +0000 (UTC)

--===============0288350351501767214==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

TL;DR: Commit message and kernel-doc claim procfs uses vma_read_context_init()
throughout, but fs/proc/task_nommu.c still sets lock_ctx.mm by hand. It works
only because priv is zeroed; consider using the init helper or narrowing the
message.

>     Use the new API in both places. The stack map code loses its private
>     locking helpers. procfs drops its private locking context and helpers
>     and uses the new context API throughout.

[ ... ]

> diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> --- a/include/linux/mmap_lock.h
> +++ b/include/linux/mmap_lock.h

[ ... ]

> +/**
> + * struct vma_read_context - A VMA stabilised by whichever lock could be obtained.
> + * @mm: The address space the VMA belongs to. Set via vma_read_context_init().

[ ... ]

> + * A context must be initialised via vma_read_context_init() before use.
> + * vma_read_context_unlock() releases whichever lock is held.
> + */
> +struct vma_read_context {

The commit message says procfs "uses the new context API throughout", and
this kernel-doc says a context must be initialised via
vma_read_context_init() before use.

Is that true for every user of the struct? proc_maps_private::lock_ctx is
now a struct vma_read_context for both procfs backends, but
fs/proc/task_nommu.c is unchanged and still sets the field by hand without
calling vma_read_context_init():

    priv->inode = inode;
    priv->lock_ctx.mm = proc_mem_open(inode, PTRACE_MODE_READ);
    if (IS_ERR_OR_NULL(priv->lock_ctx.mm)) {

m_start(), m_stop() and map_release() in task_nommu.c also read
priv->lock_ctx.mm directly and take mmap_read_lock_killable() themselves
rather than going through the context.

This only works because __seq_open_private() zeroes priv, so locked_vma and
mmap_locked start out NULL/false, and because nommu never calls the context
lock helpers.

Could maps_open() in task_nommu.c use vma_read_context_init(), or could the
commit message be narrowed to fs/proc/task_mmu.c?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52041955563
--===============0288350351501767214==--
