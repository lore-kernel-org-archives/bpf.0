Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625801;
	b=46JI8yaog9ZYfxogo/zre4qyt2faM3fP6LXVugt22TiSKrVd7Yps1fTENMRu9IyIKALY
	 zL1DV8jrEqmLtZA+f6VhMefbWBOWNyvaBcYur8zDPJyqgl0TrVP0MVCbxBvUY2vVyPWfb
	 vyk/IiQNyCwxLXM69W1W7/PaXXwl/FqwdgszKZ5lxn8DFG0EmuJS36DnHHG3VhA4E9Fze
	 LmRM1ctIH5zGImDHkqijnRX+GHt/l/B+A+iyWpG/dDxRZiTqx9+lWbRMeffYhXHaHGc9B
	 kX+Pb5vGTNXMXe67U95Oo2p1ufAVUkKmdm0F43MC7KO0vnz+HEDzbXCb1uaAFZN91nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
	b=fJwQmPJSDKPsWtoSuTxm1ot0aDu6vwZOAXCoFa1QDGez062q9GE0ZyvjrP/bkDYIjia1
	 nuUKKcJJRbSl0JfuymLxNmeprBye3wwFLN8dj3R3kiNII8eJOINfas0sdi1U8Z1B2tFgz
	 z4bbdmnJAQg/aQqrXDgfOKMXX3dPdT8Og1OoyE8GoCM9kKI5iag01/G7zwcMboI9pqdQY
	 aaJvQlW2b8onCWCzsT/Jnfg/chZVrLqnNT8/9yypF0Ujo4wVBnTuPlZsqcsdhxHLFWxyY
	 NUu6NaYJ8ZN6lKzOeLwk8VKQlL0pAzFRRVBcuFkjHw3LlNNTJvV9LkFwEyEKzc3u3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Wq4legHV;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20508606A336
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20508606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Wq4legHV
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso13516015ad.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625800; x=1798230600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
        b=Wq4legHVDvMjkavgq5SmL5FANI3YcyKdOxMyqT62CdzVSWc+d1aeSSCrgy2h58f4Eh
         iWpJuy0Xldb7tGWEWQw7T2VWqdqCCB5EqnjvvJQIYpqy4b2LxcMvlwu7OdXT+Lb7TTcB
         tJwlR0le7uvU3pr2yWEQd2ry3ndcIprbqJv9YqyB41jqz7Hd38jD2m2/n6TKR2opcE8w
         guTSjymYWTAzptPs9ooClFauayVjsWiOVV3vesvjCqbKRrRWeM9roIJE49aIUCpVanwh
         zjheaK9gjUiX93HMiw+T8o6Wwkaot4fe4d5zCk7mDp0310VK+tjQ3BGYd3kbwtUlhOJz
         Ml1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625800; x=1798230600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
        b=MEEad1A3YbH5Rs8ah7rn4/1WQmbbXAV/zKOqx5i4wQDWNNOz4Sn0cng6KJyCYYePBZ
         aRF8r3FNXDxb8YhaEaMh0+SfpEzT7SHFPBUtxOAoPnzWp2suUJFEF0CDZWVSbSTyOuiD
         iPFdC2vIrmzsyUhQA66n77Pzwkxxf3CcsVfEi9wKHS1jlv/VZH0uxzu32rQ4mAJlO8lp
         6IZD4J/osxIu3KDInlrTPZ2+Enpwo1EAIW0M0AIypegVlpRC4pZF3gvUeXgm70vIkYOZ
         C9sa5fxYdKUNFGNO9pIfxMGCvrNYTNJ4zT1DJweH+BOmeZ7EtRb8q5nNizJhKOFK4Omf
         EEaw==
X-Gm-Message-State: AB4q+uF3YfgpA9rQ+2I4hr4BolmEnHIdxJRGR3M6LUyLa3hJ28R3wArU
	2cyvqRZLg97pnOdLM2grpP+RWttfOQhbLTHNokPJXs0almzYCDH39eYkcTPsXexMlv0=
X-Gm-Gg: AZFdTZfltmxpDugCIrCbEIP0e8MWkuTNey6krCggohfUSB5BSJSrPD+4m6glwzJ2iNP
	wk+tbLY8zUFWuP2K28r4Rqu0xgWarqn5X9dvUOIw2zOU7LjO83q99Kj5wZHFt34wYEz9KGkcZ++
	9rgXqRGT2w0Ce7/V7kFoJZ+cmjMICOPEn64EC4rR/kxr7MUUwTlYFIOtRgvUNsoI9r87LLUx/Cf
	btxkgbIGsgDneq3DWtMuzD4JzI4T++wY86DaiEG7kckRhnShGNULzaoQznNoVMQfGo9nozeTL14
	ab2m2sujxaGhXXggTgq+WYeOaxMuBwo2MuaRChWAQLkPdXWpvlAR3PfFxinA00eKFFZdwaEjfjo
	BBXZN2XIHNsAr5wxLBy6CsyArcpsPjOVDbYHnfq1FaRVyJ59sOSugZYI695EL1go45aWIvZGIin
	x8E1UvcgaH/e36WGVid26HATh/i3cKxpnimpSHmGX71OPNjE8pKjpHrDUNHOzWRxIa8EuIkyo3I
	aLHb/TTvLGvlGS4ObAT323isRd7jEbtelmDknw40Rc+W9IZMxceeG0z00V7H2jBP7aKp4CsCNbb
	Tm3okz0GqUytzdyYgx7nEP367wlDPSOD6jYGlUYNo8E9x9rUP2J4MQBELnZKPc4DvwtlMw/9gJu
	6O2Ibw8Ve46AmFw==
X-Received: by 2002:a17:903:41c8:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f548a2ed5fmr66789155ad.24.1797625800334;
        Fri, 18 Dec 2026 12:30:00 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:29:59 -0800 (PST)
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
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Fri, 18 Dec 2026 13:29:54 -0700
Message-ID: <20261218202953.3275-11-gsmecher@t0.technology>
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
can use the same ring on different CPUs. ixgbe has that race too, so I will
send those fixes as a separate series. i40e looks to have it as well, but I
don't have the hardware to test a fix.

The icssg leak (patch 8) is separate from the DMA address bug fixed by David
Carlier's patch. They can be applied in any order:
https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/

AI assisted (Opus 5.5).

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
  net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
  ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

 drivers/net/ethernet/engleder/tsnep_main.c    |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c  |  4 +
 drivers/net/ethernet/intel/i40e/i40e_txrx.c   | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c    | 71 ++++++++------
 drivers/net/ethernet/intel/igb/igb_main.c     | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 93 +++++++++++--------
 drivers/net/ethernet/ti/icssg/icssg_common.c  |  3 +
 8 files changed, 129 insertions(+), 73 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

