Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599075;
	b=l2YROr1Iy3E06cgs+qMGyGh0Ct/2tDNV3AaZMjtJuQa5ocCD8L96sopbo0YcmoFkceJ5
	 fGWl8KyZi5p8UHlq7hcxcQXMPP6fE3KWgTG5QrsIrvcawVf0S4OJjjwulZ9atoYmQKLQ+
	 /w39fUlxDMJreb667VuWb8wd+DrDSIOWPAAi0B0lFhvyZgnnHKFnZolnfUatGxTXCm5Rw
	 lQ3q0LoCs17/hb2RRnuKsa6aQmIxH0UDkd+cUc90ldjbs9yJaXJhFwrw/hQoOn9Visj3U
	 W5q5/0coDPI+9nKwaM0Y2hCr+WuhRb+Irl1aBOCrp2Sfkp3aOMaWfchPse0LmY7B/Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MKqHdfNkjIVJ2sQbVGKNv4UhvQQktWpF7/Hc/zuhGBo=;
	b=VU4BWAXimy+IJGpqmGY2xYLFu2I+lP3VT0XrgHqOmDtoRtE+TOKy1eCTeeOMwSahy74/
	 S3L3IOXCO2JMgVPBOiww3+IbgrmsaYMSN50D13xmdyZ6ikuEOiAh4u/VgyO4Eb3+Rk01b
	 lDSGh5QqlHxma/r2AVjuVNm/cwHqBTiDoDCXNdnEURMAC6IP7AP/4hMtqX3g/HrCswIo9
	 GowWVix3LsR48ibS/MijMEXhUYeGTdOVCKJJCZkTrdFGYz3xg7iXHudh8hfre1B4GOIlL
	 aqll4gRLU4beNkNtqZXhQAgXh+0KfUgy4c8N8g5Su84VzNyCKv1knc7BCwsKaI4yDzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOh9wGk0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E9A606A6A7;
	Fri, 18 Dec 2026 13:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOh9wGk0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879AB1F000D9;
	Fri, 18 Dec 2026 13:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599075;
	bh=MKqHdfNkjIVJ2sQbVGKNv4UhvQQktWpF7/Hc/zuhGBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HOh9wGk0Hbcp6xd/088SdycyOCBnKaH8joYV9Jp0iBHaPnAkMgBbXoNdAOevM3Uut
	 I7nOfHXsOe+RiHh6Z5k3Ig5XsbFkAbmdswXgpwhS2WnPrILHQmuLpuyzuiQq+Sj++O
	 Q7YWZWnuYrH/aT3siukMbcQIsRgKaleO8JgNkJyG5Ll/lqI0uaWQqSwUCnWCDoZK8+
	 9lsqVzluatV7J59lwgu+q0LZirac06wNUzJLDK+myNO8/pfBNrG+Xvh+4wknnAgGFX
	 bYA6zOcUMPO2D6q0TLY+75YQQpIRm+H3YU5Fva1hYE3lESGpsj4pCsr8sx+N74WbRg
	 gzosZGC88ZoFA==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tianyi.gao@linux.dev,
	jiri@resnulli.us,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	kernel-team@cloudflare.com,
	simon.schippers@tu-dortmund.de,
	j.koeppeler@tu-berlin.de,
	toshiaki.makita1@gmail.com,
	mkroemeke@cloudflare.com,
	matt@readmodwrite.com,
	alex.austin@amd.com,
	andy.moreton@amd.com,
	linux-net-drivers@amd.com,
	ecree.xilinx@gmail.com,
	ihuguet@redhat.com,
	habetsm.xilinx@gmail.com
Subject: Re: [PATCH net-next 1/3] net: sched: limit dev_watchdog() scan to real_num_tx_queues
Date: Fri, 18 Dec 2026 14:04:27 +0100
Message-ID: <20261218130427.572896-1-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAM0EoMmdp2QQHJFMvY5oUND5g8cc3TCfa9Rw5-fHTa3QMR6cUg@mail.gmail.com>
References: <CAM0EoMmdp2QQHJFMvY5oUND5g8cc3TCfa9Rw5-fHTa3QMR6cUg@mail.gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 18 Dec 2026 04:38:00 -0500, Jamal Hadi Salim wrote:
> Probably already discussed - but why not just fix sfc driver?
>
> --- a/drivers/net/ethernet/sfc/siena/tx.c
> +++ b/drivers/net/ethernet/sfc/siena/tx.c
[...]
> -            tx_queue->channel->channel +
> +            tx_queue->channel->channel -
> +            efx->tx_channel_offset +

Not discussed yet. A local Sashiko review found it while reviewing this
patch.

It is an offset bug in the sfc driver, and it only shows with the
non-default module parameter efx_separate_tx_channels=1. For netstack
queue i, the driver then applies its backpressure (queue stop and BQL)
to netdev queue tx_channel_offset + i, not to queue i. That queue is at
or above real_num_tx_queues, and the netstack never sends on it. The
queue the netstack sends on is never stopped, so packets build up in
the NIC ring, not in the qdisc. A qdisc like fq_codel then has nothing
to manage.

Your Siena change looks correct to me. EF10 needs the same fix in
efx_init_tx_queue_core_txq(). ef100_tx_init() already subtracts the
offset. The offset was lost in 2020, in commit a81dcd85a7c1 ("sfc:
assign TXQs without gaps"), and Siena inherited it.

I will add fixes for EF10 and Siena to V2, based on your change, as the
first two patches. Then this patch no longer needs the sfc paragraph,
and I will drop it.

--Jesper
