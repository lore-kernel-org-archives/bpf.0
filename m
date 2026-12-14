Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236709;
	b=h3tql3ablfkO/5sO4lBVVDc9Qn6qsDWzmjWNkWZvA1PfUMFRZflVrJd6Mo5coeKdcbrD
	 IvzKZbVpw/63xmrd78/A259ujm4PZwie5pICAEEVAitigauxSbBMwdFHc0sFEM/Gjfv7n
	 MtrxjY8KGVMG+srESiRalQE43S6c/Y9pwvy2ONw0p9axG+pC5PRzQh4UhkRTguDd07PMI
	 fQIM+a9GVKV1Mf49ofbVX8utFPHkFWlCKGacCxqlpcRzGWYht1RpSuIrLXNT5dokBegLv
	 sIrOAAk6kr/8GtkP+4z0mXytty89mIUoRGGNU7yPCc5G0OM6Y00ELY5XToSA68t3qMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236709;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bDtvidksRfns1ySS8BA+xQB5fxL6FSmcDYGFN1Tx4tQ=;
	b=M4emTH1UHRnmwZLt9STufw6ER/ZnywVM+6Va0aW8BmAWZsW9QgkAeEDT5A9//MQkbDU+
	 ACpYnBtgSogoB32crT+TesnuOP4F0FzgPMoOq3gDsC0edqXE5+0/CyZhP8GrVXneAmnGM
	 g6htYaQfxH8p1ARxef6N+PTqGE30zEjOZu2gGVvrbGLs3WdIZ9x361UYEFMI3EVCHawJx
	 dR9BBZptFHw80S3rFkJjd9dEzvwzXJOzNub8lIO+pkbBDVm0TOwQ348Bv6AYDQOO5nmHp
	 fbOMi2bLShZ+SzL5cnlZTCFA2Srd/PUV6eMVf6FsgUyIlHOh7hyDkk6o1oQwrWUqkaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KKjf9vO8;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BAA2606A31D;
	Mon, 14 Dec 2026 08:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BAA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KKjf9vO8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=KKjf9vO8RvURy+QAYQKwM+DXcDegULZ2GQLvnr5C7aYSP6kJR0UhXGqhsXJfDTuA/X10XsTcHhOmC
	 X+O25FKIMUWsm1+K3uC1T4xoI+kx95jWgwitLnrFjWfYLnpFcra1eEd3MlzVFGmf97D+vovO8VURJT
	 e7qVD1K5bQjl+Iag=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1fa776b3a-37082;
	Mon, 14 Dec 2026 16:23:20 +0800 (CST)
X-RM-TRANSID:2ee26b1fa776b3a-37082
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b1fa772188-d70cd;
	Mon, 14 Dec 2026 16:23:20 +0800 (CST)
X-RM-TRANSID:2ee46b1fa772188-d70cd
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/3] virtio_net: restore the receive filters and XDP on resume
Date: Mon, 14 Dec 2026 00:23:08 -0800
Message-ID: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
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
puts the MAC address back to the default and empties the VLAN filter
table, and the driver doesn't set them again. Patch 1 restores the MAC
address, patch 2 the VLAN table.

Patch 3 fixes an attached XDP program that stops running after resume:
freeze drops it from the queues and restore never installs it again.

Tested with s2idle on arm64 (TCG), KASAN and lockdep on, 8021q built as
a module. Unicast ARP replies after resume:

                                         before   after
  new MAC, untagged                       0/5      5/5
  VLAN 100 on a VLAN device               0/5      5/5
  VLAN 100 on a VLAN-filtering bridge     0/5      5/5
    (8021q.ko not loaded; v2 also 0/5)

An 802.1ad VLAN is not added to the device table, and a VLAN deleted
after resume stays deleted across a second suspend. With XDP_DROP, ping
gets 0/5 replies after resume with patch 3 (5/5 without), with 1 and 4
queue pairs.

v2 was also tested with S3 and hibernation on x86 (KVM); that was not
repeated for v3. The restore error paths and a detach while suspended
were not tested.

The issues were found with the help of an AI coding assistant.

v3:
- patch 2: track the VLAN IDs in the driver and add them again, instead
  of vlan_get_rx_ctag_filter_info(), which does nothing without 8021q.ko,
  e.g. on a VLAN-filtering bridge port (Sashiko). The attach is no
  longer moved under RTNL.
- patch 3: release the kept program on every restore failure and on
  remove, forget it on a detach while suspended, take it off the queues
  before they are freed if virtnet_open() fails, and warn if the guest
  offloads can't be cleared (Sashiko).
v2: https://lore.kernel.org/netdev/20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com/
v1: https://lore.kernel.org/netdev/20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com/

Haishuang Yan (3):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume
  virtio_net: keep the XDP program across suspend

 drivers/net/virtio_net.c | 149 +++++++++++++++++++++++++++++++--------
 1 file changed, 121 insertions(+), 28 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.43.0



