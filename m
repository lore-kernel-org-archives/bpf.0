Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814204;
	b=dU9jqoaaxSaJ7seF+uh/J4lRWZw75oyKt8W/wp2LudxKu+mrK43d7cc/u93H8JMzIbVS
	 Hr7WFhpVGsihCKFUD0f2jeQN+dg+dkw75bHRakC3t2zDXH0+A2UhxJUMhs8g5JP7K+IKf
	 cDn+ixB3rz1uKBXMeOKB9Kv8UyyC6ythxn9NRSvK5KrSFNvJjTsNCtEuP7uEM+IlIgbCs
	 nDqRaAM8WHBCrNMvUO786Sn5ZhAf/6TgMe91BNNnwbzi+zV0vgVZqUsbjH/d4o8bvWntA
	 tGVjwkLYv5nuPl1bplOdU4ucS3/nJASLW5p4ugTGPJkVnBXQ2ztFX+swB6hd2Td+OPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
	b=f31NTiIId108XoCEUkfEODLU8raXbDf7mxDi5m0uWibw3+eUH3TOOHJIecyo8lW3SZnA
	 ZtjhI4STnNMJkNhlI3o1M34TeRwQg4s6x3KuUFGZJMTSi8iE5FO5jQ8Su464YSf9UHlYL
	 BRMtYea4bwppFiomuBT1drbLdcz6h0hqswfiTrgnJvlFTtcmYwAPoz2GO59Po1NwhGBAk
	 9DVlhO/BD8uVj/HbubAPLv/8NAt/BGMfPftN3dq+DOvllSxNJse/BcwFchI6f8FRaA7IU
	 qE45ZKxqwf5B9cogbM9sjzullrS9UWhXA6Dp1QKal5VZfn1URIrKNuhorOwcoWJ33TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZheD6Ws;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52669606A32D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52669606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZheD6Ws
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso5041115e9.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 03:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814203; x=1797419003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
        b=MZheD6Wsoy+mK9YNSJ6HL7qlKbpwpRP8GR+HCukD0X3AXthmAwjW3L8WLH46ORX/nP
         fN0ohLr5QGCJpss0g2VKz7Q+623wuj6nDNwJq+p7DOCDyB5Rzogj3ldGsqeVj9OMm1D4
         bwoAJe5c430KTrcgSefOvcXx1deU48x3lEqeNKjy9alq/DSQNOtGPeAXZGqMoLFDG06K
         L68KZcXsy7m5D8NLclzsfvPxJAL2brQKXcOeB/Z0iAfxyrwaGGPOjV6VPuppeEb79xv/
         KEwQNMxeRDcFjskwLlNlwrFj16xwW4gl8KgPBXAbFQrXXFRrpI7iFX/unCKLCFllicbi
         moUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814203; x=1797419003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
        b=i3ZqLooi9glJY/8y6vI/j5lLqYVNOvMXdZB7IcN0UiutPus5JWi1Sb8rQs5NM5RZX3
         rwDKUGStMdYKJJg1QatTvSm7DIQSF9Cx2VDvSG1xkObr1fbTOVIOFrh1rt9GwOT0XgAb
         IF6hpyCvs/MiIP+T73XqyzDFKbFR9giq7r7Ae9bpaoLE7W4wo9ztGXfhKbWm4Jai04zJ
         QZo2b+exLxT+ov4H8NjsOC3pRi/vYyu/9xwf5EXalFCJ7oMcF1vAhAfd2LuIjAz5KDxh
         n2x98lHALM/PJU43/RBomrrSI3dS+7JOwYBhL5vTLSXiZbogBIZ3IxArGVZMikouhf8l
         etvQ==
X-Forwarded-Encrypted: i=1; AL+hErHCr0uo1XWt2y+aG9tkGEfS43tp5vfZ0TpLHxXMLozQcQM2P1mrb6F6moVv08nQe0/84T0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RFNvSVpsVP1HSOVCVxFuFGvjuL2UE/DXn4ZzQUQpnjzl8TTDE
	EMqWMuA4mS2RHfEZkWKt9RjzdCz+GtQVP5Oss9xE2lP9vNtQMeO37tNi
X-Gm-Gg: AZFdTZeEXYQBAH6dn6R7ttKXLWNTZASVvqGeSXvk5p0COBjTZd7Lrz3olmi9ni1Exie
	TD8P3k9qhbEvgyQeAlywbe4RCN1Uia8M6srDt/zQqYfZcf9npQ3J7G0Qs8p1HTwuW+haPSyewcr
	e7+jiX3Vu0GpPFWw8dXtmXMsmomc6fkHbmMOfgkfjYuOkBNgU7pHya4CXzUo9P3OJ6vdq9ol+zI
	JCccyCDaZ0O65ys+YKOC4zpbdbcRnMf21zjdjWoMNhy1Yf2GEe70a4a9gUAVQs9zimti0O/Cs2R
	9ET6x0SGT2zgXk9dOGZnLBzlHHu28sBjVlYQSz2qqU0v5zupr3dzwyMFIdJQkejj2pzMJ7RRnO2
	VlIcxGXicGffw3X8S72GnBxBTegymZUCRxNYcVE+YdTqamXW4vi/5G3hVgU/D46t3GFnOqUcNfA
	wAOoBmh4mBsn8JU7wHCotBWYFmjD7tvYYtC/pvSawKs1OYLuzPTUnEvXhMwpN7fzuhD5eSPmVWU
	7oLxgw0vRYisaE6zmBRplJ3W+Yp2Z+DOYw+PxJStskoI8k4qcC8fGRVQpeOL+DLwJ5SWVW/NLbf
	8lUIt4ktFH3COSeMxxCU4I8+4t7B0jl51OaRd0YnP+YxjHuoU31/fgfmCLLzDnWE
X-Received: by 2002:a05:600c:4f0c:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bc0ed14ab0mr53938515e9.11.1796814202471;
        Wed, 09 Dec 2026 03:03:22 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1768ddsm31660955e9.3.2026.12.09.03.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:03:22 -0800 (PST)
Date: Wed, 9 Dec 2026 11:03:20 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net-next v8 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261209110320.09c32dce@pumpkin>
In-Reply-To: <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
	<20261208190531.72492-5-simon.schippers@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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

On Tue,  8 Dec 2026 20:05:31 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
> ptr_ring to reduce TX drops") a qdisc on veth gets backpressure, but only
> once the 256-entry ptr_ring is full. Until then the ring is a dark buffer
> in front of the qdisc. Add BQL so the qdisc gets feedback much earlier.
> 
> BQL charges one unit per packet instead of skb->len, as veth takes about
> the same time per packet regardless of its size. On veth, the limit,
> limit_min, limit_max and inflight files in byte_queue_limits therefore
> count packets.

Why is that any different from making the 256 entry ring smaller?

Isn't it also likely that the packets will end up on a physical network?
In which case it probably makes sense to count the bytes.

If the BQL limit is configurable, then counting bytes would make it
have a similar range to other interfaces.

David
