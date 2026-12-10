Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869807;
	b=Ov9zXYYXKWi+HGuPfDGrJkQP7daef6AOqL0ULaFDubrGO6bm93p8guu6vj3al41Humcb
	 n8od3bKHkOgb7kv1CMVIrE0IVet5ve4kSvEeLLD+QGKwuBtmw0oQcz9+BpRbZzPpPRY6W
	 Hiqk3fqm15YT2iOachB9z7xKRTToh+5QxvZ1GRBlJmp9/QU/6a/WI+EqDjWvgLaP9GnMl
	 NJhlcjnqgg2k3rw4F5rt4dtPsJyJqDm14I+DXAcusphSOIuKMHxSL17dkU36A32VIOrhB
	 90EK3c428xSuQmZLy7m6njs8aebAkbQu7PJ4eK/ZH2Jcwc31ODFHTaxaUM+zW/kdgKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VfvLRE3CCOyoOIkL9aZnwFvxOpbUuYbHc2i+P6mV+Sk=;
	b=B983FzfBYP8+zd7i/enC3AsMbUeNJL1TtM6TDHv1HLk5Oi3UJczZtquKIUUGnHiYB3Bm
	 4MZpFFTJjb52BJIEm+Y6sUQkBUMgE3QvK3g/Fn1yMMaPDDun3N5GdgG4NiysqkxzAkurQ
	 X7auKE7C8Kz93JtBuAEznGDagDd0gu56zshW5x2bXZYq+5sRwOfX4nDheJzr9pnbR7hqb
	 WpDmv7LwBRpEJ4MelNFZILIVgck/Af2NupSW5t1D1y1VmuKjC3VE7xWMO58EgDeRTscVE
	 uzR9vLqtOE9nMnp7x65zMznmUusxwdvkor4GWsdTBKtpc47siUro76591tOLNzzXr7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiM5cJIk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FB0606A31A;
	Thu, 10 Dec 2026 02:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiM5cJIk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF13A1F0092B;
	Thu, 10 Dec 2026 02:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869807;
	bh=VfvLRE3CCOyoOIkL9aZnwFvxOpbUuYbHc2i+P6mV+Sk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TiM5cJIkZZkCUiLeCo/iLOl6XMGZc+/o76wfw992QaDamWof1oHg7braaSjzx38db
	 HnolMpEhK9OgYDMXOX61RNIjwyCrWm6xTlwcAp9DwN46uVNOqKmYu+FtcVzHsNzEID
	 k0Y3BAjdV8qFMrnZlxQ5h7jt83noJ6+NZ4maJGZ8lTHzT5oJUEwAiZNc015I4oC/u6
	 IGNSJ3XzxS4h8PFANJTXRA3KwRBB6AbmxSTByXrMz6Y4wpYGEvK1Km9bfd1fC5RdOF
	 3RSkXPoz/9aTNVbcJl0o6rjxlVEYHGmhbhbCClLiMvkH19nCzzXE9a378h+7sxAepK
	 4myr/BIhQD/lw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BD1380AA5D;
	Thu, 10 Dec 2026 02:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] gve,
 xsk: fix XDP removal after a config change and an uninitialized extack
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686980565.2773679.5335980223788661921.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:05 +0000
References: <20261204062857.730993-1-amaan.cheval@gmail.com>
In-Reply-To: <20261204062857.730993-1-amaan.cheval@gmail.com>
To: Amaan Cheval <amaan.cheval@gmail.com>
Cc: netdev@vger.kernel.org, joshwash@google.com, hramamurthy@google.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 bpf@vger.kernel.org, willemb@google.com, jeroendb@google.com,
 pkaligineedi@google.com, nktgrg@google.com, jordanrhee@google.com,
 przemyslaw.kitszel@intel.com, debarghyak@google.com, treapking@google.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, horms@kernel.org,
 michal.kubiak@intel.com, anthony.l.nguyen@intel.com,
 aleksander.lobakin@intel.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 11:58:55 +0530 you wrote:
> gve checks that the device configuration supports XDP on every ndo_bpf
> call, including the ones that remove a program or disable an AF_XDP
> zero-copy pool. Once the MTU has been raised past the XDP limit, removal
> is refused, which the core does not expect: netlink removal fails, and a
> bpf_link release leaves the program running in the driver.
> 
> Patch 1 runs the check only when a program is installed or a pool is
> enabled. The bug was reproduced and the fix tested on gVNIC in GQI-QPL
> mode (GCE n2-standard-4) on net and, as a backport, on Debian 13's
> 6.12.117, and in DQO-RDA mode (c3-standard-4) on net; reproduce.sh is at
> https://github.com/AmaanC/sticky-xdp
> The GQI-QPL reproduce.sh run on net was repeated with the two patches of
> this version applied. The DQO-RDA and pool disable results are from v1's
> kernel, which had patch 1 and v1's gve change to the pool path; that
> change did not touch the removal paths. The 6.12.117 backport had patch
> 1 alone. In all of the above, net is at
> commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4
> segments on IPv6 listeners"), the base of this series.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] gve: do not verify the XDP configuration on program or pool removal
    https://git.kernel.org/netdev/net/c/e6df06398b2c
  - [net,v2,2/2] xsk: initialize the struct netdev_bpf passed to ndo_bpf
    https://git.kernel.org/netdev/net/c/f973fc680174

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


