Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464218;
	b=cyToWDPaQKOrIhb/Fem3Ak6B3Q6IWHpgKjSG2tzpZD3z/GTqsD4Nk/jSUTrTUAFynbCK
	 et7Ai5OEX7hs0Lum+ppPO71sUKqhYQeitUhKLqy/PxYXRQlBdBEe3iQCd5LOBnUEsMlXj
	 PudcNcJ/eOHPvUFgvK8bc++Zs8ZFBpYWN4ZjICjqhXAyNPa3NSpO+AAtiZAqyFbgWB0yk
	 rhdrhR4jG7CFuEn6bfXEoFNa+Ii3tZ6z5hn9Vv6/jLNSX3hxrnKpSJ70nE6+FcvnLG7LE
	 ZBFnfu9n1kFjgPH9UzSpjdalYhF5NsijFCzcsN53z55eC8nOym5qtNrkw8p0/kAdMwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464218;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=1nbE8ZvJeOQpzDaoyhOLnXVbvDVXx+5C8dV1IxrBBuU=;
	b=OHZ11LdnZ684pS6yfYpLGJwqwne+kmfMUcSbVbRu8sLuxSbd9gy//M9+VrphLNHWIaIH
	 VNYkmI+6KOAcCkGefwHn4WGhEersogWMmBd8epeXoxeu8ZFTK6d2iAUjtCL+CFYSvZctn
	 gLBtMhk7Y1qHmG/ePtVc0KRX2AZgIxgFdbe9BTNirszijpO5xgjUerMl4hNhnw4kkGcSS
	 ltBcIA5Vc04h2Mx2oEOSiE0z7BFC4ui2M0F57oXkjOIcE8xo1R83UrlipIG/Al7vca4Ic
	 dhQeQ7zKSyNIno/NIh/vTXbhObmLuDOi7M/7SJjQuW62PQ76KFbPfO+4VSdpldblPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFbL4dgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19061606A31F;
	Mon, 28 Dec 2026 13:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFbL4dgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15B5E1F000D9;
	Mon, 28 Dec 2026 13:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798464217;
	bh=1nbE8ZvJeOQpzDaoyhOLnXVbvDVXx+5C8dV1IxrBBuU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=kFbL4dgw4pqXCYuBx5WwNnCJswTNrdWaNxabfXAoNcA+CVVj6Ie6+Eu+H2GDohZTA
	 7hC7/o9A2Tq0Dsmnm7dIh/RoY+0dJHkabNv6ospRRr0mb3UIfMMRM04sxmxV6OfU7d
	 7Qp2pN9n5Qg0R7LQBc8zZfoJOkblP4diXYAVKpS6t0biU71GFi0BVH8CYCUagvSU8n
	 wT/vWuYs/I6ydfocNkxsnE85LAyI0Ed2BglV2nqAj9EyjuFSSuBosXl8DNybdt/wXE
	 6xcyddaPPtjviN/mCL1Etz8LyLJKLcuoNXMBGkbYoAh6cozAOKtnSNhEti13akYDKy
	 NXwPwO9Xc6MLg==
Content-Type: multipart/mixed; boundary="===============7352081641420629647=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <f47fbd122b1510173b43194bdd3fd9cbbcec42eca56d5caca62e9638b290042e@mail.kernel.org>
In-Reply-To: <20261228125650.215117-1-jiayuan.chen@linux.dev>
References: <20261228125650.215117-1-jiayuan.chen@linux.dev>
Subject: Re: [PATCH bpf] bpf: devmap: fix wrong xdp_prog run on frames sharing a bulk queue
From: bot+bpf-ci@kernel.org
To: jiayuan.chen@linux.dev,bpf@vger.kernel.org
Cc: jiayuan.chen@linux.dev,ast@kernel.org,daniel@iogearbox.net,davem@davemloft.net,kuba@kernel.org,hawk@kernel.org,john.fastabend@gmail.com,sdf@fomichev.me,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,hangbin.liu@linux.dev,toke@redhat.com,netdev@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 28 Dec 2026 13:23:35 +0000 (UTC)

--===============7352081641420629647==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: devmap: fix wrong xdp_prog run on frames sharing a bulk queue

TL;DR: Nit only, not a bug: the existing comment in bq_enqueue() says
xdp_prog, dev_rx and flush_list are only modified together, which the new
xdp_prog write contradicts. Suggests updating the comment.

> diff --git a/kernel/bpf/devmap.c b/kernel/bpf/devmap.c
> --- a/kernel/bpf/devmap.c
> +++ b/kernel/bpf/devmap.c
> @@ -470,6 +470,12 @@ static void bq_enqueue(struct net_device *dev, struct xdp_frame *xdpf,
>  	local_lock_nested_bh(&dev->xdp_bulkq->bq_lock);
>  	bq = this_cpu_ptr(dev->xdp_bulkq);
>  
> +	if (bq->dev_rx && unlikely(bq->xdp_prog != xdp_prog)) {
> +		/* Queued frames must run the prog they were enqueued with. */
> +		bq_xmit_all(bq, XDP_XMIT_FLUSH);
> +		bq->xdp_prog = xdp_prog;
> +	}
> +
>  	if (unlikely(bq->count == DEV_MAP_BULK_SIZE))
>  		bq_xmit_all(bq, 0);
>  

[ ... ]

This isn't a bug, but is the existing comment further down in bq_enqueue()
still accurate?

	/* Ingress dev_rx will be the same for all xdp_frame's in
	 * bulk_queue, because bq stored per-CPU and must be flushed
	 * from net_device drivers NAPI func end.
	 *
	 * Do the same with xdp_prog and flush_list since these fields
	 * are only ever modified together.
	 */
	if (!bq->dev_rx) {

It says xdp_prog is handled the same way as dev_rx and that the fields are
only ever modified together, but the new block above now writes
bq->xdp_prog while dev_rx and the flush_list membership stay unchanged.

Could the comment be updated to say that dev_rx and flush_list are set once
per flush cycle, while xdp_prog may change earlier, after the queued frames
have been sent?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52301272336
--===============7352081641420629647==--
