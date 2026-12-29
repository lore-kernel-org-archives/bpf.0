Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585207;
	b=sDLOYm9JyymAfZe8B8xT8/Ii5i3j2oz8ZCO1Oh/ljuTXFsnCrbfutLC3B+Y5y6ruclqO
	 G61+EyylXs/+xP/6ygqgj6V5tfyU2sE6SG68rlsepK5dzyS39c6KOlMK4xfnRe9s1FODn
	 a7MfHKuzYynJaOkZnpHL5Q0lT+33bZ94tQ6vYkl68S5jX2P/tAyrXKstNKfs9hkER20Mg
	 FwYYvXfVjlORQ+hi/cunKLfDqO1rQOZjbqDKjCllATtR2ljWJKMR6oj/53MdomV0Pc9Q2
	 M6D/4n9vYL9chHTv/CWBI28Aein8TcIxsud09q8/Q96cY6a5EXtvgv+tEwJk+DcmoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=1jFpgIWc4gkt7hpbP1ibeMhvsNVwMBzOTbUg49ODhnI=;
	b=pP+fXakNicJCSIq+8FO3kNXMs04lYk+sZgosLAIUCJ8JhlghNB4+obAUAEX0v76bW7ba
	 DtR3c4ERG78OK4/YASD4TRtK5ZdCz4EZnr21p9tNqO4dLdi10kWC28kM324/f5eIUXKQT
	 03sfLM5ekIqMge4J56+N4ydxiZRGNpDpNx2x/PRds+DHH71mZAoxEyWRUPgDQa37K/5lz
	 jHpFFOY3Kl+GyOLKS0Nexx4ls9d/O6QN33zx4W6hRu13o2Sc/4N5eTvcsm+GwShIGsqvJ
	 6EQ0SpIPidnR64+/dKtjr+mjFGwNsIrCZTDPrm30SeP3yAiO8HFK1PirJ/hxKmZs4Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiUTL+Sg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C09606A31F;
	Tue, 29 Dec 2026 23:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiUTL+Sg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 772181F000D9;
	Tue, 29 Dec 2026 23:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585206;
	bh=1jFpgIWc4gkt7hpbP1ibeMhvsNVwMBzOTbUg49ODhnI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KiUTL+SguwayeZSWRJLWCDJ14+v2HcBrD1mioVZXTHwZKTMTiRa7k4MujLrXx1FMJ
	 x8D9TJxBhmtn41GkDvu2669vw9GRAO+S5Vo2GFY0edy2WgIeQwcUrjn8N/LTHwIpne
	 m8z3IcxEZHaJYb4grz55KsuJcTUXRpsJz72wLHjIkiYcLvYNNGd5gXzAL6Dbc4lRZz
	 xmOeKZsAbx/G555Jqt4Tjkb6LYS3T/CIIdfQPiAEmg/yF3q8s2gkD8isCR4Mtka5ON
	 WBLh5zEyB8YwFltdtqXVAdUsXeBMOhYV7byPr/kPN0910UyhrIkDCC7tGomDZmX6OT
	 0/gSHOsZ0GVIw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 67F43380820F;
	Tue, 29 Dec 2026 23:00:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink
 policy
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858520505.3100008.14667417454640042428.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 23:00:05 +0000
References: <20261227092827.19088-2-bestswngs@gmail.com>
In-Reply-To: <20261227092827.19088-2-bestswngs@gmail.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: daniel@iogearbox.net, razor@blackwall.org, idosch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, bpf@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu,
 stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 27 Dec 2026 01:28:28 -0800 you wrote:
> IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM accept any u16 value up to
> U16_MAX and store it directly in dev->needed_headroom and
> dev->needed_tailroom. An unbounded tailroom forces up to 64 KiB of
> tailroom reservation on every locally generated skb, and when
> LL_RESERVED_SPACE(dev) exceeds U16_MAX (for example with
> IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
> skb_reset_network_header() truncates the 16-bit skb->network_header
> offset and leaves skb_network_offset(skb) negative (-65536). In
> neigh_resolve_output(), __skb_pull() converts that to 0xffff0000 and
> moves skb->data ~4 GiB past skb->head before dev_hard_header() writes
> the link-layer header out of bounds:
> 
> [...]

Here is the summary with links:
  - [net,v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netlink policy
    https://git.kernel.org/netdev/net/c/a9187d012cab

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


