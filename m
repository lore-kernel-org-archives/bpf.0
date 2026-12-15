Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370476;
	b=0VlLSY/KWAD7+lsutBvGpUqkN51TXhk8HvyBHKOm7eCpP4q9T1S2rRXVWV1QPA1m+3jc
	 fTjYGdpeyfryJf+sqvF5Dq2MWQ4LE7j2pX2QLRHCoVobaRLpODzxDFsPYXXr8RrbBMU9E
	 Few6ap0Ae7ovO6/ilGN8/MeSjtJQHYG8sjdDoHPrmoEisSePNb/F98WfCjVC/+qQnI8eD
	 2azq3SUqj66QKrW2ceynppsZBjAZkO0/YhEtGrDeEjt08vTeieU9J4hlOpW0jWMBN+BrW
	 i1g77IVkxUgSPzBUmSaAzBW+NDwvj/gkej7gsZFaJmASjZFNBy6lQN/MKvW5B6kmM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PmrDuucF6e3oCv6UVs39ZTaODaKMp60oXG9ZQy81Gd0=;
	b=DBR6HKLbEa32vkzqAJqSRyfAEs2oOse8+jTkVu+LUtJgTuKxhYBSLJuvmxwbERQdw7J/
	 02wp9+gTelrmGxHVQpDlYRpmoeGvd6RP1C+6dlv7ZBXE7weSigBSEI2emNzNDvJc68bMF
	 w6Z0GbtC/HBzkGLOqE4Bk8tdlm5U5je8xS6prNoV/TTqtO1zAeH2irIdydqFuepR4hnMk
	 MDW1GhaXklgEQ99fLihHas/aNUVeGSxZLHZZ4GMHtfkT5Nm+rTBIoB49iUNPSUrscqiA3
	 AYAhnvWB1liJVUb7myPHVgQUleHHy0WweUCWH60UOYPeGho0RMFEETkVwqtmLTT1Vmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kr7B6LSR;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50AA606A321
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50AA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kr7B6LSR
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso765873b3a.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 13:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797370475; x=1797975275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmrDuucF6e3oCv6UVs39ZTaODaKMp60oXG9ZQy81Gd0=;
        b=kr7B6LSR9v4m0T4yA3q6ZPXVg8yDuL/pUUyckXly0DAhBQ3gU9kjkbLkWgEoYluXl2
         B3i3dI3JG0jNTdhgKMhPiaWUmlYt0K4Zo8naK37C++ifdNBMoJcZMvY961+uS/gUWLIK
         5/1Cx7TYWq0iI9Uf2sqz4r6wCrCpb3AonD3sPr6pzMQTdM+CKrmTr4zyB5hhIbfcFJ9E
         J+EBYkbbyzzlKvIHxnH/d3+45KOhgCGb931kijJkIGXDM+DIKx7+q9ujpb9yHhMiUbhe
         1MXPXLNHknxpokYj0Pf8tbF7aUh5IJEh01VKsX7ZynNyWuLHLisBS5vFLt2OdwXH65ND
         GxRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370475; x=1797975275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PmrDuucF6e3oCv6UVs39ZTaODaKMp60oXG9ZQy81Gd0=;
        b=eoty3O084l0WDKWkvUaXChQq7kxvUd0KrWLNSvF3szxLASdnnNpqP0lPilgPhpQt4E
         1mfcrQztPlJ8uJavHmBqjK/28+fIcgeuvWaCF++/oLmwkWJGDkfqXiSEHHreDi20/naY
         E7rllSTXv5HrzX1j9xjsGxpwZoixNcQiTQPRZ9uTdyjGRdDmGSh/JYVANCoJVt3UU2g+
         BHqRir9+hkXKv6OSzWDmxVrNwwu19XY5t7gVGN9fMZ5LNBUCxxskX0okXQZ4/jVLt2x7
         v7f7Yj2cvniZDtRNlC+/0t6/jQgtsviynRDntQoMk5x88xMPicjd83r1BJXYDJoeDedK
         dPgw==
