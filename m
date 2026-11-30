Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010634;
	b=X+/WYbr4YBZTJ4cTO7t4w6prcsIJMghX1GC0iw/1z9Fkn542XJMAWP9YOaYUPCeWUAOT
	 f700QZyHGP+uKy5y0BFRPQqFeNl0XhA49qNTswzc9ZqvrT1RTNvb+wP/URAW/5nkbvO85
	 DNzhm9F7+jMtR7Hn5FvZMBfovu/xTx/4G/ftPcaUnf+fJz1eUO068Gb0nwouMeWjT18G9
	 JN+PhYZSqwxHDhupePXmRekj+TINlYqtZ+PThwwjaaSgKjA9YSREiPFnkOo/AmGwUq9ub
	 Il6sq01aI+1hXdn7BzvOYl1JkXPgFl/fpvg+zNRLm48AiaIE8BBX2GS/1UJwYsIzWRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010634;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hzcjdjNbRapBm1LdlMQQAKvMw9S5j0yo+XejOQSafCc=;
	b=wRGBiCpKy81CF2JmbdRsT3NolH3b5Ebist0njMOd3v0rNvzo4ucI+Goj9MnL2HVuT29S
	 CJipOYWDHM6edgpitbvgYDoBpOtVBOyFVPxEkw1DDGP/8omv9mcMB+5PJEr9EXqnJN3y3
	 tLyVvpx7z9fG6Z18u5C/pMHqlStKY8Y8eAZZ2PffGNZ83RRw+EvXMSS/JYXOi8zdX63nE
	 xs4QFrY7eDpaVMX+8m6akRF3gMEI44/Br4kAb5TT0BuvM8c3kF70U9ut5Rczqh0T9H/o0
	 f8Py6qRYFmlRKIoSAwCYtY5H8fu7nWhcQq0v1OQbKnKdbEK8jZJYDVBVfWcD1Y5RvnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEDMiy7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372CE606A334;
	Mon, 30 Nov 2026 03:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEDMiy7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8EE41F00925;
	Mon, 30 Nov 2026 03:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010633;
	bh=hzcjdjNbRapBm1LdlMQQAKvMw9S5j0yo+XejOQSafCc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NEDMiy7HRGfsJRJtjfhGRs0oWV3uCkbtxUWGB/lyyGMkW2SDi9vNcJkUYinVIKLak
	 iDMLn1N20UBB6rLD11jNeGAmgi4/godMICwTbIZdKP1+rF849ZDbZ5am3aaU5Fr050
	 eyMb6V4upq+xqk+2mPdCNO7YS+12F0OT09Vk4z4yoqi0x4o0EIoTDaL+lrZwCvMJ5F
	 a7Kr1RCvoZOB74BKF1WSSVdu8iwsrfY72mtqHd5E2mTYjQeucG4R/mcqRalrTfzO0D
	 hAFixrhWMiG57N+1mqMpXqFqiF1cW8UrkhWNtKwSiLxuk0VHRD1vV/gHzQoUppVOQc
	 q6Xm9aFQjV8tA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE775392EA7F;
	Mon, 30 Nov 2026 03:50:33 +0000 (UTC)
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
Subject: Re: [PATCH net-next] gve: add rx_critical_low_bufs ethtool statistic
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601063224.3033121.14681537722765051061.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:32 +0000
References: <20261124223009.331936-1-joshwash@google.com>
In-Reply-To: <20261124223009.331936-1-joshwash@google.com>
To: Joshua Washington <joshwash@google.com>
Cc: netdev@vger.kernel.org, hramamurthy@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com,
 willemb@google.com, przemyslaw.kitszel@intel.com, maolson@google.com,
 jacob.e.keller@intel.com, debarghyak@google.com, nktgrg@google.com,
 eddiephillips@google.com, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 14:30:09 -0800 you wrote:
> From: Eddie Phillips <eddiephillips@google.com>
> 
> Commit b65352a1bac6 ("gve: fix Rx queue stall on alloc failure") added a
> starvation recovery timer to the DQO Rx path to prevent permanent queue
> stalls under severe memory pressure.
> 
> Existing allocation failure counters (such as rx_buf_alloc_fail and
> netdev queue alloc_fail) count every individual failed buffer allocation
> and do not distinguish transient, recoverable failures from severe
> buffer exhaustion where fewer than GVE_RX_BUF_THRESH_DQO (32) buffers
> remain available to hardware and starvation recovery is required.
> 
> [...]

Here is the summary with links:
  - [net-next] gve: add rx_critical_low_bufs ethtool statistic
    https://git.kernel.org/netdev/net-next/c/81159a672c33

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


