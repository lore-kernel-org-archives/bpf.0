Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623536;
	b=2iJ3o+gJkydrQPHiy2NGM2Qyv5M4jn2WiKd//UQ/TNIQZBFlP2Zn2ae/FooSiiajU5n6
	 n5MyhlcrybzXZHH2SOGvmCi3vm85F+cLmLtR/Z2zsqMIJ4IZqRgHwYvrPNVErj8vmdpNK
	 ZiG9GHRdtlmrERTr45sLZkYibpglriH5s3wMrfYCGcd1H+7DbQmpEYWKLy/WflJ8UbeL7
	 N8vXtgFGjy1slZ2wlTTmZVf1MJbXVE0+kALkV9r+DffSPGwj0/c67aEQTKuCvOB7LzxyM
	 egMoXn7vw0fOyiVtw7OwATTWOMDQJXv2+MdrH6fb1Mt3QH9ZaBqzmh0lUtKMfqYczug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
	b=dlRbgnO7y4nryoEabu1aniI8QXZj8lWJqE6Eu+SjvcmhIQEc8/DQsKWdwD49WbBOt4i4
	 BDAtAUxkENMIzJ0umlbVzN88F/OeSXt+kJqmbNR0In3tZHt7iGQjkBScOcyDnpDsNJBNk
	 Y02WzkPJYX5uGBPTYiHukMPAj/E7kDEkeZruJlfLPvJMqp3jHDtHlSEenvvhIpRK3lYI4
	 zhQ5oZwiWeOCKSVwD7LBsUp5ipuQwudlvp/dCNXGW6xcYkjwZbS1JF/jPA19G7Do0PpXu
	 ie8SNq1abfBKEi/qheVkZMhc0+coYeXPKNI/uFol2DULnhz3xsUVHdkcE8Ct4ihO//A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmQmrBwv;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A669606A685
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 06:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A669606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmQmrBwv
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1638833a91.3
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 22:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623534; x=1797228334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
        b=AmQmrBwv4TitskPVWGon1ruBrMvPGduVXlO6hpYd5Y2vfGn7unbBbaSa/W8UriTm00
         oxgviLuCY0JWw/fKv9TqqWL6yUqBtonSwpjenK/cbktMCvexQfoVCqeErKkawmgY5sLK
         rnFIHzKr7MrJotGw5xHLthSq0Zuc6J2sRjYWA8uvPQXMSZpPtQYHp+kcplaCZHivu68j
         kz3IGs/6sIqe5vczIOOjNsvTczbEcKqhiEHYrC1VdhF5FOA/PkTBpJnWvEQDU2hgk0ys
         o2+ddk/C4kC7rar8KFnlr5lfX8wyNg8RSAaAyQF+kQVfiZXPugZOyt1bv6IP9h3YztFq
         1gbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623534; x=1797228334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1N1NQAt0sa8jV8f694uoKMtbKYFudrvGIl0fouTcBX0=;
        b=KERYfExX5Dt4vmgMrJ86CLHitD4oM4T089vTRAe6vEHHucvCopBw9CgtjVXd/SyuYU
         fyePlqgmqnOutbgvCExtjttXpCoD6L3qlRhE8vkRbIFQ4dyTgpt3G2z0QK/s6NKecIuS
         EgbJiLrU4647o1R0tMDvvc42alEijTCRgkiaYU34zVG37ny4lfHMx8FqeTgq0vRQShnl
         8Ly1Z8c0NUHpfCpwWZqFWLTXS/4hnvZ2zLfdWrhujJn0Fxn7sR9Iit0pFfOjqEipjuz5
         m5r8oADizqtkhVUnrV/oAjrfjnG8zL/yQHiYsB5wsiQ8StoNzcX01+aRpZx4vjOvJGDz
         bFFQ==
X-Forwarded-Encrypted: i=1; AL+hErE2Pmv3TpQNvlBCR8yQ6IdmPvmGeCARyT1tMx2fJ5o8g3t1/dNmf+NuDcK90XgL3BQqnfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsjPRUwBrkC9QIW1rX8XFUkk7xY90XL5coLjUIOY80oY6iCQHM
	UEXjFF88P+FrCTSFM4RWxQ/I4n5QaIwGmh+lD+ARscGRbxhFATgUmVOl
