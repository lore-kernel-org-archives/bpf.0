Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393608;
	b=gCMa+lpB9l19zS9DT+ntkHJLkb7edq0QFVEi+YBLeoJ1xDSZixH1heXOrOVUz/nGmKXU
	 csgOzYR1bDwe3kjcgANGO/FCLJpr1rZynCt4O5g4XDRz3c5HA6KqXILSc9fitJcpAeqDk
	 su+9tlNJm870Cu4P+2D0ugKchRJnzpakBfnS6IDm+QMNCEJIcxYReDIWP4uzbStzg6CJZ
	 xmGr0lubS5XaBuJN5ydUxcDskpbYCmJfwQkp9WXT14t2EUQ/KiXWmDPE0gncmASHwwm3O
	 Sd5VRKZtD7QUde7eABbxLQYAPk81rbDcQXKFyxxk1t4jQZnM6D3ZouzfA/r9DSIrbLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mGH/18BPeHdCuDftCgY1s4HV4xBfYeTlMws8PpbMzB8=;
	b=LIVKcuDoQLJOFdHo3nTZunsZN5/64CI3CtEkdhgQ5D+LsjOBNc3FgO+Ki8IiwN4XjCIO
	 Jz/S1eo7KiTWYVY3/N+rLpxMvLByAX9KG28uLJxnTc2LR03IgoZD5k+NsCYwUWhVmB8Zw
	 8/Dlcn01aTQE+xmFMLDXLjxL5Sq8dFUEt/oj6tU6BrUs1MsYzKLEnrmPzBt6cobqE7cVw
	 BjXQ5buXiruL6DoDy2Ks0HZELgHeGvd3HrwuwGfiWeIm82qdMccY5VUTKX0+OTcguT+io
	 IBxFm8v1sgiFXdfX0Mzo1wMF+pAek0sTgSBZszjMGAIrPtlohsWDWXY9Ig+QYAxs2dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZwFojFW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D38606A327;
	Wed, 16 Dec 2026 04:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZwFojFW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625C81F01562;
	Wed, 16 Dec 2026 04:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393608;
	bh=mGH/18BPeHdCuDftCgY1s4HV4xBfYeTlMws8PpbMzB8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eZwFojFWWj34WwvISm7o86WaBjBk/8FNPZOQvFpcXBJsDWrY+47GHx0F0L69G9u20
	 GAJK6/Tn+geEb8CMmq6OelB2pOZoA60YprL8wstUWRhXb245cXlVcSdFqk3EEl63e5
	 fxfzjQ4NQlQh4Fm//jTwskFl2qO6+gCjvLm5cRcwTm0/RpdjaBCLXE1H4/22Sq5ckF
	 mstU/AJQF4F1VvTVKHy+hYKrn5MDYhKNLdD3NpAX7bMEJy79lZ5yCqHZnA20MLQIv5
	 gCwHf495ows9Mo/NOwMmzJq9dgWNhkLPLAfskXBIEASsp2shLmPtbRF/uzOzpjW4rl
	 sTWxN2SXOSLzg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599C8392ED48;
	Wed, 16 Dec 2026 04:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] veth: fix lost NAPI wakeup with threaded NAPI
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739360689.846116.13718370853613625229.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:06 +0000
References: <20261209135831.191149-1-hawk@kernel.org>
In-Reply-To: <20261209135831.191149-1-hawk@kernel.org>
To: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me,
 bpf@vger.kernel.org, mkroemeke@cloudflare.com, matt@readmodwrite.com,
 kernel-team@cloudflare.com, simon.schippers@tu-dortmund.de,
 willemb@google.com, toshiaki.makita1@gmail.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 14:58:29 +0100 you wrote:
> From: Jesper Dangaard Brouer <hawk@kernel.org>
> 
> On ARM64 servers (Ampere Altra Max) with threaded NAPI, veth TX queues
> can stall permanently. The peer rq has rx_notify_masked set while its
> NAPI is idle. Producers then skip scheduling NAPI, and nothing drains
> the ptr_ring. With a qdisc, the TXQ stays stopped, because of commit
> dc82a33297fc ("veth: apply qdisc backpressure on full ptr_ring to
> reduce TX drops"). Without a qdisc, veth silently drops all packets for
> that queue.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] veth: order rx_notify_masked store before __napi_schedule()
    https://git.kernel.org/netdev/net/c/3eebbf8fa996
  - [net,v2,2/2] veth: order rx_notify_masked store in the veth_poll() re-arm path
    https://git.kernel.org/netdev/net/c/d8dc2869c0cb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


