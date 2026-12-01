Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110612;
	b=ZGlY+Z9M4IvZE6FuQBI7n+yI/O/fsm2gKs8kc8XDzjM6xdxn5I3xUhgaWhd+XHCK2Ehp
	 5pMv6Fy6tEvXGpCtdbQkI/m6KTuN/7pXmzHmPq1wSRmX6bwTfsmjleXZxZbvMfZdOfgLi
	 Gb/whllXaoNhV8Wl2MpKvOWADBNtR8yXd19/qjS1R1uV/Qh8qidmanDhBYre2TvqW1Kkq
	 +WZC5az3ObvDjmOC5QR3qsg8mZxjAGnYPslh/zDh/8wU/pbOUd+WbczEUr0zOiN7KrFFq
	 BtzMnc6v5e6dp8GuVCUh19d3pm96Fr8wE5sLw+fzVueYFQYc9i4h56JnGr6g3ncUq3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dqhxMpJ5XFQdyz9/TE9vRAJk2J8RyQC1rOQb9RpclL4=;
	b=P3mqFaJrev4SdrNW4INP7qRxj5psHs/c6Cac088JybvP1DHTHq4CIVEFbPsQmzowOKhF
	 q8uCn1sP2h8SdzG09xoV3//vOHcVL+Mb7fFO/2/h+JDkYtCUpv4FadZgRtKrU1wBYKOuK
	 4qnzWl+5xo7mY+dknFyQSes4IEYOED25xJdT9KnPfvP5AGHR1L/zxUOUsRbOL0mgKDFXs
	 K3N2uYrOm1jtyl3zJiRkc9IqK67ntfg+4NUrIv3wKVvBIEeVBF54lRvzTAYKhVZQsyCkG
	 vdz7lDjGkEVZH0HaLVzJqb0gdNDGhL4U3iyEcifVbbjb2Da5jLqZWCCgA/6FkrkplFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h91Agkvi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D092A606A325
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 07:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D092A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h91Agkvi
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae85e3685cso80703151fa.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 23:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796110610; cv=none;
        d=google.com; s=arc-20260327;
        b=MbWLDZlFkHgO+mjVeNffMOAnMv251+7MWen2LswFAxCrOqc5e4pp58fGq559xKcIr8
         0rBD4iul/2yNLW4pOH8kb0nf/eRJU60EK7SRlsEw7nqKCyvT+UwDLYjbC7LNMpXr6Zyj
         5ISpV4F73R0g+dVFNFZCzM6/vE/XmUR4JtAzJ1wM4Cex0MJnl91/jnmxryzsgYe80Hmh
         pmxaklIH49PtFRFJF++WMThsrYydaxE8V/RePaap7ZQxvcmhF70ZCyZSmmwt8kn2Ja7K
         vCcNQ5Qw8VCLTlnhA9tpKXobSj6GLevQxxo/UmOIrN3I/5SxzvnSefImzAwsGD6/pydU
         h+ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dqhxMpJ5XFQdyz9/TE9vRAJk2J8RyQC1rOQb9RpclL4=;
        fh=bZlRmNsC3ahFdaUWnJx87WcU/LnuDOrGsdOYbcbdcns=;
        b=HpvFOpjHFGX6xatUjO/clW2zt9wWfvSANiefGVo97sX66O24pGLRy1t7TPN4wjDJhg
         RbHpNk0BgLeeDBuN6opEGJulNvnEg2yCYLAYrfkMTnKp5Zf1K1EqQWaDp5XPT4uVmM6/
         9xOB7f7v6HMbGwKg6tzhPPwTtaZwbc/RKTBSXHly3naMt/5pO4AfqWQu3rLCZEXeHNcP
         OJB6pOwcPo+c7FHPNOdRs7Bnszip4ikuK4Bbnfp1pvOmXcR99sP+Sx8n6AjxK30B1Djd
         2weCy5dvy/ZPE1xpXuCX2Z0bMMOceJ2NJGNnrC3QRbVV9E/IypCoDsnYbVCjKDptVKXx
         ji2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110610; x=1796715410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dqhxMpJ5XFQdyz9/TE9vRAJk2J8RyQC1rOQb9RpclL4=;
        b=h91AgkvizOy4kY7RDqLDOomKtCc2PuM2bQprFE5Kmf4arBgbcZJxSTqPS2GdB2ZPRC
         KMDnP+vpx2jqF5l+87CUqtI8rBTQzC1qINE0RLtZEkjDycbAGk1fV+rAXELL6OXLdyXC
         tyfF4V2qFg5pGoDIbRJHGLi6ixhjwaaJzoMgHN74Wp7BoJZMd1NHF1NBYnyOcgdK+Ijb
         eC6k+yqG4Dg4qjL3f8piQg+RezjBvPHxWnmRfc+Bi0VUiYe7tzuZ24i5kVdOXqLEzhuG
         1itiuKw8L5HnWMiALoQYrOCMRSjofmxOE3cv1ttmZ3Vq2sfNCG9VKQ/EqckJpgX4zNWE
         zhxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110610; x=1796715410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqhxMpJ5XFQdyz9/TE9vRAJk2J8RyQC1rOQb9RpclL4=;
        b=F8AkQkUafoQkY7XaCCb+PAKDnD1t1Ot3ehodiiOx1ok0CgacbUTkijvlm/oyN+Nd7G
         8FBKZcUyZPsB34OdccSD9RDicu+E7Xj3yoLCVn5fOOlWacFGcIU6prVgilWz+kHISoZD
         HBBPWveAo3HRYvCguMhtKbXqyfVRgvv87Zrd8asGU6CrjYgWQFS1EbwUMoAlTz1kZVDi
         utSA5TobCxE68Y/+Tsp/Aca7zxWqiybFA2d9ZvztlR2/mJYyHcJByVVmHvGGgBYe5UUi
         p4FToQ0GwQEZXVExWiXXcMSQx7kA6fgVrvVQR5GIIN5GEklMRZyWVs8Vf/Ihk9cIQAJe
         NeUA==
