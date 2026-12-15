Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378706;
	b=n9urog+ahz9qTuYC03zbY0QNPtSkc2+V6SKc28zIU373hwfTYZVxWwHFxFJ/Rf2u9/pb
	 FA3Xl6MtTgLAUhobp8lFGAOPByKc65ZjvOigqj3yG2XKNXw1v/EEx63kIyxqrf4ZP5uAm
	 Svb7QPKopkPGODh0JzQtFwufljpKUpKPEiomK834kZ0bOiShNiW97/dJTjC72l+i+wZOf
	 SjYtNT1B6WjUn/DzOGP5ta3EdnQxKB7sz2x5uJD42xib1JabepOfuQD5H4SnhYhTpDAb3
	 dUOsU2rkBcJPuJvONB2kGnN7g4q1xO0Knyq3rEQZfp0jAeiSFRqgZ9/e6ib84scdTSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A0+5rAQUdBgeY31xrvqVlNMZeFb8ED7m+FYL9vCIchs=;
	b=XF7GozEPJRTF79coPFvEavLWzZp807Cu87KZvgJUipPYMVk8olwxLKIsHABbgDWqSn1+
	 lrUFQGDeMIfNihCYMOooWMnBgktv0xmqWKyKypb4SXBf45ax81UIHOSgrXHrHt90qw0bF
	 uc7wr/Cn+DH0p7w3UhCk7leMPrO3Z9zncVOnkwLaG5UbuGcBi2YW/j/5RFF0oFi69c1sg
	 PnDzgX6veAJI4Hs0OZGwduuagf6IPjbsFZhIhyT5/OogAJqnUdZaXqy/QXhEdQb3gmSe0
	 hp9p1OwiTS/YvxWM5uZaAbmINrk+P3e0zzo5A1YwwPTxvge6WL8rIQgc+c5mAF6viIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wZYay8Gt;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B51D606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 23:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B51D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wZYay8Gt
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso606897a91.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797378705; x=1797983505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A0+5rAQUdBgeY31xrvqVlNMZeFb8ED7m+FYL9vCIchs=;
        b=wZYay8GtwAiuooElrlp1UdGPC+mpQ4yn9/UAwDwCzF7hAVgX9WUNk4YXu/2te+fp/G
         gJ73qVcyOU5SlCmoGytqX+U7ayD/1NMLY8PdluNdjs6QseM9v7QlrzPYdq3yAjepcIkC
         HlK0V5U/io2DYeQo5RKKBPng5gRbu0G+rzB7lwl+TcdC3kOlWoIR87RqxOZZUaRTuFj4
         5olJYlyC5ksOdlZYHVkDnRl5qJTXLhVvECI6WwJ3tRU5syE+wxXDmdTb4uLgpfto7Y+T
         HEO0I/IWWgpbnCgiLm2MVUN+WFv8/IczivYMKnM1DOyfW4huI3BJk3c2ictZlmlaX36C
         BXdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378705; x=1797983505;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0+5rAQUdBgeY31xrvqVlNMZeFb8ED7m+FYL9vCIchs=;
        b=RQVkARj9/QpnNv8YO/L+WAe1uSr7f8KDzU/zqllluTurMSLl37YLirkKY+XGGB87d3
         n67VEfAE3qSIuv79yZjoYvCMfprhpsly74wJFgp6KdNTvVNfbLLhAJQCTUeqylEhu6eM
         qf+yz+K/dmLANfkRXfXza1sTEWb3yzrcOxglWP37Vve46AYO8ESFraUDXXhCIMTmzCaj
         pjkGqPeV8U5j/q3L9z8JQ7iPGCHfLd5Zu38zbWMkP8RYKeBVALHu3YwMoPlSy61rJ/NL
         uLMx8EuoPpDKaYZXiL7qnQr1HyXbn1aYd69Ca4+vLhP7YIhGuIKGeF/jgw20o8V8TjYX
         UUCg==
X-Forwarded-Encrypted: i=1; AL+hErFdngm5IQGd7SNYYt73s1TrBkMbvulrSXHKUiafRSDbXTIN4KHYJ3teZ0Z2/CHv6vkfWdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY/8Dcfb5hljHjaRbi3KXdyRANGsdI/g6o7a6AZvKmiSagI/vi
	TVlMmaQHz77WZWvVhiLMJ02JyHtKAj7V4avdfepqCgC4tRIxK16/qJu8MQwy55PZIa4=
