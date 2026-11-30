Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038513;
	b=1WzCn45JU1+F82s3j8qrdca/C+oAEAkMYzHt5q9cXDn9MbTZfqGbaV+J/8dD/Gscg3Ht
	 X+ULbAPSVtWCSJFs9nNspTdCvINyPQXizVE7kwYQ6sIgCiq2pFVcczSieoKp8uFo5jWT8
	 883nVOpELdEx2uhZT5YsZqc7TTckBz8y5wtxnZ0oXxE8r/ZmDCaOFxkfbsPir794DcZXS
	 hbLltcjT0dzQlT6bgBGa0dGdojbnJMdOWDa5W1HRnr5l5kzmYfe0I4BiklAXfgiY4fDhf
	 iYdDKBcL2j/+O8wPYwI7JmkgK5BZ32ujkxvE79B94EJ/jm/ZKCOZd03iRYVLtEkGxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038513;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tvL5JGmk6JHGkh1vKHVenGjOj8M5sLSUH4XpMkMOv38=;
	b=1Hxwe2tj+m5RUxqgzMFgAaK289ymxY5VTwy7Vq+6RBI4RNE5FQrdHx2nsOGGwyO3Hjr1
	 biEWgw8AIvgoWPo6EnIKhUG3FSz2Zsr71fLXvw//+wFr7g+YXUJvufR4kTt3x7S0JpzD6
	 v1p6q576XCbAYaEBwIguYxz9WkgkEtcQTT/GFBJVvc6xeeiRl36hh4BwzeRYXZ2eeBLms
	 BZPOOVMiHvcvkr8/odRywzN2xF1LjXLuRRTKxEopyF/rMMygVJkvLFEec0R6YvQdlWUGD
	 zuX0sBSJ+i9yWK9pXEqEG7pBnToCJwoKRjhsUfqrw3pf1pJQzYzYlHzaS6tGrQ9L6Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg7kG0Zc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915F5606A320;
	Mon, 30 Nov 2026 11:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg7kG0Zc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC471F00896;
	Mon, 30 Nov 2026 11:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038512;
	bh=tvL5JGmk6JHGkh1vKHVenGjOj8M5sLSUH4XpMkMOv38=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Xg7kG0Zc+5z4r6cdWCdI24BloLvxgsstt/LkcWdjhoMfkSThDfKLnHuv+lZND5lZo
	 B3c90QH+0MTIfS6aebcCyGngAjrwbg4jAXuZraJgs1yIghIB1/rjlhm9H/hBvuCdOo
	 R6k4oZFqI98AHVAsb6Fh6/lDFoq6B4SLq5jqpttLeSWID6fhXeCmxfckrrMYvz+EOP
	 eefD6kGs0oN8QKYev2hNz4cljhI59+D07K1VcURNVEmKghmFl/JKY4obOMlPWhRcpt
	 PkxIY8QWn3afgzsDRJOzhvHcnrdMFYzroenzAG9EY0DiJDfiyw768jFooSMZv9VweV
	 F3gp6RTuTq8CA==
Message-ID: <d537709f-398e-4eba-bf9d-27fc77e82ed3@kernel.org>
Date: Mon, 30 Nov 2026 12:35:08 +0100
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
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, mkroemeke@cloudflare.com, matt@readmodwrite.com,
 kernel-team@cloudflare.com, simon.schippers@tu-dortmund.de,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Toshiaki Makita <toshiaki.makita1@gmail.com>
References: <20261130094000.2022376-1-hawk@kernel.org>
Content-Language: en-US
From: Jesper Dangaard Brouer <hawk@kernel.org>
In-Reply-To: <20261130094000.2022376-1-hawk@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/30/26 10:39, hawk@kernel.org wrote:
> herd7 litmus tests back both patches, for LKMM and for herd7's arm64
> model. Without a barrier, the bad state is reachable. With patch 2
> only, it is still reachable through the busy poll re-arm. With both
> patches, no test reaches it. Tests and results:
> 
>    https://github.com/netoptimizer/veth-backpressure-performance-testing/ 
> pull/15

Merged and avail as: [1] [2]
- 
https://github.com/netoptimizer/veth-backpressure-performance-testing/tree/main/memory-model

Full disclosure, it was the the LLM (Claude Fable 5.2) that went above
and beyond analyzing the memory barrier against the Linux Kernel memory
model (tools/memory-model/). I don't claim to understand the herd7
litmus tests myself.

--Jesper

[1] 
https://github.com/netoptimizer/veth-backpressure-performance-testing/tree/main/memory-model#readme
[2] 
https://github.com/netoptimizer/veth-backpressure-performance-testing/blob/main/memory-model/RESULTS.md
