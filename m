Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796267897;
	b=DDEG/O4CaLRVNwuixpmFD9wluXTudc0t+2T6c9gftsPyJzuQHlZgjXEiJ35Ya/O1mZio
	 gpVMiMm8USywTsnzMHRIYOV5udkmIKIv676mOAeVmBVyGknAH5qCyGxY0C4gI5V9m0fYA
	 Wpx6TnTzLpleOhmFIZqxwPxlvhBXmKOu3HACpGbJs/+E1T9BiAAxOFiyw60HU5I8gGtl+
	 0Xh/vD3HDGEWHTy/9D4hKyuqXHC3fXKBcIwjB/SfsytkTeNhmSFBwKofQLa8IE7fk4So/
	 JE9fkMJpXteI17Km+CyEvcCglma4h91N33hRWPH2asQgDTiJ5bzICFBAP8SWc/NSbBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hOWd/EwiNzjW4tTB/OcD7lJZfCAdv4I2vvCiHjkTr8U=;
	b=nrKrXsA6X5248VaZEYGUuFFXh8wyjc9A4IzIfZVOogyANZW6y5IYIhfVnbpv387PlLWq
	 JWjHKuo5er0637+nq1sfqhKZ48Ai7FBiWnuY214uLkOnEmJAF8bhDKlSi0JVtHACLxj77
	 b0EEKyzYLfVEjo9hwoZ0KRSwAexz6OckVQWrgF1tF4oAWlfrz5ZduU0TwdvuMMebPAM/N
	 o+0A0xus7edGv4Z0YsC1Vrqe29lnbThx7q2eQqjZrwvimNeiODqt3RDPQU2/vGd4w/DIw
	 RQrWwmGeSUdE++vOA+LweTVt/BKHqxR4vY8QbRKCTzH6Frj27kQijTnIRckulwnbHfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dm8tNkm8;
	arc=fail smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6119606A681
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 03:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6119606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dm8tNkm8
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso3410222e87.3
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 19:18:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796267895; cv=none;
        d=google.com; s=arc-20260327;
        b=TKb/Jr3ysgQVBDZvwSQqdwnUJRbdAns1ALs6McqUAj/H9NCllYUJ+F8gsWSyTVzn3F
         us/xTxsNi9zU2DPVZ8iggcAHKbLhkMUzImD6YzKm7zEdyc3Uw0NMvQNnS2S5gvadSrAc
         VkVkIgybn33NtPbhLpq14Kb31BJfe1uJZ7l2TA+n9D7lxTcr2+tXGyMSliX4XvGengBG
         1r527GnZQwpA8AKVya4UxwKryVqnun3NzgRJdNvg6p2wOuGwrvSLPNEKfT1HBt7NTUNR
         2YULG419KmfmyoC6hkJ6SWFqSlihabYJPrd+DebZoWMCT5qStCLoIxrM1GKrqOmZi8b3
         m/ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hOWd/EwiNzjW4tTB/OcD7lJZfCAdv4I2vvCiHjkTr8U=;
        fh=xlj+A156e1yeYgiaWsV0gt1YfPpyMkVCA1pZtl4otMo=;
        b=QlOzbSKy5X+QnTyCr9ubg8uR6nxUnkKsHnrd0DY1Qq9pTN0FiLdSYY34bUL/sowxIG
         UzfCGJsk/UWRe0NVzAuVzz8vsmxyhmR2gmwJGmotCTkUnq8lmQi+3GzgJdIypiBtZ1dN
         Z5DkmMG6koWC+a527EUFnnPoiB8ZctndS0rdnrggAn2da/aJAg/nbdlNr+l8JZyynSoF
         /XtykvTEHkbPklNIrZZNku5NeXkyt/KXz2/KZdASf7FdS6XdAxaJHsghHzunxoFiLp8o
         2C3TEh8Wr3pvj8OXAw2gHWVvFMxhUk3OfPl/LhuIHYJQ1kdpGxAD6AWyMxJIGd6ITMsM
         vGVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796267895; x=1796872695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hOWd/EwiNzjW4tTB/OcD7lJZfCAdv4I2vvCiHjkTr8U=;
        b=dm8tNkm8W4EO0ZJZV7bd7GyJ9BwnnxZc923LXSvQa8neIOqqE/GO1RnMiW2tZhiFgs
         5hCtXLDJVkxVr6aWhBuv/AvkydX2x71i76XTfqYwDOWRWyN+1ESSqYG5x74V7RmdjlPl
         6hQTrxuWnEwerTp7o1GOYCs/VtOO7l+7lm8Yyl+czWoRKrDveglVzOL8Ns+ayxC1pKlC
         Wh/usCdK/rF229jhxOHwU8xoxLhShzD8s2pVMr+zdlPHs96OioacxaocKj5HYs/wdiMl
         69d6cBZrtWca6RTMnALtdvh/NN965Q6dAiOQq6DOwDWr9stzF+Ek5E5VGNks7oTLBDim
         nhIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267895; x=1796872695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hOWd/EwiNzjW4tTB/OcD7lJZfCAdv4I2vvCiHjkTr8U=;
        b=LpgUPnIeuTxi4nLMkKHTGxqm15vswNsOgoSsU0rCfMWbpsk0fc99cm17/MVAqFUDwD
         Z/7x3acDeOcQrhmdDwGzg/jb/kc6gmkIRUbNN7PEOI42D3wRRQG+cMTSBw3mGL/62xFk
         TTnv1K1mVJeAlONkR+fFptkjQDBoJrjivPri9Ko2l1bvuOMXpBA2fhnSURdkZFGcrlqA
         V3xQMuV2o5t6zkTlc41UYoLjVh+TKIVybsIUcNNuLBXTU7ybmYeBpwCU5zBnO+YyYD0A
         UWs9SWzaVVfOZQQOpaJqfb53UW9mLjeLM8v2XgO+ZRrjZ1u/HM5eT6q+1EXDKl2FLFO9
         bnfw==
