Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711424;
	b=4BFQqPK0bwlzjCQkdpMB2csf9TNVEGxIu0wCYCRI45DzRIz4nPyBPRH+QMp3pFIJzykR
	 LP5faZkrkehwaXwEQcjO6Ug42o1iWoclwu3D4zC35mKxV9YhdRsTuJokalm+jPF04SJ5x
	 hr1J+bt6c7YmdXSMEJ1y/gm3EcUbjY2yAMWenbNPyEV9ak5dWmSGcapfPptcE8gVaVMBY
	 Mrm7W+QxyEwb9aKwvBNGuJnXgE1C96C1CZ5/76UnPfpyJlYS0cchJfx9jRRjfe9utUgCY
	 C9ooV8iIFDhzi9deOYJnmyhiAnaxxxWr2kopdCCYHSH5RFTAUHfzrpYqSQUuaTl7eGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
	b=L5lfRHngN+DYBA38IiJWOe1eLhJgTbEm1byRgQqNkB9MI07C6lhVtbdVCkcuOGwZVpUZ
	 62iieLTEupPQXrmx8hEq4AFdHbQ6ge1XlwRvRZB9ENofhVNLb8unl+3Dq2+3yn4Qgs32W
	 JQARhGVwHN6UNDku8YqpjEzVyPcQ8ciMEjAkStK8ycm4JKuF54hHxadJ6eQiIuwjd/K7/
	 5biGwvxyUZnl3E494n2TfryNlJunv4rMD4GdMY2yBZ2DZmeKL+E34YuI4nEXmgbNvuhRx
	 Lw9JckmwGj8OR7hWVkdql2OGi++90UFP9pd/DrDsjxHhMFofTN4omHdUmc/TA5t5tAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O38o0uSk;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C687D606A333
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 20:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C687D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O38o0uSk
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c50aaad19fbso350834466b.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 12:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711422; x=1798316222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
        b=O38o0uSko1o296cM+hXaQDuIu8qEc/l48wKCQXraNRFtfVUGDZcou1DOwq+OHQZLL4
         WYSCjXR+MTc3bwJNK7MEWrk+c8OsYV/UcvfexaAB1JkQGH3ouBxivK3WhkjQeFvRFUhX
         gPM3pB7lY7A3NWe3kWpegRvO+8HuLkQzjCGTbBu9oVCt/sJuIJ5sjmXf3r6WxgMmM7az
         W+4/zoeRF9JVp24t+DpgmyXYd2M+9PQOqeNs2ItueNW9uv3MU3GowxvVz/a8QdwW8qY1
         UL5wimUIrZIuGse5bK0RUReEN1KUmis2WWUPFi9iOkiVAYTbolqFaYL7IxvD3A/0pYPq
         Dchg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711422; x=1798316222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
        b=a5d5xhskCCTXXd9PSGSgphDG0TzcqrEYn1BIRAAZrxnKrJbD+uglTGBY17F1T/rMqZ
         NSv+7bXLEf/i50FrAcZTeeZfQOOmSWVX1yQujTmmMneAkOXwMUzF7bJ6JYmyfJrYz5BV
         ZITMawBDB2/aNwvp9LyOJ9No8JK37tltS7FnPOOVlJNGfZ1uk8rcMLy8TdX1/zfq53g5
         WpOgU55Eqy4xi9ZNsFTbsx0dBd09jST7YW9pkciYNLbmHhOx4Zgi59ckMwe9K+IKw5aT
         ZUw1UKNWuSzGKkHcu7hMy0eL53s3a6uduTowXZShxNsTqCTYNcJWKNF74d9cb54sNdr+
         e0iQ==
X-Forwarded-Encrypted: i=1; AL+hErEJdqfS3f8RQ2BmEXfyM5pGCNf59pIynHyPJFnKmpI6eYMMf1BJnZfYYJ9ZtRepsHmiQ7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAFTxZaoocqFc8iCxNalON69l0bzusIYXM/i1drGsbc2jhL+M/
	fUkjs/s8G/tG+B+qyxNx9oxxLhzY7LLP0IsIBRQf7skjz/Z8m4QojYfYFDQl8sQ8Dw==
