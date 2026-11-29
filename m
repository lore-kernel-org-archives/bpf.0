Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795950863;
	b=gOk5dFrXarvDAAIB901/B3U4znBE9IVw2ULXjlkbqqls5DcmRHNNT4GyK0HuRtBA0yrT
	 LJPoTSNJ8OA3LZZMrCWz1RP3lZ7mUDvzo6CT78QruhUXJ1um1a0wrXQCvEcHfKEx5O/tZ
	 OXeuhOMilBZXHHuTT5xxpKU+4yOUV17FECOy6hDaqw1g7+gJDUTvMRayqX+N762j4AUZy
	 3Qq1fmIXG8U081GL/N1+L2wpfGPf7EuBJ6V7sFvkYExtGsMMTuCY47T0IQoTRx+RL8nbT
	 2jhuU8XAvubD5b+fgkpXBzXVn5QxNWN5eDEbkx2FLJwEJnGsuAwgGChBtW9A0O8dYmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TV4C7XB3LNi4p7z1zIxCb2MeUti9wInUHmeOo6FpAFI=;
	b=2DUtAnXvomBANwaw5FKlizxXJSx8ga4u9gdt6iNle7hSVXUNmKbJjIWVnpL+iDNqI9Lg
	 UV7NFJmUErY5RhPeOAWft9KO7GhLSzRfyGdXPFUAHXYfbQk86uq+ULvBS8Im6LZATu6E9
	 rfwLoawxKydt4bNfYRXqOE0F2uPcD8qtLjhq7G+A0AWWJqFzxecgPXyN4ajT18jvOU1TN
	 8jSLH+XUA46/teCi6klXo0DqQqFY0SAGJ93w9OnNCzI59ppPpEmv4N7zLzyMCkWUvDtAC
	 hlD31eELlANl/GrasWOSWEujIDK6avK3ky1l/zi0knbr0mVOWGRb/Fzfd24f/V/WxsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozalfGVV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69843606A325
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 11:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69843606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozalfGVV
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c14f3dab09so4575561e87.0
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 03:14:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795950860; cv=none;
        d=google.com; s=arc-20260327;
        b=nJ+IEQU1YB89Ut9s79PhEfweY+aYbMW+a98fGeOm0DZbBEGCjMD6BJi1hdjQWvzizD
         yFW9b9kdjQeXyfLi7oTeiJnfchzv3bQDRz2zySCQuzc4HAr32Fkf6Lw1g8VEHTg5AE6B
         yR9lnhijQr4T533DRKK1RyvcDZVJyov/aU72DODxFocTwLQjJIiul8+Jgsdd+dKnUxmC
         dCw4wOHJqNbPUOJ5lBINcH783jnZDd23RRAKd+13LaBGKh4OAkvccH/13+I0sGyVFNpP
         SOWNk+YSFdsWaWYpctC55xDe2npkEYND33c2+DT+1HT3+bSFpp3fCFyuAdFZtaUke2ra
         XtOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TV4C7XB3LNi4p7z1zIxCb2MeUti9wInUHmeOo6FpAFI=;
        fh=hZP8PjxEfZ22bY0LMcX9DP0mKZAyeCStL9MANv2FuwU=;
        b=seGncChG+W5B+fIqaO2a0Hjda82fTOW6cBYb8dHkhnCe66GzpjWCSj3yvdA9KV211A
         KvA2pxwpfZcXpiQavo6kVj0QL1qfFDQ36H9P9DXtpOeaZg4YNVa50l/pfOnkbFyCwldM
         pQQ319YYqSmb0lqYCsWKQMyi7hw9kYfaw9PDoiYpfRRw4mVtiPqjMvC+XnefDtprJPjM
         foK7MUMYarGkckpg0yCqqNnJAvrDRJERottBKCmFGUlsUnldiHFD2lkH75GGl8jhQ4Sd
         gZujeeJr1BfniELeR6aydOt0MSHHi8gb7i1vGTLnMpDqTe+L2Fzi1cxE+QRWRVSbMJs7
         EtSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950860; x=1796555660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TV4C7XB3LNi4p7z1zIxCb2MeUti9wInUHmeOo6FpAFI=;
        b=ozalfGVVEN4cNGasTJ197ol50FgBDvEC26FiYss2DAMFFps+2YzMAuZesJVQ/rcd83
         S4G1137HbJiSQPTAUe3RwTyIYdojV36w4bt71elCgal8eINgRHlQT7+4JxuQm7jKe6vt
         bREYz5bM4xJRWa3Ymn8eYNeGz3l/mUsgFWpEmN78JwcynqWY0b00L2And3Ne0kpncz0t
         q20EXAq60GPzt7DPc6sZZud36mYTn5GhZvteQ1kE++fiuJLtl0nrn/SWNaUplRnB3r7Y
         V4MsTWVBgOOBQ4Cmvl5yVqHEv38Ws29plz1nL+TGK+hkc0ZJgSXdJp/OpYTNEGRdnQDQ
         /UNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950860; x=1796555660;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TV4C7XB3LNi4p7z1zIxCb2MeUti9wInUHmeOo6FpAFI=;
        b=FvGWLywsTUDjIiPCOoEq5V8nHO27N7TrWx04Sp3mitOX3C4OCJ+9ib00lTmFBhfhdg
         06vni4cIPUTJMoyGcJjSNfpCLKX34B6jZO6fimb/ZLRWKOyumU9CiB4DNMRV1tm85WRQ
         mdaoPuiUlAaGCcgg9KMWEvKrJs8j8QdTZUO35e3L5i/I1f2ATR1ibCKIddKTzGY8GJlo
         6iiYXJo8aZz9WFCWB6XcKHnH4dbVmZaJ02TJEk2NoJgt27wPG3avdq+J+bQPeGCqeF27
         /qmoACO4pTTt19prrPiz3oFvt6V8bnuRXUWfTAap7/r0VEpUVYpuBCYha8rK7wo9WO3r
         9/lQ==
