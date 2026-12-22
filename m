Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981610;
	b=lviGaVqozkgUo91ieiGHxFX7ozJGlOG0IJSPCAnSRDW57Mx2nxvAOfQvUULEAJNjvVJE
	 7kk7YGqLfkR7EdhQI54WVibFc7zl9CyegBnz7q99p+IRlHytbNH5eHMWy3VclI5b+3+y4
	 A8/y8u0ZOocuhXRklCpPm3Om+qpf4usRxAqs8/SyeFYcHk0B7rw/lw20AsHo9WHnPHjqF
	 XXY2GEiCOJi5edEL6htmRoDRF5+DFAbf03+jY87t/7PlNh/W6NhDGhQj3LqDEylQ2jPo9
	 4wXFfQUraZOyooro4uhIY+cBvZc1FDiVXavh9T7xgerurmYrfTn/FncRsEJpXbol0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=sNM17e/n5ko2QXQIamesgVaOvL0RxQsGv3yi1Nr5YuY=;
	b=LRdqOVLQD/mcmr6UtXXY+R4KB1LbuKsCZcqzNpd1Z76f2xEka/h7+zQjPrLYY4k/Nkx9
	 exI9cawleHNJ89uW9xaQaXVHOyj+zz//5MyY2u+5swHwJqJQCF9XWUQvoIwE2o6zanDcV
	 n5+eUx7DEI0uyxOZ4AhP7SybvfoJF0lONfgFQki1a3fBlUDTX7yPueqrx9x3Fkg0N7GHG
	 /76b9p0GbR3iXsy/GlCgRad9xVq5btQ5Xo25T++2uhje4ew/89qD/PW/PHRAAVBiQ6y97
	 On+7Qkz3Nsc4RSbkoTfy1OYLpBye0hEX3a3oanaiYXGr3JXNBwhLRbt3J/7rY0hyQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpkFolWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E116606A33B;
	Tue, 22 Dec 2026 23:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpkFolWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E0F1F000D9;
	Tue, 22 Dec 2026 23:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981610;
	bh=sNM17e/n5ko2QXQIamesgVaOvL0RxQsGv3yi1Nr5YuY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bpkFolWP27AQ3nURh14RxocxpLkwP7dntGsNPDIqi829sQwGjvHbgcEwdV9o7ocv7
	 PXbtRwNHnAoDSQgI9KObivzWGB2cO1dNkpJ7dosMGDIXaQdHHJJxXMAtcj5kNs/3S/
	 k1j824vuFMzs+nq1ydZMR7AZeN13VR+Ejc1tO9b1P8rz0YBRmzWuWL3hjEjf8ckjYb
	 xGZjFh87gDCEhVJMQysycx0ff22DpcWVa7JmRqCFv1L6iRL5S/wHb5IrG/nX+npa+r
	 0naatU2uWiTM5WzG321ChEsNhgK8OWuiIlb7o8N92PeuT9VDmTiCtQTe72O9nku5gA
	 MOU/UcXwTYU4w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9EC93808236;
	Tue, 22 Dec 2026 23:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net] ice: unmap the fragments of redirected XDP frames
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798160849.1339459.16840066650268908776.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:08 +0000
References: <20261218102918.88855-1-fourier.thomas@gmail.com>
In-Reply-To: <20261218102918.88855-1-fourier.thomas@gmail.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, michal.kubiak@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:29:16 +0100 you wrote:
> The fragments of the frames sent by ice_xdp_xmit() are mapped with
> dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
> only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
> mapping leak in ice_clean_xdp_tx_buf().
> 
> Add the ICE_TX_BUF_FRAG case when unmapping.
> 
> [...]

Here is the summary with links:
  - [net] ice: unmap the fragments of redirected XDP frames
    https://git.kernel.org/netdev/net/c/a74eeabc42ca

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


