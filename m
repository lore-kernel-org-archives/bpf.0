Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878385;
	b=qJFM6+3J5eQZfZH+fQA1RgF903kPqf6LDmdNWdEYdjJrq/AK2bRyH9h47b4ByWhTy6pv
	 T0joLZ+TVZajO2WoFoiivhiXhYt64nHKX6y24HF7td1ySbDC51x+5dxOPl2CJ9eJWSC5O
	 boFNAoQwkqdBNFZxCPM1fwJlgke2SHNuNR9yUqdX5/4/4OLHnOVbU6oqQGTzehlUu1W1F
	 H+SikUm6zWN80aQnr1jJao6qAFJ5RjBl8lNjXlAdmbtXdzSWusBeWwnhpVn5bkmLBQVkh
	 w6ufGqkAjUKvYCRdqUx9Xpkk5fcBMZ4xWFGviR+RXdGg7inCRja3svmezBBlP2+fkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
	b=hVvJc6gc4fHyQvbjzgmQ/UpOUhuEnovx6RHNgdC6/SJMhsYqX4eOFImOCxRiAansyrBi
	 ZYDQLhjBj0Afnqwj0j6ATi5R0LdN08zNJvp06y4BRQ7bU2QXOvro1WitVjL4LY/gL8DfE
	 ixLs3L0w86O6gsImREC6kIrKbZL0T6BMIKbh/mfst8ZiZVL7TlLJE/BCfaOYtZDA8fgNw
	 yRhcXdHI1GVvkLv6FkEmD6i+oRBD4P9Om4TfTBJvgzL31k3OExOsN5/R42I6q1WI22j9Y
	 CizkaM/zi7vOknLgyhcj/TSs4KZ93qk4j8XN+e0sx4NwTY4ErjkPqLZ1hdqx/7i5CEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=VD+J3Fpu;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F61C606B9A5
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F61C606B9A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=VD+J3Fpu
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e62bd929acso14637b3a.1
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878385; x=1798483185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
        b=VD+J3FpuiwjVpp9G8yuRoKLOT7w8lc/YWDzIZztulwgabXI9tldkKxHvA8au1YzRq5
         Mx1oXIDtCsZ2zbsrDfSJtXuOm6d+KLlaFMq36GtjhkIRVbZlKGBT68kiYwOVXIdqULNs
         aPI4FIX9kWeVLqRvNGtdw6fongNT0+sGdRmmnwjzC5mqYQlkHiBRdGRzvpVSIW4Xjzgp
         ZaIzu2/W6ScSi2qTJ6Wj+H/5HQyKQOw8dDn0Q0D7yNzRwp7uon+OUBEgJhZ65+ybnTkj
         33kQ/ABPqPsg9bZ7IMQ/3qxwbC2VBWHo9pomX+1yLSF9vSeoaREIUNDmNGX77n9cnitI
         gp0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878385; x=1798483185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vB2DUKEbfjUF1jj+tQY0LhStBvtSIGEmqctesu6MV3g=;
        b=XZHav/HMiOhN2nL0IoajY98Li9Dz+oEI/nD5uWoCE8NPvksDIURvDvvwT62zVTwqgH
         Hapol6knBNh4bCrWmVFrVtyMVeG6dvwuZSpp93WpkZr2yW3xU6ND17V+UZZqWptymyoO
         nt/JmqtrLPL9gsznaq4L8FjI+21j5FUI6Wgas0qJK6IO0ERJjScbmYZcUoeF08RC9liV
         lyQXSJwAHrvBGiHZlFvqdhYdwcN9hNoBsdQMzeXobaJ53UwC4t1rHJOc9hBEEwDNzMpH
         YYDmIuxNc67vDBS+NzY/VWCH5jKN9MgfAnqjjRsui6JY6cV6gr6RVwH016WCs+gxWhoG
         GMCQ==
X-Gm-Message-State: AB4q+uEajm6x1HWlqhr1EvVtOryibagOKK2dA+tj/nfYl85WGJ3USy/C
	RNERqMGCUAJpNyTyNRdGdGK+l/LKPrziyyu8sKbQueJFKC7bllU3zloY+vwyKrRZJVk=
