Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921461;
	b=lmcxTMtUryonaiPMzH/NJUOVp1BpLxyk7d0fpWak4z5gc6OHXWaudPz464NM1wqSz4Ok
	 RxAvFUyAlGYUVMUGsDrFoSnjfFRR6vfY2CvYOSe8EyXBjFkDVZ5grjQEjjrrezCgsIZuU
	 oDhIbdNsjXNwulhRfaQfNw+H1a/H6GGORZkfA9GZTDFrbSX6Wk9wJBC7dm6Mk5Shl4iYR
	 mUWDcgdfE0xsVwegQ1MXARJaZgdYCKu55ogYUi4sP9sIVaijn+lGylJQfp7KCjBKzICuZ
	 Ha0RJNIm1xztEU/Q5RD8m6BGh7ZZRWbNTmKCOOMkBtFs6ZtIWxXWnq6CiSPFpkqbA+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/K8RMLVYqUM5ERuMNDIC0LGoT/9APPWI1rthAwkXCUc=;
	b=ToDB/8o5YT72ASHY3ugAsHGv91soiD9kH+E6Jd2RzzmpXjorWBA/78j30gd7HjL/GKbu
	 cLJ8ve2631bAYiXxP7wImCUxO6fyx9dqo0e1hN+8TsvQ2TIInQ9Y0G/HsJ/slkjpwy4U4
	 FP/5ig6giRuPCK6qBj6ZB0ZQ7oSsrOLHJ11AV26l7SgASU/X8zQTcgqm5arXtDWV4mhJV
	 f9wkM2EGpKb8Oh6iH9MCq1Yh0Ytd6tnBzavJ+sma5geC239q+/G94ZRau32M3lOcFcc0J
	 t7znGdgxy5DEAbuHXeMjVIwougc1Fk34fVlYemuHtayyWxyfCEnuCkjCRozFnMPAkNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTxa3hPY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A55606A327;
	Thu, 10 Dec 2026 16:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTxa3hPY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 193921F00936;
	Thu, 10 Dec 2026 16:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921461;
	bh=/K8RMLVYqUM5ERuMNDIC0LGoT/9APPWI1rthAwkXCUc=;
	h=From:To:Cc:Subject:Date;
	b=TTxa3hPYRxdly1tbudv9nx15J+FQ0N8b/OUQtC6xU2Mx4cYiNIl49hdxcgCxIZwz6
	 2a/V7g2Jo1uv73Dp4FhuBXD/ASfu4CIPKOIjPaEhK5fn9xFc6aJI5C8brTSeqIHkBp
	 wivTOXuFuc27Xa+iBqZHNaBEDPPQ5gni106y6zRs4AvZcaXkqTLDnloqazHHpW8TIJ
	 MPTEpKuWECV2ZC9UQ9TDkvpeeINXKpIL/YoG8tNMThXp/n48j8p6k5eB6/Pf1I7VIn
	 ZD47fYueqc7CVn28iANUpC7AOuJu/Ja16n/elgcmOcLDAWFiQjrtWz9wQIQk5Sk5WZ
	 6FJ/vh+N83g3A==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Simon Horman <horms@kernel.org>,
	David Wei <dw@davidwei.uk>
Subject: [PATCH net v2 0/3] bnxt_en: Fixes for queue restarts
Date: Thu, 10 Dec 2026 17:50:43 +0100
Message-ID: <20261210165050.3047125-1-bjorn@kernel.org>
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

Fixes for bnxt queue restarts, which upstream does when TPH moves the
steering tag of a queue's IRQ, see bnxt_tph_update(). Patch 1 stops a
restart with XDP from resetting BQL of TX queue 0, which crashes in
dql_completed(). Patch 2 stops it from allocating aggregation rings the
device does not use, which makes firmware refuse the next ring
reservation. Patch 3 returns the fragments of XDP_TX frames that are
in flight when a restart frees the TX ring.

The test machines have TPH enabled but no ACPI steering tags, so IRQ
moves restart no queue. All three were reproduced on BCM57504 NICs
with a test-only debugfs hook that restarts an RX queue the same way,
and are fixed by this series, also with KASAN, kmemleak and lockdep.

I found these while adding AF_XDP memory providers to bnxt, which
restart queues on socket bind.

Changes in v2:
- Patch 3: free the TX completion ring, walk the TX ring and clear the
  completion ring only after the NAPI is disabled, and free the TX ring
  before that, while the NAPI handles its completion. This drops the
  synchronize_net() that v1 added per TX ring. Fixes: fe96d717d38e
  instead of a7559bc8c17c. (Sashiko)
  Its test now runs XDP_TX at line rate from a link partner.
- Patches 1 and 2 are unchanged.
- v1: https://lore.kernel.org/r/20261207163704.3826223-1-bjorn@kernel.org/

Björn Töpel (3):
  bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
  bnxt_en: Restart queues without unused AGG rings
  bnxt_en: Return XDP_TX fragments when freeing a TX ring

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 47 +++++++++++++++++++----
 1 file changed, 40 insertions(+), 7 deletions(-)


base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.56.1

