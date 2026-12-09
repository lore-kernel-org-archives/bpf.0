Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777441;
	b=zy+Bf4qjDaVMDFGeqf+2JDF36XzEuQjTbT5At6qlbaVFtR274gTlQls25Iv0tHS46irh
	 EQW+WbQrvGE5MsM/VaSLsmO6bTFL5cpLkdpoyZQjmyCV6gBuM79/Z3pJMcluLkhj7/Ow3
	 D6yZ1VZEi87ON/DztG6jKtUjw5iqQuRFeCVUCFJnNXMAhl51zIPqajlRqqQZEO45vnf/u
	 2cSLQfkz+L5plq2pbbRfVL0LPxwsGWYLWnwBiX2PbqtTwAxh3f6o4YcsmpJKIVu1T55//
	 w/lpFKkmm0A9AfTOHZBkDuSR4cYPn5MhT/1YfIbS1gjoK2C++Y94Rrfto6wZG7pdz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FeMd498WbcW7Zp0UNH32taD8hNP1hmD9kEzXYI0jUhA=;
	b=PiqR3TxAULLmXVogJ9B5FgnSbuC+2qWYASIG24GGzcW+NDjTBoa47Y1xFF1cUPdOZdsm
	 LO3ovpauUt+3CSKeIoHRx7SgmNRu5zwLq+r/H568GGlQjAf5W4/HtGyTUgMrrTU3Xw2CK
	 VhGVu1iB0MAeXEfWlrsN2Tlu+B7DEUyfrBCvDxXaIKJOKc7rIJiFUCHHcYUIpE/3CL8sa
	 CEFl6oMrcd3D74+Uef9NIb2n1jk3nyCYoPLkvvjdhsl1eY3L2Jq/bP8BW9aMdTt7yGnDk
	 fMiLQKvDhMDxcuo2QbshrPD5nU5DaOmAByxJmvqeFbpHuyIM1VuKYvmsL/HXVZF/rxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UUiffB2f;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BA9606A333
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 00:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BA9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UUiffB2f
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso67673285a.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 16:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796777440; x=1797382240; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeMd498WbcW7Zp0UNH32taD8hNP1hmD9kEzXYI0jUhA=;
        b=UUiffB2fu99gacbmIfFpi6TLwWVCNu4VFZy49xfGV/MYKSQxUP7M8A6MgQ51E4a+Fc
         GXdxpbR3eYCU01fpFt0g+EXmq4Q4otIeOvvmOO4Vd0Z331/OvPMxMq+i6FJePS/r4btf
         VMzQFCok+lzlPXoeUoZjPfpB6/LMcFERnCS71/N6gmIf2qq10K8DdYt0mvgvT2O6U/f2
         HgVMhrBEzeR/+2JI9G/6z0yfg2qkDQt7pBJbcYDbUaHM3KSRQ7t0DstH00vi1fkgDGZb
         j0KEjL4ZMWMd4DRIpsR+lkoA+YlpIrEzrhpkIGZJ8YnFav+JcFCRXqgN3iiiigLiunjD
         +ong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777440; x=1797382240;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeMd498WbcW7Zp0UNH32taD8hNP1hmD9kEzXYI0jUhA=;
        b=c4OhTW8fBMbGSm4PC3XtSnOYHJZr1kwVTobLVTRqMVMxwjrtLgkqgBsow19Fv/PMv2
         yZBQ68oAT6ULigJCWJlMMqHy4vgDwoddIr/rmTHN9kU8/AZVc3uqYmwl7mLhFvVrsslf
         E0F4WaJWvRY4K8p1QUWmsFC4wpWRL+A1Gn1I/LGC9fPQryNA0rYbYrDvXdR7mHaQGwcG
         xjFNJ10KSoxGXYmMipQ1x6YNcJKq3fJHgiFrvtJN3g6NG5aFo1rwT8SFlAS7ZWKfX9Gp
         HZwTp68aIsdserdm1sNcEnS/wucV1f/vt46Qit16EUTAc3GKwQTbSuy5oeknHNnOl44e
         pp1A==
