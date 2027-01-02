Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902670;
	b=wmEacb384oWvN4Petye5sakGWg/WsdR4sYiA8wsYlktfpU9G/JBKq1nJHckvpeTifpDE
	 7wF94R6Krz4ldKwm6/Tom4CH99jpvzqmGkRvVCy6zOjX+olFf2n3lJCUaSpwmZYE8DlRa
	 lo1BJV4kGtiagORYPhlOQBwGNLOgF8cgovAlq9lw75PC5AbZxaX3TTITuxMoEbBA7kTeX
	 llrAZtI9Ra29Fnn0FAl+2nS1JGQmhLrlaPPnMjfCnt2T9XQpK3lqaoUy9Rf/b5hTkL3G2
	 HfYLL9VZ6lmt7BXJk17lJd+YawoI2pUA8StH3lUjEwzEafMne7oAoKpTDnJUmwmi2qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902670;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fa/wFsCkboRrWulhsKhHNRY8GyvP05vRmTMqYbJmFqU=;
	b=tQZxwdPPFWRW4aAHYaW5u02zasE1Q39z+CvZJu+JQ3kCh0uexY9Y/cJrs59n/43UMi8N
	 Nb45KnQQCVmKzz8CoG/KtZ2Sz2Y5eWiQjRIyZ5rggRrSpCO8clECBcS/7ksOZlP9KgPGJ
	 FPUx5BNJ37m0OCjA2A/js4L2M3ER9iSZEMj0ZgeW+/5dyla6JNk1SLgudq9h5U/oErkDV
	 wskFyZ//hvc+dECa4nsnwHlzES6qeBoznaYxhFaUyq1Z+FB6KNOEavXwLfnbu/DlW8D14
	 VCNKpn5pa6a5jQWmV7OxIdTWMmvzfwpQVs+wlqS2cLuwMDJXB1IYHrcgl/wMdCbHxdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYCdPhDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD462606A31F;
	Sat,  2 Jan 2027 15:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYCdPhDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B01B1F000C4;
	Sat,  2 Jan 2027 15:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798902670;
	bh=fa/wFsCkboRrWulhsKhHNRY8GyvP05vRmTMqYbJmFqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QYCdPhDP8jsfiBzC2pE4B1kQ1vv821KgwPbqRdpF2WtBpwxu4q8vlDGskUKb90WQh
	 svHUddwbDRiLZUXYo3jrhlRz0/CCkTF6qabGtwbtNEq2L7GZtAPh8iNR9JY8QTjFtK
	 0cUQ4AOHX7D0EzbDDLTqq9W7KP7nlo6HkfRz9tZVyn1bxPSNiBGp10FmQOXH4SmYXH
	 CbX6uuUP3wYu+8c9U1m+t3+731uurDtJEUyyOD0PqI6wWFAcCwX/XUBD+lin8A94RD
	 Ei/NytgTHR2MHWAspUdB8FrrVjY+O+esxvmfRIzmAvPSfwYtnsTZu9yCggofFuQF1W
	 NB0RUddIfTdsg==
Message-ID: <sashiko-outbox-295554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] virtio_net: fix use-after-free between XDP xmit
 and tx ring reset
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20270101151045.568829-1-omermetekaya0@gmail.com>
References: <20270101151045.568829-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 15:11:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_net: per-queue synchronize_net() in virtnet_tx_pause()
  scales O(CPUs)
--

commit beca617d5c32e48868162f0e4cf3192daef6cd31
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

virtio_net: fix use-after-free between XDP xmit and tx ring reset

This commit checks sq->reset in virtnet_xdp_xmit() and the XDP_TX kick
path in virtnet_poll() to prevent XDP from using a send queue during a
ring reset.  For dedicated XDP queues, virtnet_tx_pause() also waits for
an RCU grace period with synchronize_net().

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 0e4e9f471313a..347c8c45cfa06 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -3555,6 +3569,9 @@ static void virtnet_tx_pause(struct virtnet_info *v=
i, struct send_queue *sq)
>  	u64_stats_update_end(&sq->stats.syncp);
> =20
>  	__netif_tx_unlock_bh(txq);
> +
> +	if (is_xdp_raw_buffer_queue(vi, qindex))
> +		synchronize_net();
>  }

[Severity: Medium]
Can calling synchronize_net() per queue in virtnet_tx_pause() cause an
IPI storm on TX ring resize?

When XDP is attached with dedicated queues, virtnet_xdp_set() allocates
nr_cpu_ids of them.  On an ethtool -G TX ring resize,
virtnet_set_ringparam() loops over all queues and calls
virtnet_tx_resize() -> virtnet_tx_pause() sequentially under rtnl_lock().

Because rtnl_lock() is held, each synchronize_net() becomes
synchronize_rcu_expedited(), triggering nr_cpu_ids sequential broadcast
IPIs across all online CPUs and stalling RTNL operations for the
duration of the loop.

Pausing the dedicated XDP queues first and calling synchronize_net()
once outside the loop, as virtnet_xdp_set() does, would avoid scaling
with CPU count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101151045.5688=
29-1-omermetekaya0@gmail.com?part=3D1
