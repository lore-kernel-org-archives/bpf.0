Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890068;
	b=quqK1vKTw3ZUEmGjRE5Mqo5wOWk59IVAKaZ7vZ90n5ebAVJylYvRKxynPoBfXXUp5f+f
	 AJEZ2yvt8eFQGNfF6HlxXcQodEEcVlOsUSjYcxqpg2Fz3nqds+Z0efaz30CE9pfjCVAzd
	 4QXrM+KreTVtIY0SSDAOeThE4YaVrfFKfSNq3IvLKzq91XEXbF9CAheQbUU8+NPbIaLeY
	 fhll/UfJ4H/PHf4lZSQolt+E4qMtlCRMRSV3tGrfndtrCaz4xJ6/gzAR2Ym8PdQBkLIJJ
	 Z9k4m1MoAgXH+drMpvJr7AECXVhBOgITDxkDZc5/X+6IXlo6nYlJGYBtQO/53obQtWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qxILVc2eQM0fEIjQFmGWnh2G9wscKbyn81xQgE71RB8=;
	b=QbfXDA+33Ma0O/YawFLl+PU2D48FQisRmknrkIIlNMJp1li9NxAiQkwKxBqkgG+FmJLv
	 dn7F6+tdCTm+WBT6wn/cvAdI1QNVsQZEkDaJvdGQd8TrRuhfz0k80Wfb2uzbmD+eml4FS
	 ESy9xFAtkcqbW3QYte4Jef8iVhzERn4haqiY7xKk4OVJF370JFxtUIHq/7NueBrnHU4Dq
	 u+hKMIrl6t+cDTZe5KgqR/hIjp+jY7vU8pZiqQxMKpiE+okmgXxzEk0zq1D3jjNX4ys3Q
	 OB31mq5d9laDkm0vyJNqTqArlf3LW0qx9p3+OYy7YkaEaO+RDuUkoOnMtWqXv0Sg+XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mlcuoy5r;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD24E606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD24E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mlcuoy5r
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so892843eec.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 00:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890067; x=1797494867; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qxILVc2eQM0fEIjQFmGWnh2G9wscKbyn81xQgE71RB8=;
        b=Mlcuoy5rzLTGiLg0VV/JqNP60M5Q2hGqqYDtGSMGuDNd86W0JthZInC/BG9B+0Nuwv
         e+pbNOLRDKKWcDp9eMoQ/IpHROt9Vjl3s/8J9oO2Anpg6ww7PWYVWQ7+iC2qUkqgf99l
         4v03ChW6OUjqBEIwWK5w+HMjh2jmuLp9NDdus7EIaw+T8sg6o/JCy1WA1HjkY07m7zvB
         B9t8jgSlh+LlIIOkhrsuyAcyTGuPTFBIYRo9YIBP/vH04xO6DSME3xslV2dE2yhaRAxW
         PAsa1sLGmWgWcXgXIuoiS9yoc+avdD8BjHCnBhInZdDTJ6GLKD3I4KVSZCPjbrS7rtr6
         fFDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890067; x=1797494867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxILVc2eQM0fEIjQFmGWnh2G9wscKbyn81xQgE71RB8=;
        b=j9/bADBFXlkazWncWahY4pQH0u612LgS9Czx6AWpBGIVho28ufmw//wk4F69iC6bc9
         v0jg4GmFq3kD4udmP/cD/ikVKMv0L3PX8UiJPOcd5Faq2WO0f6MG40jr0qtMZd4xIxnW
         hJkA9Ye6vswh+XvyiWbuQfyC+Ru5BXX4sjJ3MkWDcbG2T8Tq+/s0uAtcdsHWQpVvE5BA
         x6PCN9VCzlsLAb9HoyKkMIwpvfO5sCfYtKmEzen1dom60oZPFDi5Y0kgEuOyVoax1rtS
         AQesFuSLwVCELuEH7kiDAWknw4YFBtH2TCu5Tc3ueFRhqlB2OLdGfbJ2yLUtEEOBeSmA
         L9dQ==