X-Gm-Gg: AZFdTZe4yEdmelYVI7FOdrBBt1jq3pYsBHo/et955Izb2B8VXGEYvk+19qTHzRCOzKI
	ppMGB5hBfbJkKpgHnTKVk1lojS7VS29maYItw6fFxyvzNHUifyVXTSW515/BwDDq8uoYdkTrs6E
	VholjCU8idT0gfXicXHga8b39dvpG5XPZv/Yb+VPe+qUzmz2HsMw5JshdII5xlDQnJuWfUcHiVu
	U1d7eiUt+h9Brumz394ZZzKStT3heMuWg7yxaWj7eXZqcHbfpMm4Gl6vp1MPsuTVWJx7+wmz+3u
	oUqaJZvc3/x54mMkmtY3BbwRuANNmcBqunpuhM80lz4KFBCtTp5C9wfVmSocBlTGYKb8sIjaZhr
	qFjPa2Dps55vpFAo6N5OzNV7T7AdM+kzeXi1urr024wrH+dhQwtcIOGLeDkhB4Dic2hlORpoiic
	mB7i7MADAgdJKke4zgNYlkX1KOnThSOz3E1kyiCl7b1Zf+R2ImKPgMoHwsQ3wKT/a5zZGQ9656G
	OAepCud/fR114x5ttNimKYAAj8k+7b2t32HEhHY919RSzUYmvZy8F7ynAbPD3KzytbTg/V1decC
	vsZ9Sut/NPUGLl4NIUj4jaX+fRSTneyjM6/vKJ8Ro/drjya3N51l+mlex/rdsw==
X-Received: by 2002:a17:90b:58c6:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b5e0537a88mr8374185a91.8.1796623533521;
        Sun, 06 Dec 2026 22:05:33 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e1::1133? ([2620:10d:c090:400::5:2e46])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168f6d43sm6196511a91.4.2026.12.06.22.05.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 22:05:33 -0800 (PST)
