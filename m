Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605782;
	b=a62xRe628LkpKbZGrJwPCCuYrMZDjOPxe+CGJvO9pcylMkcF1Wjt1tUh7b3gmvdSjD9d
	 YppgQ/JfIufIbYeraMcGQknbX7LaI9sORO9nxyrvHk6o8TpsVAbZa7tQc3ysAUk6c4dgj
	 Lj8FHOiRy+fkUq5XxYcK+UIEc4Z0bG8DOAihrsOmjF9Ol50kHLeGkXjjhmkv4NMdbIT00
	 8OIByVBvgpiQwmftGTKj6d7CBaqbAmItxdOOQ79vBLWnddWUAE1i9RfstAPBlPhbl1b5Q
	 PjU5hu3vDK9KCW8GLX9fWUFLC+XLSqIkpf1B5Vjk1eHdDnltMkuhelDRNZquGuFjFQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605782;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nea7oAO9lIzsNRtaTQrsdrxnRpab0NLxaj1kjFOuBQk=;
	b=Zg2JGFGWkH85NE1JSWkbG7ndTnOj/6eOX0fePh8mi9P4BQ2/4e1FldEGR1THl7zn9sFs
	 rJFZOeE1CeBxX1tyE+ZaL0/E5SN0vt9+w0TQkbJwmXybiEHSUJOzTeP2Wh58sGmafC2gr
	 2j3Wy55oUsPxOxi4+XUoJe+cMLzPQO+CXqFB7ZB7qtE2xXvcJk3cZZ6DhR+sD3dbxIqnw
	 cOiUVch7LnvWYR45oh8JPzwIrIuxZ4AayH6MqcYQ0tsBCrPpA6YMOF4yKHjiaLfN4uiEX
	 qWKVkknuZHcdbs8i4NgZK6u+sPrFIMdjxAQveU7moexbkZn3167qfEdKC7ODuEKlarw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f39hYog/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46F0606A32E;
	Fri, 18 Dec 2026 14:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f39hYog/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227911F000DD;
	Fri, 18 Dec 2026 14:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605782;
	bh=nea7oAO9lIzsNRtaTQrsdrxnRpab0NLxaj1kjFOuBQk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=f39hYog/MyHG6fyk43sHJDfvOlTMpURhzk3Yrj6IbDi8oMOqsSYWprXlAO8LIMWBM
	 eEsog5VDRI+9x5vjxcYizSD4LCj0lFxv/H9DqVh1G/KE/ZHmDKH8hhKTTb0C/lU0/8
	 JPRPQofKrqGzx/NU+352SsFASjrUHa8zBfR/plkNXb52D80OWArZbuP+ztBcacHUJq
	 KHPQV1+Ux7d3/U8jPWHFbGRP//mOwYnUTTWka5U/u26cYxP9sltqVeLhN8nKP/5zLA
	 nSswId5DVSYaPcRh32tcfhd2N8Vvt3G0NpsazX/6fkdZXxrPtZ2N0OOqt2LUfrRrK8
	 PJjT664DnC82A==
Date: Fri, 18 Dec 2026 06:56:21 -0800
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
Message-ID: <20261218065621.3563cd1d@kernel.org>
In-Reply-To: <b8987c84-d702-497f-97f8-326fb75838cd@linux.dev>
References: <20261124142545.221584-1-jiayuan.chen@linux.dev>
	<20261217111856.2eb3638f@kernel.org>
	<b8987c84-d702-497f-97f8-326fb75838cd@linux.dev>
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

On Fri, 18 Dec 2026 11:31:45 +0800 Jiayuan Chen wrote:
> If we look at netif_receive_generic_xdp() as a whole, we'd probably
> need something like this (not sure if I'm missing other cases):
> 
> 	  if (skb->data - skb_mac_header(skb) != ETH_HLEN) {
> 			  if (skb->pkt_type == PACKET_LOOPBACK)
> 					  return XDP_PASS;
> 			  goto do_drop;
> 	  }

This LGTM FWIW
