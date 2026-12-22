Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963397;
	b=JoFZMk2R7ZvxwioH5epKqTG+5m/oBh+1tMKfFWoGpIHUc44HEIJW8NTIZIBmjXJlV9e1
	 VKFaX7EsMB/IOBE70+RjirXHNTs4G/egCw2HCPm7/0/MMpoJM6GSasvBGS07flqPYxTpU
	 qFDFqqt9uFAY81OSytBtPCOfgb++ugJC6+WV9WDN3Y+erkiwYJPaglbzCBN6miaxpVV8g
	 3stj7r0zVjB5tGjce3cXTgWe/AZFeMBLyqk3M+bbfPCECMjWlMFxFmdIYNBVOeYOsby1T
	 liUIVrC8VPuzsGv+FNA5TulfaqwzJ+yclBpq9xWUqvVUovtTiFQYssv2/8PILS3dGQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963397;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HVqNfE2/X0l5Q5GefFxrbWf1+O1pRdS5HTGraBnbJcw=;
	b=2NOQ1mDCr370at5bfuHA9DJCSmsvEKkrKSe8tdZGtTRBKraS9HKvFou409PJqRhCM+Tg
	 WQw+h8JbGU1c2YNcK/iNOEmAnBLABZFFW+TKHhR4MMf0pMl11+Q7X88Uz0oLu088Th4XR
	 uyYvRznGZkuo+fM0d095g6YDps9d6jH8k/wqQAcNOt5FbIcge+ErmlnjmnkmBfngG416D
	 yZtmIsD9JA+BQVDf04ZJcBhUMp4xj06OyxRMgSI4mWbgEhMGsMKd9NkRWRR2TkN/IKrtO
	 Bz20HPUJFNVQ/4DtsMLGhwUjUag40rnWaEcDLjntobdsdO498+bPyidft3/KTDv0NRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkGEJr25;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B35606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 18:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkGEJr25
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EBA21F000DA;
	Tue, 22 Dec 2026 18:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963397;
	bh=HVqNfE2/X0l5Q5GefFxrbWf1+O1pRdS5HTGraBnbJcw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kkGEJr25ZLGr5oWlPq7RFYA9Y1c8eTIyVLYPqbjONF6hb+MLg7J6LTBsh+GBFMb9Z
	 sOfjQxvPs8G6GfUVHQGncDfSsJLoeCgfLMSQ9vBf/d/fV32J3IBGh5/lF6CowUPy5I
	 gPQcxZTLi8AV3KMoKQEX3slxf2YKK8A53nkizH0FWK7T3hpo0hmhHXy7O0tLYHMt98
	 N8FeDmax1A5j3usEObeTjjVP3SMimhe3V3Ceot/CzTk/DPUPeULYRhzVyu7o0G2X1J
	 N9toafAbVty1TafAmxZmqPaUdyeIyyaxINaVTGpOj18NoPw1AKNYHqljIMOuvmBuqq
	 4CRyNPBTNeitw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B643808236;
	Tue, 22 Dec 2026 18:16:37 +0000 (UTC)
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
Subject: Re: [GIT PULL] BPF changes for 7.5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179796339601.1050289.2824880385722238714.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 18:16:36 +0000
References: <20261220220522.3340437-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261220220522.3340437-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: torvalds@linux-foundation.org, bpf@vger.kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com

Hello:

This pull request was applied to netdev/net.git (main)
by Linus Torvalds <torvalds@linux-foundation.org>:

On Sun, 20 Dec 2026 22:05:22 +0000 you wrote:
> Hi Linus,
> 
> This pull is much bigger than usual: 90k lines added, 26k removed, and
> 440 commits from me (356 patches and 84 merges). Half of the new lines
> are selftests. Most of the rest is the verifier.
> 
> The following changes since commit db76e4b3b62c3466ba829ce49da26324be6ae1f2:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] BPF changes for 7.5
    https://git.kernel.org/netdev/net/c/52ea7895c537

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


