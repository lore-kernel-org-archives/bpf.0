Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109585;
	b=X5TtyrMtDWpG6cZn1pt4+Wl4fzNPqSCUYsbjJjMKx+Hdnr3THCn6gwsStjVLKbujb68a
	 nQS21zClbM/m6hQMk9/fgwctYceeHp1R90st4GzqtnfLRnakmq7KykYM0tZEpBbDXY+U9
	 qW1z5NHaaak5P8vxj9X9oF3YuD1+WTzWOtU9c42C4h3IyDDUQeotaSswY4tQMLvPU33l0
	 9sJfeA96HI4d/NOLiHDaSf+AW1A7ImsehcsV3nw6kfPQDEy/1+hkMiF7UaOu1N3fmQZKp
	 CIIKhPw+KZG0DpknpdXqXHD/KelA1kOaSfFtqxPt5yfAjRzad87goqCv1X42skZGcWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109585;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MWhQr1RwaFCJ3ZcGtlMtbAKIWjYI+8kZsocN9/6ypxA=;
	b=ZUjCVJg/P4HIPcUL4y2mrqAKqYmMI7imC7T1Em6goku2xoIifayJuJcvIjZniAEalw9I
	 KkRxWubIw64XS1IfKPTfmQaXM59eNqbshhgN/I6O3ebvoSF+O3zU4DGgx48G1Y1hxdHSC
	 glNU+Y+lgkVKIKrzvxEtV9/rFcY/NDAz+1ITC42kODgPCvkXqtPT76lQ4oBqLac4RERgQ
	 H4lKreIQ14trB6+e+nWLqDvZIufam7PFuwrUJ6O1uZAg0hbtObj/auMfgl8h0S/iBbtlm
	 G40xPeK3jR5XXo2xi2yfLMzzcr+5oNm0U9oAD5tR9nBRwaDhDgHfY0N3TZMNrjerVDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=e70GL47H;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F9A606A684;
	Tue,  1 Dec 2026 07:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F9A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=e70GL47H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1796109553;
	bh=MWhQr1RwaFCJ3ZcGtlMtbAKIWjYI+8kZsocN9/6ypxA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=e70GL47HMI71nEpcmRMVD6FvueC+zepwsnVNN3LCMP70/1R61ilTx+7iSx7pyWp1K
	 ai7+og1PidiToeVuJ5pLzZqTTruyXg8IUFnwFFtiWkyjuo8ht+iH+gv9H47GWDlZ9J
	 fslEB222D6wlzEYA4fSJs8H3MfmIJb6Y8PgCsa2M=
Received: from [129.217.186.54] ([129.217.186.54])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.2/8.19.0.2) with ESMTPSA id 6B17JBfQ022336
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 1 Dec 2026 08:19:11 +0100 (CET)
Message-ID: <b97689c0-d15d-4089-ba64-a7cb5ba3f9f0@tu-dortmund.de>
Date: Tue, 1 Dec 2026 08:19:11 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/3] veth: fix lost NAPI wakeup with threaded NAPI
To: hawk@kernel.org, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, mkroemeke@cloudflare.com, matt@readmodwrite.com,
        kernel-team@cloudflare.com, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Toshiaki Makita <toshiaki.makita1@gmail.com>
References: <20261130094000.2022376-1-hawk@kernel.org>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <20261130094000.2022376-1-hawk@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 10:39, hawk@kernel.org wrote:
> From: Jesper Dangaard Brouer <hawk@kernel.org>
> 
> On ARM64 servers (Ampere Altra Max) with threaded NAPI, veth TX queues
> can stall permanently. The peer rq has rx_notify_masked set while its
> NAPI is idle. Producers then skip scheduling NAPI, and nothing drains
> the ptr_ring. With a qdisc, the TXQ stays stopped, because of commit
> dc82a33297fc ("veth: apply qdisc backpressure on full ptr_ring to
> reduce TX drops"). Without a qdisc, veth silently drops all packets for
> that queue.
> 
> The cause is a missing write barrier. __veth_xdp_flush() stores
> rx_notify_masked = true, then __napi_schedule() sets
> NAPI_STATE_SCHED_THREADED with a relaxed set_bit(). On ARM64 the second
> store can become visible first. An awake NAPI kthread on another CPU
> then runs a full poll and stores rx_notify_masked = false, and the late
> true store lands after it. Commit 68468d8c4cd4 ("veth: fix races around
> rq->rx_notify_masked") opened this window, when it moved
> napi_schedule_prep() before the store.
> 

Nit: Please state in the comments what exactly the smp_wmb() pairs with
in napi_complete_done().

FYI: netdev/contest couldn't apply the series, see patchwork.

For the series:

Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>