X-Forwarded-Encrypted: i=1; AL+hErGCr5fl8xqmZ7zXc3GEWcEdvu1LsM061vWDKNR3zgBy6uFN6usT2HKFLwc5VncwgvDW7N4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eFsAH5eO9L3z2qmT7G/NT1cFIPV6dh0t5rMydMiMevb5s6axY
	i1krnFBjYc+2DL8YlJZ252c+pylmbq0s05cvzIt4sUK3MDbSa5SfuR+e/aZQ64KrJGRU2a4gSJp
	Ag1bG3n/mXcqjjXSi63x0JHzHWJrnNy2shGmR
X-Gm-Gg: AZFdTZeSw1l/pDnG8oVYmenIJfBg7fkQ2nw6qU/vipnQE8Y8XB6DXbfIPt2C5ChcKqN
	urHOqPsr/ZsSnwX5HrrTf76j9vPTZ3Fu7FEkmX4qX3Jh4JnWl20fDB+1MWqHD5cY23/TDhH9TC/
	TTyLUUaGJV42i8V32j7D4tOyHY+cEWS5uNK8wbIkiZ14VLM8SDu7t3+qqGcauwlkyOKsFiosIG0
	5VX+NhkLQXrlgI5RnqPrLXJ8Zmou17SqEGg4LKI1LSR40JKzP28r3lRMdiJ0DtSCU7Io8YkO2+X
	hRv1idVOQ7wOjEXQBQgBWb7Qy6RuCZaNRaKSl0g1n/FK/Fgutxu2pesxzvTq7v3MoQOgnEPHipn
	7X7d74WsNOBFj2Nt4zCOz7FR8mJ6VNWlPLwL22tieKReBmys26Zv0+jZglhyNbURh0JFni2DQfd
	Bs9zR2bg8uFYBCbp8D1h7GctVVnoKQfsOajcCLYBSy8kOoNH7pNjDHtj1UDoKW/plNnzP1o1ga
