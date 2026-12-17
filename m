Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480006;
	b=l5ltfEq5wZjpy2YPhMdLeIUl8nVnPME3kFvUScfDh9AAHlwBOnRb+WM0fAJvsyD1LJUE
	 DLG3SGu67hw9rtXic3Y/gqNXMM1eSMM5NZkNUkXUSTNRN5fCNyc3KQzCgK6gTGnMPcp27
	 DGmP6K4KSfmVSJGmAE98QBhayuWjvGnRDh6bhgAdU+t3Izta5BiyHHtmc8NbM6av8FC1B
	 O6beT80+Br6SRorYFDUwHS+TGfykqjqBr/8iugwGlYOTECvJ+78+ea5En8MdMJmgy2I6L
	 y5lSDEExLhIaPt+kv2or/Dhk7sWGvEITZU0sOeNlky3kiMpC80sX3GLzjAZV9mPdvuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eRTKVYJeVb96m9VkVFTHfaTDILR8WIED3iovW0OBPA4=;
	b=yfhSA8dXoYT6dHu7wEN3XutEfTGJFWv1j3c+Q94hYnVZf7TKXySAbAv5Nr4OT2iLdYTI
	 lVOH0BkO/YxFj/0wIOgxkq0BRyUstl8aRcWU6FvgaM49PXiDPrvwwKSQr/emSYaim8jTD
	 LbhTFSCi1Pcd+xKSz37kvR3jqlIk+ztHRyLo8GxFTpC7QhI4tx40RKz6v9PdY0DBAY48M
	 gG4mJSptdKQW72ViPXtX8WNjw9U5lcyUwqPOx7Y8k+kVBj0MnqfRAzLIa4o1fGEGt28xj
	 X29kiQv8nhbiMXG5BN6VSHpmB9tHPxpFUv6ynqgrLCBV7kxM1r3EP7FsyNjbeCdWnBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpAqSQBC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C032606A321
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 04:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpAqSQBC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27B921F00936;
	Thu, 17 Dec 2026 04:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480006;
	bh=eRTKVYJeVb96m9VkVFTHfaTDILR8WIED3iovW0OBPA4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PpAqSQBCZb52qUOcRLHTprLn+Oh1XQBixSNShoPVo2JkmX3+m7Oto4EP5ONo/y3vu
	 x2+bGanLFEqXRa31S8dOYKA+dv3+cUEnBQ+Hw57OicuvVnnvsaw8LWKTTQnQiNghsV
	 Eypl8R33HInYBvc0xqe6nflsCZtZVEkDGrPCj53/h1i764bhgqBxBwS97Iqcg3c9oi
	 8ffIoPXKqAHwkuefrZik5q3Uiu9ls1BbTqQ6vT2QHdzpMAZcOBxkLrjGd1TvMnVtg2
	 ihrzXT6JGu02V6Bw1Ip59evxuKBJdZjAy1ASqLTgCrU+/kl/E56dfaHoIoDNfQVPe1
	 sTgXr0zxwTwgg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C93F3808236;
	Thu, 17 Dec 2026 04:00:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v4] bpf: Report RCU-tasks quiescent states in
 array
 and hash map alloc/free loops
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179748000466.2104079.4396791904821402066.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 04:00:04 +0000
References: <20261211122326.3545814-1-dreamdiagnosis@gmail.com>
In-Reply-To: <20261211122326.3545814-1-dreamdiagnosis@gmail.com>
To: Eishun KONDOH (shun159) <dreamdiagnosis@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, paulmck@kernel.org,
 riel@surriel.com

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri, 11 Dec 2026 21:23:26 +0900 you wrote:
> Several loops in arraymap.c and hashtab.c walk every element of a map,
> and for per-CPU maps every possible CPU of each element, while the map
> is allocated or freed. They only call cond_resched() between
> iterations. That does not report a Tasks RCU quiescent state: it is a
> no-op under PREEMPT and PREEMPT_LAZY, and where it does reschedule, the
> switch counts as a preemption. The task running the loop (the
> BPF_MAP_CREATE caller, the kworker in bpf_map_free_deferred(), or the
> task dropping the last user reference) stays an RCU Tasks holdout until
> the loop ends. Every synchronize_rcu_tasks() caller waits for it,
> including ftrace_shutdown() under ftrace_lock, and BPF trampoline
> images freed with call_rcu_tasks() pile up in the meantime.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v4] bpf: Report RCU-tasks quiescent states in array and hash map alloc/free loops
    https://git.kernel.org/bpf/bpf-next/c/0f52c4d4b517

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


