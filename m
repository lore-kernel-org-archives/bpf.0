Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657009;
	b=1Fwsu65w7BM6br8pmMrOGXdxy9QurC7u469mDLBeIiC2f/7kuYGufdJCC5Nll9ZSisIS
	 UqldADOGFzBdGd3QpsS57bA/AO5icV7WktIzVkU5BfO0EXdBkSN7WQUxSc0uSTB16PD0a
	 3ZqIIgmkNQnJC0GJInTTT2nuJMd2tDximiUDPpwfzFXUUV84jzoNbnKMMuInS+ZQdQo5g
	 cbkk9I+z/hUUGNG1kDg3D8wU+YQw8VIk7BvrTdBTdMtttOzU5qy8FcLr/UQmDSFPxz8j8
	 NBfhWkES2ifs36kjJdl5ymdKT9eyXZDhJAhWom3YZtYJw0O/luLH/0NsrqayFfQrQPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TJrzP5DldE71ldHnXmsmpOMAJSGGttxQmI77kN1+uZA=;
	b=k5Z1IbNJwlleZnewWFS4Z/NXxOWaVIVgqkPgscLt8u5yrvVmyK86vOcWozkQNhl8VfZ6
	 KxqgBaUxEa9xdpbYdips/L3zoP0pl0ex+olh+0+gBzEHnXy2vAU3dlDWq4LJma5VqcYaw
	 9EazWu9vqSn9vXTG5hWgxytAR8jfVESHiCZDVawNJnIBae+p/sMUuViA4PRTTMvEDxHt8
	 ujUYXK6M3+OYs4H5mXitG/q/aDTeFSiWl5A0Nl5SrVhHcu9T5KJgcNumEr6ZPisuaWGOn
	 +rH7PMgqHH8LMqAI/xLjDax8oyqSxPSIMsM8Y/leKJI5jV9LOORV12qPDBNoQ7nmLNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8CoC5bq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B324D606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 05:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8CoC5bq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8CC1F000D9;
	Sat, 19 Dec 2026 05:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657009;
	bh=TJrzP5DldE71ldHnXmsmpOMAJSGGttxQmI77kN1+uZA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=h8CoC5bqgvzMdW4y854LOtSZu3g1XHaDTeKEd+kU/yQL4UdKYjDDO+t6YacVXHYqF
	 AjGdVjTT8sgVcD3nrx1oOzS1n5fzIrVKI/3Di1Tg5iaiuyo8HwDohSuNPGTg8dw08o
	 j1NQ4r+ictOEgRaqm1zDVdsaORhqXF6Bm0UL9YbqomeKDRyzWRYYgXIVmJEyPhgchU
	 4I3oufQ6uBtYfU7Kg24gCmUhtNVdWYOshziBgQbGO6FFH9gx8XQG4kLvArmn4yaKgr
	 gJhyDzt0aqkK3Js/aznXgdR+wAEYIdKU0Q0u3QU9jPWAN+CiM1w6uOaydGxI3RYgHh
	 03+B1e1p4TvTA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32CC63930220;
	Sat, 19 Dec 2026 05:10:09 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v3 0/3] bpf,
 x86: Skip IBPB flush on CPUs without unprivileged cBPF
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179765700775.2154613.6058316775639104298.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 05:10:07 +0000
References: <cover.1797585110.git.vmalik@redhat.com>
In-Reply-To: <cover.1797585110.git.vmalik@redhat.com>
To: Viktor Malik <vmalik@redhat.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 john.fastabend@gmail.com, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, tglx@kernel.org, bp@alien8.de, peterz@infradead.org,
 jpoimboe@kernel.org, pawan.kumar.gupta@linux.intel.com, mingo@redhat.com,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, vschneid@redhat.com,
 tglozar@redhat.com, anna-maria@linutronix.de, frederic@kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri, 18 Dec 2026 10:17:07 +0100 you wrote:
> Hi,
> 
> we have recently started observing latency spikes on systems with
> isolated CPUs when classic BPF programs were loaded in the background
> (e.g. by NetworkManager or seccomp). The latencies are caused by the BPF
> JIT-spraying mitigation introduced by commit 96cce16e26dd ("bpf: Support
> for hardening against JIT spraying") and its follow-ups. The reason is
> that the IBPB flush is currently broadcast to every online CPU,
> including the isolated ones that never run BPF programs.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v3,1/3] bpf: Put unprivileged cBPF in separate packs for JIT-spraying mitigation
    https://git.kernel.org/bpf/bpf-next/c/8ed0a317bcd1
  - [bpf-next,v3,2/3] bpf, x86: Skip IBPB flush on CPUs without unprivileged cBPF
    https://git.kernel.org/bpf/bpf-next/c/1f088c17abf4
  - [bpf-next,v3,3/3] bpf: Keep one cBPF pack allocated for systems with nohz_full CPUs
    https://git.kernel.org/bpf/bpf-next/c/68a18a34d80f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