X-Forwarded-Encrypted: i=1; AL+hErFD9cXcXuAmpEwevapoQuU6silCbavvk4P2kRj3FyqZJu2qNdUAP9owr5XQr9eigw0wrf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bGQOxcwLoFoBWHqpN4qdwSgT91E14QJH+5IfhNN+Z7DXzx40D
	kWdl1v7i0Qs76VXUigOj/hbpb0OiUkF4DTSVZL6JtwLr0CuIK9rtl2deuV+J11NTErIdhqMMkyX
	+PAvSpZMqofXmsThjks3p9i6sch0wuG4wM4+QrQVH
X-Gm-Gg: AZFdTZcwQa4cShLONk9aDtQC0XsEomCilFtbSAZmg7qChu8YrY0kke6UZhSZtiWjKcr
	WTtGmnBajTGQzwKGutNzj0rcF+/2sxFy32Uu7s8Lo6O2lW/MrEHX7e5QtU6e63H0EqMLgN24HAf
	8Z5oXwx8zuWC6buvNkILyC3e+YJ+qWd0Y0zKjjf8lWvwu5WMBrys5cdq0vuNBv2K9lLAK8kr66R
	/HBRmZDsVCF4my6kafImMdDF8ThJ5AAuhZWGsDcBMFk8QfLjpm/zMJoXfVmbAyvwz3Xi/Ql5LBU
	A6TEhcwRlV3fcD9E0cfpFt0WjmQpONIYgZcoUW85bB7DTMFYDuh10eiNHkYSdsxW/uhFPFd/Jhk
	qvuJKJkliUxam7uGqz7Msg5raf/Dj2AjD6+TQJ2Hvpd16Zgez9jb2zL7Mqk6Gu/HQxB3FvdiyGu
	//Hx5KCxTxFNcrBBCPBjsQVd718WsfDJmyIrgPiDPtclZCeRLQ2UXzaK7e49pQ6qCdZzyNAs4z+
	CMPYBTYJMXapXWxA0CJ3CKBwEGTT443FS4=
