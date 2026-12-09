Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814606;
	b=fI58V7SPv69tS7E67Ey90elIg5Lt6rLAQj+w29qwkSnoVQqpUdQ10w2rVGEW2hPkCvhY
	 XYjSj3wFBVZbK1yjfBD12IKjbOlnoAsPGTSBNT+3QqWYqUeC7bSzqYnkdLImSVfjKplOp
	 9S3jvsxblqakNqcuuWUnsYnYhCBb4KVBjk20QjnpsQ4EWZ75jFZZTIHKZwOagmp0jq7K2
	 pJYfF/9levdxjRBvNKy55mn5inpc6EfSAE7/StxRdvV/2qKacWJ7DuoTSCsHMk7VyqsY7
	 fsbWbgGHkNOzo9Yzczl6tZAUo9ZdhcdG2EqKsOCtRNi+Mmr5Rii7z4Ys6PM4dK4Zk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CVHkZ5eb2gFcpRljbYFRH9ypc8bPaZ74OAiRXnMw90M=;
	b=zhijtieM0iqidvodM0cRL5s3QkJsBC4xwsbaaT6frMNTYHw05t8YeEdKh3BQDnE6VL4z
	 pfVdw+lKUfUbMI8DhXLY6OhJ+sP+BdUE0pqaQB09X1tY5Dpo5qYm6dI9GktMeXJnTtE6x
	 m0Jtq6TyselH9s0EQJxUPyEJILOdCqp6R5CaugTrZz2tW1YEOipYRvNS7ukox9BKAdsCt
	 SmTJkZkFJeOjPN/xirhW44EMuVuRKz+E2q42mBshyAkt4Ev8woACiqtxkM0xoEew4BYuw
	 UZm0V8lDwCa+RsEt2N2WDeHvsGz+O4CuhQroa1VmFplQZB6m3b5iJSmlBDtA4VTcdbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unuka9VI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8C6606A31D;
	Wed,  9 Dec 2026 11:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unuka9VI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9A51F00A04;
	Wed,  9 Dec 2026 11:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814605;
	bh=CVHkZ5eb2gFcpRljbYFRH9ypc8bPaZ74OAiRXnMw90M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Unuka9VIhSi1/WAMZWTlVd4I7sqNxKmVqvMwvZIKyMH46vlvBcnASTwFJ/Wef0VFD
	 lJLJl3V8wAbWWG3OtsTT5mAVs70qxm5wNQqLDXog9oEsjjLFSCCQspBHgIT9/HrTLW
	 13BYZ+LmbCCKyYp9nADUXpUbx07pfJHvT6OFgTkOt73XehjxDXcBI2B5a2xjd8moIL
	 pKCd0huN5Ju/rm7vz+IY2Fyn6dPEf1XU2321egpn7HL4edQ4LcMwDU0ghbxejFwON1
	 wCO8TnjoKR3mX2xq/1arijPJFKnqy436bhRzzo3AQDxbhKLq85zaYoSUMi8lkIpsJB
	 LFRwHOxi5OUlg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BEF3808236;
	Wed,  9 Dec 2026 11:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179681460467.1805531.16298995499372648117.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 11:10:04 +0000
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
To: Frederick Lawler <fred@cloudflare.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, aleksander.lobakin@intel.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, michal.kubiak@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, kernel-team@cloudflare.com,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 02 Dec 2026 17:01:46 -0600 you wrote:
> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> NULL when it cannot allocate an skb head. ICE currently clears
> xdp->data before checking for that failure, then passes the buffer to
> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> find and recycle the page-pool buffer, so the NULL pointer can cause
> a page fault instead.
> 
> [...]

Here is the summary with links:
  - [net] ice: Fix page fault on XDP_PASS skb allocation failure
    https://git.kernel.org/netdev/net/c/8edd5216eb40

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