X-Forwarded-Encrypted: i=1; AL+hErGSmVYi5ddxeOu6J5sEXpcYYruGjvYwDWSewnWQdWBRbf+1RSQhM7otZB9Oke6XTfqR6HU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA8vK3pHXNPp1h5G8ZZWAjbCVc/3G+8PyQJL+ksbxCEy5kLQlv
	KIBNFljIObKM5j78WgxokLQUHoyLqDigT/L8uYa6lkwhHg5ImXDUYpuz1BEqxs8iH+g=
X-Gm-Gg: AZFdTZcJQhQ8yPPCkOfX88hqKDwHcngcGYKLfNddMpurXBTbosZZOUYeS9OUTq2YeSU
	gfW0bHgWJJv3785O0H5I1oKUvkn25T4T9tzZfUKrLWA/IxLGNJSVb1RoU/t7/4kCNjVnzWGMy+A
	Wu7jGJAzpqw6mjaio/hcvu6HY6+V9agdktVvGmAqX549O5LeYtb1BjmndXDJLsZV9YtgBYGhUJT
	uzjHcDYArsHf3qfDifJCjmTBnIdXg7xBvwIxeG3e4wAijiTaW8Hui+0ZWm3+aMJV41Lm491i7Gu
	frOu7IkFqPOZLWNiBjqsNU4fMNV54C89uZI6L0+/MwWiTBEc/ne8vO2fOR8P77gyQR4bZGYs3HW
	PF+zUzDQcxk0gJx9wNjT4NUwqmQAKmbPL21zY+80zZVMY8kLImB7B8fk3BVm4CFZWp0ODG+jn5k
	onxFmSxP6CmgXiuXKRtFVHV2CYVroNKxrVU28g5VlYt2F98Txg41pIOxATSUNOEB87EaQD3rehN
	oFnEVvgMTa6552MTOQ3xvN99mJBZbozYL7oJcktTXdXl9DBSgFcwo3y1aPm56gAxyCNhpQKp9KW
	ogvUqilV6Kr347NsluAe8pjA0JlKmrRDf3Qyz0uskBFefkRRpiWBPXV2ElU+sl+iI8a24a5z2tO
	8pitaw+TI0XxPpTlAksNzchTwZz6cgDaD3rDrMdSIgmxALlP7
X-Received: by 2002:a05:6a00:ac8a:b0:8c6:37f1:16cb with SMTP id d2e1a72fcca58-8f0a3515fc3mr79041b3a.47.1797370474991;
        Tue, 15 Dec 2026 13:34:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm3254896b3a.13.2026.12.15.13.34.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:34:34 -0800 (PST)
Message-ID: <a9f1f15c-adaf-480f-b0ff-a6b90299575d@kernel.dk>
Date: Tue, 15 Dec 2026 14:34:33 -0700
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
Subject: Re: [RFC PATCH 0/3] io_uring/net: expose sockaddr filter context for
 SENDMSG and BIND
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Zixin Wang <w1355457260@gmail.com>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <DNLGH2EYA9G0.WFF2P9M7T8J6@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <DNLGH2EYA9G0.WFF2P9M7T8J6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 9:43 AM, Alexei Starovoitov wrote:
> On Tue, Dec 15, 2026 at 03:03 AM Zixin Wang <w1355457260@gmail.com> wrote:
>> That means a policy that constrains CONNECT destinations can be bypassed
>> by using SENDMSG on an unconnected socket, and BIND cannot be filtered
>> by local address at all. The RFC patches extend the existing filter
>> context to those opcodes.
> 
> I don't think we need this. cgroup-bpf does it today, for both io_uring
> and syscalls:
> 
>   SEC("cgroup/sendmsg4")
>   int sendmsg4(struct bpf_sock_addr *ctx)
>   {
>           return ctx->user_ip4 == allowed_ip;
>   }
> 
> Same for cgroup/bind4 and cgroup/connect4.
> 
> With this series the task can still bypass the filter:
> 
>   request                               filter sees     kernel uses
>   ------------------------------------  --------------  -----------
>   sendmsg(2) to A                       nothing         A
>   SEND or SEND_ZC with A in sqe->addr2  no address      A

You're missing that the io_uring filters are explicitly cbpf so they can
be used in sandboxes, where ebpf is generally not allowed. cgroup-bpf is
more of an admin filter, ours are more like seccomp filters.

-- 
Jens Axboe
