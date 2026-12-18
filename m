Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560406;
	b=SC4Q0kDjwdV/od8yyd3sCaeMuJqWFULpXO2e36im6WgP+FxD4NECtI95dok2iNTsZtMU
	 9T3s4EXAVWYU5wal5+xdf6SHARkUi9YaawIxTd3/OV7bIkCNo/9AQgg0NlDTRs4mnMKB+
	 1+1FWmMJJ74wteqzFBIFU+gcEY/5eVvVCrgsAG65vztinJ5yHaw07vJEkRrX71xFY0Rgx
	 uZjP/Cluy9MxJWvEoBJ5eYZ3mCQhZDR7fsxXRgiUwWvRj6ir1QtSkrjfJvjzFajtFqk4e
	 e1OZplSW+V94VSUDqonNEBmCScO9tSESOMmOj0lvM6dpEFMupszi63d1PZPbdU+tefg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9k87r2zZIfymF7DR3tl2S2kyM5mlrddnqGVWJw6Zo60=;
	b=SjYG5HUKAzh4PYgqmDLBHXfvRoATmu3LNqiDLRI1M+2kr0HUtS/nC6+jJGFZ7Fm8UUzO
	 M3xs3dJQ4AZBA2Z+0NnO9uIKdzQPFmPsQJU5hncIXYIT9jCl3X0gHf5rh9AViko1zKNO9
	 kWiP7AWf6gtnSPpPioxSkHoKrfLnMB7M2lzTIyTXNZcOp9SxO1fwL0bOtbO+vLsWopMqw
	 klOQPpKtXIhXfB/Geo/1a4hyvwfULK9faZ8t2TsR/LWry4Hqu1o9iLPstNC4RB4hgSgwI
	 TwvFuqziUgtNiu0JvAxiPYyg5nqWLut3OT7gVPjkkvzF1Y1Y6FUI9JZpl45m5l/lGmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KovDifrr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293BA606A31D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KovDifrr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F403B1F000D9;
	Fri, 18 Dec 2026 02:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560406;
	bh=9k87r2zZIfymF7DR3tl2S2kyM5mlrddnqGVWJw6Zo60=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KovDifrr5GiOb5FgynuP0aa4Ux5dBbPh/p80tEBR5oIsLXBvCG39PxuAjGoj76WX1
	 ASr8EN9BVyeF8f7raDmmoWNnGwiDsJTQJMFeTLvWIMDrZckXgohq5G1sn8dhs2snzl
	 ju22Ygx/Z4vOFogV0HtTNK+3IxpXoWaUG8Ivk7R+LGMWwcptwardpvkN4UkQgAjsI8
	 boJ2F8iwNMk3WquyPQEK2e6iZmXvBSXU4Djst9I33daypg+mVv4ycI9Df0kld5moVX
	 3badE22ATycGoxREiU6c5cj0h+cSpkjBHLVt4NekGotAKu/1APV+1J0LKewaGqKcox
	 +b8uBraZYho/w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DA3380823D;
	Fri, 18 Dec 2026 02:20:05 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v1] bpf: Read the clock for run time stats in
 program
 order
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179756040450.848358.4223463176865662728.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 02:20:04 +0000
References: 
 <3471abfd684c4f8ac8f67c7126f11375cd77b5be.1797545797.git.memxor@gmail.com>
In-Reply-To: 
 <3471abfd684c4f8ac8f67c7126f11375cd77b5be.1797545797.git.memxor@gmail.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, eddyz87@gmail.com, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, kkd@meta.com, kernel-team@meta.com

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu, 17 Dec 2026 23:16:43 +0100 you wrote:
> When run time stats are enabled, the kernel calls sched_clock() before and
> after each run of a program and adds the difference to run_time_ns. On x86,
> sched_clock() reads the TSC with RDTSC.
> 
> RDTSC is not a serializing instruction and does not depend on the result of
> any earlier instruction, so an out-of-order CPU executes it without waiting
> for the instructions before it to complete. The comment in rdtsc_ordered()
> says so too: "an RDTSC instruction can be speculatively executed before
> prior loads". When a load in the program misses the cache, the second RDTSC
> can execute while the load is still waiting for memory. For example, with a
> load that takes 100 ns:
> 
> [...]

Here is the summary with links:
  - [bpf-next,v1] bpf: Read the clock for run time stats in program order
    https://git.kernel.org/bpf/bpf-next/c/b53684baf32a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


