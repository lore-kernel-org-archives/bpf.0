Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446208;
	b=X5LBWcMwucjLemFqdmBPHA3vWB8ncQ9LnrbqnuxmZ7xbxc3E34ip98KKNUYjU++AXUDu
	 0dmEnLeu940mxtztonf+8m1Fss8t0QEOzPBQcS/PEztHLLqocjRuDNZrfP6SLdAG8Wh/b
	 SSfFj/aPb0jdolfTKpJVsErRRDcxYh49ok9tb9HaCv3/R87GwBmBRbWH5spcoBMHRXloz
	 14A/3dWn5WTMrIyrKAJaYLL+2ve4ieFA4USLOWHznqMynhNXLC8kkSww9cErlKo253IVi
	 MiEPDy03Hc8TJPI18aJKSPvqla9EIbUNF/o8yuQ65sIETMGF3Pe/erVzhqAEt3Ai1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=5Du8+vAbSih3s3X37ppXIhD/nKE+La3vE/biLZ2wuv4=;
	b=p+KmzDUvOS5LjLxcZh0Ux3647+x1XHPtBfrmp5rKbBqR/4t8U/YRIuB/WWGY0gX3aWGP
	 vvtyk+wf/5kIoLvbHL0F0DFI6m/9u7tCcaXYC4SzgS0J79D3x2saG/2AkVU2XDrhQqZLh
	 9P1uOmSpRT7jjAcH9lDnt3uUZP7HLl0sqou5FP5PRVYvQ+zIvhY+ubvLZ3EOXo/VUJ7+Y
	 R3h9kTlzWcE9f6hPGWezJhJYcbDg3p2YpKROUYpEYZUA/fCXJd9ria35fcvec6q5yKmq+
	 u+44Kc+mLMj2nTm18OuoRRl897UZ85CNO/97TqfvKr0/cPLQL6xEFqkbH2Xfo+Wchhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgflF9RQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E076606A322;
	Sat,  5 Dec 2026 04:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgflF9RQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E471F0092B;
	Sat,  5 Dec 2026 04:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796446208;
	bh=5Du8+vAbSih3s3X37ppXIhD/nKE+La3vE/biLZ2wuv4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XgflF9RQiwZGeAjZTEqCtIwsOfNpyGSWVrg+TNogzjwI89FxICPvaZrteJBjgkdjO
	 EqAWNkDNEwTaVu4ztmvuvy1Ftj02TjxKVBtyeFdYuzd5Xvm1h997Lpw9Xeq6KDlaGv
	 JmBr6sSfGkkOPUcSRawR7k9DBuIynH0O7AbFR80gfJ20iMUFF0VpKHcXkAMHgXhwX7
	 NFLF3KuDkANCA6qw+E6NNUzt9H6R/Q1pxXAVM5+XbBWXZBJx4u5IeKloPT+r5Dyi5O
	 UY9vpP6US5RR1fMOuPK5iqY/1F5SPdBNvoUmBPFjuacM4wBD5ocSUlFnMIigdMpMte
	 khc7AWX6VgVZA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BEC3808236;
	Sat,  5 Dec 2026 04:50:08 +0000 (UTC)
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
Subject: Re: [PATCH bpf] bpf: Destroy inode storage after an RCU grace period
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179644620716.2070826.6320701718425445802.git-patchwork-notify@kernel.org>
Date: Sat, 05 Dec 2026 04:50:07 +0000
References: <20261203163706.50213-1-mason@kernel.org>
In-Reply-To: <20261203163706.50213-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, kpsingh@kernel.org, matt@bobrowski.net, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, john.fastabend@gmail.com, paul@paul-moore.com,
 jmorris@namei.org, serge@hallyn.com, yatsenko@meta.com,
 mykyta.yatsenko5@gmail.com, linux-security-module@vger.kernel.org

Hello:

This patch was applied to bpf/bpf.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Thu,  3 Dec 2026 11:37:06 -0500 you wrote:
> BPF inode storage hits a use-after-free on the inode if an RCU path walk
> creates an element after security_inode_free().
> 
> bpf_local_storage_destroy() expects that BPF programs and syscalls can no
> longer add or delete elements. But bpf_inode_storage_free() calls it from
> security_inode_free(), and an RCU path walk can still run a BPF LSM
> program on that inode until a grace period has passed:
> 
> [...]

Here is the summary with links:
  - [bpf] bpf: Destroy inode storage after an RCU grace period
    https://git.kernel.org/bpf/bpf/c/f6f85b59efbd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


