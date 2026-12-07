Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679560;
	b=qJSugJAMt5VWN8VfWNl/QB2fsdOozyAaGfo38MwC8xKV9u94L6JDFI13+jgYMaVXW4Eu
	 8OuQ1QxzgsIAV2ZrFWQxYV+qBLAVSXSdRXtEidMKjMQ6L5cNE7DpCclI1rTcF2+vmPH05
	 olqORDYKD+5ektAdR1cVelNly+9lb7Ut5B3TxRW+SrXfsQA8jvPSFXJI6jnK2dXJ+lSRt
	 VoBQxjtfdQghvzIYxwrtbxWpJ44DVv7rHWW3chN70Sw3m+Au29Zm/etWYVdiElu1nVN0i
	 CDckPYLXTCzwIFhAQ2jatILUt1bJr9Dq0Rh1lYUX8i5sIbSGY55LTfYiZC6JkL2vXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/F4voRpFwkC+coBnZlz5oi+kt/GuD+xMi8+V2SCxre0=;
	b=0H5MVmZFeB8Zy6vGRD2dPPPBcHfqITX+gCS7KEfppziXzQ5XhgmBbMisHsKcj1YOxtKt
	 BHaD7wuxui4vPHLZ+kNVL4NLu+WLzCDDJzn8r5WJUVIhRj5dWyPmg9ct1H+iz1B+BTW4u
	 CvxdOi5OnqWqjlCfCNz5rXmHrIV3LGn6/CgDPwYChwgcT3L9hrLY4pYiM6xwWEjHi5r4Y
	 HTUSmvSTxNxuqiaMMm5rIC2h2rui+ZY7C/UgTwaswTE8c0Yx6CCugHpTDk2GwsDpk5YxB
	 0i2lIK5IFo9DYy5GLHCq5fGAfWWdptemt5Acsry3AR+BpcdGlfNIXfm4SdSsi19vWWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HxvGdIpb;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A123606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 21:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A123606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HxvGdIpb
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26274265e9.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 13:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796679558; x=1797284358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/F4voRpFwkC+coBnZlz5oi+kt/GuD+xMi8+V2SCxre0=;
        b=HxvGdIpb/Tse+FMF6n9gJ1Jf8CaD0D9x9Mxybm/6N5NxUmJmv92Wr9XsyjO/odCven
         XuiY3mAt/jqAgJxAYqOGI/fNPzAGZE/Onbk1LZyzRIzyhPtJ9KRIXDwt+fHGbCzgckpx
         mBBrX6rwpBX6J34cPksTJTvzCXWChCInfDRFw5VbJcSsA0mv91fZzesbk1UOOLn56Mq3
         C4OjjrNM3vaVk3HEWKV7gDlFY9RwwCNUC2LgC1yNHEs48oLVQOYg2iiYKGcIyLUKoSI4
         Q5ig4hJKdjaKX25L814oflF8N6wNuqvS/VO5mAMJoW9BuXOhQ155xDqMblDXFQI6aC1r
         SEWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679558; x=1797284358;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F4voRpFwkC+coBnZlz5oi+kt/GuD+xMi8+V2SCxre0=;
        b=Qkbe7HNCxDmpu2Ws34KIW1m5sGKOpAi1wlCQr8Mc+e3MP8ScYCZADpfrrVWT8tqwXl
         uP/lwv9ST8lWvbv7UoaQQmlO+U57ZLUgnkv+O4cthZ45/uuMlLVqkcutFBhp08yvlL5J
         jFXrLpevoMCCP0FI/x0zJfKWxiwy3C+DLQJ5ar/cQ9Ho6dxGhDDUDLUaqYclc9O8nVLJ
         g1nRpFw/0Hr41HFqCOKD0mu9wTxLMvMl2vqXTbdwwomiXmRukVSt8dkiVPRV2l1clsCF
         zZgQrp74XjIw5aYEpClkiHrOPwygHzhBSU3M/3qwzjMSPaBq9g7yOCy7Qmb3jZk50qvm
         nz/Q==
X-Forwarded-Encrypted: i=1; AL+hErEz1Xr5HxCrDOzSti1vDIhxm385KZKdMtjbHPEKx3cPRBoLQZulN1lvdacA1o8DQyencug=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g0tDoOPMYOt96SSoUNOPoczNDq0FaISzTr6gB3uAMFb3T2H80
	oI5628vT4PecFeWZ+dE9lMhxq9ty0Fi3jodhLH7QYGsAXrMslY/cBgg5vsbroUHAkZA=
X-Gm-Gg: AZFdTZfrqpW2cAkgFsxeb36UQWff5snLx4CP+XcfhkIv6oHDew7wnWRpg+m3P/UpIYP
	0F1OIiecteV4LJwQ67VpqiMJJjWMa40dexoOf7FTtS1l6nom/aAwv+Bxiw2nrvIjZdktDw6VXQk
	vmpoekB0uLY8+0IbAgLI0Ngq7HC5iN6E8iy7DY/eTIq14VJ+xRT2q8GnJyMLc9trGrNVcfjwTxg
	fO1LPe7TOYcNdIfjYp2P+zq+66ixPjt6hz0AJSvg6cJBfD/S97yZHQWdQumfsSCzpMPIdkgpL0X
	FY0y3SmYM/+fdv/B77Nwazo6/BYO9GBKNC96Clk/jfi1ctdIGo4kcaWwfCNOQ5P/6P2gSzq67iM
	2toH9CIQv5KB0GGgwoBj5qcbPUsb75aRBwb5qVdKxXuyf8dE+kKxvWm5EYFmmnxgTBd52NWNQZA
	Kw5k647quQOmTf2U/iQPZ1fVF0o+zEddoBzIH9aI+jH0ZaMxj57VTww6rJbOht/6QvJjBraXDFS
	N5Cf25+uyeMJ73dJ6VycK+gI//QxCSDLhwsIY6pkhBY60ss4kvSEBLUa+tP+mXkbaEYh17G5+zi
	L+bmKA8IQNqObk6N3zNDEOFlSVNCaODx9Kc8e1aZWpvywDRcjt5H8Tv7yzIV42en1njoCP/tYpA
	t2Y0=
