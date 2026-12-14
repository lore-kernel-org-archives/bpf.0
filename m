Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264792;
	b=XdWPlhiayBRVB5Qf1aazCxJDVmht24pT6LRmq/FgwScZFOOvDwikDr1Wgd3L34doWapc
	 VxUHXs3WHCavWaYJJnkdcpsRw8jRVrd+FiDrlc+RsYHHZ315kS6BP/GG+YXH0dRZR/chG
	 pSvPhj5pOhQUYzUocInen4Z8RkSUhc4CWwSBRyvsfh9dnzy4pSYSCCMJpLYGzAsdVdZdr
	 oYR0e6PGfdogloWSU3IcyP43NLxQSPOXtf8W/A3+bIRIEsFouHVm1EYdXrUWUCuW19Zv6
	 HhGIjYRCJPVmW2giDKLVM1PtwHXmIhfApC6uRCYmZ+1x/+SPr6eHknFgs3CiJjAxnGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4p4t7ArDmtO0cJkALMmrLpqarMoRJmGfVV43ZF9gypw=;
	b=CV1VNpH/hTX/KQbDfZuvfNFtCtMJLt3YBk5DDKNF7YfXabQBjoISOqp0Ft9PcfC+6l+f
	 RCjZON6NrGJ7cY7g5JYtzaXWmV2XdI4DqcnuUVduVS/hrgXOmvmWq3Ai51hRfWRXrPemR
	 cgQDdp1y76mhEcRZuF4aiIh9kom84TBwJvJG96NISEKva5dZsXQfPogUPpQHkHo6ikNUX
	 0W1tn+ws6Tw3x3BPCrB40QwgVSYfHmmwJj8ROURSNRgLqLHTZ9EHbYHY71Ys40N8VcbmK
	 pU9nS323PWwIMrUnGR78z0E3SHckoSpCUhEmYXxWPbdKg35ZcdbgztmTbM17YRUZXOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lf/OuC+p";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E04606A329
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67E04606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lf/OuC+p
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so5454031eec.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 08:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264791; x=1797869591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4p4t7ArDmtO0cJkALMmrLpqarMoRJmGfVV43ZF9gypw=;
        b=lf/OuC+p4BPND1SRAWgJsqVFBy5k0Lmo+HgJHxaqLSbtMumVhNNSuKOCfM1ZFScqN3
         hx3yAQW0SLI/h94J4p35LAfUTUdu+Ji8rtOxf8iWGO6E0A9hqaAJj6O/Jf/IUZmaQpm2
         h4KnQKGZPAU3rIzbRSRGEAwCNDNjNhDdJgWFNDQ1ZJoxDmf6FZdBUJmkxYl17FHAA4x/
         fH8IcXWV47pKzf5dsb4q/wbXFu3qfNVidTcX0A0h3V8lEnM8bFgG8ubUwugWNwrBx0lk
         sjf4NUPS/l8YcCsXX8PHwrwvBaRDujuh05YeuWOVnP6t5tRsY7WcViNvMxWJ/Fch/IrM
         JsDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264791; x=1797869591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4p4t7ArDmtO0cJkALMmrLpqarMoRJmGfVV43ZF9gypw=;
        b=fclhplxw11OjoSTGShEOJn+WXDATXbAtOHMsSlhSLFkiFWfnLurvHBVWnIR8bEnA7H
         Cv0WWyVTMTogkxjgJdY82u9HxXdAUokAEt2IPklLJyBMuEmqqRzCto00Z3tRIW7LYVnv
         pHuh0MTawdb0J617FgvDoCiO/gt4mnEyuWQqWvYjYnEfJ/2IKlNMf9ncWNTO7I4yEObM
         ydFcukCjiB7rUoclsWc0jnCOjkaLL+9T8ZPdV+xf9GL3BgpRvQQsdWPj1HTH8DFckzb+
         rnpVQ7KrVgZHnAn1T+j4+cv0ZKffpqm8EyT4eh14dBt1mh9tced2u0IfVENW8VpicJjP
         mgdg==
