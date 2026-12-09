Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820527;
	b=IlZPkgRoP1lyfxYAm5buotxYihveavCiDJ8u4UvUIFsA4mP5as93ltVbGO0ZKV32rhM6
	 6G9QHQX0przKM303ep3DoQrsidIe/kNBMDpwkVP1B097GpxspgWzacRE+GI/SpUQKVpfT
	 Qp3LV/fCpP4+t+Zr5bpLgmqPGocGPkHQthZNU81ysxAJNF/a42Dp7uG+GEnH9Pl+2pzeJ
	 5A+5fHKM8yVQLiEMYZPRUxxcSUpgI2o/Mu4Uabjnlglw5Wb9WIvyHBEJfvWJKdINhP2zO
	 LTXQlUVRoa/13AVkUCdORm6PaNW6US4ix7DXK0PQEtoRepttuOK5uJ9827Tf6WAW15A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
	b=IiFDjtZgo+A/D8maxOxExPXlYULEGZtzp/ltEIAPMl30EKk1DiZd/MVcAYuhhGqVvuWA
	 PeXQ//V0xOmluJh/f5y7OaLo2IOV9FlsEomRawH99Fxd3KrNvNBvaahSyFjYMF6NGwfqb
	 EJTjX9/r/AUjxeHcyurtOKKKjaMgG5R8/VdCkp0332EHkJD0ovlmkGwiFHzkQoL4C2486
	 F+o///cG/ZRLBSdrKEQstuNN6m+Yi3gSPmdQInDCI7NxRdejPOGIwHWaDVoaoifbG9qwW
	 30hf4XwVSR8t92AXUC1a9UGzoEbSeZo3OiWBVuT8nHGRbXOUzie8U0Qn2cULpMsaqAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cP8wa8Nf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AEB606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 12:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cP8wa8Nf
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b049886bb1so3570171fa.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 04:48:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820525; cv=none;
        d=google.com; s=arc-20260327;
        b=AlgaD+npIcnb2S5Xp/xTysuo1m2hnEqJrG9cyWofrw9VIJafV41YIEiQ9lM3h44mj5
         fUkXWGzgl1hMMNq0Ekl5plyOOjx8uhugvBD6qJlr9TQJLhtn4OUrsPRW79lgtLeXlRaJ
         VnLRJTSb26AeSsSgtAjNq43q6XN49FR0RJUM2IBFsEOwbdoES5Kotn1Q24w6GFWP2ulr
         Tt1mp2UmmzDVe2kI1zN+PKz+7Pv3WSh38L7xiro/nNdhbMfpEk8aAkumqAQ93r62Twjt
         Z7fQ2ma+i9TUdJyRkdUknTCC2c2uyNZR942VS9QtBVOe84Wx0ny+2vVR81veB7ISfFg0
         8DoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
        fh=oz7JwXpAaoFeSPdmTsh/VB8xCuvPOzbtwHiMAl9Rtcw=;
        b=VJ+tqf//HTSM90nvvVwSUYyKRDxufh27GfzgFTc6RkfWgvQjUTUjE6ZPGVnERjx3QJ
         uzOFmd4lXpk4y0UkgQWIY+MD/3lWeGJPorPSTYHCfWYuNmeHoexacrVRru1IsewlZc7M
         tHIj7qaae/2CVMqnleQudWEoD6Wvete1gHRZqFYytkoJpr70hiqYN5zhKOyAfg/SxNrw
         okL4U03efcTGAFZgT0yVdz9XG26AnXg1+aeRTU/HJ/FCI3cIVYxRR0vH3jBlFtLxm5t9
         2LQb+Nvv+wSaav2B75wj82HkTKFWFsTyn9AF2xHyFzXnC2wdDsbHVvBvZDR1/IKrb4gV
         t9Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820525; x=1797425325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
        b=cP8wa8NfR6KVj208LpAI/B7Gs+2I70PA1EzrpQZoOxYXyW68UXVG1nkkKP+IkBrFFa
         /y38S2bAKB+VmunFanyKI+xfnKQgq2jo37p+Q8Xw/H8x7XqzHxG0tttR0Io8F3M6n0Kv
         N98uX6N6+3gknob89FN6XVBN/oa5Gyw5n8u71wzSeZOy2TEPF2hztjy6FZSdXLtv3M7h
         hzjdQN9YdPF+cxt02QFxM1zqxjRjBk30vyjErsWD05t8t1zC5h4BmG1y43D/7JFRXKDe
         1KAGb7hXr9j0a9GxooTEroaRRssiK9XYOa83VbGo1B6reaswjltrWrsi9iwm8TGeUOx3
         XAsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820525; x=1797425325;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
        b=KF0w9LQVqQNu228DE8t1OafGi9fnBpJhESWhQT6duel62uMtXQyLb9/4jl1PvLjcvH
         ENFEMpzXcqZfEQSpV+qubddgiu8UvDdhoqSFyerscJB8rTAqqgSIaL5r8rskDCGvuhvN
         5V83JsyCb2NnSrRhPObpQcatnmwZFFMhk43cqBHZEobMp20CprTtKyAH3P6fhDG/vuNh
         O8C5/ezD63j5FAaMkv6EDnbNSFdtWXzWnEttTpORCUutRcDpRGVDUIFxmJuCR12YBsAB
         xozE8eiAf5xGMRxqYrX1oRa29nPgKq1/JKf1Y8kdni2ZcvTMFTV5f/y+oIXrdgErp/1x
         HA5Q==
