Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589365;
	b=qjVtGYjiM/Odxfaubo+vUCSXG1B/yt9dz6xcD55mh/cDhLmBRSXyezDh23P4/mAdef1U
	 ZYQxz8c0k6o93XzF1ZZcxQbWEK7qUiTyJJrZzOVCD2jvUOA9QrjBRO39742OMQ+ji2q5h
	 cOZBugmNBwTY2EmVwJcCS1SARMR2kCroxkbvLhwmQUhfD5DPK9LrkUdiB+tTFqOxG3loX
	 Fe3dTFwHzc+HPdBtP5nIgtRwOYy2yQNCMUvPxsKGtxZw174TwVck2HGa+gHXFXq/f/AdJ
	 AGWrlnvgB0P/H3Q56Cutm8+ZJN0BS7WX98KeYv+d8xXHRgR7GVUVWWZ7g35ynfE4HVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=khKdZ0mzUtKxUDtUQ/xwRiuaM1CXE+K9+5RRn4LEoR8=;
	b=YRknDDDbQXQT3jdgQ4HGQ0sjuzefq7jAJn7YE9LoRs9K8nmO9pQngB/fEDaPOyssAsVR
	 /ni1k2hxGu/Svt+UmCMZ6gH5CC033r+kffNr2m8WGzZTwYjve3MCEaoOw4utyrO76eObJ
	 RSTIkUo49bA5bKQhWZl8bHMBr6goveRs6CbJHp/xyF6XWmul9Y5Xjhg2z721bi85RaCGe
	 OjY1/bc7J9jgpHd67VhBsnS99eMLg9s5SJEBw0wdzoAY+IcgavVjrfgwhg+qrHSmmPfsM
	 uWbnRvjRSRKQBsuwxeFmn/VE0zizzRLqBrOyLIHOmCGtVjYbB5I5UjE9SMpM8cUEsaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZSj4JKGK;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA43606A331
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA43606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZSj4JKGK
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso729576a12.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589363; x=1798194163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=khKdZ0mzUtKxUDtUQ/xwRiuaM1CXE+K9+5RRn4LEoR8=;
        b=ZSj4JKGKVUneKqwn524l7HqgByovxvT8XukOkhm+ZSatiKOPHEGkAgCCjf8VTzDqZF
         +YNqypZhxwVRjNG6KMpgBdu6SDGwVvHghaFgm8jpZ8nGYsANjtvitPP/sQWED8TxFHl9
         MF7XqYc471bu1JpnrTSfFXMnf+6L8mCvaK6qyxnmaJZl7WvR2Du/dX/dsSLklVskuixl
         Dyuh7f7LI1Vn9yhM5O/VMGXx1ESJqNJtEjUVYND2+GM95FqlHhOMgeLfFEnxRJO3hdWh
         RpTP/95+IaWgN4UOC82lIMpISzMiGPKZ3Fv3rEVAef7DKBXw/QdPCX9c9xEjoQyrp9mN
         pJ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589363; x=1798194163;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khKdZ0mzUtKxUDtUQ/xwRiuaM1CXE+K9+5RRn4LEoR8=;
        b=u6m6Ld0A2MB5lBG39jojU05Jbue7vhtPyj7UTssJPujO1hOD5JBcKqqA8rRvJG4xHo
         YohMZ+s0QGj/66ZmypSTqFfaI94QOm/FbpZYorbtXKV2+LGU6x/K9n7zSzZgsoivpcZa
         yhfN0mujU1zujm9FWi2nr7wxqx0FHElPIiwFfstYl2r8EzaWdjMP6fHwJtUpHptbp4eD
         iOIF9eSLSH1flmJVwmVcFDHc1jEB1hjoqZ3CJxdO+6kIWr4kHpID7BLW7pZES7zdPMeY
         0U/CVkixZl571sEnbaQ/6BCGGuVRak4JAH//umSZMWOSvz1haWX54aqsEpMFEDI7+GNX
         MKNA==