X-Received: by 2002:a05:6512:3b89:b0:5c3:3dfd:c4e8 with SMTP id
 2adb3069b0e04-5c33dfdc807mr2290862e87.2.1795950860276; Sun, 29 Nov 2026
 03:14:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127105347.72997-3-kerneljasonxing@gmail.com> <179586644541.3135.15029891543705593854@kernel.org>
In-Reply-To: <179586644541.3135.15029891543705593854@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 19:13:41 +0800
X-Gm-Features: Aa3M54oLFgXMEdynoHHlbejl34tkA8DSIILADboFP_RA3CPxZ99yrRk12zgJlr8
Message-ID: <CAL+tcoCoKJyD1zv2NBaECyuCjFpa+mSp_gzV1wF588cPfFpC-g@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] xsk: fill in header offsets for TX checksum offload
To: netdev-bot+sashiko@kernel.org
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 7:47=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 3 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] This patch adds `skb_checksum_help()` calls in
>   `xsk_skb_sw_csum()` (net/xdp/xsk.c) that run even when=E2=80=A6
> - [Medium] When `pool->tx_sw_csum` is false, `xsk_skb_sw_csum()` now
>   checksums on the CPU every Ethernet CHECKSUM_PARTIAL frame it cannot=E2=
=80=A6
> - [Medium] `xsk_skb_sw_csum()` now sets skb->protocol, network_header and
>   transport_header from a frame fully controlled by user space.
> - [Medium] `xsk_skb_sw_csum()` now passes AF_XDP copy-mode
>   CHECKSUM_PARTIAL frames to protocol-aware or unit-constrained hardware=
=E2=80=A6
>
> --
>
> xsk: fill in header offsets for TX checksum offload
>
> This patch makes xsk_skb_sw_csum() parse the Ethernet and VLAN headers of
> CHECKSUM_PARTIAL AF_XDP copy-mode frames. It then sets skb->protocol and
> the network and transport headers so the checksum request can be offloade=
d
> to hardware. Frames whose L2 header can't be parsed, that aren't IPv4/IPv=
6,
> or whose csum_start leaves no room for an L3 header fall back to
> skb_checksum_help().
>
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 18cbd50047d80..3827d8e4b642a 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
>
> [ ... ]
>
> > @@ -1028,9 +1032,48 @@ static int xsk_skb_metadata(struct sk_buff *skb,=
 void *buffer,
> >
> >  static int xsk_skb_sw_csum(struct sk_buff *skb, struct xsk_buff_pool *=
pool)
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
>
> [Severity: High]
> Can this fallback, and the other new skb_checksum_help() fallbacks below,
> break copy-mode transmit on IFF_TX_SKB_NO_LINEAR devices such as
> virtio_net?
>
> On those devices xsk_build_skb() goes through xsk_build_skb_zerocopy(),
> which only reserves headroom in the linear area:
>
> net/xdp/xsk.c:xsk_build_skb_zerocopy() {
>     ...
>                 skb =3D sock_alloc_send_skb(&xs->sk, hr, 1, &err);
>                 ...
>                 skb_reserve(skb, hr);
>     ...
> }
>
> That leaves skb_headlen() at 0. All of the payload sits in page frags
> attached with skb_fill_page_desc(), which doesn't set SKBFL_SHARED_FRAG.
> So skb_checksum_help() doesn't linearize, and it hits this check:
>
> net/core/dev.c:skb_checksum_help() {
>     ...
>         if (unlikely(offset >=3D skb_headlen(skb))) {
>                 DO_ONCE_LITE(skb_dump, KERN_ERR, skb, false);
>                 WARN_ONCE(true, "offset (%d) >=3D skb_headlen() (%u)\n",
>     ...
> }
>
> It then returns -EINVAL, so __xsk_generic_xmit() drops the frame and
> sendmsg() fails:
>
>                 err =3D xsk_skb_sw_csum(skb, xs->pool);
>                 if (unlikely(err)) {
>                         xsk_drop_skb(skb);
>                         goto out;
>                 }
>
> User space can reach every one of these fallbacks, because
> xsk_skb_metadata() only checks csum_start + csum_offset + 2 <=3D desc->le=
n.
> Any of these frames will do:
>
> - a frame shorter than ETH_HLEN
> - an unparsable VLAN stack
> - a non-IPv4/IPv6 ethertype
> - a csum_start below nhoff + 20 (IPv4) or nhoff + 40 (IPv6)
>
> Before this patch, these frames returned 0 here when tx_sw_csum was off.
> xp_assign_dev() also refuses tx_sw_csum on these devices, precisely so
> that skb_checksum_help() is never reached for them:
>
>         if (pool->tx_sw_csum && (netdev->priv_flags & IFF_TX_SKB_NO_LINEA=
R))
>                 return -EOPNOTSUPP;
>
> virtio_net advertises NETIF_F_HW_CSUM, so the device computed the
> checksum. With this patch the frame is dropped instead, and the user can
> trigger a WARN_ONCE plus skb_dump. On panic_on_warn systems that is a
> panic.
>
> The commit message says these frames "keep being checksummed in software
> exactly as before". Would returning 0 in the fallback cases work better?
> That would leave the decision to validate_xmit_skb() as it was before.

Right, Bjorn also flagged this.

>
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
>
> [Severity: Medium]
> Leaving the non-linear case aside, does this take checksum offload away
> from frames that were offloaded before this patch?
>
> Even with skb->protocol =3D=3D 0, a NETIF_F_HW_CSUM device still offloade=
d
> the frame:
>
> include/linux/netdevice.h:can_checksum_protocol() {
>     ...
>         if (features & NETIF_F_HW_CSUM) {
>                 /* Can checksum everything */
>                 return true;
>         }
>     ...
> }
>
> skb_csum_hwoffload_help() also returns 0 for NETIF_F_HW_CSUM. On
> virtio_net, veth and other HW_CSUM devices, non-IP or unparsable frames
> are now checksummed on the CPU instead.
>
> The policy also looks inconsistent. Non-ARPHRD_ETHER devices return 0
> and keep offload, but Ethernet devices with an unknown L3 type are forced
> into software.
>
> Documentation/networking/xsk-tx-metadata.rst says XDP_TXMD_FLAGS_CHECKSUM
> asks the device to compute the checksum. It describes CPU checksumming as
> the XDP_UMEM_TX_SW_CSUM option.
>
> For HW_CSUM devices the commit message doesn't match this behaviour
> either:
>
>   However skb->protocol stays 0, the offload never actually reaches
>   the hardware and checksum ends up being computed in software every time
>
> and:
>
>   ... cannot be described to the hardware, so it keeps being checksummed
>   in software exactly as before.
>
> Since this is tagged for stable, could the commit message describe the
> behaviour change accurately? Alternatively, could these fallbacks return
> 0 so the core path keeps making the decision?

Will return 0 here.

>
> > +     }
> > +
> > +     if (unlikely(skb_checksum_start_offset(skb) < nhoff + l3_min))
> > +             return skb_checksum_help(skb);
>
> [Severity: Medium]
> Is checking only the minimal L3 header size enough before handing the
> frame to protocol-aware driver checksum paths?
>
> xsk_skb_metadata() only guarantees csum_start + csum_offset + 2 <=3D
> desc->len. Nothing guarantees that a full L4 header exists at
> csum_start.
>
> Before this patch, harmonize_features() or ice_features_check() kept
> these frames away from the driver offload path. Now take ice E810, which
> has IP_CSUM|IPV6_CSUM but no HW_CSUM. ice_tx_csum() takes the L4 protocol
> from the user-controlled ip.v4->protocol, and for TCP it reads:
>
> drivers/net/ethernet/intel/ice/ice_txrx.c:ice_tx_csum() {
>     ...
>         case IPPROTO_TCP:
>                 /* enable checksum offloads */
>                 cmd |=3D ICE_TX_DESC_CMD_L4T_EOFT_TCP;
>                 l4_len =3D l4.tcp->doff;
>     ...
> }
>
> For example, take eth(14) + IPv4 with protocol=3DTCP, csum_start=3D34,
> csum_offset=3D6 and desc->len=3D42:
>
> - skb_csum_hwoffload_help() accepts it, since csum_offset 6 equals
>   offsetof(struct udphdr, check)
> - ice_features_check() accepts MACLEN 14 and IPLEN 20
>
> doff is then read at transport_header + 12, up to 5 bytes past
> skb->tail. The read stays inside the skb head allocation, but that memory
> is uninitialized and KMSAN would flag it.
>
> The value read is programmed into the descriptor's L4LEN field. Whether
> a bogus L4LEN can trigger NIC malicious driver detection or TX hangs
> hasn't been verified.
>
> AF_PACKET with vnet_hdr has a similar weakness, but this patch newly

yes

> exposes the AF_XDP path to it.
>
> Should this require a full TCP/UDP header past csum_start, consistent
> with csum_offset, before setting the transport header and skipping the
> software checksum?

Same here.

>
> > +
> > +     skb->protocol =3D eth->h_proto;
> > +     skb_set_network_header(skb, nhoff);
> > +     skb_set_transport_header(skb, skb_checksum_start_offset(skb));
>
> [Severity: Medium]
> Can the hardware end up writing the checksum somewhere other than the
> requested csum_start/csum_offset?
>
> Only the ethertype and csum_start >=3D nhoff + l3_min are checked here.
> Drivers, though, program these offsets in coarser units or take the L4
> type from the packet itself. Three cases on ice show this.
>
> First, the legacy path (E810) programs IPLEN in dwords:
>
>         l3_len =3D l4.hdr - ip.hdr;
>         offset |=3D (l3_len / 4) << ICE_TX_DESC_LEN_IPLEN_S;
>
> ice_features_check() only rejects odd or oversized lengths:
>
>         len =3D skb_network_header_len(skb);
>         if (len > ICE_TXD_IPLEN_MAX || len & 0x1)
>                 goto out_rm_features;
>
> An L3 length of 22 therefore becomes 5 dwords, and the L4 checksum starts
> 2 bytes before csum_start.
>
> Second, the L4 type comes from ip.v4->protocol or the IPv6 nexthdr, not
> from csum_offset. skb_csum_hwoffload_help() only requires csum_offset to
> be 16 or 6.
>
> With protocol=3DTCP and csum_offset=3D6, the device writes the TCP checks=
um
> at L4+16 rather than L4+6. With protocol=3DSCTP (csum_not_inet is 0), it
> writes a CRC32c at L4+8 rather than a 16-bit Internet checksum.
>
> Third, the GCS path (E830, HW_CSUM) uses:
>
>                 u16 csum_offset =3D skb->csum_offset / 2;
>
> That rounds an odd csum_offset down, so the result lands one byte early.
>
> Before this patch, skb_checksum_help() computed all of these at exactly
> csum_start/csum_offset. With this patch, other bytes of the transmitted
> frame get overwritten. So the commit message's "exactly as before" claim
> doesn't hold for these frames either.
>
> Would it make sense to add these checks, or else leave the decision to
> the core path?

I don't think we need to parse each section in the header to do the
strong check here.

Thanks,
Jason

>
> - IPv4 ihl * 4 (or the IPv6 header plus extension headers) equals
>   csum_start - nhoff
> - the L4 protocol is TCP or UDP with a matching csum_offset (16 or 6)
> - the offsets are even
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261127105347.72997-1-kerneljasonxing%40gmail.com