X-Gm-Gg: AZFdTZcBkn6zMtVMpDsZ5GoxtVEdqODLRHHDY6jHOfkSTUmquAuR7RJloEyqs0zeEUX
	6/z5F7N2MZCTXUUVrkd5r3fnSQ+84e3rm2/eQioHyUrkb4RMdIQasko85kDyMnMP+F0gCbKT8ln
	Je+bhfGoHK0SFSgUcnSOBVq5GXnYlNmev3w04HHDLORRwTcbKj0dYQb2xrzr1So+7KDjuPvry9h
	U94iK64Wzk1YtaJJ1DiZ4VYVBGvs076L1jzwOijNy3c6zGf0JOnF1/SrWgn2sBAIlqsaboVK3QA
	Xc8ettrCRF+J1riGxhHhWN0pnpAWQZLYRTnt+e6sp56h+EWOHS5efcozqW4FtTtl8ksNrMYxnOT
	FzPeVOZI32/fuBS9+WerEMFn8+SwWCk3B8VrQxh0oMRhNLIzTFW0PrJTxG7oWS0ZxD/hcBDVsLr
	PNDpxzw9NsxDoWA5SRGmEboePaDFsKRU2DJdfEUwNqlR3y4sqI5/twFJwUClNfOIietfeapJHX6
	NWj1GRbAuCJZi3362UGThDPV+7kqrU56WYro3Iob86wWP3GZW40UfjHtdiuz9XJ2CJH/qYI4gg2
	xG/W/Mt4waip/qu021o6zgeby7aAuNmyIQXmz1YitV5sRSGJ2ZNf/h1LHT5RUGzXiHs3wAAi/DZ
	DFCw3JK9auuEWbwVez4BVeubWJoXELhcxqkuld5kUEZzqff6g
X-Received: by 2002:a17:90b:3c0d:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b945e61a39mr858768a91.7.1797378705343;
        Tue, 15 Dec 2026 15:51:45 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm6368985a91.11.2026.12.15.15.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:51:44 -0800 (PST)
Message-ID: <7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk>
Date: Tue, 15 Dec 2026 16:51:43 -0700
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
Subject: Re: [RFC PATCH 2/3] io_uring/net: allow filtering on SENDMSG
 destination
To: Zixin Wang <w1355457260@gmail.com>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 4:03 AM, Zixin Wang wrote:
> +void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
> +{
> +	struct io_async_msghdr *iomsg = req->async_data;
> +
> +	/*
> +	 * No msg_name means the destination is whatever the socket is
> +	 * already connected to, which is not part of this request.
> +	 */
> +	if (!iomsg->msg.msg_name)
> +		return;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->sendmsg, &iomsg->addr,
> +				     iomsg->msg.msg_namelen);
> +}

Can a filter tell "no msg_name" apart from an AF_UNSPEC msg_name?
Both reach the filter as family == 0 with port and addr zero,
because io_populate_sockaddr_bpf_ctx() stores only the family for
anything that isn't AF_INET or AF_INET6.

IPv4 does not treat AF_UNSPEC as "no address". udp_sendmsg() takes
it as AF_INET and sends to the address and port in it:

	if (usin->sin_family != AF_INET) {
		if (usin->sin_family != AF_UNSPEC)
			return -EAFNOSUPPORT;
	}
	daddr = usin->sin_addr.s_addr;
	dport = usin->sin_port;

raw_sendmsg() does the same for family 0.

A policy has to allow family 0, or connected sends stop working. A
policy that does allow it can be bypassed with an AF_UNSPEC
msg_name. Reproduced: the filter above rejects AF_INET
127.0.0.1:9001 with -EACCES, but AF_UNSPEC 127.0.0.1:9001 is
allowed and the datagram arrives on port 9001.

Could the context carry an explicit "address present" bit, so the
no-msg_name case is distinct (pad[2] would hold a flags field)?
Another option is to fill in port and v4_addr for AF_UNSPEC when the
length covers a sockaddr_in. The explicit bit seems cleaner, since
the filter doesn't know the socket's family.

> SENDMSG and SENDMSG_ZC can pass a destination address in msg_name, which
> means a filter that only constrains CONNECT destinations can be bypassed
> by sending through an unconnected socket.

IORING_OP_SEND and IORING_OP_SEND_ZC can also carry a destination,
in sqe->addr2/addr_len. io_send_setup() copies it into kmsg->addr
and sets msg_name, and the patch doesn't populate a context for
either opcode. The filter for those opcodes still sees nothing. The
policy above therefore cannot be expressed for SEND short of
denying SEND outright. Reproduced: a sendto-style SEND to
127.0.0.1:9001 is delivered.

Should SEND and SEND_ZC get the same populate hook? One thing to
handle there: the plain SEND path, io_send_is_plain(), has no
req->async_data, so the hook must check for that before it looks
at msg_name. That path is only taken when addr2 is zero, so "no
async data" just means "no address".

-- 
Jens Axboe

