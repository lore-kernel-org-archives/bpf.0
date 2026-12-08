Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711753;
	b=EA4oIIiMFRz3WlEFGgtfFy0yyliqkEq2cuiAYzOIdenwaTPWZ+jYDKNpQez0XzoWh/RS
	 m9UeoTCdZ4S5q5UMixum59QQ+mapJD41XsY8A8AXejhJ9iluo+oQfkkq86KdiW4tBhyvu
	 MkiH8VULfYOYsloNPM5dxvembNFjvWjLrYLkVGrWUNvUPEd+GeG8O7x0Is+AmWfP6iAbb
	 Eyso/94kSkKRwX30tVxWKrYkJF2kDXmSkWUzN8IBYjL0Wvw/E15X2F2LS/5YjgzN6MCQp
	 feXmtk6j+zk1aXE/R/X2cL3LFl73NFh9xz2nr0qvN0RSM6fV4htVVH/tYwiMmvTsk1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=d2O8d0KaATHn6P/AniCWHggQ+eYERNBvmifOYNAHkGo=;
	b=rAdfYlyRceqeHH5PQy50x7xha7l0zJIV7O8qYThccu8dy2Kdg7+Ozb+l5zx7PAQUaT89
	 1FC1ymlUXzjJab1yZ4wuT0gikYOoU/ns/kF3ufwsHc3NO2rgo+6+hwqDcERDRqYaeEHUf
	 855zeRncV331901wPGYngkCw+2g5/Uv5QYxFKyn3edbwx1jf/5j3J3Lcntpf6tpKFyWSk
	 LDLEurC+z/o+SaaJbGjTkWqCtxRcN5Q+h132gXOZSCH1BtyM0TuSvkanJOV10NxKk71D0
	 9nVffNzc0+iNfitZE7Eqq62M6WFC1ZHF8wSfMSaNDIgobmU6NM7vdOLlJCXof7op+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaeVzFc5;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F21606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 06:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaeVzFc5
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so4133039eec.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 22:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711751; x=1797316551; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d2O8d0KaATHn6P/AniCWHggQ+eYERNBvmifOYNAHkGo=;
        b=BaeVzFc5txjx4Ujbn7T3aFoaZ7VJGzzwwvEIVbg3SPHJRHHtgz07ixcq93Xpph3mzP
         wczgVpO3/JYiLIhHNZL/z7dbrgzWpCKK1VbToPCxLwWtjx+yG7QGO1iIYzC/Ty0QD3zh
         f0qDnKnXD6t+EmVo06u16ZanvGy2hXCWHiEpZTHPEfy9uOrVsUP9fhr/q4Y6zqZW4wSK
         3vJopQ/RjtxGO+I3XCBnvRgOAKIVjdPmjg9JhRGY4VHyv6AAJBRSRkcsrodyBYlvcr42
         8q6f+VVvjpInGRq7kFQxV2Q7S/vbaXT0OCyf0b5FY26F6/ASatGJmEZZ6AvHRhifg/9p
         TDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711751; x=1797316551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2O8d0KaATHn6P/AniCWHggQ+eYERNBvmifOYNAHkGo=;
        b=jfxTvWatLr1ULSLE9jia9Lb44usdF0w+Apjg1EZUPolv+8t8kEDQTnkdbo4J3HiB7n
         cQq3aEssZDB9gV+Oho2A78WK92tbwDzR5VZqSPhw2tDd1XmMZTe6fuy6cmkhz8hycukE
         RejQsLAMY+sY9tWNacgMRuItSvtembiZDm09l8t38aZtE6GyeHTVTzQcVJ0dgj5aN+lt
         hcMF98BaE3isBJ5NwgCi4qiZ5vNsbXpoox7lbfESmTODzhglGPIN2YqtyuH9mvyN4WGC
         uFYeif60Q9iZJBR7lkJJYfxsEJFx61PNDC/dSUC9jf8014Qt9JDSss/79ISjjIg8arBg
         nI+w==
X-Forwarded-Encrypted: i=1; AL+hErG4GUU4WTw8zYhP6V0AoTBb1wSJwHUhmEu83gqJUPrUjWx1wqVU0EbbRbblK530LPImpFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYFYyaqCEAyfuI9JY0/SYZxA8kRwhQOcAQGiDzvc4wyrfNciNn
	qqzmenLlalPHldrRyS+ckSEWV8gEqGGWcqWf6TlQJ7S30nnV7bXnYSD2
