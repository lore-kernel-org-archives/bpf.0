Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378715;
	b=i46u6eqGZrWZLeCmIpA+Rf/oF7d4T8kj9mFbeIoz3EwXLmcR+3E+g6uhcSdi7Zs1WY4u
	 a/Z/4VnP7xFHvMi3N/asT/BWgIxGvv4uOLx3X/TDv1onQFFzGeW3s7oz5RahcMXqFJjxo
	 ihYzssnmkSd1uD7rKIV+NylnKbmyCZ9AiuprLvv+iw5VKQ5yRhT7+R88Oolq0lfMIhEcd
	 zH6q0Qqc77xB8MFO+udgYwjhfSer/L1UUcN84sEhtZFNgqAMNCtHj/79WnqhSX16myP66
	 Guk0jt+owv5g4UE7yleckNzF18IQxKr9GMM/JZC3M92bg+PUfW4OMbjJabeJlf0hI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8mco+dZj85ycMz42Zo2OmzSGyD3qGvzDPB+RJgoAfn0=;
	b=ZTzsM3rpuqZEVr6oZM51W6GH7V60qe/fWaSlvEsaaDfP6G6aX29zco2jLMT7qU9+KHp/
	 VRoov9sDjyUJuFwl76nDvn8Bs/A9GeYXZWg6L0mFNsBqnWnVBahKFpQEGMR+lfpY0owmw
	 LqEuZQFz1iku/xojF7WWfbDaonW78ZNSJqS/SsNMauptRB4GxJSpgoVUzFXRY6w1kzP9Z
	 CRXGrZ25KL4hGRDAT8dGButcDyUzfuqH5oHzLfxvhuc1H7NSHuDrUcAaAcsYmJx8OUvYz
	 e3OLa5YmXyXvoVSn+JvsFVVJch2FWXafke39ntAt/G126/uYKRHmlnxIE98RHIO6fdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JX3GG3ht;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6409606A322
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 23:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6409606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JX3GG3ht
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e8f515955eso957204b3a.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 15:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797378714; x=1797983514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mco+dZj85ycMz42Zo2OmzSGyD3qGvzDPB+RJgoAfn0=;
        b=JX3GG3htDOSJThNlyAnZKTrpcucX0cbAAQ3SMmd/VwhddW7ppJFx1+gckoUZXY3A2Z
         IUhmw//HKwk4Bngg+Ax6EN08qsIvMPUvf/NrI9ECEuudhROykkqmDr0cTlJ3D5Yg4vkQ
         ZlKRFw/3Lw8SKuW6MuD0BuKXqImjeuHUhdkve5oRp1qEcE6zZxWrhR+KVXdqwi5H9fyv
         x4O43CIa2zCnakUp7v10/s4ifINrJ0U/Q1tPd31NYwJXnlOi15wmWmNrSBz5LTgYVcxw
         UjEmUujI+iqg10uK9/6tOtABTaeeoAwYpViWexDT0y/bGsqy0WA24WQSL5RiVckyxVTu
         qWdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378714; x=1797983514;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mco+dZj85ycMz42Zo2OmzSGyD3qGvzDPB+RJgoAfn0=;
        b=VOoDKXoNDMQgggQAwVkeEqTUSXjii5PQexcmll/Ed0aTLhJczbrv9vsJjsp353oMxS
         hV+apCbj4d/EhmXMABp6LHCysmds2aY7Zpn1ArQNwDKGjfmjXNYxb56lYZ/o04PTY5QO
         HFjHb3z7qZkiPyK4H2N3+/tLhDJpgFh9icYYYxyW9J4ZpruKHdJ73CtFOS5pm/SyUc7L
         e2PpAC7C6qXwlypIOMwEDsqATrOw/GhR965UKn1WF+w+Pnb9JCKSmucy1VtXvwja7+Tc
         yuF2OA7d11FNpQs1JzmVVAxvBmZleO0fkAc/WrJr94ABNRC8I88Bt+yehQ2PL3+n93/Q
         sikg==
X-Forwarded-Encrypted: i=1; AL+hErHljz8dHfGpzAYZkMvrbiwq8oks3JwmBH6X2/fWMgDbRPKL14W3OvqFaEZGHIREvFqZ8Gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh+AFDuy1rqgqzmRK7D5nu3CKzLMZptG/LLW698G9YFBBnrxzK
	Bv7v8bqUl4pkoaEiYw58kkVZLeKTR8rboKti/QKpHCwh1LFZbbU/MnhLQ3uYnrCWNlNetXQpvIn
	RAn4ra1E=
