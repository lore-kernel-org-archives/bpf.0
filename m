Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008830;
	b=IV901eD1E+5uCdz0SrmvGjlGwQugM/fkBqOem/T8xdeWuG4GATEVCi8Xs2XD48hh7jba
	 LaJrdQ3K5Our9fiErhPxBA0cWmlVfymAbENUGJ8IhWyv9ASudIQtcbVZy55SnyYAlAYB3
	 1ORErFacdX1rkrNyBxRmLCLCEzaHYkSh28C2B4MNxhlt6xj2C/sdSPGwSKQSWbt8vCv8K
	 THUAQ+otsy4dw1zTm//w+2jUD4+aGZ11PixSVAGqqhIsU8uRRw4d7c6sfnfXAQoqB0uUL
	 w9FfRFT0dOm0BogbD1D6o9eyk4ngeghRZqGV3rG+L55KmyuDu7i5bI3YXowYdtdTnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008830;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
	b=vh6VPHu77yxUvC1Rq6rmkxTM9Fx8GK4xyR1qhu5Mgp85qVz0Zh0AA6rVFVMhHXw+V0pb
	 JKLSSWTwn5qOFoCt/2WYECVvR/XcglHz3oiyBWpo3e1xaSQduSJo5jsZdcP6tu+ZyPRlf
	 ldBCxH8ULR68gxdELXJyXCV6ildKzt73WgCKUaegF1ELAi1Qb9hIhsFsw6FREvHcwkXoi
	 jC3Ax+VoDnTGtlg5wL8zOw7c1AhbS9X0y5v+i2B7dI3qtusLAoDrOE2Hobnkvy2OHGV4u
	 Fj4O1Zpvbhw6ai5RkLCvFBLzepqcnIQvuw4Phr24OPiGytW8k5iF1kMFvHM7HN3TMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HV+EQbnc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JW7ZfiDN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACC2606A339
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 17:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACC2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HV+EQbnc;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JW7ZfiDN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797008829;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
	b=HV+EQbncyjLfwHfFSpAsbuajW0H/8mnV0tjIBfn70Tqmsw8ogXCml7dnkuZrSPWf12jX66
	VbMmjLl6W5/5X5VGm4g1jcmx0vwe5vYItM5HpUXK0KKlaPXF5RIwZRQUFmCTJvoa81gN27
	L0unJuq2nxg8mlT6tHkhB5XpakEn8pM=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-27-_l2vfknfNzKq6XeivIHkYA-1; Fri, 11 Dec 2026 17:07:07 +0000
X-MC-Unique: _l2vfknfNzKq6XeivIHkYA-1
X-Mimecast-MFC-AGG-ID: _l2vfknfNzKq6XeivIHkYA_1797008826
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso879566f8f.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 09:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797008826; x=1797613626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
        b=JW7ZfiDN/I73J+qRKaSiYFqsJUSiBlJxT14HLF9u4WZPNkUtertqyFkJpPtHrUEV9r
         zDOy0uTKZ+F7gaofaT5BpeoTANsE8Rd6zs50Fa0qWzIW3Kcp5rGUIpXmXpxa/om3OHcU
         dee6HCTL0OjYPI3GQxYyZ5QhwAMPOvWOHW5M+DFo+KswVuOxNMo4Ri10AhxKUrGhywte
         vKIpVeUCe3vfWjGXzBR5hc4T3RkN7yMHZBY9o6mpj0O9YAwB8ulW9456GdOZTsccIRgp
         XgwEFLhhyCGxZ81rohFWNOtzrXIarQoWC4aDki6ANqA4UvjAhMBvDLwB46nDWtbgzxFe
         WWnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008826; x=1797613626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
        b=S+wPBdFudO9VyHKZMBODvM9mCZDUJGP8CpvpNWoAs60P82HJkcxgN6tugieSWveISV
         8RE7PyNlh11g8QQQEcuoZtPerOfl9CcGscubXdWZdUFn1fdveNpK20Vg7TWIsIZVhNxu
         LRzUrLxvM1buaEgDWKZOJaQ4knFUuwlPpqbk2GHpOCGhgcIb9IYY/WY5ZbRNrBxZJsT8
         l4nlnwEXSRfC6XnPWqw+GULQ1Xd7/42C+8Le35r51XiLEKiI7RLxUxZ8ZfsaCN217aMD
         afI3yZBtdnmu7fw8IVjZpqkpYPcGmgpEdnL6/0km+8Eg8XqARVqDZsyzSyfUL9nAMpzx
         R0vg==
