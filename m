Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617814;
	b=E0B0usfwGid7wdg98TLZJVLgsrsLJq2PMIrGsTMqaknG5kwuJ2Vcp6PsKRBveFfiDTsq
	 ofKObO3kP0gzrlYguljhZnuMwCBIh2eUdXpsDP8PMIi9pHSVP64MdBYGilPEuMDlCNoBP
	 qtuJBRwtJIJbUtBgVuwLBMhYwuU6Xp8x39dBr0J8PNcvqldX9tVqIvTObtAlw5jAnHSm7
	 RqHUKKKOCo2MtXdp/3JX36X7Ko+HHTCrfZ/ToXnCSXPdPmc3ETPH5fovzmoR9iIy/T0MD
	 Jq+8/ZsQ8cwQuk7as/6ZbVOjXnOPNcCG66uFuKwAQdYjGCTIX8gNVJLvJ3/ELw8xyIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617814;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=zOlO6SGqLOngsXhsC179cTVwYOQAzejksw6LTe6OxMA=;
	b=TT4uxeZD8oeOlxYFBTxBHMUc3MliVIOiBNpCYZmxR3wXoedsJMUiVWp0sXxnqLnhyOhT
	 hOCSQNwGDyCZhpKqOc704wdXJIeMa182izkOSTnMSh4MXp7RwdGoLHZRFVtV9Cp+up+oi
	 ohNSr8c/32yRiZIYsIt9PoT3FOis7A9t9jSvczJzZ3l4pE0wK8muGSDPl3gm09f/kYdz9
	 8LOYcOSn/QsP2zWZnGrW8qSQEflpwwKlK2Nn+p2i9gieIwaZwIOHVy0rgbJFL2KFzTZ9+
	 dEehBR/THNt0dJJSQhL/f6bGdAJ4oo9lkZUDwfrfbARYX57X3khQNDSfxhC99XQAyQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrZbCyhq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183A3606A680;
	Mon,  7 Dec 2026 04:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrZbCyhq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D491F00A13;
	Mon,  7 Dec 2026 04:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617813;
	bh=zOlO6SGqLOngsXhsC179cTVwYOQAzejksw6LTe6OxMA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YrZbCyhqd6BmEN2OEiqPLOQFP/G2lHihXqoFK5XRhAHQRsL9VuXd/b3e1XO90KDTw
	 ufiYAZgotPIQXkhqpbPajJ/y7iIYe5i6qpje7Ly9Mc7RPA2+VtUp3J28j2CAvltRMw
	 BcgMuefbFFFY9i1pm2HO94lXLFqcsFA21+0pLX81TnCX3ahqXIidaVqenrl5Q1kvm7
	 yLaruGGtAco3nOQfU/aXYkt9a5lrDvbA7kPndhixLpcjNbP/UYO/aTx6K0UboA10pW
	 amwI8qS/hoFQ9a0VKqjpoFplnbmnjWWEXAe7eluqv+MKB9XMAE203LUgJSeh0Ha/6C
	 Ah2l4b7sp79hA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BC13808236;
	Mon,  7 Dec 2026 04:30:13 +0000 (UTC)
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
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661781215.3387864.4262140343375257412.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 04:30:12 +0000
References: <20261201091256.3000677-1-zxyan0222@gmail.com>
In-Reply-To: <20261201091256.3000677-1-zxyan0222@gmail.com>
To: zhu xin <zxyan0222@gmail.com>
Cc: maxime.chevallier@bootlin.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, Jose.Abreu@synopsys.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 17:12:56 +0800 you wrote:
> STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework and fix
> TX Timeout code") to mark the window where stmmac_reset_subtask() runs
> dev_close()/dev_open().  However, the flag is only ever set and cleared
> inside stmmac_reset_subtask(), yet most of its call sites treat it as if
> it meant "interface is down".  That mismatch is not just misleading, it
> is the source of an interrupt storm.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: remove STMMAC_DOWN
    https://git.kernel.org/netdev/net/c/86639dd80105

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