X-Forwarded-Encrypted: i=1; AL+hErEOvp/jzKGHJfepY21mwzeS47+f0NuNU4T6jl+WKKAoL/AhPycrXtkrYiS7svZdhRk9vpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiM2J6ixqmWpKw1dTUtK58nPgDujAu8fnIrm3ez4m2dHwjC5AM
	Z726txBwzvUW03sCbwp+V8Dss2EObMbBmYkbO90lgmYsm4LvWvsJTH59gTV7KSLxFBk6LJIcxpc
	0dxthLHXzqh3XLFlp4r3ZroqV8UoRx+k=
X-Gm-Gg: AZFdTZfxtnB7BMKdU5zimqQS84I0pla12qEu9XHiXJVT1Io+yhzc9JMcIAuA/rekaqN
	J+/zZkFabEURxszhiczTai8nxc09hdgKtQdTsa+30q1zQ+LAJx1tL+stmaN5t3oVwwZ6ytEFOKI
	wmt4HhqBdtDmg1fTi6jfuQ+ihWW0NjOX1WkSFqYr8faF+Wgb4f7K4A6H8umYLDlYOJOClSNxVk8
	fUTUJX/go6VLYUfn1y5+j6vQUzXxmAyAH68UX8xLWnj9ZK+N4xlDyoFUHqI2joHGC5hzOrShbrE
	WQrDducaPZTvNUTyJLpSb/HMFy7N5q7huD6jqjZ8MKoRnKm6T2HPfnDHHB4WCZ54bbzrg36GJsL
	ikDsmw30Uc1d7rR7NoxaU3j39BAO5A03MuUoN40STo0Y7dN1wt+Y0tlu41g7fmEb3XfUpMjyofz
	ix/zwkuY5LRdScKqjAAl6MMmwgR3aB780exOPN+gM244MTyl4nE+A=
X-Received: by 2002:ac2:5691:0:b0:5c3:9bfd:780e with SMTP id
 2adb3069b0e04-5c3b4b7d114mr684229e87.56.1796820524819; Wed, 09 Dec 2026
 04:48:44 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209065904.1420738-1-bjorn@kernel.org>
In-Reply-To: <20261209065904.1420738-1-bjorn@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 9 Dec 2026 20:48:06 +0800
X-Gm-Features: Aa3M54pkIY0BZv5lsavl-2IuickKJ5xO9_9lXFesTZvxEolUYIB4VFhTTKbQN5g
Message-ID: <CAL+tcoCBXwrgXrpm_ZWoxH8JAHuspcgmzs=bHq3KX+pRzATK1Q@mail.gmail.com>
Subject: Re: [PATCH net v6 0/4] xsk: Keep the shared info of zero-copy buffers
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
	Michal Kubiak <michal.kubiak@intel.com>, Dragos Tatulea <dtatulea@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:59=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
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
> v6 was tested on igb and veth in QEMU with KASAN and kmemleak. The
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
>  include/net/xdp_sock_drv.h                   |  7 +++-
>  include/net/xsk_buff_pool.h                  |  2 +
>  net/core/xdp.c                               | 40 ++++++++++++++------
>  net/xdp/xsk_buff_pool.c                      | 13 ++++++-
>  12 files changed, 80 insertions(+), 30 deletions(-)

Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>

Thanks for the fixes!
