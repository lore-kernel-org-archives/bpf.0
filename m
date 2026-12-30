Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671607;
	b=hOY29UkhibkTU33ay1a4SpI/aOHXY88Gr+EMtxbRitvLx/xWWKI2lEliw1d9flDTEB8t
	 ymYDMooNw+1Ie4Y6bM26F1/Vz2Y3xvQX8g1ueEKINg9x7l1nKwV0QWEl0uNLPn/lPx9UQ
	 DHN3XU50nsdAtjhAwORlttNu3Jz0Huud3NFKTexG+6+hcaRVpTaZpUfgKDZOI+L4tG+WW
	 h4x2QRE0RgGvbKZBnQp/jRRmLRYWZGy8AvKA5iWDdbSVKQk57HXL79neczZ4aMDiEEYNd
	 RIzpGYxdzb/0Sbdpdx6GOdB2p0JSqge5RjNqdf5vEzRVen0fRgLjMjFS545LRdVtmYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NmEFm+Gza1zrRp/NbkZqRgGqAKdX5lEp44cSAiOc7i4=;
	b=uOKkUGvcpDg1NddnYNgtmrvN4Hi2SyPTfKSDNAn+i8T/dCIhQwuoSURDLsF9OBIp3uxn
	 GPuvubowiOmhYrX0K7ZRIZdpS9UXNJCbJJFPvTsGT7WK1MKMBuHgxy6cNPywQbawLQc+b
	 RwJk1d/xwDbTQ0AQZaO9Ol7gjipQ0y9HM311gRlvI7Uwx56FXVYgyyeUJiGm2Xlvd8vAV
	 vwmQHVliASPVyaje8wibHBfKqReLEo02jQT1c0WF7bH6WQBQSHySzfsQ/gNCJYHHMKkrU
	 KaDEiZ5iqOO2opMkyVeXldusbS09tzjsw7CGNrLFmQbQsc4izUHDv38rAu2eRwtleSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UR2BB0OO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D26C606A68C;
	Wed, 30 Dec 2026 23:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UR2BB0OO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 073391F000DC;
	Wed, 30 Dec 2026 23:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671607;
	bh=NmEFm+Gza1zrRp/NbkZqRgGqAKdX5lEp44cSAiOc7i4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UR2BB0OO55Mt7hI2g5H6QGI9bGP7LnhWGcR8D4uW7KbGHQhV04rSXIUxBU7W4lL99
	 w09W76+hC6x0Oa/t3n+ChRJ28MtPHjZUD7OBDKVPBeuRLQqEngbFVOTHPqsxloNowQ
	 DedZqYKPvEYdydKPL542VsBgQcDf3GMC1BrRA75ZiOUyDaXUvq+eAKsmAQBNggUkof
	 KnXjlqGpMAmuBdD7ZLqhbvy9oWyfR4fTM9PHcUCmccGYIb7XkGw2JvkzyGXEbInPo2
	 AXSMgYKOBn/fDbuIqScfvC2uN/DebQoBneFJpxfPwjAzUi71pg6lT7AU+iKwL0nsEK
	 x5GfuziRZyDXA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D29380820F;
	Wed, 30 Dec 2026 23:00:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net] soreuseport: avoid reallocating skb->head in
 run_bpf_filter()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179867160553.3726138.10931057697597994253.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 23:00:05 +0000
References: <20261227085546.4102441-2-bestswngs@gmail.com>
In-Reply-To: <20261227085546.4102441-2-bestswngs@gmail.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, co+da31f7d6e2a04cbb@bugs.sh,
 xmei5@asu.edu, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 27 Dec 2026 00:55:47 -0800 you wrote:
> run_bpf_filter() only clones skb when skb_shared(skb) is true before
> calling pskb_pull(skb, hdr_len). On an unshared, uncloned skb,
> pskb_pull() can still call pskb_expand_head() and free skb->head when
> hdr_len > skb_headlen(skb) with insufficient tailroom (or via
> skb_might_realloc()), invalidating header pointers held across
> reuseport_select_sock(). For example, ipt_do_table() caches ip_hdr(skb)
> across matches; if xt_socket hits a SO_REUSEPORT cBPF listener on a
> non-linear skb and rejects a wildcard match, the next rule reads the
> freed skb->head:
> 
> [...]

Here is the summary with links:
  - [net] soreuseport: avoid reallocating skb->head in run_bpf_filter()
    https://git.kernel.org/netdev/net/c/ed8cdad81d73

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


