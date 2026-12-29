Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583006;
	b=l/xDunYu7WS3+HImRApbdT0vhj2pDdgVS1Ny8VHuDw6NKkrhLFzXoSqKQQKW46eWR/UK
	 JbruDMKEnR9fXk2LmCHe0xPjkyd0gI7HiTVQ+T+LslBC/dhs6wkq7eHIIq2hzMKRBK1os
	 XFXFw6R2nSklGjEGM6ZgqMMLVnK3REf+q7O/6na5A0t1pPKRgJrW5rCdlUeObwWYKEPbv
	 YasRLHNkRqAxs3HYSk4i0tfOJH9HurYcu2VafP7dyB2cZurXwdxlWOSzJUStBawubN1ci
	 B73D1Lrh7+zQD+lFJiMIg4X4DHkHKq2pvfkAnCOKF39yddMuGmlxYxeQcLeCjPJfTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fjAjuap2V40aNNI/yiELbzd6wtdyTWMNkg0jEfCni6o=;
	b=lqwkYZUDgAqWtj3xpTaMWN3pFGnCafXm5rzxBQcCMTivxumdkYGmL0zWsIhre0J6s75n
	 zHDwvE1Nuk6siP3h1et+ooeKl2Q155DtBGdgCsburwBj5FSrKt6saiqVHoPnFJhYok/rw
	 6I9oAr+ZjvrtC7yiC8jnnPUzkggJxQERQ1loSW0KMejNWWwqoF5LvrqeEpf2SRBOeZVDF
	 tVS/B4SVjfWTxdrF4nrsGWXbjscIrJhpeiQBbD+5Xdb04Y3zHYEpl/3/bGQP/KYE2Aomc
	 vUVvMn28aN9pYO1G26AoRpC+yK9KvUGcgQ4jS4YjQYN/yrHWb7/y3j9YCFJXVhYPzOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwNLRtT8;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1E7606A683
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1E7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwNLRtT8
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f156ce1844so3781730b3a.1
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583005; x=1799187805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjAjuap2V40aNNI/yiELbzd6wtdyTWMNkg0jEfCni6o=;
        b=cwNLRtT8Wo9DlychBJVGZNtvSAzX0RHcGzLrH4zTIAG6NMj3KYl+ZRQiSzxzIv2oGR
         xHRUvf6LX+srDUJRem12p8oXV1sl8Mn6DjWRl4o63inrx6L+C3eM6nwitfGNj9hMDV4T
         ASkSU6KXT37m+DT6UPGI2/PzQ2LMZMsQ7pkGS/+U8I/t0VVOls1BgWfg6FryIEmOnhV9
         uqlYT4VfMZvQhh7xGJOvlnna1x0GOytCaJ9OssQiEgUTkfNxvyZiEfhf0u0NOwc0YnJQ
         snfSXQej0u9dnjTjhoxx1W/5+UNOOXnJZZ2M0R9+TO4XuGp9Ehzqn0fo9El3L2Vr5mHA
         mh5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583005; x=1799187805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjAjuap2V40aNNI/yiELbzd6wtdyTWMNkg0jEfCni6o=;
        b=FMU07cfMMGg1glRjwQvC8Fmw0wSSxHt6B2175Mu0RWxZZY2eJwnLCLdcPtyk56omb+
         2vZZlef39Zfn0gv3mTZtenpnSqc84sG3HslbOR5M9XzOLcq/EBSk8eNDqz7lFMXN0jsj
         lqdl+9nV6QU/vHXu5fMfYu7IpfinUtUnROI8ocD7s14+ZFuJKYHubdcxzZIM9A0M8qUA
         a0P6QuEhmcrAI2vpLZOW2f3TccUEuqktPQxpogbJt8Nss49nF/FqGa7wJ6z83j0oUFPp
         f58fQNjsyK0G2xqoll1/P99qO9Y1V8JLEgYDKEA46bYpyvznZOyugFrVyuC9L3PZa4HQ
         MtMg==
X-Forwarded-Encrypted: i=1; AL+hErE7NQfh0dbnoHSOcIwCrLpzmOcCiWzhwXXzO1cy6s9CIijPlUHPp4BCTGI79A4z/6Fsafc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+ncIvptL8Z6rQpoAuF52LjFARKQPIbPyjIqpg7giAbDXW0mE7
	sMQIYrVNajwb7hO49tHmiqdIHScHX1TE53GqPWMsLsbPnnYdJ1m2tENP
