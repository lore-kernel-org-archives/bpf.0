Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621407;
	b=fiYk6GND1oF1X3Nf+LbT8mkXOCfLlbCwwguqM2jmdzk4vP83Me6SBlPl60Vrm1GRh+kM
	 hqTmTUqPhWXYPhubzVAnAZlGiqMnZ8v5T0HTM8VX2+ZuA06ZrYR3OYdtzqGdryvVx0l07
	 o58CC8zV6c+vAXKaUEhjXwWPtixG53vHOmmhJz6g0gyLIrb8MeXtb9BK1H7lJ4BBY5hID
	 F44MzQKHt0clXD2DfDKE7YZiXbKEJOpIlXcmSNDkSygZc6PXfb5sN/6efQunQUS2to0Oc
	 +5bMAxGJg1tU+N7AxIzFkjDYyywzZjHr+dd/TI58j7raN0YEcvpwSZPrkb8KEMmPgTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Kq56wltLPRsXFG0fVMU4qxBTAdIhVoT0LTumu/cWHEE=;
	b=FW8IaqEyfAxxUhnvc4QDx6xx6VsmujCNsdwRLk7FVei9JcvX3FA8NQ2DqU3hcpMKCN7p
	 MIP8Xzbps+vCu83RdMP/Qk4Hc9zxxdsMUfgmnMf6Izi/XqRXwDnm5WHF+NK5shRvr5oVc
	 JR2zGULTYhCIWlmUSMOZXI3egkqytG3SjbzqQmpTjXA8msQ2JgIwzjPDs01J28fwrCSRs
	 Kw3BLVy1pb0nxNJfIB15EkDMN7WyTKv/Bkwm1njsC/cEzyWJiezhXFZsu/Th+QfNbrTxG
	 IcSl+Qh50Uf6RoYjS0SqozTj4Tp2eN7j3+wQ08WiADPr9SF9mDhlh+csuK4jBGnTZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWMfXJUw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C95606A33A
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 05:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWMfXJUw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAE61F0093B;
	Mon,  7 Dec 2026 05:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621406;
	bh=Kq56wltLPRsXFG0fVMU4qxBTAdIhVoT0LTumu/cWHEE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KWMfXJUw2IWWvKN2d9LCaeM0nTvjJrma1POTI386wWzfUtwLY7m3svAwTzLsRdE4+
	 R9+HZf0Xu7ulRqMy4YvRKjL/lPnL08KWZB++v92PUzWq2Q6tvShvalHTUntg6bpBCX
	 WU1Ch8XR2RQCBq8yMivKz5Hjzd/5ws+7YKX4YhhhgzPZAnNNiKIXvn94jYq8mMmESe
	 aTCQ9qUcbM+lol26+rIXBQeF+NGti+mvqr2VXXOtVoqZr+56Jq0fffxs2sJqGFUUiP
	 CRaApeZ0goZrM2rQwet++V52KiSG7OPBVTYMszadpKxKx6YsMV8EL1t8Sa+F+adurL
	 W4R+HSSyCptMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C1B3808236;
	Mon,  7 Dec 2026 05:30:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next 0/2] libbpf: Bind the arena to programs of a
 light
 skeleton
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179662140565.3413662.18375992733864439843.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 05:30:05 +0000
References: <20261207041644.1801926-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261207041644.1801926-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Mon,  7 Dec 2026 04:16:42 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> libbpf binds the arena of an object to all its programs. The loader of a
> light skeleton doesn't. A struct_ops program that takes a pointer to arena
> as an argument and doesn't refer to the arena map loads with libbpf and is
> rejected as a light skeleton. Fix it.
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/2] libbpf: Bind the arena to programs of a light skeleton
    https://git.kernel.org/bpf/bpf-next/c/73f747494637
  - [bpf-next,2/2] selftests/bpf: Test that a light skeleton binds the arena
    https://git.kernel.org/bpf/bpf-next/c/e77736068d1e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


