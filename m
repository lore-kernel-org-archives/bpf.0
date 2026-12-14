Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255303;
	b=XZqp9gw/GrAyqavqJ1HWYxBf2QtUh+o2kfvXbTZZzgqeVET1zpDko8FdOoaYS3Ig75Kk
	 hbVTINQwqs5wn5HFopjvh8x5eA7uEOA1OZ5BLqCr9zscKpAziBSKQlu7avmrHuTzBdIOo
	 t/L7j/EKWNk3j0bs2vuLv+XrHL8rpHszWcAnlDpkCzPIhRev0N5rlSGTTbx+Q4ddACWeJ
	 gNc1eex5Asc4/CVYGPlRzpeXZJx2ug0OBFL6kknTAsO7SmLJdwpQu4SntLmLE1LEKqXoD
	 8ZKzZEse5gOE0V2pwiVV7D04wyVAejCTWT28wzf0Hv0YO2txeeFn3ebfj+TV9xipDPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255303;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eAMpOnf0y5hR5rOVlm982lquCsvJgRW31t2T/QFPPmo=;
	b=PPZlQgQE+2aLmq9EXELxgWowTALJZfjvweEI5NO4mcvz9b0NKDR80DqnN2cH+w8MYlOm
	 y4Wa9wX3NYZc9Jzw7zsSTPl83jTDK2SKBLXRngVyElJ5O3oSQTauxmM09dsmBXhVRpUoh
	 Vj8uPwksF7zeW9r/CCalFG9QJ8JrfEJ4i2/1JWPVwpTzd7UGYhCLs2xoF8Hx9pof/X05/
	 4s7ZDdCTmizp0KwHyZuhLC/n6T0y9eO4zZYQVy7brD/nlKHxMBIdHFgt2e1LU4NpMlYch
	 njMohtefkL5lLD5keJNx8eNtkn+P+AdxgdK/iYrs3iAJuNav5TdxR0fHapHXInnyIag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iNoC/v62";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4887606A31D;
	Mon, 14 Dec 2026 13:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNoC/v62
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8091F00936;
	Mon, 14 Dec 2026 13:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255303;
	bh=eAMpOnf0y5hR5rOVlm982lquCsvJgRW31t2T/QFPPmo=;
	h=From:To:Cc:Subject:Date;
	b=iNoC/v62/r0gFX0U/KinGKbs+j2JnGuxDk1E6NBUfRYB3JCMXEJ44HGWZQvq/TEYL
	 l0lgnWnGD2oG2YSjVbk5WB/1noT4hObw2mbNgkFwh/T6uQ9sl56ZNHbhA6/W9/XSde
	 hj57D32Dr4uMGlqePqPief+odCqDJk7E9wux+/vIrhQOHZJhHCmaMbpu4P+lNwdsOU
	 7afelCmpx8lQUnVD3FaHjDEqejwg9aMo/xYy7lAw/8dplwNVgWPeg1ZXdunF005UT5
	 2SFBzt+zRBY5V/pdRudRQ2IIWA53hlV/xhHk755+heIKnYCDDxAHk3FAA6eXeoE8ha
	 zlYokYGLtn6+Q==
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
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Simon Horman <horms@kernel.org>,
	David Wei <dw@davidwei.uk>
Subject: [PATCH net v3 0/3] bnxt_en: Fixes for queue restarts
Date: Mon, 14 Dec 2026 14:34:37 +0100
Message-ID: <20261214133447.3099126-1-bjorn@kernel.org>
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

Changes in v3:
- Patch 3: the message says that close, reset and a failed open run
  the same walk, with the NAPI disabled or never enabled. Code and
  Fixes tag unchanged. (Sashiko)
- Add Michael's Reviewed-by to all three. The code is unchanged.
- Rebase on net 3caa9b7e43fc, no conflicts.
- v2: https://lore.kernel.org/r/20261210165050.3047125-1-bjorn@kernel.org/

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


base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
