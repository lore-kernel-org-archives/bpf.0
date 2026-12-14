Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258606;
	b=DZPLip8relCePctE6s78UQDJzGfubc32IQv+/EQ3wVqd1az6KNwiGkwm5CuX/17BOsKD
	 +K9+RzIuS2dCE4peNeEaOlV7kYMyl/Jj8O2ZAxD6BNTX0/AX2Veoq3NW9hEbMJH3xoXvV
	 brEI82swp0fhGQPCcyEwMkXGV/fhxEPNXGNFXFOnNghVE+aWKHDc37K0XqnmjjqcA2zjd
	 1D2lODbM0F1YMx8fnKJr/+542bx5cDXsqeUqsbcem/78ZsmVtl6cyDJ6uPviYr+rvB2sY
	 quDrOjkJPb7KQ4A2QZoxpmPsGvddGlun5liMpcaC5McYpLlrvUrDXvS0gFEHcG22FkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WoMcxHxdRYuWK81N2gaGIewegkGsLCLXE3e1dlxuzcs=;
	b=fIkO8FFFhrhD7KJ1yYWyAVJxjDkB7sEUdw0PRkMXyiT07rcJRt9q8TBFg8ibPzAbEYmv
	 n7/y3lBLucBHig6CbIJOwiNuQoE9Yv2nVbEK/2RXki2HtbkK+9saobw7ybtlBpIBq8Qc4
	 Ssv7KMtc+CstoxTz+TcOfQbHQdZGR00IaHy/MXsxr1O9zgX0NrugTYn/MvB7ge859DxFt
	 LhUyXYLNUHADI/4rIKOApyzdf37s0ZQ3VNcWL6gaFPcjzGBXoJcd6KM415zCWsNBuhxvC
	 5mmGB4eWsz7AyB+yMBuBVBc8YPJJ3c2QVnxn0L//igUir2x5NNQ3ZccAGCwK9zmnIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NO8TVBN7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F27E606A32E;
	Mon, 14 Dec 2026 14:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NO8TVBN7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34CF1F0156D;
	Mon, 14 Dec 2026 14:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258606;
	bh=WoMcxHxdRYuWK81N2gaGIewegkGsLCLXE3e1dlxuzcs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NO8TVBN7iXMVsZ4FCxPQQ01oSccMid81cP1JPqpth2mEI0t3O1fJTMkFgCDXIt4IV
	 Q13zGHgQzPxeKQfJ78yH0FLhXOtLMvQtkRW7kQpRccOGvHEHJYcCD2xUBpZrkSel9W
	 w6A6avAcTcoo3+RCDqxoO95IvXIwogVz5NjZJzWvzgP1+jx00po+ZuJc5YE6rsC/wO
	 FMDWNbK+FNvI+sdkQ5cQENa28Iuxk6drOv9+KZSXlVek4d4Ef+Rl+GW17KdLiz6x0b
	 G3Mg1ZfAnCjkDihAXxst/t2bBG7jyBePYGf23zDQaNJ0ud8JRVgC4GVWq4dNrUAuQb
	 2jSmQcRTCEKzQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BED3808236;
	Mon, 14 Dec 2026 14:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] xsk: Annotate the lockless accesses of
 cached_need_wakeup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179725860466.2952054.1209496540675821459.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 14:30:04 +0000
References: <20261209062415.1395606-1-bjorn@kernel.org>
In-Reply-To: <20261209062415.1395606-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 sdf@fomichev.me, horms@kernel.org, jonathan.lemon@gmail.com,
 kerneljasonxing@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  9 Dec 2026 07:24:14 +0100 you wrote:
> Drivers set and clear the need_wakeup flags of a buffer pool from
> their NAPI, while sendmsg, recvmsg and poll read them without a lock.
> Currently, the RX and TX flags share one byte, and all accesses are
> plain. RX and TX may run in different NAPIs, as on igb with separate
> RX and TX vectors. Then the helpers of one direction read the byte
> while the other changes it, and two updates at once could lose one.
> 
> [...]

Here is the summary with links:
  - [net,v2] xsk: Annotate the lockless accesses of cached_need_wakeup
    https://git.kernel.org/netdev/net/c/548a0565220f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


