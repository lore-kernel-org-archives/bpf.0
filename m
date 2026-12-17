Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533021;
	b=wAOXwUp1mrWNunKRabSRgoLsIAlvz+L8k3uY4hE+FmiEpxafL0xk2jlTiKYdFfUQfOwh
	 Ujf4UFW2+1i326KR9be9wHNfOVC9VbdiBoBKL2lNtwd+XJV+McC5UBGNqVJKQb7ZVhS6Y
	 fC13V3KjWJTUL+Qba3rfYuR1MrqvFad2pmuC4cevP1hrliZeOUFp9qnnPnEj5SZ2oYi5H
	 TcC/CnK014P8w48M8ZDFHLtlK01fFtmi4D+W0uZgD4dZcRsxIxzR00w/uKHqauXFYsYha
	 JIsrP9/Ih0KxvnDa+8ULAvdc/5U9b3qs7zvS0UgTBqYC8jqggQKRsEKLNHVrp2llwkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
	b=K8cavxNJ81GquFMRjIYrXRkhg88rkSNitZ4KLKBS7pMsytKq9GrhXy1F+bO7ZcL04hMN
	 A5i/UpIgREpEt9I5AtZZixW3kQYAvFcbw+eBm9ilytrCYjskwsVEO250sJWftMkw0ZIaA
	 T/C7pJisTq4Pzojyq8JYTpczZhcbTY7RbbGj0Yj3lDABeJyt/h7wQ3mZ31xPGS7IenRZA
	 6yYDk8z9NwFrrId0/GGsrg2WlVdCYiypXWXyHu1327qUa3kl0yNydgJXDpsjTXk3dZ4HI
	 5GnTEQWnjtlXQaUjk2fzlp9rSDGknW6wdS4ihjdo0RNWLqfbMKzTZi5audchBKtr8Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=HlEOhdr2;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82681606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82681606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=HlEOhdr2
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc751eddf25so823028a12.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533020; x=1798137820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
        b=HlEOhdr2SVwr6hnr7zmcGLbwHKAqqXlBOzdm5udTZv67rsxgdCB+Tb5+7p/l9XjpoS
         1zAiG14ogAhdAFAl7catskou4fHvtkWAoU8NeOdsxtLla2UGO04eifMJzuRK42hI/OT3
         TM5QHC3Qv7uDfUegVaU7AF9csqSHHojXWMLF5I90tujm/PLPMhn0n0xclmOd/n60o3kz
         fD2QSvmjDC5AZmUpbL1fRS/6xjvUCi34eZcf3Kam+kFxvl4Uc81s17YwhnF6wHh/REQx
         9++ZbpsIjUAv2I2Byrihrph+tkmzHoRB4JQWPA3ggKjkt5daG+7O/xXbszYct37etM9h
         RnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533020; x=1798137820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
        b=a00eo3zxWtTN6R9Po1dlexjAuFq31nlDiF7yiPuVXEf8J6PS3PEyTteuxEvu8tBeGL
         iIYhfSznX9RsWLWGi3WP6bUjBN69BIh1abZfHSDZXNm0vAZQits2NmfAYCAU8SPdtiuS
         jGvh0zv59AJ9XLQtxXGyR+tPR6f3iO8bkYy2I+e+vZ6VgKvdR382gZn6ze2t68ZELRQe
         GY2gzQtWTHjHiQvhcbPOVGEwczQHVyClFTfszSwsLhAaiJS2tOiMT1aQ75zNqyLWbCdZ
         aOrWOciiLBQq42nV5VWJWY+kGknWNyi/ce3/+EJChV8bqeKTf+2EOs3dgWl+9G5bknff
         B0Gg==
X-Gm-Message-State: AB4q+uEw881sqdCXuY4sRz0eiHlmgF4YGseFr57b+YnPugrdCMsbodvF
	Ukckl1sBl5ovS0RqBfLflQ4GxaYNFF9tBUw1T87D9OW/6CLkwg3KMjZpKxT8wJm6Az4=
X-Gm-Gg: AZFdTZdLyDnhGvPGNo+IXwmCZB2B9D9snQfzF66BSXsCei4YA++RWJwTYq00jNDQCJw
	NLsAXgi2RYGTuBm3qfqcfaCInvfHaSu2x9LFGF7KB3L2w0gy+1555pZmS8SJdQsLM/O2tIzrCDK
	uOeK/GISoTPey4qcvW/Gnb3vOjU4xmzna6+Wngz9WKieFDmUOQCOK1RTkzm2nwWTEdgl9gmkNsV
	tyhN35K2x6K/+SkPrAkwwwKZsrE2qtaE0a+TZX0eDQxUtCrXGizh3F1v8CPEHK8FTpwLmEotavj
	MOOeDHl7Z/21E1mVQpxqOYY/8mDs1V4RePHfOLHQPeTyg4LtQehVBFsuSC7t5pvxaXsCBfFq9yp
	EBV4dnXA/pM8zAUZ1ph2C5Qmi5Xg34PBaXMc2iAZsd7jYNpz9adCgDTvt4mZoAkcraS5CJ0svSv
	8FDB3VwetCY7n2RkmjhLZNyofRcMPLlzKPcBh2cdSkwojlK0XNiy8g0+khiAA2dcwpR4q5Lc6b8
	2IEwZ4u9pUqfJXJljigI7C9kPGCtFN/R8FlWZpbPr5+PPNor8VyLiYSB9x7J00+LssnBI36+Knd
	B+hsMjpQLBcQMUUJiRmKfgBnUhSV3hyMhASDduHWE04PMuHkcXtZXZ2hYR5t9hutcRcohQOsjvc
	PtLgTzZU8L/Q=
X-Received: by 2002:a17:90b:1847:b0:3b9:5565:982 with SMTP id 98e67ed59e1d1-3b96fe6826fmr2227714a91.11.1797533019739;
        Thu, 17 Dec 2026 10:43:39 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:39 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Thu, 17 Dec 2026 11:43:17 -0700
Message-ID: <20261217184316.28888-11-gsmecher@t0.technology>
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

 drivers/net/ethernet/engleder/tsnep_main.c   |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  4 +
 drivers/net/ethernet/intel/i40e/i40e_txrx.c  | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c   | 71 +++++++++-------
 drivers/net/ethernet/intel/igb/igb_main.c    | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 88 +++++++++++---------
 drivers/net/ethernet/ti/icssg/icssg_common.c |  3 +
 7 files changed, 123 insertions(+), 71 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

