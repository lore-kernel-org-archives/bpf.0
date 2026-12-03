Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274605;
	b=acXt4k73WGXgtoBj3AX1WNZ6VIPufq5B/VL5xuuFZ+OucJaP+AkhqjXffEKnkH6fkA8M
	 9chtxFNCcDN6TljnCwkeofjOPzzGps5UlivaScUBgRtVhEAmdy6MyfFiiOzwxgQwoMlkO
	 bwquI8zVYFrNNhh+dKRDLz6VOp4q4ZT/BpGuC6TB46cfUu5ZuZebx64NH4v5dhWnzzERq
	 FQK6T+5ThUtcpBvtJFYuyVaehodgOHBzoZEo2PkVEd24wXJnZLnhZmZBqgDbMZphCpngP
	 XicG2K08MS5/pZ/P5Oee4TC2r8lxaaSrg0nO/KtbLH8cEUsTuxXvUcN93BXB1ZxtbAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274605;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RHEWptHd+4V26JNbEWAcCF+4S6Yo/ayXx2I414btqH0=;
	b=Huczj/9cV55u7YGfaxJdDSI2LVXjtGWUNGHGXQtmq9lsBllgOUfcQ7WuQDxf3vPXRSof
	 3jDdDsZzpdpSAF+DvunNeoAlSWK6Ral2NNhCpRmlRap4qFYSF2M70qPJtM7yV9jDNsbmT
	 1+x/gqCEk54u3TAEj1ujPHTNpUaNdAzKAEtDx+anYnM1L5BvnFIIs/3wdJfPl32eALQhX
	 ivADnlXtPGJ0uQMY7Dfg9ONl195zcdTK6GQpplQ6zXqYLJt0hGjzpJ56tDAGCGJ39KQeQ
	 K6biGyaQKrH9AzV9iwoCDP4gicHEd09q4vt/wKPU0vqiyElDMmcEP+885Ca9Sqy8Trg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgkbSOfe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5907606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 05:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgkbSOfe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FAE11F00893;
	Thu,  3 Dec 2026 05:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796274605;
	bh=RHEWptHd+4V26JNbEWAcCF+4S6Yo/ayXx2I414btqH0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VgkbSOfeOR9uAwRuuye9626P9QCWJFA5WS9tcnUzEqu7pQON4N83IjerZGF4n1KRp
	 jhgr3oEnlwjORkOOVtO6fAeDf1efye4WuKQmxeSUCMDmCmVsFt+yUSmTdFC3cMuj63
	 I8C9sxOob4c+MDqwhR/bina5gLjnOEbtX96XyfaA6wxvLAqqww1z4g/il0Lb78VUOX
	 tG9z4SCv2RyTeEwY7spzOhL4yHN/vrogNwVB6k5/i9FrSJ/9wG4JUwePwdNAVPV2ka
	 ztXQe4KuRd0Uu/vDiX9TpKrqVBYjtnmTFU7GBlSrpQaAf8kWHPATb+SNAqf+zYHCad
	 sH4Qeq3IJS4NQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346D53808236;
	Thu,  3 Dec 2026 05:10:05 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next] bpf: Remove unused fields of struct
 bpf_map_owner
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627460401.2370172.17414980746913165960.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 05:10:04 +0000
References: <20261203014849.2762107-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261203014849.2762107-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu,  3 Dec 2026 01:48:49 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> async_cb and has_prologue are for struct bpf_prog_aux. They were added to
> struct bpf_map_owner by mistake, nothing reads or writes them.
> 
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>
> 
> [...]

Here is the summary with links:
  - [bpf-next] bpf: Remove unused fields of struct bpf_map_owner
    https://git.kernel.org/bpf/bpf-next/c/2d3198c9a6a8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


