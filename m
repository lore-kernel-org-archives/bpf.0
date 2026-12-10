Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934626;
	b=iwV00ot3ME8zC4WrJkG0mN5nPH70jybbsGipufXzvzlBNh5EtVjcIbnClopasuj60+zG
	 9TT450mfRqvGXIQqiq/KrNzxS4WVlYIF970vHgEc7bw3XU8fIe0gTctMR065Nq9EvsNQ3
	 xOnL+6NcosXEihtKxwRZULEn5zHaE0iiyVtFzMp+5IFHSA886zZl5S4QqUXaJlQij60Cr
	 8uBPvZM+9X6POR6+Grj1n4drE/S6R5ARjx2yr3htqlvUl7ejSrosYlAZWwWV3m8SqXPpB
	 Co6u8zPn3eQZInqBoSsy45bglWF4dL4H8Rm8kgeQ/6/ZUTESDZCE5tZTwSAlPD7H0Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IDf3paQaiGOujKlj5fDggXGqGvSP+Xj1ZQMxoyfp1rs=;
	b=XcKnfIN0gzgiZR/H5b1zo09b6lySvbcM1BNsYNKrqCgefSZxQxodc02kJMxkS5PPYXe6
	 Vj4x4JMo1aYH3SAO+gjkIvvsHjb7vcV+DPAffrWg2k2nv2a/10UrlGTQd3W4ELMYfTraM
	 Xd6IjBxu1vA+7I5EivnB0UyE2tGFzmhV5M+PTgWkA02vNokS96Q3p0o5tZsknkBrUhEAw
	 ZiX6qm03PonQAFMOX8KREOi2zSXX7AJbteo1mK9HRbUbiK9T3bUezFlftyd2Uova6I12m
	 DqTtL1ZPOPSpf81vCYP8QhDdrVCyGJTBSm3x4gXGKbj6qjaOj1/SlmbxukBLHsaS/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=ad5YjxG9;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB489606A327
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB489606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=ad5YjxG9
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso173554a12.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934624; x=1797539424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IDf3paQaiGOujKlj5fDggXGqGvSP+Xj1ZQMxoyfp1rs=;
        b=ad5YjxG9ehoz7pIVyb6KPcq24yMmQcUQF7lEO1Nr4D5k90QEQbWXdaWeQjGpz7JM/N
         d9sw2XoA2SEGrEWX6Srxykwk1ifVBEQa6EPJXi11kQCrpc3Gm+h0ntgNDx9BbmA9tWHj
         k5hsAdde1i5Ru4X6DGSi9wBxwz+2VooLEGqEcqm38J+szmlk/hyjCyBxdDv1fkjyp52i
         jNhn4TfdAiqbG3skpVDet+lPvQTNM7YEqmJ4hN9kkuk8McYWBu9H2ihgxK+RfsaybbVH
         AVqrBu3GrNG3iysrhVrbsBM49YfzahrVD6xY1XZJl0Rs6cAnGBY3BRQlmapb+6ZzyPu0
         hgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934624; x=1797539424;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IDf3paQaiGOujKlj5fDggXGqGvSP+Xj1ZQMxoyfp1rs=;
        b=Is9e7CWUI1Ag/mGuTbDG53onjrLMxBJyJOmHLO8gARE41bxMEUI7xzZpfy2pFnPc/C
         0R/MoFJC2yJ91LA5al9j+80CdLxSapwsF/yUXHMjOqeP8z9KaYs5Y6DAg5hyDU7XybFr
         NnTZugxslINCf6WxgmtrWhycmyXH4PNxuVZf/r2PMYOftpHzYBrTGOlPGvL5DjSbg8lG
         DJyO9FhyIgpSuROCRXsapzVHCrz+10/ieEWp1qzMeMZTFDqdV54qxIk1Cc0grr0D3mKo
         mUV7TxWV0SzKWd1EaNG4jmL9nOUrrfw+OXc0OKiL7/31h8+2fubhAWUgz+Q8hSp/Hy62
         Medg==
X-Forwarded-Encrypted: i=1; AL+hErEBR/JtUU3Z3Eows7obTHsy9aXc/vTG69/A9ZV2ZglE6nuUta1/yS0PviXDtRPu52mr+hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXf80qVeV7XemR1hJ6sLfkaN9Y3lozmS8helSQaveC3Sod3Cxh
	eNzYK8Rme1IGnyQ0Ak1l3/2d/eHq4sQEC+evIc7/XgdcDwuh0pz8ZAk2qbmm6dSr62c=