X-Gm-Gg: AZFdTZfwjMThjLswoAkY3mSq1qRX3haM/QFEbjiOJYSiHxDKlUwMSAStKnTg6QTV6xo
	MitTA2IF7jJRP8Jn1purDecyyPKdY53VL+HlB2nIBKL4jkcymaru3B8WV523i1hcnJQeqDo2PI0
	s3xuHqa0nkZ99lxmrqHADpS9YAEiy+ve7TJI5a12QX6it5NdcsSxg21wKsqaEJDJkBeJjj8B2+U
	dA7BD07p0d1fUZI6TiZ261YCXrVDMTT4iii1M4jLWtvHUxidDt3DDEhjzI2YgMm0UCK4wew++fa
	50XXWlGm0tEqn3cHAoaYTPbiGs3DV7uyl2fk+iA3GodRsY3TE3zh3lZANmBQivHg9XVQM8eY1WZ
	sqF5WL5vJ9Mf9h+RzYop6kQYob8DXyYOEmD1Ktb/bygHt6J5bKEmO4ihDRGFbuZgGRzJ9YQTTon
	EcXWuYCEijILT11TGC+21lPcd0YbWu0lTMcycT26U8BdD7T8yqdK0I/dNQNy9ShUaMdLKo7gsK6
	I6wMqs5Q9k3nzIYlrOTCUANRSGH+zCV3pEbiCMkCMZYO/m2hs3iHeP2qCmqp9rI3NFdSQqYmQOG
	wDjTLB1+KWoLZfs7FF6fkjioaJIUChXCeAOQl2C6KgQuJkYc8LTf9fVrumo+Jy0miYxTuERty85
	4sbxGFHZcX6MKoXiSMvU51HSLO1s89uIKBjHunh3y3PpvET7i1CvDUqnt6gpq5UWQDDyXUFP5S1
	m1OS50zjF6Amemu8pfGoTXdTN00jiSxGJCc5lAk0IbG50RPhAeAgkFFeO6Tme/4KNhnJS0qwaqS
	g2OeTuh3C1OeFwAWIbUKzUv0D3ck2U7Tt+taS2ie2bpgIpRVUwDSX51UmEtExxqu/LCoLv9Fq68
	Kn0Qok1XCxxfaxPK42tLgO6tXqhYFVBojQ==
X-Received: by 2002:a17:907:1610:b0:c52:bd88:642d with SMTP id a640c23a62f3a-c599c6e3f3fmr140773166b.22.1797711421955;
        Sat, 19 Dec 2026 12:17:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Sat, 19 Dec 2026 21:16:58 +0100
Message-ID: <20261219201701.1672758-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

When a netvsc sub channel fails to open, for example when its order-8
ring buffer allocation fails in a guest with fragmented memory,
rndis_set_subchannel() treats it as open and the next MTU change, down
or channel change hangs in netvsc_wait_until_empty() with RTNL held.
WSL 2 users hit this when the host changes the MTU of the guest NIC
(https://github.com/microsoft/WSL/issues/41622).

Patch 3 records which sub channels opened and falls back to one queue
otherwise. Patch 1 makes the channel count, the NAPIs added for it and
the XDP program references held for it agree wherever the count is
lowered, which the fallback relies on. Patch 2 keeps the RSS key across
an attach with one channel; the fallback, which keeps the channel
maximum for ethtool -L, is a second way to that state.

Tested on WSL 2's own NIC, with the patched driver loaded as a module
on the 6.18.58.1 WSL kernel (16 channels), 3 runs per case. With
fail_page_alloc making 6 or all 15 sub channels fail to open, the device
ends up with one queue and an RSS table without entries for missing
rings, and ethtool -L raises it to 16 and lowers it to 1 again. After
ethtool -L combined 1 and back to 16, the host gets netvsc_hash_key. An
XDP program attached while sub channel setup is pending is freed after
an MTU change or after the fallback.

v3:
- netvsc_detach() drops to one channel when open_chn is below num_chn,
  not only when cancel_work_sync() returned true; it returns false when
  subchan_work was running and failed rtnl_trylock() (Aditya Garg).
- netvsc_drop_channels() also puts the XDP program references of the
  channels it drops, which a program attached while subchan_work was
  pending leaked on every path that lowers the count (Aditya Garg).
- netvsc_drop_channels() lowers num_chn before it deletes the NAPIs and
  waits for one RCU grace period for all of them instead of one per
  NAPI (Sashiko).
- New patch 2: keep the RSS key across an attach with one channel
  (Sashiko: all-zero RSS key after the one-channel fallback).
- Comments that repeated the commit messages are shortened.
- Rebased onto net 8873630a6911.

v2:
- New patch 1: delete the NAPIs of the channels that a lower channel
  count drops, and fill the indirection table once the count is final
  (Sashiko: NAPIs above the granted count never deleted).
- Record which sub channels opened in netvsc_sc_open() instead of reading
  the vmbus channel state (Sashiko: use-after-free in
  rndis_subchannel_opened(), false match on the primary channel).
- When a sub channel opened, set the device up again with one channel,
  which closes the sub channels that opened, keeps the host's channel
  maximum for ethtool -L and gives an indirection table for one queue
  (Sashiko: ethtool -L cannot raise the count, stale indirection table,
  opened sub channels left open).
- Set the real queue counts to 1 whenever the device ends up with one
  channel.
- Rebased onto net 3e1ea6f1406f.

v2: https://lore.kernel.org/all/20261218155018.993217-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/netdev/20261114220358.5429-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  hv_netvsc: delete the NAPIs of the channels a lower count drops
  hv_netvsc: keep the RSS key across an attach with one channel
  hv_netvsc: fall back to one queue when a sub channel fails to open

 drivers/net/hyperv/hyperv_net.h   |  6 ++
 drivers/net/hyperv/netvsc.c       | 69 ++++++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   | 94 ++++++++++++++++++++++++++++---
 drivers/net/hyperv/rndis_filter.c | 54 ++++++++++++++----
 4 files changed, 188 insertions(+), 35 deletions(-)


base-commit: 8873630a6911df9962469a69b7f36a73fb1a27fa
-- 
2.53.0