X-Forwarded-Encrypted: i=1; AL+hErG2jmBdC3eB08Z0kTicvGlh+on77IgYYE670p+3TwIMf0y8w67pya00Zz/FlX+4AhHfX68=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yGaUOOwldGZlSDu5OJ8fZfXr3wYOm4+lg9PFxUT1gm8tYpiWU
	OaKtjitt9oQUbCOsFXvQ7UAa8rMUjGgtmbISnds+WusVaUkZYbZTzjteiu/GMFy5sFcIslIGXF2
	Sn0lyHEgqQfSVRFdUTfFnAAtfxZpeQT0=
X-Gm-Gg: AZFdTZeqClT09E0sa/PPnXAo8O186lpcD5cybpxu01aNKY+eMg6mkLpMALVVbwiuGWw
	kMpSniJuQpgfzbyFmrOXwjvGSioWR9Gu8BTZ5aHEjq4gIogo6YrDjMsyEEUTMfH6O5UZtc7OmOu
	A8HdkgYLhQkW6WXs349gSnlK0nPpPzi3OiHJSwmgymZbKiP4nQGK+DV2nXZ0RavzP42TvRm1aFF
	zMrOdF07AVaDIPjmbYpAIUXTtNUH9Tz+qNUg55m2ucuavz4iumyR0GlZqXp/5q4f6ZvouC1MXA7
	FNCUDtY8BQEfZt8WQvUA3yfDSv8bv27BtwNyttwjCOzd739WpitEJwb6L0LqrgMwbi6fmmZAQwg
	dVcONQfb5n/8oQ6zyoxTbyKRrvYQrAv85sPSOk++A1aaUqGlFrbSz708zgC7NZQViIp1gdnBOlz
	lGOdio57UiNqg+sGmJ3uX2nF/Wa0MLxcuw37k+QU8E7KR4uLKli2A=
X-Received: by 2002:a05:6512:3087:b0:5c1:4a42:fb17 with SMTP id
 2adb3069b0e04-5c1bc89ed7amr11211666e87.59.1796110609626; Mon, 30 Nov 2026
 23:36:49 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129111056.11124-3-kerneljasonxing@gmail.com> <179603715316.3146.17515519924922655886@kernel.org>
