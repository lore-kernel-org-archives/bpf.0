Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636015;
	b=Zfu1PMDo9XrEXFcWVxtPagz3Qt7Eafxzr3SEyV81wqRC2YPQAQEdCP1fihZer084LTXj
	 rdEi6bNWxa3nMIN7lOfLVq/3WuCOxezb6kXffczpdEtt67dp3DkiWhM8xks4pqhKA9Jmw
	 wJCtjo2OCnt4OYG30AqvHSP3ZnryF164xiz/W/i2lLx4dudLg8vBAxALqq9D7HPRHRa8u
	 QbCOqAPbvfPO1qVtywnUsw1GohCUc+Ayxj33BBdbg+DjbYG28m9+0MYgkqwlYkKTgHdRi
	 AxtJ7VjvmbP45/QBoasvsqXatxa27qe3W33txaOWYjKRyUBdbWE0uP3OwTZoOPm0yVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BooiSO+L0sG6UzQgL5LK2Ir+B3slv7YZMUNyHYDLCCs=;
	b=ob69QfTE8Alh5r4p3tXUYR3U9rUVWplEeW0qKf1KM2nrktIZwpkiZsiXNXAah01DbLHl
	 p69uEGG857vIoh+HQ+NwBJgPAP7RN8m7jUu0JVpDYn/s6jONLi+rE+xZqrCxGvsIxQFoi
	 Q6oziV8xX80I0h+FuoxE3axOpfUQmyejvlDRsd49a/X3J1HMcyAyyALMjexNzkduxcYOF
	 R9msU4K6B4M1gdh2QOeDpFjEe906hGF0SGdVTNsDInWh7aB6b99n7BV2OhCUar0g6wNl7
	 q5CUgE3oNiboa/55MBlWePrFwnd8MewWNqkx8cetMBGKnFw9kK22f+UKyCiUHk2ttsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEkG8QEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2895606A6B5;
	Fri, 18 Dec 2026 23:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEkG8QEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ACEF1F000DA;
	Fri, 18 Dec 2026 23:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636015;
	bh=BooiSO+L0sG6UzQgL5LK2Ir+B3slv7YZMUNyHYDLCCs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PEkG8QEAerVU4hQ6wwFSPDs/ymwTxJP9vuqDycFVijQbO0iYU/4LQI2IK5XqkvYWo
	 DvCowPbVnfgaLEgCAZH9Gmzi2idkDIuiTXDWqXxZuuZwz0vsi+2JSlMg8ug/Zp0wyU
	 4Ko9Q53pEevoXV0DPlkNdagB+MFSLgKsrjL/tn7tNijtVHFqbv+6YqGLXLzzKUOAZi
	 YiloujelQ4nQQ2r2u7URQ8gVmWKdfjMj5zW0x/Ll+ujMJjyxO7fF95F7Pqm7c6cVI0
	 3g51Tg/4Ciwza5ZRZ8b1fehq2V5eHpMGsxh0qBQxVmwH1Rv7+q/N8Zu82SV7RaT2Gr
	 Ea8aN1QM7Vx3w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB1F392ED76;
	Fri, 18 Dec 2026 23:20:15 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/4] eth: mpnic: default RSS context
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763601399.2024598.14453913456382207068.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:20:13 +0000
References: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
In-Reply-To: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: alexanderduyck@fb.com, kuba@kernel.org, kernel-team@meta.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, dimitri.daskalakis1@gmail.com,
 mohsin.bashr@gmail.com, edumazet@kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, daskald@meta.com,
 hmohsin@meta.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 03:20:59 -0800 you wrote:
> This series hashes received frames over the active Rx queues with a
> default RSS context. Until now the device delivered everything to Rx
> queue 0.
> 
> The RSS parameters for a received frame are computed by the device's Rx
> action metadata pipeline. A baseline set of actions is applied to all
> frames, and then select actions can be overwritten as a result of TCAM
> or table lookups with configurable priority. The device can store 64
> 426b RSS keys, and a flat 2^14 entry indirection table. The action setup
> used to implement default RSS is to have key id 0, and indir offset 0
> and current size be applied to the default action set. Then the mask of
> hash fields is selected by a higher priority table lookup keyed by the
> packet type.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/4] eth: mpnic: hash received frames over the Rx queues
    https://git.kernel.org/netdev/net-next/c/7dc53a3b610c
  - [net-next,v2,2/4] eth: mpnic: report per-skb Rx hashes
    https://git.kernel.org/netdev/net-next/c/a2cee0c2ff71
  - [net-next,v2,3/4] eth: mpnic: support configuring the RSS key and indirection table
    https://git.kernel.org/netdev/net-next/c/70ce12a7edca
  - [net-next,v2,4/4] eth: mpnic: support configuring the RSS hash fields
    https://git.kernel.org/netdev/net-next/c/516f93048885

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


