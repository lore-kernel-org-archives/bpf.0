Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878666;
	b=Pq3NlgR9vBvk1gjXMduvFwGuY/GBF6VkZyft5YdPs1meot5s5A5xQ0A/91zVFnaKSOrO
	 j5mhBpaIIturoyXxsI/r7QQqSwTgX7wAi8eu+mSaKnEllepTkg8AgVbKdJbZ1j9NvQwfq
	 8ySJsoTomoWNBSKYyiaBOREDTZ0p0pRl6l+Kew5mrumdJrgUrj7/0/xZ5xWiOW6cq0U5h
	 R4FWyrQxjzoxpX1b+fakG6YsI38hZPREIITFtKyXF8ugAD2rqJDJ9SQmRD762BM9/bjKv
	 Yug4GL3eD8zJZLwP97FYrm6/ttg8jYAeUyQX7jvYBQHGWnU6Bn2rhSm3z0feFRUHnvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=tHt4Jt4bcWu2h94rxXUEaenQ0cbFgxkaGuhmlpBkkbdhqIIxbT7YMXB+C4YfwAX2pVp7
	 1aa7TJYUAbFUjSOBjDJL7Lc+DUneeQpNTjwrC5pOGP233yI5qEKm0w5Vm2NKIcC1F6j9Y
	 TBHgeTuNxGGL8UPT1cycFuIbfcxn59HYMGMOcoMyPGHVUli3LmmHodEJjK/W9GUCQkOsF
	 vB7IHtI5K/E5Zc7hTCLvI9+6/e0KIwwiHkOXyvyvXZFM4YWndVoLwvEV4+5eo8BtkU6L4
	 Eq5unv7LeVPnfHDFjlHSKCddgGaVqTurn/PQ09LrACQUepwotnJfNa8bXLqWhYehg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8o+LtWc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E70606B9A0;
	Mon, 21 Dec 2026 18:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8o+LtWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58FA81F000D9;
	Mon, 21 Dec 2026 18:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878665;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A8o+LtWcApuS//Qy9CxQMh/fNzVFCho5bycmKGFUXhbGwg1hE+Nj71gXGCP+Pi1dE
	 Tu3xz33C1fhsFfrYeN8I7ETGzTF+q/CpTf8P0fiJpf65EUn3o79K0JI18TCklB0wly
	 Lbj3cKyV18ICxhBd94YYGEd0W2BclbzqVnytBOVZ1MGIOs6EbsRnzIFaLNWLcYR4PE
	 01EnK9a13og6YPry/gXTmsQZuF/mYBI2gt3nA8WLklYoBk7GQHH0+GXNlzLtN20HCb
	 Kpdb4HMH7u2CQymO2tiKEzxO1Hl1qWuwYZUmIU7R3RNhNs1a1NU1ou0GbhhrL1WEu3
	 Um70OORywVbmA==
From: netdev-bot+sinfo@kernel.org
To: Graeme Smecher <gsmecher@t0.technology>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: 
 Re: [PATCH net v4 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Mon, 21 Dec 2026 18:44:22 +0000
Message-ID: <179787866283.382735.17423169159874287954@kernel.org>
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
