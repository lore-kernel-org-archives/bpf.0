Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889159;
	b=CQIariXPYrHQwvvDIX7ZNBI1NiEnx6hp1BEYlH8jscG7/9p419MkkMbiZcUTHZGMsxc9
	 CZVrX2LzntcVcAG4jcC6L3brwIF2uKv2fRlDHHy4/WpvlScl4btxPCXc79pOxOcYjdLio
	 QyGQ3+d1ou3F0QcaO+8bT0ObLeVmSxyJogLxAJUcwVLkIvV388nF5zwMKPUMQrqCybkhW
	 o7aIud6meEDzzJQHJK8i/iHC1HaJwsNbAKqHVd6ozEOGB+vV8rI5xWL/203rutPvxf803
	 dPPA8+QC7xiWB+eQzOMxOkxjY5V022PL02/2OjagtvN4+aN4f3bKHf1VJzY/SoOLMAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JerFymzzPEKIvSFCz2h7YO/CnL+TCZIYQF7Un2KmIv0=;
	b=KcFa6vDWwe4UqX+ReEZKq3WGWyYubvtxHz+VcvHnIfAsEDYZ62/EEt0GK4oo1MuOl6cQ
	 t5jLgGCtmA51n8ZTIIjNrNWT0tAVPmnVGhOu+g1PRZI2saBpAz2Aj0RzzCtkyD+szRjzL
	 pyyMoPPaV3Lrpk/mcBRkqsCV9tOptvRlZkNY6ng7iDYOAdM6NZ3snevXp3XpKeUMP5gwr
	 or++qKTYaB4Miuxkvz4qrTQfYupNN7yr/rYDqdVAyfypEU3zkzRT0ak1xYBGsk1HOCSiV
	 QYlNPXD22imSGYwsRUteqlQ99Oa48zG1RTuFWjwclcWAJFcdEgUySV6jjcfFKlkGGCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gyb9BjnC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D4D606A31A;
	Thu, 10 Dec 2026 07:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gyb9BjnC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE481F0092B;
	Thu, 10 Dec 2026 07:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889159;
	bh=JerFymzzPEKIvSFCz2h7YO/CnL+TCZIYQF7Un2KmIv0=;
	h=From:To:Cc:Subject:Date;
	b=Gyb9BjnCjQI5oaxt+ljGj8/Or8ydEbl0LFJ+0Sah5CBxLz+VXYkiRbP0TkJCvQqsM
	 4q2/TrfnSLUdti+fv2Q8wbd7e09thG75/mJf8/d9y+brmLE/8hThV8GtviDpHBMu2H
	 vBkW7+W8UhF0PaWmdgzn5Ue7f18saxZcFHU0QmRXVyQcnD+MDWAOsnU4gTB2DHd406
	 Yzpuu6cdCNyapoi+5zUfJAt0Jq/OLWbL6UjLHRy2iZatUTxNplVKB4FFIDTNQ+FjL1
	 UyAtL7zs4eBujk0ilRHLJvi+0jLvm95B+f3IjTJrcno4TgfVgOhwXZttsYiQahXzs7
	 sdIHM2/wSUY6g==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	intel-wired-lan@lists.osuosl.org,
	=?UTF-8?q?Cl=C3=A9ment=20Lecigne?= <clecigne@google.com>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Michal Kubiak <michal.kubiak@intel.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v7 0/4] xsk: Keep the shared info of zero-copy buffers in kernel memory
Date: Thu, 10 Dec 2026 08:52:22 +0100
Message-ID: <20261210075229.2611142-1-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A packet that AF_XDP receives in zero-copy mode over several buffers
keeps its shared info, the fragment list and its count, in the UMEM,
which userspace can write while the kernel uses it. A rewritten list
or count makes the kernel read and write out of bounds.

Patch 4 moves the shared info into the buffer pool. Patch 1 makes
libeth count XSk XDP_TX buffers one by one, as it read the shared info
at a later bulk flush. Patches 2 and 3 fix skb builders that relied on
a tailroom that single-buffer pools do not reserve. The generic one
sized the skb head from the frame size, and i40e, igb, igc and ixgbe
read past the data.

Sashiko found the issues [1], Clément the one of patch 2 earlier [2].
Patch 3 was reproduced on igb in QEMU.

v7 was tested on igb and veth in QEMU with KASAN and kmemleak. The
AF_XDP selftests give the same results as on net/main, and the patch 3
reproducer faults without that patch and passes with it. v2 was also
tested on virtio-net and on mlx5 hardware. None covers multi-buffer
zero copy, XDP_TX on idpf or the generic skb builder, so i40e, ice,
idpf and gve are only build-tested, patch 1 included. Intel folks,
could you run your multi-buffer zero-copy and XDP_TX tests on them?

