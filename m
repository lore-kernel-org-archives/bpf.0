Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292006;
	b=e4LYH9qtY/Pr82bLbyx6Cy9RSgwQv/RMO1M/OB8GSCwpRp5hZzlgmsm6rtv4asr6CW76
	 3Y7erefjL+0WcM6XA58RaAxd6X11tRc9bEnEdva3i4C2PngcYv6Aprcx6+cuFEkWxb65s
	 ZPGgDDGr5LBPiiAEuZMbWu3NwHX3MPcLCvNc/9e3PisSVmedZp3yW215p2BcUe41tYp50
	 3jghTkjjo8MhnHpBP+vbYpbsl5vA8lNWDdxi0FNZQbMFRF2VB0Ej2KdnH+R89IQ1MR+XZ
	 L5juDtQqo3HcCjYT+9gxJrfzHzWG4fpFi6UI7QG1YmWMjc+J3CP1z27fvH98EjVyJZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dqsmS/WZ0q+auiKPjiWdWRQBYFygvA5MW5jV8cfWuP0=;
	b=g4Uq3zg1dyEtrKNccjBuwATT1WcJFyZoDPV7XBQ9CDCW8PZ/KiRyRRzeCjGqvTyNxOxb
	 JTcjk0D0c8AOMVAL8yedmORHjXTiZENNqiX4oKRJfkgyxiDCHAaRv+Swu/nczkzPeMgHo
	 DcBU6psLVRQSDgsi7AcXfZ/MF/EnoJgu+z+ahmF5Zan0yCJ6gOow/p6jh+7DYFgGN/3t4
	 /bbmOTzrUkaWy1OW7xG0wRnNbPePt12Qhvu4LxhyA5kVljMY7Kvc+mJqdTYjp5/5lX+3L
	 JwOVNl++5uxP9Ss370XJz4266vWzw+aMxx7ILvMyLQBUVmiTzJNaLI72epm+dbWFHrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVsKRHbO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373C3606A32F;
	Thu,  3 Dec 2026 10:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVsKRHbO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDCF81F000C1;
	Thu,  3 Dec 2026 10:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292005;
	bh=dqsmS/WZ0q+auiKPjiWdWRQBYFygvA5MW5jV8cfWuP0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VVsKRHbOTROd2LghdZZX0HWwDcmt6PgPtI381WHnLfSZ0OoI/d4gqbOaSz9E8oJGC
	 gdbnz9p1K1EZiTALNx+FPXsumpUXslYwfC4/5kPbex1psWcZTROJcN45WQUKbhtp1s
	 jM9zGGKPndiEqZkdBIdhkOW76vP+ppv61HGIqUejiK0A0+tb3g0xirPZsba2+7JroK
	 lq74uWOrJp7Z6w5Ne8sAV2moQGbBFpKvrQaLNND7jSH5DSCcyjXVkAHHBrEuYDlfeT
	 SieKJkU6WLqbcjWWp6ySNB2WCRTsQqJ8jmUaSuAKLyJSewjCbDshegEMpBGEbOxfs1
	 oV3abG75Dv9yA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7C03808236;
	Thu,  3 Dec 2026 10:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] xen-netfront: unwind created queues when page_pool
 creation fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179629200424.2495538.12584496318238936967.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 10:00:04 +0000
References: <20261125111129.3109095-1-mark.syms@citrix.com>
In-Reply-To: <20261125111129.3109095-1-mark.syms@citrix.com>
To: Mark Syms <mark.syms@citrix.com>
Cc: jgross@suse.com, sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hawk@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me,
 netdev@vger.kernel.org, xen-devel@lists.xenproject.org, bpf@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 25 Nov 2026 11:11:29 +0000 you wrote:
> If xennet_create_page_pool() fails for any queue after the first,
> xennet_create_queues() returns without undoing the queues it has
> already set up, and talk_to_netback() then frees info->queues. The
> NAPI instances of those queues stay on the netdev's napi_list,
> pointing into the freed array, and their page pools, XDP rxq
> registrations and grant references leak, as do the grant references
> of the queue that failed. Reaching this needs an allocation failure
> in page_pool_create() or the XDP rxq registration during connect or
> resume.
> 
> [...]

Here is the summary with links:
  - [net] xen-netfront: unwind created queues when page_pool creation fails
    https://git.kernel.org/netdev/net-next/c/21e3bc509753

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


