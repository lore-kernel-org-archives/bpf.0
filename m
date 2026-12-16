Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385357;
	b=y2V1KKGrJ2iM8RygMpyjMtyQ1U2yRMbBv7dG1pEYjVWEJn3iGQ7V2G/zW9LeeMXpCO9J
	 ESwwbFGegJDAhw+yHRt/lhbCw51ARde7gdegU1i3ROqOV1s9NI9w/GOCPq1pVG4S7szB9
	 9vfLuweyDBpRUhtOqgv8A59mRgZ4CqCWKZ3L7rmqWdtYFKeE4rOt3e5nRB42g6uE3qJRn
	 bVsfk45t9ly/bT9kRkiWhtetEfEbqo6llxF7W1eiuabfLyC1VKz4NiaHYj8EcH55XKIZ2
	 vyZ2WZBxT+L9mkIKWtMpZv2mi6sfAaVcY27peMWyiLH/5RcOnjN7B8CDg7k4ITL9oxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=zVH3IecPjuLV+3npsf37oeynh/+xTyAgRIErlQcdMrc=;
	b=A+8eVeRXmVhUWBGXqCm+cmun9dKrLOxyVJMiv/4AGK8L0HxtNayJZRcOSl7ZydnAeGDV
	 RWGKbY1NHoCCcwgjmEMW7OO37BRAM4/rQZxPNMbzR6TPYfNLVlEdm9lun7uHGUhgpGCgk
	 zx1bmIQkhRqbd9Q0DjNd5mhAVikvSRmd+qPMFC+CPXk3romoMNJJTlrf4+Ljo4Sd8XUrK
	 9Wpri/EndWtSKwN1cNNTxL5A4U33IMIJkvPHrBVc8lf/9XOI5vi2FNAFxFrKOHMqo+9eG
	 tcjBddosX+Grnk8fnhYLYUitF4mAoFMpykL7Wly8xounfsgxJ6ffRIjr80Ecwv3GsKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abF8Zskw;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1C0606A68B
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1C0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abF8Zskw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a4e434818so770171eec.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385356; x=1797990156; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVH3IecPjuLV+3npsf37oeynh/+xTyAgRIErlQcdMrc=;
        b=abF8ZskwKlLOsf3ROfULO/80Dq9piT0HEKgyADyNoWaD3xNv58wa+Ez04GElkleWdZ
         a7oD25uAGta9nS5S4hOXPDJy67vvTFYIhrBZs31y5WxLMKWOktIyiz7yObLBUxr7eSHK
         czuJR+SurI0G+YPDr5F7NkYkEmx14yck15BFfbiEdJEJ2bF/ieJH6ukfLLnya3+NQ+z+
         dvr90DlwNZhKXekMV4KhOBjamLMZ4m/WsFgpYDM2hU+GOQ4ovdiHCt7IQmNavgL7XYtc
         2bc3kJn33zN7qY5rZyC2EkbNh2Wau4ylTYhRNwnWM4+I/s1j1a1VwPSvqXWENBu6kWbq
         4tVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385356; x=1797990156;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVH3IecPjuLV+3npsf37oeynh/+xTyAgRIErlQcdMrc=;
        b=HTfSfGxRfsG82qyee7wqZHXm9hlfdFOqD6ahX7aOQpC7TjrCK7eLHmgkQCBGu//OuO
         IO54w6ptK4q9AnFsztcFBI0GmjiyWjz6PSCyVliha8uU18+p1VuR9yfg6FDB6YZzxdL5
         JFmK7MQLmbhqHfYBIzHbaIrGy+3aBvEvLkzPQywnek+G7r/ZWlUPg+iQfIlbzq7UXmpX
         ROskrY+th8JXimZy94Pmqhaj85J7G17WIg9eEN2Zboap8KTE6Sk04OUBnvUrE0Dl5ruP
         HtcbgwYnP9HPjlAPqCCMtZglKV4hq1KWbJ9wIgxlh9AkHpiMU+IKa4uYR8tZICiYpuO8
         Aocw==
X-Forwarded-Encrypted: i=1; AL+hErHWqOEXv+/BwKuNgZpnrfhuZ/ZkEjtsLjsyCA6gyXbEVY+lrZMSQVz3/V91j5aeDO2+nho=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXZw3WRdae1cnUHEPIM6dE9mZIoxoXld+FcbN/H9nQ5jFYu7N5
	pe/C92WSMwfHrPJAQKrMfd6oetj7NlxwNvI2bxxIMKadw1Ih6cPf18Yb
