Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129015;
	b=MF/hl4wkZg+AR5kM5P3J+JzNORaouFJomgdiKGwe8gWVvon9HWk2oz5Hcr2qcx/atKnJ
	 2RHd0+SHzNwFVXvOnnGe+ThNo7Qt0DZVAyA8bIxevVASD5OS4NviZpqf48v0CJZag1gud
	 B2l81M4q/QtNVHq0jrUod0qRcvISaaD2dabPCm92txXqQgaH2M/Rb9W+WcoCcIwbUGfn7
	 WfsHHzXPvxZ1YPmFKS8GUeSEXYevqcE55uoOZ9MWl0ygy9jsZG2LkStAnCtHdzFkGV6NF
	 LN0pPBgRfWgc88jB+zTvL/znly+RqG/9sE6UA7y5D+AcAc+khQyX3aPWUsNz2HrHqog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129015;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=16R8/W5ZsdEHmwrFyPhoFFB7+lpsWaruOqyrpshHQ7A=;
	b=HDrWPFCf1OVI/g2cdUVCQBvwNxHQEePX8VBaEqUTJzkOVgDh7hRTum+IzJOxiEIz0XyK
	 5gcYoGaullPfk6gRjUzjEHTCWhqsZ0T0dI4EXU/uu31MuPL/8nyO+eqG3CXaUl3oTK3hI
	 AKoSpHv4mFNKE1hnv5h9I0aHpBjoOrFeg9vR+K/7cU9zatrEk1LcsQHRUAt/wuf5205+f
	 0+I6QfLHmMz4uETvI5xT8xg778uRWKs9DjohySAmbSJYHa7NYhxCS4EqTSIZU+q6oJ3Qp
	 u43Ul6c10EpIYXC3TVb8FSBZnubqfGsF1qJmA17SzYSMetqr5wjn3oSrGdgSTvEs2DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPyF7au0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2506B606A681;
	Sun, 13 Dec 2026 02:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPyF7au0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4E8F1F01565;
	Sun, 13 Dec 2026 02:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129015;
	bh=16R8/W5ZsdEHmwrFyPhoFFB7+lpsWaruOqyrpshHQ7A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MPyF7au0ZT5nORPtAXd5VAP3SNNpa+3Feg4Fe9aZzBt1jDn9xY0ow1/wYkYe9OgHk
	 +5IvW+SIaDAec0lGtmLb0R3CRxaj18oWbz4VE4T3VIk4h3KHBvImCt+SUuZS/0AbJB
	 AaQZiDxL/ilMhNg9a3MMlOv8VpKiczUPN7ezZg6sUz8ixjpXwpTvSK2NxyhrN2kcv5
	 ixhAIUU7xGRnH0oSe1HSnQtEdfd5kqHcDSnWq/eixTqu+qweuPHz0oha24jKOw002D
	 SpTp9cf5qQzRQsm2nk3r09WCsl+QJvQfPJUKVT9ty3JvJM1VQwp9Q8MqMIWgq1xeVe
	 h+2MqgsBKtl7g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CE43808236;
	Sun, 13 Dec 2026 02:30:14 +0000 (UTC)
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
Subject: Re: [PATCH net v2] veth: disable preemption between the NAPI mark and
 its wake-up
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179712901340.1592911.647156567237942054.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 02:30:13 +0000
References: <20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com>
In-Reply-To: <20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com>
To: Florent Carli <fcarli@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, bigeasy@linutronix.de,
 clrkwllms@kernel.org, rostedt@goodmis.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org, toshiaki.makita1@gmail.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 07 Dec 2026 15:12:39 +0100 you wrote:
> From: Florent Carli <fcarli@gmail.com>
> 
> On PREEMPT_RT the callers of __veth_xdp_flush() are preemptible: the
> BH-disabled sections of the transmit path leave preemption enabled
> there. A producer can be preempted after napi_schedule_prep() has
> marked the peer's NAPI as scheduled, before __napi_schedule() wakes it
> up. Every later producer then sees rx_notify_masked or
> NAPI_STATE_SCHED set, queues its packet in the ptr_ring and returns.
> When the peer runs threaded NAPI, its thread then sleeps until the
> preempted producer runs again. The other producers do not block on a
> lock, so priority inheritance cannot shorten the wait.
> 
> [...]

Here is the summary with links:
  - [net,v2] veth: disable preemption between the NAPI mark and its wake-up
    https://git.kernel.org/netdev/net-next/c/ff60ff141a3c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


