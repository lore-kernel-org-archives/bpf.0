Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441606;
	b=sBAqQvXX/BtEPCgxJ6Ef+lNLM4oTbrfZMwismSauf1G+UqoYGRCsAQ+Wbvn6D5yicfto
	 v6xHf1/RmQ5CPCg4K16aR15kDs4QytaopDmmVYBs0sk85IF5uVt+mXVPHYMm6wvK2fyqP
	 OCfvLy6TjIQGnALDKRaVZnMZzTryJMtMgs1r58oDqScKm5yoTSRqSc8raD4R1/5+GvoOX
	 jb6BoNuMEAHe1JDouPidxmMby+dMOriJfrJwaNJM9FY2lu5Pa+U2IE6iwXjnKcj4NmP1K
	 U61u1kWUwrf/jEHbcke9IzpE+au/L5Kn4l4iebMQduNSs10pBhLa5+cDG40togirGcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=t6spNVcH7iy55EaYR7WHjCrSUCrnwRD003XDXTUfM0M=;
	b=sY09LXF/OsRB40We3pT5ck4rWLO7YIkXVUomNUSow9+M4qHTYkQYyk8Q3mpZVlas1waa
	 5KIKt9xKsitxY/cjtghwBRaEy1PNRQhCGzbSZAi0Zfk5GV7oww9K0ssjg4tSYH4zGTaC0
	 6VEP8kN5aogZ5iC0M2lDaEP5WIfDbZ4WdHo21bYrjT4LrDlYuBstCxNfLgm4FlEPM6LXW
	 DK6VG7W1Y2hxAACRKCdG/Zw6D8u9L1UhCFE3W9b9uYbQyoAaye31j/bw5gwb14o7vpRw7
	 9JZ9XNVe7BaGy3kFl2YhD6lSHI/EwbVrU2UwjvUFieamO7KgYuwgLH2T2W/XxNACwuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WERhzSIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8AE606A31D;
	Wed, 16 Dec 2026 17:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WERhzSIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631911F01562;
	Wed, 16 Dec 2026 17:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441606;
	bh=t6spNVcH7iy55EaYR7WHjCrSUCrnwRD003XDXTUfM0M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WERhzSIwzbh8q4itXB0A36OdwySoYZs4ItwX/s8Mn/5j8SZfuaHTXQ9q5orz0kN7F
	 +AWg/AyExpv5Wkr2VXrNODbsFrl3+XloPj5NMMC+JLMCl2e+d+4psGB4V4rs4+Xg2F
	 CabwEqjajvvsmtDP/V570atejsAH3pB433MbqTkZIARcL/aMMJqxgmulNRc5tMD9sQ
	 Sq6co7iSHm0maZgZJcYKIa2yENDEX7weOHa5w0hwZ7s40+4nQCGW04GUV6QIg4lFK9
	 aYd2Il095J0bzz46d+9eGilAdvT4GYFS8OUPxHx7VI3rc/6wMz3nDVFTqj0D2ASKww
	 0h7Ds4DUt+fvg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B2D3808236;
	Wed, 16 Dec 2026 17:20:06 +0000 (UTC)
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
Subject: Re: [PATCH v1 bpf 0/3] bpf: tcp: Don't skip parsing 3WHS ACK of
 Passive
 TFO.
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179744160515.1804848.10437203141033723252.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 17:20:05 +0000
References: <20261216054342.1697307-1-kuniyu@google.com>
In-Reply-To: <20261216054342.1697307-1-kuniyu@google.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, edumazet@kernel.org,
 ncardwell@google.com, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, martin.lau@linux.dev,
 ameryhung@gmail.com, horms@kernel.org, kuni1840@gmail.com,
 bpf@vger.kernel.org, netdev@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed, 16 Dec 2026 14:43:26 +0900 you wrote:
> Both bpf_tcp_ops and SOCK_OPS skip parsing skb to TCP_SYN_RECV.
> 
> However, this misses 3WHS ACK for Passive TFO sk.
> 
> We hit this issue as missing data, which should have been parsed
> in ACK.
> 
> [...]

Here is the summary with links:
  - [v1,bpf,1/3] bpf: tcp: Don't skip bpf_skops_parse_hdr() for 3WHS ACK of Passive TFO.
    https://git.kernel.org/bpf/bpf-next/c/d02ba0825761
  - [v1,bpf,2/3] bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr() for 3WHS ACK of Passive TFO.
    https://git.kernel.org/bpf/bpf-next/c/1563a1e86127
  - [v1,bpf,3/3] selftest: bpf: Parse 3WHS ACK for Passive TFO.
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


