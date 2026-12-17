Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502206;
	b=O8nBf87mtxFMGPN6uoiNjl4xmXtEsOgS4Y1YbS1QcyDhz1YME/NQl/d2gII8qTW7/gO8
	 2f5Fx5oj4h4Ivumh2fSUvIlXiQ6ANCv/kgMRBM//Rs++a9d/Zjv0u6KXBY0Wy3RfXGO8K
	 imSGPyIJkr54FeRuQskCtFnUoz1DpYtxGy9APAo4gXv71dw3DitBeWJvDkbg106I3lCdT
	 IoSS5ngawvby8tIqN9cJKiJrgK5x2zMQqpOZwbe2OfNd7VTKCToqshy7IqljDxY8O4jsT
	 j8tJ3oCeIrmxAZUc1l/mTn/NyAo03/yjYXuiLtI+cmHalyJaRPFg4Kd1Xc0x7GR7bfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hp/v73JkvuL+s8UDow2BIAqB8M/u18kkFCbMryC5o8g=;
	b=bZg+smrYGhU1pHUzsVW1RegF4chBR+ZxrHc6inlmqn1CmctirDk5JrIGhF1/E4m+QnOZ
	 vUIM+u6mPeww6IVvkBPLxDLI+zLPe+k1pXo4K2aJEuWpGgqz+cMOkSjjHI28ONMtayclv
	 1KWKarkplIe54LimA/Vav6tQFsgsNfXZiypPrXZSI/+Tqk77ECwvfAV+XwbFFGTuTk5CV
	 puZL+HPiqfbjXtjipAXvTkfeN4QLKvp+UigkXijqIWRZX/E0PnfbV3Kks7Asosy6/HBTD
	 iUHQKhF+SJ5oMVpUztoECXjTRiCJZdeS1u1KRqya8TtSuHM96F1BYNaEVwqkd6n2QSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dph/Z6XC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DF1606A693;
	Thu, 17 Dec 2026 10:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dph/Z6XC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16601F01571;
	Thu, 17 Dec 2026 10:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502205;
	bh=hp/v73JkvuL+s8UDow2BIAqB8M/u18kkFCbMryC5o8g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dph/Z6XCAKmILNsZr6hP8cR/mAvjlhd4rpYnxMa6vQe5xgB8JTn6oUSiviyI1DfQt
	 wdtBfta/j8kXWyfUTJF39lDkb7OL7DWUMfx5Pv14Qi3Us6I9Xx/538XvtPtGzItPN5
	 UGe/m/Uqf5jMbof2ndSNJfDvkloiJACLGqXFSW/BTQXu9azSe7mo0l++sp0KUT8P5g
	 0iCEdto4M4oqJ6Q/63tQ16+50zk8u0OR+2uIVaoHVz7PUKZylUYTevzxMDkmNbzSBl
	 zdvhhUPv/cD02bwrixSyd9XdgYJJqQFxNiDsnwyHdis/K71xgKTR2AP5GMrKicP8pD
	 KctdyrEj2dZew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BB9380A958;
	Thu, 17 Dec 2026 10:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: neighbour: skip the stale dst lookup for
 a
 redirected skb
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179750220440.2286846.16148080203897111815.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 10:10:04 +0000
References: <CORE-J9UK.v2.r0.20261205124820-1@mojatatu.com>
In-Reply-To: <CORE-J9UK.v2.r0.20261205124820-1@mojatatu.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 bpf@vger.kernel.org, ast@kernel.org, jiri@resnulli.us, victor@mojatatu.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat,  5 Dec 2026 12:51:14 -0500 you wrote:
> Alexei Starovoitov suggested guarding the re-lookup in
> neigh_update_process_arp_queue() with the skb's device instead of changing
> every producer that steers a packet to another device. This is that guard.
> 
> The issue:
> neigh_update_process_arp_queue() re-looks the neighbour up from the skb's
> dst, because shapers, eql and sch_teql can output a packet through a
> different neigh object and it has to be reinjected at the top of the path.
> A packet steered to another device by bpf_redirect_neigh(), or by an nft
> "fwd ... device" rule, is parked on that device's neighbour while its dst
> is still the route that named the device it arrived on. The lookup returns
> the neighbour of that route, so the drained frame leaves the parking
> device with the arrived-on device's source address and that route's
> neighbour as the destination.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: neighbour: skip the stale dst lookup for a redirected skb
    https://git.kernel.org/netdev/net-next/c/69a014e502b4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


