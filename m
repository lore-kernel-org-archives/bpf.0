Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653207;
	b=zwYXe5l7nLJ1pSttxeF0qnHbHgd2cqmvIlnE6rabJgr/2X6duEAMj3w6/eipacnjOmWx
	 +kCxcz0sleU8Q4MTBi8v1ZRzis24H6Xunfpqu3B4aW4kQlOdG5qDUO0YmtPgdliCFlyn2
	 htlaAuw/22MSZ4/maUUcQWvC63C12v1NwFOOAR4SS7fLcN1vklVDP8oVoLNRz6+UYrsEV
	 dV8XnIBjZ08jtL764JvMtZDAbfaxB6te6b6nOfryVJDvxm8PeYt2ICic2Kft6bP0/vQsc
	 J59fvOCgHl4m1lemCdsqfFWzm4IslnKiNKRHYU5sLXSNNAEmjvObP/KrjjbmVtAdqMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CbTE3oruu3fv1MvzBQbZ8bPqQHUrbLstRyM/2JWuvGs=;
	b=4+1hbhszGOiFddHQtDD55ghFnHD4wzrBeTbgMJqDjxLhui7P7J2teypdMfpEru+tgijr
	 iCH0zUZBbBHgQP7JEXFT2Pe6PCi7uHKwvRzc1IQn81uxzLd7Yx3JE1LA0WxVY+eew3Ow+
	 jI/tWaXc7hAGZk7LgWnQHP9wObI3LVWiHgR4IPLixnpOOBJymFM07rKZNTQMXxNjoBiyY
	 P5VuQztUhPbL21csGdlsfWvl0wTEi3HjJ0CKFV0j96DYwzkSSCn3HffOhe6B+5hPcU58H
	 1VJBxBAJaFcXB+Y4aFDPsh67R0DSia7xa4upUfvpHI4Sot98jzBtCpGsQDjty+kfY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvpMysMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DE2606A333;
	Mon,  7 Dec 2026 14:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvpMysMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FEB91F00A14;
	Mon,  7 Dec 2026 14:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653206;
	bh=CbTE3oruu3fv1MvzBQbZ8bPqQHUrbLstRyM/2JWuvGs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PvpMysMG5QbEtLytlhs2BOHzwMB3iDvObicHF5QCBl6pKQfpmrYyW/WOsEEVSVTNH
	 anVhGVHYs+lTkastPyEDskk0kqvNWJWXE6XT5bHJ0ilNbOm4+N6bvDHHmnFWdxhaMH
	 FQU1+W3s71XOS0LujyfChMVeukodWGcuAuRU62jhylZcolL1XLH8e/GCZeTB931zYp
	 1kmRdBMqhi6/59mp1rL5CHkNK9B74/raxYd9O2ZzVdJpUtrRPI0oqwvlPG/HHCuCvS
	 KCAzkCqLutx/qJK+YtDHlLcxhviFAhWckI4orImIJao/JTbosjrGs3n/qdii0nREgS
	 QJG/mjeGK/AHQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B293808236;
	Mon,  7 Dec 2026 14:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net v4 0/2] xsk: handle two header issues
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179665320540.3699870.3586372500771699062.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 14:20:05 +0000
References: <20261201075731.36746-1-kerneljasonxing@gmail.com>
In-Reply-To: <20261201075731.36746-1-kerneljasonxing@gmail.com>
To: Jason Xing <kerneljasonxing@gmail.com>
Cc: willemb@google.com, magnus.karlsson@intel.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  1 Dec 2026 15:57:29 +0800 you wrote:
> Cover more potential mac_headers cases in __dev_direct_xmit, including
> xsk.
> 
> Initialize the metadata of headers in xsk.
> 
> ---
> V4
> Link: https://lore.kernel.org/all/20261129111056.11124-1-kerneljasonxing@gmail.com/#t
> 1. address Sashiko's reported issue by adding strict check to prevent
>    packet being writting a csum value into the wrong place.
> 
> [...]

Here is the summary with links:
  - [net,v4,1/2] net: reset the mac header in __dev_direct_xmit()
    https://git.kernel.org/netdev/net/c/748d6366ed6b
  - [net,v4,2/2] xsk: fill in header offsets for TX checksum offload
    https://git.kernel.org/netdev/net/c/67d7d9d30d97

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


