Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661432;
	b=ztgj7VolWqFkwlz3kvE6Pf52Nspl4zNkNmEprpmVVOz/HMDZGD9+DeCRBG1QRSwcHL/L
	 rUTLAycmVwrbDemIFJ2VqwO/SM19Rp2gyZUnF42Augw4zINYszYU+zdZEBPncOzPno4ca
	 jRYar+lRKy08Xsfh/hce7K+GtiY55PKGY2V6bENB5mGAMeBWxNgHXndZrVYIrYUS84jGB
	 vOSpr3wpbXkhILQo7hLufwIo0ASFNePpMrOy7OVg6E9TbWwNdmDQgYxu77tvBtW0/8ly+
	 kuYOFtSKt8Cf+wbusl3Wk9gegmMo+XBcLg9BLef8eilXS73l2fso4rc10zGgcYwLw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mESqYBrmIGfsTKHwXXsM4nqczN7Ez/2uAQapdmQuy7k=;
	b=Jt97KPCmawwY8LYPOM7pe3h7kNPujqoB+GqmPUEkhJIfigef1sJVKPevSEMMCz3soB/N
	 w2cNr9OAU3h6TvKXL8w0zR+ZMw0Dtxhnjho2I4pw5ChBXkJTLBLReARgiDM4S4ixUHzx3
	 KqG6UUucnbvNoZwE34lLuXhQNF8AhZJvVNNmjTI890OMPLvwZbwJRkHgITlBxWWIuLeF1
	 TugoS59/rNTJ3thBt1fzvd9GxaGj/Ghrc/wE+ci3PrFPDSczxO4oPXCcjBqCEhox9P3LR
	 oprBZimtDgr6xOwC0Z3C0qU+fGeAsNLoK/ko6xdVPCfFhYNVOSDOCXNtZ45zMOOt85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTPoXzQP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8B8606A31F;
	Mon,  7 Dec 2026 16:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTPoXzQP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1BA1F00936;
	Mon,  7 Dec 2026 16:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661432;
	bh=mESqYBrmIGfsTKHwXXsM4nqczN7Ez/2uAQapdmQuy7k=;
	h=From:To:Cc:Subject:Date;
	b=fTPoXzQPQMEaOWZLQ+o+owlCfrd0zMd1vZKon5FxwwgiBKf/AdAkvzy+419AwbGoh
	 dEHjAS9oJUnyvwNDpdBZ6Up8ehRQaOHnVfuZopuV5rvGBWWS1uMFsJxJwBaUULO2e6
	 ytI8SdqwzmvYvaPtas1eunEkFZhJohZOc0REy1IBlyDD7o6D0Pb6qRnpC/aHCf0JWu
	 SN8Jji+botm2bv1FafWMTizZvECqM14vTqeTjEyv++4XTV3F4L0GuR80Of5tJU6pBY
	 cCuTrq8fsR/+5dOnHDEh61ekmIW7XMEJGv5zsSQ1f3LVmRIfCABJUFnB7ef3OGJtne
	 MxztWL91wzj5Q==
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
	David Wei <dw@davidwei.uk>,
	Simon Horman <horms@kernel.org>,
	Andy Gospodarek <gospo@broadcom.com>
Subject: [PATCH net 0/3] bnxt_en: Fixes for queue restarts
Date: Mon,  7 Dec 2026 17:36:58 +0100
Message-ID: <20261207163704.3826223-1-bjorn@kernel.org>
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
dql_completed(). Patch 2 stops it from allocating aggregation rings
the device does not use, which makes firmware refuse the next ring
reservation. Patch 3 returns the fragments of XDP_TX frames that are
in flight when a restart frees the TX ring.

The test machine has TPH enabled but no ACPI steering tags, so IRQ
moves restart no queue. All three were reproduced on a BCM57504
(firmware 232.0.159.4) with a test-only debugfs hook that restarts an
RX queue the same way, and are fixed by them.

I found these while adding AF_XDP memory providers to bnxt, which
restart queues on socket bind.

Björn Töpel (3):
  bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
  bnxt_en: Restart queues without unused AGG rings
  bnxt_en: Return XDP_TX fragments when freeing a TX ring

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 39 ++++++++++++++++++++---
 1 file changed, 34 insertions(+), 5 deletions(-)


base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
-- 
2.56.1

