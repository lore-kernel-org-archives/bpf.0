Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943488;
	b=cATe6/c6LgQ5+5p6t/u/7GskFPg+x7INpUP8WwwIqjn+OcsgedFskib4p7hTXr8jKNqu
	 8o0E/5C86SFUdUQnBcEDaPUsYizPXHNstWvZBT6Gs52uSr/myIugL4peRPQMQQwX/JLfZ
	 hNgIzko3M/51+vpbc8Nb4gcmuFdbsaqL3dmMFFmKaqk7L3ZCqT5mzTYMFR3cxV6PR8nIz
	 RkXmbtu2mOV0HGBg/5aiSTcef7BaSrM3ei/xjKHr7DBJskSV3zBc0hm5ebOeQb7OuvgAx
	 fWTxSUSsH7QhPhTgo9OTaD9jcM5NQHsVPuNIseUnhbXCNGvfqA9foEW7m1vFARdhHnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
	b=HyOUEKO2EPblY4NyWziQMx3Yo/pWIOScW/iTeWrpfA6r5ZxpUjxL80vcVu6fRm+QSIIn
	 7pvy6IK1R9SNCGiEWplGNj91IUK118n8hbDxpjQwfNGUUwUwgvsP2d/6x5yzlb6U9oVhx
	 9cnQk0F9FmPSQ+RkDrSov4S+QtWmbt5THe6CFTnfTf64DyXtgm87WsVo38NkMR1rdT2VC
	 vIHjt22TRNbD6lHsdBMKKiq5kJ2Vi6+WKV1jEUIwxlRTfS1c3YoytYs6ZMaAZsH6Byiti
	 r5wf+aqTeqPb1YCIRF6nTE0Sxg8gznjXBPKBqfHKuAmESfvA1EtyeHixdm0eumfIHVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl1EISzV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCA0606A31C
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 09:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FCA0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl1EISzV
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso68341481fa.3
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 01:11:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943486; cv=none;
        d=google.com; s=arc-20260327;
        b=AqoIcj9uHLEXAqYcMUSd6/GEIzkzq9EDYMdvjKuC16UA9Vo7dhYm2dT5PVYprPn066
         h2A0cNGbvuRPZ6g+KpgynVY5CoJn5U5btqszfMdFrxWXCKyFAb3amxIA+DuD0LFjZxpX
         Cs95/u5nVlsNhS6nD44zZh5YneldGJBoy9DWZUNq2xywub824njkO4jity7PWgeqxj+E
         LhMC8j/3bOTtjnO2YtSSMaTKtkkPKzf/0GstQMrhNTX4yThuZ+dwO/HF04v1wmrF9PHU
         AM0alioRJzMEEzukv3tmc9xZUvvvpAInMLw/gFDFGyuwHwhmOgdlbSpF7dW7PvfmEyUn
         oNNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
        fh=CkxLpu5HuCfWu8IwT2gf01Q4kBF9VWB1HnvKuvGPDf0=;
        b=K7XfRUa18Mx1e7DeuRBZDsFdHp58PO7cIeuQHWedGHBlpPbAFHr+Y3PDJErzuIIpEv
         OU5TK/KVQ7+F5KFiJLgHLsRXjtau3HwcGzjJfPwuRNXIKozrg0Y6iZWj0tv/bA2FPGHT
         FG/ac0GezdB5bRDWwjjX0egjBPZXHRKqA4gSt7yHL5DuWvuJqVI39Sk4AJcylaYCEgiL
         B2YOHYN1ZolVnF4VUkKp8Ox8fVu/xyvR+RdcXksB2/zPF8mAmrL7/8/IEsxxky8tfqeB
         JuOEeX+Ox7cmBcviMwGUnznLrxM1ZV+nRZb8igjAH4adoerv7fsK8VgnUoP+ygvmEObF
         Gqdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943486; x=1796548286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
        b=xl1EISzVsXJC2jjeoPEEG1kP68xMhbcxap7o3i3zi508RUcqfhBrkHbYgwlWhy2Lhq
         gt5hJgIrQSXQWu+/RAcZnX7NsPB1Hc6AgqnJmYYbddpTkPtBtQp5xQpDsP5JW2STfSeX
         7sYf/pxGLZmeMTLTH/8QpTE1e0ef783m1C69GULMto1Hu2Sfg8RGHBxjy8DSlAseVkke
         j6jYWNWNI5+8mqoWSEFZt4F19YtxbETHyHktVXYtgnS/6/pTRV2AqpQupJkP+PHFQGcQ
         FOp/I73DfyjvZ88EE9OkLzr3xpKpi62d8uhOgKl7Gm6DOkCZWULeWBurx6sUXVBSzsPz
         wZKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943486; x=1796548286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
        b=tuT79XCHwdntXR0J5mDItThRnPONFZ/OAuRaw5Tpzgzx/TFHtWFA7AcVGVXfSoTcrj
         iEA04nB6b3PNAYvXIGWgwmymOnpX3pExcv/sYJGRmsznn/jN9O9TEoXmhWIL/7reYJ+g
         I2ddfFJmCJCip+7W2SYeYHo4z007iZ4ajvUiIF4FD33zlOouO5FJnUY2r2sjsWe3xprH
         ZACgaR0GpBj9OyK1dpfRQY36DvYZl2gbmGuASghdS1qslhTO3o7feeMH7AKbyLq/Bf7y
         yytyal95O7bDtRhN0iub94GMuPN5hjlN7NDcx5oGJKcNgwlh7OeQNZbOLv3IXi+fGQ+M
         +u1Q==
