Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290478;
	b=AHoKmuXcysGW6nnWv00/u3nkeoQn+5drZ5ltwxfvdxlnLXoF3BTPtEHlUKSIojGKL9/6
	 3jPKsmlpoKl5ykxAmf8hmS7gjNr4n9358GdfX2HjXlmFhPdWdqKMC8hp7gvblK/wp6P6s
	 c3Q5WwOoBOgzXPgbMc225EuesZhA5DPmyewPdjFee9LgZlzRw9mmGzI5v9tRqKc3aMOx4
	 Ml08UHejmljHW6pmtkqajaalo97dYT9yT5TQY7ELHxj3YZVbdDfeCcaYeLxjTnlAOinDm
	 yoTe1FHZTXz3r5bAdN/rPgkmKhpCaV54aEJrHGNXmyGls+Vdhyb+KEjQrKTmwctK1iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290478;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zIGYJJ+qaEW+SdmymfCWDR9wnjmpMwNRbB4QppqRcng=;
	b=GK4A41e+iKTgR+PBBfA2fTM7BdtaSh/Q459iUVTyqltzGvy4i215EQvJ54ilV5N30W6Y
	 X8fW43hrizuNR54g/9Q83IdrXRJdMZsHgqiAuNcWbrMjoX8KaW07hGAA3S1oe0H1Pb3Fc
	 jjpm7X56bX/yWZ2fLwDanHaJZ5jTLUfOQ7O0elIqsub1o5skxRTmJHrJVqKvGRWYUNHWA
	 PupLFrMuTiuPVUjrJQvZUW1YtyMGWk+Vr5gzm87LMkFtduwPvb3LInwxYs5R2WKb2FQBK
	 QZ0+cODkGjmK9Btf2bI8zya3/eeNyJcxxxViVyzffWhCmNGR3WMTNBROvQBJq/glDLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J++VZbZ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A3C606A321;
	Mon, 14 Dec 2026 23:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J++VZbZ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 137091F00936;
	Mon, 14 Dec 2026 23:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290478;
	bh=zIGYJJ+qaEW+SdmymfCWDR9wnjmpMwNRbB4QppqRcng=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J++VZbZ2b5Ew3LxprHZQfjyudtSMeCTrWSiJUz7eZMm+PcJ7l+/U1RKNRoaodSlYE
	 eFDOeX2I96Jp+2bbFXoz/MUwKb45Q2o9vWbPRiuIGsJIqdQ1DU+xiRmMIWgZ2PGM8o
	 YWAi20dk95hEiSREJ/OAFpXpWUjWQbVKQoh03PFP7Q0HK8QH5SnrF8QCV7ZlXlAuUE
	 /5Lt7KOgLa3DuZdw4ZW2X2hk4ywFi8ojdfIokki5Et0OqY5jAt7wdbNCixsDcRJ1eW
	 vINEb91SvXHf5aXa1+K0NlMlTIzEkw4WhrBb+g59d2JF7+q4YBl2aMFcaS2zUjYC0n
	 f695Ju47zAv7Q==
Subject:
 Re: [PATCH net-next v4 02/13] net: reserve extra TX headroom for local egress
From: netdev-bot+sashiko@kernel.org
To: tianyi@cloudflare.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, davem@davemloft.net,
 horms@kernel.org, dkeogh@amazon.com, hawk@kernel.org, daniel@iogearbox.net,
 dwmw2@infradead.org, dtatulea@nvidia.com, noren@nvidia.com,
 alasdair@mcwilliam.dev, willemdebruijn.kernel@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, magnus.karlsson@intel.com,
 dsahern@kernel.org, idosch@nvidia.com, ast@kernel.org,
 john.fastabend@gmail.com, donald.hunter@gmail.com, andrew+netdev@lunn.ch,
 corbet@lwn.net, skhan@linuxfoundation.org, shuah@kernel.org,
 rdunlap@infradead.org, leitao@debian.org, ast@fiberby.net,
 danieller@nvidia.com, kuniyu@google.com, bpf@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@cloudflare.com, nh-open-source@amazon.com,
 stephen@networkplumber.org, gustavoars@kernel.org, one-d-wide@protonmail.com,
 ameryhung@gmail.com, andrii@kernel.org, aroulin@nvidia.com,
 anilkaushikwireless@gmail.com, demosthenes.ra@gmail.com, eddyz87@gmail.com,
 emil@etsalapatis.com, hangbin.liu@linux.dev, ihor.solodrai@linux.dev,
 jiayuan.chen@linux.dev, jolsa@kernel.org, joe@dama.to, memxor@gmail.com,
 lirongqing@baidu.com, louis.scalbert@6wind.com, mkl@pengutronix.de,
 martin.lau@linux.dev, mkarsten@uwaterloo.ca, mattbobrowski@google.com,
 michael.bommarito@gmail.com, razor@blackwall.org, runyu.xiao@seu.edu.cn,
 song@kernel.org, linux@leemhuis.info, wang.zhan@smartx.com,
 yonghong.song@linux.dev, n0ps1edzz@gmail.com, bigeasy@linutronix.de,
 jlayton@kernel.org, tianyi.gao@linux.dev
