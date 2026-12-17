Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478811;
	b=IPSzW0w2+SLnHQwmJS61krCDDUPJ9pVhcuC6VnmzSJ288VpSdXkan5ohPRDnp9zQGa2e
	 Qpfot6irEAMxvQvPE9Dd8iI5PdxmKYWX4WGPTGgfxc9+iWFJuOXvQ7Hvt+/cqzCNY00s2
	 QEjwYx5j3fjQOSL13yXfhclnGSLwOywLX40oFwJOwHqr0V8ZxT06BbXvsZJnd91F9PkXC
	 jfffISDAx0bQnbtbTIglrwBqjMkW91D0zFjwCUmFqF5Ki6TljFQAldrgeQQE/3U0JGGg3
	 IGVK/n0zrstzmWpH5UW1AMot2yOoqfeneaNNl66cULerehTrcwiEwf0F2ETBTBXWEjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Kn4/9F6W9xc3rqIY3JUKKiMXI2BEFT1BE34Lp2SlA58=;
	b=D/qoBOMA+frLB4VgK1UCSTC5BW8oG+PzIkB8XsvKqjHO7Z3QiLQDMfMOzW4VjEFTfW+u
	 j8uv4WXp3ZTUjxcrvvoKYSLQyS+G8/C9QHjAGzg8H4YRNVjYkaBMGywscmuGBTexi1eM9
	 pDOS5gPOdFdYmSwuWo+S9q4rLJhCW2nkQ34QjqJLHWxnMUZjg26rW8WPNNS40/Fivz++v
	 vt30UvKAiEyt4Asw0HthWhzlWSgJSH7NUJIH6KTd/Xo4hkvGuI4JLyjS3++PJgSbvJeZ6
	 WHVhlit+mZTSvxQxiHkt7uf4I9gUyoGF+vLoITF9SQDy8B8FS/8g9z6oZAL11yncZ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6fBzRUT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AEE606A329;
	Thu, 17 Dec 2026 03:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6fBzRUT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24AFC1F0156A;
	Thu, 17 Dec 2026 03:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478811;
	bh=Kn4/9F6W9xc3rqIY3JUKKiMXI2BEFT1BE34Lp2SlA58=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=f6fBzRUT6hLXRONusc3NIDKxl4q0Nem/wb5yYAfgQPwj/FV76B5KNSBrGlEY35YF2
	 8mD5L5Bj1oXlmGVFdDDybi9Ezeb5kn9HjTdS15cB54szmWFuLO8CNDyQldXTaqR/Db
	 n6wAPBhApCCxip/wLwxlWhj9L+d0AsuaUjZGV4p85pbyInrsYg31lDj1G6YprtQ9wq
	 9q8U8MhU8xTZRD5HK6KagmRyCaAlbk+d/LDANYROA3GhE3zMUg/aHJBG6xuw9lcDP/
	 HQQ65qJu+AiGwhU6AIfVAJOVrADioJkx59wFMrMMEs6siKS6Cj/n2jSOrrZyzxlHs4
	 RMrY1pH6DMSJw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA8C3808236;
	Thu, 17 Dec 2026 03:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net v3 0/3] bnxt_en: Fixes for queue restarts
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747880970.2097651.683360463166440082.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:40:09 +0000
References: <20261214133447.3099126-1-bjorn@kernel.org>
In-Reply-To: <20261214133447.3099126-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, michal.swiatkowski@linux.intel.com,
 ajit.khaparde@broadcom.com, somnath.kotur@broadcom.com, horms@kernel.org,
 dw@davidwei.uk

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 14:34:37 +0100 you wrote:
> Fixes for bnxt queue restarts, which upstream does when TPH moves the
> steering tag of a queue's IRQ, see bnxt_tph_update(). Patch 1 stops a
> restart with XDP from resetting BQL of TX queue 0, which crashes in
> dql_completed(). Patch 2 stops it from allocating aggregation rings the
> device does not use, which makes firmware refuse the next ring
> reservation. Patch 3 returns the fragments of XDP_TX frames that are
> in flight when a restart frees the TX ring.
> 
> [...]

Here is the summary with links:
  - [net,v3,1/3] bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
    https://git.kernel.org/netdev/net/c/1b038973466e
  - [net,v3,2/3] bnxt_en: Restart queues without unused AGG rings
    https://git.kernel.org/netdev/net/c/8495ec1e29dd
  - [net,v3,3/3] bnxt_en: Return XDP_TX fragments when freeing a TX ring
    https://git.kernel.org/netdev/net/c/6a892330932e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


