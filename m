Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658505;
	b=jMlDKfpsQ9eF6fMOrzaAHvvFa4OQL0fENB9cNqZT6DbUSnfbFfmTO8N4uyGVfRv0UTzB
	 4PSm5xrY9i96Mwu+CcstgMfoUfmpyBKI30pQecFqYbc16c0D8tz9ZQt3lgDEZBiFoNwxT
	 rAEX03BZRXqmVfAyVqukQsrp6twaH6Eot5ofvjfWqPXmcUyMRE4jyuTsaxOBflqZqqdjp
	 ofp2Pg9lH/r9s//fb7aSa+NfKLtKMQq4UzBNl6bdi3HBv05UA/nSdVwIuEcVaz6zJ9ffT
	 U6psNLAyXC2UWPKbqdeO1dWEA6xthvX6SSnUPDDeCcGbUb1IYFcMmEK9RZ4WscLokSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658505;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=o1JfKZP+vkYD2mDM689auNU4X73duKGeQI1I0iq2bCQ=;
	b=cYTCoZ1mnlcuSpN6hcODZL0tnAY0uedBEGWc4tFObHzbxjLOZpAGZe7tPzxdK8Ox6EWF
	 8XWjh6bVbU8bpQ9bpnQQZfUZOsxnh0yYql6Y3sASuO5uxqvCMn0lgvjY7KEBsjo/lSdN4
	 eL1iG4RSR1qxfd2wLPS0HP3/nbk6OV02WJK+tw099shTnjZyzV8kK3POMa0CdlkIY1duJ
	 lkySJCvMtl7pZCKWl1cq2A79rrij9MhT+wtC6d3ZuzV2rlOwoWTtemx3TJXTWg3MsSq8c
	 1w+ofKw6opg6G/B1u38v6clpUx/6OHsdgN+2XztlrUiCXYlb4c9El+C/hpFDSTDKBSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="qslo7+u/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=53+TBvp9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4D9606A31D;
	Mon,  7 Dec 2026 15:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qslo7+u/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=53+TBvp9
Date: Mon, 7 Dec 2026 16:48:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796658502;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o1JfKZP+vkYD2mDM689auNU4X73duKGeQI1I0iq2bCQ=;
	b=qslo7+u/MOLNmZGlV0Ur8AZA16LcAxrXBGQVny7LkhwioBZvU85P6oHH+hro9FyGhURBdB
	4XniW38k1/OMTe0m+J1FZW18x0QuZ9I0IbHfNzucYNx0PEsUw+orSvy3j6ykRl8Qyskjhp
	sUV3pnEvC2RLyC7r9k2P5xBJ/Ph8g+BxUWlo/P24ERJOL6/3MoJIFkashpBUEYYLH/SKiB
	BC1xjeqr8vueJLDMdzHCJ75zrdaN1MlGtbNbGo8RkkCOabm4pX0W4m5i9Ad77hEjdFMoNR
	3FPISb5pNVvkGbHXL7Ole2L0b8rVoDFD7QkfdLbLBVw2daVNLbo9eD9UqEhSxQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796658502;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o1JfKZP+vkYD2mDM689auNU4X73duKGeQI1I0iq2bCQ=;
	b=53+TBvp91dsbVUe9PtfYAULjJP10/to1Im1l9nBCNo1hc4EQSBhSaCJ/ozfhxrWMYHW9BT
	+iN9x06A1TtubfCA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Florent Carli <fcarli@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
Message-ID: <20261207154820.nKzjBDHm@linutronix.de>
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com>
 <20261204092007.CKM9zFQP@linutronix.de>
 <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
 <20261207093623.1JEfL_Wn@linutronix.de>
 <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>

On 2026-12-07 11:31:15 [+0100], Florent Carli wrote:
> > veth is not real hardware. Why not have two interfaces, one for low and
> > one for high priority.
> [...]
> > This part I don't follow.
> 
> I agree that the two should be separated, and two interfaces help. They
> leave a case open, which I explained badly. I also got one thing wrong
> in my previous mail: on PREEMPT_RT, the backlog runs in the
> backlog_napi threads only for packets queued from another CPU. For a
> packet queued locally, ____napi_schedule() goes to use_local_napi, and
> the task that runs NET_RX on that CPU handles it.

This is enqueued on a remote CPU due to RPS?

> With two interfaces, one of them for RT traffic only:
> 
> 1. An ordinary task B, which only sends on the other interface, is in
>    process_backlog(). The RT sender A preempts it, on the same CPU.
> 2. A sends. Its packet first crosses a veth without NAPI, so it goes
>    to the backlog of this CPU. B already owns that backlog
>    (NAPI_STATE_SCHED), so A only queues the packet.
> 3. A sleeps. B continues, finds A's packet in the backlog, forwards it
>    and calls veth_xmit() on the RT interface.
> 4. B is preempted again, between napi_schedule_prep() and
>    __napi_schedule(). The RT packets that other CPUs send to the RT
>    interface now wait for B.

The part that both use the same backlog device is probably subject to
delays.

> > If it is contained with the nested version then it wouldn't even affect
> > !RT traffic. It might yell if there is a preemptible path, I think
> > ndo_start_xmit could be preeptible. I'm not entirely sure.
> 
> I went through the callers and found no preemptible path. netdevices.rst
> documents ndo_start_xmit as called with BH disabled (interrupts
> disabled for netconsole), and veth already relies on it: without NAPI,
> veth_xmit() calls __netif_rx(), which has a lockdep assert for it.

Correct. I probably mixed it up with something else.

> Florent

Sebastian
