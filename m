Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581955;
	b=MoGhreCeYWXGkf8WigvwhagFUSZFSwlMOLYaPFAN2cbDojgWP9T0EgYe2AYgYgvDNDkO
	 dVL8+SPBRjnprJawJyFTlZvgERMa3PwuEbjgrX1OMTapJcBu0MOf1BQbP8DstmL5bwo+o
	 sE9lz37ARmLU6lNmKIpD2ajnrorEZvccNoLusxF61wjgE1ohd1VOguN0EjUabplI0cjHi
	 oOdmfXJhWzX7I+lR0V9RL3ESX+hvVxFuXdrLB44nmEUjyEtZA1wYHxz77zBs8SDnbuvnY
	 VpEhVfyOO0mo64uFvqGKyFtO47ss6zzJjH06TFQGy9yPw2CtqAO6Xe/s7S5uiOj+zag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rVvx+UIURniNIoEAxyBF4oI5XtgltlDSmfOWT8E+kvk=;
	b=eCG5TuLjd5YnHDn9fGcyu+HKycn79HatzMJ5LqcMVHaj7yU0KWM9gLarVqCqEU5etULg
	 4oS8Lxna4b/DV7ubO2U6a1Xf6fGCfYFIiUeUYam+lkxqSJXnyb4bThZsg9v4Xl/D9zZHk
	 Wq/bYFePu196R2LeomqF1KJIn1bb+V7tZwdBvc2aBgApvQZ+Y8qdPL1Umwrc4vl5eDbKU
	 K600mA2q7yOd1mB2Oj9O83QxJTpcozbeP0Ndm2j8bknp/hABfr9f2liK4W7TQ6CQUDZ2r
	 1nr7+ddot8h43jn+6VDAyExTkTiIc+fD7Zoto8z7Tkk7rxUo/hSGIqNOB6MHPKNJp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmf2fClb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373A8606A32D;
	Fri, 18 Dec 2026 08:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmf2fClb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D831B1F000D9;
	Fri, 18 Dec 2026 08:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581955;
	bh=rVvx+UIURniNIoEAxyBF4oI5XtgltlDSmfOWT8E+kvk=;
	h=From:To:Cc:Subject:Date;
	b=mmf2fClbu9EinZx9kx5TtVDrO8vzUkohjuW4ENFlDfG8DlQnSSw5gZicZ2lU6WZB3
	 GQNWNnwUK0h5AfgfDYDcVya9eC4C1r+sxNoh5KxA+lBqJS7IlcjQfiraXpGQQdztH3
	 YJQfrg8HedTMd3B80/n4BFmCZBs1mWEfsoZM7uMKj/+pBhfgD5BSB5R5/mKXUy7piP
	 Zhdxxgq5JlvHJeHZSehbOF/iFP1BHcNixm0FWlOaMAlDFUl1KphIDJ+VcFFVct6TXC
	 7fPV9ecy9GyZrmHpdCy2qobZwla98+rmDT0sFB5WfjcNdHFw96qbiJdyJFx4jtex0g
	 3Fq18GEDbAcDw==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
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
	Shuah Khan <shuah@kernel.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 0/2] xsk: Give zero-copy multi-buffer pools the whole chunk
Date: Fri, 18 Dec 2026 09:19:01 +0100
Message-ID: <20261218081905.831289-1-bjorn@kernel.org>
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

Commit 4c75f44bd87d ("xsk: Keep the shared info of zero-copy buffers
in kernel memory") in net moved the shared info of zero-copy buffers
into the buffer pool [1]. It left the tailroom that multi-buffer pools
reserve for it to net-next, as handing that to the device changes
buffer sizes.

Patch 1 hands it over. With 2K chunks a buffer then holds 1792 bytes
instead of 1408, so a 1514 byte frame takes one buffer again.
bpf_xdp_adjust_tail() can grow a zero-copy packet to the end of its
chunk, and every UMEM takes a headroom that is larger by the size of
the shared info.

Patch 2 drops the shared info from the limits of the xsk selftests. It
is patch 3 of v1 of the net series [2], reworked for the new location
of the tests: Maciej asked to send it to net-next on its own [3].

Thanks to Dragos for suggesting to keep the net fix small and do this
in net-next [4]!

[1] https://lore.kernel.org/netdev/20261210075229.2611142-1-bjorn@kernel.org/
[2] https://lore.kernel.org/netdev/20261127142131.3527737-4-bjorn@kernel.org/
[3] https://lore.kernel.org/netdev/awmmhuuailYkTtLu@boxer/
[4] https://lore.kernel.org/netdev/c40201ad-406b-45f6-9177-20fdc3a66f70@nvidia.com/

Björn Töpel (2):
  xsk: Give zero-copy multi-buffer pools the whole chunk
  selftests: xsk: drop the zero-copy tailroom

 include/net/xdp.h                             | 25 ++++++++++++-------
 include/net/xdp_sock_drv.h                    | 18 +------------
 net/core/filter.c                             |  2 +-
 net/xdp/xdp_umem.c                            |  3 +--
 net/xdp/xsk_buff_pool.c                       | 13 +++-------
 tools/testing/selftests/drivers/net/xsk.py    | 11 +-------
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 10 +++-----
 .../testing/selftests/net/lib/xsk/test_xsk.h  |  2 --
 .../selftests/net/lib/xsk/xskxceiver.c        | 15 +----------
 9 files changed, 29 insertions(+), 70 deletions(-)


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.1