X-Gm-Gg: AZFdTZf1268HujMc6ZquWeJROY5Nv9HPhZNDdjkXvA61612X7OP+KIWzDwgJQvkBb2Z
	EIxWHiBSrwQQ3sWNysW+ECbREOSjbjqZIJFAaSNroZ+W48GMURlbcAsCO036R4iGHxAhPVZpT+M
	dvxOFARWLhELNA7irbOogVFPu8O11UkWHZGOcoyKF18B2pA7u9K0biu2RRs0HX96z3wpouPpXZt
	CtVTOay5QXTJ+Bc5C2MdZqVZ9prisMG11gDEYCxs+cfQ6VgSpzi6xLDgNohNfbUjJgDR2ft8zrh
	ntYi3xgPGLj5/JLwfqE0vOBIxRHkAT/n9G0wJECt1gpKjP8yOW/LeZdNocCApJmn+w7nBHQ9v4+
	zNh1O3efDbQdrJEX/qxzFDpZPULucdP+bNDIXw2lLHJifCBEhGTIGCPnxxObg5HcKM5lFNAx9AU
	AdsdroF3itRO6AmUASbEuJSy57mtwjuNNrPRGenYv7giiH/rGqbq60rbtFuRlR8HgiOA2o/ZjS0
	BTy/1TSnMmok2hVoHHK2T1Rj6DEI7t73sUyM0fB4SpOM/o7o0x/F4kVpz16DQr8tUEduDFvVvpr
	a54Y+utNd3oiKb5Bsz+kUc12hrH8iB+U7ZdBtaQCB9OlJK4=
X-Received: by 2002:a05:6402:2113:b0:6bc:ab23:9484 with SMTP id 4fb4d7f45d1cf-6c16d35eb2emr319877a12.23.1796934624098;
        Thu, 10 Dec 2026 12:30:24 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:22 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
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
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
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
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 00/13] net: extra TX headroom for local egress
Date: Thu, 10 Dec 2026 20:30:03 +0000
Message-ID: <cover.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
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

This is v4 of the extra TX headroom for local egress series that David
Keogh posted as an RFC [1]. The changelog is at the end.

