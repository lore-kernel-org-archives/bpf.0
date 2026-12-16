Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392412;
	b=vrVhkkytssMKNwIgji3eFOVByl2PH4ONuAt0X71pAXSg/kWbhRxi0nsx/XxzlfZvQ9jL
	 St4FpCLqVZfWzwdJHF1Q/VfPibeaz3y9iZ/nfVuHt+6qktghkrPRwyKYGdeg5vUzkOV3H
	 SxOR3qKcG/E6Sve0iZ7OhlCLvykJicK5RRkfwEf6O0vN5axazBj+uPohs7eFRJuZZ64vw
	 3sOxBZB2rNH3zO9uu1WADWKrX0pzbr+Pzkbhko/npj2PEopjAbJdkZc2YRQLKYxsdJeAU
	 ijslxgj4NX5gC4+QiVSNWbwaTeDXB7NoY6kpUfI2mjLsHmJRmkzDGeTcKl/e3e4029Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392412;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+MkY4iWjI8HKsxolyiZJwq7fqqGF+/AJL8UxGsn6w04=;
	b=F4r3Pr9mBjb3fYWc7lNglikEwMjKcVx+F7tM1y6Jqw1HJSI9oIdgVILKOfQlSTVzgLAO
	 MfoB5DO7df4cOzmVlY+bg4/7vR9Np2wPF+RRvTuTh4ql0yffm8qzQzeAnNCw5hql8i0ln
	 S6Ty4alNhK7Izak8nf5gmCHMJOGsnYMF06z/NlHCNAMZU97em0M2w12q35iDR3hV6B2Ng
	 yq2/sSTE939Tvg9fm81XS03d0ZPXJHu/V/gTkh3Sog6lW36AVd5zn0OWJrMBPB1wPShda
	 lUcXsI/BYH9eLLqPQ0OxKjJ5DHFmsLgNLI67kiDXsbZqpPxEEAwDdEIhbu3mCWs7Ttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhcbxiE0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1AF606A681;
	Wed, 16 Dec 2026 03:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhcbxiE0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2720B1F0156B;
	Wed, 16 Dec 2026 03:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392412;
	bh=+MkY4iWjI8HKsxolyiZJwq7fqqGF+/AJL8UxGsn6w04=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KhcbxiE0Ap9GH6lp7aAhH0oRhlwOxeekeZrLR95OBBAZYtAmwhjn3kqH1hg/8AH9d
	 LAkHridbcSFRSFL54JGnenK9UylAxgb2d9XDtp+EW9ABiQ0YDxVmKC9vjp/9lu2urr
	 jYIlEDQAqoGho/E+3ponXOkI6+gpUmSrlbgmdhkSEadrpbiCgil0OHLHBZd8u4ZbDN
	 P8pOxCNnc5vJUbCYiOQOOZEFEAn8IOwN5zBqtdKsGyc1aez2ZHv6sH9rR+bWiplNz2
	 +lCruaKt6Y+40p/9Qwq/TnPpjiyyZ1fVvRrjhD2QFHDv/48CrDUAJiZSH678VUSUw+
	 xqiuY46ZwliHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA5E392ED48;
	Wed, 16 Dec 2026 03:40:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next] netkit: Add software tx timestamping
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739241072.837537.15294807844496140478.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 03:40:10 +0000
References: <20261212085133.146378-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261212085133.146378-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, willemb@google.com, daniel@iogearbox.net,
 razor@blackwall.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 16:51:32 +0800 you wrote:
> veth calls skb_tx_timestamp() in its xmit, netkit does not. A socket in
> a netkit pod that asks for SOF_TIMESTAMPING_TX_SOFTWARE gets no
> SCM_TSTAMP_SND for traffic that stays on the node, e.g. pod to pod, as
> no other driver xmit is on that path. Same for the SND callback of BPF
> tx timestamping. Traffic redirected to a NIC still gets one from the
> NIC driver, since skb->sk survives the redirect.
> 
> [...]

Here is the summary with links:
  - [net-next] netkit: Add software tx timestamping
    https://git.kernel.org/netdev/net-next/c/a8cc5f546c9d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


