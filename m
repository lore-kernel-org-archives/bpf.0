Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598472;
	b=iAq99/AvcZgSJwHMWUo8P0Ip6G2Ar+GuFRhTzmuO46CJ5tuMAkcDuu0ZVZbmQaZVvIbP
	 EILjUVEoZP46GVG+2pNxkKBJObowwRo7nG6Exgw9sLfRbwUat6mwP9eZ333bZQIm5sSPO
	 7d/EvTUlk6YoaJALpabhPJGx5iu+riFxwszHtxxNPoooMeE8Nle8zyqC+4WeU+NJY7902
	 wTqm4Ijlur6V3KGJpXvcSlZTuOEtX7LtT9mu03a2WPwhFjlCh5KFZcfo8cTOyqzE3cs4H
	 ekkNkua/FHUeO03T+5OiCnU4U8cMbJ3gbB1n/dLKuRdFfzrrf3Opoe1VGnLOanfMywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598472;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7ZwAB/EYlJioxPUP3Tp7g6M6w349/AzZvdp9ClxF5wk=;
	b=LYa4eBKHrZOmqgoopkdbO40NEZewnaRGC2SXupu1iw2i2cOD3VoTY35d6PWr5X3HlIq+
	 Mi9RMHRsJg8+WDXSms1mOw22jzZlgXFy4/l9FUSB87nyJK1ZqVXQCRkfHwJCQo10J/7sQ
	 Zhv6Mukj5DzhK0kPbc4FW11dXZFp5+BompYzmQq0NGwQXp6gapqL5NPZRQ7R7Ij1VJ1gZ
	 foG8gbmmJh9uqKqLWSQ4BtM5w94SgH88b5kN3Dz7VQebsJZffa+Pb7P61KgOyhG2h7OXT
	 3HKn7+rvGU6JTyF8h2SXgWU0JhM35YdEN7H8/AbsP3adTdrs9zKADArkFoftBpf5A/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsF4fGsx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B64B606A68D;
	Wed, 30 Dec 2026 02:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsF4fGsx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4546F1F000DD;
	Wed, 30 Dec 2026 02:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598472;
	bh=7ZwAB/EYlJioxPUP3Tp7g6M6w349/AzZvdp9ClxF5wk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RsF4fGsxWo4GFWLAO8F1PLyZtujPJccScnZn5D/e+sfskPMdAMo9kICMwaeu/eBCW
	 4xwSABjF7H/SzsSnmvzElC6UMh+EFIOdhf0izxYAE90wUQjajsrezTry9GliDMQL/b
	 NPt6Dm36Qn3xdsf5gYzkL3NCAMIZBrwy5h2ssL/U69jErWuoDoIpzdSsyOgCHfSjEL
	 hsKdtd9Kk4/aMSHE8lngTh7Qh0Z5mSeIgMW0YxtkobxixYckTM52DrSYyqNXsZRUfC
	 f0eVvbXImbYSf0mvzDvHneQ/jkd2nYX/TRtlNOEdKRmLWBMuAuMvI6Av/FHUdA26hF
	 Kaq9/PqDZrJCw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CCD2380820F;
	Wed, 30 Dec 2026 02:41:12 +0000 (UTC)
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
Subject: Re: [PATCH net v4] net: stmmac: bound XDP TX buffers to the
 descriptor
 length limits
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859847078.3146947.5353559988780204464.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:10 +0000
References: 
 <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
In-Reply-To: 
 <20261223-stmmac_xdp_tx_unmap_fix-v4-1-b0358259cbd8@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, boon.leong.ong@intel.com, wens@kernel.org,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 13:59:27 +0100 you wrote:
> The XDP TX path programs each buffer into a single TX descriptor and
> stores its length in the buffer1 length field. The width of that field,
> and whether a second buffer is usable, depends on the descriptor type and
> DMA mode:
> 
>  - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
>  - Legacy enhanced descriptors use 13 bits (ETDES1_BUFFER1_SIZE_MASK) in
>    chain mode. In ring mode a buffer larger than BUF_SIZE_4KiB is split
>    into buffer1/buffer2, but the XDP path never programs des3 (the buffer2
>    DMA address), so the DMA would read buffer2 from a stale or zero
>    address.
>  - Legacy normal descriptors only have 11 bits (TDES1_BUFFER1_SIZE_MASK),
>    and ring mode has the same buffer2 problem.
> 
> [...]

Here is the summary with links:
  - [net,v4] net: stmmac: bound XDP TX buffers to the descriptor length limits
    https://git.kernel.org/netdev/net/c/b7c4466894b2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


