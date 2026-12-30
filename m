Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673276;
	b=pveuFEFLCYQg6a6AhKw+iSXpGNpKQyAInGx5fGkx1jTJ8di3eiqI7dZ90uuMWcC0suyG
	 SZHD5YSKO/PxpJ8dbtlDk4PoPfkgDs/pHSZV2QgfcBOon10Mjfr+/iTCXdVq1oy/CsIW/
	 SN8LegFQ/WKWP07TTE6B3keosispJptoUy7+9O5zn8MktngBLE+EN0tAOa8pP8Beh81c7
	 Cog85FlTvQ7HRJNNwk+QuwLonEQx79+CZ3qPYgaNu5TUA++ppsHoDTY3f9rKYz3i4eZie
	 bnLMBmFyf+aaevrzbHcmKe3FhMkKeJfgLJAZ75oobzf6vOfBCfbnxrwMGQlmg0RFjqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7sNU+uM9q6fkR9+3d5+ZRTfum+T65pdlaInK1VT4msQ=;
	b=WXfptn/cOpds7o1QAdS+1LM8Idk5hGR1KQbCkFak+uf/zgB+zIlbP7Eq+YGMWYUyFIOD
	 FSpyNpYuLYLgKgNepSky7vqDxc1Uv3owmdennRcN4u4FfX68aJu5XIBqyJBAeFC8I2Y66
	 HGbZNBZEBs8S2BZcgn9F0Y2gQZgc5PxxlMOJHkdjD6K6QN7k4nLlT/6/I7wiyXAUEgQDt
	 6bbNUgH5EXzawRY99qacy1f/WpmoUzBdvrbX/cu2Y4mEU6/aAmY4d+FyqJgLgSLB6iJw/
	 8QjxRzlYbA5/z3Ncg0bECvZcwuQ1VlUSPXSrNDSpSBSb3LESFUEbGMszlMIO9QG6sXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ7odgA3;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE02606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 23:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE02606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQ7odgA3
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso52336115ad.1
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 15:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798673275; x=1799278075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7sNU+uM9q6fkR9+3d5+ZRTfum+T65pdlaInK1VT4msQ=;
        b=dQ7odgA3ayAQTpZ9+8sjITaVkEoqS2lqE+rOGFpaGeVqPA5LwIHDjCXx63OfqI/Qqa
         bAEIKQuE/PL86ozc16EPIHWmG76LvLINzNqST5XvTvDI49lZiVi4iRYSew2L3OAaQqA/
         hktSN+/kTr40cPqpDy+Cz6Ah3CjdrogQ30z0ltt4FHFOHCBUJETPGYrs8+jXNZjfw6M1
         ThljZCGY4WuJkX9j3XII0EJu6VClUM2xxvgohmWkhiv1zn1gyOvY8FE5DrIktgJOmR3f
         TAGMh3rPfeXGJPrkFuhbRGglE2qVvKqSs7BuVbPmzio5XZPxGzMzvxv4Jzq1GSJx/0U9
         PZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673275; x=1799278075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7sNU+uM9q6fkR9+3d5+ZRTfum+T65pdlaInK1VT4msQ=;
        b=KBmtNsVwb3j8SzEXzLIFLzT6A+Vpn9l2YuwPfBBHWUB/1Cbg26boZQiZxhrEUT81jf
         aH2L2jcZfDqkQAEa2lo08vt0QDlezFAvK0JfBK8kPIIpYTmfyDZrdErf0HNXgmYHwstF
         pVB4wy0QPDVZJCX3KzSNRT2LZ1D292Pygl+Ox5Nbk1+SXEeboVcGONSCpHCOQmz1nkPu
         TDAxfFuWeWOt4ZskJk3O/t5tnQ9X8w8Cx80+XpmqHeaHiTbriQqw9fKc6tDGjxOU/mCI
         enBUaA9b5v6I+mfgQyccqFoGQWoat4XrLI0/YSzZpLBmFQV9MVYhEMbnFdN9aPpZMd0a
         hMDQ==
X-Forwarded-Encrypted: i=1; AL+hErGHgiPxKZKWptVBfU+xf+11hjdNA2g9AKlC8Tb16/8zqFnbuAsVIu/Wz3hw/KWeyQnT8jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI89NhrDCEJyz/CTgQYrZn1PUHCb+ePqZra3q+BpTnyhs07dbO
	IwsNaDqJqMOiOtMSoVnpAYzMNcFLwObSrHVulSUsDpSpZ8yGze/eTlU+8MAG+vBS
