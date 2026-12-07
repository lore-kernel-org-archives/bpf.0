Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639768;
	b=glmI+oLc34+G8W8UmJ4tGIxbQW0l3fPQ6IKf2m2SVTNH9KmRKpnFIuYKX27Z2ghJTwBx
	 J9WTwTWdP67X5ZOoGNKi1dFPAroZ2BD3O1m16uYcxVPyln8D2Fy/kSURqOlplqMNjKEFc
	 6GR/Jdt+ePF+9yHvbBOLrFCAsr7NVE8Gt29KlLg3R2bAl8PyHeQqdtDSwxDqUpNIOvbKY
	 RqW1/IX3mUqjlAuoL/QI60TdIxfujhcOO90o0bvgZzHFignOl2nM2P+yUZp8FTf2vYrI8
	 oDIDBpln0CKn9h2BAvDlHL0HYIegzvJuQjyEI79zjECQU19XLhe7qgJdMUUtU8ahM7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mry//e3sOz6Rph3LHKdRD1MMocTeIKsmRsGYV7dKPd8=;
	b=AMykonl1IAkExtGRMzEbETzfELyJedqfpIe04Ig53GgtXMKmupTBdzVYFJIaXcs9fBVd
	 zpDp5dd2QfbQP//8N+80nfGUN8uSbwyMN9hJJutPQJCKG1zZdDkA05IYzLCYb6aohD1mR
	 xuMSGg91+zNa40WIYQjUomtG/AG6DtpwG3ap76woGKeFahS5OnLQJlxGDcHGlArYHfBUI
	 DVHUNW5CEiPleZzYRA3ft3DR+U45LJjIbw96baQ1kOm8IOdFzkiHxnkMNqXxl5F8u3BN/
	 wkGUm/2H2eZeAJRrbhi9ph7FsvAaDB/IFXXpkoJMmZNBqgoNwZZGNZZkXXJ8bmoX9wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+08WyXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0840C606A31D;
	Mon,  7 Dec 2026 10:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+08WyXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8EE1F00A07;
	Mon,  7 Dec 2026 10:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639767;
	bh=mry//e3sOz6Rph3LHKdRD1MMocTeIKsmRsGYV7dKPd8=;
	h=From:To:Cc:Subject:Date;
	b=C+08WyXqAPPU4RMEf/ICSQFBahJ3PTyCLGuC6b6D/1nEczdWiJXmaxWlj8qmft5a5
	 CYVV1b5RbMBUgXmww9iE2wV1VfHHjmfatAmDC1YWxpHcBYX0acT9Ql+uT6hQ/0iYsS
	 2TciJgbRLvkdP4AuHeHZyDr6riOBjjC+sNYYukHr59z/JRAs5ZnhpjjTrWyX0UTBz/
	 1db9yZGZuUM+zv43UD/Oee1yLh7JnYMVUxhi7qcTgYl/mk+Y/PHrb4rVR7HI+s4Dcg
	 siL9D5TTERtffsxwB9b/iuDXDhSHEHkmKgL0SNv+4JweUOPk7LOQcrO11chW1kgOG5
	 7WqM1wOE0zrOQ==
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
	Michal Kubiak <michal.kubiak@intel.com>
Subject: [PATCH net v5 0/4] xsk: Keep the shared info of zero-copy buffers in kernel memory
Date: Mon,  7 Dec 2026 11:35:50 +0100
Message-ID: <20261207103558.3530745-1-bjorn@kernel.org>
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

Patch 4 moves the shared info into the buffer pool and lets the device
write up to the end of each chunk. Patch 1 makes libeth count XSk
XDP_TX buffers one by one, as it read the shared info at a later bulk
flush. Patches 2 and 3 fix skb builders that relied on the old
tailroom. The generic one sized the skb head from the frame size, and
i40e, igb, igc and ixgbe read past the data.

Sashiko found the issues [1], Clément the one of patch 2 earlier [2].
Patch 3 was reproduced on igb in QEMU.

v5 was tested on igb and veth in QEMU with KASAN and kmemleak. The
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
 include/net/xdp.h                            | 32 +++++++++++++---
 include/net/xdp_sock_drv.h                   | 26 +++----------
 include/net/xsk_buff_pool.h                  |  2 +
 net/core/filter.c                            |  2 +-
 net/core/xdp.c                               | 40 ++++++++++++++------
 net/xdp/xdp_umem.c                           |  3 +-
 net/xdp/xsk_buff_pool.c                      | 20 ++++++----
 14 files changed, 97 insertions(+), 63 deletions(-)


base-commit: 229a3df3965f65d673a40b89433518812091eee5
-- 
2.53.1-Meta

