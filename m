Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959868;
	b=gjRNVLOOljTSpw/WIykBLTSJhWhhi7okCV2glF8ddBVfG7s62I10v0mHIKVNvGyJE57o
	 lZe4rAGXkGeMXGEL5vnPLfStW98O2pp80Lyk6qmbZImp2HFKHxFlGk/Zfc9ZyVIUxDku7
	 g+VhlfM7f0v+vj7mRoEizSgPbQrGHhEYLWsO26ei8+keUEKIG35oBDyUmBdJjZ5wOm0qE
	 z6w3bpwmNCHsw7df9q9mlJ5d7EIHZAK0xzIHAFd/zg6X/KcwZ/7A8OGy1oQZqDzw/2K23
	 zzWMrgcHZcexG+fwg4tlL4vfU/if2tPMSA1rO4STEXi0EYoZ5aWMemy90zxV2SJoMIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959868;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=9ToBkrkf/uuZ8QqicpFt27UUzVCOAKiHQYiAot93Sqw=;
	b=m+x7lGi3JXBkgw2NDm08hZDouPzfy5eRA1tXz/PZ2MJvIpz0Rs+dPn6mEcAXbQvJRtiB
	 1Kj/hqEv9F/Wb68U5PYbewpnHR83FQSh79Q1EtmjtJTAty/HnpXJ8o8eQZcPOUzcr8Gnv
	 F4N7JRwjRjcZhRnI2loxUFhS9DfIw3E9/JXnLU7Nx5M8XuAQBAtxrujPWDoWRV0BSGjb4
	 8E/TYMCTfftNDtbmG3OZU4sL6m1aEXh7h/K8BEcobc4By52nfcjJeTWKPv5SbxeS9xSAK
	 kScNt6eDMNZPD9dU/V4J04EEgD4/5q1EnvFMwY6ui14KXEEntVhNddrjMYA638q26kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJEqkn+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFEE606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 17:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJEqkn+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A801F000D9;
	Tue, 22 Dec 2026 17:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959868;
	bh=9ToBkrkf/uuZ8QqicpFt27UUzVCOAKiHQYiAot93Sqw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=KJEqkn+BAiqmP+i++BIGZf6TtSMHhUobngHuEIYZaVlL5VtAhMFJ1/kZ1CiYlpk25
	 3Z9A+CWGKkSjzchV8S+3ISdO8WS18jHwzhMl3vq61LqO8iO8rIpjJeXpauvk2XCkqz
	 agf13XHvDf4V0loVtWSmte65BTY6LnQ74bWYO3OW11PJlhzlM+kCCyZCy0hfKoTMLr
	 cP0ysxv+zJQZO1nnaHzJqjehVvoGn5cqd2tReXjXPwQMXGlIVDZnpTXN3llzzHuN/r
	 2G2jFSljdDFe4ARVoLMKTHgxdpLTOUsqdh3tUCAUcP1aZObyGbwCld9XHlVigLdd4U
	 RjH0QtTKvgpBQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBFC3808236;
	Tue, 22 Dec 2026 17:17:48 +0000 (UTC)
Subject: Re: [GIT PULL] BPF changes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220220522.3340437-1-alexei.starovoitov@gmail.com>
References: <20261220220522.3340437-1-alexei.starovoitov@gmail.com>
X-PR-Tracked-List-Id: <bpf.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261220220522.3340437-1-alexei.starovoitov@gmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git tags/bpf-next-7.5
X-PR-Tracked-Commit-Id: 6eb627effe3d01088c29ad34b9d9434141efd8a3
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
Message-Id: <179795986687.963899.9421740295806617250.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 17:17:46 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: torvalds@linux-foundation.org, bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 22:05:22 +0000:

> https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git tags/bpf-next-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/52ea7895c537e60cb3b6e15831ab729d3f9fac2e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
