Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087769;
	b=N8XomZNKX49Rm4n5aiCdzkrkc1Rc/M9eF/mEGqFqBgXfxwDJSr/RabR3sohl5qY+bfWf
	 0vTb346bJGWOxCroEwF+Yj9AWrqDuSiFL7m4tf8IVivdnpBLZ0Ewo8o5VO1xeO3oglu3M
	 VvCvdwSpm0MJJc8UAtECtkMHAV6KDSokPqzVNkVkfi3E/IdMOsciTzRhhuvJdzwO/bfMm
	 1UPnDkWX4lBDayCpXHxIcw703nUt9ZKskWoxmCA77Rret/3TJKGN3a+OwLA4yFkab87nE
	 Lvhwf6wEKE7neAXD0yAss4szhDMrfO8byqPexNkrDpxR4ejMSjsTaQPzIzbTRDEVSIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087769;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=VWdHjRUuZib7ElSdGYpNubUJ94lw0DkXIZPR5QB9ym8=;
	b=SMRTLnaeBoqCPl30dwmkAsZMf1VZ2piFZKCnRdDI7V6eMVVY2eJUgLIG3JCZ82Vk3JyC
	 0xlpX63HP0hkDNFQC5ZkDcvOM9DWXkORP2q7nArVTaw2X/3p8M+wH2fHurFhO8F8i/CUk
	 B1+n/gRFWSVFi6TdH7Hhl2PsFxLZIxQtOmhTITavis9gRnkYnjtORhZjkpEajJRMdNpGg
	 OzWirFyxmzpTZys2z9ONYNiIHpT9nYNJiLafq1MS4YeWo4Ntxalxw65uOZYbjRWmcVePl
	 HJvrn8DUeALaemZzEtLEzB6fSU6ckDU4WoMHVCaVnkJVf62NPJ3DlGDAIUnNciM5WFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=BoxomPF5;
	arc=none smtp.remote-ip=173.37.86.75