Note: patch 3 depends on commit f564749b3b26 ("net: record XDP programs
propagated to lower devices"), which is only in net-next. Patches 6-8
change tcx, the verifier, libbpf and the BPF selftests. An Ack from the
BPF maintainers on them would be appreciated.

Locally generated UDP, raw and AF_PACKET packets, and AF_XDP packets in
copy mode, get only the headroom that needed_headroom asks for. If an
XDP or TC program needs more, the skb is reallocated or copied for every
packet. This happens in three cases:

- An XDP program on a veth peer needs XDP_PACKET_HEADROOM (256 bytes).
  The peer copies the packet.
- A program at TC egress adds headers. The skb is reallocated.
- A namespace sends through a veth pair, and a program at TC egress of
  another device, such as the host uplink, adds headers. The skb is
  reallocated on that device.

(patches 1-2, from David Keogh) This series adds tx_extra_headroom to
struct net_device. It is reserved only where a locally generated skb is
allocated. (patch 13) A test checks that TCP gets the same headroom as
before.

Each case sets the headroom in its own way, to keep the new UAPI
minimal:

- (patches 3-5) The kernel sets xdp_headroom of a veth or netkit
  device when XDP is attached to its peer. New skbs on the device then
  reserve enough headroom for XDP_PACKET_HEADROOM.
- (patches 6-9) Add a BTF decl tag "tx_extra_headroom:<bytes>" as
  UAPI. A tcx egress program declares it, and the verifier reads it at
  load. libbpf gets a __tx_extra_headroom() macro for it.
- (patches 10-12) Add a VETH_INFO_TX_EXTRA_HEADROOM UAPI for headers
  that another device pushes, such as the host uplink. It is like
  IFLA_NETKIT_HEADROOM for netkit [5]. The CNI plugin sets it at veth
  creation, as Cilium does with netkit [6].

tx_extra_headroom is the sum of the tcx tags and the veth attribute,
limited to 512 bytes. The XDP case has its own field, xdp_headroom. Both
fields are a byte in units of 4 bytes. At each allocation, the skb
reserves tx_extra_headroom, plus the part of XDP_PACKET_HEADROOM that
needed_headroom does not cover, at most 512 bytes in total. So a program
at TC egress can push a header, and XDP on the peer still has
XDP_PACKET_HEADROOM in front of it. If a bridge or openvswitch changes
needed_headroom later, the next allocation uses the new value.

For all three cases, one option is to raise needed_headroom instead.
This causes a regression for TCP and forwarding, because
needed_headroom is also the minimum that ip_finish_output2() and
ip_forward() require. tx_extra_headroom does not change the headroom of
TCP packets.

Performance:

All tests run on a Xeon E5-2640 v4 with a ConnectX-4 Lx NIC, with v2
of this series on net-next at d6816d9a93b6. v3 and v4 were not
measured again. Details of the artifacts are in [7].

The first table shows the regression when needed_headroom is raised
to 256 on both devices of a veth pair. XDP runs on the namespace side:

test                                 net-next       needed_headroom 256
netns sends TCP to host              32.1 Gbit/s    30.8 Gbit/s
host forwards 1400B UDP into netns   0.583 Mpps     0.366 Mpps

The second table shows the gain from the extra headroom in all three
cases, with 1400-byte UDP payloads. All numbers come from one kernel
with v2 applied, with the extra headroom off and on. Between two
kernels, the code layout alone changed the rate by up to 13%.
Off uses a benchmark-only patch for the XDP case [7], the push program
without its decl tag, and a veth pair without
VETH_INFO_TX_EXTRA_HEADROOM:

test                                          off          on
host to netns, generic XDP_PASS in netns      0.237 Mpps   0.283 Mpps
host to netns, generic XDP_DROP in netns      0.386 Mpps   0.465 Mpps
host to netns, 20-byte push at TC egress      0.385 Mpps   0.468 Mpps
netns to uplink, 20-byte push on the uplink   0.190 Mpps   0.219 Mpps

Out of scope:

- Auto-tuning for the second and third cases [8].
- Backlinking the originating netdev to set tx_extra_headroom for the
  third case [9].
- Native XDP on veth. veth_convert_skb_to_xdp_buff() still copies
  these packets, so xdp_headroom only makes their head larger until
  the copy. On arm64 with an MTU of 1500, this moves IPv4 UDP payloads
  of 1414 to 1472 bytes from kmalloc-2048 to kmalloc-4096. A follow-up
  veth patch removes the copy for XDP_PASS and XDP_DROP, and so would
  Slawomir Stepien and Maciej Fijalkowski's generic skb XDP handling
  for veth RFC [10].

Changes:

v4:
- Keep the XDP case in its own field, xdp_headroom, and compute it at
  each allocation (Willem).
- Make tx_extra_headroom and xdp_headroom a byte in units of 4 bytes
  (Willem).
- tcx adds the tags to tx_extra_headroom and subtracts the value it
  added before, instead of recalculating it (Willem).
- veth writes VETH_INFO_TX_EXTRA_HEADROOM to tx_extra_headroom, so
  10/13 no longer adds ndo_get_tx_extra_headroom or changes core code
  (Willem).
- Explain in 2/13 why AF_XDP and AF_PACKET with PACKET_QDISC_BYPASS
  still reserve the extra headroom.
- Add a __tx_extra_headroom() macro to libbpf, as for the "arg:" tags.
- Parse the options of xdp_helper with getopt() (Willem).
- Add a test that TCP is unchanged (David).
- Test that VETH_INFO_TX_EXTRA_HEADROOM leaves room for a push on
  another device after forwarding.

v3 [2]:
- Mount bpffs on /sys/fs/bpf in tx_extra_headroom.py if needed.
  NIPA's VMs boot without it (Paolo).
- Mention in 3/11 and in the documentation that native XDP on veth
  still copies locally generated packets (Sashiko).
- Document which packets get tx_extra_headroom, and the -EEXIST
  failure for two decl tags (Sashiko).
- Bind in copy mode with xdp_helper -t (Sashiko).
- Add the maximum of tx-extra-headroom to rt-link.yaml (Sashiko).
- Check the value set at veth creation at tcx ingress of the peer
  (Sashiko).

v2 [3]:
- Drop "configurable" from the series title and rework the cover
  letter.
- Drop IFLA_TX_EXTRA_HEADROOM (Willem, Stephen).
- Set tx_extra_headroom on veth XDP attach (Stephen), from the BPF decl
  tag "tx_extra_headroom:<bytes>" on tcx attach (Dragos, Willem,
  Stephen), and with VETH_INFO_TX_EXTRA_HEADROOM at veth creation.
- Turn the LL_ALLOC_SPACE() and LL_ALLOC_SPACE_EX() macros into static
  inline functions (Willem).
- Test the veth attribute with YNL only (Jakub).

v1 [4]:
- Add the veth XDP case and the needed_headroom regression data to the
  cover letter.
- Remove LL_RESERVED_SPACE_EXTRA(), which has no user.
- Replace the RFC data-path selftests with a test of a push at TC
  egress.
- Add tests of generic XDP on a veth peer and of setting both ends of
  a veth pair.

RFC: [1]

[1] https://lore.kernel.org/all/20261015235335.4162993-1-dkeogh@amazon.com/
[2] https://lore.kernel.org/all/20261124175824.60470-1-tianyi@cloudflare.com/
[3] https://lore.kernel.org/all/20261119013830.36935-1-tianyi@cloudflare.com/
[4] https://lore.kernel.org/all/cover.1794020868.git.tianyi@cloudflare.com/
[5] https://git.kernel.org/torvalds/c/b9ed315d3c4c
[6] https://github.com/cilium/cilium/blob/4a5cd2a20e31/pkg/datapath/connector/netkit.go#L63-L67
[7] https://github.com/tgao-cf/tx-extra-headroom-bench/tree/main
[8] https://lore.kernel.org/all/20261108214356.95406-1-tianyi@cloudflare.com/
[9] https://lore.kernel.org/all/20261110201250.95225-1-tianyi@cloudflare.com/
[10] https://lore.kernel.org/all/20261110101941.1059662-1-sst@poczta.fm/
---
The iproute2 patch for VETH_INFO_TX_EXTRA_HEADROOM will be posted after
this series is accepted.

David Keogh (2):
  net: add tx_extra_headroom and netdev_get_alloc_headroom()
  net: reserve extra TX headroom for local egress

Tianyi Gao (11):
  net: set xdp_headroom of the peer on XDP attach
  selftests: net: add an option to send a frame in xdp_helper
  selftests: net: add test for XDP headroom on a veth or netkit peer
  bpf, tcx: Set tx_extra_headroom from a decl tag on egress programs
  libbpf: Add __tx_extra_headroom() macro
  selftests/bpf: Test the tx_extra_headroom decl tag
  selftests: net: tx_extra_headroom: test a push at TC egress
  veth: add VETH_INFO_TX_EXTRA_HEADROOM
  netlink: specs: rt-link: add veth attributes
  selftests: net: tx_extra_headroom: test the veth attribute
  selftests: net: tx_extra_headroom: test that TCP is unchanged

 Documentation/netlink/specs/rt-link.yaml      |  16 +
 .../networking/net_cachelines/net_device.rst  |   2 +
 Documentation/networking/netdevices.rst       |  62 +++
 drivers/net/veth.c                            |  38 ++
 include/linux/bpf.h                           |   1 +
 include/linux/netdevice.h                     |  49 +-
 include/net/tcx.h                             |   1 +
 include/uapi/linux/veth.h                     |   5 +-
 kernel/bpf/tcx.c                              |  27 +
 kernel/bpf/verifier.c                         |  34 ++
 net/core/dev.c                                |  20 +
 net/ipv4/ip_output.c                          |   2 +-
 net/ipv4/raw.c                                |   2 +-
 net/ipv6/ip6_output.c                         |   2 +-
 net/ipv6/raw.c                                |   2 +-
 net/packet/af_packet.c                        |   7 +-
 net/xdp/xsk.c                                 |   6 +-
 tools/lib/bpf/bpf_helpers.h                   |   2 +
 tools/net/ynl/Makefile.deps                   |   3 +-
 .../selftests/bpf/prog_tests/verifier.c       |   2 +
 .../bpf/progs/verifier_tx_extra_headroom.c    |  40 ++
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/lib/xdp_helper.c  | 104 +++-
 .../selftests/net/tx_extra_headroom.bpf.c     | 146 +++++
 .../selftests/net/tx_extra_headroom.py        | 521 ++++++++++++++++++
 25 files changed, 1070 insertions(+), 25 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_tx_extra_headroom.c
 create mode 100644 tools/testing/selftests/net/tx_extra_headroom.bpf.c
 create mode 100755 tools/testing/selftests/net/tx_extra_headroom.py


base-commit: b297340771f71d758b5106dddfdcf7e19a21e6a0
-- 
2.56.0

