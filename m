Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874006;
	b=unI/jYzZ1JJ7wqx7Cj2IImCXYcyoLvzhtlIEl8Tdq5N2Q4pWqC0tWrRiDQscWhFgpj7/
	 AzPLc4qIo3hqhsSxTdSPRJRUZxbWVWwucbIl6JeEPpgcXAqkFM0W6mKieM2XrFnVZsiBx
	 Wb2g11uyYWX1MmnaRXLaTBzY7fkms9EQOce6pc2uFc4znupBjtJ63ILAjoJjYaKrEjbXJ
	 fUrZaxpdb47dC6KC3uelh+t1HwOSaD/texv1SXvz2FqNAB3qqLVGFpUTspUKLOhFjyMM6
	 7bxkbASKxoMhr9BZMMB8a/IwZHmwX+4oRyxAgCfgUBHPpXWVHb9WxM01trIcYYPhy9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GqrfYFBgeVfABcftnRNcc2C2yz7DSni+7lHLkhFaCos=;
	b=pawjEDKjZ+K3RdYyCXKe3ftG0VkMBONCh5M1CNhlXeVOl7nGZ07OQQAVouxqD9W+eycC
	 7rEk/F84DJwTXjHn7/Sj7xXmxu6FVbYbv3wKt1jK339NNE2VP8XKaY+I/CeNogWAm2ZuA
	 ZBggC7kDoqRp2wAHHKWfNnZA5DOo37KViKweHBVeOOvHzV2R6Uwg+Ufg+CCJq+rvqLrOc
	 kK1Npg9Wg98ZpTJT0X/Am3BoyfMtSZrh9s9R1kQhC/d6zpsRE2qAJcO0UqucnNHSv0yGI
	 3ZtV1U0+HceQim3qmaMYQVYHrmmDNFcgY6Sgdbq+giAbNuNY5MdeZZInPadTmi7VTMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfCp8+aP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9131C606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfCp8+aP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259901F0092B;
	Thu, 10 Dec 2026 03:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874006;
	bh=GqrfYFBgeVfABcftnRNcc2C2yz7DSni+7lHLkhFaCos=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AfCp8+aPfTsLU9rwnTBARYN65V5B1o6urV6cmBZPTWl3j5H1bsra8viZ2uCAMHIdu
	 fpdNMdzjP64N9B5ydPmVrb3Mgr36tRat/3z5acnsP2L6tLieapD4+bUqnsmMfeNo98
	 Yl8I3VoyFZt3rZj0Xe/cgWMm5szn194do6+JrHaHyYmJVQK+FnnK4docbX44TEebxo
	 mZNsrDKY1hU3m4JVT9bemLpNMP2M3EmCzGFedCYo0Px2yXpRs/b1ov21WMGtA2qrfU
	 ESaV5x29UMatf/BC3Pp4OumfVlYAUa/YqRFDnVsBc7X2MI1rp2MqWZNiLNNyOCNJCE
	 X0uGs9MrTCHTA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB10380AADD;
	Thu, 10 Dec 2026 03:40:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next] bpftool: Fix exit code of "link show" for a
 single
 link
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179687400491.2806209.7947692790536639720.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 03:40:04 +0000
References: <20261209022931.120309-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261209022931.120309-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: qmo@kernel.org, bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, laoar.shao@gmail.com

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed,  9 Dec 2026 10:29:30 +0800 you wrote:
> "bpftool link show id N" and "bpftool link show pinned PATH" print the
> link fine but exit with 255:
> 
>   # bpftool link show id 1
>   1: struct_ops  map 4
>   # echo $?
>   255
> 
> [...]

Here is the summary with links:
  - [bpf-next] bpftool: Fix exit code of "link show" for a single link
    https://git.kernel.org/bpf/bpf-next/c/a620ef9a67fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