In-Reply-To: <179603715316.3146.17515519924922655886@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 15:36:11 +0800
X-Gm-Features: Aa3M54qm3WrARbei_CBZPG1nVcw4SuTrVL89vo2qzgNCEhfAzsKWc2GenZMJQTU
Message-ID: <CAL+tcoAzTHJ7A_f4grUVxZGQ3tYiXjkXxDSUUMYYrJAvNDtmng@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] xsk: fill in header offsets for TX checksum offload
To: netdev-bot+sashiko@kernel.org
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:12=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] xsk_skb_csum() (net/xdp/xsk.c:1071-1076) assumes that the
>   user-supplied csum_start is the L4 header right after the outermost L3=
=E2=80=A6
> - [Low] The commit message of "xsk: fill in header offsets for TX
>   checksum offload" relies on its companion commit "net: reset the mac=E2=
=80=A6
>
> --
>
> xsk: fill in header offsets for TX checksum offload
>
> This commit changes xsk_skb_sw_csum() into xsk_skb_csum(). For
> CHECKSUM_PARTIAL skbs built from AF_XDP TX metadata, the new function
> parses the Ethernet header and any VLAN tags. It then sets skb->protocol,
> the network header and the transport header, so that the checksum
> request can be offloaded to hardware.
>
> > skb->protocol is set to the outer ethertype, as the rest of the stack d=
oes
> > for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
> > keep seeing the tags. can_checksum_protocol() and the drivers get the L=
3
> > type through vlan_get_protocol(). The mac header is anchored by
> > __dev_direct_xmit() in the previous patch.
>
> [Severity: Low]
> This has no runtime effect in this tree, but could the dependency be
> named explicitly? "the previous patch" seems to mean "net: reset the mac
> header in __dev_direct_xmit()". That commit has a different Fixes tag
> (35fcde7f8deb) and is also Cc stable.
>
> Before this patch, skb->protocol stayed 0 for xsk skbs, so
> skb_vlan_tagged_multi() returned early:
>
> include/linux/if_vlan.h:skb_vlan_tagged_multi() {
>     ...
>                 if (likely(!eth_type_vlan(protocol)))
>                         return false;
>                 ...
>                 veh =3D skb_vlan_eth_hdr(skb);
>     ...
> }
>
> skb->protocol is now set to ETH_P_8021Q/ETH_P_8021AD for in-band VLAN
> frames, so this dereferences skb_mac_header(). That is only valid
> because the companion patch calls skb_reset_mac_header() in
> __dev_direct_xmit() before validate_xmit_skb_list().
>
> Suppose this patch is backported to stable without the companion. Would
> a VLAN-tagged copy-mode frame that requests XDP_TXMD_FLAGS_CHECKSUM then
> read through an unset mac header?
>
> Could the companion commit be referenced by subject, or could a stable
> dependency annotation be added?
>
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 18cbd50047d80..ea94ba07db813 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
>
> [ ... ]
>
> > @@ -1026,12 +1030,51 @@ static int xsk_skb_metadata(struct sk_buff *skb=
, void *buffer,
>
> [ ... ]
>
> > +     switch (proto) {
> > +     case htons(ETH_P_IP):
> > +             l3_min =3D sizeof(struct iphdr);
> > +             break;
> > +     case htons(ETH_P_IPV6):
> > +             l3_min =3D sizeof(struct ipv6hdr);
> > +             break;
> > +     default:
> > +             return 0;
> > +     }
> > +
> > +     if (unlikely(skb_checksum_start_offset(skb) < nhoff + l3_min))
> > +             return 0;
> > +
> > +     skb->protocol =3D eth->h_proto;
> > +     skb_set_network_header(skb, nhoff);
> > +     skb_set_transport_header(skb, skb_checksum_start_offset(skb));
>
> [Severity: Medium]
> Is a lower bound on csum_start enough here? The commit message says
> "request.csum_start is already the offset of the L4 header from the
> start of the frame, so the transport header is known exactly". However,
> nothing ties csum_start to the real L3 header length or to the L4
> protocol in the IP header.
>
> Before this patch skb->protocol was 0. On IP_CSUM/IPV6_CSUM-only devices
> the sequence was:
>
>   can_checksum_protocol() fails
>   harmonize_features() strips the checksum features
>   skb_checksum_help() writes the checksum at csum_start + csum_offset
>
> Now an IPv4 frame keeps NETIF_F_IP_CSUM. In this case
> skb_csum_hwoffload_help() only looks at csum_offset:
>
> net/core/dev.c:skb_csum_hwoffload_help() {
>     ...
>         if (features & (NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM)) {
>                 if (skb_has_ipv6_extension_hdr(skb))
>                         goto sw_checksum;
>
>                 switch (skb->csum_offset) {
>                 case offsetof(struct tcphdr, check):
>                 case offsetof(struct udphdr, check):
>                         return 0;
>     ...
> }
>
> The catch for tunnels without skb->encapsulation only exists for IPv6.
>
> Drivers whose checksum engines pick the L4 type from the IP header then
> ignore csum_offset. For example, ice_tx_csum() on E810 (no ICE_F_GCS)
> and i40e_tx_enable_csum() both do:
>
>         l4_proto =3D ip.v4->protocol;
>
> and ice programs IPLEN as (l3_len / 4).
>
> Take Eth/IPv4(proto=3DUDP)/UDP/IPv4/TCP, where user space asks for the
> inner TCP checksum with csum_start=3D62 and csum_offset=3D16. The check
> above passes (62 >=3D 14 + 20), and ice programs L4T=3DUDP with IPLEN=3D4=
8/4.
>
> The NIC would then write a UDP checksum at 62 + 6 =3D 68, which is inside
> the inner TCP sequence number. The real checksum field at 78 keeps the
> pseudo-header seed.
>
> There is a separate case. ice_features_check() only rejects odd network
> header lengths:
>
>         len =3D skb_network_header_len(skb);
>         if (len > ICE_TXD_IPLEN_MAX || len & 0x1)
>                 goto out_rm_features;
>
> A length like 70 (VXLAN inner TCP, 84 - 14) is truncated to 68 in the
> dword-granular IPLEN field. The hardware L4 start then no longer matches
> csum_start.
>
> Could UDP-encapsulated IPv4 frames that used to get a correct software
> checksum now leave the NIC with a corrupted checksum?
>
> Would it be safer to leave the skb untouched unless both of these hold?
>
>   csum_start - nhoff equals the real L3 header length (IHL * 4 for IPv4,
>   40 for IPv6)
>   the L3 next protocol (TCP/UDP) matches csum_offset

In reply to your V2's review, I mistakenly thought this type of packet
would not cause any unexpected damage here. Actually, the encapsulated
packet will compute and write the csum value into the wrong position.
Prior to this, the encapsulated packet always fell back to software
checksum.

I'll add the above checks on top of the current patch then.

IIUC, AF_PACKET has the similar issue.

Thanks,
Jason
