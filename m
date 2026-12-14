Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259766;
	b=Mxwlj9zG1cxCc9H8t9yjsBgkqvsMLw265ddKJcCRDwk+J4q6KpR0uslFrJoaClmVqARI
	 7e2tK9c3ws/aXkO0ctyX3dVI47RNS3Cs5cohc1kBM+b1QHSSu+6QS46xiYAQ2NuOXfL3y
	 2hTzV28HbxoWuVqQvV2pFw6nUUQgYcik6QBHNYYIlRCEb7QMpRjyyy00mmrgYgxjgT9zG
	 i5OPtQsCxENKPf3c4aV47ZLczlO4a2de9l/Zz/VjsukCxWEDM0jit0qEA/Q4roAvsEw61
	 KypG0KbKltmHnWvPlH7HOaxT9cdXWsAU/ZpcX0wLD9rmzPvFMc+O62Ss0nuig0XHZ/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
	b=BlQhyWE+dSwR4/Dk9VKob/ciZJ9W/TwVHt0M6xNWlEufVjqpKgAJSrJ3mQPOslC9mxTV
	 Jf8QtDTuE57wRD0SxDLlLzT3Ijwo6CgMTiGpyiEfzq4WJZBzO+F9V/B3ykoBTOhlwv/lg
	 ot+ozYsVt1037/gEiZZW0G/ZcXUbF1OoyqakgxleIxpmnfcXT4ZiYrViM6dz+5nGfbYft
	 qCwBt1IjVLPNxkrYbLh4KvpLnG5e855La+0/XLQjNnH6g0gzQKhAjsWFE+qlCZLE823AI
	 y3o6+UgcRkk7NzkbccqbQo6uQCIMLNClQIjPVT9RMn+ZU5jVNFHxS36x8Y/WFlQCbsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZ9jtnL8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D3F606AA32
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D3F606AA32
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZ9jtnL8
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1957679a91.3
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 06:49:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259765; cv=none;
        d=google.com; s=arc-20260327;
        b=nGvrDDbDfjHlwE4BlJSTlv+ZRFhAikpjEZkDQD6zpJw6qbtuc0OJs9APv8Gii18LoI
         zzg/fsUuzG/sTj6epL+YdHqdTVTtSYVnIokE2En+nuBwvRGYLm4lqP5SP6XyeWUp0u0t
         2USV4Lor68kV9ol+HxKdszOFH8a6me2O6WqHnHOft1vGg0yVNjAiV2g4tJJkFI6BYnR6
         qyu1MVLoTUN9hsFwQFZQOv5k7njvqCmR+sg2MRbkUbDyluIKvvUzjHHENbO9bkgo+84R
         7R4RMWT7mvAykpgxTNB/4UeLYvILQ6CpXkD7RQnh/6lK57/qULltypU8a6sW437fq6mZ
         IshQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
        fh=5fxp+BoMf6xDYlqn51lwlhqo/3bJsW0FAEey+MvvmlA=;
        b=i45NuI1P5ev1/VYAROLRBdvQvC+CBL4zSuOx9P323DpCf0Xzw11IAJdXbnSigFxXnO
         UmCAOeyywyv6WiVjEBomDAaLQnY1ltZDXvapVO/kLCKBrTZnVmpDwDF+RQHHFtaDnoOU
         6yUzY87cmG5xHLjkQSeQhQn8rPrnOomwFbQxGcOhe6MtH/EnbqNG6vqCyhK97lz0Q6dC
         VBCFQCOb0HuKG6kbRIh9zyljol1a97w5C+EK/mZ6L4RVVc1/QOqjbQmIqsSa4j5qHkv9
         fEhDgLx4rUgMToNiPCtDrf5HFO/UNj2LZ1kI+u15d7A4lJKLqwuCqFbej8udiSky3wys
         y28A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259765; x=1797864565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
        b=QZ9jtnL8xuE7VBFWrypUi55GbSShjb2oUhnez/VUy1QhbN3OWgD/yQ5HvqPqPYnIYD
         1ZX1NvtTvDobbdRElVs61hgUigX4tIFdKAOPkleUBP1vCpkcSFhevGP4TXhMr7gWJXGl
         aNGXPKqmGlpsSg80/JxEt4cvDY3iTAN93VfoRDn4Tn22QPATAe0qEDBl4mbHDbGBz3pJ
         c02GZfbTI/p0IiPFkEBMzrm+Hp0Rb64YDcTm0SlBMP9ugdNArq/dZ9hew84trAtSV3cR
         xbYo/sz4owi0PgBQ6F9HBDNUvlfYoK+8FS4y19Y8xbnKHg25rjnmtsIzm9AGSZrJaEVP
         gr+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259765; x=1797864565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
        b=HmjNVX6eU71OiKg3qfymIj4JshTeAFM8LfTnnoX22tLVEnBzjngFo/EYz4PKOSsUXV
         zSS7mClUba0yPSIdXLHhK+2GEd8/d/7zp9N549SHx4UoWSQlwBNNXzgz0MaU1bjeTrso
         H9Z68mWzt7a3BOFSNfH+opHdyskpACZ2/MQyGreggMNt4sI2W6pSspumkXkzXTXVW+P8
         P1uQDZRCZwqpEtUg7/c93STsZd9hC3kKvsztgLHjweVsHOHSiFDHv3S5AnNw86X33h+f
         78N3jhfQKC9ImrPTMrv/fmqIc2sYwW3mqj6m4UJrVLVsxsM9pppKycOrEwDMBm6HKdMe
         ToSw==