X-Forwarded-Encrypted: i=1; AL+hErGgn7KhKkC7mtKm6BcWp/ScSBVnxekEBck3xOClYihyym5DHRwPABLkyxdxvhiSbQRaUGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx+zmdOA+5mj16OfR8zubzgBViQjo7ji+afgYk/VgxeUoK1sX7
	8IaTnVbNvHzFcccmJ5v8nQss5CQuYoIs6ayYEdFmL3Gx+p5/03BikzUK
X-Gm-Gg: AZFdTZfFFWdNitPR5QNndyjPTMMBN2Bt1vRhZrYAa/pgXkZNNlFe5PRZFXG8h0aDCuF
	lhiwJVApk89Nz1U7dJFj79klIy8k4ntpTNNKuhopwdVp9Moa7tOzbZqGz4kh1Oq0Otc6PL147wR
	GWQ09IN0LbrZTN/oUX29rElQay0HjZH8exGchfne63PhWRwZO9WheBg0F0BSYNlwdO8nMH/W1Yu
	S5DmZwBumsl2zrw7SluJGiFpgFdS836xr6o0CcDbcX+7AfPyUMNtX0r8nAC3HsRljE8ZFt2EJeC
	lagfzfqk/Q5CjVJu250VJit2omiNV7aKzQ5M2s9NclVy7nUy0wFj07BdO4N4tX69PZ2a5j8s4Ry
	rrOx2n04TweAWAgWMH2Ia4pgZPwgbQLibltGZLlFERcftoXLsgS7VZcDry2nAeug3Td2SSU3XgB
	eeo3EgiXl6g/V6LVgka9WqeWevZO49BAkLdAYPvtr1RlCSOXEvS33FT75F+UTl7UbKYc5epA34V
	zxi+AygO8bMB4kMVmLjXie0Gs/bemwhPAfDrSIXDkIiJvUuk9Cu4chC+nZCqbVRLr0MlGRsYnem
	WxVmIT8cRMGpddlpr0NkhGQsFBebPWRGV+1AhaTGzHXriiOEU48=
X-Received: by 2002:a05:693c:40d9:b0:386:e392:5031 with SMTP id 5a478bee46e88-389bc344728mr5826863eec.14.1796890066697;
        Thu, 10 Dec 2026 00:07:46 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:6a::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm17637799eec.7.2026.12.10.00.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:07:46 -0800 (PST)
Date: Thu, 10 Dec 2026 00:07:44 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kaiyuan Zhang <kaiyuanz@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH net v3 7/8] net: kunit: test unreadable net_iov GRO
 handling
Message-ID: <axpd0OnDTQTbFnul@gmail.com>
References: <cover.1796769075.git.tavip@google.com>
 <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>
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
In-Reply-To: <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>

On Wed, Dec 09, 2026 at 03:07:02AM +0000, Octavian Purdila wrote:
> Add KUnit regression tests in net_test covering unreadable net_iov skb
> handling in GRO:
> 
> - napi_frags_skb() header-pull failure frees the skb cleanly without
>   crashing, caching a dirty skb, or leaking net_iov references.
> - napi_reuse_skb() returns the same cached skb with unreadable and
>   pp_recycle cleared for non-page_pool heads, and immediately recycles
>   skbs whose linear head is backed by a page_pool page instead of
>   reusing them.
> - skb_gro_receive() and skb_gro_receive_list() reject merging skbs with
>   mismatched readability even when both carry pp_recycle.
> 
> Export skb_gro_receive() and skb_gro_receive_list() under
> EXPORT_SYMBOL_IF_KUNIT() so the tests build cleanly when
> CONFIG_NET_TEST=m.
> 
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/gro.c      |   3 +
>  net/core/net_test.c | 368 +++++++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 370 insertions(+), 1 deletion(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
