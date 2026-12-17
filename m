Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507007;
	b=0s8CXWSaIf2Z7s33qPs5j6qo3NeQlQNAz/NjQRkjnWZ34Ghv1AQ+p87vUKRD6kdf29HE
	 QnOBYn6pKVjWkiac9WptrrdmS9mevzF2TlsrbJFeHi7KMHyjE5EjItnBH3H0uwXD62NBG
	 AHOjYTXUSmK7gwD4b0W2B6+lH/ocZY5jH7PE7ROtljAWHMwP6MiKSxrlciUIy+GNy7+At
	 MNC0kKJQIJGvqVfD5IPhYejQKsmTszX4DTbRz49w9G33bnwus0QcSEy7YLJw/iL4nTi3q
	 E6joVr3kao2KpM/S1NGWwC/P5lwqYX6VPC+tu5gsV48Ofj57pD03JeSfSVJ3vegsLZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+rMrPaWu9WI0r5qAPxWsTF8A/t2CocRTAfV/FCZoFsE=;
	b=m5Gs4+MJCQqwqvMpog9md3DGs2FuRngKNZOb/IfHIbcRU8KUEEWn7bYINjlKIgUNeQSy
	 arIVY16T/pdb/9MHTETSVg1GBqoHnBLLjzn4kxzOz3V8cNf4HRaslDkpdR2/kVmSX++GG
	 8GDVaWyf1zsRfDEoL4qVJU3ivvTLb+cMNVgu2BDtnjo7SpTTv96sTiY6H3dwvf4XHr3RV
	 e6pouXwz7niabX0REhEbpjSazJMFIoSQjG/iqTzS5983/6lR00Oc+WdSk5dpPRBHYSe99
	 c3z/q8N+NtUzXY601F82062J3mDWeBaamyBxhQKLhp54aBYJxM6AUO6XUuSldTqsxdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4s3UHAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C73606A31D;
	Thu, 17 Dec 2026 11:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4s3UHAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AF81F01565;
	Thu, 17 Dec 2026 11:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507006;
	bh=+rMrPaWu9WI0r5qAPxWsTF8A/t2CocRTAfV/FCZoFsE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j4s3UHANbxylLsTB2v0ACfjcwoMyEul8bBPeTXDtx+VTAWJsEV7hyITst4r0i06nk
	 0rFeUdn9VvoJRywHjxpP7gPs6HTlJz1Lz6ikEqfqJSl/WO8mes+vTuazSXQGXKAoJH
	 9NyBkoC8mXPjPUAtOVrW2dOxtF96GUCLlWorkAJHOsyGf+CIkI0Rmi5Sxystp27h39
	 NapkMVs8M2GsjGJpRro2tqIYKpK96XTeHVdAiM8Bzclf7rxOMSM45obY5cF5BVjOiN
	 wTnkKFHnguwoPulAR9L33scQC7L5UBEdDAs5UTuu1rX36IsnxnxTrHyRKYq0pmSNjv
	 OL8JFTOt80rOg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B02380A97D;
	Thu, 17 Dec 2026 11:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net] veth: wait for in-flight XDP before unregistering rxq
 with GRO on
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179750700542.2333304.12062974798470927390.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 11:30:05 +0000
References: <20261210185239.38424-1-tianyi@cloudflare.com>
In-Reply-To: <20261210185239.38424-1-tianyi@cloudflare.com>
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, bpf@vger.kernel.org, namangulati@google.com,
 kernel-team@cloudflare.com, tianyi.gao@linux.dev, sashiko-bot@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 10 Dec 2026 18:52:39 +0000 you wrote:
> veth_disable_xdp() clears rq->xdp_prog and then calls
> xdp_rxq_info_unreg(), which sets rxq->dev to NULL. RCU requires a grace
> period between the two steps. A NAPI poll may have loaded the old
> program before it was cleared, and the program still uses rxq->dev. With
> GRO off or the device down, veth_napi_del() calls synchronize_net() in
> between.
> 
> [...]

Here is the summary with links:
  - [net] veth: wait for in-flight XDP before unregistering rxq with GRO on
    https://git.kernel.org/netdev/net/c/41c6ccdec670

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


