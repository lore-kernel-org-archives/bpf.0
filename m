Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557536;
	b=DNuAf6x0Vdd3kU1pgALiNPF3LG27lJPU3KrUxdu+4c86ylGYDQ0gV478JwAhLZwI7GfP
	 XbJVlBnkJ2YjqZ8GjYoYZm4MPXIXLesLfBkiGt78Z4iUVc1N4vPgd1A2XX5ObsP9JyEDa
	 5Pv2W4t1Wpf45ZyOa0lOfdCS9vK9XRsXs6E6hVhVpdea3+YnJpWvWXwzuAYnkTRw+TwT1
	 yGuA8WSjIYNvQ+Fu59JqwHQm3XFEq4jJnxazuf5znCX0WbzyiG5UyhXQJKoj/5UP8XTTf
	 1FJuusKpunaZjqOgzXJ9GWyEhgyE37fYE9qdv81S4LgYKn0b8VgQSD44VGoUu7W3lKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PK/c0vVRzWxn+OSheDMDrMrLpXTukDgcQ7KEeq1VDGY=;
	b=jOCg/PvDPmhU1qs19EUE0wX1Bo7fpwvvYrG0acyEdWetnrMGOXdcj5r0YwdwJm5m0QRW
	 faTsncI/Z5w8nYCSlYXcP0NAkuUSEkhhvifv2uVv67WgwNfVqg4rNUpTchhfVZPd9MXQT
	 dqXIaiAjCmcKzhmzj7oanSwGLHiV7D6Ljf5OMRtqCaZDHS8UDieReLVDiN/SRH02NnWsS
	 I2lSkVwOWSleq/94Vz82iCuRZths+BhvmLvxWonocXU1PjFsmXZv532G04v4R6l2C23WV
	 iZ+FWfSRxtdrqzy7FcyA5TzqvxquWN1YcQj8B9IGiY6caue0EQ04P5IuQn/Z27oOGrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=NSsbIYrc;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED16606A683
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 15:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED16606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=NSsbIYrc
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f154008758so2938460f8f.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 07:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798557534; x=1799162334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PK/c0vVRzWxn+OSheDMDrMrLpXTukDgcQ7KEeq1VDGY=;
        b=NSsbIYrcJUgFAyPddba0Vn6xJaghRtRPbcXePoypN5uaEFrJ0+Pm3wjkuqqpNbVocq
         0lpE8TnprpnxcrixCxg701t5cSWZv+0mST6KwjX0GTowUK9/nFmEbnO55/xRRRUj4FCG
         Fqsu7fOmyVFd+qHvcbAX3Iz/TCfLDJoGdZaFeGP66WCjnz2oBQi8mFvULp/7/nGNOQWs
         rBbQcNJRq3IL/oEm4XU8KMDo8BJMNb+bgzcu5ilnSzkbdPnwbj4YhZQB9/AMoJke+lhS
         cZrNMqj6PfpJ3zOW81/HMjCa/SRaA6txNoV5I1+UD5kbO9tVrMJ1Kj4Nfqf1Hbj/2ijW
         RnlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557534; x=1799162334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PK/c0vVRzWxn+OSheDMDrMrLpXTukDgcQ7KEeq1VDGY=;
        b=yk5RV93xogLbsUX3M6itGZFRx5oGWwJJ6e4BAenhU98Ge9LCj/y7o0QudUZLU7G0QO
         Ir3FEBxcoQ3yxS5K6Gh+iRt8abfPtg66h26yHKvgYTKXbOchuUyavqF2JP8CnjuatVbu
         UHlTwZ8iPPxa8w+nszXOeIE/FZboJsWh4EteevZ34v6I0lHzx05uNvTRGB/MOS7fnqy2
         dl6UE+wK1eV9McdlC37hK+duXf0SVtLlpG4S8tJjV28W7L4gsmfLTSO/WqJlHAEMFRoj
         moFD1bFDErGYmwRor7izRVr6DZtPBjHwKeZOGtN2Gu8CMpEPenz9fPWl37d1q/H4lExA
         YHlQ==
X-Forwarded-Encrypted: i=1; AL+hErHTem/QuyAtMxjqyMuqOCjpJCMR4gd8/EBYz6/fFhZQmMk/jwKubiOz5ePxl7s7t6QqfbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLYhaUVGb/iT+0I1FQmAHOS0zhDG3fdI2pjiTAIvM/Jx7ksvI3
	cwyPVxfcZTwE/x79mrTwalTd/5sT+QwOoggFqatjQzL1k0qSKx50CzJ/Ict8H5IHM6g=
