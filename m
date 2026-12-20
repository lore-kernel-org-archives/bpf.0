Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733833;
	b=EUSlriwG94ff0r0BdoNiU/CTF1rJApD2jYtMAwkTwyR5YssWZhBzLehP1MLnI+2zLGeO
	 kZ/kcliMf0GLudaM1ZzazskqtK3Frf0Dz+K52DDFlqZWkEH1ZeeHJlNcQnngjxBfn6ZTr
	 0dRrXAzOtlSiQZZ7XTevC/oPQgVSiuhplZBfu+dB1C08ot1rgMQ3BJqIg6ILh8hgrvqup
	 1DkU4y3FaxjhQIi2ktj/cxRuqHMNpdcTsymhdk+OsuXWHUcT8cv/hHDhPZj4r2Pdvacja
	 ElLiaw58FhP2FjKh2VuTybxZ8jHAJzsMCYVWYyrc2DEXaNwDJ6JjBgLzk4/yuc3PBNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733833;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wbe3s59c06M0njmtwg29of2xA64NGfwl6q3IIuI5WTc=;
	b=t+0aOk6nUPfDy4kSehqYMunWkrZRv3yKIMwW8mBKapWiKw/EawG2/ysEGPQdvhOyMnbN
	 Pw6ShCsxIV4kgbvEt9IjXqZz9lJX+lIitBNum8Ko0xO5EEqRhAMnjiuvLCRuzkEKR7oPt
	 63ScINFa0WBnEDYl+3jOSa5mCyMh0P7nKGah9oS9MmPD1AvBZ9W71gULgzTuPjQeBUHLH
	 wkCVrBk0YBC0WsA4/gUmupU7Z3luQ0legcY1XSXk5wHUNZoyTvwk9tcWEOxSSEnj/lQVN
	 Dnw6O1qlHERD4ucAEpEsaYvYNXN5IIg9ijDFgFoBd95wer3sKCWFOYcQWWcQY9kiR0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFPsP2Di;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D95A606A31A;
	Sun, 20 Dec 2026 02:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFPsP2Di
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F34E61F000D9;
	Sun, 20 Dec 2026 02:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733833;
	bh=wbe3s59c06M0njmtwg29of2xA64NGfwl6q3IIuI5WTc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YFPsP2DigIiNAHBuWqvu2Nf9Ll0oDt8MCX6oenPIoXEaSoYFT32kPfk69Y2GYi+/N
	 +AMH73fHalTfAPAm/usHvpUodSjGAubJCCvuYdwA/GMRlmRQ2NYKhYkliC/hgK5rhi
	 zfqCTvyQZp3716vOKmxwU5IKZ1Ce8rab4L2KZuX2TQRaWIGffetUBzRyn5L97yJ7sQ
	 T9JkS/cyCOzzKQy8KlGgHXXQh3MVUq1nCliMqNOT8W9amn24FJguNG+3RmUNaXOD+F
	 kscPCsFZT9SkbmOPmQgjtD+pVA6eYSXml29KuG5dpKViGoqh23xFV+9GVrIAMo5YJA
	 Tvf8K6i5m0xyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CB539D5FDB;
	Sun, 20 Dec 2026 02:30:32 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/5] veth: recover a stalled TXQ with
 dev_watchdog
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773383140.2581083.5213889432325671056.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 02:30:31 +0000
References: <20261218131918.595978-1-hawk@kernel.org>
In-Reply-To: <20261218131918.595978-1-hawk@kernel.org>
To: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 tianyi.gao@linux.dev, jhs@mojatatu.com, jiri@resnulli.us, willemb@google.com,
 ast@kernel.org, daniel@iogearbox.net, john.fastabend@gmail.com,
 sdf@fomichev.me, bpf@vger.kernel.org, kernel-team@cloudflare.com,
 simon.schippers@tu-dortmund.de, j.koeppeler@tu-berlin.de,
 toshiaki.makita1@gmail.com, mkroemeke@cloudflare.com, matt@readmodwrite.com,
 alex.austin@amd.com, andy.moreton@amd.com, linux-net-drivers@amd.com,
 ecree.xilinx@gmail.com, habetsm.xilinx@gmail.com, ihuguet@redhat.com

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 14:19:13 +0100 you wrote:
> Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
> ptr_ring to reduce TX drops"), veth stops the TXQ when the peer
> ptr_ring is full, and only the peer NAPI wakes it again. If a race
> loses the NAPI wakeup, the TXQ stays stopped for good. veth has no
> ndo_tx_timeout, so nothing recovers the queue, and nothing is logged.
> 
> Patch 5 lists four earlier fixes for lost wakeups in this path. The
> latest are the ARM64 barrier fixes, commit 3eebbf8fa996 ("veth: order
> rx_notify_masked store before __napi_schedule()") and commit
> d8dc2869c0cb ("veth: order rx_notify_masked store in the veth_poll()
> re-arm path"). This series adds a safety net for the whole class.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/5] sfc: fix core_txq mapping with efx_separate_tx_channels
    https://git.kernel.org/netdev/net-next/c/b2c8b2e91363
  - [net-next,v2,2/5] sfc/siena: fix core_txq mapping with efx_separate_tx_channels
    https://git.kernel.org/netdev/net-next/c/effe2fe9e202
  - [net-next,v2,3/5] net: sched: limit dev_watchdog() scan to real_num_tx_queues
    https://git.kernel.org/netdev/net-next/c/52fef62dbfa1
  - [net-next,v2,4/5] net: sched: add timeout count to NETDEV WATCHDOG message
    https://git.kernel.org/netdev/net-next/c/7f8ba08a6a30
  - [net-next,v2,5/5] veth: enable dev_watchdog and recover stalled peer NAPI
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


