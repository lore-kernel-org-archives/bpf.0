Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771694;
	b=Pdh0nXr3PKPD/gP7Xfm9hXb9Jb9nghYyBYMmG2P/t++ITfqeIB2v9e6VlH3vvcB6xZKS
	 UCS7HtK0hUim7Ny46U/MNb9zG4WAm6sc5P2pQzDFMyWBJZSxBMJ5HvE1jvwC8Ix2DOdme
	 ExFyPevHnr4imb08qYcc8Q/N/A7uddZVC1/AC7+EMTSKKdJ478v0zpZcle+hri+Jbmz3w
	 TyekjpD5NK/GQK0lTf2X+klylDA1NcuO8D6KFbLq9MBmxQG5SzK3IhO8veQU4lUVZtoAV
	 t/L2S6KGd12ZNhQhVTDT4RE0mxmtmyvqm++QroB7OBR90HwKbLDyhtDkyuWGXrqxYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771694;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=l58hrJRZ+84sbSUahsUyPpgtPSXUYooTH09Oo1q7XcY=;
	b=Slw+aRasU42au17dHkkacc99jtA+YRj8RNdjdy/l4vyvLKVhM5RODwVOw3RL+NToPAde
	 uAkJV5T3NnWjugULtlh2b++wOrXF6gYPqi9IFAplxkTzMLM51Z8kCXM92VssOB3D3Bbm2
	 lE2XLQu3uj36Z4kGnjgay1pvUE4wLu4ycZ+fhaF9ca3io+gXvPM7+NOWJJpsVb2sOaDZy
	 JN+sPFwKWhDGzxyh/CL9FEv+0L6GHoysL3kdrVg7lfC8LRhxB8cWnXgKEyXIX4/acyNqY
	 lKwp3AssX78N/d1ocbZt/kFJT1rmXWArR+bmVYbgEQ05qkqlO5A7Z/TJX7j4tktWtbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=mVtO5bN4;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10512606A31A;
	Sun, 20 Dec 2026 13:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10512606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=mVtO5bN4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=mVtO5bN41K04KzQSI23FH5Mb/2jUXlpubevq6xFNHH1VMZQ/cHxCOprJQ9qgnxIxE1OumeJ4yZHMf
	 r/0Rg/GO3JOtldp1fgR6oU1dLgwryMm2CZZvM67lE4L1CAWd+Cdfez3zeC+XVS/e46YdhynW8bEGII
	 S9Uc4KQc9isqtph0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b27d1a1678-d2f1d;
	Sun, 20 Dec 2026 21:01:23 +0800 (CST)
X-RM-TRANSID:2ee46b27d1a1678-d2f1d
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b27d18ee6d-ce094;
	Sun, 20 Dec 2026 21:01:22 +0800 (CST)
X-RM-TRANSID:2ee46b27d18ee6d-ce094
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kees Cook <kees@kernel.org>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org
Subject: [PATCH net v4 0/3] virtio_net: restore the receive filters and XDP on resume
Date: Sun, 20 Dec 2026 05:01:00 -0800
Message-ID: <20261220130103.12506-1-yanhaishuang@cmss.chinamobile.com>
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
restores the default MAC address, empties the VLAN filter table and drops
an attached XDP program, and the driver doesn't put them back. Patch 1
restores the MAC, patch 2 the VLAN table, patch 3 keeps the XDP program.

Tested with s2idle on arm64 (TCG), KASAN and lockdep on, 8021q as a
module. Before the fixes, after resume a new unicast MAC, a VLAN device
and a VLAN-filtering bridge (8021q.ko not loaded) each got 0/5 ARP
replies; with them, 5/5. With XDP_DROP, ping gets 0/5 after resume with
patch 3 (5/5 without), at 1 and 4 queue pairs. v2 was also tested with S3
and hibernation on x86 (KVM); not repeated since. The restore error paths
and a detach while suspended were not tested.

The issues were found with the help of an AI coding assistant.

v4:
- patch 3: Cc: stable, since leaving xdp_queue_pairs set without a
  program after resume lets "ethtool -L" trigger a TX watchdog, block
  further attach, or divide by zero in virtnet_rss_update_by_qpairs()
  (an oops); reported and Tested-by Kees Cook.
- patch 2: move active_vlans to the cold tail of struct virtnet_info, and
  keep restoring the remaining VLAN IDs if one add fails, matching
  ndo_vlan_rx_add_vid() (Sashiko).
- Tested-by: Kees Cook on the series.
v3: https://lore.kernel.org/netdev/20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com/
v2: https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/
v1: https://lore.kernel.org/netdev/20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com/

Haishuang Yan (3):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume
  virtio_net: keep the XDP program across suspend

 drivers/net/virtio_net.c | 146 +++++++++++++++++++++++++++++++--------
 1 file changed, 118 insertions(+), 28 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.43.0



