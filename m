Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936231;
	b=Diy+cz9RpZKZEbdMw5xCKD33JPW8Y1Tzs3RogY2il7mMtAqH7nKaEU3U4fOiD/nyQdfW
	 rntjyWxpXQpZknqksNtSPBAKZJ4AGNTz9N0dsFZ+8L1UkxOY9YnVlTgm2ULn2Tj404jn6
	 +Wk5KS4aFdaPjB/JNadzR3/gL78s8eO4Zxp9Stw9Qpan3kUtwvikD7KQRWWnsnheQ8lk/
	 uGJnvLRmr0jzYWGBq9q4NSART+7F6LAUUMPXKvaOcjuB6TqgIs8V5GKWzBnPLZCSlaAc6
	 DJmbPPnWUgdg4QvwkOhxAFkweii5FwhR7eKOeSXiUc4eN0VGGbDGf9325FD6ZMi/wdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936231;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=De6PNj+6QkvV/YkYbBXvvs9pnZFz8zD8NSTWzUD9moI=;
	b=4H39s4OAWSE9K8JUhRrkHBactMCV+oCB6KUq0LP3VZmeXXgWFlywxfDGnzUqAKdAwjph
	 58MVb4GTJrop7dSmq5N+cgCZqAd04ZVnZwezMirNijrXchjVCjKaGZj9WRJcxhcrtoKii
	 1c3u+ktA39aiTydPUHXzLMbwRTWQ05lhCj7+mChQVuMhEuUgBcM9GypWB28/s1B6FjKQ1
	 yPOLqK9EERjH+EwY7nd6KRjfFyR+FNi9MBn6r5yQxJTiYXGtjcMoYXxrjysSy1cQwg7Si
	 YSYgE0ghJx86avpbhsas/UodD/r90T9MY6wR7XVRdeXGIqth9JGAfqiDPZuE+gWb11A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBrx1FtO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA67606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBrx1FtO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DD61F0092B;
	Thu, 10 Dec 2026 20:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936230;
	bh=De6PNj+6QkvV/YkYbBXvvs9pnZFz8zD8NSTWzUD9moI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=QBrx1FtOhyXmnlRS/zJTdUZUi3zUq3kmxItLHk+hpMw2d+PLOuWNlF4awV8ulf2r7
	 vwitzvbiad9dZ4ml/W4sEpeDHTSQqa9/dwMOz+XxtFbbIX6jUY71/Uc8QCcA8/gSXB
	 5EUs3PtR55YmF79AGlIo3APK3aeJKs3X8FyDWYwpyOqurxK0q8CKr5yQYaxbQjXKpl
	 LLNUJjAGKjBp6rJE1beHxjOuQ4im0rLLWlgbdiji8O6HED6KjhY/yrUivWuEPFZsa0
	 t0BzOLR485OvY/5B1o2ZSqx9PvsAl+A49J74IAtcPIrh5ILzNcIDudK9lZ/bfQWmou
	 8+vImEkpSgRIA==
Content-Type: multipart/mixed; boundary="===============7010966226105646921=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c2ea0b2cb3b261ca3e55a243aa4adf87f026e9d6476c92535743fcfe155c993a@mail.kernel.org>
In-Reply-To: <20261210201239.334816-1-mehmetozkal12@gmail.com>
References: <20261210201239.334816-1-mehmetozkal12@gmail.com>
Subject: Re: [PATCH bpf-next] libbpf: Ignore integer names in bpf_core_types_match()
From: bot+bpf-ci@kernel.org
To: mehmetozkal12@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 10 Dec 2026 20:57:09 +0000 (UTC)

--===============7010966226105646921==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Ignore integer names in bpf_core_types_match()

TL;DR: Ignoring integer names in CO-RE type matching may still fail for char,
which is signed in BPF but unsigned in the kernel (e.g. sb_mount 'const char
*'); duplicates Haowen's earlier patch.

> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
> index b54227faf670..8f32c026df10 100644
> --- a/tools/lib/bpf/relo_core.c
> +++ b/tools/lib/bpf/relo_core.c

[ ... ]

> @@ -1588,8 +1588,13 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
>  	/* While the name check happens after typedefs are skipped, root-level
>  	 * typedefs would still be name-matched as that's the contract with
>  	 * callers.
> +	 *
> +	 * Integer names are not compared: compilers spell the same type
> +	 * differently (e.g., "unsigned short" vs "short unsigned int"), and
> +	 * integers match by size and signedness, as checked below.
>  	 */
> -	if (!bpf_core_names_match(local_btf, local_t->name_off, targ_btf, targ_t->name_off))
> +	if (!btf_is_int(local_t) &&
> +	    !bpf_core_names_match(local_btf, local_t->name_off, targ_btf, targ_t->name_off))
>  		return 0;

Alexei Starovoitov replied on the list that the same fix was already sent
by Haowen ("libbpf: Ignore integer type names in CO-RE type matching") and
that it has the same problem: char is signed in BPF programs but unsigned
in the kernel, so LSM hooks with 'const char *' arguments, such as
sb_mount, still do not match because the size/signedness check fails.

He asked to continue in Haowen's thread.  Does this version address the
char signedness case, for example for sb_mount's 'const char *' arguments?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48640834411
--===============7010966226105646921==--
