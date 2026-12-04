Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360423;
	b=qimdVs59Ry8nn5hHeRe8MPl10jW/ztB4jXDzgooxBT9WDrYiyhaC7eXu1n4aVEp32DGG
	 8xxItv8YaKgJG8m8YVuV2NcRhPe5NMp/Mp9uLI+Q4cf4IWRWFCkaPymdAV57auP6pnSgV
	 QvBS4SN1N2oQhGy4oZwYng7S19aIU1uCskUHC0m67U/TH1WnKLdjSj27L8bVuEzEbldFQ
	 Vxh1kdaIrt+jNd1VmZBK0tP5PnuMv7uuuoUdgxwRgfEoFQCIQ03ki/ITvyWjfwhVn4HVa
	 GsG/VtfFfDeuYYWkKOY1lt/M2wlMDjqmhYpkPN6xa9cj7acBOSzzbdp1HdMZCXc2ttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360423;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KTRlNyVVRaIVde9eQ/ZinDmOluFe+7PF/cQslrJNc2g=;
	b=eeW1KEyxwqHE+mIdrcxsGAaYk0kpqmKG+rtFyqAXTBc7cYaT24lC+CxF+SNclJ15OB2y
	 kjmxiM+dM1USQCXNAFn42xlWJvn9VyZXw1p5yf+FvwXJeRLhjGCZKcnmOyKD4fyQuB0He
	 UtPfEYCb535n1Z418obDIDVDBXKn0/uIvDmQsW2YK+WX9U4ec+OQwGSUJTGOw89Ldb+Ha
	 zoB0o70RoLXZNMpEV4a70Vzs7sZfpLPfy0ePbTDjwae1C3tgOT1wbUfKmLyNZ6v2Dkq6F
	 /XclkefmWKYFk0g2lRWkL6sy6K3KmaCXo6CiZ2rOBWfLjTDJDWy9L7Ag9vRHP2S53tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrR31PUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A2760A262C;
	Fri,  4 Dec 2026 05:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrR31PUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EA0C1F0093B;
	Fri,  4 Dec 2026 05:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360423;
	bh=KTRlNyVVRaIVde9eQ/ZinDmOluFe+7PF/cQslrJNc2g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZrR31PUNRi0vOCflFqBTh62Hyh081Xa1963/JFAs0wZMHMDGAT4gphCzlXxB+F6oU
	 TvUjGPSxs0qdRsSGT6ODd4iXTrP4UgEleHKw7BA8sSX5BETUYX14RWGeTkIESPpmia
	 NPfyG/imuvcB+9BmyUpoxVF3Bsa3yurHkvqfLlNONXARdGpYdixBZoxvg4jBTfCQPp
	 ZwvCvYRIBW7XPfeywVU/TdNvsREldRP2duOY+KaEw6diO//rhFvAMBzTTvAxG2Cf9b
	 yML2kyxtBR7ahswtgHkMAV9oavLFTFK/67+I5A+/y8EYK1Q7NGFWp9lUC91PqJAP0e
	 jL+ocvBZD2wsA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9613924A7A;
	Fri,  4 Dec 2026 05:00:23 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/3] tun: trim per-packet work on the write
 path
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636042164.834438.4473263690195580302.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:21 +0000
References: <20261127141406.651406-1-antonio@mandelbit.com>
In-Reply-To: <20261127141406.651406-1-antonio@mandelbit.com>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: willemdebruijn.kernel@gmail.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 netdev@vger.kernel.org, bpf@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 15:14:02 +0100 you wrote:
> Profiling a link-bonding daemon that writes every packet to a tun device
> showed tun doing per-packet work its packets do not need:
> 
> - patch 1: a BH-disabled RCU section, only to check for tun's XDP
>   program, which only TAP devices can have
> - patch 3: the parsing of an all-zero virtio-net header without
>   IFF_VNET_HDR
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/3] tun: don't disable BHs for the XDP program check of every packet
    https://git.kernel.org/netdev/net-next/c/5bb057f3955d
  - [net-next,v3,2/3] tun: read tun->flags once in tun_get_user()
    https://git.kernel.org/netdev/net-next/c/08be71f2f858
  - [net-next,v3,3/3] tun: skip the virtio-net header parsing without IFF_VNET_HDR
    https://git.kernel.org/netdev/net-next/c/a3b420585716

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


