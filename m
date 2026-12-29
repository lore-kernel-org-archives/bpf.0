Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575526;
	b=tpiXmIWvielIKrFGSueIVf71m/r05nhNdHPO2MciLriGbJBxi0m/dJNmzem7/Ss1y6Ud
	 jnCW5dclPfiyhk7QB5Cj0PtILQF3LrY7/CCZkw94+vdW84tmtvH1oaFb8CMmW8Lp8IM+Z
	 fG5t9cpJvowmuJILt0wWSazaKKidq3yY5MYIOmWAvOsqCzX5inrZEYt5joHn5SDtmDVTS
	 6H02WZgeBCwsKJvISXETXSC1Znu+RXq/zDJKAQZcKNKOIeqp6UGiQ2FQuKuxSw9ye6Kbi
	 7G5919rN/qgYwVHl3SesEYAtOXZT9IsGtBH6SPyF/rH3pBdMM/fsa/ILLhN41o+KlGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XC7heNduS3l3Mif8VS9hJpos/Dlit1ZRCr9Dy3AxATo=;
	b=nWXH4Wx0BF3EnexeUIAIJ2e4vsY+gQxiLeD1VtCWI8quo4ERqKrBLdK+l++qQPml9X9m
	 ytPLPgmdvsxbg3jcrto43cLAHVGXHDFoOWW5Yhy/SeLfCpipq6x10QREIqn5XF56FHiaQ
	 SZH7ktbYg9ViR3BGGQYzSK/I09cgcb+yFQbZ9yEzAzU9q4+sTUohuB43d1TkZ0KkUoQNV
	 nYpRQcVGNO/6n5fdr+enPwBljz21nAF9xx7kbl4tJGQTsYXt8vl/0X3idg1Mb0NOF6GoX
	 NjRHD3XT6s2BRZoOQJo8R4RU3CEn2BSExveQ/gyGNHLd2/HjEjnkqfSWr5Ud0pRtwDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iyD1s/mu";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB10606A682
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 20:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB10606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyD1s/mu
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce4b5e2cbadso147492a12.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 12:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575525; x=1799180325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC7heNduS3l3Mif8VS9hJpos/Dlit1ZRCr9Dy3AxATo=;
        b=iyD1s/mu2fjiUtUWKZGJEFP5iMx7HybIeI6B/hjjYey3WNtQ+rsdzDuOiBFN5TeTWh
         ysY5zUL+VX3KyWISiZzXkRz7/Qg3WsFnVynmkZ+FoWCgJ6+WEtBaz2jWl4Fo+h2Y4IiB
         yMN1nOKy4YdytUBvvgVb5MBE6ynF7SCh+uQWeJCybqykEswbkKAbb1I3smxmJFTiv+W+
         XMl9dUmFzdxRF7ue8yr50MyUuHH2Do1Uv7oldrReRtCQ51+mVXCNmGSZChpFpT8iST6k
         kiJzYHH/lAmvMeZYqwazAo6SlaFVCbXTH1U9/MePmffywgK+HbcwrdyS+FP69hgP/sqe
         /oJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575525; x=1799180325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC7heNduS3l3Mif8VS9hJpos/Dlit1ZRCr9Dy3AxATo=;
        b=vXux+92Ai2gaRNSgSKTkIrGAVnOGQBbw4Y6Kmn+yMFB/VTzCNnhWKCehc9orHZcmE3
         YFosLeOT/tu1u17q5OZv2EuK4eFY0Qq6m7MOsguwyaUyFnxwl/8zYn1DQgGbjJOKZXBH
         RH3AweZ2KZ+KZt5r4s9tb0324VeCZ/tcmH8TCHEpbnS9tZLK762V5jm3HIjNtDa8IGN6
         HQKVNo8tA5K7nCDn7lOE8Gg4fO+8L/BXfk+BNKtUWRzPsH5jt58/iELB78ip3sFnfO3o
         Jq/RyE8Q1nrNex/MuVauA+PM6tBlzryPlF6LyLKryLplJH1iziBB0WVCO30W+MU8kgD6
         JHRw==
X-Forwarded-Encrypted: i=1; AL+hErHLljNQnnLmyqT1fyS+XbKqMolpLqOC4zR0uzh+99E8x4TVaXdKplwk3HG+7Hf/1d55NXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRq62/KmfrRtIqMaAb/iUu+Hd+HqluYIcH8kHv0vrmONu67MUu
	T7aZNkaxWP7ZY4qOTZo2rnSX7U7RD5bJFOYzTCTkK8LZDNKYWWo6ZWlb