X-Forwarded-Encrypted: i=1; AL+hErE52ZeUOe30MUx4vac4S4ZFQVvQu6tZwLsXfLIaZ1ttMq5cj9Avy//uop/HMiQGIoxgr6o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wnz845BIP0gSQwpThWuH+WPM5n3MhloK1ZOPpDuYqEpZQUnDZ
	ufQtE8x5I62eBH69v8C6Ep1Yi9hsfyNKXlYkC5tQkHZb52qQ0IJmPVG6IdRb7rqm0GBNsKVFTD5
	+Ou99FRo9oQ==
X-Received: from qvpr1.prod.google.com ([2002:ad4:4041:0:b0:920:ffe1:3a6b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:710d:b0:93f:1936:b1fc
 with SMTP id af79cd13be357-94ac2ebf28emr202589685a.78.1796777440075; Tue, 08
 Dec 2026 16:50:40 -0800 (PST)
Date: Tue, 08 Dec 2026 19:50:39 -0500
In-Reply-To: <20261207224731.1740952-1-toddfreed@meta.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207224731.1740952-1-toddfreed@meta.com>
Message-ID: <willemb.1e312eb5c5e68@google.com>
Subject: Re: [PATCH net-next v4 00/13] psp: introduce socket-less associations
From: Willem de Bruijn <willemb@google.com>
To: Todd Freed <toddfreed@meta.com>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=" <bjorn@kernel.org>, Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>, 
	Daniel Zahka <daniel.zahka@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Dragos Tatulea <dtatulea@nvidia.com>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-rdma@vger.kernel.org, 
	Mark Bloch <mbloch@nvidia.com>, Paolo Abeni <pabeni@redhat.com>, 
	Pedro Tammela <pctammela@mojatatu.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Simon Horman <horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	"=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?=" <ast@fiberby.net>, Qingfang Deng <qingfang.deng@linux.dev>, 
	"=?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?=" <toke@redhat.com>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>, 
	"=?UTF-8?B?Sm9uYXMgS8O2cHBlbGVy?=" <j.koeppeler@tu-berlin.de>, Hangbin Liu <hangbin.liu@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Alexandre Cassen <acassen@corp.free.fr>
Content-Type: text/plain; charset="utf-8"

Todd Freed wrote:
> PSP associations today are bound to a TCP socket when created. Traffic
> on that socket is encapsulated in transport mode PSP, and encrypted.
> 
> This series adds PSP which isn't bound to a socket, which allows PSP
> encapsulation and encryption to be applied to forwarded traffic. You can
> use this to transparently apply PSP to flows, with help from userspace
> to manage the tc rules and orchestrate key exchange.
> 
> Socket-less PSP is managed over the PSP netlink family. Tx associations
> hold the peer's key in the device, and are addressable by ID, for the tc
> psp encap action. Rx does not have any kernel state.
> 
> Since the kernel keeps no Rx state, it doesn't enforce key rotation for
> socket-less Rx. Userspace must remove the decap rules of an SPI before a
> second rotation lets the device allocate the same SPI again. The
> documentation patch describes this, with ways to use tc to keep track of
> the rules.

A few high level architecture questions, especially with the follow-up
series in mind:

In general, tc offload mirrors a software path so software and hardware
behave the same way (e.g., for exception packets and netdevsim testing).
This series adds a fair bit of core stack support to handle egress
transport mode in software, yet the planned switchdev modes (ingress
encap and tunnel mode) would be offload-only. Is the sw path here
expected to be actually exercised, or just for testing / tc rules.

On ingress encap specifically: in switchdev, a VM's transmit arrives on
its representor's ingress, so the tx rule is encap on ingress followed
by mirred egress redirect to the uplink. Patch 6 notes that software
drops encap on ingress because IP routing would overwrite the dst
carrying the PSP association, but mirred redirect bypasses IP routing
(similar to act_tunnel_key set + mirred redirect). Could software allow
ingress encap for that redirected path, and only drop if a packet
continues past tc ingress into the local stack, rather than making
ingress encap offload-only? (which also breaks the sw/hw parity which
questions the reason for implementing sw egress support).

On tunnel mode: skipping a virtual netdev makes sense for transport mode
only. Once tunnel mode is added, though, there may be outer headers,
routing and neighbor lookups, fragmentation, and MTU to handle (unless
always fully end-to-end). Other protocols (like vxlan or geneve) pair a
tunnel netdev with tc for this rather than doing tunnel encap in an
offload-only tc action. How do you see tunnel mode fitting into this tc
action, and would it make sense to work that out before settling on the
uAPI?



