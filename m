Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613608;
	b=5iIPobv2koWHvrWxqXs8VV/UNr6BsAP9k7AwYikq4sSYE/7H123CoUGiBrw+DIi+tw3E
	 RpKpw6gA8Nh4ws7l/WahD2Wbrmmcg/oJB230m+G2NlfsdFFyPadMt0z6Pm5YG8mX7w5Dl
	 0HHsD6PKCaUDuSi7H0pnM7P8+2QdtZcdGHm4N+67RwWZ+IhFuBDmbG+xqClyMw9RWpx6I
	 edAwqYV9+wplid3PoTkYjF76t6awHo4iUxzJYsvT8q4qQQFBQnM7F/t13ie5fb4Oy5yS1
	 P9pVbwYauUC5kTWWnvZQVuByReqP/RIJcTpTBJ1QHhKHg22CCvSkoflRSgESzagOxWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=y456DwXZXioIDM1g22hs8TaYOmkDUxrxGWz+Sv7timE=;
	b=z8mktZK/0io+SetNp5a/tRy7wjTM1KoU/YfGh2ExKVtjNnPdLiUozLGcfaUW2fimIRS4
	 pBzlyCFJERen9AYk+buRCyl+Cgw8wAoC3cleZmfLnr5BOyEifLy6ITq57gBPtPIDr9CtY
	 qpeTpPzD0K5e/xdl7nGRspB/S4CPf4Qz7YLT4nbCoFsbzwnavnZg/EF+GCF8nJsDg7fEs
	 iscycHtVVOQdm4j1L4J8CJ4O0N/4x+BI75Lgt/ceu46377eQRdskTGI9xRdMiNMQhGAMy
	 hAO/Kj5RfZlUWsuq7BEPWTDNAyWDaXCAZXgTTw8AhTxSzX+bNshJFLX7eel/qRA8vCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzL9ZSum;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C57F606A31D;
	Mon,  7 Dec 2026 03:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzL9ZSum
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256851F0093B;
	Mon,  7 Dec 2026 03:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613608;
	bh=y456DwXZXioIDM1g22hs8TaYOmkDUxrxGWz+Sv7timE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AzL9ZSumRS0mRkrxzKn6o1rTABj29S6lgsxXBoNkmvRkbdKbLgjD4yZjIWxtc+AZz
	 Gx8K2D+i6orHw6MDrOrSF1gJ23U136JvzEBAHLghrnB7PTIIDZLFP/XetNZMsGpCjn
	 brkj6Rj6t7n2rLVF+FIXATSrWQ6Cp4YgyC+RcuKi0NEHyquGpZ3rupsdEklqAMsxCT
	 +Mb6Dh8FNa4oAjKgwsAb1fPjpEM8fvivDx+HRr7dTkCPQHsVuNdtJUb+OMAESVrBlx
	 wgqMUFBhEqMMG20VXxy8veCgZqx3Ki2/LLZWznq15/LH/l14IH/isTGzZJhYj0fYVj
	 3kUf1fJqOyqRQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB403808236;
	Mon,  7 Dec 2026 03:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dpaa2-eth: recycle XDP_TX buffers on partial
 enqueue
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661360690.3364559.8461983719199251288.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 03:20:06 +0000
References: <20261130074406.98151-1-zhiqizhangg@gmail.com>
In-Reply-To: <20261130074406.98151-1-zhiqizhangg@gmail.com>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, netdev@vger.kernel.org, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 15:44:06 +0800 you wrote:
> dpaa2_eth_xdp_flush() clears xdp_fds->num before returning. That
> makes the XDP_TX flush path lose the number of descriptors it tried
> to enqueue. When enqueue retries stop after only a subset of the batch
> has been accepted, dpaa2_eth_xdp_tx_flush() therefore skips its
> cleanup loop and leaves the remaining frame buffers unrecycled while
> still accounting only the successful descriptors.
> 
> [...]

Here is the summary with links:
  - [net] net: dpaa2-eth: recycle XDP_TX buffers on partial enqueue
    https://git.kernel.org/netdev/net-next/c/34039135b164

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


