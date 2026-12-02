Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179218;
	b=gZO5+GpwNOvl9TybA87SDJE85lpXoATio50mw8YPKYHuBelOzEYEzUoiEex9LJVsRs6g
	 zkvPYQNsGCHY09xOXO9fiteHkCzwNpIQYCyKSe4sU+bJe4kRdOCf9cgX2ZDQ1Zot5u9zn
	 n5KGkL16oTjQ5lsuvj6rMmcFtly6kDbhLmR/TK75Y1wxH0RtG2zbuJPOWta8ii8RKEdp7
	 h4fb5LkY60vmvGqajWFUwaJgbAuB6W7BIwZBzhE3PbIGXsvYOOcwAlyA1kHovW2NnaQ2u
	 OJZ0sfH6CyRkgGpLpUcMJhQVT8121yGLSJTWmZTJAqzy6pJ35Bre1bFyT6HiiHK2ENQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179218;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=sW5jsextPfs6MlELDVNAHHOXP2k08L2DSmv8kxrdfNo=;
	b=4WagpqidTo+Pc/jwh3hNfb3vExbSABJtzkm/HjJji4mEzbhjmj5ohdtR6zpxioK8R2NF
	 G8hh0AfZw6LAB6Q4moPL5D68nZzr1NS1gs9uu0BWkewiMiL533YRzxF8DtF7sM0J5BkQW
	 9OUOm9qkyYijCSz11r6uNLRC7aZueUxsDBssDftqln8JknvPslWicvUE79ht8foLewagO
	 PrW9bjrfwwLQZN49FzERrj2g+DXF+ffZ4qSVIBy4xREHkTcs2KNziSS6J/TWP8YL6CaRS
	 trKGAWGlxmxnvrPEfiykrUt7HFiMm0W7iks6qKIKa/1M1v1aR+c5N1xWoZXEpQ5MBmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+Y5ZLhT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11089606C3D1;
	Wed,  2 Dec 2026 02:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+Y5ZLhT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81291F00893;
	Wed,  2 Dec 2026 02:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179217;
	bh=sW5jsextPfs6MlELDVNAHHOXP2k08L2DSmv8kxrdfNo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=b+Y5ZLhT/Ubs4Snr8H0rPmb3M65uuhPv/9KbNDgai1y2X/jpLriw2C8Ncy9UmyuJ4
	 iusW6xziuxYx4s88Y35w+D0vxNyQXCXbG/2/uciwW2EOjKV8oDabcxETSM4W5BIO9/
	 NU9uHbn9DIMl8ChzDW1WB7J6jVcFdwBFRj/lhSwEPfU2xpGWUWkNlLUagoWHOMTEvF
	 bzY35nBpVKvTkokJHfl6Rvo/7mds1EN3qSRCFFmmBE1jB/8iOpzSLrghv9uhV8C5L8
	 hLn4oYyCdVDcqeXiOuzwu2ipjizz/s2LMBVZ9Oo20OL6yIklwTfEdtD3oHbzsjqbLy
	 CkykLHYZpxB6w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7FF380821E;
	Wed,  2 Dec 2026 02:40:17 +0000 (UTC)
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
Subject: Re: [PATCH net v2] ice: do not report CHECKSUM_COMPLETE when an XDP
 program is attached
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617921624.1132066.4375377232160932208.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:16 +0000
References: <20261125095201.98279-1-tianyi@cloudflare.com>
In-Reply-To: <20261125095201.98279-1-tianyi@cloudflare.com>
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, paul.greenwalt@intel.com, alice.michael@intel.com,
 eric.joyner@intel.com, jbrandeb@kernel.org, lorenzo@kernel.org,
 alexander.duyck@gmail.com, maciej.fijalkowski@intel.com, bpf@vger.kernel.org,
 kernel-team@cloudflare.com, tianyi.gao@linux.dev

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 09:52:01 +0000 you wrote:
> On E830, ice reports CHECKSUM_COMPLETE with the generic checksum (GCS)
> that the hardware computes over the received frame. If an XDP program
> changes the packet and returns XDP_PASS, that checksum no longer
> matches. The stack then checks the packet again in software and calls
> netdev_rx_csum_fault().
> 
> On Cloudflare servers, an XDP load balancer removes the encapsulation
> of the packets that it accepts locally. Our production traffic hits
> netdev_rx_csum_fault() all the time.
> 
> [...]

Here is the summary with links:
  - [net,v2] ice: do not report CHECKSUM_COMPLETE when an XDP program is attached
    https://git.kernel.org/netdev/net/c/df0b4706d77f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