Message-ID: <49123dd6-86b4-4e3b-a9c5-47d462f49954@gmail.com>
Date: Sun, 6 Dec 2026 22:05:31 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 0/6] e1000e: add XDP support
To: Matteo Croce <technoboy85@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Nemo D'ACREMONT <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
References: <20261204204400.87468-1-technoboy85@gmail.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/4/26 12:43 PM, Matteo Croce wrote:
> This series adds XDP support to the e1000e driver, with multi-buffer
> frames, XDP_TX, XDP_REDIRECT and .ndo_xdp_xmit.
> 
> As suggested in the v4 review, the Rx path is reworked first: the three
> Rx routines, and the clean_rx and alloc_rx_buf function pointers, are
> replaced by a single routine using the libeth helpers, and XDP is built
> on top of it:
> 
> - patch 1 processes Tx completions from NAPI also in MSI-X mode (82574),
>    as page_pool buffers can't be returned from hard interrupt context;
> - patch 2 disables NAPI in e1000e_down(), as a page_pool tied to a NAPI
>    instance can only be destroyed while the NAPI is disabled;
> - patch 3 removes the packet split Rx routine;
> - patch 4 replaces the two remaining Rx routines with a single one:
>    buffers are allocated from a libeth page_pool and assembled into an
>    xdp_buff, which can span multiple descriptors, then converted into an
>    skb;
> - patch 5 adds XDP support, including XDP_TX and XDP_REDIRECT, for both
>    single and multi-buffer frames;
> - patch 6 adds .ndo_xdp_xmit, so that the device can be a redirect
>    target, with or without a program attached.
> 
> The hardware only supports power of two Rx buffer sizes, so it is always
> programmed for 2 KB buffers, and frames bigger than that span multiple
> descriptors. With the standard MTU, long packet reception is disabled
> and frames never exceed a VLAN tagged frame, so the buffers are
> allocated just big enough for it, two per 4 KB page.
> 
> The device has a single Tx queue, shared with the regular transmit path,
> so XDP_TX and .ndo_xdp_xmit place the frames on it with the Tx queue lock
> held. The libeth_xdp Tx helpers assume dedicated XDP queues, e.g. a frame
> can be split across bulk flushes, so like ice the Tx side is handled by
> the driver.
> 
> Attaching or removing a program resets the device, as the Rx buffers
> are reallocated with the XDP headroom. Programs without frags support
> are rejected when the MTU allows jumbo frames, and the MTU can't be
> raised above 1500 while one is attached.
> 
> User visible changes: the copybreak module parameter and the
> rx_header_split ethtool statistic are removed, as the copy and the
> header split Rx paths they refer to are gone.
> 
> Tested in QEMU, with three emulated 82574L devices connected to the same
> hub, one of them moved into a network namespace as the remote end:
> - drivers/net/xdp.py selftest: 21 of 27 tests pass, the other 6 are the
>    qstats ones, as e1000e doesn't report queue stats; same result with
>    MSI-X and with legacy interrupts;
> - UDP frames reflected with XDP_TX, with a redirect to the same device
>    and with a redirect to another e1000e without a program attached:
>    250 single buffer frames of 18 to 1472 bytes and 450 multi-buffer
>    frames of up to 8972 bytes in each mode, none lost or corrupted;
> - 60 seconds of bidirectional TCP traffic (8.95 GB) while about 180k
>    frames were reflected onto the same Tx rings with XDP_TX and redirect,
>    with 17 reconfigurations in the meantime (ring sizes, MTU, program,
>    link down and up): no corrupted frame, and the device works normally
>    afterwards;
> - no page_pool left with in-flight pages after the interfaces go down;
> - the same on a kernel with KASAN, lockdep, DMA API debugging, kmemleak
>    and a strict IOMMU, without any warning or leak report.
> The other driver selftests give the same results with and without this
> series. ping.py's native XDP tests fail, as they ping right after
> attaching the program, while the link is still down after the device
> reset; without this series one of them is skipped, the other fails.
> 
> Tested on an Intel 82574L (PCIe x1), connected at 1 Gbps through a
> switch to a Realtek RTL8111, which generates the traffic with pktgen.
> The RTL8111 can't send more than about 0.53 Mpps of 64 byte frames,
> below the 82574L line rate, and the 82574L handles all of them in every
> mode, so this is the load of the CPU handling its interrupts at that
> rate, with generic XDP before the series and native XDP after it:
> 
>                       before    after
>    no program           53%      51%
>    XDP_DROP             19%     4.5%
>    XDP_PASS             58%      54%
>    XDP_TX               28%     8.5%
>    XDP_REDIRECT         28%      11%
> 
> XDP_REDIRECT sends the frames back on the same device, as there is no
> other e1000e. TCP throughput is 941 Mbit/s in both directions, with and
> without the series, and with and without a program attached. The
> XDP_TX and redirect tests done in QEMU pass also on hardware, with
> MSI-X, MSI and legacy interrupts, and with the link at 100 Mbps. The
> device keeps working after 12 reconfigurations under 0.15 Mpps of
> XDP_TX and redirect traffic, without leaving page_pool pages in flight.
> 
> v4: https://lore.kernel.org/all/20260323182823.5813-1-teknoraver@meta.com/
> 
> v5:
> - rework the Rx path to use libeth with a single Rx routine, and add
>    multi-buffer support (Maciej)
> - take the Tx queue lock for XDP_TX, as the ring is shared with the
>    regular transmit path (Aleksandr)
> - don't put the program reference on ndo_bpf failure, it's done by the
>    core (Aleksandr), the interface is now reset with down/up which can't
>    fail
> - .ndo_xdp_xmit still stops at the first frame which doesn't fit: the
>    caller frees the remaining ones and reports them as dropped with the
>    xdp_devmap_xmit tracepoint, so they are not lost silently (Aleksandr)
> - clean the Tx ring from NAPI also in MSI-X mode, freeing XDP buffers
>    from the hard interrupt handler was not allowed
> - fix the cover letter, this series is not about AF_XDP (Maciej)
> v4: bugfixes
> v3: removed a leftover file.
> v2: added a missing 'select PAGE_POOL' which triggered a build failure
> with some configurations.
> 
> Matteo Croce (6):
>    e1000e: clean the Tx ring from NAPI in MSI-X mode
>    e1000e: disable NAPI when bringing the interface down
>    e1000e: remove packet split Rx
>    e1000e: use libeth for Rx buffer management
>    e1000e: add XDP support
>    e1000e: add .ndo_xdp_xmit support
> 
>   .../device_drivers/ethernet/intel/e1000e.rst  |   15 -
>   drivers/net/ethernet/intel/Kconfig            |    1 +
>   drivers/net/ethernet/intel/e1000e/e1000.h     |   66 +-
>   drivers/net/ethernet/intel/e1000e/ethtool.c   |    1 -
>   drivers/net/ethernet/intel/e1000e/netdev.c    | 1853 +++++++----------
>   drivers/net/ethernet/intel/e1000e/param.c     |    6 -
>   6 files changed, 792 insertions(+), 1150 deletions(-)
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d

It may just be me but somehow I do not see patch-5 in the series.
