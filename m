Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950669;
	b=jIT2BG6+mwdiCYMIFjfKYEnBhXhLGrtAOmIWKzdHph8zJP6wIEs4mD+pkMC+NihiP2yu
	 om11gpNw6I7cAZ06U/DYBmvOrJ0bL4G3bzR+3Ize46rv/qNAqMTuDWc0ROTa8+F7LMwvx
	 41Ey566aOmw5dJut+K4Z1ThEH81KGnIXlJfBePqIxd9UTh8GTTjMWnRXRAGp1suGgMTDU
	 rjVgcYvLxqGZldHT3clh7JlxSquhs/VIpkwqRVASjOxMmlGXR9QIoZjdpzhhsMjndWtgm
	 Y9t3sdZ5EFS1t3bMRbWIovAsHU/SnbjJq86YDrxBtRfUBGGo00Ed+wG2WP9XUtKh1PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MCTYfYjRlJKhQNG2Ch7pk7eR/L1pFmuRS2yhVigrC1c=;
	b=eWTCg0DAaHdGLpn6YtAVWB3GGuUvSvN5tX2WO0Y673YIRqCwn8b5Tmyn6U6q4tkcebJN
	 DvwTmTkyZYmME3jaxGVJyH5doHlzHN0JYyoUx8AvbMvT+JE1p1auxj2mGe5oge/m5SFNZ
	 ZZFyKwSgqYtw59TGBWL187LJ28zAPWwXWR+fBeJX+vJWfGMDLR0zOU/8ZobYhm9jZ5zLT
	 zHrFzWh7u1dXHeDPp3Lv+os8VaB2Lke35BSkypf26FI37EbBwayDb6h4Uk8LVQtColrJI
	 Bcl+ULRLyhL+HE3blq5L3xx3hBFjZnMQIvSzXMvu0kJCx5TrU9LTdlKFPksxtahJYlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbAKtgb2;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B79606A323
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 11:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B79606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbAKtgb2
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so507707c88.1
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 03:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950668; x=1796555468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCTYfYjRlJKhQNG2Ch7pk7eR/L1pFmuRS2yhVigrC1c=;
        b=MbAKtgb2k4xjejXYEVETUBgh8Q3+nTws4E7Q7s/dyiJ7dbV3/6LdP8qYIrXK8kcLol
         GeLgufqqFT4E4s0RthILYVCSLcDbhEb+ntMIGzRUsFZ61kHAkwzPcBnMFuSAiBl/7InU
         dcjyv6yAIiTeodzkmbhkRMr9ph2Palv1gSv1qiDGP7Vca7kiMFG87aXRHkwHXl2tbFou
         2eGMICx6dD8J9tAgzLXir0EjfVTAY1KT0x54S/HMYyCYZTGNVXjI1loSAsiBCEbQXbfZ
         XwAGF6EkfRPV7l2rUoceGYAymdQAp5wLPEYG1pkwIHvtTKw3jbQOrLGloO6cUAoIwIZd
         BlTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950668; x=1796555468;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MCTYfYjRlJKhQNG2Ch7pk7eR/L1pFmuRS2yhVigrC1c=;
        b=hV/9CXipq5aAympOl90pPkRNEl6WddI+jY6LGFJE6JeRw667/DxDu6d9SU99iw1EpL
         S45BT0mYWkFTIfYtB26+jJX+rd4u4LWnyFgZaCGgmCgywD1+6bxIiEweAAHiZpc6AeMX
         /Kfklz6b5VA9Z3NVVPoiY1N6AWmzVI2RqqIDI8EI1lM5u7/Ta5TGEuHTxRjIN3+4qgjO
         TvDdIQ11+8DmjoXo6Z5aP0gC3nNt1CvjkPXJLmd7142Lr7d//EexJ/VreDxf/NH3okGg
         ubpAt0wPGkIXDOjOGBBgmsMx4nrb0knfqR5/UAuWreglVNo9ZSD02BvVwYb4BxFIC2hS
         tHBg==
