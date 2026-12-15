Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298859;
	b=ArRR9HAmabDxgFg4dq/hPiPzrbmQ390fEiJLED9UmxajvvhHl7SeyW0ZUERemLfxf+G5
	 dL4X+Opgk1BYheqPeNJebkX9QXZkwZZIAnJMl4Mtf+2GBi0KktDULfh+ko2XWOxahbzQD
	 fq7N8CeZk71fZWLYgrz4+cwlYwXhoq3CChUS6CG/KxISUn8HWzIIzyQbst3DxwwuAGLPR
	 5Sbe2le2v2OZ1EBs0NYM4OvF+wWycUmcVTcLqm7EU5ptDN1YD0UHU3rbPoBFM0R80YaKD
	 5qZVAPEsCK3uLfclkdwbrlMa89KokbjJaBSK+3EnIyDfONhcSSurD1Ieu1pUsDuajaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298859;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hSfIhUjriCAZQs65llhHrK49kDbpfCJqreH8AesSHYE=;
	b=iQIKqz1Nf5Ke8ed0m2AN43eRnv4jrNK5XYETMMlNmjbO4uJ1oYWwNMPwc6jVY7FM2eN0
	 paAuoskmqy039adrC4eqzGCMjNYGiiiPFDVSaw54cOH9GO+y0n6ccIZ3YeqHJTraMSJET
	 gt3bLzTOP7t5okJAoRORfDjLj2UUUsgZIz4ISjk7lo7fsOrt7SoFmKQ0mSxxBQ3mGrUew
	 9Hw5vUkZVrDXqhz7ptZBjJ9XCYzAOpx09XH0dXeuPDtFsmHLq78VKxR62Faxky82f/6q5
	 ZDqCmZt/V0MUNZ2zprYkl1jzn1YONwhqU1KWUIV0L+tUMJTy8/w7IL3+qywMOWkCqgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DSIPTaNg;
	arc=none smtp.remote-ip=95.215.58.131
Received: from mta1.migadu.com (out-131.mta1.migadu.com [95.215.58.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012E0606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 01:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DSIPTaNg
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zyFaK8xohfdV+7nJD78jeCfdq/EPYjNPuUvky1OdlQ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797298856; v=1; x=1797903656;
 b=DSIPTaNgU77qNVmSDtWMU1ILlaLObhFVh4V3elZBeT9F9OjABlGUdc69ihm7Tm3b57lSAuqo
 a4GRK3FQWn5IHSzyT2LtLBWb+sFPlxDi5QBZ8yhRQPeVTjWjXR3IQ+hDs2ou5ndckjnLhwamI4F
 MjYn7GYWjOuQZFaKfsm2CSrY=
X-Envelope-To: bpf@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 9752e7cafd87f074;
	Tue, 15 Dec 2026 01:40:55 +0000
X-Mizu-Trace-ID: 9752e7cafd87f074
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:40:37 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>, Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>, netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v3 1/5] skbuff: add skb_clear_encap()
Message-ID: <ayCalWkagOazLLe9@fedora>
References: <cover.1797260836.git.kyuwoncho18@gmail.com>
 <ff5d1c5c2cde5e1296dbdf2afeb02c4bc127b284.1797260836.git.kyuwoncho18@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ff5d1c5c2cde5e1296dbdf2afeb02c4bc127b284.1797260836.git.kyuwoncho18@gmail.com>

Hi Kyuwon,
On Tue, Dec 15, 2026 at 01:12:58AM +0900, Kyuwon Cho wrote:
> Several paths clear skb->encapsulation when an outer header stops
> owning the inner-header record.  Clearing only that bit leaves the
> protocol union and encapsulation checksum state behind.  In particular,
> MPLS uses inner_protocol without checking skb->encapsulation.
> 
> Add skb_clear_encap() to invalidate the state as one operation.  Clear
> inner_protocol, which also clears the overlaid inner_ipproto, reset its
> type discriminator, and clear encap_hdr_csum with the encapsulation bit.
> Use the helper when skb carving invalidates all header records.
> 
> Leave the inner header offsets untouched in the helper.  A decapsulation
> can expose a remaining nested encapsulation whose GRO metadata is still
> valid, as with the Geneve GRO hint.  Those offsets cannot be reconstructed
> generically.  The cleared protocol and encapsulation fields keep them
> inactive; callers such as skb carving that destroy the referenced bytes
> must continue to zero the offsets themselves.
> 
> Suggested-by: Ilya Maximets <i.maximets@ovn.org>
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> ---
>  include/linux/skbuff.h | 8 ++++++++
>  net/core/skbuff.c      | 3 +--
>  2 files changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index cf6a8e64b403..c5c7e5e8cb71 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -2985,6 +2985,14 @@ static inline void skb_reset_inner_headers(struct sk_buff *skb)
>  	skb->inner_transport_header = skb->transport_header;
>  }
>  
> +static inline void skb_clear_encap(struct sk_buff *skb)
> +{
> +	skb->encapsulation = 0;
> +	skb->encap_hdr_csum = 0;
> +	skb->inner_protocol = 0;
> +	skb->inner_protocol_type = ENCAP_TYPE_ETHER;

The name is skb_clear_encap, but we also set the inner_protocol_type to
ENCAP_TYPE_ETHER blindly. Is there any possibility that the
inner_protocol_type is ENCAP_TYPE_IPPROTO?

Thanks
Hangbin