X-Forwarded-Encrypted: i=1; AL+hErFilA5h6LYxcQWxD2uLQBfgP9hk9H4lKVAMUIUqphzVQWLNaGVOvcp5k06qIi2midk9KhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtwJQRbBzGCKuqe1zncJshz6nz1bLulcVa+0gnT4Z1mQ6s+Ulu
	3HmafTW24jb146cUb0vL50FNgCq5izeurBkn6ssGbEhUp1c477i38dq5EepDy8IWZqOgvFaZBPn
	UDq9ClIbBek4Uunu2xd3z+n8Pc+xrDaA=
X-Gm-Gg: AZFdTZeuYROH/YX3rAwDctpy4rNGS2HUEsA6c99r3kEtX01/XbDI5nEnxta84wgYz7l
	zXA6B9D4o2/02fwpSjfuKe+OmEstftTtwtANUwDN/s01ozX2af3OkvGtmzUkyU/iM64CNF0ogUA
	8Zg7FBUGTatpeQrIySqxlVUKdzvWze3AaXFWji5SXkvrKJP+D8vL1Iz0FBDFlQ6KDh5umweond2
	L2p2IlOMZhMmIjJH+lQeeHyqR9TOVgRKRK7/LC1KXCIRgCpIGHv/nDFZrYneRVKoJyRCzfZO8rw
	jk3wKJ+pu73+5eeLNubrcIJ9TevDxTaoeBnlrFE8pivcfPW1omuMhqzn/p7s8sHvSYJHPOVKY9K
	AgQfVky4tt1IEKbu13haI+FhhnCHZ5IYqLePOHFVpJWPovbDr0g4AnbUfShtX
X-Received: by 2002:a17:90b:5590:b0:3b4:ab19:ae01 with SMTP id
 98e67ed59e1d1-3b8e0648d9dmr5289057a91.21.1797259765059; Mon, 14 Dec 2026
 06:49:25 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210075229.2611142-1-bjorn@kernel.org>
In-Reply-To: <20261210075229.2611142-1-bjorn@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 14 Dec 2026 15:49:11 +0100
X-Gm-Features: Aa3M54pOxYJ5Pxj5wVjhyTzRxbmIlow2iWsmJR50rJNRRTXtUhQ00YjMBNE6yUw
Message-ID: <CAJ8uoz2si5xpEmPhprhQwmTzCQATWGo=riHRyycduxQua7xtcw@mail.gmail.com>
Subject: Re: [PATCH net v7 0/4] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	intel-wired-lan@lists.osuosl.org, =?UTF-8?Q?Cl=C3=A9ment_Lecigne?= <clecigne@google.com>, 
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, 
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, Kurt Kanzenbach <kurt@linutronix.de>, 
	Michal Kubiak <michal.kubiak@intel.com>, Dragos Tatulea <dtatulea@nvidia.com>, 
	Jason Xing <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 10 Dec 2026 at 08:56, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrot=
e:
>
> A packet that AF_XDP receives in zero-copy mode over several buffers
> keeps its shared info, the fragment list and its count, in the UMEM,
> which userspace can write while the kernel uses it. A rewritten list
> or count makes the kernel read and write out of bounds.
>
> Patch 4 moves the shared info into the buffer pool. Patch 1 makes
> libeth count XSk XDP_TX buffers one by one, as it read the shared info
> at a later bulk flush. Patches 2 and 3 fix skb builders that relied on
> a tailroom that single-buffer pools do not reserve. The generic one
> sized the skb head from the frame size, and i40e, igb, igc and ixgbe
> read past the data.
>
> Sashiko found the issues [1], Cl=C3=A9ment the one of patch 2 earlier [2]=
.
> Patch 3 was reproduced on igb in QEMU.
>
> v7 was tested on igb and veth in QEMU with KASAN and kmemleak. The
> AF_XDP selftests give the same results as on net/main, and the patch 3
> reproducer faults without that patch and passes with it. v2 was also
> tested on virtio-net and on mlx5 hardware. None covers multi-buffer
> zero copy, XDP_TX on idpf or the generic skb builder, so i40e, ice,
> idpf and gve are only build-tested, patch 1 included. Intel folks,
> could you run your multi-buffer zero-copy and XDP_TX tests on them?
>
> Also found and not touched here: libeth may send only the first
> buffers of a multi-buffer XDP_TX or .ndo_xdp_xmit frame when the XDPSQ
> fills up, and drops the rest. The head stays on the ring without its
> last descriptor. Patch 1 fixes the count of such a frame for XSk
> XDP_TX, but for the other two the head still counts the whole frame.
>
> libeth can also leave the frags flag on the head of an XSk XDP_TX frame
> when a bulk flush fails partway, and free that head later with
> whatever fragment list the pool holds by then. That predates this
> series, and the libeth folks will fix it separately.

