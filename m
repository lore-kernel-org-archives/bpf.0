Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314612;
	b=u7X14ipL6+7e2YTsCpRIW0L5tPuRg83pDKMMNsxm76zsNB1CQGY2FWRXQdXipii6FH+1
	 00RaZbwgbtNRzoPrTxRdyldPjHsOoY1gInZeA7ZP+N3WHONLXW7nVFOeUc8IwZ18aQaWd
	 CTxgzlLouBAV2rylkgOEoJlj7ReadbswXJYR07/q04sY9IxnScyE7RwCvvJxMRUYr1/SQ
	 NxtUHlyi58AecGq/Lyz0cfS9B9KK6cJ6cd7AzEC9hdrzkIvYkh6KLfzOSkMa4pQM+Y8Ju
	 9UlMBhKmguLsPnkacX4CjA0uVRsac+jF6wewN9OTv1U/lj1/31hMmOOXZyLbMJlTNKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314612;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0VmsexrQxS0/7MiWQmJ6PyyPKuYmRJO7AZv7du08SZY=;
	b=TwF3n95vyuMkjiBZNlvdf7+Aj7buZmmNvQJq0E0dqy4vvBxkrGG3pgLgtkIY8nOMMF0o
	 vsqEMIka+adluw7MgGecd/AKs120lun+lOjUaD04cEk38YIhZL9TludfPzqS8HKZSA0Kh
	 EgDdlxihKYVbCRsKgYj1bh0lyayF9QJzZoxEbb/QbMQgRS3Gp9N/zmLyod2cMD7fDMnyg
	 gicPYSMlo5VU7L/C0W9ZUayk2Xy9zD3qrh81cr6oZMUGVUMXDqAwc8QnHjeT7mBB1QPmL
	 9MhUctsia6in9UhNQVky/NpapwlrIvxx7w+FNSxIU4NW3fsGndk/wVFJIQVzt08WUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QmlgcMN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD98606A687;
	Sat, 26 Dec 2026 19:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QmlgcMN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C285F1F000D9;
	Sat, 26 Dec 2026 19:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314611;
	bh=0VmsexrQxS0/7MiWQmJ6PyyPKuYmRJO7AZv7du08SZY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QmlgcMN89cup09lLXRTKiTwN3vpGB1zDnfZU0KOhgfnoJBR1AlQnw/J4HYE27/ptU
	 xAdwHDWdBdPQ9gJQHFm3I+LgMmRTLyqGJZKRelEXOGy0Gn2/fHbsMJlHs6URz8hpdU
	 rIEbZeb8huFSMujTfY8huQ+rl8AMe9szsxgyHOw10Tq+zqA0vUX3UH3rx1TsBeBC0W
	 qsC9m2R3skGUFnssJpTaiog4Qcyb8fnWjiMZghnQ83Xr0/NCREI9N1mzJQmsV8TWRF
	 HoblS6ZlmBQB8Ai4zP2rU2+j6lYNHdb5Hnrqa+wNUqhLgiRP6aPepoUYCuvVtKjhdr
	 zOr/MB12Lr9pg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C4C39253DF;
	Sat, 26 Dec 2026 19:50:11 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: initialize ICMP error queue opt_stats
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831461030.1012555.4363561311375579794.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:50:10 +0000
References: <20261222190014.1231546-2-bestswngs@gmail.com>
In-Reply-To: <20261222190014.1231546-2-bestswngs@gmail.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, kees@kernel.org, gustavoars@kernel.org,
 netdev@vger.kernel.org, linux-hardening@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, co+beaa1ed2d7aaec16@bugs.sh, idosch@idosch.org,
 hangbin.liu@linux.dev, xmei5@asu.edu, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 11:00:15 -0800 you wrote:
> ip_icmp_error() and ipv6_icmp_error() clone a received ICMP skb before
> building its error queue entry.  skb_clone() preserves the complete control
> buffer, while the IP receive paths initialize only the portion aliased by
> sock_exterr_skb::header.  The two functions initialize ee, addr_offset, and
> port, but leave the final byte containing opt_stats and unused untouched.
> A TCX classifier can leave bpf_skb_data_end::data_end across that byte,
> forging opt_stats and making __sock_recv_timestamp() pass skb->len bytes
> from skb->data to put_cmsg().  For a non-linear ICMP skb, this reads beyond
> its linear head.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: initialize ICMP error queue opt_stats
    https://git.kernel.org/netdev/net/c/6f8ce88e8de8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


