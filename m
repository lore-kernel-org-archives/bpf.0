Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588211;
	b=jUjIJUr/g6VvdAgtnSmQA3ZbfxWbImp03PBIop0dvK1KCJOp3psz7GlJHjJUOayIqw0/
	 r+B2VZI5dudpZPFs32tJ/6qUd3WXIjx91oU3t093Wt92qHzK1PfBhDd3w77Pe177TGEpo
	 jXUNMKZgbaIhsA1kWeEZPH0H6Beu+5CJRbzPb4kuW6WBTevUy4RvzAWx4agBlIQ1vYaYv
	 fwOWACbLoX4yqke7pJq0H6QzEIjRV5ksQQuQKsikbgj2SM2/7eeDOeNadHMKC+6X3LaX/
	 Rh2fTa7JMgteVHClQjS/1bvCykoxYK6aS+HW4w520wd2OVpGca9aA7wHGwKmFRbCwBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vbjinawQwxB9VYr3dcHU++P67FD1LhYkPxDElp9X2Eo=;
	b=LoqqJYqN2OBlQW6BxBoRuZPDwBaMV4/BPkV7KAQt6SuTy2YW4VsnlHLE2YbqrV9XuITH
	 0Kv7gdCVKCKdHsbgOXOn4kdbh+XB444+focIFVed7zG5e3YcWYrPhNYOkcjGolrsdiVpO
	 I05DqDCc4Y0KkyHPw23HuoBa4ZWdYv3DvxUyiDdG9yKgJIclP99mocJXDk6Um9ZYlIvQa
	 gHUzftQ9gMDewyN/gYpTlOve3nXHni+D3uPMBfgyzXbIXxCDKfgRZPumi6UF9QthmDq57
	 WJtq/6fLxVqcSvr6VX/Nrru+ufIFhMtHqbTT23NqBHx35boyiGtFL/KTFoM0fW2FvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsfsBwC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50E1606A68B;
	Tue, 29 Dec 2026 23:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsfsBwC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEC8F1F000DD;
	Tue, 29 Dec 2026 23:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588210;
	bh=vbjinawQwxB9VYr3dcHU++P67FD1LhYkPxDElp9X2Eo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TsfsBwC6Qx9sC3BHLuK3ceKZf+bF85aDWx3rPzb4LLhDpikxmNrGc7s3p9Rm9+pb/
	 rRm9fgHFywTdxA4sqgiU2mIik83iIskOxAa+/me0Jb0EBVYPr9U1tc2VceR14g4KCG
	 fHfctTyiGepadpXbSayvXLlAlx/uPtdXVYQwdQvOtQqHXMf2GFEEyaROVowlyHHDkB
	 pFROFhgQncncqIx8UP1VBYVCGysXegxc3iDZqnomjyIgKTELOR4QFbM8UnmElSlP0i
	 WF3Qc5h5oaezd7JJvfELLthGcgk5SXMZpsmqsY0CKyMp1klfR118MZWUOrzf5oO5T+
	 ERz30Ac6zNAFw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D72380820F;
	Tue, 29 Dec 2026 23:50:10 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/sched: act_mirred: orphan a prefetched socket
 before redirect
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858820929.3116484.14807210341904392001.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 23:50:09 +0000
References: <20261219195947.111145-1-shirzady.1934@gmail.com>
In-Reply-To: <20261219195947.111145-1-shirzady.1934@gmail.com>
To: Nima Shirzady <shirzady.1934@gmail.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, daniel@iogearbox.net, razor@blackwall.org, ast@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 23:29:47 +0330 you wrote:
> bpf_sk_assign() can attach an RCU-borrowed listener to an skb at tc
> ingress. Such a socket is held without a refcount and is only valid
> within the RCU read-side section.
> 
> act_mirred reinserts the original skb, rather than a clone, when the
> redirect action can be reinserted (dont_clone); that path is always at
> tc ingress. tcf_mirred_forward() can then queue the original skb past
> the current RCU section: dev_queue_xmit() for an egress target, or
> netif_receive_skb() for an ingress target, which can defer it (e.g. via
> enqueue_to_backlog()). The queued skb, and its sock_pfree() destructor,
> can then run after the borrowed socket has been freed, i.e. a
> use-after-free.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/sched: act_mirred: orphan a prefetched socket before redirect
    https://git.kernel.org/netdev/net/c/47a06e426ed8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