X-Forwarded-Encrypted: i=1; AL+hErGWz7urlYCU/9FOtVqOq+yEYpMRjmGl9INQmCAQ7ducxr5TfGTXihZv2pybEiK6d6wd0DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL7WjtVh2NEjorrOWbuDmvBVRhXRjswvi8I7bYwQgxqSZfpuQQ
	KzqPXtt45VHks6dBLN+GDnh4M4kG855IckQ9IQoPkh6EUk7gGaE6TVpy
X-Gm-Gg: AZFdTZc7s1+qjEkaqmePrnPa78l68QoUppDj49V9E5rZrBk3+vJrOou6Qfpfed94qeB
	6Ghf98sMbJID/ZY+UWPgwfeQ0NQ4DxHMtxjGX82tonuU5H3BKb/zxG8DmfIynTSsdkVy9MOs66o
	4ttcSLx79aTWyw59Ic8VI2hhkSHrwWsi3XOW/Da1HIZEZ30Dimf3mhtsvM8cafKCRhE20tzQqj5
	7KxBnACqQBz/qaxnPE8hy5iE65BDy/yn3u8BuBqqIUWJiuowWM/hft5Tvbp9hrDPCT89lmrcjZx
	1rscOF94Ev1x3yLOqNwqwxkhCiUVoIsxKAK08ijna4Pi103dr9tuHkoRqCfJrzFvD4XkkIagsL9
	zOwVXPzwKkaX5HgJI2ZmnVPj+nbSd7afTcCrywao4IWZOA8q++SO8/zkZbgaoCK8lZ/WwxVUhW0
	pVTepcC307SqXZ8GCZ7BOlE1cgjkn3Tvxl+6tMmvQ8NkVMGkTH0EUfbXv9XD0yhVxPX8FO1KLO0
	36WMFIHcniNSwAhKtIOrBM0MfUDpNS1dVQLBdCuGEjhPP8D+qt+AUluhm54DqJJimCdg5QqE7wx
	W8Rm6YyFbiMpC5epry0owSC7oORVZTX29dZsAZZM49iGB/VXjT9G7O5NvQydcB48mxs2
X-Received: by 2002:a05:7300:4352:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389fc9925cbmr7965901eec.40.1797264791061;
        Mon, 14 Dec 2026 08:13:11 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:10 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v3 0/5] net: clear stale encapsulation metadata after decapsulation
Date: Tue, 15 Dec 2026 01:12:57 +0900
Message-ID: <cover.1797260836.git.kyuwoncho18@gmail.com>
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

Hi,

Decapsulation paths currently clear skb->encapsulation individually while
leaving the associated inner protocol and checksum metadata behind.  A
nested IPIP packet can therefore leave an inner header record pointing
before skb->data.  MPLS push and OVS fragmentation can later consume that
stale record and trigger an out-of-bounds access.

Ilya suggested replacing the individual bit clears with a generic helper
that invalidates all encapsulation fields which no longer have meaning
after decapsulation.  Patch 1 adds skb_clear_encap(), which clears the
encapsulation and checksum flags and the inner protocol union and its type
discriminator.  It deliberately preserves inner header offsets: a Geneve
GRO hint can expose a remaining nested tunnel whose offsets are still
valid, while the cleared validity fields keep dormant offsets inactive.
Callers which destroy the referenced bytes continue to clear the offsets
themselves.

Patch 2 saves the inner protocol before the Geneve header is pulled and
restores it when a GRO hint reactivates the remaining tunnel metadata.
The rest of the series converts the IP tunnel, SRv6/RPL and BPF
decapsulation sites to the helper.  BPF also drops an inactive inner
header record on every bpf_skb_adjust_room() shrink, because a shrink
without the L4 or IPXIP decap flags does not say which layer it removed.

xfrm_output() has the same pattern.  It is left out here because Julius
Bairaktaris' net-next series already clears inner_protocol there:
https://lore.kernel.org/netdev/20261206165742.2696132-1-julius@bairaktaris.de/

