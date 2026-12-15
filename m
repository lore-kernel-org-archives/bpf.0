Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333668;
	b=K4TjPqPMTDnHE6xgLRGQXFYEfoj7FFmXkKu9JcW49qLmKCNAB+RFMu2edm4g5sFMpBI3
	 Kpxod/zbNKTl2B94kyvObM0jDJDEfkedvZ8OzEv6MDMYyNt9UOR3f+jHRBvKm3rBZJLmH
	 9s1Pz15HIpZyWhOIuk6qfTbUdcHY9zuvQDMOSlb//31nOHNoNEbw/SJq9DJMyadMv28lC
	 qsm+mZ//T4oLlOjg6hgi7KkNMlMwh4gLT3BuJoOsQGvK/80a3NeD6X2Y2AHDD1PURM2BT
	 i5k96416cCSvza339rCfiCqlzUPMmcgTQgzVQn4aFzKBY8FzetQg9ewAC3d4SOwa2tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer;
	bh=LdTUcNcmycl2h0wV1F7OLK2QsfL6CQHpOlvBGdmT2yA=;
	b=o5693tvvGT7fI/YSo/Hdd5T8o3/srPGReO5h3LAMUjExV+Xtf2Hp9SXicPsrJ9ZEBo0A
	 2jJmNqhQGxlEi61YLYsyN7vouClZvXCSuD6Ug6yBefYlU57t1TCATn3ChQc2MGh4t2zuD
	 D2sa8W60PeuWZsyY58U12R/iC8rDY44y68RbhNbRrXI/zJAlkhfdrphhYI05pfxzPBRyP
	 Yq/Xd4vkSKfcHYPpMRZJJ6GvwOECno7pdGF/DQJzd9Br3pOmdJAUUr2ucvHoYooK066lx
	 O0tjKGRuJPJLt8518aJ/vrM1frMMZl93H5xP9gDcp0BDYullgZ13dypVGmy6/AMTFkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ispbBFKs;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613B9606A321
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 613B9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ispbBFKs
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c93485068so46744685a.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 03:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333667; x=1797938467; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LdTUcNcmycl2h0wV1F7OLK2QsfL6CQHpOlvBGdmT2yA=;
        b=ispbBFKsjrDw91XA7NM9Nlj8zwl/NERwWSwoRfDRN3oAtD9YuDpg4gcLZL3unbVSFX
         pOwYIJY89H8jguCS1IDCMofHdopsNZIVGnWxnvXvGzMWqLhyc9BU5wZFg+xML3IimDBA
         EAzZn3HUvw8lDX1qMwecRxFDoI8vrv1VODXueSsdGXe+F3wtgqpuWyNEnct28QplAoep
         e78TGk3yFG1ZB2iENVE+edQOaEb/BoEBwF0e/o0oFENDXtoVbFfVH/O6danZ8p8PKqNE
         8YbUaN0AMYFyzgNMXZexDO96Gf/2Z8hIzS+c879VGHjX1l1RxknGZeuRbJjrzAw3CDqQ
         WLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333667; x=1797938467;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LdTUcNcmycl2h0wV1F7OLK2QsfL6CQHpOlvBGdmT2yA=;
        b=WKmbBxw2ZkBq5Xqj6j56Jrx0knege1g1rbVBCdCEmjyD/uRzzyUrXn7ugYAt06qrS+
         UU2PvXq1Q22P0Ywm39fmVZh/n8CmO9F3j9zAaSlUmIiqV177Z0KsNqdxTtOvzDqQRpGI
         rXzD8VwHw3aNFBslD696H3iz6m/EJB3sAfrAsAaghyaQTJ2FWxUzGnRNzD0Y0lgwYXYZ
         0MtXVk/85XxGh0SkgtxzgaYkHGPr3DbSrhhrwKG11HLgHDHuwQWYnyIK//4e716T5AYz
         Tl1jWBK0To+RtnWqwnwKi1uXMeL/d/O09MKraWk0zIWinhvxZ2H+y+CE7bZO9iF9yA8u
         ASuQ==
X-Forwarded-Encrypted: i=1; AL+hErGd+UzdvrF7sCjGJINfr5nkh+thmjoyLGuKPiAj1WnNaB7rAzGVa6mDtstRhpEeXDQKDFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG03xQWxQNadVeZKPjPmfdACOydqzWow/nh+xtHJwrBpcb6jNz
	jymxGVhN+xJZc2YsquEyfmzl6fvNXNThC9lvq2MorYLmCtbtBYqBr0YU
