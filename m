Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793648;
	b=n5lRuot7z6u7P9osF0UboUnGVFTPm4XrVVCI6XudUn9+d4hJvaUG2X0sCHCWiaHMZ7tp
	 jzwCtoRM3tpoCncphom+3aaxJU39MfyXoktl9Oi2B0A/N7MJAl9QkYd/4kEvPn8L3JGhV
	 Bz9O/kjRS4lZtW8AaI0IwsqadTNSuv1QXTWZSusGzHJi6c1F9EGOdg3Fjc48D7fc22ReA
	 Eb6aopFNj3gyJ5nhkoNADmXziC6x6PIGoa7zKHF/UY3VH/h6FvzKmOeoOCoxtheDJOpfZ
	 3fPr5HMO9WGVutYhzY9Y9zqtEFRdgqU0KhRkHMe9e4ze970katF2ISMJIzmK503DhPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793648;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=plpiG0sVcmHo0BMsuK66U3d1H/VRKKeKF5vKSdFKdDg=;
	b=lOMR0DtFIyYxWYjhtMHOLX2bzb/kgF8Ew0itUcpsQt3iZsKV2mgokEi6pjNzFU7Au4ka
	 B+3/64CTGDYUyYb3cF8Q4nQBXeF8wUYJBPN6aY1h4LCnUvtDNqKrnYduscgSwkaEAAozP
	 niGaprB9YJUWxdNy1oxiAn2/izDhHCATjf70nGG/7860DzTPoO3j9wCy3Om967HJJdj+p
	 MNtZWMoQU2FyT4Pbb3uDmmb5BAuYoeukCjJ18KYHOGmU0U3jR6SHZz34+UyfRYlRnscwo
	 jCxusdrzZA+ZoUKnCDMQAHjK09sGB+HfCJnFsz+Krr5BEP/NT1cFeE6ogMCNxnMDw+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHSFGziY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502E8606A333;
	Wed,  9 Dec 2026 05:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHSFGziY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06A01F00936;
	Wed,  9 Dec 2026 05:20:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793647;
	bh=plpiG0sVcmHo0BMsuK66U3d1H/VRKKeKF5vKSdFKdDg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iHSFGziY+LXgixBlUlYSE8yJ0bHSlNMgaW5XCe685Nxmzr0gB2YtYMgjK9KbK146R
	 xuWCetPbxx1gNISxT/9O5C+DcTp2YvYVg4uSHo8nfDIQ6A5MPo4LwCmD5ffKmtb0Qk
	 5RMRQHimGnmdqWL3iIC5QvkCrL9vLVamac5O+mYpCzqCuRNTMGUufcDNi8+UYxchFD
	 RY+4B526oDcEln086ZpYBYLXFXaZwxBMdSyKCIwgyO88scASzyO2r1xyJE5ldmYSxG
	 sLDVl1XNoT7Xmk8Khy0qkgZcSf4dPBi3r6FBVPbMUOaen1IWvhC7w209Y3nd/5CeHb
	 uVGyCR8sQUcLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D603808236;
	Wed,  9 Dec 2026 05:20:47 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] eth: fbnic: Support XDP redirect
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679364639.1636849.477268778823454285.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:46 +0000
References: <20261203180924.3862144-1-bjorn@kernel.org>
In-Reply-To: <20261203180924.3862144-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: alexanderduyck@fb.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 willemb@google.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 kernel-team@meta.com, sdf@fomichev.me, horms@kernel.org,
 dimitri.daskalakis1@gmail.com, bobbyeshleman@meta.com,
 daniel.zahka@gmail.com, mike.marciniszyn@gmail.com, hmohsin@meta.com,
 leitao@debian.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 19:09:21 +0100 you wrote:
> fbnic treats XDP_REDIRECT as an invalid action: it warns and drops the
> packet, so programs on fbnic cannot redirect to devmap, cpumap or
> AF_XDP sockets.
> 
> Support the verdict and advertise NETDEV_XDP_ACT_REDIRECT. The buffers
> of a redirected packet go to the target, and a failed redirect drops
> the packet as XDP_ABORTED does. Each RX queue flushes its redirects
> once per poll.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] eth: fbnic: Support XDP redirect
    https://git.kernel.org/netdev/net-next/c/2272edc1d2b6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


