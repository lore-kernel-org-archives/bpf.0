Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652147;
	b=NsShqLaQa9OIfZacXXQyBxH0vJBXymjmrowLFQx9NpNx+XLINV9BlRcNnMfEr7Jl6tS0
	 MKpGjjVZZQjbngw4jLjoLKtNJP4jrvfvHpew9c1daauKlRhgyuXEgpiFLAmwE5jw4f85b
	 ArUjsgTmkLzUTCGYxm86WTjp+ONqar/Hawtp8KflfRTuzz/QGIx1/o1XwdBQwq4KXrb+E
	 w9EUbOM1jgtoDvHJ09LgC+10qQ7Bz6X4suBYHm+jbBR7GTTOXCO8lU3LGcR52HdxOZtrl
	 Npy1OliDUhmvXXefvcrzdcw9d6A7MbRBK8xWRi/Wgd9a4ylnilcGAyR3YBiEfi2pb3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
	b=2L2YjIOG/Le2MbBVVzaLemIQaaeHQMhBWXEk5TVkVfZ7EYQ3/slVWxQVprlu9t1WcOFm
	 k2dS6K46gbFu46RswXVjExecQayAA34TzMsobMM3JnnWoeIkZcBYU1SRMwix4nXMc/faz
	 eyQ6YXS55GQNoDLeMMGxxa/9qJcwkBsbKo9ifxXR5pJ/QRvTZGa5AG/i5zCWq4Wwf06Zy
	 zKU+IJ7hy46l8bWs5O7W2JBxBTx6EK7bVG1plQ9T0ycLZKMiM+6/2y1YlsmMH2UIGDrKi
	 JudB9oFrrO/7Et6p4y5LBbZBZM5Q2QZLaVltmdeBlyFWFuNslxMdW7Gt31MEvPnKEUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ci5r7hbh;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D19606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 17:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ci5r7hbh
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56077245121so121504171cf.3
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 09:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798652146; x=1799256946; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
        b=Ci5r7hbhOacZFipkSH29VFNhr2PxsXv9FqSGj81herwIjnzZVyco/6gW2lt8T3vdft
         +pwbrUATJ52OWhfQlnqqR84IDyfkSUT2L7+celS7oWRDmgBMTCQKGMzoE/StF/YmHpkB
         k2WVlpwoqOmBME33LT/dxi1EMk2YTLlYIHFnb4KZtsBRd/nWd718GtvE3H/eudNCbzHj
         1Z+zJFnpsPki+GCURb0QyfE7+4TKlxZPQ8IwPmB1EPUaSXgXWgZqqN76pKM3awh/I8cm
         BW0U/4Wj0eYv9yDioK5Ly3micu0OEQ5teKiqTm7xVNfleJnNP1YjiJvfumv6APjGhUAl
         hgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652146; x=1799256946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
        b=W1+/tIuHOZB8sEG8KQyLEAH8JF3TOlEVBs4/XVG7k+8BYjKa2sWfQyAZS4ycgPSr+l
         HmX/fKexVc+wHIzMDzg2JmUCt0l6tgKPnETG65wPvI+61XJkitGNB30J70Erg6AQZjwV
         OgmE9am9Zy/lLcPnRFt4+uQ1+yRwbhm2HCOAs2Sgim/a82E8gaFE5YeoCoI1XWFQnw30
         hg7232swsTxOvYWbs3/MkDM0gc7S21sbbbgfsG2gQIgJAPGBKWvZ3aAGETUiYnnZXpZI
         Y/olOoB5Zxe8v5fL23X0MJG0MCFLycUvDdEr4/c2p45LS7BP8M960S0Ao7VZjYbE9LXf
         0I2Q==
X-Forwarded-Encrypted: i=1; AL+hErE0Ripm78xUhYreM6ML1ttssnuoAEndGujjioh3ZXtgMOVtnM/mhlnZXsqCN8gBkNHh5wk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFELLx8gCjo1YdwHOpUqEohZJCD2v72b1hakl6MIBE5ABf/aVyg
	d+jeulueSuWlM+NufY0Gr+JP5F6iAvBdNjjCWJwoY9TCRIOPg250mpIFg0WUltwKAZ7yNEEWLH3
	d/v7P9IzLtw==
X-Received: from qtcoz4-n1.prod.google.com ([2002:a05:622a:e3c4:10b0:560:7838:9dff])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1649:b0:560:70d0:99a0
 with SMTP id d75a77b69052e-5608f4d7a0bmr459106671cf.36.1798652146013; Wed, 30
 Dec 2026 09:35:46 -0800 (PST)
Date: Wed, 30 Dec 2026 12:35:45 -0500
In-Reply-To: <20261222143944.586571-1-a879650736@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222143944.586571-1-a879650736@gmail.com>
Message-ID: <willemb.1237da85d9cf9@google.com>
Subject: Re: [PATCH net v4] udp: gso: preserve outer pseudo-header checksum
 for non-partial GSO segments
From: Willem de Bruijn <willemb@google.com>
To: SiyunaSun <a879650736@gmail.com>, netdev@vger.kernel.org
Cc: alexanderduyck@fb.com, bpf@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, Siyuan Sun <a879650736@gmail.com>, edumazet@kernel.org, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	stable@vger.kernel.org, steffen.klassert@secunet.com, 
	alice.kernel@fastmail.im
Content-Type: text/plain; charset="utf-8"

SiyunaSun wrote:
> From: Siyuan Sun <a879650736@gmail.com>
> 
> When forwarding TCP traffic over Geneve through a bond, a second round
> of software segmentation can produce packets with incorrect outer UDP
> checksums. The receiver drops these packets.
> 
> skb_segment() can return a UDP tunnel child that remains GSO without
> SKB_GSO_PARTIAL. If the inner checksum is CHECKSUM_PARTIAL,
> __skb_udp_tunnel_segment() calls gso_make_checksum() and overwrites
> uh->check. Non-partial GSO segments need the pseudo-header sum in this
> field for a later software segmentation pass or hardware UDP tunnel GSO.
> 
> Keep the pseudo-header sum on such segments. Continue calculating the
> checksum for non-GSO and partial GSO segments.
> 
> Add a veth/bond/Geneve forwarding selftest that exercises the two-pass
> software segmentation path for IPv4 and IPv6. Disable TX checksum
> offload on the bond slave so that the receiver checks the outer UDP
> checksum in both cases.
> 
> Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
> Cc: stable@vger.kernel.org
> Cc: steffen.klassert@secunet.com
> Cc: alice.kernel@fastmail.im
> Assisted-by: OpenAI Codex <noreply@openai.com>
> Signed-off-by: Siyuan Sun <a879650736@gmail.com>
> 

The fix LGTM, but please resubmit as a series with the selftest in a
separate patch. That should not be backported to stable. (see also
maintainer-netdev.rst).

pw-bot: cr