Received: from rcdn-iport-4.cisco.com (rcdn-iport-4.cisco.com [173.37.86.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9297D606A31A;
	Tue,  1 Dec 2026 01:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9297D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=BoxomPF5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=7485; q=dns/txt;
  s=iport01; t=1796087768; x=1797297368;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=VWdHjRUuZib7ElSdGYpNubUJ94lw0DkXIZPR5QB9ym8=;
  b=BoxomPF54GWh1SXl3SC8VRl/y4cjs8BtkSqMXX9RmnGpc3NJ8poFHnzO
   6JY96ai/qsa2aTpBn248hS29IaGJA2hbEwj0wLzTDBfKXRskiVcJ37Bau
   duO2x4tKu4KokWQdgtHFRHNZcADf2lwy38GFC78mgduTUfMNfQYXqFpL/
   u/+MgnCZAiWhYt4bI3E5uW+k0w8muoMA/DEJnOih14WCipJ6heFj3YP01
   XLA71xRdtEWq7lFr1kXtw1YHpDTEsUfdqUT06hbWe037oehFCP078mUq/
   5GLeGPyDJSiCfpcHCypGiz/W8l8bxZasRBEoIB1UYGwfkmEPEwdrvzHxa
   w==;
X-CSE-ConnectionGUID: lhn2sEE7SzKmlufNMCBq0w==
X-CSE-MsgGUID: l8c0oJSZSFCePHB0WDz7Ww==
X-IPAS-Result: =?us-ascii?q?A0CbBAC6Hg5r/5D/Ja1aH4I6g0xgGilJBIRTj1OCIZ4sF?=
 =?us-ascii?q?IFqDwEBAQ9EDQQBAYUFjiUCJjYHDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBA?=
 =?us-ascii?q?QECAQcFgQ4Thk8NkBUnDwFGNQImAkgpgwIBgnQDEboLeoEygQGEftlLgXQUA?=
 =?us-ascii?q?YEKLoV0gm4BgXGECYR+JxuBSUSBFYNqhCqDdYJqBIEOfxWBDIJRgiODGYQbf?=
 =?us-ascii?q?YMKghyGWwk/gQIcA1ksAVUTDQoLBwVjgQUDNRIqFW4yHYEjOxcvWBsGBYEcg?=
 =?us-ascii?q?QcEE4ESgQNbgSsmXQEhgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaL?=
 =?us-ascii?q?AqBGjU8CSY/FQxnCAMaBUACHwgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoB?=
 =?us-ascii?q?hUhC24YDUgRLDcVGQQ9AW4HlDSCWAE+BgEBBgcIGwwODQIhCQsbCgZQQQcBA?=
 =?us-ascii?q?QYxEwQjCAYiAiEZkmMbgxoBSYwngiGBNZ9chCuBaIo8lVQBMpdqkwkumFqOC?=
 =?us-ascii?q?pYCAYU5gW4BNYFZMxoIGxWDIgkKQBkPV41UAxaIc1HIdyYyAgE8BwIHAQwEh?=
 =?us-ascii?q?lGLJC2BTwEB?=
IronPort-Data: A9a23:JErjQ6hh7AwXY5/7eq0ohJIeX161XxAKZh0ujC45NGQN5FlHY01je
 htvDGiFbviCYWD0e98ga4+2/EMPvpTQmtFhSlBo/H1kQXxjpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeAULOZ82QsaDxNsvnb8EkHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUc+uAtGkxjq
 scKCzUJcx6losmc2eqkH7wEasQLdKEHPasFsX1miDWcBvE8TNWbHOPB5MRT23E7gcUm8fT2P
 pVCL2EwKk6dPlsWZgt/5JEWxI9EglHkeiFZs1KWpYI84nPYy0p6172F3N/9J4HTGZsOxR7Ez
 o7A12CpCUkdFuet8hSu/0qMrLfwsTGkZ51HQdVU8dYv2jV/3Fc7BBQIWF6TrfCnh0u6XNxDb
 UoZ5kIGtqQ83EKsS9j2XxCm5nuJ1jYeXNpWVeMz8x2EwKfS7y6WA2EFSnhKb9lOnMo/Tj0n1
 BmHntHgAT9or6aWSFqc8KuZqXW5Pi19BWoLaikZVk0G6sPnu5o0iDrOSMpuFOi+ididMT35x
 TGHqAA/gLoehNQB0LX9+13b6xqlvYThTQMv4AjTGGW/4WtRaYK4YoW65ETz7vtaKoudCF6bs
 xAsm8GB78gNAIuLmSjLR/8CdJmp4OyAKxXfjERpEp1n8C6ik1agYIpZyDJzPkFkNoADYzCBS
 FTTpApRzJxeJn2naelweY3ZI80swbLtCpfjW+zYY8RmZoV3ckmM/ElGfUea0mbsuFIhnaE2J
 dGQdsPEJXwCB4x5wzesAeQQy7kmwmY532y7bZT6yQm3lLmTfniYTZ8bP1aUKOM09qWJpEPS6
 dk3H8+LzQhPFe7lby3Z7YMIMXgUInUhQ5P7scpacqiEOAUOMGcsF/Pc35s/dIF/2adYjOHF+
 je6QEAw9bbkrWfMJQPPbjVob6niGM4g63k6Jicre12v3hDPfLqS0UvWTLNvFZFPyQCp5acco
 yUtEylYPslydw==
IronPort-HdrOrdr: A9a23:BMeeu6rxDYqxzEUP2D1Y9xgaV5rleYIsimQD101hICG9vPbo8/
 xG+8566faUslcssR4b9exoVJPrfZq+z/BICPcqUotKNTOO0ACVxepZgLcKrQeQfhHWx6p3iO
 NcaKB1Ct32AzFB/KXHyTj9Odcpx9eKtICE7N2urUuFNTsaDJ1I3kNeFhuRFFFwSU1tAJo0E4
 fZ2+98zgDQH0j+qq+AdwE4ty+pnayzqK7b
X-Talos-CUID: 9a23:C3+GnG9+xRkFdxuP2hqVv0oUHJo+X1CC92XzJkulB0BMY5eMEUDFrQ==
X-Talos-MUID: =?us-ascii?q?9a23=3At18SRw+nPzFISihHYqvG+a+Qf8M46PypKns/qrs?=
 =?us-ascii?q?ttvGkH3RPFyXCsyviFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="551463304"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:02 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 89FE118000489;
	Tue,  1 Dec 2026 01:16:00 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Subject: [PATCH RFC net-next 00/12] enic: add native XDP and AF_XDP support
Date: Mon, 30 Nov 2026 17:15:24 -0800
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-0-3be5458c9118@cisco.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAKwfDmsC/z2Oy24DIQxFf2XEukg8htdsI/UDso2ywGAaKoVMg
 VQjRfn3Mm3U5bV9rs+DNKwZG1mmB6n4nVu+lRH420TCxZcPpDmOTAQTmnPJKJYc6BZXWlOgK6f
 /C2ktMMeMZcKTga8VU95+q0/k+H7YZwU7Lbh1cv47aHf4xND3By+k4td9SPQXt/oeLkNhmdAxR
 JGckbNDUF5C4ppr5xHBCeuFxaAhmb0HfEMabtdr7ssUEouRy9lzjQIV7JIgrfIhQjSzirN0yjJ
 Dzs/nDwjVP/wPAQAA
X-Change-ID: 20261130-enic-xdp-rfc-p1-20261130-388b0907802a
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Magnus Karlsson <magnus.karlsson@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Satish Kharat <satishkh@cisco.com>, 
 Hyong Youb Kim <hyonkim@cisco.com>
X-Mailer: b4 0.15.2
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-07.cisco.com

This RFC adds native XDP RX, TX, and redirect, followed by AF_XDP
zero-copy RX and TX, to enic on physical VIC vNICs with mixed RQ
descriptor support. It also adds WQ descriptor ownership and completion
accounting, RX page geometry, queue counters, and an XSK detach selftest.

The driver advertises XDP features only on capable vNICs. It stops RX
before publishing a replacement XDP program, disables RX VLAN stripping
while XDP is active so packet actions see tag bytes, and restores the
requested strip mode on detach. When RX VLAN stripping is disabled for
XDP, receive buffers are sized for a full-MTU packet with two in-band
VLAN tags. XSK bind checks that the frame can hold such a packet even
if XDP is attached later; a bound socket stayed active across that
attach in testing. Partial RQ refill batches are published before RX
wakeup is cleared. RX and TX updates to a shared XSK pool's NEED_WAKEUP
state are serialized. A zero-budget NAPI poll completes only whole
skb-owned WQ CQ spans and defers RX, XDP, and XSK work.

This revision folds a final-XDP-detach ownership and transient-reopen
fix into 08/12. Once a BPF link is released, a failed queue reopen must
not restore its old program. The driver keeps NULL published, releases
its program reference, and retries the reopen once before considering
reset work.

AF_XDP zero-copy XDP_PASS also needs the generic
xdp_build_skb_from_zc() head-sizing fix posted separately by Björn Töpel
as [PATCH net v2 2/4] on 2026-11-30:
https://lore.kernel.org/netdev/20261130123737.125432-3-bjorn@kernel.org/
That patch is a prerequisite for this RFC's AF_XDP path. It is not one
of the 12 patches below; the prerequisite-patch-id at the end of this
cover identifies the exact posted v2 diff. Its upstream merge was not
verified when this candidate was prepared.

LLM assistance was used for design review, code review, and test case
development for this RFC.

Validation:

  - The previous 12-patch RFC tip was built as an enic module for a
    7.4.0-rc2 test kernel and loaded on a VIC 15237 PCI-passthrough vNIC
    (firmware 5.3(4.75)), with a separate hardware peer. Its applicable
    single-buffer IPv4/IPv6 xdp.py cases passed 12/12, covering XDP_PASS,
    XDP_DROP, XDP_TX, and queue statistics. AF_XDP zero-copy TX posted
    and completed 64/64 frames.
  - On E1, a fail-closed guard on the original generic helper recorded
    five would-overruns at 2048-byte UMEM chunks and MTU 1500:
    need=1776, avail=1728. It dropped those packets before the unchecked
    copy. A locally drafted helper fix delivered 5/5 probes with the same
    fixture. That targeted result does not test Björn's exact v2 diff.
  - On E1, the original final BPF-link detach with an injected one-shot
    enic_open() error retained the ENIC-owned program after the link
    disappeared. The ENIC change folded into 08/12 was tested under the
    same fault: the link and program were gone, the direct retry restored
    service, and E1 and E2 each passed 10/10 IPv4 and 10/10 IPv6 probes.
  - This exact candidate, including Björn's posted v2 patch, passed a
    focused CONFIG_WERROR=y object build and a full 7.4.0-rc2 kernel and
    2,590-module build. It booted on the E1 VIC 15237 guest. The first
    applicable native XDP selftest run passed 11/12; qstats.drop_ipv4
    failed in bpftool map selection before traffic because more than one
    map matched its global name. The identical full retry passed 12/12
    single-buffer IPv4/IPv6 PASS, DROP, TX, and qstats cases. The duplicate
    map's owner was not captured, so its cause remains open.
  - A bound zero-copy XSK smoke test on this candidate recorded 151 ENIC
    XSK RX packets and 151 xdp_build_skb_from_zc() calls. The BPF link and
    program disappeared after detach with the socket open; peer IPv4 and
    IPv6 probes passed 3/3 each. The fixture did not consume RX descriptors
    or check their payload and did not test AF_XDP TX. Its undrained fill
    ring produced a large fill-empty count. The dedicated 2048-byte
    near-MTU test of Björn's exact v2 patch remains deferred.
  - After the suite, E1 returned to its saved known-good kernel with native
    Cilium XDP attached; all three nodes and Cilium pods were Ready and
    two-way peer traffic passed. The candidate kernel remains non-default.
  - On the 11-patch precursor, Cilium native load balancing, devmap
    redirect, XSK bind/unbind, program replacement, MTU changes, and
    zero-budget netpoll were exercised. The full Cilium CLI run had an
    intermittent IPv6 timeout and two pre-existing cluster-health
    failures. The native regression suite had two bounded timing
    failures. These broader runs were not repeated after the queue
    statistics and detach fixes.

Persistent reopen failure/reset recovery, deterministic partial-FILL
and NEED_WAKEUP interleavings, mixed XSK/XDP completions in zero-budget
netpoll, pool-bound reset/reload, AF_XDP userspace RX/TX, Cilium service
end-to-end qualification, full 9K QinQ, a real firmware-command failure,
and other VIC families remain untested on this candidate. This
is a request for review of the driver and teardown design, not a claim
of merge readiness or a support announcement.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
Satish Kharat (12):
      net: enic: bound skb TX rollback to current packet
      net: enic: tag work queue descriptor ownership
      net: enic: gate native XDP on mixed RQ descriptor capability
      net: enic: expose per-queue XDP and AF_XDP counters
      net: enic: complete XDP frames by WQ descriptor ownership
      net: enic: reserve XDP head and tailroom in RX pages
      net: enic: publish partial receive descriptor batches
      net: enic: add native XDP RX, TX, and redirect
      net: enic: batch AF_XDP TX completions by pool
      net: enic: add AF_XDP zero-copy RX and TX
      selftests/xsk: exercise XDP detach with bound socket
      net: enic: count XDP and AF_XDP TX in queue statistics

 drivers/net/ethernet/cisco/enic/Makefile         |   3 +-
 drivers/net/ethernet/cisco/enic/enic.h           |  49 ++
 drivers/net/ethernet/cisco/enic/enic_admin.c     |   8 +-
 drivers/net/ethernet/cisco/enic/enic_api.c       |   9 +
 drivers/net/ethernet/cisco/enic/enic_dev.c       |   8 +
 drivers/net/ethernet/cisco/enic/enic_dev.h       |   1 +
 drivers/net/ethernet/cisco/enic/enic_ethtool.c   |  15 +
 drivers/net/ethernet/cisco/enic/enic_main.c      | 755 ++++++++++++++++++++---
 drivers/net/ethernet/cisco/enic/enic_rq.c        |  86 ++-
 drivers/net/ethernet/cisco/enic/enic_wq.c        | 121 +++-
 drivers/net/ethernet/cisco/enic/enic_wq.h        |   2 +-
 drivers/net/ethernet/cisco/enic/enic_xdp.c       | 726 ++++++++++++++++++++++
 drivers/net/ethernet/cisco/enic/enic_xdp.h       |  53 ++
 drivers/net/ethernet/cisco/enic/vnic_dev.c       |  16 +-
 drivers/net/ethernet/cisco/enic/vnic_dev.h       |   2 +
 drivers/net/ethernet/cisco/enic/vnic_enet.h      |   1 +
 drivers/net/ethernet/cisco/enic/vnic_rq.h        |  21 +-
 drivers/net/ethernet/cisco/enic/vnic_wq.h        |  15 +
 tools/testing/selftests/net/lib/xsk/test_xsk.c   |  51 +-
 tools/testing/selftests/net/lib/xsk/test_xsk.h   |   2 +
 tools/testing/selftests/net/lib/xsk/xsk.c        |   4 +-
 tools/testing/selftests/net/lib/xsk/xsk.h        |   2 +-
 tools/testing/selftests/net/lib/xsk/xskxceiver.c |  23 +-
 23 files changed, 1829 insertions(+), 144 deletions(-)
---
base-commit: cf0dd134a16e2e5bb090b385acdbd745d4395807
change-id: 20261130-enic-xdp-rfc-p1-20261130-388b0907802a
prerequisite-patch-id: e90ee2f97349eb5a3bf16169aeeb928a28ec6bf7

Best regards,
--  
Satish Kharat <satishkh@cisco.com>

