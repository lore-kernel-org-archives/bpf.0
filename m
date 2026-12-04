Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.39.18.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381662;
	b=HMahZHaoPUfR4Vi/vYTCvlJbxO3tQ8jlOJnzfwLw1Gvmp1iy/rgS/RZK4KME37Sxnfae
	 2RbfR99Qwa8uC6qm3iCw4z3H3NAEpSTjSOl7RD5+ScrneX9oFoxRjXxNHEbVOTy7ucqgK
	 szI4B/gwwL/SndmJV1xNZGBnRhU0QGUaZhtT1ThiUrO1eQvmtlKJCwsN+MSbh6448i6UY
	 Ce6WXlzw8fPSCNLJggCNhSJ4LklMNxHJwjl3KtOAMI15S1uVHBbirfAMXWzUxtmfwaknV
	 cfwU01Iq2bnbdVyncesVMacpNcPg5ZeKfq7Fuo8osWLapUgpcpVDayAqL4gM+aNBstQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381662;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:Date;
	bh=Kp9NaYzHLYseRxhZWlGyYN+tlBGR8FGFbuiyaKo+i/Q=;
	b=KUtxlYw2X2b9O0CXVVAPXnuF1sn0bMD/Wda6VS2SBMk9YvHcPfL33ULKYMqL28eB7RML
	 uFj5O3SnZm73vKKVBPHLFKdoQTENSOQRuKoJWFIp++hvXKJeIklgfyuFSTCckdz3q4B5w
	 U/X6okJdDOFaMEAk6FQw+1p0xtxoCyzbve8IHNZ2YVU0lWihtENS6D39NdK5WKnCY+WV+
	 6f39xCUi83qDW6ZL/eg24FoX0mT71TM20mUSK2+BhFg1whq1F5q6CmVcSPFIcAXAjHg4u
	 2meolueAHaSrlj8GZKI3142tJ+Tymi2NjycxbIbYPE05SllaFg9KP4VxR74Ka5X4wZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inode64.com;
	spf=pass smtp.mailfrom=inode64.com;
	dkim=pass header.d=inode64.com header.i=@inode64.com header.a=rsa-sha256 header.s=kvm9 header.b=G5evzuAa;
	arc=none smtp.remote-ip=5.39.18.109
