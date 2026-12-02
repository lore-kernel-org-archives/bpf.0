Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173806;
	b=bJ+g8VuaOLGpuMDCCjhZBqKHngKF5jUPVCDCVrUxAx2cObJe2oJZZXn2MIaIkLDwgGnX
	 /1oUYqIl+FCIwf2ZsLUQDaf1yOjWsyG1RKKMMRLTydnBqPxer2EsmVwwbxgStccAHtYiI
	 7Z+/CW6I227CWZXydVQn6xMv3b4Qf1TiUi3t3HMeRd6Q32BqttGLUdz+MHYdbsuqKCopv
	 00w7WJhL0S1+GUzGJ6iS3kCPhRmGd5A25lnG/HpoXeIKDwAKlhD5LWEkC4CJgOIq0v0hp
	 kIQY2bnMu/WIwex9gp4A4+t8rbO0fD9wJqxBTX19Y1r3PcJXnpl163u5c5fQ7VgYYiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6EWhvkARIBlMz4LMrXEHOkru0INdqhVVTkgbn4TGr8w=;
	b=wx75HI3gUe42rEehTfj466fY7XDbHv9jJBJM5GIzspx42fludIPtzlsAq6gVg+gB88gX
	 c6O7ZyzTVB/gY1V16BgjRQ24dUfh6wRSLhHzHNylM9GZEZTDNkqGmF8Ar+Jt8v37l5A1e
	 T34MN6qivDRIuo77fF/69AHMb64ppE8PEgaxfq654AstBo849WrALpFf1yRI9yp76FVtl
	 6Na1ViDPejK6BMg5GD2spdnAWU9Vovk8wPu7X+H+QTKJmahn9pZY2oYQtJlZRVBKDHC0/
	 LPAikDrBobgbk6L+s9vxQ2H0g8RXl3Oek/tTGWrdib0wKOAKa7NSK44Hf3JN0WP9lkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOPWLXSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3E4606A31A;
	Wed,  2 Dec 2026 01:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOPWLXSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 046C51F00893;
	Wed,  2 Dec 2026 01:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796173806;
	bh=6EWhvkARIBlMz4LMrXEHOkru0INdqhVVTkgbn4TGr8w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nOPWLXSFjaeeARCrPH9XkTOo3Ybodnn5GBowebW6LgVCLgXKXW89jL/NEiIQQ+B38
	 H8z4NDAQ/HBhToU6POA8lQ0I7ZCYyn6tVcVcinIwb9OioETwRGbL7TmBsHsmOZ2rH3
	 J1wqXLf4mpy2CRi5qjzFNyLEMPeRkU/7BPovNjhZkcOFvyzRIHVE8P6sJaJUv3hudm
	 wDByQYHV7TKUYKxxNrGPVNSr+iNgYsNTPOO5FychxZSUDIvYf2TRmuVJuaJLn8GLcy
	 5wPe02/eLc9o/F74CPejxl60DxR2CTkVsIX+eoMDI+TBX1RXiqshfgonTcD5VNIyyS
	 q43yF7LqTznWg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8D7380821E;
	Wed,  2 Dec 2026 01:10:05 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v2] bpf: orphan prefetched sk on skb_do_redirect
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617380476.1101658.17935976492431712653.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 01:10:04 +0000
References: <20261201203618.3146031-1-razor@blackwall.org>
In-Reply-To: <20261201203618.3146031-1-razor@blackwall.org>
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 ast@kernel.org, kafai@fb.com, joe@wand.net.nz, kuniyu@google.com,
 netdev@vger.kernel.org

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue,  1 Dec 2026 22:36:18 +0200 you wrote:
> From: Daniel Borkmann <daniel@iogearbox.net>
> 
> A prefetched skb socket can be an RCU-borrowed listener or a SYN-cookie
> request carrying a borrowed listener. Redirects can retain the skb past
> the RCU section or carry it into another netns. Orphan prefetched skbs
> before redirect so later processing can't use a stale socket.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v2] bpf: orphan prefetched sk on skb_do_redirect
    https://git.kernel.org/bpf/bpf-next/c/23eac23279b6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


