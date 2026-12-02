Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212808;
	b=qT055CAAQZFylF6qa/h6s8Jrc/m9oRbsvhCqbGaO7+tuWFnxc+zylcLHwPx+3pEuwy7B
	 5td+1kUf8cTxbRxauxKPSt7+pbpmVaq0KZmdlPjf91383u6lGaJ7iwIyyCU6hNhDG/FkH
	 29h2doEjYA1TfxCd2G953VlG0PDb3RJvrux8IYVZnAZv2l/Cdomg3vZl1xqwoWt3U1YOW
	 oDqT9yxZMeGVsODVH2tzPrIpvD1qK5Z7ZXwi+wM7F0UvT1DDGAV8xUH/56K26wL2ubldL
	 VOAj/SRlpCKsQ3SYsapPs6ZB1881Exaa0lBKLZBb+ussW4rZCZrjjDZLj09rAbxJtng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=do3FIs+GsSXKD1b78c7KISXwTA6zh36zHCuugjcxeYY=;
	b=oHiwO1CsHYqgl7YCUrxJ7NDXQr1qdU6y/+7MhethimshZI7Gs9TlWa/EZjiBaQzRDetf
	 LlaNMKNaFzdW0R4BZK+5p6n2vDekiLyyX/bGLl4A2EaaymPYXTVDCg+IfqWtDGjcTAdoJ
	 HxMxNeODEu0xTSU6P0nJd7NAdc2nFQyGUHuIjI75c9YIyXhJCUjcetdnD+Oz/YG3afHgq
	 PMyoqAvzODdPE2Mxe9jM3xYOBTD2NzUUmzkynxcIuYo/u8AKGbNJ1JlJ96fJKOyHgdzr0
	 5tb/VqdhF/28q2zI4hyvQYot0RBKmwmcH49iRIc0xGfgkyFhFxdXP6BkTUAZzdy+Uew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1V4cJwC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2345606A32A;
	Wed,  2 Dec 2026 12:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1V4cJwC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23D3A1F0092A;
	Wed,  2 Dec 2026 12:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796212808;
	bh=do3FIs+GsSXKD1b78c7KISXwTA6zh36zHCuugjcxeYY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U1V4cJwCC7zaBCfNOfFtxDmYtvQ5SKYw4FEFsQXelo1wmlFlOqaEUTBu7uAtu8NSu
	 qITYJFv3PAU0yC9DUT+VdY+RLzV6a50b4iO5UqENiRgAqQcTnKXMHvozRt0x8oiKZg
	 gZpsjRT4Q4qyMbGG5mmVa9onsztFT/gwkxBS4NpnFaJKE/Qz3BurFZx5ORg8Z72qW8
	 6tll4gLdjdZRfXBLcb0W+OTtc6crU4ihGOTEXHaiU4fY0FsH7c8jnGAbCzGu9D/Tib
	 swVHmr3rZNkxh1dafitf/yA6cxdMOs7C11o2vRHDPfiiKqBI0Pq6IcGC6KwHHtrQhp
	 e3NC+dtRHcIbQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 150543808235;
	Wed,  2 Dec 2026 12:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net: xdp: fix generic XDP on skbs without an
 Ethernet
 header
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179621280675.1410351.18003961686898637798.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 12:00:06 +0000
References: <20261124142545.221584-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261124142545.221584-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, kennethbwlee@snu.ac.kr, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, kuniyu@google.com,
 wang.zhan@smartx.com, mkarsten@uwaterloo.ca, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 22:25:39 +0800 you wrote:
> Kenneth Lee reported a bug [1]:
> 
>   skb_vlan_push got skb with skb->data not at mac header (offset 14)
>   WARNING: net/core/skbuff.c:6474 at skb_vlan_push+0x5ec/0x8a0
>    ____bpf_skb_vlan_push net/core/filter.c:3239 [inline]
>    bpf_skb_vlan_push+0x216/0x8b0 net/core/filter.c:3229
>    bpf_prog_run_data_pointers+0x17c/0x240 include/linux/filter.h:917
>    tcf_bpf_act+0x31c/0x940 net/sched/act_bpf.c:50
>    tcf_action_exec+0x2c1/0x720 net/sched/act_api.c:1147
>    tcf_classify+0x6e4/0x1080 net/sched/cls_api.c:1860
>    tc_run+0x31c/0x5d0 net/core/dev.c:4411
>    sch_handle_ingress net/core/dev.c:4486 [inline]
>    __netif_receive_skb_core+0x141b/0x2ec0 net/core/dev.c:6054
> 
> [...]

Here is the summary with links:
  - [net,v3] net: xdp: fix generic XDP on skbs without an Ethernet header
    https://git.kernel.org/netdev/net-next/c/cdc0da3d282e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


