Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849008;
	b=ByQtzS5VkxjMAlxh3lrykSVHqV/s5WNK4PwLnNfliGj8O2/dKiN2XXLCee1hgkYrsusO
	 bGCUtskzmBQ7jC7LPNkec7ExY4me7590dCCp1rQNjGzOtJc8SkWLpl/Zbm+2zAcwdmT8C
	 17cpTwykaWJ3ZBPH5C1ZVZ8Yg7NLcMdNJMcxtZWdwzm9TbMNr0oNAJA7L/W62LD0MwKAK
	 0oY0cUPOGvknLMrZ6Hf/8NSHCkjgl0wHxgbKeYOV6MqdQwqUWwHuBY+SzL/773a4SUJuE
	 NPtDOXkekIcfSP9sbo5DFyW9F2NrU17RR9bsDY0s6W3wh9+pbZKcEA4BzPYBlgG9XFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer;
	bh=rRlY+4gwHHueg+lF/+bBOjRMj2R++t3aSgNqKm1H23E=;
	b=bwZovbjStidOuvbD8o8qxNjIxcI7vQ+Fe7NV8JEyDN6wNzQPVsz1gu7ehFNF8LCRtl+Q
	 w+swWj3vNMjBywn/xKSYeNfrLCKC9aahdm99fCLBdxz8H5n2drcSlMqYnzbySrd3iXjSZ
	 fxH0iOI1N3xWWKD8J3QFaIigZhdHhS7Ucg8Ey9RaIEYJhM98A55IE3VBBiG6NDFvtnxhf
	 2jiZIXO2laOZDXjpuDAi5iuqvldhb1SH8/HnBaaZt3GSJaENfgq8DbmPJ6dR/fXKjgEyo
	 BuDfeiYEcIi068DmgisHn3uCKZH7/SeCnEqazpg86RkKI1NzQv9q2fUNEv1n0RSgrdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jg9mX8p5;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86449606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86449606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jg9mX8p5
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1316020d50.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849006; x=1797453806; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rRlY+4gwHHueg+lF/+bBOjRMj2R++t3aSgNqKm1H23E=;
        b=Jg9mX8p5d35SGPyjdyXLMtzBHL5GH0pFJ4Cvx/5I2dZws2lx6RvQU+pKrCvgHc7CXK
         Ir1haX4bqooBY+dfu4N99FNPC9x0hyYnq2juwvG//88zNASNcG/bTVmMUYnuC4brCTNk
         6cX4y5wmIN+wIiOWDI/GXPwhwRsNyomp+A0qEVz/uu0oqEMvj2OST1KldnU/EE6TTqf/
         oM2ccpTY0Rw9Ufuzkw3pEU7/vYNXTcnMa8L480CYUUc5ceOXxUBuBCeINzunGS2Z9VG4
         dmcNP1vE0DWCEXgoMdrkZ05HtCQ2Y768lQiiqGBOLD1o+zIJqRdLBHmAb1T7icNg/Aga
         zJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849006; x=1797453806;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rRlY+4gwHHueg+lF/+bBOjRMj2R++t3aSgNqKm1H23E=;
        b=tAlqG5iWx32OJW/V3AXtL12iXp0Wh62l8ZGnhHAM/n4vBOcF23JSJqiCpNkNYFDt9i
         t5QklZtaF5lKk4tpR3fe36kq3N3B4ahsEjrN6nUZuW5gshYaGYfsey3Kq1yC0gWw9Meb
         eWPNaOFaJA+hPxv3gjNLRtPrrI+XofHAlqG+nid55AR3jByPaG7Ze5fwdC8JJ+kCrUtw
         7PZUFZngaassuFvMQELQNR9TenM4pmG5YtRws6CGQRLwOtxN0mDB5wFALP6RaAW7XRnj
         RSofyu6b2LZMYkSjt2ZEHlIOFs1MwOsse3IiOhUznl5gHTqhs2MF3E0B1Ak2lX3gvyQ1
         AK4A==
X-Forwarded-Encrypted: i=1; AL+hErGBd5RxcJkTJjSqUPYOCL8NKb+E+hbrJuAcSJxHz3lpp0wUkjRMp+ep75JqAkDccXooGBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+L1XSIB30FX0Pm7LpOjtPCMOn+hQ+g9mgiEZufiyaygTJpg8Qq
	pWaQmyyL/xgHpENRvij0ix4NarvOY95x15mkgy+6Cdny8nPUSEgLA7zF
X-Gm-Gg: AZFdTZcrbFsaASUUbh2oMnN0UpVqby6iQp+P2MI6zp+LbX+an478V6Y6/F2h3dHnj4P
	KbtREi/Y3tuZaor56pvulPgm0E9oKkQO/92STEabGm8zrpq0EfHJhQOFoI1IP7EuTI/dPu925q6
	RwAgKS5O+HcvAOEmSvSTurPQ/kRYekmYjPL9Jx/az9xFxmUQ4mDByeCFXDnVWBvgoSeQf+JqX0N
	+eoi+0vgU+l4K5QOniXVyl3LZ3q8iMOye75EE5s/gd+4GBHoJnSFy3yg9z4soInTl4pUlfYT2nE
	pXWIM4KFiFwV6/nSItYe0+KHLU1KJzMSgV0ni8Tg6/Yg6Ms/UFvUg3zjo1sjPLuQp6LFcj3nivL
	ItYVeKSUIQhnTjpSMGdE3lOcCmSlEr9Dk/mgQCPArhDUQzCvQZmwdMYl+ONCKi+/NuINwy44wYY
	E1Ky3ZQADy8MDY6JSQboqDS1wV0F+Blfxy0/9fNVgPZ22cjNQ59BUiKKTMD8Sg30WN+J4n15xeX
	RUdFxezCK479XoHuIRq74SeCDuru7kPu4fZpsvzc3/h6ARIh1EK15VA/N+wrMs4aAMO3YhFcQno
	A0IU+Zoa7VIIo1t9bNit30xFWw==
X-Received: by 2002:a05:690e:11c7:b0:67d:b66f:dc96 with SMTP id 956f58d0204a3-6802db5e957mr1455031d50.118.1796849006586;
        Wed, 09 Dec 2026 12:43:26 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:5::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm14945717b3.36.2026.12.09.12.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:26 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Subject: [PATCH net-next 0/4] eth: mpnic: default RSS context
Date: Wed, 09 Dec 2026 12:43:17 -0800
Message-Id: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAGW9GWsC/x3MMQqAMAxA0atIZgNtRSteRRxKjZrBKI2IIL27x
 fHB57+glJgUhuqFRDcrH1Jg6wriFmQl5LkYnHGdtc7gfgpHTKpIJvbeN20w/QylPxMt/PyvEYQ
 uFHoumHL+AIBpDIFlAAAA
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
base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
change-id: 20261120-mpnic-rss-e0c87735a08d

Best regards,
-- 
Daniel Zahka <daniel.zahka@gmail.com>

