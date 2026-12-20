Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784213;
	b=JDOsUuBKmczza9LNDAFEmzRnjsLQLwvIraaFH8qo+6WnIMNDWfCuWrn7mV3ZXk/Gb9gB
	 CeXdz4ccKHEtpjm20Uoq8P+Yq6rYPpyfh+nuLWKg+3rXZqHfqlfMEqe38kYen8+IgcuD3
	 hVJXfaLSj8kTPzShvPAf012BptlofNs+FjTEE0BbNDgakFrn+WfrKFB9/kjApjwxBIS7e
	 kcDrdmFa0YRfC6SFLmIM4Wfog3lkH/Wzibp7EZzVdYP2XsiXOBpzl7eSesQT/W+Lw4I7J
	 1XcV0EMJCc0wW/ra/KHZID5WGNg5Vim35/uguhpKUI+I64L4HYavEZtcoSN9QvNlyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=DPDbWhrZTF3uvZlmmBu6s/znHYhOga1PFVerO6I/yes=;
	b=EZA8yvazpVaPGQf7LSM4CsGWquNgnOZAv75WznXD7r56R/OzYlrpzobcLn1bvtmlOjgS
	 O0zVIUk44365StqP9olZhMqLtdBNkfBmdceynE41ummPTuQI62Ji7QBA+WSrLsgXHLjMF
	 YDfF+XiIl0+XKgCFT+eN/SZ1mub+ArYYz3PEKs6u9UHMI7tWLU5UI7eCRB99r35sUuc9y
	 zpZrrhCa5LB+UuTFECjKIyDcpJZ36VCR085eI3KcK5mc/x3RwKqsn1H6c53oQH8jnw0M7
	 dEPm47bFsDnQO7a3cCXeoF3RqflmfNhUVKz1iT39qhg8eKgLJ+PAHwQ+aD14t+CVQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EePghide;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7C8606A31A;
	Sun, 20 Dec 2026 16:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EePghide
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 002691F000D9;
	Sun, 20 Dec 2026 16:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784213;
	bh=DPDbWhrZTF3uvZlmmBu6s/znHYhOga1PFVerO6I/yes=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EePghideJvPozJrmTd76KNoJluMnkl+7Kex31kz6OEkIa7ZFpDgUl230a8qoe+las
	 FE8u/SExjmqbHZqrTpZEu7Zw9dJ/f3x6ZoWfPswFXblK6nnkJngxZzWkqjdB76Po8o
	 S/mw454FLb9pt6ksGA9nZ639sd7eTW8nU0xloSdKKZg1JsB3ze3w5FLZRPIr8WX60f
	 xXuylfYVpLac0JLClheI+3WMck0gydjKHo62Iy6GRSErA24l/utYl9NE7oGS9T+F/N
	 H9VvdHBLhGboqEn06MoJV9xBJg0YXVaQ+KJ2p4SwkHe9zmYIety3eOftYZDiAFgSxo
	 aVt24PiuyQuog==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9BE63AA9433;
	Sun, 20 Dec 2026 16:30:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v16 0/5] net: stmmac: introduce XDP rx multi-buff
 support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179778421150.2853779.676204617074415572.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 16:30:11 +0000
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com,
 horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk,
 willemb@google.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
 he.peilin@zte.com.cn, nb@tipi-net.de

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:05:36 +0100 you wrote:
> Rework stmmac_rx() to build the xdp_buff from all the descriptors that make
> up a frame, so the XDP program runs on the whole (possibly fragmented)
> packet instead of the first buffer only. Fix possible rx_q state leaks
> when closing/opening the interface.
> 
> ---
> Changes in v16:
> - pass 0 as truesize to xdp_buff_add_frag()
> - Link to v15: https://lore.kernel.org/r/20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com
> 
> [...]

Here is the summary with links:
  - [net-next,v16,1/5] net: stmmac: selftests: Prevent RXC from being disabled in LPI
    https://git.kernel.org/netdev/net-next/c/800541c66c2d
  - [net-next,v16,2/5] net: stmmac: remove software VLAN tag stripping
    https://git.kernel.org/netdev/net-next/c/5fdf704fbde9
  - [net-next,v16,3/5] net: xdp: add xdp_buff_shrink_tail() helper
    https://git.kernel.org/netdev/net-next/c/69bec03bfa4e
  - [net-next,v16,4/5] net: xdp: add __xdp_return_buff() helper
    https://git.kernel.org/netdev/net-next/c/46eabb3c2cb3
  - [net-next,v16,5/5] net: stmmac: rework stmmac_rx to support XDP rx multi-buff
    https://git.kernel.org/netdev/net-next/c/1f2ce5312d3a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