X-Forwarded-Encrypted: i=1; AL+hErFvEiHpOo8FZvBrpXDUgTfrpZ5U/qdZ3VKzaMCbyraLPLzWHueZ5brfUkinm3IdcX9P7ug=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6RME1ISEOas7FA43kooYYZepNYk1pxpguD2XNVTNDv0bRK+q8
	zy2PpmLJlFYFlgehCbg4t9Qp0Ph0WeW6bHpS/3rSHikiuvXFEKXQyBotlytxRjvWTOXVII3X7vp
	PJimf829mRZgmGW3Br701LHs3d6NvLsU=
X-Gm-Gg: AZFdTZezGCK48IUpxkTrNzUxD+4C785Jx+aE6t+/wMBGTOT+ezIOC7I+SWZ3/vsXSiO
	wSzpmtXlbz3jnuMVEy449iAfAudqw+rJY0fpNay6QwnAX5ImmH1oIFpx2FQG4w3aslma1ZeCUKl
	haRsD8I2DcBFOe2V+TdQY7iZph4Qg+BXmMIXAQf+sz6Q89cdLpIjm3hgJt4XBH1NbUlKi8uF/pB
	B2OWrD6DmvQJpAy32SCG1eLNd9603VqQJHazDa08IPNuTtJr7KW1me285HqSypJppKyvoX5pmtW
	hVdt96CJzmDXCzKrcDxjvU0fZl4ci8HdkyqXeN3pVGJ6ktYgig9paQPZvMsTSmUuuzftaQneHdN
	tjei+OYakaYWtcOPWSKGDzpXrR1Vl8C/ZbhP8Uotm+fV8tIPZSL4/yPFwP3rYn1XLIQ3B8E9FHX
	WWKLz88N5zEu95w4rnfr7Rm4ulLpbewYWY0dYevnZCT0K9h7AjfXb6dOH/kkUpox78yAJyicJB
X-Received: by 2002:a05:6512:23aa:b0:5be:5199:1c11 with SMTP id
 2adb3069b0e04-5c1bc843931mr8821966e87.60.1795943486170; Sun, 29 Nov 2026
 01:11:26 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127105347.72997-1-kerneljasonxing@gmail.com>
 <20261127105347.72997-3-kerneljasonxing@gmail.com> <87y0aefcsb.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87y0aefcsb.fsf@all.your.base.are.belong.to.us>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 17:10:48 +0800
