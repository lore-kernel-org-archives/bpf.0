Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384406;
	b=Um97Phn3rTs0nVLSLtogqYv7wLeoe9cAEYtetY82q/M+45YUTVdH+Et264RhIxoSeib3
	 8G6G+J9N/cAGuvsUiX0CrNcgOr7M/j1QbNg5dBVtC50A9qptDSI3GKa2pAHWSbcSaUF1E
	 SlrqrKNgqPZzaJ1UMEHTxuBK37KRz6FVOvVF96LQfNrEVs5h5JSkw810+UDzSS7clLGst
	 JgO8avO/mqWGVq4hE6NRa3OS8by+S1IBnFtnljpWseT0ASDJYBmFXQkC7oO4a3Nff+7lc
	 fT3h7Ctqv99B52AFN0Re/bipsM5VILn3SO0fJ9Lx9BLzQ42Fi/s0onzZAtxt9gyL0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7eX8ZyPU+qN89rPoN4NoqqQm80Wdvrm4F9bGhN3tdj4=;
	b=5rXJk12OpmTDIW+59943llZ9I5ijjVGiuApcKZyK68cGbdfoNhVJUur9M7u1Rrmxk4Fh
	 euV3ysEdYU/sfTSbp9RiFqMu8Ii7ZCspIMeKjauGsbpI6P55ca0VYybkSLFlPocgjU5vI
	 RUngYYHM+FDRaEEcZ6tmD19BF4rNUhlPYvVKPBEBzO7WwVxpUQaPQfeXTzTpaEWQhOo0d
	 6R679WXd2Uk3aT+QKTXxfrxskz8zA3XcoUCd/x87uS1hSayUmqRdvSo92yv8lah+AkYVS
	 0sLq3x1DEPf+0xoLvrk/YsaiXZx906wR0xNur5ShVPXSiCRNt87ZccwuCDK7jTfSpHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IN0HxyLB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C69606A322;
	Fri,  4 Dec 2026 11:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IN0HxyLB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0FC51F000C2;
	Fri,  4 Dec 2026 11:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796384405;
	bh=7eX8ZyPU+qN89rPoN4NoqqQm80Wdvrm4F9bGhN3tdj4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IN0HxyLB3z9F5HHucXbx03gKwHyPsJY3KXPEFzAOAN9r3EbAISYmIwRQiST6mu+tF
	 COWMjnqNnA5WNl+vEKk2We7O+CLj6baLCSd9lxKcZ5NKI3FZL4qp/pZX6CcdaZcDZf
	 ZEvOXPvXoX3gWpUoJ9z+k6uiKM6SO6E72bVf5jmk+A/gc/3hnQr/sNG5A74ZpajEXH
	 7P1dVgBnDCcMYIony9KZhqs8fcdjl6KrlJ1/5uQWeLAP84lv9+qowtFeXYzyUnD05E
	 v+Ur7Cx8K9VuntWRaKUHWBpl/IJ0qXnWYXuBIKb7ZxbKVnUQMaPI/Z5aSYt+CeyKWU
	 nF3+WoYH8Zuyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BA63808236;
	Fri,  4 Dec 2026 11:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net] bonding: check slave xdp_features in bond_xdp_xmit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179638440440.1041218.14282130265526782404.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 11:40:04 +0000
References: <20261127-bond_xdp_xmit-v1-1-c2a7b622b95d@kylinos.cn>
In-Reply-To: <20261127-bond_xdp_xmit-v1-1-c2a7b622b95d@kylinos.cn>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, joamaki@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 27 Nov 2026 11:08:54 +0800 you wrote:
> From: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> bond_xdp_xmit() may select a slave that bond_enslave() made visible
> before bond_xdp_set_features() republished the bond's xdp_features.
> Frames enqueued in that window pass __xdp_enqueue()'s bond-level
> checks, and the bulk-queue flush later calls bond_xdp_xmit() without
> rechecking anything. The selected slave may be unable to transmit
> XDP frames:
> 
> [...]

Here is the summary with links:
  - [net] bonding: check slave xdp_features in bond_xdp_xmit
    https://git.kernel.org/netdev/net-next/c/79bdbf36c64d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


