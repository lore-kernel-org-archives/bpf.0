Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974702;
	b=ObrrGt6X9KMdWeIQ8QRWyj99ByS4x7mho6qiuX4jrU9w9bqYxI82+SrSJg1hZV/1JW+3
	 ZsHyQn/qmc8Kdv5a7ss9oiiiTmsd3mI5ghtyiLw9VTEYN/DspMzxdAzlZePTXa4RxoDyh
	 r4SiWen/6M+k0rH2Rvug1o1JjPhPWeGlwn2pnXxJbHOaVB/0qwQPlyKb01rIYu+ios6ai
	 aE5y0COKXP8uTz+nG/ZJHnaH/PkL+yofSqJIAwse8JuCZDdeoQI/yqmWC4Zm3imkLuXRQ
	 xF0Udn37VLbrZUYAzZDFI15T1WQO9jwptllUnXuRhg70zGD36eL/dnb0iXWqBNTOZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974702;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XrBri0ld6L6q/k8omY5/wpIeIw2TY/1nRGXpHIKh9dI=;
	b=4j4kRpEojzIG0urZvGXw0UgEA/sNl1qAfMOkpKaZrB8Pg4nK5sEe2wFjrC+MsWl9EWBP
	 tdRAVbGdvbWjp8eaT74hYsbKN0dKkIrPGfJWJJ/wk3UT86sv8rmMx6f+IrewMaK3RBde7
	 8lZkz1a4LBCR39br8HPL2jBCqUGXWIK9zj4YM+XA2ysDo9tR95RPVhkuBT9/E8qzyDw9w
	 QUFOuyE0SuovgIba7j4H2rgsdJyyA7Owwh8NRA93fr7iOxA0aolS8ih/2VX/bEty4YcEH
	 vKlax9AaEQZJ7Hhj3eUhf4t1K3vs11BzzlpVRyafIPEioeGoQ+y7hvYXsbVlOOgXHRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgpbBxfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5D7606A31A;
	Tue, 22 Dec 2026 21:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgpbBxfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7837F1F000DA;
	Tue, 22 Dec 2026 21:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974702;
	bh=XrBri0ld6L6q/k8omY5/wpIeIw2TY/1nRGXpHIKh9dI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QgpbBxfaA/7UxEQi3QackX7MgoEZXL6LgompPANQvscjvIu81HFowEBQ4UiXmF76U
	 R4YzS5ZYG0hNHeu/4+EVtOZoEjweeArvpwzrsyFoyTU5jJBQECTJfIXGn1O447oF/i
	 ENeAo4SUUj5P9r02iarmRiAkooyQoHIaJzaJiPMXOhJFPJ776WGucwkbR1MBqKQY3G
	 lK3LoEphn/ReZMPlg9ZVnfe6gLlwJlvsjQyGgLdgJRTyVcNn0oBb1gZtzlG11d2MKO
	 Miws9771IbDox+HurIUhkqF36Oc7zrKFQkzZf4EjnPboLv90eJzLQOJGTgKHKQt3cW
	 J+mTp6so0vCdw==
Date: Tue, 22 Dec 2026 13:25:00 -0800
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
Subject: Re: [PATCH net v4 2/9] net: gro: reset unreadable and pp_recycle in
 napi_reuse_skb
Message-ID: <20261222132500.76af2063@kernel.org>
In-Reply-To: <85ad88a0c9f2e6d81326abe15c749d9153645b9a.1797037761.git.tavip@google.com>
References: <cover.1797037761.git.tavip@google.com>
	<85ad88a0c9f2e6d81326abe15c749d9153645b9a.1797037761.git.tavip@google.com>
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

On Sat, 12 Dec 2026 02:29:09 +0000 Octavian Purdila wrote:
> Leaving skb->pp_recycle set across reuse leaks stale recycling state
> onto subsequent non-page_pool packets, causing skb_gro_receive() to
> refuse GRO merges due to mismatched flags or recycling a non-page_pool
> skb. In addition, if skb->head is page_pool-backed with skb->head_frag
> set (for instance via tun IFF_NAPI_FRAGS with generic XDP
> skb_pp_cow_data()), clearing pp_recycle without freeing the skb would
> later release the page_pool page through the buddy allocator.

XDP support in tun is one of the top bad ideas :/
I think tun should not be swapping the NAPI's skb behind it's back.