Received: from kvm9.srvdr.com (kvm9.srvdr.com [5.39.18.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FF3606A32C;
	Fri,  4 Dec 2026 10:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FF3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=inode64.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inode64.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inode64.com header.i=@inode64.com header.a=rsa-sha256 header.s=kvm9 header.b=G5evzuAa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=inode64.com
	; s=kvm9; h=Date:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Kp9NaYzHLYseRxhZWlGyYN+tlBGR8FGFbuiyaKo+i/Q=; b=G5evzuAanVs2BdiCOb5hYGy4sL
	UwzfB0yp9zA33rhTJwA7mxyKsLvJztPvGLXrAUe0a14o4Vydu+WGN/XYIlvg1svDVwYZyxOj1nTex
	AOZ99i6mGxumR3k+VE5xfgac5xQzbo0ilmkmB8Li69QPnL8MSEbRWzJtmv+r4S4xBm50=;
Received:  by kvm9.srvdr.com with local   (envelope-from <ffelix@inode64.com>)
	 id 1xZQvY-00000000Jt6-3aZY ;
	Fri, 04 Dec 2026 11:54:08 +0100
From: Francisco Javier Felix Belmonte <ffelix@inode64.com>
To: Frederick Lawler <fred@cloudflare.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=fixed
Content-Transfer-Encoding: 8bit
Message-Id: <E1xZQvY-00000000Jt6-3aZY@kvm9.srvdr.com>
Date: Fri, 04 Dec 2026 11:54:08 +0100

On Wed, 02 Dec 2026 17:01:46 -0600, Frederick Lawler wrote:
> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> NULL when it cannot allocate an skb head. ICE currently clears
> xdp->data before checking for that failure, then passes the buffer to
> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> find and recycle the page-pool buffer, so the NULL pointer can cause
> a page fault instead.

We hit the same crash independently on 4 Dec 2026, on a production
KVM + Ceph host, so here is a second data point for the patch and the
stable backport:

- Kernel 7.3.6 (Gentoo gentoo-sources), not tainted before the oops.
  NIC: E810-XXV for SFP [8086:159b] rev 02, firmware
  4.20 0x8001b91f 1.3346.0.

- No XDP program is attached to either port. Without a program
  ice_run_xdp() returns ICE_XDP_PASS, so every received frame goes
  through construct_skb and any ice user can hit this, not only XDP
  users. It may be worth saying so in the commit message, since the
  subject reads as XDP-specific.

- The trigger was memory pressure: swap was full and the task that the
  interrupt landed on was in direct reclaim (zswap writeback to swap).
  That fits napi_build_skb() failing its GFP_ATOMIC allocation, which
  leaves no trace in the log because napi_skb_cache_get() uses
  __GFP_NOWARN.

- Because it runs in softirq on hardirq exit, the result is "Kernel
  panic - not syncing: Fatal exception in interrupt", and the host
  rebooted (kernel.panic is set). A second CPU oopsed at the same
  address before the panic, so once memory is tight it is not a
  one-off.

- CR2/RAX match yours: RAX is a 16M-aligned struct page address, which
  is what virt_to_page(NULL) gives, i.e. xdp->data was NULL.

- The code is unchanged in v7.4-rc5, 7.3.7 and 6.18.66.

Trimmed oops, recovered from efi-pstore ("?" frames removed):

BUG: unable to handle page fault for address: ffffefbe3e000010
#PF: supervisor read access in kernel mode
#PF: error_code(0x0000) - not-present page
PGD 0 P4D 0
Oops: Oops: 0000 [#1] SMP
CPU: 24 UID: 267 PID: 54622 Comm: msgr-worker-1 Not tainted 7.3.6-gentoo-r1 #5 PREEMPTLAZY
Hardware name: MSI MSIS366/S3661, BIOS ES366AOC.10K 01/15/2025
RIP: 0010:libeth_xdp_return_buff_slow+0x2a/0x40 [libeth_xdp]
Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 b0 fe ff ff 48 8b 3b 31 d2 e8 76 f1 ff ff <48> 8b 78 10 48 89 c6 e8 5a fe ff ff 31 c0 48 89 03 5b c3 0f 1f 00
RAX: ffffefbe3e000000 RBX: ffffb04300718e10 RCX: ffff9d318028e8d0
CR2: ffffefbe3e000010 CR3: 00000001eb2cd000 CR4: 0000000000750ef0
Call Trace:
 <IRQ>
 ice_napi_poll+0xeb4/0x1080 [ice]
 __napi_poll+0x103/0x1f0
 net_rx_action+0x145/0x290
 handle_softirqs+0xbc/0x250
 __irq_exit_rcu+0x9d/0xd0
 common_interrupt+0x79/0xa0
 </IRQ>
 <TASK>
 asm_common_interrupt+0x22/0x40
RIP: 0010:_raw_spin_unlock_irq+0xc/0x20
 raid5_get_active_stripe+0x183/0x430
 raid5_make_request+0x20f/0x14b0
 md_handle_request+0x1a1/0x370
 __submit_bio+0x76/0x1b0
 submit_bio_noacct_nocheck+0xfd/0x350
 swap_write_submit+0x2e/0x50
 shrink_memcg_cb+0x1ea/0x2a0
 __list_lru_walk_one+0xe4/0x200
 list_lru_walk_one+0x7/0x10
 zswap_shrinker_scan+0x4c/0x80
 do_shrink_slab+0x126/0x360
 shrink_slab+0x2d4/0x490
 shrink_one+0xd8/0x1c0
 shrink_node+0xb9b/0xe90
 do_try_to_free_pages+0xbb/0x470
 try_to_free_pages+0xb5/0x1c0
 __alloc_pages_slowpath.constprop.0+0x769/0x1420
 __alloc_frozen_pages_noprof+0x33d/0x3a0
 alloc_pages_node_noprof+0x37/0x60
 skb_page_frag_refill+0xb6/0xe0
 sk_page_frag_refill+0x18/0xa0
 tcp_sendmsg_locked+0x2e1/0x1230
 tcp_sendmsg+0x26/0x40
 ____sys_sendmsg+0xac/0x250
 ___sys_sendmsg+0x63/0x90
 __sys_sendmsg+0x5c/0xc0
 do_syscall_64+0x82/0x1260
 entry_SYSCALL_64_after_hwframe+0x4b/0x53
 </TASK>
---[ end trace 0000000000000000 ]---
BUG: unable to handle page fault for address: ffffefbe3e000010
Oops: Oops: 0000 [#2] SMP
CPU: 15 UID: 267 PID: 61928 Comm: tp_osd_tp Tainted: G      D             7.3.6-gentoo-r1 #5 PREEMPTLAZY
RIP: 0010:libeth_xdp_return_buff_slow+0x2a/0x40 [libeth_xdp]
Kernel panic - not syncing: Fatal exception in interrupt

We had arrived at the same change, so the fix matches our analysis.

Since then we have applied the patch as posted on top of 7.3.7 and
rebooted another of our hosts into it, with the same NIC and firmware
(both ports up at 25G as Open vSwitch ports, no XDP program). It
boots and passes traffic normally, with no new warnings in dmesg.
That host is not short of memory, so the failure path itself has not
been hit there; the host that crashed gets the same kernel next. With
the fix, that path bumps rx_alloc_fail in ethtool -S instead of
oopsing, so we can report back if it ever goes up there.

Tested-by: Francisco Javier Felix Belmonte <ffelix@inode64.com>

Thanks for sending it.