Also found and not touched here: libeth may send only the first
buffers of a multi-buffer XDP_TX or .ndo_xdp_xmit frame when the XDPSQ
fills up, and drops the rest. The head stays on the ring without its
last descriptor. Patch 1 fixes the count of such a frame for XSk
XDP_TX, but for the other two the head still counts the whole frame.

libeth can also leave the frags flag on the head of an XSk XDP_TX frame
when a bulk flush fails partway, and free that head later with
whatever fragment list the pool holds by then. That predates this
series, and the libeth folks will fix it separately.

Changes in v7:
- Patch 4: do not reset the fragment count on free. With the shared
  info in the pool, a late free of a libeth XDP_TX head would write
  the count of the packet the pool builds next. The first fragment of
  a packet sets it (Sashiko)
- Add Jason's reviews, rebase on net

Changes in v6:
- Patch 4: keep the tailroom of multi-buffer pools and the UMEM
  headroom limit, and say that a backport needs only patch 1. Handing
  the whole chunk to the device moves to net-next (Dragos)
- Patches 2 and 3: drop the sentence about the last patch
- Patch 3: give a reproducer without tail growth, as v6 no longer
  lets the tail grow to the end of a chunk
- Add Dragos's acks, rebase on net

Changes in v5:
- Same code as v3, with the messages and tags of v4
- Drop v4 patch 1, which made libeth count completed XDP_TX buffers
  up. With an exact count, a partly sent non-XSk XDP_TX frame can
  bring the in-flight count of idpf to 0 too early, and idpf then
  completes XDP_TX buffers as XSk xmit frames. An idpf XDPSQ shared
  with XSk xmit needs a wider idpf and libeth fix (Sashiko)
- Patch 1: keep the old sign, as acked on v3
- Rebase on net

Changes in v4:
- New patch 1: count completed XDP_TX buffers up in libeth. v2 left
  it for a separate fix, but patch 2 depends on it (Sashiko)
- Patch 2: count up after patch 1, and describe a frame cut short by
  a full XDPSQ (Sashiko)
- Patch 3: give the worst case, the whole shared info (Sashiko)
- Patch 5: state what a forged shared info allows, and the privilege
  it needs (Sashiko)
- Add Maciej's reviews, rebase on net

Changes in v3:
- Patch 2: describe the 2K chunk case and its impact (Sashiko)
- Patch 4: give the shared info of the pool its own cache lines after
  the data path members (Maciej)
- Patch 4: say that backports need patches 1 to 3 (Sashiko)
- Add Olek's acks, rebase on net

Changes in v2:
- New patches 2 and 3 (Sashiko, Clément)
- Patches 1 and 4: kernel-doc, buffer flag and ordering fixes
  (Sashiko)
- Drop the selftest patch, it goes to net-next (Maciej)

v6: https://lore.kernel.org/netdev/20261209065904.1420738-1-bjorn@kernel.org/
v5: https://lore.kernel.org/netdev/20261207103558.3530745-1-bjorn@kernel.org/
v4: https://lore.kernel.org/netdev/20261204142030.626820-1-bjorn@kernel.org/
v3: https://lore.kernel.org/netdev/20261203095647.3448925-1-bjorn@kernel.org/
v2: https://lore.kernel.org/netdev/20261130123737.125432-1-bjorn@kernel.org/
v1: https://lore.kernel.org/netdev/20261127142131.3527737-1-bjorn@kernel.org/

[1] https://lore.kernel.org/netdev/179561567996.3135.9952128421877275714@kernel.org/
[2] https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/

Björn Töpel (4):
  libeth: xsk: Count each XDP_TX buffer on its own
  xdp: Size zero-copy skbs from the data, not the frame size
  intel: Copy the exact length of XSk packets to skbs
  xsk: Keep the shared info of zero-copy buffers in kernel memory

 drivers/net/ethernet/intel/i40e/i40e_xsk.c   |  3 +-
 drivers/net/ethernet/intel/igb/igb_xsk.c     |  3 +-
 drivers/net/ethernet/intel/igc/igc_main.c    |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c |  3 +-
 include/net/libeth/tx.h                      |  8 ++--
 include/net/libeth/xdp.h                     |  9 ++++-
 include/net/libeth/xsk.h                     |  6 ++-
 include/net/xdp.h                            | 13 +++++++
 include/net/xdp_sock_drv.h                   |  8 ++--
 include/net/xsk_buff_pool.h                  |  2 +
 net/core/xdp.c                               | 40 ++++++++++++++------
 net/xdp/xsk_buff_pool.c                      | 13 ++++++-
 12 files changed, 80 insertions(+), 31 deletions(-)


base-commit: f19082084d60cac532a1be84a9a1d95fadc5416f
-- 
2.56.1