X-Gm-Gg: AZFdTZeOuOADdfiGLh4MDBC1L1Iin6Y03bJK9wTY9ct4eQzL52ZZULuWdrvR9o1x4Xh
	hgm3pdYEZJuySEb6rCbdBMoFHYAdd+xor7BAySfsvDlZciEy0QyrX/63xAw0RtODMN8IVzVf2oi
	6mr2hbtLtiIBg3X41K+G8w4EK2ALgDm4FwD5lFmW4R35CSfjvo/Vyu8KNr19SAyeF7SCTciGf3C
	b5rrsGimumtz5p7HbQD5Pa2Z+tzDxgfAUpzJl8/l1SvEKSfrB9gD5QF7IAgyAmjuVMRepvd6kC6
	Dl3KnPPNNVMp61LtonOBHhQM3Wq4SEuSs+1BBDdEM8BmKBvywitPxF0/w8/Mbs28bBVPy+DuWDH
	rNB7CIU2z9pluE2QkHdxz0Y1NuZIzqSzLlRuI7jhq+AtfbOpRSj8EG7ldWIjR1x9bmVEKtCTQEs
	5nrkp5B6FD32k8ietO4pvy0rCt+Yk+BwQ8t9ULGOGYaKpkm4YxmZlf5u4Y3dF8Lft+Mb0klZith
	fRwRl7qxESPi8fthAdh40n8ywAPsvD4dliUzjAhor7H2qLxSEeBeyw7BPNH6WcHBWpRuXFc
X-Received: by 2002:a05:7301:2926:b0:387:632e:ab64 with SMTP id 5a478bee46e88-38a57b33065mr664023eec.13.1797385355960;
        Tue, 15 Dec 2026 17:42:35 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm8092231eec.3.2026.12.15.17.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:42:35 -0800 (PST)
Date: Tue, 15 Dec 2026 17:42:35 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Ilya Maximets <i.maximets@ovn.org>,
 Jiri Benc <jbenc@redhat.com>, Edward Cree <ecree@solarflare.com>,
 Edward Cree <ecree.xilinx@gmail.com>, Jesse Gross <jesse@kernel.org>,
 Julius Bairaktaris <julius@bairaktaris.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 David Lebrun <david.lebrun@uclouvain.be>,
 Alexander Aring <alex.aring@gmail.com>, Nick Hudson <nhudson@akamai.com>,
 Max Tottenham <mtottenh@akamai.com>, Anna Glasgall <aglasgal@akamai.com>,
 Mathieu Xhonneux <m.xhonneux@gmail.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v3 1/5] skbuff: add skb_clear_encap()
In-Reply-To: <ayCalWkagOazLLe9@fedora>
References: <cover.1797260836.git.kyuwoncho18@gmail.com> =?utf-8?q?=3Cff5d1c?=
 =?utf-8?q?5c2cde5e1296dbdf2afeb02c4bc127b284=2E1797260836=2Egit=2Ekyuwoncho?=
 =?utf-8?q?18=40gmail=2Ecom=3E?= <ayCalWkagOazLLe9@fedora>
Message-ID: <179733516190.107746.2120870598509392856@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Hangbin,

On Tue, Dec 15, 2026 at 09:40:37AM +0800, Hangbin Liu wrote:
> > +static inline void skb_clear_encap(struct sk_buff *skb)
> > +{
> > +	skb->encapsulation = 0;
> > +	skb->encap_hdr_csum = 0;
> > +	skb->inner_protocol = 0;
> > +	skb->inner_protocol_type = ENCAP_TYPE_ETHER;
>
> The name is skb_clear_encap, but we also set the inner_protocol_type to
> ENCAP_TYPE_ETHER blindly. Is there any possibility that the
> inner_protocol_type is ENCAP_TYPE_IPPROTO?

Yes, it can be ENCAP_TYPE_IPPROTO on entry. ipip, sit and ip6_tunnel
(FOU/GUE included) set it with skb_set_inner_ipproto() on transmit, as
do ipvs tunnel mode and the flowtable tunnel path. Such a packet can
cross a veth into another netns and be decapsulated there;
skb_scrub_packet() leaves these fields alone, so iptunnel_pull_offloads(),
the SRH decap or bpf_skb_adjust_room() sees ENCAP_TYPE_IPPROTO. Today
those paths clear only skb->encapsulation and leave the type and
inner_ipproto behind.

Resetting the type is intended. ENCAP_TYPE_ETHER is 0, so after the
helper both the type and the union are zero: the state of a freshly
allocated skb (skbuff_clear()), and what skb_set_inner_protocol(skb, 0)
would give. ENCAP_TYPE_IPPROTO next to a zeroed union would describe an
inner_ipproto that is no longer there.

Nothing after the decap relies on the old type. Every path that marks
the skb encapsulated again writes the type with the value:
skb_set_inner_protocol()/skb_set_inner_ipproto() on transmit,
inet_gro_complete()/ipv6_gro_complete() in GRO, and in this series the
Geneve GRO hint path (patch 2/5), whose hint geneve only builds for
ENCAP_TYPE_ETHER. skb_mpls_push() checks only the union, which is now
zero, and then calls skb_set_inner_protocol(). The readers of the type
(skb_udp_tunnel_segment(), xfrm_get_inner_ipproto(), the drivers'
features_check) look at it only with skb->encapsulation set or with
SKB_GSO_UDP_TUNNEL, which the decap paths strip.

So I would keep the helper as is. If it helps, I can say in the commit
message that the type goes back to its zero value.

Kyuwon
