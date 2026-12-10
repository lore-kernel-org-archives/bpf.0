Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884094;
	b=o48jj3G7M66fU3+SEmgwBy+cI+5AW2Az5s/0z5/Czd9oiW3DupmUxtNCC7ItD8yv/lpQ
	 u49aCk4xi1d5Wt+t7SYUNMzpQKcvJoOGRwnkwzjQ+1w4snvimpPt5G3O/D5ApW0T20DTj
	 i9Lr2tYr7aYmCnJcLP7Dkx8YtmRkRRPLTWjl/6UO3EQ3X9atx2JxPmwwGLbxz5q2PFuYU
	 oikzwbYBlY9m/MqAZZGNS7+1hcl91I1AnnMFE2A58uj/GSLE3dpMn4/do4brc0Vbc2w3n
	 mJt0rwjfW89V0KSbYdCRdreMJGvqjH8HLSjbZ2e+4+MJDelbJbe+6CRgVm7KU+chKJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884094;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mLUHHq9qxmgtFDr67ZxBj/wJfBUlg1cPCRGNj77+NJ0=;
	b=gehU/UlchVQDBA8vt7dHDJlkjb1txCD6dewoj4fNFsFKA9Yw5QAuBPMAtUiMcsdHggjn
	 DUXyi+cAhGPbglXaMjtFO69nyxGaopb0/0JLXVY5Oya2nFWCaqEKwqwUyEY+CGarl1Lgp
	 /OWRglZ1YXaQLWCR/m92AsdcUqmWKE9+BPC/1tu/4H98qXPoIGVBClU+VKX2JsdnbVQKQ
	 NS8s8Z0TxlBTHcwbgV4ZqAr9e8ZurX6sLxvkbphm30VviFnBFL9cXqQclePqtu08C/syW
	 1Rp4nZ/q/XvJyTSoiAIX+JBwTvCJWshwnxT54uZPPh/lP7M+ZXAL/VoAHmP55nykhJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=iUldCBje;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1277606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 06:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1277606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=iUldCBje
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796884090; x=1797143290;
	bh=mLUHHq9qxmgtFDr67ZxBj/wJfBUlg1cPCRGNj77+NJ0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=iUldCBjex+lBczcAIJ5PaPy+UNnI5c+TKtX04zw5B4wWCTbBwaKEKjgHssnsYSr2x
	 V77yNMgwi6VRcflu5+bXiNx0jrSuUzr1GqvndhvN3zv7DZz87Yv8PZmj3sV0San3/s
	 Opt9gzaSLg0OWVymcT9G0sqFz98WPyffnkUbmbY5tvOx8K3gsMpjpkdl3NSHDUS8J8
	 RXQi3qmaLU2Cxy1dj7S6Z9hT6Kxi2lOPURjw0DOJPQTfOjPtbB6na86XYx4Irsk/ro
	 4i7PWLto4j8uZPAjrkeMzJZxC9X5q8EspC/6gln3p9BJMoKxywwbeA7GTpp9IOlif4
	 P4lqymNyhu0fQ==
Date: Thu, 10 Dec 2026 06:28:03 +0000
To: netdev@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, fw@strlen.de, daniel@iogearbox.net, bpf@vger.kernel.org
Subject: [PATCH net 0/2] tcp: fix CA state on open
Message-ID: <cover.1796812457.git.p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: c93fee42d6d8853e65a285c38184f0bc8ae5720f
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Patches 1 and 2 fix the cases Alexei reported [1]: stale CA state
when a route changes the algorithm or a child inherits the listener's
private state.

bpf v2..net: Split out the two TCP fixes. Patch 1 is unchanged.
Patch 2 uses the existing clear in tcp_assign_congestion_control()
when the child takes the default CA. Drop the prerequisite note.
v2: https://lore.kernel.org/netdev/cover.1796374535.git.p@1g4.org/

v1..v2: Add the two TCP fixes. The original BPF fix is patch 3.
v1: https://lore.kernel.org/bpf/20261130065659.621451-1-p@1g4.org/

splats:
p1:  BUG: KASAN: invalid-free in tcp_cdg_release+0x38/0xac
p2:  BUG: KASAN: slab-out-of-bounds in tcp_cdg_cong_avoid+0xe14/0x11c4

refs:
[1] https://lore.kernel.org/netdev/DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com/

Paul Moses (2):
  tcp: reset congestion-control state when the route selects a new CA
  tcp: clear inherited congestion-control state for a cloned child

 net/ipv4/tcp_minisocks.c |  4 ++++
 net/ipv4/tcp_output.c    | 10 ++++++++--
 2 files changed, 12 insertions(+), 2 deletions(-)

--=20
2.56.0.lol.gf7de81456940