X-Gm-Gg: AZFdTZcwh9Pfmub07Fq0f9lM69laQIetJ50oCnbEIKdwGiZdcsCm66vUeLVMjjL00gs
	D+BEhVE+TAgcHF6oZ+UqUgr5bCjh+GN3PBvGL1XvIQmL4XEw26Bta36qgf2g7n5FUriVonTHSdP
	w++Fcz7/8uJ++fvnWFLAiTEe8xdDUyJk1Ysdnvm1iss0eoSf7YjIYcjp78nZPcuE7dSKnVQewFb
	GXIboWHZBAVffBiAB6dGfvIZDCB5W120uhYdu3IWuh6GJ0YE+bC5SkUMfuvonJ8PRFxklFmamkv
	QkZfvErHIJnPpJIH2cFmDj7smHkWexqvCEXQQjeYLzHNI8KVlVyjXgAuHvUsmRk5q81renmJT4Q
	o+b+DDQ7DE3CWu9DL90PplF/bjxnFo3AH+8x7nJTibZfAT60PbS0SYfoobfcIjUiAokosBHb4tU
	8gWVjUd50CvPwoMT5fNLE26yex7G3i5NYxmoUYmYYPwFleXgxmnsrU0kDcbkDPIaegCcQ65GnKi
	G6ncWD9OT6ehjsZSOGJIUBhFNEPbbuKb/QvILEpdZjh9uhlUeUx1qmMqLJaZwc2fCJyKcvW6r4a
	bp8LzyPa8vl1txXbRoTeKAVP0pLNPPbB8PVC/CtuC2yZFG+b9YFXnF8=
X-Received: by 2002:a05:6000:1862:b0:4f1:53ab:1c66 with SMTP id ffacd0b85a97d-4f1670aeed5mr14139075f8f.1.1798557533822;
        Tue, 29 Dec 2026 07:18:53 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm43286946f8f.52.2026.12.29.07.18.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:18:53 -0800 (PST)
Message-ID: <36ff76fb-69af-436c-b0a8-40ef190c60f5@blackwall.org>
Date: Tue, 29 Dec 2026 17:18:51 +0200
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
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for
 Ethernet devices
To: Minjun Choi <sbfmt06@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>, Jay Vosburgh <jv@jvosburgh.net>,
 Hangbin Liu <hangbin.liu@linux.dev>,
 Shmulik Ladkani <shmulik.ladkani@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 bridge@lists.linux.dev, bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261229140106.657-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261229140106.657-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 16:01, Minjun Choi wrote:
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
> MAC header offset is then the start of the payload. The receive handlers
> of the Ethernet device take the payload for the Ethernet header, and don't
> check that it is long enough. Two of them write to it:
> 
>  - The ebtables targets snat, dnat and redirect, if the device is a bridge
>    port.
>  - bond_handle_frame(), if the device belongs to a balance-alb bond that is
>    a bridge port.
> 
> With a payload of a few bytes that ends at skb->end, a part of the MAC
> address is written to struct skb_shared_info. It can overwrite nr_frags,
> and skb_release_data() then releases whatever is in frags[], which is not
> initialized:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   RIP: 0010:skb_release_data+0xc8/0x200
>    consume_skb
>    dummy_xmit
>    dev_hard_start_xmit
>    __dev_queue_xmit
>    br_dev_queue_push_xmit
>    br_forward_finish
>    __br_forward
>    br_flood
>    br_handle_frame_finish
>    br_handle_frame
>    __netif_receive_skb_core
>    netif_receive_skb
>    tcf_mirred_to_dev
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> An unprivileged user can do this in a user and network namespace.
> 
> Add an Ethernet header with zero addresses and the protocol of the packet
> in this case. The bridge then drops the packet, because zero is not a valid
> source address.
> 
> Dropping these packets in act_mirred would break setups that work today:
> if an L3 tunnel is redirected to the ingress of a dummy device, the packets
> reach the IP stack.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
> and with PREEMPT_RT: the reproducers for the bridge and for bonding do not
> crash the kernel anymore. Ping still works between bridge ports with a
> redirect to one of them, and from an L3 tunnel that is redirected to a
> dummy device, with and without a macvlan on it.
> 
> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> v2:
>  - Fix this in act_mirred instead of the bridge, so that all receive handlers
>    are covered (Nikolay Aleksandrov)

I did NOT propose this! Stop trying to fix something you and your bot clearly don't understand.
Also this only papers over an instance of the real problem, it can still be triggered.
Perhaps one way is through rx handler registration and the registrar can request packets
to always have ethernet header before the handler is called, but that adds a check in the fast-path
and deals only with rx_handler users, there surely are others.
Also mirred has egress which needs to be audited, I'm pretty sure the same problems will exist there.