X-Gm-Gg: AZFdTZcgwqNPXe6Zgvy1oDbPN/P97Hd1Ir89mwW4UD+F5h0OrimBMdj4hTEJNrXthZK
	Un3FbTi2CxkjwAwOF8tfdhMbzHTJ7z7MiBOl35oGi37PEaMERyYoS2WXTxpnGpQ/fFw8Yn23Y0m
	+FfYS5WVPJHFi5glN/Mr7GMyD359bulwCP8NNOYI0QQCtXA47oZVo7fAJs0ZZPO+wawnujZKU6i
	2H/T+EmecufWEKyxp2N4Xf19K+SUbnBkM4JMWaMcH/gg+HMoXmiPfc6PceE1Tqaz4yZLpSmYuTR
	x6UgH+DO+PckCMBfX7zMiU2qNPxphY3dMJakvvfxM/Nc6//QpD6s2b61JEFOhOS8N6OeNHir/YU
	t91u/EGTj55qJJHfaqYbspDZc4Kh+touVcDn4BuxlnjG7PGq+QO+4wuBwTZLzPGsmUkXdmc9+RD
	IG7+Qx4XrLmQOiwoLi+SOgNKenu7st7G7ya5vXMB6d60C7GANXEXhF/poh1igIL6MpocMoKzExS
	dHtMVeGTI8/MvSMvCGN21PdcqHVUgMpwYz1ZSv1wssNqnCpRSr6bOIna1pCoEm9AgbHLEA1cx3T
	jDU9r2NnuNVHC2JbWeFX4sQZhmL/HsitE0bSNW2kg4a1hbQblxxnwy6GarRvdVsAOQ==
X-Received: by 2002:a17:90b:2b4f:b0:3bb:719a:c088 with SMTP id 98e67ed59e1d1-3bbbb7d4b43mr16138370a91.40.1798575525356;
        Tue, 29 Dec 2026 12:18:45 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm49787374a91.1.2026.12.29.12.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:18:45 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Wed, 30 Dec 2026 05:18:38 +0900
Message-ID: <20261229201838.418-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <241b562a-6331-47cd-bf38-d2ee912006fd@lunn.ch>
References: <241b562a-6331-47cd-bf38-d2ee912006fd@lunn.ch>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 08:28:02PM +0100, Andrew Lunn wrote:
> Should act_mirred only mirror CAN packets to a CAN interface, PPP
> frames to a PPP interface, etc?

That would break setups that work today. ifb is an Ethernet device, and it
is also used to shape the ingress of devices without Ethernet header. I
tested a check for equal device types: a gre tunnel can't be redirected to
ifb anymore, and also not to the ingress of a dummy device.

It would also not be enough. act_vlan pop_eth and nft fwd in the netdev
family create such packets too, and the kernel still crashes with these.

In the bonding thread [1] you had another idea:
> Can we move skb_shared_info up in the skb? Put it above the usual
> ethernet, ip, tcp header?

I tried that as well and compared it with checks. These are only test
results on net (38541e187605), no patch.

1) Space: 64 unused bytes in front of the first field of skb_shared_info.
   They are part of its sizeof(), so build_skb() and pskb_expand_head() get
   them too.

2) Checks on receive and on transmit.
   Receive: an rx handler can be registered as one that needs an Ethernet
   header, and __netif_receive_skb_core() skips it if skb->mac_len is too
   small. The registration part is from Nikolay's mail, where he also wrote
   that this adds a check in the fast path and helps only rx_handler users.
   It can replace the PACKET_LOOPBACK checks in bridge, macvlan, ipvlan and
   hsr, so the number of checks there stays the same.
   Transmit:
    a) in validate_xmit_skb(), one comparison for each packet. This also
       has length checks in the flow dissector, vlan_do_receive(),
       nfnetlink_log and nft_reject_netdev.
    b) only in bond_do_alb_xmit().

With a packet that is shorter than an Ethernet header:

                 writes behind    reads behind     crash in
                 the packet       the packet       macsec transmit
 now             yes, crash       yes              yes
 1)              yes, harmless    yes              yes
 2a)             no               no               no
 2b)             no               some             yes

The writes are in ebt_snat, bond_handle_frame() and bond_do_alb_xmit(). The
reads are in many places. With 2b), the transmit side of macvlan and vxlan,
and flower still have them. macsec is one example of a driver that doesn't
expect such a short packet, its keys need real root.

1) needs no check, but each skb head gets 64 bytes larger (704 to 768 bytes
in skbuff_small_head). The largest MTU for XDP without frags gets smaller,
on veth from 3506 to 3442.

I can't measure cache misses, my VMs have no counters for them. The space
is one full cache line, so the fields behind it are on as many lines as
before. pktgen on user mode Linux shows no difference above the noise,
neither for 1) nor for 2a).

2a) was tested with about 30 kinds of virtual devices and 11 emulated NICs,
together with Xiang Mei's pending patch for dev_parse_header(). 1) and 2b)
were tested less, and nothing was tested on a real NIC.

I'd prefer 2a), because only that also stops the reads and the crash in
macsec. Is one comparison per packet in validate_xmit_skb() acceptable? If
not, would you rather have 1) or 2b)?

[1] https://lore.kernel.org/netdev/073eb51d-476a-4920-b9d9-e3a5380db082@lunn.ch/

Thanks,
Minjun