X-Received: by 2002:a05:600c:8b67:b0:4bb:e1f0:1fd6 with SMTP id 5b1f17b1804b1-4bbeb6fbfa9mr256704225e9.4.1796679557937;
        Mon, 07 Dec 2026 13:39:17 -0800 (PST)
Received: from L9JK9NPFH9 ([104.28.20.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c01020sm15462415e9.15.2026.12.07.13.39.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:39:16 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>
Subject: Re: [PATCH net-next v3 09/11] veth: add VETH_INFO_TX_EXTRA_HEADROOM
Date: Mon,  7 Dec 2026 21:39:05 +0000
Message-ID: <20261207213905.78690-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <CA+FuTSc4e4eVR6My20uUynjMQ8sPPLoj4iT1oJ4BAF3RJuSMJw@mail.gmail.com>
References: <20261124175824.60470-1-tianyi@cloudflare.com> <20261124175824.60470-10-tianyi@cloudflare.com> <CA+FuTSc4e4eVR6My20uUynjMQ8sPPLoj4iT1oJ4BAF3RJuSMJw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Willem,

Thanks for the review.

On Thu, 3 Dec 2026 03:17:37 +0000, Willem de Bruijn wrote:
> On Tue, Nov 24, 2026 at 12:59 PM Tianyi Gao <tianyi@cloudflare.com> wrote:
> > ---
> >  Documentation/networking/netdevices.rst |  5 +++
> >  drivers/net/veth.c                      | 44 +++++++++++++++++++++++++
> >  include/linux/netdevice.h               |  5 +++
>
> veth and core networking code should be split.
>
> a callback just for this is unfortunate.

I will remove the callback in v4. This also removes the core code
from 9/11, so it changes only veth.

> >         unsigned int            requested_headroom;
> > +       unsigned int            tx_extra_headroom;
>
> u16 to be consistent with tx_extra_headroom in net_device?
>
> consider reducing both even to 8b to minimize overhead (even if it
> fits in holes today, that is opportunity cost).

See below.

> > +static unsigned int veth_get_tx_extra_headroom(const struct net_device *dev)
> > +{
> > +       const struct veth_priv *priv = netdev_priv(dev);
> > +
> > +       return priv->tx_extra_headroom;
> > +}
>
> Let's avoid this complexity with the added callback.
>
> If all sources just add their length, then they can also subtract it
> unconditionally.
>
> Downside is some overallocation, e.g., in the case of XDP. Is that
> problematic, does it cause a fall-over to a next bigger buddy
> allocator order?

Yes, if needed_headroom is not 0. For example, a bridge with a vxlan
port sets needed_headroom to 64. A fixed 256 on top of that gives 320
bytes of headroom, against 256 in v3. Then an IPv4 UDP packet needs
kmalloc-4096 instead of kmalloc-2048 from a payload of 1350 bytes. In
v3 this starts at 1414 bytes. For IPv6 the two limits are 1337 and
1401 bytes.

Jesper suggested 192 instead of 256 for generic XDP and veth [1]. With
192 in total, every payload up to 1472 bytes stays in kmalloc-2048,
with or without the bridge. That is a separate change, so I will keep
XDP_PACKET_HEADROOM in v4.

> If the issue is that needed_headroom can change between XDP adding and
> removing with it, then perhaps keep an extra net_device field just for
> xdp_headroom instead. Easier done if both can be u8 (words, for
> instance).

Yes, openvswitch changes it in ovs_update_headroom() under ovs_mutex
only. So needed_headroom can change at any time.

I will take this approach in v4. The XDP part moves out of
tx_extra_headroom into a new xdp_headroom field next to
needed_headroom. tx_extra_headroom, xdp_headroom and the copy in
veth_priv are all a u8 in units of 4 bytes.

> Then the arithmetic between needed_headroom, tx_extra_headroom and
> xdp_headroom has to be done on every allocation, but they're all
> adjacent and two adds are not expensive.

An XDP attach on the peer sets xdp_headroom to 256 bytes, and a
detach sets it to 0. Each allocation reserves, in bytes:

    min(max(needed_headroom, xdp_headroom) + tx_extra_headroom,
        needed_headroom + 512)

needed_headroom is read at each allocation, so a later change takes
effect at once.

The extra headroom, XDP part included, is at most 512 bytes, as in
v3. Any number of tcx programs can still be attached.
tx_extra_headroom is the veth attribute plus their tags, capped at 512
bytes.

veth writes its attribute to tx_extra_headroom once, when it creates
the pair. tcx keeps the capped value it added in struct tcx_entry, so
a detach subtracts exactly what it added. For example, a veth
attribute of 128 and two tcx tags of 256 give 512, and a detach of
both gives 128 again. Therefore the core no longer needs the callback.

The maximum of 512 bytes is 128 units. veth rounds up an attribute
that is not a multiple of 4, and reports the rounded value. tcx
rounds up the sum of the tags.

I will also convert xdp_helper to getopt (4/11) as suggested, and keep
the BPF maintainers in Cc.

Let me know if you have any questions on the plan. I plan to post v4
later this week.

[1] https://lore.kernel.org/all/afe441ca-d616-4132-ae68-95d3ae5e111f@kernel.org/

Thanks,
Tianyi
