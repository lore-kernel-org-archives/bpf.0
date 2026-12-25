Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217683;
	b=Ui3lRgwbBeyEZHXj81scUjeoHrQZiJY1mJbKs7w4Cgh9uzq2aoqgAfSzv2orpNcI+Zqk
	 tpFzg4JGw4XmVUWDyIeDAij68JXYA//+dpa36gRL1zN1mWCkajr9sSLi+7Kp/3IwAsMTl
	 9eWxzqHXMP4gJjM6s3/wzgzslE3lvxch8O6NZzpFHFyv12sdX8sCazGBW3VXMyXCbb2pN
	 jOcJrVxmZFsXFqQ9ng7K6+bl7ankpYEb5yMVgMAqMibSKF/PCp7aB1FwWwz7QQlmDCiwv
	 9u9nQ8cy6wLQQJqgHmA3L/cqYNNdrH0NtUd5QamOeMjoYHblHYRLulBG2SBrmWwCiuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4TVoTd+qgVisbzSwhlFw92//L9G0BcyhSpk7zdz40hc=;
	b=TKQXPkJRXkv5pTh6ZjP3PhvceeRCcLfOC4k4BAp7zqe+QJF4gWjEhOtGpFDiCDIFXIXQ
	 7LsKxAT6Hk00RN8We9aHkCOeHiGmKiZrnfYRlK12jF7bhsAkcznsAoUe21R/0CrwpI/tS
	 ku0MGINOsfnc71sd9mkhykRxa5YThCXbovdgTMiQH8OozwcFlBF3AI4x6cBLlddILpoEa
	 0SGY++hV1vv0lLNjYiK362/Ah7kvGowp0Z0pYH+BIYTkq9uuoomtjIpvFQe4KrxVsG02x
	 mfGBe4UX1DrOo1XVvkJoD5p3PPh58oQOekm163tEwtQCFN2EgqcYu2pTyyKqPm09m/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WNThsC1i;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44572606A322
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 16:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44572606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WNThsC1i
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so687979385a.3
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 08:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798217681; x=1798822481; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4TVoTd+qgVisbzSwhlFw92//L9G0BcyhSpk7zdz40hc=;
        b=WNThsC1i3g8gQxxYlwsxFltIkWOuaBRV55GnTq9MH7mQEIxuSPkWwFuD3Summw6y49
         Hofdn3+lNCCjrkZsgsN5Xy0hPBgf6b9J/NVVok2fMnLnQh8dbZMgR11R6/bYVe1nBiQH
         J8xQ/uc6XG4+4OZJ+F6Vsz+95oiAEBniSqbO2lqWCtYfQngpbXH9MVRO20unfdAVoln0
         QYfV0KtR7IYeAzHABn/FrjH1WBG+t9vgCHkI8kx+OBsszl1pN8aL9jXOnuaI+CQJsF+9
         1RU9PZYX0hxpzbJHo0EoTbQUG+MudKXMmfREJaOh7iJ29buCVrAuzPpw/u72hhqKVYj3
         N5Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217681; x=1798822481;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TVoTd+qgVisbzSwhlFw92//L9G0BcyhSpk7zdz40hc=;
        b=aerCAKLaGgWbpb7J83hWT5qXbFrS441Dcer9IM2AE8/aSe9yECnvJypKSk7fZbsrzC
         TF2AMOrRaJ7iLsl2XsWQQXRmyt8xeb1iHCcjr1b7m2VBkwJnUV0smluwpInayJqFtlp7
         eliww7Wn5X1X+T1M0WrnRz/LhXcGr6FIX5MZT2WS1xHOewf7m0PGdkRZSpf7p6n0h597
         W3zcqVn4gCB7cpHPDOs8ZjgIgLsHKL7QpYEaNV9A2+6V0+o2dstxz8I3mlS93BXU0OUj
         xVwbfMXA4VOuY0BM30bfNyEelWXvroqVMMR6lLLbOJ5kP4YXXrsE+v0SNJQq1Vnhc/0p
         YJ4g==
X-Forwarded-Encrypted: i=1; AL+hErHPZp8pJoYcInHyICLFo1tyPZAKxez/o5uMkXhuloQb4xXUXCn+XcjOdQfgDdw1ezSmWzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDcbxJviTrF39eAgVsceK9eGAbVp04eXspN28whMSpp41A3yTX
	yDS8ba0e7N2nUVHCcou4BWnsvrHzOXy0eIuzEHl7PTxadm7//BnZJEzFwXSH1CZ0T/fK+6hl6uy
	/HZ0y0oJ3Tw==
X-Received: from qknrb10.prod.google.com ([2002:a05:620a:8d0a:b0:94b:302:f222])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:31a2:b0:955:7112:6f6
 with SMTP id af79cd13be357-9562c0009e5mr2190473385a.81.1798217680840; Fri, 25
 Dec 2026 08:54:40 -0800 (PST)
Date: Fri, 25 Dec 2026 11:54:39 -0500
In-Reply-To: <20261223212209.39051-1-juanagusnicco@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com>
Message-ID: <willemb.3230431235903@google.com>
Subject: Re: [PATCH net] net: drop wrong family routes to fix 43 type
 confusions in 14 subsystems
From: Willem de Bruijn <willemb@google.com>
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Pablo Neira Ayuso <pablo@netfilter.org>, 
	Florian Westphal <fw@strlen.de>, Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, 
	Ilya Maximets <i.maximets@ovn.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: Simon Horman <horms@kernel.org>, Phil Sutter <phil@nwl.cc>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	bridge@lists.linux.dev, bpf@vger.kernel.org, dev@openvswitch.org, 
	Sabrina Dubroca <sd@queasysnail.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Content-Type: text/plain; charset="utf-8"

Juan Agustin Niccolini wrote:
> A packet can carry a route of the other IP family, because code that sets
> the packet's type does not drop the route it already has.
> 
> 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> and ovpn.
> 
> I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> kernel BUG [1]. An unprivileged user can reach 36 of them through a
> user namespace. There are both reads and writes.
> 
> Fix this by dropping a route whose family does not match the packet's
> type. Do it once for every received packet, in __netif_receive_skb_core(),
> and wherever the type changes on a path that can send the packet without
> going through there.
> 
> Link: https://github.com/agusnicco/very-confused [1]
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

This combines a lot of code in a single fix.

Can it be split up, a patch per root cause.

> Cc: stable@vger.kernel.org
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>

> @@ -6299,6 +6300,9 @@ another_round:
>  
>  	__this_cpu_inc(softnet_data.processed);
>  
> +	/* A device may have changed the type of a packet that has a route */
> +	skb_dst_drop_wrong_family(skb);
> +
>  	if (static_branch_unlikely(&generic_xdp_needed_key)) {
>  		int ret2;
>  

This patch introduces checks in the hot path. It is preferable to detect
and address issues at the root. I think the patch includes a few of those
already, such as in OVS.

Additionally, the current checks only detect type confusion when the L3
protocol switches between IPv4 and IPv6, which is a subset of the class
of bugs of stale routes.