X-Received: by 2002:a05:6512:10c7:b0:5c0:d102:8374 with SMTP id
 2adb3069b0e04-5c1bc7fbfafmr12739613e87.17.1796267894294; Wed, 02 Dec 2026
 19:18:14 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124175824.60470-1-tianyi@cloudflare.com> <20261124175824.60470-10-tianyi@cloudflare.com>
In-Reply-To: <20261124175824.60470-10-tianyi@cloudflare.com>
From: Willem de Bruijn <willemb@google.com>
Date: Wed, 2 Dec 2026 22:17:37 -0500
X-Gm-Features: Aa3M54o8iak_kNb5iO4u8gh5q1OKzDB_lCWolZBcAfgBHnE7L77k9DxCsrD65TM
Message-ID: <CA+FuTSc4e4eVR6My20uUynjMQ8sPPLoj4iT1oJ4BAF3RJuSMJw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 09/11] veth: add VETH_INFO_TX_EXTRA_HEADROOM
To: Tianyi Gao <tianyi@cloudflare.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, David Keogh <dkeogh@amazon.com>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	David Woodhouse <dwmw2@infradead.org>, Dragos Tatulea <dtatulea@nvidia.com>, 
	Nimrod Oren <noren@nvidia.com>, Alasdair McWilliam <alasdair@mcwilliam.dev>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Magnus Karlsson <magnus.karlsson@intel.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Alexei Starovoitov <ast@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Breno Leitao <leitao@debian.org>, 
	=?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>, 
	Danielle Ratson <danieller@nvidia.com>, Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	kernel-team@cloudflare.com, nh-open-source@amazon.com, 
	Stephen Hemminger <stephen@networkplumber.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"Remy D. Farley" <one-d-wide@protonmail.com>, Amery Hung <ameryhung@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Andy Roulin <aroulin@nvidia.com>, 
	Anil Kaushik <anilkaushikwireless@gmail.com>, Demos Ra <demosthenes.ra@gmail.com>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Hangbin Liu <hangbin.liu@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Joe Damato <joe@dama.to>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Li RongQing <lirongqing@baidu.com>, 
	Louis Scalbert <louis.scalbert@6wind.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Martin Karsten <mkarsten@uwaterloo.ca>, 
	Matt Bobrowski <mattbobrowski@google.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, Song Liu <song@kernel.org>, 
	Thorsten Leemhuis <linux@leemhuis.info>, Wang Zhan <wang.zhan@smartx.com>, 
	Yonghong Song <yonghong.song@linux.dev>, Zhou Qiuyue <n0ps1edzz@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jeff Layton <jlayton@kernel.org>, 
	Tianyi Gao <tianyi.gao@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:59=E2=80=AFPM Tianyi Gao <tianyi@cloudflare.com>=
 wrote:
