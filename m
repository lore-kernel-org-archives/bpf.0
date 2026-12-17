Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535137;
	b=U1903Z4sEB6f58vgAaiYmUJn3MTznj8APa7h8oTwq9XIrnOgqCl5d4sAApaXW6oKj2D6
	 iMArGKWYbPmFGL40z5iWQgsqzGhzO3tzbxJ+D7+OcSRDoVbVMFfcQQR8EmxSXYsR/CAHH
	 qDsPquO0pXkVidTRWRHJ5isynDf6Q2j9dc6GXrLFpdQn81lsbUw34FKvSnYXeq7pyGliX
	 xFx3V4s/Dqz4gguVmj366xupOLxM9A2DHh4+vLdv1jm4PQMSt4RJikMyEhEX3Ce40NMNS
	 3mlB3r4HmFm2lZcX7xLZn0L10xZ4zEa/Qib47ox7aRuUH6I9brozuwikB17b8UEuZvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535137;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fDrWKdn11/MjUuslMsuNL6hjKM/QwFFeeQgnXBaxBAc=;
	b=mtl0a/RqV+wHt1hK1TZtprqJFe4hRpPIgum55ncCF7yorfMDKBRRz27cYATRcjlvdFO5
	 3UoFmiUEOCHlwkCjYPjFINX/lQIWOraeWtdICL/aSxF8WnWP9ZGo4RiLgeU1xEU+HUXyK
	 S4O5Bu1NefYDD5hXg8bX+dbbs3CjyT2iLkUOsGtEhlhGQoUO7iV+1CrVC9pI/tKtzZBOc
	 jWOP6wh5aeJA0XFLgQ+VBQwPt25waJskYBy5unyWq/RlfUujPpcOtfYK67vRWwL8wy+Ib
	 EKlET6jKKsSZwy9IBrc8S/x2VuFX6iEMjVr3+fHFP25uznypB1qQongxNQxV+eMqNXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W28EYzY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29C7606A33F;
	Thu, 17 Dec 2026 19:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W28EYzY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 377371F000D9;
	Thu, 17 Dec 2026 19:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535137;
	bh=fDrWKdn11/MjUuslMsuNL6hjKM/QwFFeeQgnXBaxBAc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=W28EYzY1Au8EAjQzrYyUlLzaMNsHRBl49fBJF92IodkU0FeRd5BEXU3SZlPztMLXn
	 QCcgCzLmtR8qZWq8rz1mf4epehlgagMFi3wuPeWo3iQdzaH4W3zh7n5kLRqqGR0Rf/
	 DVfJLIYt+0AoVCE9ezJDh46gi62WoRCX/nRZG1/32E7cakp3ay+9pRweVKcsdVN4Ab
	 Appj8LB6Ed9NPoKCLRCuLMMbSqyDxXPxN/kYujQ3ApvxQI2bcTWdCnkm6rRfMBZZPR
	 pAOcoHyHDv4+Cz6CdAsUjaMAubFy2uwleyfbra6CrNR3KJyKEFSfAnOjj0YCpGiDq/
	 w50qdjZawwaIQ==
Date: Thu, 17 Dec 2026 11:18:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, Kenneth Lee <kennethbwlee@snu.ac.kr>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Kuniyuki
 Iwashima <kuniyu@google.com>, Wang Zhan <wang.zhan@smartx.com>, Martin
 Karsten <mkarsten@uwaterloo.ca>, bpf@vger.kernel.org
Subject: Re: [PATCH net v3] net: xdp: fix generic XDP on skbs without an
 Ethernet header
Message-ID: <20261217111856.2eb3638f@kernel.org>
In-Reply-To: <20261124142545.221584-1-jiayuan.chen@linux.dev>
References: <20261124142545.221584-1-jiayuan.chen@linux.dev>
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

On Tue, 24 Nov 2026 22:25:39 +0800 Jiayuan Chen wrote:
> @@ -5844,6 +5844,10 @@ static u32 netif_receive_generic_xdp(struct sk_buff **pskb,
>  	if (skb_is_redirected(skb))
>  		return XDP_PASS;
>  
> +	/* XDP is Ethernet only, skip skbs without an Ethernet header. */
> +	if (skb->data - skb_mac_header(skb) != ETH_HLEN)
> +		return XDP_PASS;

I'm sifting thru 16k emails after vacation so forgive me if I missed
context but shouldn't we fail closed and return XDP_DROP here?