X-Forwarded-Encrypted: i=1; AL+hErF4WkS8rGLX48d0Mc98cCrWEz5NZHMAiBeaCR+r9QcQvlH/ghMRXqmQYcD+E+yYeS6SwLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxOQq3GJzkzpTHM9mavMCqJeIgk92GfI69Ohbx4hx3J3PAtkZH
	xfLGHt4kVg+4F417KDhJY+ZfbwJxIOiQhneaUAw/sWCje9DMMykCW8PAQKuq1h4s3TFHa7F4+/G
	m13u7Cf9PMCr2EG8xbzjiSmzdVAuUYz0QVX8IXfTTz2d0KBgeabiUhg==
X-Gm-Gg: AZFdTZeG4+E+fxdO8Nk+NMmJl8wf+dAMQ+tuqrQ+wn7DyrpYz0XHPyOgz9bdQPWdtiq
	aYqzQyhKOvc3KN6i+MID/1+BghZ3eY6AvG/gGiMWqCpNSX6RgPLJGb0wuNxUObLrz3Xv85UAo6a
	vdD21GQ/1lH64x8eNFCoA63s8GWmve2qmwDWGnctYeoi2KEo262jw427X/zRjsK5sH/O5Foku26
	IDf+/bxxiTI/dHweUjYj8mDSLlxqzNXVSxL1juWXy6LJxKAbf0QfVK2dz0eFfHjf8RehqqN6Mc2
	U2x8BIWy2bbzQZraMtxXP7qfJ05IlJEeHw0kNHCEbn3ghHSmOIR6O9JdiGRxNipfvLfddvo7ss3
	b85tPNvUEDhZ79JGAqPYAD/y8t8kNx5qIlEHSmWDcSCkeE6pTkJNsu91Oc/IPk7eCChhibtaml5
	HGuf0SHZvP1XeFALwP60AQ6gvPXAYhdtYd03nVGAXcxGWB
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id ffacd0b85a97d-4e33f316b4emr4580152f8f.46.1797008825972;
        Fri, 11 Dec 2026 09:07:05 -0800 (PST)
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id ffacd0b85a97d-4e33f316b4emr4580094f8f.46.1797008825488;
        Fri, 11 Dec 2026 09:07:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm6521464f8f.57.2026.12.11.09.07.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:07:05 -0800 (PST)
Message-ID: <1f852390-76aa-4d09-a0a7-d76659198dde@redhat.com>
Date: Fri, 11 Dec 2026 18:07:03 +0100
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
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: Antonio Quartulli <antonio@mandelbit.com>, Joe Damato <joe@dama.to>,
 netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-rdma@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
 <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
 <336ade9d-f559-427b-84fa-c41dc019239e@redhat.com>
 <c2fd8da3-af2f-4fa5-9f44-ee929e00e7d3@mandelbit.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <c2fd8da3-af2f-4fa5-9f44-ee929e00e7d3@mandelbit.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:42, Antonio Quartulli wrote:
> On 11/12/2026 09:14, Paolo Abeni wrote:
>>> BTW: I just noticed this patch was originally submit over a month ago. I have
>>> no idea, but my guess is that it aged out of patchwork (?) and you may need to
>>> resend, but I really dunno.
>>>
>>> Before resending, you may wanna collect all the tags from this thread (esp
>>> Dragos') update the commit msg to add all the tags and cite the various
>>> performance numbers reported by people as evidence for getting this
>>> applied.
>>>
>>> IDK though maybe the netdev maintainers are just waiting on ack from some one
>>> or something? Not sure, but if it were me I'd probably resend.
>>
>> We are simply more far behind the PW backlog than ever due to various reasons.
>>
>> After a couple of weeks patches are archived by PW and fall-off our radar. If
>> this is still relevant, it need to be re-submitted.
> 
> The patch [1] is in Awaiting Upstream state since almost the beginning.
> 
> I am assuming Jakub set it as such, because he expects any of the sub-maintainers (Saed, Leon, Tariq or Mark?) to pick it up and send it through a PR?
> 
> If not, I can just respin.
IDK who changed that patch status initially. In any case it feel out
our radar due to the mentioned time limit.

I see it's acked by nvidia and still reachable in PW, so I applied it.

/P

/P