X-Gm-Gg: AZFdTZcVTj9Ot/7UGySsdfOH2CgMQKKRp4Cpzdj1YkW829SZMSICCGDePzV15TdKYcR
	odSIwHLukPnks4uSik1Fz+w6Ngh2xQ1CfQ1FPYgeykDE2p7Nb5pAS7cIEpZr1bRQIwBOk3ZSUpB
	vbWGfI0XqOPMRQifjjtJvPrFar2KrUjhGcWh4LV0oIcA40TYeDB44vIcZBxwCAexZBEX+T2dP1O
	3UxbwzWRker8AMRVYMaAUVBox2hdwWi+Ohq6EnH7tbM0VnXr210rfKXFNamJkGAYEjMMp61VwPC
	qNzom2miGWciyBlm+ify/pm3vk7APgI0LUjH2+PQydUCd2w6NEGNyzAi10sYKG0XPfBeM1LAN72
	+/7aZFXOVAZ0kYzwmF2SwPJYjAiRiEZe4mM3zKSRvGFBxyQyXhDNxam4+0apnlDYmNemuhxk3mV
	pScOwXYS/wrIZnWkzuSlS95CMvfu0SbhHRpn+ledjPROr9+y5hM7PWTG8P9Qz6KS2vDp0I+88Mg
	P56WhzxU2BitkDfWAMSTPqUPCwpkrfW2UMC4yywp/+E/jrQG2EQzQjNhKv+98HKnDumJc2JeSiR
	tyVt6OicfioULQUzd5e5WC8qeF4zwObH2lAMU0IHYQAC//8j
X-Received: by 2002:a05:620a:7004:b0:949:bed0:b895 with SMTP id af79cd13be357-94b003a7b97mr1730387085a.72.1797333667164;
        Tue, 15 Dec 2026 03:21:07 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:42::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ef9a9bsm93823185a.18.2026.12.15.03.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:06 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Subject: [PATCH net-next v2 0/4] eth: mpnic: default RSS context
Date: Tue, 15 Dec 2026 03:20:59 -0800
Message-Id: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJsiIWsC/02NQQqDMBBFryKz7pQkorFdeY/iIo2jDjRREgkW8
 e4NWXX5eJ/3T4gUmCI8qxMCJY68+gzqVoFdjJ8JecwMSqhWSiXQbZ4thhiRhO20rhsjuhHyfgs
 08VFaL/C0o6djhyGbheO+hm85SbL40lPi8ddLEgXqdmrexmhZK93PzvDnblcHw3VdP+poLqGsA
 AAA
To: Alexander Duyck <alexanderduyck@fb.com>, 
 Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, 
 Mohsin Bashir <mohsin.bashr@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, Dimitri Daskalakis <daskald@meta.com>, 
 Mohsin Bashir <hmohsin@meta.com>
X-Mailer: b4 0.13.0

This series hashes received frames over the active Rx queues with a
default RSS context. Until now the device delivered everything to Rx
queue 0.

The RSS parameters for a received frame are computed by the device's Rx
action metadata pipeline. A baseline set of actions is applied to all
frames, and then select actions can be overwritten as a result of TCAM
or table lookups with configurable priority. The device can store 64
426b RSS keys, and a flat 2^14 entry indirection table. The action setup
used to implement default RSS is to have key id 0, and indir offset 0
and current size be applied to the default action set. Then the mask of
hash fields is selected by a higher priority table lookup keyed by the
packet type.

The raw 32b hash and 4b packet type are included in Rx completion
fields, which are used to set skb hash fields if NETIF_F_RXHASH is
active.

Lastly, ethtool support for configuring the default RSS key, indirection
table, and per flow hash fields is provided.

Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
Changes in v2:
- eth: mpnic: report per-skb Rx hashes
  - report PKT_HASH_TYPE_L4 when the hash fields are a superset of the
    4-tuple, e.g. with the flow label added
- Link to v1: https://lore.kernel.org/r/20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com

---
Daniel Zahka (1):
      eth: mpnic: support configuring the RSS key and indirection table

Dimitri Daskalakis (3):
      eth: mpnic: hash received frames over the Rx queues
      eth: mpnic: report per-skb Rx hashes
      eth: mpnic: support configuring the RSS hash fields

 drivers/net/ethernet/meta/mpnic/Makefile        |   1 +
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h     | 102 +++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 167 ++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_init.c    |   7 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c  |   6 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h  |  10 ++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     | 147 +++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h     |  16 +++
 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c    |  16 +++
 9 files changed, 472 insertions(+)
---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261120-mpnic-rss-e0c87735a08d

Best regards,
-- 
Daniel Zahka <daniel.zahka@gmail.com>

