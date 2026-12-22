Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974873;
	b=3pkxbAVx49J4lSv9luKf0j6ZHPqqAH4MxlHgRGCbAXec5kuE4N7qGWIVHx94FCLT0DjT
	 uq7oSnOtbU1Cosz2cdZ2kWYMWK8P82rYV3Q+lq9rWKB+rIFCDTTWHz4S7jNreGBtr7qfp
	 QI7357zkTKQxcyPnVUH7MVXfUOgAgWF9Lagoi9FtlariwesQvDCw7pTGk8fYxkUwD9mlU
	 npLuC5bSyb5wYl4kJZr60YH4AeNcB1Ndjcih38pvszciC+8rjueZ9nDUL8wzailsstxLg
	 62onfkfKrrDG1fGeitrRkrgN0vAxpCUkPqadJpTOPCTcRbGFKH7Ms2l4SRryF0NRuYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974873;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=orXJUfEgTivDxZIIiGNTgb9AyOYjU6uSHPM93fUZCIc=;
	b=4eI67ggZmGt9PoBcefGyPiT0lEZ7jluGPkXQbI24wo9aOrzBNKyaKL7Ht4yiRLQ01YTn
	 IzvnBnMNyi/Q54S+7Vr/Pdpf/eLL6iiRO55gDJ1ak6UigNtIty8dgczlkPB7T19nJUwUv
	 u/DoD74ffZnxPqYAdqCJJFDNLSNl38zPjZbLydc/GJrWbBETp0M2k1oM9eDbfRXTAQ5mY
	 1RFKf9x0Gne35mqAGuEgID8DqUIJ91YQoSz+jLWyCS/2a3RJgz/TANs20ecIPWpJ1ra0Y
	 56VBxj6tws7JbNyfsG8JvJDNEHI2Zq4LulqUdbzobppPUWOniDL6fWs3t4+dCqrh5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgKBgjGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F0C606A31A;
	Tue, 22 Dec 2026 21:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgKBgjGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AEBE1F000D9;
	Tue, 22 Dec 2026 21:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974872;
	bh=orXJUfEgTivDxZIIiGNTgb9AyOYjU6uSHPM93fUZCIc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XgKBgjGsMxPjvf/uV4l6jQgoFzPIGl8/FLQmn6B2PXruc/tY7Sj0SdpVqvgvcnL++
	 5I9Y6ZYWtnqALDEhInHYJWVR2suTGMkZODt+gAlrJShN6riDwMmpZJ/GnP3Byuflp5
	 2evzLC1bZxmtE3NiGkTN6xzIMunQ3zM+5AyDs65srTwoMNr8eCUZoVzS91M3drsPx9
	 7KFg+HqQR6jnrMOvTGrOUoW1H68YcyzWi3N5Xf4OTJ30daz8S3P+7vZTZEpN/vnzjI
	 934OOputN2eZL6WEZroyF3MEZ7ok5+W1/vD9GknUgBEEnFxFC7VPioQKCPLnE13hbz
	 PgfXUiQl6pi1g==
Date: Tue, 22 Dec 2026 13:27:51 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Mina Almasry
 <almasrymina@google.com>, Narcisa Vasile <narcisav.kernel@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, John
 Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki
 <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina
 Dubroca <sd@queasysnail.net>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree
 <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH net v4 7/9] tls: handle skb_copy_bits() errors in
 tls_strp
Message-ID: <20261222132751.3de796ba@kernel.org>
In-Reply-To: <0f8f1899f4dc7ddefb4a31031b94cb6f1948f914.1797037761.git.tavip@google.com>
References: <cover.1797037761.git.tavip@google.com>
	<0f8f1899f4dc7ddefb4a31031b94cb6f1948f914.1797037761.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 02:29:14 +0000 Octavian Purdila wrote:
> tls_strp_skb_copy() and tls_strp_copyin_frag() wrap skb_copy_bits() in
> WARN_ON_ONCE() and ignore its return value. When skb_copy_bits() fails
> (for instance with -EFAULT on unreadable net_iov fragments in the
> receive queue), tls_strp triggers kernel warnings and advances skb->len,
> skb->data_len, and fragment sizes over uninitialized pages allocated by
> alloc_page() or alloc_skb_with_frags().

TLS sockets obviously can't deal with unreadable memory.
Could you try to find a way to fence them off more centrally
instead of sprinkling fragile error handling all over the place?
-- 
pw-bot: cr
