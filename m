Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297609;
	b=nI30iSRmsJBLBOxoGXgcMbVf5qmmrgRsGCMuKosK1gPBvCZM2utEINBDcpI5KzK7RZF3
	 yoP+cDsGgZ9vFU4C7s2fe59NMXor47+1vHFre2pN3KGwvGT2OMla3w1lxIvICYyoDYXy+
	 JNwiKPQUoohDgOLwsFRbG6R8C0T+iLEv2rmAHxMpy47eS4V8wlxZ3dF6UIoH9J6Rv0KT8
	 680yqGwYc/xPfpth77zp0S5Msk0CgzT551k8eG96jP0LZmSugpzsFoNIw5uALE5nA+WuG
	 6/jRSZ6Ua3/W3jjdgBmwQ1a1yHQbi5SWy+DbbxBQwOg9NLGlO4Li8zfOwIW8qSsv+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LqlG0vFQqvTen6gutQMVVvOnoTYlpk8wYFWpWNgohJQ=;
	b=fkggxMEdTIv/QT2Ds10awoj7N8GuWyqj1tlAkcAFek18WDjtzJFuuc9rLV9chU4chF8X
	 FN9sRteU1e28ijI+bhDXMNEifMvUZdahN3j9hLMcxuaMKwz5PwwAqO83nZlThcHWwZZ+s
	 /XtI7F6bOfoq3oK/4+VQhwIUFsQnl/Atbg7V7+JWkfnM+JRyx8oo6exVYSmvkrSw5CH8R
	 LGAsKWcgI9R00RljT1Q68itktelXezZZPoXElLeaY55WGFsPUPTmHBr1GD7t7g1ImoqJB
	 PhnVignTM/sjhlAWjAVOUgagHp0zGnHprjCyKqWlbes9/ROu1fRN7N/ZrC/r6vElkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVHJkN8E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA47606A31D;
	Tue, 15 Dec 2026 01:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVHJkN8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BF91F00936;
	Tue, 15 Dec 2026 01:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297609;
	bh=LqlG0vFQqvTen6gutQMVVvOnoTYlpk8wYFWpWNgohJQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lVHJkN8E9NxAqcACOhCCF+IULm0UKnI7PNnVnYL6Sggu/Hlg4k6h+Uc8mSMtmJuRI
	 tJGUVr6cVL2jk3UhmjncWNluAiNwKDIl4MAuwZwN0cNpq2D7QmRtRUUCPoPDohDD/z
	 3nU2zmKfTzu1/PLbYn0tsAq1Mem4z/Eo/RNAu4r5SI0PrR6tXjleKWmWqdiMuVPn7U
	 7kA+DhYR7QQ65raUBXSSgJ2GImjtfZNFJibOkn+QvPYeQ1+RrdFoTqq4xvBZ4dTza1
	 mhwtQracUJGPxuaqIKKqLXfwcxVte8LMTuv3TLLQ+V+hwYNwAjRdvAA46K+t4Ck67E
	 9j7CENO/BCIgA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D543805DAD;
	Tue, 15 Dec 2026 01:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net v7 0/4] xsk: Keep the shared info of zero-copy buffers
 in
 kernel memory
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729760765.3778592.16492620200612408690.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 01:20:07 +0000
References: <20261210075229.2611142-1-bjorn@kernel.org>
In-Reply-To: <20261210075229.2611142-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de, michal.kubiak@intel.com,
 dtatulea@nvidia.com, kerneljasonxing@gmail.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 08:52:22 +0100 you wrote:
> A packet that AF_XDP receives in zero-copy mode over several buffers
> keeps its shared info, the fragment list and its count, in the UMEM,
> which userspace can write while the kernel uses it. A rewritten list
> or count makes the kernel read and write out of bounds.
> 
> Patch 4 moves the shared info into the buffer pool. Patch 1 makes
> libeth count XSk XDP_TX buffers one by one, as it read the shared info
> at a later bulk flush. Patches 2 and 3 fix skb builders that relied on
> a tailroom that single-buffer pools do not reserve. The generic one
> sized the skb head from the frame size, and i40e, igb, igc and ixgbe
> read past the data.
> 
> [...]

Here is the summary with links:
  - [net,v7,1/4] libeth: xsk: Count each XDP_TX buffer on its own
    https://git.kernel.org/netdev/net/c/c6bbbc54589a
  - [net,v7,2/4] xdp: Size zero-copy skbs from the data, not the frame size
    https://git.kernel.org/netdev/net/c/23a1fa73d5ad
  - [net,v7,3/4] intel: Copy the exact length of XSk packets to skbs
    https://git.kernel.org/netdev/net/c/8bf94d7d3979
  - [net,v7,4/4] xsk: Keep the shared info of zero-copy buffers in kernel memory
    https://git.kernel.org/netdev/net/c/4c75f44bd87d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


