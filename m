Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434307;
	b=jsDeK7H2IINheIrY2FJ8reeJT/NDphvxmoqaBWwqg36T0f3cpcxENriaSIGGrqwodAdJ
	 HLyC1DQAkDTeo5vBQm4hyu1GIP/tvf1EojZwjN6PhHWFXfqRtJABf8UNqJSMDCHjxcD8F
	 dPw9rNOoHUFRnwfEhmHR681hqwhCf9NN8MbfN3Bvey59Fymw0C6+RL4RE+fIL7r0Rl7om
	 rHRUHZ31XClY7f+iBQ9NrEdQduFuvUsz8x5jeGU/VEfBZPcDVb9phsXVGUlalYSxSLd1p
	 vbn4k5NDT8B5fpZ9IWz+B6mQoX7I7sIeSnk3cn+Vw5C2xMcfvvd+94D+yefvVbunrrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dkgdHFOAxOTFe3sZiUgR54NoRVySdBAICCnNs8mpp6s=;
	b=eoGub/J48TaBgOeO+kQRNC+p+EDfJ1WwSc69VtOeUUIDbHkLKx/lZ8/wCyXQBGQUcUvd
	 YtXYOLQVb4iaXCLS8QRDLcV9gfK4uyIm6tgZL1p4q+nn/bGM7pM8h+9XL1MYFWlWvlMu/
	 GeAInT1Li0B5rKlxxJZbq2t0wze5oFCcB78cjHB3vGH4rHauVc+ZCl2OUIjuMurzaRQ9d
	 O8z3HJspzLDJWZThXMvAGuZVrjAhbBBEktQck+sdl063qdDRT2n9gTbT5hq1CC6mts3+5
	 kEsHm4LvSqnRvE3Gc2r7CBWoLfRsu8HPI3j0AwWY7jZU16JcfLkNWSgguHfJlNON7xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+q9ux+Z;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0DE606A329
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B0DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+q9ux+Z
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1363692b3a.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 07:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434307; x=1798039107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dkgdHFOAxOTFe3sZiUgR54NoRVySdBAICCnNs8mpp6s=;
        b=c+q9ux+ZThZg5fhc1A8SlP+aYmNK1yUTVLYC6qzJE9v9YhCOC3aBhmAK63xtzaUr6O
         5SuCoLXyCkSJ/8MCJD+oPTydNvfHKF+7hH/6hziGitQoFeXf+2QBGf54YjTsgxETQg7k
         o1vkgxRfhPxQGnXPZWwy3EC02BYtp14tYrwbFtpFb4CI61AKgRWYlKELwsbEryho+FTx
         VnNWIsEqjoqgK84vIJ4jLbbKNArnB03/J/5maJGDeLnaEfzIENg677Tk1HNTJ1LeO5mK
         AsBEwPy5gQETYC8T6DUcUDoAbBokSr4N5dwaIaHmM34YEBaZny51/xSYMR8Mg0kndM+x
         qy5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434307; x=1798039107;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkgdHFOAxOTFe3sZiUgR54NoRVySdBAICCnNs8mpp6s=;
        b=JDNdjJ6Bs4qWy6jpsixdhPN7up7q7wlHhd7ioD2VeXqSePc8pJRCIBTXsvPBpESgxe
         x/B3lWAhNdPORiMkgOtmg6WFJeBQUqSdavcSrgsJbnUze915ZH/E6lUlKyt8RhCK1gF9
         pQ7hENK/aXSUxBCX5Uuj1PNv8NizEL29mqKxWzBItrA6STsLT0/ApRTtDevuRcHzqRcJ
         OBk9zpr3EUSX/eAKzoxa9mr6a3PfQdlvSfMtCEsMYqIv2Ex0aSxGsxPZzzbVUlGNdeH8
         /ScHJV1eHN39unUoHm2mCUtxIVVrt0IX4Y01CymGoSiR81TCN/PF7/zE5MdZN2zK84Jd
         1fwg==
X-Forwarded-Encrypted: i=1; AL+hErGeMTJzTVMMmxkPODFPJDhT+CqY58Fko254XpEZ/OLjlF1KdQkHf+NdFqVqddAFtQTvHas=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAjPnQsSumRWErlHNWTuLA9aESOLUPk/sToKTlIex10jHHjd4a
	N+E97rNKoUe01J8wi/NQH4cG0PN9+Hpb/KJY8LTAy1uJR74wHmlJT9IL
