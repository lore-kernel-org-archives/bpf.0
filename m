Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530597;
	b=YtTYBgIB/H9uNpI7KLyWJOzojQqEcijb3iFWHfXqkL1JTN/W+ipKhwuedSdshXHA/s9e
	 mqmzQmC842+fisUFXfJ8EbGNH4aRdkGH+5Iji+VDMbaNASpYdO5aAaNmtddfnoM78uYNm
	 F6GPwQ4eWlH4sjOLRBLAQnKA7VSWUpj3Gk4u9RYKx6MGDsQmdRKE474RI1unXotu3Omqk
	 VhUD0SG0wyUC8ql96xrnBB1o3ZjaCWQZONkeh8Vst/nQ1esHaNzkqaM7Ha16eDhHLs9Cp
	 Bx6s18z34pOxTEfRs0Z9Yadoi+R+ylBbaRBc7/PKajtXpnMj9baR45hwtCBBsOPTrNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530597;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=7COFmCV7GkAD/DYs8jJE5/4ZiINkrKv2SCof2KQ4mVc=;
	b=epp9ler3YaMLAb+3uM0hn8h89o/LyNCAiFHtwBUGcTuyHXfnbfWGNz+rV7gmyPTovCDS
	 EZOZzccokhk0bwzkpB5C/yatMjMHY9H9nn+VqzGQHRX1kTM997mztK+P0ILlN9klZLhG7
	 XT9InNFzxk5mn0DkbBH6R9h0MRGxJE4gfzjbUL1btM6rCX58M2DsjsJVr6diiiKJa1eFw
	 /lA9nqZmWOi2BHpxgtOBSL+cZbwQ+S3zbPqy4xxLezuv9YYwWo4J9r0Lr75s5lE/knLsv
	 zx//6Li5yxN4+lYzjv8fogKDdswozNoX0Am7aDlCbUAfxXmOSnmKDtSoMJodAk0CDzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqjT7Rpv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53379606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqjT7Rpv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C0901F000D9;
	Thu, 17 Dec 2026 18:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530597;
	bh=7COFmCV7GkAD/DYs8jJE5/4ZiINkrKv2SCof2KQ4mVc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GqjT7RpvBX56TA6plw5n8RQHn54USY6w7JjPfu/lvEmRw0j7qTQ+EIuNVks45ZhKL
	 VfDF+QaseuPl7qxb/P5rh4kJSsMDMSpOOCSfSpSmwRp9pikisM5HoRp4os9D5z+UAA
	 2BYCJ+gsqXy+/xPiwBmeIWoyVsL8OajFAiGdg/7YdykvjH0eiFqdGiRZUErp9d8Ujs
	 jbbvDMCgRuMjTiolw0K6whSWmOYM1vxw6RPCf3to2lf8ufaRdFXcylFnAwZlTljG5y
	 sXaTSkECk07hH0mEKKn/iaurMUDOZ/hHnDNOL/Y3qMYb06rBULBJ5/jYYTsKbMMaYB
	 9ptSoKYNp0LBQ==
Content-Type: multipart/mixed; boundary="===============3259917304724231110=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <054be11f4e37d5359712ce53d24ea2c70328b197ddd103d027794185e6d9d585@mail.kernel.org>
In-Reply-To: <ef55bf6ec5f37e22358f783e2a45131f2bef423b.1797527076.git.memxor@gmail.com>
References: <ef55bf6ec5f37e22358f783e2a45131f2bef423b.1797527076.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 30/36] bpf: Add bpf_typed_arena_alloc_pages() and bpf_typed_arena_free_pages()
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 18:03:15 +0000 (UTC)

--===============3259917304724231110==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Add bpf_typed_arena_alloc_pages() and bpf_typed_arena_free_pages()

TL;DR: bpf_typed_arena_free_pages() silently frees nothing when the range runs
past the end, unlike bpf_arena_free_pages(), which clamps; the comment and
commit message claim they match.

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c

[ ... ]

> +/*
> + * Free the chunks that @page_cnt pages cover from the start of the chunk that
> + * holds @ptr__ign, an address in a typed arena of @p__map. The free worker
> + * frees them, see typed_claim_range(). Like bpf_arena_free_pages(), ignore any
> + * other address or a range past the end, and do nothing if there is no memory
> + * to queue the request.
> + */
> +__bpf_kfunc void bpf_typed_arena_free_pages(void *p__map, void *ptr__ign, u32 page_cnt)
> +{
> +	unsigned long count, addr = (unsigned long)ptr__ign;
> +	struct mem_cgroup *old_memcg, *new_memcg;
> +	struct arena_free_span *span;
> +	struct typed_region *r;
> +
> +	r = typed_region_of(p__map, ptr__ign);
> +	if (!r)
> +		return;
> +	count = typed_chunk_count(r, addr, page_cnt);
> +	if (!count)
> +		return;

Is it accurate to say that bpf_arena_free_pages() ignores a range past the
end?  arena_free_pages() clamps the range to the end of the arena and frees
the part that fits:

    uaddr_end = min(arena->user_vm_end, full_uaddr + (page_cnt << PAGE_SHIFT));
    if (full_uaddr >= uaddr_end)
        return;
    page_cnt = (uaddr_end - full_uaddr) >> PAGE_SHIFT;

The typed version drops the whole request when the range runs past the end,
because typed_chunk_count() returns 0:

    if (!pages || off >= bpf_typed_arena_size(&r->ta) ||
        count > typed_nr_chunks(r) - (off >> r->ta.chunk_shift))
        return 0;

bpf_typed_arena_free_pages() then returns without queueing anything, so a
free whose page count runs past the last chunk releases none of the
allocated chunks it covers, and no error is reported.

The commit message repeats the comparison ("Like bpf_arena_free_pages(), it
returns nothing, and does nothing ... for a range past the end").  Should
the comment and changelog say the two kfuncs differ here, or should the
typed free clamp the count the way arena_free_pages() does?

> +	bpf_map_memcg_enter(p__map, &old_memcg, &new_memcg);
> +	span = kmalloc_nolock(sizeof(*span), __GFP_ACCOUNT, NUMA_NO_NODE);

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50113659715
--===============3259917304724231110==--