X-Gm-Gg: AZFdTZdjpFPbIpE4u9b0efZI5jGdIP4ns9U9jczk18HiCxBecslH//HWMyaJKHUOndt
	iLTtgYMVFiFVuojNUHWYpKSGsLX5VvywCgPsAMSgM4I3Z5Eu13jye8NXouiiJRJq8O7l8IU9eEN
	5X7//QhC762JtZ847tGzgnzWv2hNBVQ7/4u2EcKalehhAQLcWowUtbWtIWvkhVJyH5R5MDopyjs
	nk/tDmI1z5fsJiOVI0cqWhixt+uRcyI/XG9jN4/Z2Q2zpGGx8BAzESs0/FrPz32GOlTwJqs5HaR
	0zho9brmvwc5E22uVZi9allVCuthsIFneFt7SQwvBmm/SsNMaQtqj71W2SR2/epdm2ZvMyXtBOC
	21fWYTCgPCV3RJI/rppu/RzERGkC6ci/iiCSZPoiJRTkz2GVwgHTuSVaHtH1yMOFedEQiu2egC5
	NNcD24y53QUxNMP/xfeg3aYfPJiPTB0ZOsWmu+kadXVBqqwLWbIFXNZA34u4nO8Fv8mHK4iiiqx
	1yb0n9POo6UrfJCJcMiidT1EMW2pBLbFxFSqiZ0e5oI0UyAEWBaUWB+HCIpct5IkAVnkrG56m76
	5x5Xac3YBJTzibWus+zZbdozXu4k5GZwYX2TTrtfS5jMKAGRLEASUmgAFw2vs5JR
X-Received: by 2002:a17:90b:2f07:b0:3bc:95d5:61a4 with SMTP id 98e67ed59e1d1-3bc95d56551mr5204274a91.48.1798583005310;
        Tue, 29 Dec 2026 14:23:25 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm51441712a91.17.2026.12.29.14.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:23:24 -0800 (PST)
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
Date: Wed, 30 Dec 2026 07:23:17 +0900
Message-ID: <20261229222317.472-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <36937802-dad2-4386-abd3-ae6bda254f4d@lunn.ch>
References: <36937802-dad2-4386-abd3-ae6bda254f4d@lunn.ch>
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

On Tue, Dec 29, 2026 at 10:21:20PM +0100, Andrew Lunn wrote:
> A one time check in the control
> path vs a hot path check for every packet.

I tried it, as a test only: when a filter is added, compare the device types,
follow pop_eth and push_eth, and allow ifb. It is cheap and stops the simple
setups.

It can't be the only fix, because the bug is not only in one place and
act_mirred is only one way to it. The same packet breaks the bridge
(ebt_snat), bonding on receive and on transmit, and macsec on transmit. As an
unprivileged user in a new user and network namespace:

                                                      with the check
 mirred from a tunnel to a bridge port or a bond      rejected
 pop_eth on the bridge port or on the bond itself     rejected
 nft fwd from a tunnel to a bond (no act_mirred)      still crashes
 mirred to a bridge port, filter in a shared block    still crashes
 mirred to ifb, and from there to a bridge port       still crashes

nft fwd reads the target from a register, so it is not known when the rule is
added. A shared block has no device yet when the filter is added. With 2a)
none of these crash.

> Are the use cases you quote valid?

ifb: I think so. The packet only goes through its qdisc, and then back to the
device it came from. sqm-scripts, which OpenWrt uses, does this [1], for
example on pppoe-wan.

dummy: no, that was a bad example. tc-mirred(8) mirrors to a dummy to look at
the packets with tcpdump, but from an Ethernet device, and the check allows
that. I don't know a real use for what I tested.

> How does the ifb driver differentiate between a frame with an ethernet
> header and without an ethernet?

It doesn't, it never looks at the header. There is also no generic test for
devices that take both. dev_is_mac_header_xmit() is the closest, but it goes
by dev->type, and ifb is Ethernet there. My test compares the link kind with
"ifb", a real check would need a new flag.

One correction to my last mail: 2a) also needs the length check in sch_teql.
It sends to its slaves without validate_xmit_skb(), so a bond as slave still
writes behind the packet. That setup needs real root. With the check it stops.

Should I look further into the one time check, as an addition to 2a)?

[1] https://github.com/tohojo/sqm-scripts/blob/main/src/simple.qos

Thanks,
Minjun
