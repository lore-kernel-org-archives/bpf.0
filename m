Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338542;
	b=nP3DLarFG+Db1lrLjJADUktDxbSVhViHEv/es6Kt9eC4IsPqe9da2gpjnyoXAgbkFdn0
	 DTt1Lh/lMy6lgW7v2P3yflrsQzCSCyu/Dwlwb8ADgoU5LSsAfqT8BQHiEwP2NQF9RwQ91
	 C2sFpNUpRVMsYNUfw7EMmmK2sS7efyXOk7pWfuXczyj1wDBWfn5lYBWvR1BEQE7E1lY6q
	 20IyQ80E+m3LCwMuG2cUMK67CZfNKfLQHrkrcetLzkN8auqWc7cAAKPosnGI45sIkmSO0
	 cotttNprRPzy0FGCwieM3XMU9Y/drRvprf+t5xsO0Keusp0xJsSOujZTur8pq8M1nQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338542;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Bpr0E5Dq4EKvPs+DXfEhF0Z5zCqq3ykvbhPe+owxNo=;
	b=wQK5PU91p6i7dMp9icCr5JRXOLl3uX7goPksIK1WoBDXggIiU6+cWnziAp9tLD0itCej
	 uQvGEgc6TZt3lFefgaIg1JWCFN+jiRyxZrKZxOENj4SrQYtyfiCL8AtZibLItizKH3QXm
	 X8E2j21yRI2n99zTh8VjrhGSpXZs8SPtlSvmMqfMwIvo7NNpQfiQf12BSa8MdjZdKMJUj
	 YhtrevU1i5gVdCRscPJFm2hByb3CChpFVolIRRaYQ3kVP4J1hM+3ObHQNIR3f+o9v0YEX
	 8wz6x4qBJcooTm7CvKgpxXyVMIRA3R8Wzlags0sxO6rHqBTnlc19KR23ibzi6q8oLxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=v89UtaIZ;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D619F606A31A;
	Sun, 27 Dec 2026 02:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D619F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=v89UtaIZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=v89UtaIZJD8+KuEj4nTnICfUENkNzIOcHt2FmfC0mdj9+mOJDdAsqiZW4uxoiaudBhodsanU5R8l5
	 WSRctmO7JsvgwecIFYGBO5paPduXe0ywdxdTfrIwzh6VgjMKNvJ5FfP/ZVUmXhXttCkXdDQzSq7rbF
	 r6DsnsDB1HSWntzA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b3077e4c66-73d2b;
	Sun, 27 Dec 2026 10:28:59 +0800 (CST)
X-RM-TRANSID:2ee96b3077e4c66-73d2b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b3077e4b86-1193f;
	Sun, 27 Dec 2026 10:28:59 +0800 (CST)
X-RM-TRANSID:2ee56b3077e4b86-1193f
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kees Cook <kees@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v6 0/3] virtio_net: restore the receive filters and XDP on resume
Date: Sat, 26 Dec 2026 18:28:49 -0800
Message-ID: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

A virtio_net interface can lose traffic after suspend/resume: the reset
restores the default MAC address and empties the VLAN filter table, and
the driver drops an attached XDP program. Patch 1 restores the MAC, patch
2 the VLAN table, patch 3 keeps the XDP program and AF_XDP pools.

Patch 3 is a new approach. v2-v5 saved the program aside and guarded each
path that could reach the freed queue arrays; now the arrays are kept.

Tested with KASAN and lockdep, s2idle on arm64 (TCG), S3 and hibernation
on x86 (KVM): MAC, VLAN, bridge VLAN filtering, XDP_DROP/PASS/TX, AF_XDP
zero-copy traffic, XDP_REDIRECT into the device during 16 suspend cycles,
and removing the program and the AF_XDP pool after a failed restore. The
virtio_net selftest passes. Only tested with QEMU's virtio-net.

After a failed restore, another suspend still hangs, as before. Jiaming
Fan's patch [1] fixes that. It touches the same code; I ported it on top
of this series and tested both together.

The issues were found with the help of an AI coding assistant.

[1] https://lore.kernel.org/netdev/OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3PR01MB10251.jpnprd01.prod.outlook.com/

v6:
- patch 2: restore before taking RTNL, one warning instead of one per VLAN
  ID, plain kfree() (Sashiko).
- patch 3: keep the queue arrays; wait for running ndo_xdp_xmit() calls
  before deleting the virtqueues (Sashiko); also fixes AF_XDP.
- Rebased.
v5: https://lore.kernel.org/netdev/20261223093744.5708-1-yanhaishuang@cmss.chinamobile.com/
v4: https://lore.kernel.org/netdev/20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com/
v3: https://lore.kernel.org/netdev/20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/
v1: https://lore.kernel.org/netdev/20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com/

Haishuang Yan (3):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume
  virtio_net: keep the XDP program across suspend

 drivers/net/virtio_net.c | 249 +++++++++++++++++++++++++++++----------
 1 file changed, 188 insertions(+), 61 deletions(-)


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.43.0



