Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055014;
	b=Le5I5ZqN4q99bjjryY8MsQGfFSp8/iiwDtHUqfvFREKa0FU8u0cqaJry7WX0fKHP7wwO
	 0Mu977/Pxlh0Fc92Pi3t5X4eSPP/fYAd3NXEyDrLMEi8vlvtfOVXDbD24LlRs/Uaopjg1
	 zPtJPFcgoabxN6pHIvew9B1vnl2hgt+mMCPV103Ccr19jF0l1WQkVrtYIiRTs6P60/M4O
	 OmGWLGXRtk/1aOp4MVDMVqnqT2gxpVGQB+vaa8GgvlsAqSV8IZviY+oP9S4Lwnp1OofSs
	 pZPPd/Zuoj4rEwge7n+2hZCGISPkech2Unb31tZuRSjFuSRQsUHmG+eAEkXRAqDxF7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055014;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5WpZW3JnR1rgL7FDbS3qTu3sadNnCifxpzXzt+BguG8=;
	b=xc9qYolYTmQWh+Jnt6wsLpnp7laptGmy+uo/NMJC5EE3tDWotAEfdvK3NK+7giiCZe1V
	 NmzD6VdGFqkFhE/OSrb9IrskFj8p5jTfFjcHYrEkUfHG8dRKHFV+Bqm/79PdN6kYjrERX
	 1uJoqJFXHrlm7gqb3mdMms7y7DStkC4SqaRLRLURRRTVnkrtIkzedh4pgV5pccQ1FtcwH
	 Ge/ymjZvuW88V+hQHT86T1KFoYB+O6t7W+02wgwR9dxJ0hxl63jDXJQmXA+U+GH71d0Za
	 ZmyjNjaR6R4/Q+CAmj5pYkwpKuHeaGolcrPcOQJdnp5KKsAL0C6PZOg/tdn8c+EC5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN0N55Sj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397C0606A693;
	Mon, 30 Nov 2026 16:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN0N55Sj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0374D1F00A24;
	Mon, 30 Nov 2026 16:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055014;
	bh=5WpZW3JnR1rgL7FDbS3qTu3sadNnCifxpzXzt+BguG8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cN0N55Sj+WC807NEk0ohUdF3p0hTbhqKGvXFYsBvwto6IpmDOYGIHNW0uZ0xu/iHV
	 sHSAW19yaty0/ZJshiwoy8/bzywRMAgqsoQLIbCS08jD1NU7QeXH2ibkUF0+AhbNCj
	 oRlI9tW7EZaWyopnd0AGHSXi3J6rXqqSlj1hXGGGgbGqYVVXg2WkUc7tkiFdmeIQF3
	 escce2947iwncYanDyOQnTA/l2EEMqUwhjhuazz+qDE0cpCh1EdmjzkOk+QYbzTxVM
	 pVPI+/Ajf4eHoMQPW7QJPFYUviQO8wH6y0WSf/cpMFnj0juvFwRdXzY3qB/Jv1gHWj
	 RXTN8cHURtY2Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB7B039E4DAB;
	Mon, 30 Nov 2026 16:10:13 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: fix CA module refcount underflow in
 tcp_v4_syn_recv_sock()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605501249.3403811.13807749240665028294.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:10:12 +0000
References: <20261124062625.264148-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261124062625.264148-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, fw@strlen.de, daniel@iogearbox.net,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 14:26:24 +0800 you wrote:
> Issue found by sashiko [1].
> 
> tcp_v4_syn_recv_sock() creates the child with tcp_create_openreq_child(),
> which inherits icsk->icsk_ca_ops from the listener without taking a
> reference. The reference is only taken later in tcp_ca_openreq_child().
> If inet_csk_route_child_sock() fails in between, we go to put_and_exit
> and tcp_done() ends up in tcp_cleanup_congestion_control(), which puts
> the reference unconditionally. The one dropped belongs to the listener.
> 
> [...]

Here is the summary with links:
  - [net] tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
    https://git.kernel.org/netdev/net/c/431f957cb67c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


