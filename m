Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380208;
	b=b2qfctjISlOutFuLAjc1Fhtr2qG7bCBRkIR3dqB4pFMBVUI+0ObMqACPkZS8khR40938
	 TFT1Fiq9GNC3lr+a+jiTrmfvDjr4uc+kI9MEOPM/h3RjboZdKUUH7K7xFTRo00nNlVWKz
	 EL9XeArENnVLogGucZ16Kz85LgyQM6NmP9SHGIC5p6ZHzwbryBHhXX92DC0o6GUi/m5to
	 pN9DXdKKzWYT/iYCVG092W4R3B/pRYVup7XP4R3MBYKMqk9TekVSUu9TwdSgoEvF5DFHp
	 mk/Fcwv8UhQXZW5RAMhNJSs9dFQZKmCewy5024MV91t83ampgJFRFDOIaflBprwNMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JaVTZeDRKtzVFO0PB74yhkVumSPgB/nLiQmv6O03TQ8=;
	b=Nwx8pkd0d8/2sPKzGkQMibu5VgWPRhDcyjo1eLrzzkmgsWkMOw2tjwOlnnJKkjPKYSza
	 yANLStUU6GyLPopBAt+wevWERWByeZ20DKsKEI29sJE5OX26Tk/3xJQYyWyIiklIaQgGs
	 3BBPEKFfsLmOka+pRqErx7nNeD09hE+NTsQ0JatZKmjaiZVHILEEv1pVnRAvs1cha+8Qx
	 GdPiHk2ePgzkITriWRHUl2MNIKreIRIQb7z2mB/AozhxdIdR+Xmj7vcNhuj+pN5zP4v8K
	 a7GYNlu/4TlF+Tae042/1Vi9nNd7Wekds8RyhKLa0U5a2H60e77pSP4BLf6CWLWltFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lb44SmVD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0CF606A335
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 10:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lb44SmVD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBE6A1F0092C;
	Fri,  4 Dec 2026 10:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380207;
	bh=JaVTZeDRKtzVFO0PB74yhkVumSPgB/nLiQmv6O03TQ8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lb44SmVDe7uVHz/S+UeCZTjJw8y3KfKa91L31IHqcj3GEtXuwARu13HFpOGXHHEP9
	 dQ1VuPblaKGuaohheJqgQ4YvAHzOgdoBI79wAJGfBcyc8bo2cM+3TgZsLDYvqtj07Q
	 tgAgIk6z0RXWpQhG25xT2mXDCZcgWLZn9m7vOJ0kBO78X/e3/hRG1gDy9mip3NKPg8
	 ycFgT02gmw9lVmhvY/WTb1B3WCvv6rFC+rYWCOBNMl2Un8OyXsVl+ANfjX8RF7Kd0N
	 BM3XV4P4xJdQeLvlun8qLRtsRWnJnLnja8MDu9nZ2ZLqVOOEbyutbeaIb0WGBSb2al
	 k26bg6/wh6vhQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C4A3808236;
	Fri,  4 Dec 2026 10:30:07 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 0/5] Follow-up fixes for arm64 insn encoder
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179638020665.996397.11970594928374101783.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 10:30:06 +0000
References: <20261124231443.3424414-1-daniel@iogearbox.net>
In-Reply-To: <20261124231443.3424414-1-daniel@iogearbox.net>
To: Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org, ast@kernel.org, will@kernel.org, memxor@gmail.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Kumar Kartikeya Dwivedi <memxor@gmail.com>:

On Wed, 25 Nov 2026 00:14:38 +0100 you wrote:
> Follow-up against bpf-next to address [0] and also a few other findings in
> the insn encoder.
> 
>   [0] https://lore.kernel.org/bpf/a7605e34-15d4-4bc2-a424-fbab47d20bea@iogearbox.net/
> 
> Daniel Borkmann (5):
>   arm64, insn: Reject ADRP offsets that wrap in the encoder
>   arm64, insn: Reject a status register for the exclusive loads
>   arm64, insn: Drop the unused outer shareable barrier types
>   arm64, insn: Widen the ADRP offset helpers to the reach of ADRP
>   arm64, insn: Reject offsets out of reach in aarch64_set_branch_offset()
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/5] arm64, insn: Reject ADRP offsets that wrap in the encoder
    https://git.kernel.org/bpf/bpf-next/c/0cb7609d6008
  - [bpf-next,2/5] arm64, insn: Reject a status register for the exclusive loads
    https://git.kernel.org/bpf/bpf-next/c/211d396e923b
  - [bpf-next,3/5] arm64, insn: Drop the unused outer shareable barrier types
    https://git.kernel.org/bpf/bpf-next/c/5e78ba604d50
  - [bpf-next,4/5] arm64, insn: Widen the ADRP offset helpers to the reach of ADRP
    https://git.kernel.org/bpf/bpf-next/c/dff2041e42b9
  - [bpf-next,5/5] arm64, insn: Reject offsets out of reach in aarch64_set_branch_offset()
    https://git.kernel.org/bpf/bpf-next/c/c4ed82ef8ae9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