A reproducer is available on request.

Testing (x86_64 KASAN kernel on net 548a0565220f, QEMU/KVM):

- The nested-IPIP/OVS/MPLS reproducer completed without a KASAN, warning,
  or crash verdict, and the plain IPIP/GRE sanity test passed.
- Geneve with a GRO hint for a nested VXLAN tunnel, forwarded to a device
  without GSO: a UDP-tunnel GSO packet written to a tap device with a
  virtio net header, and the same flow aggregated by GRO from plain frames
  on a NAPI tap, are both segmented and forwarded as without the series.
  With v2 the tap GSO packet was dropped.
- A tc program that strips both IPv4 headers of the nested IPIP packet
  with bpf_skb_adjust_room() and only BPF_F_ADJ_ROOM_DECAP_L3_IPV4, or no
  decap flag, no longer reaches the OVS out-of-bounds access; with v2 it
  still did.  BPF_F_ADJ_ROOM_DECAP_IPXIP4 was already covered by v2.

Changes in v3:

- geneve: restore the inner protocol the skb carried before decapsulation
  instead of the hinted ethertype.  virtio_net_hdr_tnl_to_skb() gives a
  tun/tap/vhost packet an L3 inner protocol with inner_mac_header equal
  to inner_network_header, and ETH_P_TEB from the hint of a nested VXLAN
  tunnel made software GSO drop it (Sashiko).
- ip_tunnel: Fixes now names a09a4c8dd1ec, which added
  iptunnel_pull_offloads() (Sashiko).  Cc Jesse Gross.
- bpf: drop the inner header record on every shrink of a packet without
  active encapsulation, which also covers shrinks with only the L3 decap
  flags or with no decap flag; bpf_skb_clear_encap() keeps its early
  return.  The commit message no longer says the helper is always called
  for an adjust-room decapsulation (Sashiko).
- Rebase on current net.

Changes in v2:

- Replace the IP tunnel-only change with skb_clear_encap(), as suggested by
  Ilya Maximets.
- Clear the protocol union, protocol type, and encapsulation checksum state
  together with skb->encapsulation while preserving reusable offsets.
- Restore Geneve's hinted inner protocol before re-enabling encapsulation.
- Convert the SRv6/RPL and BPF decapsulation sites found during v1
  review.
- Retest the reproducer and plain tunnel sanity check on the complete series.

v1:
https://lore.kernel.org/netdev/179643988093.2222342.18243841781566981638@gmail.com/
v2:
https://lore.kernel.org/netdev/cover.1797024885.git.kyuwoncho18@gmail.com/

Review of v2:
https://lore.kernel.org/netdev/179717921980.3136.9828052222336027994@kernel.org/
https://lore.kernel.org/all/sashiko-outbox-266898@kernel.org/
https://lore.kernel.org/netdev/179717922244.3136.9445191879335004441@kernel.org/

Review of v1:
https://lore.kernel.org/netdev/20261211135817.78425c74@jbenc-thinkpadp1gen4i.rmtcz.csb/
https://lore.kernel.org/netdev/dd35cd1e-731a-4305-93df-7f91ed280532@ovn.org/
https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/

Kyuwon Cho (5):
  skbuff: add skb_clear_encap()
  geneve: restore inner protocol after GRO-hint decapsulation
  ip_tunnel: clear encapsulation metadata on decapsulation
  ipv6: clear encapsulation metadata after SRH decapsulation
  bpf: clear encapsulation metadata after decapsulation

 drivers/net/geneve.c     | 8 +++++---
 include/linux/skbuff.h   | 8 ++++++++
 include/net/ip_tunnels.h | 2 +-
 net/core/filter.c        | 7 +++++--
 net/core/skbuff.c        | 3 +--
 net/ipv6/exthdrs.c       | 4 ++--
 6 files changed, 22 insertions(+), 10 deletions(-)

-- 
2.43.0

