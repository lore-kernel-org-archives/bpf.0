Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987007;
	b=NV7C7f8UqdiAe07vDc6RubZftXBi5eA0cTT9lRjSHhCL6IU4ujmP8BBUS7ovK2YP4qdu
	 Tm5sJUvfKkoRmulHy8NRVsX+0V20a4z521S6ABUwNl09fuC0TscOX2puOl1XWk+Syrrbq
	 Xns1HwzSlSCt2hoYp9OyGrRnSePrJD00fvm1uodPjjA5fN3MOKyJZ1nH7rHn75S6biQ8f
	 +yPYHfBwHbl1SXWNPf2nSCDYJ3Bhc2bv/Nrjyay+jDttvtWDZdhXWvqikUzgnohEbG0UW
	 OmNaDj5X6H7gALhdUsBwV1UJYzBzjtJ15h8v0TazkOQyB56vpmhCWuDze6Hh6tg55xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6E830wSLESzrM+AXiyvgMvKNnIMXons9Oa9wmb7nO08=;
	b=C/6xu0KBo3c47TrBII85XVDlQDZvVGY5Rja6GN4/uZpy/pBa7aBLSL4HgRi35goa2uMK
	 30AyjJ1N1nregMbZiv3UK+JMo1BS6OotP0CXO8tQm00799vGpifPWa4S8Aiks+bWhiUMv
	 OpHZ4omp631n7pJsQS+Z0OLofnUFRzPj4YrZGvbq8BPoMiIyTa8q34DQx+hfqj6amJ5yH
	 lpIa/K2SWftmP4apGvdZAtaRjTsPWnsmLbz353MYjY0mEtuCDeigBf9Hb9PKwxd83/TEY
	 Ecj4ER8hoPcoV8DBlsBejKMWRWz4bA7bJzk6/MKoxfj4nnroQQI2meLAc0YwWEiZydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuHqpDbL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE369606A31A;
	Wed, 23 Dec 2026 00:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuHqpDbL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD771F000DA;
	Wed, 23 Dec 2026 00:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797987006;
	bh=6E830wSLESzrM+AXiyvgMvKNnIMXons9Oa9wmb7nO08=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NuHqpDbLRbomYw65SxamS/T68LOm6bIV4vRlFBzs7rCle6VqyEKCc7IZDaDlULPgW
	 zsNH7QYMrJCSxbzravvQwKFs9Yf0MxO7hJ9UtNrd488x8vTSZu3gkkfZZhnmaBgxho
	 XA/0W7X5JXnhU2xxHWFwzMYLKIMGzBDrUurY9CbGbuFLTAgq9lc1NRyWL/c0DzIt6U
	 5L7pL+D+LVjGNHWQ1JJkJVIHzThw2Ihgk2AoppplROzW4RC2ORF7g5anEQa3h2z30D
	 pj0IGAmF7hSRaD0OwOFkWgOpQXtl4QbxnwuXJtlVbHiAFiJGGTL61jbK/27p+66bxq
	 SsX59DteyhLNw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCD93808236;
	Wed, 23 Dec 2026 00:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net v3] xsk: use pinned UMEM pages for zero-copy Rx frags
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798700526.1381308.14084642394541759139.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:50:05 +0000
References: <20261218094350.962097-1-bjorn@kernel.org>
In-Reply-To: <20261218094350.962097-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, andrew+netdev@lunn.ch, netdev@vger.kernel.org,
 bpf@vger.kernel.org, sdf@fomichev.me, horms@kernel.org, ast@kernel.org,
 tirthendu.sarkar@intel.com, aleksander.lobakin@intel.com,
 intel-wired-lan@lists.osuosl.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 10:43:49 +0100 you wrote:
> From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> 
> xsk_buff_add_frag() passes xdp->data to virt_to_netmem(), but the
> address is in the UMEM vmap(). With CONFIG_DEBUG_VIRTUAL=y, the
> SEND_RECEIVE_9K_PACKETS case of the AF_XDP selftests BUGs on E810 and
> X710 in netdev CI, without kernel changes or error injection.
> 
> [...]

Here is the summary with links:
  - [net,v3] xsk: use pinned UMEM pages for zero-copy Rx frags
    https://git.kernel.org/netdev/net/c/c7e9456f54e0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