Date: Mon, 14 Dec 2026 23:21:13 +0000
Message-ID: <179729047357.3136.17414301059599206774@kernel.org>
In-Reply-To: <09fe7ed045866211a272bc3cd028e5b77ece90ed.1796916434.git.tianyi@cloudflare.com>
References: <09fe7ed045866211a272bc3cd028e5b77ece90ed.1796916434.git.tianyi@cloudflare.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message understates the memory cost of the new
  reservation.
- [Low] The general description of tx_extra_headroom is broader than the
  code.

--

net: reserve extra TX headroom for local egress

This commit changes several local transmit paths to reserve
tx_extra_headroom through the netdev_get_alloc_headroom*() helpers.
Before, they used LL_RESERVED_SPACE() or needed_headroom. The paths are
the IPv4/IPv6 append_data paths, the IP_HDRINCL raw send paths, the
three AF_PACKET transmit paths and AF_XDP copy mode. The commit also
documents which packets get the extra reservation.

> AF_XDP and AF_PACKET with PACKET_QDISC_BYPASS skip TC egress, so they
> do not use the headroom of tcx programs. They reserve it anyway, so that
> the reservation depends only on the device. needed_headroom does the
> same, for example when a bridge sets the largest value of its ports on
> every port. This wastes up to 512 bytes per packet on these paths.

[Severity: Low]
Is "up to 512 bytes per packet" the real cost here?

The skb head is allocated with kmalloc. kmalloc_reserve_size() rounds the
request up to the next slab bucket with kmalloc_size_roundup().
__alloc_skb() then charges the rounded size to truesize, and so to
sk_wmem_alloc.

Take a 1514-byte Ethernet frame in xsk_build_skb():

    hr = netdev_get_alloc_needed_headroom(dev);
    hr = max(NET_SKB_PAD, L1_CACHE_ALIGN(hr));
    tr = dev->needed_tailroom;
    skb = sock_alloc_send_skb(&xs->sk, hr + len + tr, 1, &err);

Today hr is 64, so SKB_HEAD_ALIGN(1578) is 1600 + 320 = 1920 bytes, which
fits in kmalloc-2k. With tx_extra_headroom at 512, hr becomes 512.
SKB_HEAD_ALIGN(2026) is then 2048 + 320 = 2368 bytes, which goes to
kmalloc-4k.

__ip_append_data() behaves the same way for a 1500-byte fragment. hh_len
goes from 16 to 528, and the request grows from about 1856 to about 2368
bytes. The jump to the next bucket happens once the extra headroom is
larger than roughly 190 bytes.

So a near-MTU packet can use about 2KB more slab memory, and its
SO_SNDBUF charge nearly doubles. The same rounding applies on every
converted path:

  raw_send_hdrinc()
  rawv6_send_hdrinc()
  the three AF_PACKET paths
  xsk_build_skb_zerocopy()
  xsk_build_skb()

This includes packets that the egress program never encapsulates.

Could the commit message describe the cost in terms of the kmalloc
bucket and the truesize charge, rather than as 512 bytes?

> diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
> index f593b242da9cc..d728d26076c6e 100644
> --- a/Documentation/networking/netdevices.rst
> +++ b/Documentation/networking/netdevices.rst
> @@ -454,6 +454,10 @@ devices do not inherit it. It is not part of ``LL_RESERVED_SPACE()``, so a
>  packet that reaches the device with less headroom, such as a forwarded
>  packet, is not reallocated because of it.
>  
> +Packets built by ``__ip_append_data()`` or ``__ip6_append_data()``, raw
> +packets with ``IP_HDRINCL``, AF_PACKET and AF_XDP copy-mode packets reserve
> +``tx_extra_headroom``.
> +

[Severity: Low]
Should this paragraph also say which locally generated packets do not
get the reservation?

The start of the "TX headroom reservation" section says:

    tx_extra_headroom is extra headroom for locally generated packets. The
    stack adds it when it allocates such a packet for the device, so that
    headers pushed later, for example at TC egress, fit without a
    reallocation.

The @tx_extra_headroom kernel-doc in include/linux/netdevice.h has the
same wording: "Extra headroom for locally generated packets".

Even at the end of the series, several paths still allocate locally
generated packets for a specific device without the extra headroom:

  arp_create() in net/ipv4/arp.c
  igmpv3_newpack() and igmp_send_report() in net/ipv4/igmp.c
  the MLD send paths in net/ipv6/mcast.c
  ndisc_alloc_skb() in net/ipv6/ndisc.c

All of them still do:

    int hlen = LL_RESERVED_SPACE(dev);

TCP sizes its headroom with MAX_TCP_HEADER, which does not depend on the
device. The series also adds a selftest that checks TCP is unchanged.

Could the documentation and the kernel-doc say that TCP, ARP, IGMP, MLD
and NDISC packets are not covered?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796916434.git.tianyi%40cloudflare.com
