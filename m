Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906938;
	b=CHvLCwkH/b7kTVwlfj+0caCQoP4kV/4QG91jJEZP6zfyrzKAQzyklcQwFPfbcDAmuri9
	 ca5z5sBs6szAZxb9pHB41TqE1X5dJLh9gi0V1suW4aIR/7RmMZpaYWbXV81xeQ+DHal6F
	 ayc4AJMOU+sNbJ65TvgbiXum66AFq3t092fvwCTRnIizbtIb8k3rFN9a1l4nI8YFVNar0
	 4A4x4tkEPFwv6oPBx/HDn+JAJ7PQkWwsnT5mMx4S/4A79LFuSOTfiCKVDVbpaIphxUdHi
	 ybYqO8th+q11sD8pgJVvcbXt2x1lKu0LncCUdcO6Cuh5TJXZCKPD59hCfvjyUU7id6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bz7s4UHALis8fhMogAt90/5Ug9F/7scpmuEUZeEDIL4=;
	b=sCSAsaAXEDQJ7yEyM8+mKoG9jjO+rXWa5Qs5tYs4Kh4fYnoXexzynntU0+upka+QxZfx
	 aJKXZOQht+Eq5ihzy2bYexkk4jTvAY01NLToL2b7qtfSAOQ2It28NJVPMr8OnuGdy64Wc
	 UfBvyMNInMvXh+G+mIz2l2e8A5Hkb5TC6SRO4FI6jBRG99FCz9iHwpJN/SRMzMxXAAUYm
	 Q0bmNwYcn8tKPDOckzz5qmeXDdxYKeVPOazmn1pla2oeriATjfhovrSjMSKe845N0GsRp
	 JGf07XEZM167v2ZYRAOKCuIwguHqEV+sWwUl3OTdQusNmhw8avKFM2EdvzYo0Vff5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d31GZkPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35C3606A31A;
	Thu, 10 Dec 2026 12:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d31GZkPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08B21F0092B;
	Thu, 10 Dec 2026 12:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906938;
	bh=bz7s4UHALis8fhMogAt90/5Ug9F/7scpmuEUZeEDIL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d31GZkPjsxBGsd5qkYQdcFFKubkSwqQKESkydQ7Ojk7qJh12fUz5P+x0ws06i4wgZ
	 jURntRf8AnUF9bFfY6+1A8L/P9CFjjuvNKuRJefFwMNl7B9RBz1S9YZyT7EFumePho
	 tEZyPOS1g9xMDsEtLa9bFRaKN8cxqWAnLtB5GnO6V+UuUbIvtzDnbnK0YI/m72Yw5e
	 /hWe2EQGj0bffIEhdQDg0KPP6yLcEmyX7LNoUQEQ78LeScerbb5YRG3vGwEtLdsFwS
	 z9vlKGWrRd49U9SjTmhakp8fQvLEX378O+zYXjjRnsAl1+Qz29ETkPmjxkakeBaB2R
	 cURtFWGAqh8rA==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: netdev@vger.kernel.org
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
	Florent Carli <fcarli@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Simon Schippers <simon.schippers@tu-dortmund.de>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	bpf@vger.kernel.org,
	Marek Kroemeke <mkroemeke@cloudflare.com>,
	Matt Fleming <matt@readmodwrite.com>,
	kernel-team@cloudflare.com
Subject: Re: [PATCH net v2 0/2] veth: fix lost NAPI wakeup with threaded NAPI
Date: Thu, 10 Dec 2026 13:48:52 +0100
Message-ID: <20261210124852.1344464-1-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209135831.191149-1-hawk@kernel.org>
References: <20261209135831.191149-1-hawk@kernel.org>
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

On 09/12/2026 14.58, Jesper Dangaard Brouer wrote:
> Patch 1 is the fix: smp_wmb() in __veth_xdp_flush().

FYI: netdev/contest cannot apply this series, because it conflicts with
Florent's pending net patch:

  [PATCH net v2] veth: disable preemption between the NAPI mark and its wake-up
  https://lore.kernel.org/all/20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com/

Both patches change the same lines in __veth_xdp_flush(). They fix
different bugs and do not depend on each other, so I am fine with
either order. If Florent's patch goes in first, the resolved function
after this series is:

static void __veth_xdp_flush(struct veth_rq *rq)
{
	/* Write ptr_ring before reading rx_notify_masked */
	smp_mb();
	/* Once napi_schedule_prep() has marked the NAPI, the other producers
	 * leave the wake-up to this caller. On PREEMPT_RT the callers are
	 * preemptible: with threaded NAPI, a preemption here would hold the
	 * wake-up back for all of them.
	 */
	preempt_disable_nested();
	if (!READ_ONCE(rq->rx_notify_masked))
		veth_napi_schedule(rq);
	preempt_enable_nested();
}

I can send a rebased v3 once one of them is applied, if that helps.

--Jesper