X-Gm-Gg: AZFdTZf+kZs6xUTrHxSW2g4gbKcUjJIGz0gBjlBvquUMQ9/C/EVAYMVI0GBPT9bFFDv
	hkrDMRkYlfa6dz2lo7iUvMAWs2u6JuFY4jYA7VB+WbocWXT1bWQjIaeEg6T+jEWfCpnRa5omGBI
	EVBzjV1mRLYF4JJa1bjG/TUci5Hda99yVilNA7pi5V66D2LCuRxiTHKdAq75TTs59C/hZa6ylqp
	PViHsUQmjZWzwoDWijA+GgN+gwzczVbu/x3sZz3rGEN5U8dWqGfNEHfvpBh1UiiZ9d36sf8Q7M4
	72q+IFKj+jQ7CCcQ7smfwTHrQ4lajbCOoomR8cbJrJ8eH7xiE1vVcPM2myHmWOFTuvL6SieQimi
	PxswFnldQpDnIaZUWCpYLK4/bZGywJ7ggycrxKzRh2zl5Wn9pUS2zdg45W/ano/Z9RPgGVVAA2S
	enCJRi1VH7q4nuIa6xpHFtLFnEWmeo+BmJ6g13+cDYzuhtUBFwRv2X1CLYX8UJ6Y+UPJ/AZkRgI
	akSzMkg2VC7tiyGsZNeOrFHUp+VBTC8G5ofy1Gk/bGfrmodZjTKPPWNkdnqh0LCMNfHqFs4y3Wp
	m8jCzrTDaZAOw6TANK02j0BwQtaCS5njRvQwFZ5Yl+e7F3ITVg==
X-Received: by 2002:a05:693c:2d84:b0:386:b089:3520 with SMTP id 5a478bee46e88-38752199c64mr17933402eec.19.1796711751420;
        Mon, 07 Dec 2026 22:35:51 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm48752833eec.20.2026.12.07.22.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:35:51 -0800 (PST)
Date: Mon, 7 Dec 2026 22:35:48 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>,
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
Subject: Re: [PATCH net v2 3/8] net: gro: do not merge skbs with mismatched
 readability
Message-ID: <axelRKFi8hcKSurL@gmail.com>
References: <cover.1796673102.git.tavip@google.com>
 <b64deb25156a2895f689bea0361f88147888af52.1796673102.git.tavip@google.com>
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
In-Reply-To: <b64deb25156a2895f689bea0361f88147888af52.1796673102.git.tavip@google.com>

On Mon, Dec 07, 2026 at 08:08:39PM +0000, Octavian Purdila wrote:
> skb_gro_receive() checks p->pp_recycle != skb->pp_recycle before merging
> fragments or chaining skbs onto frag_list, but does not check whether
> skb_frags_readable(p) matches skb_frags_readable(skb). Likewise,
> skb_gro_receive_list() chains incoming skbs onto p's frag_list without
> checking readability parity.
> 
> If readable and unreadable page_pool-backed segments of the same flow
> enter GRO together (for example via gro_cells_receive() or a driver
> sharing a NAPI instance across queues), GRO can splice unreadable
> net_iov fragments directly into a readable head skb (leaving
> p->unreadable clear while p holds net_iov frags) or chain an unreadable
> skb onto a readable head's frag_list. Subsequent CPU reads or
> linearization of the merged skb then dereference NULL page pointers.
> 
> Reject GRO merges in skb_gro_receive() and skb_gro_receive_list() when
> skb_frags_readable(p) != skb_frags_readable(skb), matching the existing
> pp_recycle mismatch handling so callers flush the held flow in order.
> 
> This issue was identified during review of the unreadable net_iov fix
> series and verified with the accompanying net_test KUnit tests.
> 
> Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
> Suggested-by: Mina Almasry <almasrymina@google.com>
> Signed-off-by: Octavian Purdila <tavip@google.com>
> ---
>  net/core/gro.c | 6 ++++++
>  1 file changed, 6 insertions(+)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
