Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135406;
	b=5p5UwPCX6KsetMdRsfHEg05qKT0vNz1oZzrEXMW0Ej7Ya7SMFAlYtluZOOZupQaUChde
	 /Cls7EZn+AeatnuNxYy8edSWocKBf+yClVLpJLfmU52cEU/gNH6bDx58uv21VNCItfihB
	 a/qC4SCJXEKXKb78NK5x8hK40b/OCgDyH+DSmiX/AtkuJFG8b5R67eypnMho1fWIiEwjC
	 nH7OV9pgMjCAb7kp5v9XsDg4D1jIvUc1aQlDkjpWjpKC4yVgZfn/h6qhFiD9YzUEKQUPy
	 3KEROb5Jxyo8Qa/VZSvalbMqJVEmuuN+rom5ozvM+lVVyqlDeoo9w5UMUhgXNlpBp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=nnfuIqfHPy4epfqHKMl+Eq2Dx1M+qfJp8jEE6lDpcYg=;
	b=maVjI497JDxbAoiMIGG+a6cWUViFzCmDNoQAvf/7+43h5jXSg5gMuDVAHZT1tsKcnlme
	 Ta/i7zzM9mJxPKtV5a9+oXjNyUFGzxmjlY8DZR15O0VHy0t0+XrmLImME4Rdwa2xnE9n7
	 gqWmW20XZycOWZWjU1mjJOsdKJ88rHBUu8xHrTdxse9zz5Ymsa8lUcoPcdfU7wo5Yu4H8
	 I2FGRmh8jNp0uOMLiUAHqpuwSvEvjiON+QIWsItq8BnqcP0icjrbdcWrfmL8f/4CV0TRU
	 TAIGgJu1KQiDeUx3ElPxLmx28yQdqefyWYMhPDUc/323SatGauR2+0vY57SYn4GWDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkHUhA1p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9C9606A31A;
	Tue,  1 Dec 2026 14:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkHUhA1p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D9A61F00898;
	Tue,  1 Dec 2026 14:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135405;
	bh=nnfuIqfHPy4epfqHKMl+Eq2Dx1M+qfJp8jEE6lDpcYg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SkHUhA1paUWZbcZPWS3z2op8LjlM5nLWAEM6oGEkIH9VYhmc1VheTPK+y58we+Uvc
	 pPOK0QXTeyDSEIZ3xGSbldYtAaF6RET2wG32jfmVETKFhhr2oxU43zyk/YE6E9Wzai
	 v7olMSlvEUpxZgYdPVLVMcgiRjiKrcywsipx9xjfPYL4pVq0i1PNu3XszFgrKXC5Mn
	 Be7wDOanRGtLu0lGmnjUSMtQOrRVvA5KwSoI6XRwZNnUjxkfAlnN1nRpPEPCy4qj83
	 qQJlBPzoS5ODv1z5wyGfxRg7KcWUOUVYXNy9Vc/wikFV2JRi38hnoBzTHX7nVKF9U5
	 tCg6Q6NCKwUYQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71835380821E;
	Tue,  1 Dec 2026 14:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net] qede: Don't advertise XDP features on VFs without XDP
 support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179613540400.312977.6296607526325241198.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 14:30:04 +0000
References: <20261124-qede-vf-xdp-v1-1-6fd99227d178@gmail.com>
In-Reply-To: <20261124-qede-vf-xdp-v1-1-6fd99227d178@gmail.com>
To: Wong Steve <shyckless@gmail.com>
Cc: john.fastabend@gmail.com, pabeni@redhat.com, davem@davemloft.net,
 daniel@iogearbox.net, andrew+netdev@lunn.ch, edumazet@kernel.org,
 hawk@kernel.org, ast@kernel.org, kuba@kernel.org, netdev@vger.kernel.org,
 lorenzo@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 sdf@fomichev.me

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 04:28:02 +0000 you wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> A VF without XDP support gets qede_netdev_vf_ops, which has neither
> .ndo_bpf nor .ndo_xdp_xmit, but qede_init_ndev() still sets
> 
> 	ndev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
> 			     NETDEV_XDP_ACT_NDO_XMIT;
> 
> [...]

Here is the summary with links:
  - [net] qede: Don't advertise XDP features on VFs without XDP support
    https://git.kernel.org/netdev/net-next/c/7ef38f320e43

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


