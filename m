Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986767;
	b=fvWETqd1bmd40xGYDS0v0k6fO7jAcRRZMw3AGcKqIOL1OyqIcLrLbnJAGV/J0ORBbC0P
	 ZuYX2qzfeUV0gsxl1ouZywNHWyWkv/OelQpbCgTh8VTPlgHuXbBuSNhBaIkTchNauF/Wk
	 eAJJBKrloParFNxGE87rxmrkLNjo3Wxf0rvF5a6hlE994GBMsIzkI2gO2oQPkGBveqSnq
	 6zTcOxXymrjBe7A/5AsSb5FdDP2Xuc0uulybKP7fnqLQv0c+kjbTfepHFyhHPYZp/UlM8
	 7qJ6BlgMCUF4+S9U+4i/hCA28HIIwy2xMgRjjSacPbzzo7Z/912lokaXOVzm4WtyxJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986767;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EtES4yeVHa5g7HJM85yfaDJUqWs3muMgNSku7WpdTXg=;
	b=N5PqvMgbrD+8GrFlQDcCZ71RM/rR3tJ9ltnW14W2CzkgcisCZiwih6HnMSYVYkLxO4Xq
	 U0ACgvdIFuMmqLxeAHZT1NYVS9vzLheh0nj13bMgjwo4plCs8BUwzbljn/tQboEK5CQzo
	 V/HhRARAX5zSt8sKoV5YBnfDLYBpnjEOUzyeZkzku1dpbEOLIj8HdkKE7NjQ7g7gmIHlu
	 pA6zQHKVum+T9LVx2cgPhUfuG1ocyqH9fETDtauFMTWReN+f02P8WYFeNmrbrbLJyKUSB
	 BJKJKwmV2EsyQoly6aBwjT+CQjdrWurAMUiQo50v5FuvKgBwpJwNKo3L/xXh8Rp72FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPbXX943;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF82606A336;
	Wed, 23 Dec 2026 00:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPbXX943
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7079E1F000D9;
	Wed, 23 Dec 2026 00:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986767;
	bh=EtES4yeVHa5g7HJM85yfaDJUqWs3muMgNSku7WpdTXg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HPbXX943jczOrp+Stmqeb/GCf78420nfynfQvhq1E4Bwhq+65KKGpzzOFkVVzWlgm
	 ZJj71NWXw76DI+x8K5Xmr0Iy1GEmPtB4FXu9bNc7JktMMXns41qyVZ1iHukV/9YttY
	 xn7sdUKI2oejOm4pV5mu5Uk2PQ9FL7sIch+/B7pZJOZCw9E4C3fWiZ7Ykn59uq6Zx3
	 ZUan7/rybanVyhZhQc3S4NnMkG1+HCJHIxqbQm8lbsf3JgNxXaliaLz15jmsobK6ay
	 VYZJYk3oF4cWidGhKXgjYNx40XrhR4N8escDxyFSIJAK2KP0LcGLSGwsWce58VVf4Z
	 WWwkOWF6ubqHQ==
Date: Tue, 22 Dec 2026 16:46:05 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Slawomir Stepien <sst@poczta.fm>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard
 Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, bpf@vger.kernel.org,
 netdev@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>, Dudu Lu
 <phx0fer@gmail.com>, Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Tianyi Gao <tianyi@cloudflare.com>, Matt Fleming <mfleming@cloudflare.com>,
 Octavian Purdila <tavip@google.com>, Toke =?UTF-8?B?SMO4aWxhbmQtSsO4cmdl?=
 =?UTF-8?B?bnNlbg==?= <toke@redhat.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Andrii
 Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>,
 Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, Yonghong
 Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Kumar
 Kartikeya Dwivedi <memxor@gmail.com>, Emil Tsalapatis
 <emil@etsalapatis.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v10 0/6] xdp: fix page_pool leaks
Message-ID: <20261222164605.2ef81c31@kernel.org>
In-Reply-To: <20261215125616.908046-1-sst@poczta.fm>
References: <20261215125616.908046-1-sst@poczta.fm>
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

On Tue, 15 Dec 2026 13:56:10 +0100 Slawomir Stepien wrote:
> when an XDP program shrinks a frag away with bpf_xdp_adjust_tail(),
> bpf_xdp_shrink_data() frees it according to xdp->rxq->mem.type. Generic
> XDP and veth copy skbs into page_pool memory with skb_pp_cow_data(), but
> run the program with an rxq info that says MEM_TYPE_PAGE_SHARED, so a
> page_pool page is freed with page_frag_free(). syzbot reports it as
> "BUG: Bad page state ... page_pool leak", and it can end in a
> use-after-free.

No longer applies after the merge window convergence.
Please rebase and repost.
-- 
pw-bot: cr