>
> Packets that a namespace sends through a veth pair can be encapsulated
> on another device, for example by a program at TC egress of the host
> uplink. The veth device cannot see this, so the packets are reallocated
> on the uplink.
>
> Add VETH_INFO_TX_EXTRA_HEADROOM, so that the CNI plugin can set the
> headroom for both devices when it creates the pair. It cannot be changed
> later, like IFLA_NETKIT_HEADROOM.
>
> Store the value in struct veth_priv, and add ndo_get_tx_extra_headroom
> so that the core reads it whenever it recalculates tx_extra_headroom.
> The value cannot be written to tx_extra_headroom itself, because the
> core recalculates tx_extra_headroom from scratch when XDP on the peer
> or a program at tcx egress is attached or detached. A new field in
> struct net_device would also work, but it would grow struct net_device.
>
> IFLA_NETKIT_HEADROOM, added by commit b9ed315d3c4c ("netkit: Allow for
> configuring needed_{head,tail}room"), is similar but differs in two
> ways:
>
> - it is the total headroom of the device and sets needed_headroom;
> - it is a u16. The new attribute is a uint, as commit 374d345d9b5e
>   ("netlink: add variable-length / auto integers") recommends.
>
> Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
> ---
> The iproute2 patch for VETH_INFO_TX_EXTRA_HEADROOM will be posted after
> this series is accepted.
>
> v2:
> - New patch, replaces IFLA_TX_EXTRA_HEADROOM for headers pushed on
>   another device (Willem, Stephen).
> ---
>  Documentation/networking/netdevices.rst |  5 +++
>  drivers/net/veth.c                      | 44 +++++++++++++++++++++++++
>  include/linux/netdevice.h               |  5 +++

veth and core networking code should be split.

a callback just for this is unfortunate.

>  include/uapi/linux/veth.h               |  1 +
>  net/core/dev.c                          |  3 ++
>  5 files changed, 58 insertions(+)
>
> diff --git a/Documentation/networking/netdevices.rst b/Documentation/netw=
orking/netdevices.rst
> index 280ad3bf5559..a427e445ba35 100644
> --- a/Documentation/networking/netdevices.rst
> +++ b/Documentation/networking/netdevices.rst
> @@ -464,6 +464,7 @@ values:
>  * ``XDP_PACKET_HEADROOM`` (256 bytes) minus ``needed_headroom``, when th=
e
>    peer of a veth or netkit device has an XDP program
>  * the headroom that the programs at tcx egress of the device declare
> +* ``VETH_INFO_TX_EXTRA_HEADROOM`` of a veth device
>
>  The kernel updates ``tx_extra_headroom`` when an XDP program is attached
>  to or detached from the peer, to reserve the headroom that XDP needs.
> @@ -485,6 +486,10 @@ tail call targets, freplace programs and programs at=
 tcx ingress are
>  ignored. Loading a program whose tag is above 512 or does not parse fail=
s
>  with ``-EINVAL``. Loading a program with two tags fails with ``-EEXIST``=
.
>
> +``VETH_INFO_TX_EXTRA_HEADROOM`` is for headers that are pushed on anothe=
r
> +device, for example at TC egress of the uplink. It is set for both
> +devices of a veth pair when the pair is created.
> +
>  NETDEV_INTERNAL symbol namespace
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
>
> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 2051f6e04432..973040c371dc 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -77,6 +77,7 @@ struct veth_priv {
>         struct bpf_prog         *_xdp_prog;
>         struct veth_rq          *rq;
>         unsigned int            requested_headroom;
> +       unsigned int            tx_extra_headroom;

u16 to be consistent with tx_extra_headroom in net_device?

consider reducing both even to 8b to minimize overhead (even if it
fits in holes today, that is opportunity cost).
>         netdevice_tracker       peer_tracker;
>  };
>
> @@ -1548,6 +1549,13 @@ static void veth_set_rx_headroom(struct net_device=
 *dev, int new_hr)
>         rcu_read_unlock();
>  }
>
> +static unsigned int veth_get_tx_extra_headroom(const struct net_device *=
dev)
> +{
> +       const struct veth_priv *priv =3D netdev_priv(dev);
> +
> +       return priv->tx_extra_headroom;
> +}

Let's avoid this complexity with the added callback.

If all sources just add their length, then they can also subtract it
unconditionally.

Downside is some overallocation, e.g., in the case of XDP. Is that
problematic, does it cause a fall-over to a next bigger buddy
allocator order?

If the issue is that needed_headroom can change between XDP adding and
removing with it, then perhaps keep an extra net_device field just for
xdp_headroom instead. Easier done if both can be u8 (words, for
instance).

Then the arithmetic between needed_headroom, tx_extra_headroom and
xdp_headroom has to be done on every allocation, but they're all
adjacent and two adds are not expensive.




