Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126407;
	b=sNm0HZ8ZFo3Dd43GMGXnjGATv1Unfy0f0JiaQSAnlM+3E2YVgMc7wzTFeuGL4Dg8dKZC
	 g/fSQnuwrhFztSxlyFJhJ4qA7zNzBawVb6BSpGL6QiQbV23aWSuvP95RXW5wtS0Kiidwp
	 2te5aM8Xa2ulITicYX0YSF/igjiX4/iOJyYq10Zs/56GGWyxyyOLZ5e7gCa4UUJ34zVhl
	 Z075/GkAZmKs/gaUjx+93E6IzddXOP9aiTiLGAzRR3sr4z6zciLD+Ozto4E6IcS/oICTM
	 ett10zD2C1zq5J6ICzYuSoL3/51V1voO0aabH4Pipi6H4jiaar9OZ2NR0LWoODDt6AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ks8SFYKYvqilKcQztcm4gRlnRR6QNiuRKVpriPa4Wkk=;
	b=KDT/UJTka1W5Vfdggr/fPtKgy9wSSS+uvje6IP1LjAKed+8GYliboC46YH/LiL9nIsH8
	 Q/RndJN8dc8wkP/MnQI5csy+2OXIJQknDep3rwpKKQYZtpciUmT+M4H+kTgonVZaz0r6Q
	 e+Tvp4ryuvOnMlPHaPTRuB/AnyTzEJSNiIP1aG/L7HsrmjOkrU1Lhw5jVF7OBmTEa2/4Q
	 jl/fTv+M1nfDB4khcNUKwaW5UZi+wNZrlTRxveHMvE2AKkDe/FD9TkPHoAUlaTEK+du9g
	 IQFJ+aX8q94T1mZbE74UbkbAcNZycOsCboHaih9JHl9dG8FF9VWId1JvB5bU4Cuo5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EmiWR/mz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02BF606A335;
	Tue,  1 Dec 2026 12:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmiWR/mz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2A91F0092A;
	Tue,  1 Dec 2026 12:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126407;
	bh=Ks8SFYKYvqilKcQztcm4gRlnRR6QNiuRKVpriPa4Wkk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EmiWR/mzb5NS8RV2NJj6TF9//WyhPW7WrIaZ26binZI6cjL26WvDh41aGCPl2/rQ3
	 zdO32Y2c+LZeDCYkOWkqpcmi3QKmegrxgAbVaM1YOaUAjk0zeexqpRmZZ/vKGrFR+X
	 ICZ/mQlTTMvNKUtFLCDU8faiNZsnYAK4HUGj1VheUS1TJFcZs32yfLRmvQPk5LeunT
	 JZKTX5ouggx8pSiAxmLy5nEIHYpKwwzMTfapbHrA9xyMUkxIl0mAztqQKaDpoLY2S3
	 mQ50kvdiiWek4TWSHREC3ma899ehaiacF2ZIWZ6FapUkLHlclUMFj0P4KywftWGzpD
	 18wG7LVpSy7Vw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7186638068C0;
	Tue,  1 Dec 2026 12:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net] xen-netfront: unregister the XDP rxq before
 destroying
 its page_pool
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179612640599.224468.4845447770690951692.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 12:00:05 +0000
References: <20261124091806.2736453-1-mark.syms@citrix.com>
In-Reply-To: <20261124091806.2736453-1-mark.syms@citrix.com>
To: Mark Syms <mark.syms@citrix.com>
Cc: jgross@suse.com, sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hawk@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me,
 netdev@vger.kernel.org, xen-devel@lists.xenproject.org, bpf@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 09:18:06 +0000 you wrote:
> Each receive queue registers its page_pool as the XDP memory model,
> which takes a second reference on the pool. On disconnect,
> xennet_disconnect_backend() calls page_pool_destroy() but never
> unregisters the rxq, so the pool's user count never reaches zero and
> the pool is never released, together with the receive buffers that
> xennet_release_rx_bufs() has just recycled into it. Every
> suspend/resume or backend reconnect therefore leaks one pool per
> receive queue. The pool never begins shutdown, so the page_pool stall
> warning does not fire and the leak is silent.
> 
> [...]

Here is the summary with links:
  - [net] xen-netfront: unregister the XDP rxq before destroying its page_pool
    https://git.kernel.org/netdev/net/c/98a283a1f3d6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