X-Gm-Gg: AZFdTZeqEqPfR9cpE+x3JbJzkZ/DW6boVCbOEnboZsTRk+Uq7kVikhKeTJFShKW6QsR
	qfpT9EIaBW0/N3ultxIjwa6Zk5lGN9RcSHZ5Bjc8K3GvgBcOmaiZwmOTls9xRLFdJR5gpUUkiBD
	sm6VakDb8abNs4BVnCdMlTb/mms+o+A7C0F+TBoC5aZU1TLDnOBtGgG468l03ZyiKRHEDNJQCFO
	XXtezQdLhMXIgv5nZdItH0HDmXmo+eY3nLMxucf8G6XT6sMv+0YatK1KALTKaRaAQv8GPpVc4x0
	fJ3tT4JihUTR2B0luHtWUz5EpdzYiFYLct8wqEmw1cFKVAgBjFCo44I1v2ToxDap2P0tVaNPAcC
	t6nOK1m4wgejN+l4OaG20DE/SqMKIG39o1pJyWWc7OzhzNXv35V/Ml4jlxrYHy9eYRN4J+wnSlY
	DJuvJuPvE4JX+lw7ErtmKaQnystZ5/YSGDd+a8w5EAb+mHneUc8Y7/c62eBFBzLg9+rXbYNxiM7
	iOcfbpg+mIIEghEM5Ba9p5rgTHlmA/CMLPP+VPqlikujVnTWcAnCZANvDkG79npsVmYBrKDuw7F
	OzKerKLVzgEo/CeGrMpV51SXHVoJYwiwumtBkFJpDcCZ1iDShSMx0cpmngSJ3QhEUHsqjoeClMK
	5lxg1adtaDhCTgZCKEkyclVUTEw==
X-Received: by 2002:a17:90b:534f:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3b953f5dea9mr1567904a91.45.1797434306536;
        Wed, 16 Dec 2026 07:18:26 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:26 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 0/4] net: rtnetlink: Check request credentials in link operations
Date: Wed, 16 Dec 2026 23:18:12 +0800
Message-ID: <20261216151816.29692-1-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Some link operations require a capability check in a namespace that
only the driver can identify. The driver has the device and attributes,
but it lacks the original netlink request needed to check the socket
opener's credentials as well as the sender's.

This RFC asks how best to pass the request to link callbacks. It is
based on net. Please hold off on applying it for now.

Patch 1 passes a borrowed const skb to ->changelink() and adds it to
struct rtnl_newlink_params. It makes no policy changes. Patch 2 uses
the request in the shared cross-netns checks. Patches 3 and 4 cover
IPvlan lower devices and MACvlan broadcast queue lengths respectively.
The RMNET bridge membership callbacks still have no request skb and
are outside this series.

Why pass the request down?

A blanket check in rtnl_changelink() using ->get_link_net() would
also cover operations that only affect the local device. For example,
MACsec distinguishes local changes from requests that reach the real
device, and MACvlan distinguishes shared port settings from local
attributes. Geneve and RMNET do not provide ->get_link_net() here.

Of the 23 distinct ->changelink() implementations on this base, 16
use the skb in this series. A second, optional callback would spare
seven implementations but leave two interfaces for the same operation.
A separate changelink parameter structure would allow future growth,
at the cost of converting the existing attribute arguments now.

I'd appreciate feedback on three points.

1. Is a direct skb argument preferable to a parameter structure like
   the one used for ->newlink()?

2. Patch 4 moves the queue length check out of ->validate(). For some
   malformed requests, this can change -EPERM to -EINVAL. Should we
   preserve the original error order?

3. Is the interface change suitable for net together with the fixes,
   or would you prefer a different split for net and net-next?

On net 4f5fcf28ef40, all 22 affected C files and wwan_core.o built
with Clang 18 and W=1, both after patch 1 and after the full series.
The two alternative interfaces were compile-tested only.

Runtime tests used a separate Linux 7.4-rc7 mainline build with this
series and other fixes applied. In QEMU the Geneve, IPvlan and MACvlan
cases rejected the previously accepted requests. Ordinary link
operations passed. The tests used implicit netlink destinations.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

AI tools assisted with the review, patches and commit messages.

Thanks,
Yue

Yue Sun (4):
  net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
  net: rtnetlink: Check request credentials in cross-netns
    newlink/changelink
  net: ipvlan: Check netlink credentials for cross-netns lower devices
  net: macvlan: Check netlink credentials for bc_queue_len

 drivers/infiniband/ulp/ipoib/ipoib_netlink.c  |  5 ++-
 drivers/net/bonding/bond_netlink.c            |  5 ++-
 drivers/net/can/dev/netlink.c                 |  4 +-
 .../ethernet/qualcomm/rmnet/rmnet_config.c    |  9 ++--
 drivers/net/geneve.c                          |  5 ++-
 drivers/net/ipvlan/ipvlan_main.c              |  7 ++--
 drivers/net/macsec.c                          | 10 +++--
 drivers/net/macvlan.c                         | 41 +++++++++++++------
 drivers/net/netkit.c                          |  3 +-
 drivers/net/vxlan/vxlan_core.c                |  5 ++-
 include/net/rtnetlink.h                       |  8 +++-
 net/8021q/vlan_netlink.c                      |  6 +--
 net/bridge/br_netlink.c                       |  6 +--
 net/core/rtnetlink.c                          | 15 +++++--
 net/dsa/netlink.c                             |  4 +-
 net/ipv4/ip_gre.c                             | 11 ++---
 net/ipv4/ip_vti.c                             |  6 +--
 net/ipv4/ipip.c                               |  6 +--
 net/ipv6/ip6_gre.c                            | 10 +++--
 net/ipv6/ip6_tunnel.c                         |  5 ++-
 net/ipv6/ip6_vti.c                            |  6 +--
 net/ipv6/sit.c                                |  5 ++-
 net/xfrm/xfrm_interface_core.c                |  8 ++--
 23 files changed, 116 insertions(+), 74 deletions(-)


base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
