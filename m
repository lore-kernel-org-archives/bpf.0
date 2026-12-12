Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084435;
	b=DXspeK0BxNnVO5adA++aejGlErifZskKVyKtqVjV3Cb84S400Vn3HsHsQrjrcCbDjuob
	 MxjGqMi5mdxYeEvCzWfmEn8nf6lDtVoPoWTtEnKYaBd0KMRKC52Zwr/rC3BaROpUuR+gR
	 QCip+mRcWvK4SVmKmp6m4ZpTSlTCts6b6MTgHQk8+s9yCjyjq4hZT/nG51wMBxavqfheW
	 75qpg2JejbEEQqnmxbMw03WfLE11B28mZMrJZpVCGbp+5UdPibsQ9yAovIoeq0YxxnB5h
	 oYsnsWPfkTBVvH9zfpWf/f1J5+irhGlvmXpkJmBjqa6AyqoNlwJ0UPsoMDFzprLqlcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084435;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y1yqWi1qIHwh5t4jXBmuwyj41l3B7pn7oUqQ+oHPs4w=;
	b=nUqwe8sH+Hg/ZsyW7AAT5b3tjy+uzLwm9MKlAkDv2gCR2E3btxAh5PgIjfJn/2W1q4fe
	 VIXp3ozPu1JuBYbw54Hr48gF8PQqyH/3HEbwirVnAY/8eAiQnoSbtKgwAqaO/VsYBCX1D
	 rCrjhgO7dQcQ9H9g0RIjeHCdZQlsjhqkflOarn9PEJKmmsthrhy51GbaC+O4RTw+wVtYk
	 9EIMxmQvdfehR/zmOilEvWDRR/YY8kU2duR9yHmyUJH5SxHEy/6NcvBrwMJcrS157b2Hh
	 O8itiV4bpxGJW8qPQQ/tj0aRIkOpA0T9C6OF+qrx37iHEmN1yvWO32dF0VD8IWuQciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ohypJR99;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CA83606A688;
	Sat, 12 Dec 2026 14:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA83606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ohypJR99
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ohypJR99yGlSPqVAfOTBmk2LbY6bpGuETnUm6zUQ5KbxhJB37xOCDYfVMzHuhql7BKgkP2bzv6bMc
	 8xV9SvZYUiOB7SEHTpp2DCZplrI2NDZIO4B3jQ0U1QAhsX0fKOVq2jhElvEPwQObIBflRPWR8+fTPM
	 2bKiiTOPDLPMykXY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b1d54ff938-29dba;
	Sat, 12 Dec 2026 22:06:55 +0800 (CST)
X-RM-TRANSID:2ee26b1d54ff938-29dba
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1d54f1c17-de710;
	Sat, 12 Dec 2026 22:06:55 +0800 (CST)
X-RM-TRANSID:2ee96b1d54f1c17-de710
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
Subject: [PATCH net v2 0/3] virtio_net: restore the receive filters and XDP on resume
Date: Sat, 12 Dec 2026 06:06:38 -0800
Message-ID: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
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

Tested with s2idle on arm64 (TCG) and with S3 and hibernation on x86
(KVM), KASAN and lockdep on. Unicast ARP replies after resume, the same
in all three:

                            before   after
  new MAC, untagged          0/5      5/5
  default MAC, VLAN 100      0/5      5/5
  new MAC, VLAN 100          0/5      5/5

With vhost-net the device state is lost too, but packets bypass QEMU's
filter, so none are dropped. The virtio_net selftest passes.

Patch 3, same setups: with an XDP_DROP program attached, ping (arm64)
or ARP (x86) gets 0/5 replies before suspend and 5/5 after resume
without the patch; with it, still 0/5.

The issues were found with the help of an AI coding assistant.

v2:
- patch 1: drop the new comment (Eugenio), add Acked-by
- patch 2: use vlan_get_rx_ctag_filter_info() after attaching the
  device under RTNL instead of vlan_for_each(), so 802.1ad VIDs are not
  added, errors are reported, and a VLAN deleted right after resume is
  removed from the device (Sashiko). Acked-by dropped, as the code
  changed.
- add patch 3 (XDP)
v1: https://lore.kernel.org/netdev/20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com/




Haishuang Yan (3):
  virtio_net: restore the MAC address on resume
  virtio_net: restore the VLAN filter table on resume
  virtio_net: keep the XDP program across suspend

 drivers/net/virtio_net.c | 104 +++++++++++++++++++++++++++++----------
 1 file changed, 79 insertions(+), 25 deletions(-)


base-commit: acd9eeed81f734009a5ef96724962f300a8ec525
-- 
2.43.0