X-Gm-Gg: AZFdTZciDkyiPObchZ5JZuBqYtf0yVJGzguEP3/CAj6f0sudI5CA47w1F9eTUpCsk+9
	fgEsMdarazSpvRoEychJkr+moqkAOO/Z2R2stknZlVO3LQcEmxfI3B7UKjBC1zcCuCe24W3oBW7
	cCHpWXqAfFZsujncW+BeaBCZQxFaCBBA2IG7Ea8hKKbLZUXXwSO1bcl8FGbxvwgZUK6StSwGD1c
	GavogjB8HDBvEr+4IGW+prod/PCEVOrL0KlFlTzqTqCqLdAe6rqhZ2AupC6DFcjQTAtZ9/eAyz1
	0mwQAVjnoqvKwApXoaJ/2++qefnh+mt5suO5VbGQDNnuP4+FQlgUNdlccdsgByh7uI2nVBCoCLO
	gct1iHg2bzNZwN7WliUH71i7kehNev9ifZmGuz7qiQjuGNVZmpbzJFXCKXrdR25ysPUeDHtsV/d
	RuPr0sDHat6O9f+U9Ag+u83ACPDdBoS7M4IVN28KaDSRlj0D8SYWWoF/dKzS7bkC+l6iIsznFfK
	ZYM+OvNFTUEKuo8XKeTl4q1LGqK2ygeGpki6EHFOTzDnuwnlrB+d9Djzw3fTa7XDjzxPdrY+0Hu
	KEziHBp2xtnjBtWYjvCT3NE8QQfLvvD07IP7xKelWwOwzES/Y/4xnG0LjvPvDxdF
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr214792585ad.34.1798673275030;
        Wed, 30 Dec 2026 15:27:55 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm231649245ad.49.2026.12.30.15.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:27:54 -0800 (PST)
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
Date: Thu, 31 Dec 2026 08:27:46 +0900
Message-ID: <20261230232746.1618-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <b768de97-473c-4e5b-9ab1-324bc57971d0@lunn.ch>
References: <b768de97-473c-4e5b-9ab1-324bc57971d0@lunn.ch>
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

On Tue, Dec 29, 2026 at 11:42:21PM +0100, Andrew Lunn wrote:
> So if we do need to add a hot path check it should be in ntf fwd.

I agree, the bridge should not pay for this. But mirred gives the same
packets to the bridge and to bonding, so nft fwd alone is not enough.
Jamal, would it be OK for you if mirred gets the check too?

I would start with only this:

- nft fwd, nft dup and mirred drop a packet that has no Ethernet header,
  if the target needs one. bpf_redirect() already does this.
- When mirred gives such a packet to the ingress side, it adds an empty
  Ethernet header instead. A drop would break [1] and [2], which
  redirect from a tun device to the ingress of eth0 and of lo.

Only packets that are redirected or mirrored pay for it. I tried it, as
a test only, it is about 60 lines. With it, redirects from a tunnel
don't crash the bridge, bonding or macsec any more, also not through ifb
or a shared block. [1], [2], PPPoE to ifb and an MPLS L2VPN still work.
What stops working is mirred from a tunnel to the egress of an Ethernet
device without vlan push_eth. I haven't measured the speed.

It is not a complete fix. An unprivileged user can still crash the
kernel with a filter on the bridge port or the bond itself that only
removes the header, like vlan pop_eth. That could be refused when the
filter is added, so with a one time check. A few setups are left too
where the device type doesn't match the packets. I would look at these
separately, and leave alone what needs real root or only reads.

Is this first step worth a patch, or does it cover too little for you?

> Does the qdisk look inside the frame? How does it know if there is a
> header?

fq_codel and cake look for flows, but they start at the network header,
which is set before the packet gets to ifb. So they don't need to know.

> When does the OE bit happen?

Below ppp0, so packets on ppp0 never have the Ethernet header.

I won't send a patch before there is agreement on this.

[1] https://github.com/nanmuyao-tools/ghostwire (README.md)
[2] https://github.com/1orz/tailmask
    (patches/0011-router-android-vpn-ingress.patch)

Thanks,
Minjun
