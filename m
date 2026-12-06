Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597473;
	b=nVe1MyFRIZAiAMWQgQFVNrPeEAF+NDhGz7i2yWdz03g7e5ZlqPnDjN0yKJsKLROlJOA5
	 FCGnllx7ozOwKxFmQ5zszIg808FtCD8Wg3g3KaFEQAWiLdkDxzXWmOI9Y4AtE0UkYV4it
	 /5q9K+xt0G/X3MP1VlBzWkMl/SyrdTSng5GqK2crb/wZPbSki53/zwQTA9UJ77g7IoGmU
	 +FFqlq/dNA4p6HeY9ZtkQkoUMTj/peG2SzpdZVnsESkEJUc8rfOAA+hlgtR6HVjMGGSSv
	 v3C6Z+ytWKRBbpsEuRasFTwK2mDQhd6TnQHHhlk6ob04X+zu2xUaNQG8ZyzGPQW/hiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597473;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HqueRcX8JYtaYCbCoLVebelcjXknZqoYhLuQq9fK5I4=;
	b=xugJdtF3uYlxs0wkK7s0e6gRmAeJCmCcDuYJAuIr0AJUHuU8v8i/6MFxnnfo8F8IyRGp
	 HqFsoOctqNooWiomSLFemu1aZLdX3v4xVb+FLyJ6rOYNrccgQBJhNz5RTBbA1CYv728xm
	 Mp1dC6YUug3nc1aU6dU1Np2pLz822Cy5rUhdd0ZfUv9uBMorrRmMbNCHV96DdpYORIYZ8
	 mONR9DSq4DDlZZN+na512n3OrKgTBx0xOCL1pL15VFvRwk+KjyATiUDZ0kD0m9oX7vzcA
	 wHmFX5MItdVdJBBh2jTkq1RmtCyVTN+N6zGDjuvkB0oAlTx2Tf8Bftwc0aMOHRvf2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeXtNtB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FCE60A2617
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 22:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeXtNtB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A218B1F00A15;
	Sun,  6 Dec 2026 22:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597472;
	bh=HqueRcX8JYtaYCbCoLVebelcjXknZqoYhLuQq9fK5I4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DeXtNtB0yO8GDEpfkBhmhsHz9AaCSyrckvp+YnC66ZPzWA9QFiYIlX5hIWhUE0/mq
	 mUSASNtdj2Bev3RVxvNyVgko3NYw1gtY09ZBtw6VbIc0sDzTvc6YnLlT90IWmmEMpV
	 dbW2UMMmM5/jljpEmD3z5W0pvT8ThtrmKXfaaTk7t4thdrd1JTZxJwRllyrkl58QaC
	 R8Du6ybxGsFci/COmAesy5u5ZhHd+rC0L90qD6zpTLN+XkveOJpZ/Ld9ioET7XvDW6
	 8yIEJN0GCKk2TZ0mPVgQp31hUe5qmZ6Odd8JkGxDbRRrP8r/n65DwlM1n64Zs/MwjK
	 L5HCd1U9XODtg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96CBC3808236;
	Sun,  6 Dec 2026 22:51:12 +0000 (UTC)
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
Subject: Re: [GIT PULL] BPF fixes for 7.4-rc6
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179659747115.2792667.17042068832008910894.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 22:51:11 +0000
References: <20261206013621.3015100-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261206013621.3015100-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: torvalds@linux-foundation.org, bpf@vger.kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com

Hello:

This pull request was applied to bpf/bpf.git (master)
by Linus Torvalds <torvalds@linux-foundation.org>:

On Sun,  6 Dec 2026 01:36:21 +0000 you wrote:
> Hi Linus,
> 
> The following changes since commit 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046:
> 
>   Merge tag 'io_uring-7.4-20261127' of git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux (2026-11-27 18:56:58 -0800)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] BPF fixes for 7.4-rc6
    https://git.kernel.org/bpf/bpf/c/f675d60c148f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


