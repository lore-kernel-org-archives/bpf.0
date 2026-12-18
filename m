Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559206;
	b=0J+4PM2VPHv8ufrLEazb7XlXzMy3uc6fcac2VwX0Z+wDPCYd8KTjAuereFsoVAL5yaRl
	 bzHLLfOdG0lSOaMfmuYIKXDNxHxwtbk/nvUXVCQNaNGxujbpCGicAH7qYMs17D46EgpZF
	 /CySjJ2zsxi4XcfiDe2JBmrrFwvNojpa/6ITED0B0v8nLGgqJBMmIfVT2+qQIKuGjih6u
	 znUYxOv1lrZ19f6b2Lc79JmEgGdywT36/RCZu+/w/2Jjk53V5aRLwAuc98rqZZqJku6kg
	 mN0kIVqbHh4noyuQ6LF1fCkC74BqyyYiNU63/4drTW5BJ7s9ueE51Z6yeLTg2nFMfQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=oxhu2tcXfBNMD3CIpezsITBpsOpCNzQiTCUWIoX6ZB8=;
	b=OgamT5vRsXAHZiNszsT61N/45k4nV3HQpb+Jj07Xv/sYO2ZR2xhDHyqYsfOt7h241UIY
	 hHI0V5ZUko3dj1W+0FHSf7lx2TnGC8lJ3kBkasGOiM64PEcVkLxSLgdogQMM7nJwiqmwt
	 ecp/WotqugIz1OpJDuwCwMclZyGYiXEnS8WTykFuMpoTwuKrQ+rP2Akt+uxsM9PPtB6BK
	 g0cXh9yX7gnp6ZzoCfLBvspDhs6Ko+ANlo/2ji4vcgdB7QchRNVLNUXiKfKDpMK47+nNd
	 ZIxQoylGtCPtFO3N80iODpQr7b1dTNUEQP0pNnPTzlYJX9Kvdbx49xqNA0NxuJSb5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzhYtZMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C929606A682
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzhYtZMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7101F000DA;
	Fri, 18 Dec 2026 02:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559206;
	bh=oxhu2tcXfBNMD3CIpezsITBpsOpCNzQiTCUWIoX6ZB8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KzhYtZMlcIY6+pKG6+lw9PVnUEseZuSrEsuipYkvnBEi+7d4vsTqKsw5QQOGOz3OO
	 KGeMmlGFf/8Q5/qOjt6hAzeZYVMYX8f8reSFVAJhd7ut5oPSwKkAABMDWM6rp4noIB
	 mLguancn/wyeAudCi5q3nJAuYJcCn/8AXyPZ2nCHMqJRq2lNmFZsTZu1iHDb/Y6wFM
	 7RcYwTb9KtPHoBdO6SSHQND8O0F8RnUYatizIda029/Ye1T43hR3bPf/tMNBEZJphA
	 5p9+P3+hE+Tlq8YJGkqLYiulISKggdaagqFiK57nMjvLR1/UO3Lw85HznpYq+xL7sK
	 wdnQs0J3YEOrw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32BC1380823D;
	Fri, 18 Dec 2026 02:00:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next] bpf: Don't speculate past fd type checks
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179755920474.840038.17600198171274246158.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 02:00:04 +0000
References: <20261217011654.2863127-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261217011654.2863127-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, torvalds@linux-foundation.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu, 17 Dec 2026 01:16:54 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> bpf takes an fd of any type from user space, checks file->f_op and uses
> file->private_data as a map, prog, btf, link or token. When that branch
> is mispredicted the cpu speculatively uses private_data of some other
> file as a bpf object.
> 
> [...]

Here is the summary with links:
  - [bpf-next] bpf: Don't speculate past fd type checks
    https://git.kernel.org/bpf/bpf-next/c/b5d2dc08f2ba

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