X-Forwarded-Encrypted: i=1; AL+hErHr1EHhypA48PVgZIys54yR2xlD3tcf+FNFZNCTrfkfEiw5A17+btyNqPERRyUwswoGw4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlQHTVHMsdUd3FNzc0xxNfKCBgwC2FmD5N+qB+dFJDyt9Kq7IW
	V8lbaOQfieCN7kDhVnGRIwdmxa4LPYcTZ1GMqDuX/KqaJQD61RNgGOATolJjd5xDpA==
X-Gm-Gg: AZFdTZc7d+re1UvNbFixSUFN5KCqzmsVtAr2TDIVfGX1DJZYQL/0704KKpbSkpsWSnS
	3VdlF1G+xgP5w/7YDdmfano6VBRqG2aZ9NfXqxMcRAoKo+8LiWN4l+BJ1XGHQDoTq0Anv1VWLK1
	Rk+CcMhn27pppYQrGYcS3uT2K5UQFbnSfE7O2XBPJ/RIFcyc/69UIWMVtITw/kIE3dA/QSYAttP
	D8q0ueqLAVC1aXZMb1ailQZhALrHnXRy4DvMaoqXCzYwUedSIreMgbSN5iZXqSW/kg2kjm4M7FT
	hSuBEnt1FvqRIDyfxmjHCsZt7G9mIzoybRCBpLJVTlFb7QMtX5twUYFqPMoVnheBZ5/kNpB2r7D
	YMdUYBr8PwiVCxq5nQ6cUGcKBFZFFXpeqNN7nrIt3PLTd5G5MZUMTtuO3MxnjoIM5WeiULVGMhx
	5wVfpN3zPC7EXEpbeIS/c0bfoDx6bgab++770zRr17lOFbbQHP3fqH/wdQMkZwYpmz86UZWPil4
	XiY0hih3pnjYSHzSy89GLMHRDgrkmJdek5x2VH0GCPTOx03lxe8Uw/5JXo/nq8ph0r4CXDc3XVu
	wCCo6UcCX89RCyElEUpYDyHqYnrtKf0hXzJgIW65TYCAYl2FmgXSqZDHJOEStmaq2iizp1zof3n
	ovRWawla8oB9LjSTM3A0AdkC2t7Icv7tfedb0btt1hDggWkpzTAsN+8niiHiwz0t2aznI9CFyda
	z7/OhLnFq9I4aPdOMXlKmJOgJ96aDKvDzUvwQewz4ctT02zwUZ98W65QrUMma+7lHoyF87OLfsT
	p4eyyXTovU7Scm3uJEg11MppduwIs7Ta8Ka8FmbK4eS5B7m87WabX7inymvMnUwDaRlehhPtdVY
	brVPn735lnzMaWAOiU3I3doe2ItFazDAzx4=
X-Received: by 2002:a05:6402:4288:b0:6bd:37e2:d068 with SMTP id 4fb4d7f45d1cf-6cb35293cbcmr2868746a12.8.1797589363010;
        Fri, 18 Dec 2026 02:22:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	nhudson@akamai.com,
	mboone@akamai.com,
	ameryhung@gmail.com,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v8 0/3] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri, 18 Dec 2026 11:22:38 +0100
Message-ID: <20261218102241.3268842-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

