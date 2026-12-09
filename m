Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808658;
	b=NwQGU+TkiUGmAg1f4/nQJFKdZRZqx4t6PCPRQpf61j2BFDa9biU0oPrjzx7Lav9xklQA
	 zx4HiSw1x6g1zMfH3Ix9Mdf+oIp2/bnpPRMfYMpsJDIjWeYgvde3qttNHkoBOqO9zeIDW
	 6PXrN5OQ9AVRX6RDBEekLyQExPTd2+nxs6NyW0nHME0dW4YocQo0QdnxvEIa8YANVsaa/
	 z1yQMKRWDxZ7zKmEQkGC0sQYobilKanMzFrk4Ui779uay2ezPbWbz7YTcsSbdUjenf4AY
	 brPjMFKivjwdmVYmAhtal0w+qnXm0Ic6GrQ1f5Q1JVOcXJOVpGawzM3hBmR1Wt1fSfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808658;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HfQ2bdI2V2f6noBwoZ3zYl5Nr3dwkGRQIs/NH9kVxII=;
	b=GWkSQvv6gmYtqJX4ZayllNcL4FgIIP8KWJI06+t68MNqZTUghyJmdzd5VNzT95D29uWZ
	 0N8f9MO0oXSGm9aeUKsOQQ/M/GSUlcXQ0UWCrNOAXWkD6baGKsSOLXnACOPDZMdDcJpXp
	 kSshDw+mf/1SOFVq/lob9/t9iZ4UBscuLKqdclzIhHgFf5sVRWxN5MaDxbfyRDa0mi2Af
	 XTH9IQ3J0V5yCJNgAoZz5iEEKfqj+KkZeBpWUeLF1O4kiSR41UYchVMjflIcjNZVMYibx
	 AQ16uTkWnonUqamN9eXBbCqXBAxtHl4ukths2HmGOzuPAhAIaDJeXdvi6nCud1Dy5DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZeZOdawU;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E66606A32D;
	Wed,  9 Dec 2026 09:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZeZOdawU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Hf
	Q2bdI2V2f6noBwoZ3zYl5Nr3dwkGRQIs/NH9kVxII=; b=ZeZOdawULChszmd+xO
	bIXkk9JyuqZ/5VgnyXNJXNrd0x1qprvII8h2ekznNteHKXfveiicl04Oc2w+Yeii
	AzgfhRdAKh/UDLjP1eQWCxwjxYI8iAw7Ek13rc1uNtkfqPiezsNEtf7jzMSIiQfa
	OBUyt+qhnbUB6jwmvnnusoaoY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3H66mHxlrCy3ENg--.65268S2;
	Wed, 09 Dec 2026 17:30:14 +0800 (CST)
From: Feng Yang <yangfeng59949@163.com>
To: john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	cong.wang@bytedance.com,
	ast@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 0/3] bpf, sockmap: Fix sockmap stall caused by empty UDP datagrams
Date: Wed,  9 Dec 2026 17:30:10 +0800
Message-Id: <20261209093013.813650-1-yangfeng59949@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3H66mHxlrCy3ENg--.65268S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUxdb1UUUUU
X-CM-SenderInfo: p1dqww5hqjkmqzuzqiywtou0bp/xtbC8QYSimsZH6ZOxwAA3t

From: Feng Yang <yangfeng@kylinos.cn>

Fix the issue where empty UDP datagrams stop packet forwarding in
both the ingress and egress paths of sockmap.

Feng Yang (3):
  bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram
  bpf, sockmap: Do not stop forwarding on a skb without data
  selftests/bpf: Test empty UDP datagram through sockmap

 net/core/skmsg.c                              |   4 +
 net/ipv4/udp_bpf.c                            |  12 ++
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 130 ++++++++++++++++++
 .../bpf/progs/test_sockmap_pass_prog.c        |   8 ++
 4 files changed, 154 insertions(+)

-- 
2.25.1

