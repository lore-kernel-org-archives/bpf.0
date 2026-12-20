Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780216;
	b=l4kMjMQDxY/AC0JzgCNmXZ0H7yA+fF2ijy3mZ99v4aU1jHxUjPpsKZnCe7BILaxx3SYJ
	 UNLReOm36awCODBXoMV4OBsyfhb9EalMFYK/Me//sC/qPV/bTQ6Uqv4X1qiOY3o2NVzux
	 pLIts/TQqKDYa7KzwhYP0ToMbC69lbXF4s7bE/7H7pUzDfW1ExU+rwBIs+SXr/Odrk+u2
	 E14tQS7nSLrb2nEhCpIdraO3WrZCLQwzk0Zhd6xKU+/ME08TumdrJknyAlJZ+deMPD/1n
	 /F6/7+11NjUoWDh7xogqbJY08ZbKtC5ANJbPCsCwN51TM9ZprcXUSUh/0MgUfjxDskQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780216;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t3JWy45eH1T7D2NnCHoMoJh9S8GclGcqjFrrNvkPuqs=;
	b=hzaNJ6Mpkru6mVb0IGyrmaCPlOacq1IMyJ/yLQkdCVU9k2MZW8tGtqiqJc0wrJT9OPtf
	 6zjR3Lnue2XDF0OMSyZ8GC9y8RA5KxYhp4hSgtphsxNhqsuXKx7KL9CKKbMhtcCSHyCHl
	 0xPecJe5cOLQld2dANZi6WXDJe6QEhc6yaSVuwJvSCWWnrqJKqMuL+1MGnMfY3oetixD7
	 RZuIHvQaO+8u7HOQTfss7PQRW0Y8IDhpOgkYvMdt7VDNq9Z0QMjYBaswa+vXlfG0qoZAe
	 ozEDc8gLz/rXqOqeYSPxP6rIH7qLmCT/lo3E+jg+mT+bNocHsRSiPve4slXMAvJ9rkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLpOlCQm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5684606A31A;
	Sun, 20 Dec 2026 15:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLpOlCQm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265BF1F000D9;
	Sun, 20 Dec 2026 15:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780215;
	bh=t3JWy45eH1T7D2NnCHoMoJh9S8GclGcqjFrrNvkPuqs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mLpOlCQmpyjZLTz9BOb4vglai4RwbBzvNzcMgGhAGrzDFQNY0vmuODSl3phbB9lmH
	 6c8NOZjdq9xveTjSrn4OsIuMkDLEE38JovhipKhoHLKHjV0nDqW/R3KwSGapLIwBrm
	 KERvj8v/nhXw8QSOGiS7DpxlYva/4u8Kw9gKTvEzDg2fRYRTug9guW1uMOqt4awg9L
	 ofKR+K7HO++TdpX5aZ4lQISPreu8a/+otktwK+IpJevu5sP1lL+SCEdajp7fA8wTZs
	 DzbPdPD5n6JqxLcyMpp67k92opC6SkkpiPFupC7j/i65vQnZxRoXQW0smzxXDGV3g+
	 kClvyf1slAEcQ==
Date: Sun, 20 Dec 2026 07:23:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, Eric Dumazet
 <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>, "David S.
 Miller" <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>, Simon
 Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Bryon
 Fryer <bryon@fryer.io>, linux-kselftest@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com, tianyi.gao@linux.dev
Subject: Re: [PATCH net-next 0/2] veth: use the peer's NAPI for TCP and
 forwarded skbs
Message-ID: <20261220072334.5ebd0735@kernel.org>
In-Reply-To: <20261217224415.51884-1-tianyi@cloudflare.com>
References: <20261217224415.51884-1-tianyi@cloudflare.com>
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

On Thu, 17 Dec 2026 22:44:13 +0000 Tianyi Gao wrote:
> Enabling GRO on a veth device enables NAPI on its RX queues, but not
> all skbs sent by the peer go through it. 47e550e0105b ("veth: refine
> napi usage") [1] added a check in veth_xmit() to avoid the GRO
> overhead. For skbs that GRO is unlikely to aggregate, the check skips
> the NAPI and uses the backlog of the sending CPU. With GRO enabled on
> veth1, the check on veth0 picks the path as follows:

We are wrapping up 7.5, please repost after the merge window
-- 
pw-bot: cr
