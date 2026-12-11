Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977453;
	b=DFvNeQxG1QYKCj04mhuvE8h9c2jeKhKJX4KfOy9oulyT5XS8JxOVb+Te4cm2GuEZJN10
	 jq4jfaVDS6HXRnZs3f0FkkerPnWnhpi3nXqsb7UoZSD3X6YMG8s7Zg423Bk1XSH3IrCLc
	 XyBAQgKnjmXEXq6KCxlyyVGg8Lm0ZdYy7Ygb1vEYyfuVaCkGYo/i1q3dcDlUFU2aOfBIz
	 /pWMPsED4pp9EvIVAPxn5Ro6PTfHy/+lrsFFj2gDgt8BnFVOPjFHpEelY4LURq4Zp6yFR
	 aYDS4f9u8WFosV4pac2ReQLMS1P3p+sBL4Z2XNDTRax4RnVmYtoivZcTi2OaOIjMXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977453;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yGHfnbd3hSs3TdzgaSUKFfSHPtwxZRRxitNDQvDg0ts=;
	b=EV9WE48dS56xeQm+WerFcd4qSEeHaRPz8hm7RMrBI0moIXZDl1T50+6lJlJTF/Wsxc3S
	 mBys8ETaTItI4EByPGQI03rfBmN1fCGmx8EpAvfpyI5D3Ii7jrAqBPiTZ8yCs5Y96xS9F
	 DqktopfQzsvPPd2iFM2uEWQnET7lA+aosM0r7vfIKLEfBsvu59M5Z6LJYtjQlzBYaHZVs
	 887jz4sTlSnE9ZXwbYlnwEi2pSyUOKsbrZJqFrpwlpRxS6bxXEzx1+WqqppKmc/nVjhUh
	 KQ1dO25EB3E5+BRtGAinIam3W1XYOnEECkT1g7yC7du6ZepP7h7YNXKr8qHSkmWWKrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CDVkb+ZF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DGRJF3Qx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3073D606A31A;
	Fri, 11 Dec 2026 08:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3073D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CDVkb+ZF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DGRJF3Qx
Date: Fri, 11 Dec 2026 09:24:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796977451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yGHfnbd3hSs3TdzgaSUKFfSHPtwxZRRxitNDQvDg0ts=;
	b=CDVkb+ZFLvnS4sMFBlN/Iw0E81vJRNIqKve6YhSunM+LojLDrx4bopOYAHax/GGg1mcoIR
	CeaxRH9stSK7gut1YVYM5MibmOEJC9+Wji7BVgqfZL4QIUBojxxwge4JRY9AiCVm8FuxGP
	ofZcyJSxg8JZ5smQn8oXNSYI0TyNlPn5XiLFIBX/wOYImlnhgHZW90LCQd+pemq7nxVJc8
	gb+NYISBoivQNi7lcD969EoTqUHeySfh7TjRfykrsF+yPx7uiMWa8Y45Uf/xNV6k4ZZD/i
	VkUX/oXHmEQ9BrlT50cbgmaGhAe0uxVSQljPbWexqiucu2xWzcXn68AfmiJqtQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796977451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yGHfnbd3hSs3TdzgaSUKFfSHPtwxZRRxitNDQvDg0ts=;
	b=DGRJF3QxQn5ixb2hhovmkEGgZNvNhiJ1EuYcn+behvM62DnM1LGOeMov+D0AbLakdfv6i5
	yoCynzEDgchYWBCw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: fcarli@gmail.com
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
Subject: Re: [PATCH net v2] veth: disable preemption between the NAPI mark
 and its wake-up
Message-ID: <20261211082409.6xSGvS9N@linutronix.de>
References: <20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com>

On 2026-12-07 15:12:39 [+0100], Florent Carli via B4 Relay wrote:
> From: Florent Carli <fcarli@gmail.com>
>=20
> On PREEMPT_RT the callers of __veth_xdp_flush() are preemptible: the
> BH-disabled sections of the transmit path leave preemption enabled
> there. A producer can be preempted after napi_schedule_prep() has
> marked the peer's NAPI as scheduled, before __napi_schedule() wakes it
> up. Every later producer then sees rx_notify_masked or
=E2=80=A6
> Fixes: 948d4f214fde ("veth: Add driver XDP")
> Cc: stable@vger.kernel.org # 6.12.x
> Signed-off-by: Florent Carli <fcarli@gmail.com>

Starting with "Reproducer,=E2=80=A6" it gets to the reproducing part and the
latency delays which with plenty of busy RT tasks can exceed it.  The
key part is that you have SCHED_OTHER task and mix it with real-time
tasks on the same "device". With real hardware you have threaded
interrupt doing the wake up.

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