X-Gm-Gg: AZFdTZfPgD4Lmhsd4pG6ueewT1j3fYyYwSDoCm6/A5Itq19D70xrq9Q0I2/IkaCeB1I
	ObjHMwjy53xPvzhMDLpsqq75e00UNy7qeXDUXLstnDq+m0h3FqAAa9DM9C07Pewab8CmLd9/1h7
	NeLosS6vvDeZZA01KcxeEy1VVVgWv2T1Gna+WriwPpdUagtTKBtvQv8kBj+qv8w79kWXZ/Km22p
	0WiYue0EjRkiE3LfMofmnc585akib73eokUz0TgGxg20ftQV1s/I1qHDkG/xG9Q6ST3egP1X1ON
	VQrGhuX2eKMttrCRExtMtNEZ/bjSVu5K7CDIbtmurzTv3VYyvaoIcNAOnR+C+m7XJ7IhSknjhVS
	lJYV2e8OX7VQ38VW5/1X+WgoUdVeudZjiTTgLLJYnFeQDDQ/wsyD8Q/Xews5G9ZXbKP/sTCd/sb
	dvUBgrmW+NeZopEXgqgHifaCuUUnpb6ur9v3N0UqRlQvgsQY7bQIHUqy6bamXv6NOeyQ1pMVQo2
	nS3yKOovzZNmCVHJm3kQ+ilrH2HBaBT3SdkzvXOMZbDAUEa4wRArNoHgvf3Jv4SYWIgHEY+qf8b
	tN8ay3S7ugK8OCDhWDuoiUbu0UudYjizhNuyVgWOZ+53UabwPtdsz9eGwee+KR/4ATHl2LDE5It
	ZiA+1za72+LbTww==
X-Received: by 2002:a05:6a00:3c95:b0:8e2:5168:2b08 with SMTP id d2e1a72fcca58-8f246089d9cmr6484529b3a.12.1797878384378;
        Mon, 21 Dec 2026 10:39:44 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:43 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Mon, 21 Dec 2026 11:39:28 -0700
Message-ID: <20261221183927.15351-11-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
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

On XDP_TX, xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into
new pages. Several drivers leak the copy if it can't be queued (patches 2
and 4-8). Patch 1 fixes a related double free in i40e. Patches 3 and 9
fix the cleanup of XDP frames on Tx rings with an AF_XDP socket.

The ixgbe leak was reproduced on an X520 with unmodified 7.3.4, and is
gone with its patch applied. Patch 9 was tested on an X520. The other
patches are compile-tested only.

ice needs a similar cleanup fix, but also a lock: ndo_xdp_xmit and the NAPI
can use the same ring on different CPUs. I will send the ice fixes as a
separate series. ixgbe has the race too: a socket's Tx can stall when
another CPU redirects to its ring. i40e looks to have it as well.

The icssg leak (patch 8) is separate from the DMA address bug addressed by
David Carlier's pending patch. Both touch emac_run_xdp():
https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/

AI assisted (Opus 5.5).

v4:
 - Patches 6 and 8 (gve, icssg): pass a zero-copy flag to the XDP_TX
   helper instead of inferring it from the memory type (Joshua). gve
   also uses it instead of rx->xsk_pool when conversion fails.
 - Patch 9: publish next_to_clean with release semantics too, so a sender
   on another CPU can't reuse a slot before the cleanup is done with it
   (Sergey). The sender reads it with smp_load_acquire(), through a new
   __ixgbe_desc_unused() helper.
 - Patch 8: use the driver's usual "net: ti: icssg-prueth:" prefix.

v3:
 - Patch 3: fix the kernel-doc of the return value (netdev CI).
 - Patch 9: publish next_to_use with release semantics, so the cleanup
   sees next_to_watch of frames sent from another CPU, and clear
   next_to_watch when a frame is done (Sashiko).
 - Cc Lorenzo, Ankit, Jordan and Philippe, whom I missed in v2.
 - Add Aleksandr's Reviewed-by to patches 1, 2 and 7.

v2:
 - Target net, and Cc the maintainers, whom I missed in v1.
 - Drop the redirect leak fix, as Maciej already posted one (Alexei).
 - Drop the igc leak fix, as Paul Moses already posted one.
 - Split the frag copy out, to be sent after these land (Alexei).
 - Patch 1: new, split out of the i40e leak fix (Sashiko).
 - Patch 8: new, the same leak in icssg.
 - Patch 9: new, the same kind of cleanup bug in ixgbe (also reported by
   Alexei). His ice Rx buffer length bug will be fixed separately.
 - Patch 6 (gve): check the type of the frame, not rx->xsk_pool (Sashiko).

v3: https://lore.kernel.org/all/20261218202953.3275-11-gsmecher@t0.technology/
v2: https://lore.kernel.org/all/20261217184316.28888-11-gsmecher@t0.technology/
v1: https://lore.kernel.org/all/20261216185622.5655-1-gsmecher@t0.technology/

Graeme Smecher (9):
  i40e: fix double free when mapping an XDP frame fails
  i40e: free the frame copy when XSK zero-copy XDP_TX fails
  i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
  ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
  igb: free the frame copy when XSK zero-copy XDP_TX fails
  gve: free the frame copy when XSK zero-copy XDP_TX fails
  tsnep: free the frame copy when XSK zero-copy XDP_TX fails
  net: ti: icssg-prueth: free the frame copy when XSK zero-copy XDP_TX
    fails
  ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

 drivers/net/ethernet/engleder/tsnep_main.c    |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c  | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_txrx.c   | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c    | 71 ++++++++------
 drivers/net/ethernet/intel/igb/igb_main.c     | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 96 +++++++++++--------
 drivers/net/ethernet/ti/icssg/icssg_common.c  | 10 +-
 9 files changed, 150 insertions(+), 83 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