X-Forwarded-Encrypted: i=1; AL+hErFHjRbSf1rFOIHKyL1T6vdZSqOxbcd8Pr18h8UAhq+lPyGndbjKvdCc3dfb250OU4yJwMU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IXlDZDDmX+ujbpKRWBJKbkbBvr6ug6uk9JT0vgMyS5LEF1AbS
	ZzKKwAMTIjWJ84UNucf1ZxFfXReL2koufzCWo5EEYrxajl274ygNCCv/
X-Gm-Gg: AZFdTZdL/6Gjt3I/K1Avu6qLsc3VwEmS/NFMaPmuilzOweyATKQpNEhYxfrWaOiVy31
	cBzfg9AfleAw1ZGsbcYBwNy/DfZD3O7t+q37sE2KjGUmCg12OKLIwHNzIP8jlLWq26QIz1piYMw
	6ZzR2nIGYV3EERou8HAuSbZ6I/sNGnZV4ONcXHOeofh/jx+g8vDSJtFTcpXxFsudULmxB6xd8f8
	QqXsnN0DfXHRWTRZ/LkQ4Q61nILPKEoo9amFzDO8tLSUXnUu8IQJU7L4arPJ8QWd8JJxecw1nZJ
	tCX2Zhorw6vFUSZxGKRAFv3ukmkOpVd+4jrR+CET1qrgwtjpMWoe805eTBIRU9ZSN0CPUhBKhqi
	qlJohKv2wKqYyJUWUH5mqjfKdxpLfcR+54rM7fr1XZZ8y+sixViblCpJj63JZYViNZcslRfHZNb
	S2RGcUWN5krQy3XFbbPUf0hTCbF0nW438hBuIc0oGxdTeUBGoAyQ0vnm7KNoFknVuelyPZtzukj
	YA6ZXz2EoGF8jX239jThGqnjWXyL1ao9C2luG1bEsXhmJbnMzwfLMtIcP9tlEbbJ8DCqCWK8f/S
	n/QmzrGSs4EZAfnph2fRKkLniECH8B0T4zQvmNUfLnkmXxkvwS1FPyBZeD4n48A734AZ5cgK+e7
	9i6n63MhmwZ66VMdTgHUnE1wbOKQp2NFw5U65o5rPAy//sUodEkbMMLzC3k/cjoTHjfstUQ6y
X-Received: by 2002:a05:7301:6181:10b0:386:b2ac:1f17 with SMTP id 5a478bee46e88-386b2ac2832mr20831681eec.7.1795950668011;
        Sun, 29 Nov 2026 03:11:08 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm81277415eec.29.2026.11.29.03.11.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 03:11:07 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v3 0/2] xsk: handle two header issues
Date: Sun, 29 Nov 2026 19:10:54 +0800
Message-ID: <20261129111056.11124-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Cover more potential mac_headers cases in __dev_direct_xmit, including
xsk.

Initialize the metadata of headers in xsk.

---
V3
Link: https://lore.kernel.org/all/20261127105347.72997-1-kerneljasonxing@gmail.com/
1. add Bjorn's R-b tag
2. address Bjorn's and Sashiko's issues - return 0 instead of falling
back to software csum which could lead to bad exceptions like skb drop.

V2
Link: https://lore.kernel.org/all/20261124083520.45547-1-kerneljasonxing@gmail.com/
1. address issues reported by sashiko
2. introduce 0001 patch to prevent the changes from 0002 causing ICE
unintended buggy behavior because of using mac_header in ICE.

Jason Xing (2):
  net: reset the mac header in __dev_direct_xmit()
  xsk: fill in header offsets for TX checksum offload

 net/core/dev.c |  2 ++
 net/xdp/xsk.c  | 51 ++++++++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 49 insertions(+), 4 deletions(-)

-- 
2.43.7

