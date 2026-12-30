Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648462;
	b=ucU8ya530yY2DmScIiyCML2BqPigt2e3iLOqxUqRBqh1nnUM7aB0sgDQLsGIB3oHj8hY
	 ndG1QdkPAWXG7Sht/uQfmaO8Hm7m9ZxMywic1M3s/zOyjcG6nMrI9XhXOwiydYJFji/fc
	 YYaAfXbQQAJTkx5icqpOUp88efcUnv7agkoYVdG6e/xzYSS8VhXssnweFkQgKD3sLuY7o
	 hgvfntHW6rtT0DvUsY4qQ90d5RM1gvUy6NflXK3PZOqwf8wpRYveCDh5ebXRBVceEatJW
	 OvFeioIIgZ2wzbC1nSRR6EG6Kjmn+ZTeJ8238c0cg56pX327bNfy/whecUoanv7OUdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648462;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=wwX3cP2KirPsOI+2OtHs6VgxysyvJiH6MGNV/MOe/GU=;
	b=ly5oOwc+N5GxP0KreM5a5RDKk1zUZ4/U5hYAc7iWITn27XuXfuj8jlE5b0wO9xYY7TkB
	 87IDtzOlhjnWmqctlqG05ZbsoxIVc9rlRpFkT8DojBlCeQbgv8SdLc2HPVBpp8n+1WcPE
	 DvOaQ3kkkP1W6bw3oKM8soz1RYBE5mP+knYSPBW4pLp3g0a0xcmSfYI+9nk0apN8dF/A4
	 B5L4zuOa5DYRvislPqwbfBLp7mO6qvLh2TZEfaiRaqvapWAgcAnXfaalcfPOjkiz5cNUM
	 VPn5YnKMGD4d4vhdn4mD1bHG/bE9pvePbResJ+FuGlKgdATL9LE/4H+FDxP+2E2ybxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfQMeBq2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098DF606A687
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 16:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfQMeBq2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E47681F008B3;
	Wed, 30 Dec 2026 16:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648461;
	bh=wwX3cP2KirPsOI+2OtHs6VgxysyvJiH6MGNV/MOe/GU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ZfQMeBq2IwcwvBFz56a5M+mYbqKyJ6ZzEPufB6q7+pdBLv6qMKr+0X5TF4gBPSJOp
	 bwohg4E1SBHb99y6Q5h/sPuy04rddCLpwgJSt9LXIyKNfBTHxmd0XBb2827UiFEy44
	 LCeStpi6GUaF249eEwWcmYNKti/tOz+IWfLyHfRrcy9WhfzkThx5qfbz/G3Qh9CYeG
	 ky6aQJJx0s4x2jNJtmrs3kPoiY1bWmhtyVWXujJ2nB1uRSfCsOUV4Mk54B4I4INlAb
	 LRtUYmFCEEvfxq8+G6Yvl5yC9W/cC67bsSNMqJT9kjvGsuov59xD3HJs+u+9t/v4nN
	 etWyGR6HKSysg==
Content-Type: multipart/mixed; boundary="===============8690367451993754213=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <7ec5df9e4bd30faa8df20db20bdd9809f0b29cc4a57dc43130f86e490f20dc81@mail.kernel.org>
In-Reply-To: <d39ff622eaa10ada9bfb0a180e3a5ec6a97e4de5.1798645332.git.memxor@gmail.com>
References: <d39ff622eaa10ada9bfb0a180e3a5ec6a97e4de5.1798645332.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v3 02/10] bpf: Keep an overwritable ring buffer readable while it is overwritten
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: andrii@kernel.org,tamird@kernel.org,ast@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,kkd@meta.com,kernel-team@meta.com,xukuohai@huaweicloud.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 30 Dec 2026 16:34:19 +0000 (UTC)

--===============8690367451993754213==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Keep an overwritable ring buffer readable while it is overwritten

TL;DR: In overwrite mode, bpf_ringbuf_commit() may skip waking a poll()ing
consumer when a new record overwrites its position without starting at it, so
the consumer may sleep despite unread data.

> diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
> --- a/kernel/bpf/ringbuf.c
> +++ b/kernel/bpf/ringbuf.c

[ ... ]

> @@ -337,12 +337,20 @@ static u32 ringbuf_total_data_sz(const struct bpf_ringbuf *rb)
>  static __poll_t ringbuf_map_poll_kern(struct bpf_map *map, struct file *filp,
>  				      struct poll_table_struct *pts)
>  {
> -	struct bpf_ringbuf_map *rb_map;
> +	struct bpf_ringbuf *rb = container_of(map, struct bpf_ringbuf_map, map)->rb;
> +	unsigned long cons_pos, prod_pos;
>  
> -	rb_map = container_of(map, struct bpf_ringbuf_map, map);
> -	poll_wait(filp, &rb_map->rb->waitq, pts);
> +	poll_wait(filp, &rb->waitq, pts);
>  
> -	if (ringbuf_avail_data_sz(rb_map->rb))
> +	/*
> +	 * In overwrite mode ringbuf_avail_data_sz() can return 0 for a ring
> +	 * with unread records: a reservation can move overwrite_pos up to
> +	 * producer_pos before it updates producer_pos. Check if the consumer
> +	 * is behind the producer instead.
> +	 */
> +	cons_pos = smp_load_acquire(&rb->consumer_pos);
> +	prod_pos = smp_load_acquire(&rb->producer_pos);
> +	if (prod_pos != cons_pos)
>  		return EPOLLIN | EPOLLRDNORM;
>  	return 0;
>  }

The commit message says "bpf_ringbuf_commit() needs no change", but in
overwrite mode a new record can span the consumer position without
starting at it.

bpf_ringbuf_commit() only wakes the consumer in that case when the record
starts exactly at the consumer position:

	if (flags & BPF_RB_FORCE_WAKEUP)
		irq_work_queue(&rb->work);
	else if (cons_pos == rec_pos && !(flags & BPF_RB_NO_WAKEUP))

If the consumer is sleeping in poll() with consumer_pos in the middle of
a region that a new record overwrites, can that commit skip the wakeup
because rec_pos != cons_pos?

This was raised in an earlier version of the series, asking whether the
consumer should also be woken when its position is overwritten, rather
than only when the new record starts at that position.  I did not see a
reply on the list, and bpf_ringbuf_commit() is unchanged in the later
versions.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52789782652
--===============8690367451993754213==--