X-Gm-Gg: AZFdTZfPUR4eM0QTMiDKE0QVpigFyUxqj3ikeCFMDoIlD86WydRA7pqqO31AXu1jqmm
	ALV+H/3qB4nDFTSCVmD3m7vsn/LEVBGgVF+sjTekcD2nqANgpxgYD9laX/2W8c04kEgqfLvFVh4
	hGswA/VgKji7LISEiNracBoisLnTrnf/uUriJ9uhbH9LU38Q/k1wHbbdhtqLcLHQYQJSNhq/v72
	c177tPkQ3vI6J0hV94Q6/dj8owiqelSxub65hclats4uAuc88MLNHJHoeKiSos2InRdH+sAPA2n
	nWTWs8ZtmrKt7T3kgzf+Kzu0cBvvxRzIVEEcTQHKKTpofWY4ugVIUYQqyefCJt8bVqPuGmL49rW
	BYBffs1n/Z3W3Kicvcmc27l7LJ9Nv+Lc80ASjaa0vSFX2U/nZV7zN0/Q/WIj/s77hDaFGrmbDYs
	wMFjeKfCBhSUs6pkWXkxBjXoV7ZsLZ3ivoUw1FKVFS0PlSbpv5vFPbD5ej2PAzhtKkYO6jDboUm
	8jHMas9kWv+sfY094YgPdo+rShi+ZxaJOx+5GHi3HyhWDC12XjwPPqRxNQoxURbP/XDFHH5uhJG
	KXpVSV2MSD78ahbpSLAsRzncLZ8lKAJe33Q1Z5y5Fw+4LU2et+rZk4d2DyCwG99w2xoGOUD1Nkm
	urGH6qIv5afYeRwm1kWtrRvJ3Gk8Ao6wPF4LdFZBiZwbtAnG0IVlGs/5UxMam+m5ZXx6TQQ==
X-Received: by 2002:a05:6a00:440d:b0:8dc:bcd5:73a5 with SMTP id d2e1a72fcca58-8f08dd88567mr409379b3a.52.1797378714226;
        Tue, 15 Dec 2026 15:51:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8876654asm3230105b3a.36.2026.12.15.15.51.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:51:53 -0800 (PST)
Message-ID: <cdd51069-8be6-4125-916e-f0d31aba04c6@kernel.dk>
Date: Tue, 15 Dec 2026 16:51:52 -0700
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
From: Jens Axboe <axboe@kernel.dk>
Subject: Re: [RFC PATCH 3/3] io_uring/net: allow filtering on BIND address
To: Zixin Wang <w1355457260@gmail.com>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
Content-Language: en-US
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 4:03 AM, Zixin Wang wrote:
> +void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
> +{
> +	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
> +	struct sockaddr_storage *ss = req->async_data;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->bind, ss, bind->addr_len);
> +}

Same AF_UNSPEC problem for bind. On IPv4, inet_bind_sk() accepts
AF_UNSPEC when the address is INADDR_ANY, and it still binds the
port in it:

	if (addr->sin_family != AF_INET) {
		/* Compatibility games : accept AF_UNSPEC (mapped to AF_INET)
		 * only if s_addr is INADDR_ANY.
		 */
		err = -EAFNOSUPPORT;
		if (addr->sin_family != AF_UNSPEC ||
		    addr->sin_addr.s_addr != htonl(INADDR_ANY))
			goto out;
	}

The filter sees family 0 with port 0. A filter that denies port
9002 rejects AF_INET 0.0.0.0:9002, but an AF_UNSPEC bind to the
same address succeeds and getsockname() shows port 9002.

Unlike sendmsg, a bind filter can deny family 0 outright, since
there is no "no address" case. But nothing in the UAPI comment says
so, and a port-only policy fails open. Should AF_UNSPEC be
populated like AF_INET here? At least the header comment should
warn about it.


On the cover letter's question 2: zeroing for "no msg_name" is the
right idea, but per the above it needs to be distinguishable from
an AF_UNSPEC address.

-- 
Jens Axboe