GRO sets SKB_GSO_TCP_FIXEDID for a TCP packet whose IPv4 IDs do not
change. Since commit 3271f19bf7b9 ("net: gso: restore ids of outer ip
headers correctly") the flag describes the outermost header and
SKB_GSO_TCP_FIXEDID_INNER the inner one, so every path that adds or
removes a header would have to move the flags. None does, and a TCP
stream that GRO merged and that crosses a tunnel boundary is segmented
with the fixed-ID state of the wrong header.

Patch 2 lets SKB_GSO_TCP_FIXEDID describe the innermost header again and
replaces the inner flag with SKB_GSO_TCP_FIXEDID_OUTER, as Alexei
suggested in review of v1. iptunnel_handle_offloads() and the BPF LWT
encapsulation clear the outer flag when they add a header,
iptunnel_pull_offloads() and bpf_skb_adjust_room() at the MAC layer when
they remove one; at the network layer bpf_skb_adjust_room() keeps the
outer header and hands its flag to SKB_GSO_TCP_FIXEDID once the packet
is no longer encapsulated. ESP transport mode with crypto offload, which
keeps the IPv4 header, and BEET mode over IPv4, which keeps its ID, copy
the inner flag to the outer one. GRO of an IPv6 stream in an IPv4 tunnel
sets the outer flag as it does for an IPv4 stream, and xfrm_output() no
longer treats a decapsulated packet as an encapsulated one. Two flags
cannot describe the middle header of a packet with three IPv4 headers:
software segmentation uses SKB_GSO_TCP_FIXEDID for it, as it used
SKB_GSO_TCP_FIXEDID_INNER before, and geneve sets the outer flag for the
nested header its GRO hint decapsulation leaves outermost in a TCP
packet, whose ID GRO and segmentation keep fixed. Patch 3 adds a
selftest.

Patch 1 makes the xfrm output path expand a header-cloned head before it
writes to it: the mode and ESP outputs rewrote such a packet under its
clone, which a packet socket on an xfrm interface then read, and the
crypto offload path changes gso_type in the shared info, which it
already did for SKB_GSO_ESP and which patch 2 does for the outer flag as
well.

A host with GRO on its ingress device that forwards a TCP stream into or
out of an IPIP, GRE, VXLAN or crypto-offloaded ESP tunnel sends IPv4 IDs
that repeat across the segments of a tunnel's outer header, or that
change on a header whose IDs the sender kept fixed.

The hosted Sashiko AI review of v2 2/3 of my "ipmr: forward GSO multicast
packets" series reported the issue [1], its reviews of the later
versions the IPv6, xfrm_output() and selftest points, and the selftest
in patch 3 reproduces each.

Tested in QEMU (KVM, netdevsim for ESP offload, no hardware), the
selftest with 29 cases of 400 segments each, on net-next d3b2e59b37b1d:
- v7, the ESP cases, 1 run: the new BEET mode case after VXLAN
  decapsulation with fixed inner IDs fails, 389 of 400 inner IDs
  renumbered; the other ESP cases pass.
- this series, the whole selftest, 3 runs: every case passes.
Two harnesses beside the selftest, on v7 and on this series, 1 run
each:
- A plain TCP stream with fixed IDs whose room behind the IPv4 header a
  tc BPF program grows and shrinks again with bpf_skb_adjust_room() at
  the network layer, the shrink with BPF_F_ADJ_ROOM_DECAP_IPXIP4,
  forwarded with software segmentation: with v7 the 400 segments carry
  40 distinct IDs; with this series 1.
- An IPv6 TCP stream in VXLAN in geneve with GRO hints, merged by GRO
  and forwarded after the geneve decapsulation with software
  segmentation: with v7 393 VXLAN packets carry 393 distinct outer IDs;
  with this series 662 packets carry 103, one per merged packet, as
  they did on the wire.

Changes in v8:
- Patch 1: expand the head of the crypto offload GSO packet with
  xfrm_skb_check_space(), once, instead of uncloning it first (Sashiko).
- Patch 2: xfrm_output() copies the inner flag to the outer one for
  BEET mode over IPv4 as well, which gives its new header the ID of the
  old one; geneve sets the outer flag for the nested header of a
  TCP packet without looking at SKB_GSO_TCP_FIXEDID, which describes
  the innermost header; bpf_skb_adjust_room() at the network layer
  moves the outer flag only for a packet that is still encapsulated
  (Sashiko).
- Patch 3: retry poll() on EINTR and fail on other errors; set RESULT
  before the EXIT trap; add ESP BEET mode cases after VXLAN
  decapsulation (Sashiko).
- Rebased onto net-next d3b2e59b37b1d.
- v7: https://lore.kernel.org/netdev/20261212162501.3576906-1-julius@bairaktaris.de/

Changes in v7:
- Patch 1: expand a header-cloned head in xfrm_skb_check_space(), before
  the mode and ESP outputs write to it, and unclone the GSO packet of the
  crypto offload path after the xfrm_output_gso() return (Sashiko).
- Patch 2: geneve copies SKB_GSO_TCP_FIXEDID to the outer flag instead of
  setting it for every TCP GSO packet; bpf_skb_adjust_room() at the
  network layer moves the outer flag to SKB_GSO_TCP_FIXEDID instead of
  clearing it; the outer flag copy in xfrm_output() is for transport mode
  only; the flowtable's tunnel pop is named in the message (Sashiko).
- Patch 3: build and parse the headers without unaligned accesses; wait
  for the receiver before writing a timeout message; skip the ESP cases
  when the netdevsim ports cannot be linked; handle "none" in capture()
  (Sashiko).
- Rebased onto net-next 82560a7ce5dd7.
- v6: https://lore.kernel.org/netdev/20261206165742.2696132-1-julius@bairaktaris.de/

Changes in v6:
- New patch 1: unclone the header of a GSO packet in the crypto offload
  path of xfrm_output() before gso_type is changed (Sashiko).
- Patch 2: its write of the outer flag in that path now comes after the
  unclone; geneve sets the outer flag for the nested IPv4 header that
  its GRO hint decapsulation leaves outermost.
- Patch 3: compare each inner ID with the one the sender wrote for that
  segment; add ESP cases with fixed IDs in the VXLAN header, which catch
  a decapsulation that keeps the outer flag; give every skip its reason;
  open the packet socket without a protocol and bind the receiver only
  (Sashiko).
- Rebased onto net-next 76c4fde24582.
- v5: https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Changes in v5:
- Patch 1: in xfrm_output(), clear skb->inner_protocol in the crypto
  offload path for a packet that is not encapsulated, so that the tunnel
  and transport mode outputs record its inner headers; after fraglist
  GRO and a decapsulation v4 dropped the ESP packet as SKB_BAD_GSO
  (Sashiko, Willem).
- Patch 2: check the 6in4 outer IDs against the values the sender wrote
  (Sashiko); add ESP cases after VXLAN decapsulation with fraglist GRO
  and in transport mode.
- Rebased onto net-next d5cf954cebe4.
- The flowtable's IPIP and IP6IP6 decapsulation keeps the encapsulation
  state of the removed header, with and without this series (Sashiko);
  that is a separate netfilter fix.
- v4: https://lore.kernel.org/netdev/cover.1795869698.git.julius@bairaktaris.de/
- v3: https://lore.kernel.org/netdev/cover.1795284858.git.julius@bairaktaris.de/
- v2: https://lore.kernel.org/netdev/cover.1794139176.git.julius@bairaktaris.de/
- v1: https://lore.kernel.org/netdev/cover.1792857378.git.julius@bairaktaris.de/

[1] https://lore.kernel.org/netdev/179182559332.434549.18294510093742639467@kernel.org/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  xfrm: make the head private before the output path writes to it
  net: keep the TCP fixed-ID flags on the header they describe
  selftests: net: check TCP IP IDs across tunnels after GRO and GSO

 .../networking/segmentation-offloads.rst      |   8 +-
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |   8 +-
 drivers/net/ethernet/sfc/ef100_tx.c           |  12 +-
 drivers/net/geneve.c                          |   9 +
 include/linux/netdevice.h                     |   2 +-
 include/linux/skbuff.h                        |  17 +-
 include/net/ip_tunnels.h                      |   1 +
 include/uapi/linux/bpf.h                      |  10 +
 net/core/filter.c                             |  27 +-
 net/core/lwt_bpf.c                            |   2 +
 net/ipv4/af_inet.c                            |   9 +-
 net/ipv4/ip_tunnel_core.c                     |   2 +
 net/ipv4/tcp_offload.c                        |   7 +-
 net/ipv6/tcpv6_offload.c                      |   5 +-
 net/xfrm/xfrm_output.c                        |  40 +-
 tools/include/uapi/linux/bpf.h                |  10 +
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/tcp_fixedid.c     | 579 ++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh    | 536 ++++++++++++++++
 20 files changed, 1254 insertions(+), 33 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

