Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520006;
	b=OOsK3bj7w210kifLIAOepEDxy+3tqR2m3eyMFAjAMCXLVkL/qnIiz/F7vMsItA3MOhsz
	 QJ4FwR7J+8TipEqJyE1qmREo1EASAXSlgQSEE0EjHhG8u7+m2lFA1oa+zLgZZ1+hagSPO
	 QWcKWFZEFDsfjfJNvrkLnV9ArMDQu5HaQKGC+e4UF8W3Hh5gDW/dKVv5UnzfThL5MlpGp
	 FcMPjz4AptgJ7AJQBWmkVRywRlPqB7Pwu0fSlg8vLpEsmE2x99qth6dxfE6hyX8tPigdL
	 m58yYBaA63Blt101m4pbFcIm428N8lzD7lKo4DV1fT1nJb6iCPH6jRcMWs45uj5QsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rkiKskx7tI/poizGdtCgsWpb2x8HkeEkWkDIF8VslD8=;
	b=nxYLi2eGnvJQ4cVV7JEaSeucRx60yUbPXN4vBb+lVgg7rdmvWOnDXsV89P+hEhy+X+fN
	 XGxi9DBx53TPHPMICEupNHp1YZgxWNZ0T7reKAsLJ5I86MHVmCrpQyZJ4/6cqwbEK7mwS
	 1T5bWHUx2SlNRtEQR82Makpzdwsnrt2W+NfAoM1iJMkNmCvAQ8sFZyvcK+2xL9arCoGOl
	 qmAb2VKMrxACVvcCre4AeNYxHVKOQIyCou4iX7INROoNRs6zRtXVLf9TyGFxiRcV3+HIq
	 g/AcSavloCwzP0mkMgEnbBZC6bo+FHYlbnLjaHPqOuPXnHro8CFe2Ik3T/y+2PxzF+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYy4tOnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB85606A31F;
	Sun,  6 Dec 2026 01:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYy4tOnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65E2B1F0092B;
	Sun,  6 Dec 2026 01:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796520006;
	bh=rkiKskx7tI/poizGdtCgsWpb2x8HkeEkWkDIF8VslD8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oYy4tOnH1pjT3dMDPEHG94cdMkO/Hp2x72/Hky+/erHRAIObJiGnMOST6oYxoBNiQ
	 SyvOHCfIZkxmU3LHCMOfEnvNV2OUD/wSLZmLrPZGc3hT9bTnJOTr/ialf0pnYURcLl
	 fOU0/lOgQJgM6Ej0o4s42ZYcr8Uh6RwoDma6XGbIgxBNp7qQ6xRBTvT5GU9MDQ1LLV
	 jfStmRK9u6FNefOmD3eW/3ZopyDeZuccXfMgyVJB6A8SNF4QAAu5R7djAsjV2AWCaI
	 p225+gwy5iZE2e0dbVj3NKwq+hE2PG7hHZWwxnat+1zWtWEb2D25D/Gw5eNSTUYFc0
	 oMaNWJcDQ25xA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A9C3808236;
	Sun,  6 Dec 2026 01:20:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf 0/2] bpf: fix skb->transport_header after a decap
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179652000515.2425581.10650750224611390266.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 01:20:05 +0000
References: <20261205012513.15379-1-mason@kernel.org>
In-Reply-To: <20261205012513.15379-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, netdev@vger.kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, nhudson@akamai.com,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to bpf/bpf.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Sat, 05 Dec 2026 07:56:13 -0500 you wrote:
> Hi everyone,
> 
> These are AI generated fixes for two bugs in my commit 33be492c2e23 ("bpf: Use
> the inner transport header after a decap").  A decap with bpf_skb_adjust_room()
> can move skb->transport_header to the wrong place.
> 
> - Patch 1: nobody has set the inner transport header, and its offset has
>   wrapped.  The kernel drops valid GSO packets then.
> - Patch 2: ESP still has to encrypt the packet.  It gets corrupted or dropped,
>   and a very short one can hit a BUG().
> 
> [...]

Here is the summary with links:
  - [bpf,1/2] bpf: Don't use an unset inner transport header
    https://git.kernel.org/bpf/bpf/c/90224f13bdc7
  - [bpf,2/2] bpf: Keep skb->transport_header for ESP offload
    https://git.kernel.org/bpf/bpf/c/b9402346df88

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


