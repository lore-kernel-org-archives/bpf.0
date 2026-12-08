Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698222;
	b=rfP8deBhaMlCd0zbYS6iPAOwOW5nDWJwjGlGqbbw5vMO72LuzlPtejd78R6T5N9PZKgB
	 PBrd8AD6pDHrFNZq2UhInhiAU/MBCHdlETmTgctARM7hwKtkLd0xqxw4wzho5zEF5Pr4d
	 z1BV+UXxWXEEUtLt0SXxE4AWAknABWku4pmYnRaAxgipniUuoZPPUBBvaCf3GTd/PiXAg
	 mggYRIqPSiqcEuK2sIGIQoO+DeLSNfOwUnS8nZYhrXzzWIKB6Y6REWPGjW9E0fVaETYJZ
	 v4hYbBOHbFfAsrPmCPPbWk7Vv0YM9+A1OHnq3bIcyOJ8iAh+I9gWob5NZrIw+lvibbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698222;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=osQtOi53f/Ye2GCdj37GlZgC/FLNYK3IYHkn0dvuQGw=;
	b=NfP7/vke0AqKSzZfOmDHguEKhx73JZoWMmPMz4i1rHoBoM6NZtCH6BYEaOQUn2daZXYk
	 f0wgVK/nf22FKPRucMh3mhs7q5KMmmWoicO8sP4HEhNcf07dvTq7N1NPA5Ka/9hBZlNdo
	 j93BjDmcdiN8e8GPLd3PBo4JUXCwKp/oDII/DYhmDAi9OhCV0wVJYdK9n+ocaST2vVFpw
	 FN00md+JoGM8kX3YLDEOuZY5SXylcU04LmLcEqeQIfi8fJqMDok7u7mIGMapD6KNtN7W/
	 taWwXQ+DeF04MrZTw7sZCUfCS9LPrk/V0eLYAWF9cmNHasfrLHlHCsiBBR5zeVU6ZXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gxbaenS/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F20606A69A;
	Tue,  8 Dec 2026 02:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxbaenS/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1001F00A1A;
	Tue,  8 Dec 2026 02:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698221;
	bh=osQtOi53f/Ye2GCdj37GlZgC/FLNYK3IYHkn0dvuQGw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gxbaenS/e9Bxi+AF9YYZDTALlMMlLFhFWep0fY1ECOWTPX4E6xJW7hL2j8gWDSmSs
	 sUDgnkOdzmNi683Q6NNymOKr9P3+4s3NlenjJ00UEk06EG5sQJmzwT+Ybqtor7eNpB
	 +F+kdB3cVkG5O57V8C5mKBkXmkgsG9ico79ccTtxu2IrSqtKh5wDLz7BmHNxhL9JCv
	 y16Kc1HzsqdxdsvgqbYOs7mceqcRN3tTE++flUs+vdE6mQV9hx1yb7iZMpQReN6xDR
	 oBX/N5HMfx02/R8JeQjbfu/s5bR+YVDs4LYbM84PxepFOcRU4j8VvT8ma8scSfF0qj
	 ND9PSEq5EyCoA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BA33924A6A;
	Tue,  8 Dec 2026 02:50:21 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] bonding: restore slave addresses and flags
 when XDP setup fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669822039.427128.13411610005729157872.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:20 +0000
References: <20261202-bond_xdp_rollback-v2-1-affcf42266a1@kylinos.cn>
In-Reply-To: <20261202-bond_xdp_rollback-v2-1-affcf42266a1@kylinos.cn>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 02 Dec 2026 09:54:27 +0800 you wrote:
> From: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> If XDP setup fails in bond_enslave() and we jump to err_dec_slave_cnt,
> the function has already incremented the slave's promiscuity and allmulti
> refcounts, synced bond addresses to the slave, and added the slave’s
> ns multicast addresses via bond_slave_ns_maddrs_add(). None of the
> existing error paths roll back these operations. As a result, a failed
> enslavement leaves the slave with stale promisc/allmulti refcounts,
> stale synced addresses and ns multicast addresses.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] bonding: restore slave addresses and flags when XDP setup fails
    https://git.kernel.org/netdev/net-next/c/5bb402db19de

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


