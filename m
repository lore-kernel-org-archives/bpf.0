Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733261;
	b=34yRDF+WgZRDQoB6hap7YcqRf/3pWQZvPpMRCoY/0P+FR96WUTEQK3KQ8YeiRh/0K16H
	 X0FKc5wULxMycezVO/16lbglZkq6Z0ewDBPMWFLSlRXO0IcGZtKPkRD2EQ6kVkfbqVP6/
	 oWvS0uibXUUyHGLNTeabk55IKhflledMm6DN5FX53uz/rjG+Gr7EZvKQTQ6WJKH5EhO7Q
	 0MszBbkl9djJ/T2B3OGNUklXw41lYOE9Uk7Z+4OPcTJAj55HmfVTaMGxbOXwCJYys6F8m
	 SAfW0hLHjDSxC2OdzRk+rAyGfvDkkVwCpdBXmQFXqXzVj0JEX4uV3LxyUGhdMCx9/8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733261;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Er30Kg0OBoeEdBvVY4jBFh+PMfAzux26CIJU+NPLDI=;
	b=DMT0G+v/PdJ2GBbntQLY17Uj0UTOoomrtlEYoLOEGnV8t14EsSuHx7Zlk9/OySqZIzly
	 5Rcp3LczUshB7ucm8BEzh1yipZvb3Qwn23MUVJjYW6JTPc2w8LgfAkg2D9xtCzFfWaPbm
	 dS3+dE0zyy9mHgCKbmb/R1Vp1bFdy/rHMSF9qZasFrCPlCjINpkHbCynRTadASs9mXs1B
	 FfCFpqHoOK/yiEuk6+2VVoRtUS21lRJsMEJCldvCOyOEVSRAwVVywfUcsv6LRdQCQHSRU
	 b7HMr3+6nH4CySOk0lzJsQ3MgN23oSt/5fk5sNFltEITUa4+xJ/j1m0tpH8cpuFB2Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9f7JL8v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBB6606A32F;
	Sun, 20 Dec 2026 02:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9f7JL8v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6621F000D9;
	Sun, 20 Dec 2026 02:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733261;
	bh=+Er30Kg0OBoeEdBvVY4jBFh+PMfAzux26CIJU+NPLDI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=W9f7JL8vzunJlBvKMdZJA0o4ItJm+asoq3Q0twAbvjTypMScfUqMUEXGTsbAE44M2
	 d3J9HI0na/Ssv/hJnTM7wRTcbDdxEYPRWfOoEXFMuBL6B44v0EHrRaHgAue2LIkm1u
	 ucxEbvlFO828hrzdmj7dM00z7LbbfAQAbs6w8f3Y321MbY+fXBZM7jGL9qzCZNpA0N
	 VQD9S6mHrAoeASknUb3cm7cHvE7/v3Z+PEMerrzNi19fzpUK52wuEtOTxXuyMTTHSH
	 ES0PXNdXBOXpi3cRNqNV9ay3sRgXBR+JqXup/H1f2CetI7N/nfDY+t0bgB4cGBTzUj
	 AVMPuNmebVInw==
Date: Sat, 19 Dec 2026 18:20:59 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 tianyi.gao@linux.dev, jhs@mojatatu.com, jiri@resnulli.us,
 willemb@google.com, ast@kernel.org, daniel@iogearbox.net,
 john.fastabend@gmail.com, sdf@fomichev.me, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, simon.schippers@tu-dortmund.de,
 j.koeppeler@tu-berlin.de, toshiaki.makita1@gmail.com,
 mkroemeke@cloudflare.com, matt@readmodwrite.com, alex.austin@amd.com,
 andy.moreton@amd.com, linux-net-drivers@amd.com, ecree.xilinx@gmail.com,
 habetsm.xilinx@gmail.com, ihuguet@redhat.com
Subject: Re: [PATCH net-next v2 5/5] veth: enable dev_watchdog and recover
 stalled peer NAPI
Message-ID: <20261219182059.7eb7bc79@kernel.org>
In-Reply-To: <20261218131918.595978-6-hawk@kernel.org>
References: <20261218131918.595978-1-hawk@kernel.org>
	<20261218131918.595978-6-hawk@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 14:19:18 +0100 Jesper Dangaard Brouer wrote:
> +	xoff = READ_ONCE(txq->state) & QUEUE_STATE_ANY_XOFF;

netif_xmit_stopped() ? 
You can toss the READ_ONCE in the helper if that's why
you open code

> +	rcu_read_lock();
> +	rcv = rcu_dereference(priv->peer);
> +	if (rcv && txqueue < rcv->real_num_rx_queues) {
> +		struct veth_priv *rcv_priv = netdev_priv(rcv);
> +		struct veth_rq *rq = &rcv_priv->rq[txqueue];
> +
> +		if (rcu_access_pointer(rq->napi)) {
> +			masked = READ_ONCE(rq->rx_notify_masked);
> +			napi_state = READ_ONCE(rq->xdp_napi.state);
> +			/* Recover lost NAPI wakeup if rx_notify_masked stuck */
> +			if (!(napi_state & NAPIF_STATE_SCHED))
> +				veth_napi_schedule(rq);

Why are you checking _SCHED? You want to avoid MISSED?
Timer fired things must already be bad, I don't think MISSED matters

> +		}
> +	}
> +	rcu_read_unlock();

I'll apply other patches.