Thanks for this fix Bj=C3=B6rn!

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> Changes in v7:
> - Patch 4: do not reset the fragment count on free. With the shared
>   info in the pool, a late free of a libeth XDP_TX head would write
>   the count of the packet the pool builds next. The first fragment of
>   a packet sets it (Sashiko)
> - Add Jason's reviews, rebase on net
>
> Changes in v6:
> - Patch 4: keep the tailroom of multi-buffer pools and the UMEM
>   headroom limit, and say that a backport needs only patch 1. Handing
>   the whole chunk to the device moves to net-next (Dragos)
> - Patches 2 and 3: drop the sentence about the last patch
> - Patch 3: give a reproducer without tail growth, as v6 no longer
>   lets the tail grow to the end of a chunk
> - Add Dragos's acks, rebase on net
>
> Changes in v5:
> - Same code as v3, with the messages and tags of v4
> - Drop v4 patch 1, which made libeth count completed XDP_TX buffers
>   up. With an exact count, a partly sent non-XSk XDP_TX frame can
>   bring the in-flight count of idpf to 0 too early, and idpf then
>   completes XDP_TX buffers as XSk xmit frames. An idpf XDPSQ shared
>   with XSk xmit needs a wider idpf and libeth fix (Sashiko)
> - Patch 1: keep the old sign, as acked on v3
> - Rebase on net
>
> Changes in v4:
> - New patch 1: count completed XDP_TX buffers up in libeth. v2 left
>   it for a separate fix, but patch 2 depends on it (Sashiko)
> - Patch 2: count up after patch 1, and describe a frame cut short by
>   a full XDPSQ (Sashiko)
> - Patch 3: give the worst case, the whole shared info (Sashiko)
> - Patch 5: state what a forged shared info allows, and the privilege
>   it needs (Sashiko)
> - Add Maciej's reviews, rebase on net
>
> Changes in v3:
> - Patch 2: describe the 2K chunk case and its impact (Sashiko)
> - Patch 4: give the shared info of the pool its own cache lines after
>   the data path members (Maciej)
> - Patch 4: say that backports need patches 1 to 3 (Sashiko)
> - Add Olek's acks, rebase on net
>
> Changes in v2:
> - New patches 2 and 3 (Sashiko, Cl=C3=A9ment)
> - Patches 1 and 4: kernel-doc, buffer flag and ordering fixes
>   (Sashiko)
> - Drop the selftest patch, it goes to net-next (Maciej)
>
> v6: https://lore.kernel.org/netdev/20261209065904.1420738-1-bjorn@kernel.=
org/
> v5: https://lore.kernel.org/netdev/20261207103558.3530745-1-bjorn@kernel.=
org/
> v4: https://lore.kernel.org/netdev/20261204142030.626820-1-bjorn@kernel.o=
rg/
> v3: https://lore.kernel.org/netdev/20261203095647.3448925-1-bjorn@kernel.=
org/
> v2: https://lore.kernel.org/netdev/20261130123737.125432-1-bjorn@kernel.o=
rg/
> v1: https://lore.kernel.org/netdev/20261127142131.3527737-1-bjorn@kernel.=
org/
>
> [1] https://lore.kernel.org/netdev/179561567996.3135.9952128421877275714@=
kernel.org/
> [2] https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.=
com/
>
> Bj=C3=B6rn T=C3=B6pel (4):
>   libeth: xsk: Count each XDP_TX buffer on its own
>   xdp: Size zero-copy skbs from the data, not the frame size
>   intel: Copy the exact length of XSk packets to skbs
>   xsk: Keep the shared info of zero-copy buffers in kernel memory
>
>  drivers/net/ethernet/intel/i40e/i40e_xsk.c   |  3 +-
>  drivers/net/ethernet/intel/igb/igb_xsk.c     |  3 +-
>  drivers/net/ethernet/intel/igc/igc_main.c    |  3 +-
>  drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c |  3 +-
>  include/net/libeth/tx.h                      |  8 ++--
>  include/net/libeth/xdp.h                     |  9 ++++-
>  include/net/libeth/xsk.h                     |  6 ++-
>  include/net/xdp.h                            | 13 +++++++
>  include/net/xdp_sock_drv.h                   |  8 ++--
>  include/net/xsk_buff_pool.h                  |  2 +
>  net/core/xdp.c                               | 40 ++++++++++++++------
>  net/xdp/xsk_buff_pool.c                      | 13 ++++++-
>  12 files changed, 80 insertions(+), 31 deletions(-)
>
>
> base-commit: f19082084d60cac532a1be84a9a1d95fadc5416f
> --
> 2.56.1
>
>