X-Gm-Features: Aa3M54peiTi3HCAPcNp7NVFMcd-p7bIyf_QBRyhuI9eJNkXsShlyEWD77FGdnd8
Message-ID: <CAL+tcoCdz7m=CYDez9OJ_UHgiUch4tQvN-=vJR6DkY2GDswVow@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] xsk: fill in header offsets for TX checksum offload
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 12:40=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kerne=
l.org> wrote:
>
> Jason Xing <kerneljasonxing@gmail.com> writes:
>
> > An XDP_TXMD_FLAGS_CHECKSUM request is turned into an skb carrying
> > CHECKSUM_PARTIAL by xsk_skb_metadata() where csum_start/csum_offset/
> > ip_summed are set.
> >
> > However skb->protocol stays 0, the offload never actually reaches
> > the hardware and checksum ends up being computed in software every time
> > (please see skb_checksum_help() in xsk path):
> > 1. harmonize_features() strips the checksum features on devices.
> > 2. ice_features_check() rejects the frame on NETIF_F_HW_CSUM capable ic=
e.
> >
> > The frame layout comes from user space, and request.csum_start is
> > already the offset of the L4 header from the start of the frame, so the
> > transport header is known exactly.
> >
> > Only the L2 length has to be found, by parsing the Ethernet header and,
> > when present, the VLAN tag stack. skb_header_pointer() is used for that=
,
> > so it works for frames whose data is not in the linear part of the skb.
> >
> > skb->protocol is set to the outer ethertype, as the rest of the stack d=
oes
> > for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
> > keep seeing the tags. can_checksum_protocol() and the drivers get the L=
3
> > type through vlan_get_protocol(). The mac header is anchored by
> > __dev_direct_xmit() in the previous patch.
> >
> > A frame whose L2 header cannot be parsed, whose L3 type is not IPv4 or
> > IPv6, or whose csum_start does not leave room for an L3 header cannot b=
e
> > described to the hardware, so it keeps being checksummed in software
> > exactly as before.
> >
> > The patch is based on Maciej suggestion: 1) do not rely on mac header t=
hat
> > probe in AF_PACKET uses, 2) use skb_header_pointer and walk vlan tags t=
o
> > inspect the accurate location of each field that existing drivers
> > possibly use.
> >
> > [1]: https://lore.kernel.org/all/arKm5gCaERk6MaGA@boxer/
> >
> > Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload sup=
port")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> > ---
> >  net/xdp/xsk.c | 47 +++++++++++++++++++++++++++++++++++++++++++++--
> >  1 file changed, 45 insertions(+), 2 deletions(-)
> >
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 52d538160e0a..8f566996a6dd 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
> > @@ -11,8 +11,12 @@
> >
> >  #define pr_fmt(fmt) "AF_XDP: %s: " fmt, __func__
> >
> > +#include <linux/if_arp.h>
> > +#include <linux/if_vlan.h>
> >  #include <linux/if_xdp.h>
> >  #include <linux/init.h>
> > +#include <linux/ip.h>
> > +#include <linux/ipv6.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> >  #include <linux/sched/task.h>
> > @@ -1027,9 +1031,48 @@ static int xsk_skb_metadata(struct sk_buff *skb,=
 void *buffer,
> >
> >  static int xsk_skb_sw_csum(struct sk_buff *skb, struct xsk_buff_pool *=
pool)
>
> nit: Name! Now this helper has a second job; parse the Ethernet/VLAN
> headers and set up the skb for hardware offload, even though the
> application didn't ask to force software.

Thanks for the review.

Right, I will accordingly rename it.

>
> >  {
> > -     if (unlikely(pool->tx_sw_csum &&
> > -                  skb->ip_summed =3D=3D CHECKSUM_PARTIAL))
> > +     struct ethhdr eth_buf, *eth;
> > +     int nhoff =3D ETH_HLEN;
> > +     unsigned int l3_min;
> > +     __be16 proto;
> > +
> > +     if (unlikely(skb->ip_summed !=3D CHECKSUM_PARTIAL))
> > +             return 0;
> > +
> > +     if (unlikely(pool->tx_sw_csum))
> > +             return skb_checksum_help(skb);
> > +
> > +     if (unlikely(skb->dev->type !=3D ARPHRD_ETHER))
> > +             return 0;
> > +
> > +     eth =3D skb_header_pointer(skb, 0, sizeof(*eth), &eth_buf);
> > +     if (unlikely(!eth))
> > +             return skb_checksum_help(skb);
> > +
> > +     proto =3D eth->h_proto;
> > +     if (eth_type_vlan(proto)) {
> > +             proto =3D __vlan_get_protocol(skb, proto, &nhoff);
> > +             if (unlikely(!proto))
> > +                     return skb_checksum_help(skb);
> > +     }
> > +
> > +     switch (proto) {
> > +     case htons(ETH_P_IP):
> > +             l3_min =3D sizeof(struct iphdr);
> > +             break;
> > +     case htons(ETH_P_IPV6):
> > +             l3_min =3D sizeof(struct ipv6hdr);
> > +             break;
> > +     default:
> >               return skb_checksum_help(skb);
> > +     }
> > +
> > +     if (unlikely(skb_checksum_start_offset(skb) < nhoff + l3_min))
> > +             return skb_checksum_help(skb);
> > +
>
> Forcing software csum when parsing fails seems wrong. Can we return 0
> and leave the skb unchanged instead?
>
> Take Ethernet/MPLS/IPv4/UDP with one MPLS label. UDP starts at byte 38
> and its checksum field is at byte 44. The parser stops at MPLS, but with
> TX checksum offload enabled, virtio can still pass csum_start=3D38 and
> csum_offset=3D6 to the backend.
>
> skb_checksum_help() can sum bytes in fragments, but it requires the
> checksum start and the result field to be in the linear head. Virtio
> sets IFF_TX_SKB_NO_LINEAR, so AF_XDP puts all packet bytes in fragments.
> The helper returns -EINVAL and AF_XDP drops the packet.
>
> Returning 0 leaves CHECKSUM_PARTIAL and both offsets intact, so the
> normal TX path can handle the request as before. The old
> XDP_UMEM_TX_SW_CSUM should case is ok!

Point taken. Thanks.

I also noticed there are three places that break the previous behavior
as Sashiko pointed out.

Thanks,
Jason
