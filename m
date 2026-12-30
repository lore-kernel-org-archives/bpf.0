Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598475;
	b=LuyzK6V44zBgjc7mivPSo+6zQxH/fLuGH3zeex6bXfQSZiU8xHBl4rRkcFKvrTlWsvkc
	 rNxQhJ7JC5Saw6S1FRhuNtzmjw4QK7b1YCexh0gD6cSCfISUHHgkblZ5QGQX4Yedpg0ya
	 j5Q/geOEpZdCPT7cqo03D5FBN+iMhQsB5J5VyPaBPfta6caeS8UQ4IVNdszvWDp1MIMTB
	 YoR5mPZLqC+ma9BGH2RCa2k/6RfW5c8ouV7kYATC74DlaPN6afUSPR917dgl8yqi4fPEl
	 6fMMG1RTk0A5JKyDvjLqOS0e9frU01DbHVIR1kgKksum1JoVnqAlbMwFbccGyK004LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598475;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LAQ72x5vK1NZNpELMt08Ie8IeSimmK7w9dl6Qeyf68I=;
	b=wPBeO+V80+F6H+4xJHqy+t6iaiciqyacbbPqSc+ndyKr6lCY95AURx3ZiHbOOGGWJmRX
	 2rhWBmB/8HJxZjlz3Pal4KRcNjDG77xT8xGqq8Ls4Fy9J/3nLIoSItjMhTadWXzbOFrLV
	 oyr36JzXdySsqrzNq+w//ALN4ZWbfHn5kg0re6lHDrIx60baBXnZh1j8FX6fIWzk7ksN2
	 yoK9r3FusqVQvYzn8RKkWqCqNLDQFVMa1CPJITwiViARg+QJeTB+TtfQ0wnGGMJPA0I0p
	 mjhTXvvU/KaUs+S88uDBpAIAacLhV4ki0W/qikMEY97SkHOssr0RjvIm/I3WGd9l58w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBVPlFVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE33F606A684;
	Wed, 30 Dec 2026 02:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBVPlFVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462FC1F000D9;
	Wed, 30 Dec 2026 02:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598475;
	bh=LAQ72x5vK1NZNpELMt08Ie8IeSimmK7w9dl6Qeyf68I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eBVPlFVyb7DAcv72R66LDmKDCUXtc3y8h5M4taqYsfcFMo9FZaiEjCrdqS8kNYoSk
	 YYHznkUkIgPmBlZky89+WgA5aojsCqj7stpTUERuGpmBNTKW03ZoQ8d9qxHv+1nEPE
	 wz1jxl5DO+rNNDOoZdAVS9CuP4joZ3tCPEIWfYCO2UoGc/9kUwLtFCOmZlhj5r9lrh
	 eqYFQ3uUNvUK5Ei/M/gWF0kJWcmDwc4oBLWCXf/bqy1oUjKzmbIueeh9MPckBfZsI1
	 MYfLybLF9meaxdThv98EFrladzG+9hKcCPOPBLCKNAvEKFR8nRTfqfeC9aF1ebVSXl
	 XyAkAuHKIz+Ow==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CDAB380820F;
	Wed, 30 Dec 2026 02:41:15 +0000 (UTC)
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
Subject: Re: [PATCH net v3] ice: set the Rx buffer length of AF_XDP rings
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859847378.3146947.3096289558418609989.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:13 +0000
References: <20261222210521.55541-2-gsmecher@t0.technology>
In-Reply-To: <20261222210521.55541-2-gsmecher@t0.technology>
To: Graeme Smecher <gsmecher@t0.technology>
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 bpf@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com,
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com,
 michal.kubiak@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 14:05:22 -0700 you wrote:
> Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
> and the NIC uses the value left by the page pool: 3712 bytes. That can
> be more than the room the XSK pool leaves in a chunk (with 2K chunks, or
> with UMEM headroom), and the NIC then writes past it, into the next
> chunk.
> 
> With 64K pages, chunks can be larger than what the NIC supports. Limit the
> length, as for the page pool.
> 
> [...]

Here is the summary with links:
  - [net,v3] ice: set the Rx buffer length of AF_XDP rings
    https://git.kernel.org/netdev/net/c/dd117a2d3686

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