> +
>  static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
>                         struct netlink_ext_ack *extack)
>  {
> @@ -1699,6 +1707,7 @@ static const struct net_device_ops veth_netdev_ops =
=3D {
>         .ndo_set_features       =3D veth_set_features,
>         .ndo_features_check     =3D passthru_features_check,
>         .ndo_set_rx_headroom    =3D veth_set_rx_headroom,
> +       .ndo_get_tx_extra_headroom =3D veth_get_tx_extra_headroom,
>         .ndo_bpf                =3D veth_xdp,
>         .ndo_xdp_xmit           =3D veth_ndo_xdp_xmit,
>         .ndo_get_peer_dev       =3D veth_peer_dev,
> @@ -1800,6 +1809,7 @@ static int veth_newlink(struct net_device *dev,
>         struct net *peer_net =3D rtnl_newlink_peer_net(params);
>         struct nlattr **data =3D params->data;
>         struct nlattr **tb =3D params->tb;
> +       unsigned int tx_extra_headroom =3D 0;
>         int err;
>         struct net_device *peer;
>         struct veth_priv *priv;
> @@ -1822,6 +1832,10 @@ static int veth_newlink(struct net_device *dev,
>                 tbp =3D tb;
>         }
>
> +       if (data && data[VETH_INFO_TX_EXTRA_HEADROOM])
> +               tx_extra_headroom =3D
> +                       nla_get_uint(data[VETH_INFO_TX_EXTRA_HEADROOM]);
> +
>         if (ifmp && tbp[IFLA_IFNAME]) {
>                 nla_strscpy(ifname, tbp[IFLA_IFNAME], IFNAMSIZ);
>                 name_assign_type =3D NET_NAME_USER;
> @@ -1843,6 +1857,9 @@ static int veth_newlink(struct net_device *dev,
>
>         netif_inherit_tso_max(peer, dev);
>
> +       priv =3D netdev_priv(peer);
> +       priv->tx_extra_headroom =3D tx_extra_headroom;
> +
>         err =3D veth_init_queues(peer, tbp);
>         if (err)
>                 goto err_register_peer;
> @@ -1876,6 +1893,9 @@ static int veth_newlink(struct net_device *dev,
>         else
>                 snprintf(dev->name, IFNAMSIZ, DRV_NAME "%%d");
>
> +       priv =3D netdev_priv(dev);
> +       priv->tx_extra_headroom =3D tx_extra_headroom;
> +
>         err =3D veth_init_queues(dev, tb);
>         if (err)
>                 goto err_register_dev;
> @@ -1898,6 +1918,8 @@ static int veth_newlink(struct net_device *dev,
>         rcu_assign_pointer(priv->peer, dev);
>         netdev_hold(dev, &priv->peer_tracker, GFP_KERNEL);
>
> +       netdev_update_tx_extra_headroom(dev);
> +
>         veth_disable_gro(dev);
>         /* update XDP supported features */
>         veth_set_xdp_features(dev);
> @@ -1940,9 +1962,29 @@ static void veth_dellink(struct net_device *dev, s=
truct list_head *head)
>  }
>
>  static const struct nla_policy veth_policy[VETH_INFO_MAX + 1] =3D {
> +       [VETH_INFO_UNSPEC]      =3D { .strict_start_type =3D
> +                                 VETH_INFO_TX_EXTRA_HEADROOM },
>         [VETH_INFO_PEER]        =3D { .len =3D sizeof(struct ifinfomsg) }=
,
> +       [VETH_INFO_TX_EXTRA_HEADROOM] =3D
> +               NLA_POLICY_MAX(NLA_UINT, NETDEV_TX_EXTRA_HEADROOM_MAX),
>  };
>
> +static size_t veth_get_size(const struct net_device *dev)
> +{
> +       return nla_total_size(sizeof(u64)); /* VETH_INFO_TX_EXTRA_HEADROO=
M */
> +}
> +
> +static int veth_fill_info(struct sk_buff *skb, const struct net_device *=
dev)
> +{
> +       const struct veth_priv *priv =3D netdev_priv(dev);
> +
> +       if (nla_put_uint(skb, VETH_INFO_TX_EXTRA_HEADROOM,
> +                        priv->tx_extra_headroom))
> +               return -EMSGSIZE;
> +
> +       return 0;
> +}
> +
>  static struct net *veth_get_link_net(const struct net_device *dev)
>  {
>         struct veth_priv *priv =3D netdev_priv(dev);
> @@ -1971,6 +2013,8 @@ static struct rtnl_link_ops veth_link_ops =3D {
>         .policy         =3D veth_policy,
>         .peer_type      =3D VETH_INFO_PEER,
>         .maxtype        =3D VETH_INFO_MAX,
> +       .get_size       =3D veth_get_size,
> +       .fill_info      =3D veth_fill_info,
>         .get_link_net   =3D veth_get_link_net,
>         .get_num_tx_queues      =3D veth_get_num_queues,
>         .get_num_rx_queues      =3D veth_get_num_queues,
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 2486b0d10474..94acbf3ea581 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -1416,6 +1416,9 @@ struct netdev_net_notifier {
>   *     appropriate rx headroom value allows avoiding skb head copy on
>   *     forward. Setting a negative value resets the rx headroom to the
>   *     default value.
> + * unsigned int (*ndo_get_tx_extra_headroom)(const struct net_device *de=
v);
> + *     Return the headroom that the device adds to tx_extra_headroom.
> + *     The caller must hold RTNL and be under RCU read context.
>   * int (*ndo_bpf)(struct net_device *dev, struct netdev_bpf *bpf);
>   *     This function is used to set or query state related to XDP on the
>   *     netdevice and manage BPF offload. See definition of
> @@ -1688,6 +1691,8 @@ struct net_device_ops {
>                                                        struct sk_buff *sk=
b);
>         void                    (*ndo_set_rx_headroom)(struct net_device =
*dev,
>                                                        int needed_headroo=
m);
> +       unsigned int            (*ndo_get_tx_extra_headroom)(
> +                                       const struct net_device *dev);
>         int                     (*ndo_bpf)(struct net_device *dev,
>                                            struct netdev_bpf *bpf);
>         int                     (*ndo_xdp_xmit)(struct net_device *dev, i=
nt n,
> diff --git a/include/uapi/linux/veth.h b/include/uapi/linux/veth.h
> index 52b58e587e23..04cb408e5b3a 100644
> --- a/include/uapi/linux/veth.h
> +++ b/include/uapi/linux/veth.h
> @@ -5,6 +5,7 @@
>  enum {
>         VETH_INFO_UNSPEC,
>         VETH_INFO_PEER,
> +       VETH_INFO_TX_EXTRA_HEADROOM,
>
>         __VETH_INFO_MAX
>  #define VETH_INFO_MAX  (__VETH_INFO_MAX - 1)
> diff --git a/net/core/dev.c b/net/core/dev.c
> index dd34daf5f3b4..76007f788bdf 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -10693,6 +10693,9 @@ static void __netdev_update_tx_extra_headroom(str=
uct net_device *dev,
>             needed_headroom < XDP_PACKET_HEADROOM)
>                 tx_extra_headroom =3D XDP_PACKET_HEADROOM - needed_headro=
om;
>         tx_extra_headroom +=3D tcx_tx_extra_headroom(dev);
> +       if (dev->netdev_ops->ndo_get_tx_extra_headroom)
> +               tx_extra_headroom +=3D
> +                       dev->netdev_ops->ndo_get_tx_extra_headroom(dev);
>
>         WRITE_ONCE(dev->tx_extra_headroom,
>                    min(tx_extra_headroom, NETDEV_TX_EXTRA_HEADROOM_MAX));
> --
> 2.56.0
>
>
