Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756777;
	b=qH26bV7ahQD362AzSOvfk0wwdXmdkR3I8bR7/vmv6hwoG04pcaIG1fkMndTt2e6y1yA4
	 TDF30WopL6QvcsUxmsL6rRkELIrtOrrM6KEKYcQk2ND252JxfAyze8yg8CiN71PMPFIUC
	 KPF8chh+0GD3i97GIWHGU9NGGynHWQ4C8JO2GLHJqkT2yfZ4pb+e2wOQvwjaaBrDKNPu5
	 7+NM/mot5aNGyxRzqCCBWa4Y+FV8NF58PPlU4wQRFAyZJ9bCCQ03Jqwf+7Y07GooD16ot
	 jn/uiqrH/me2WR0Mep4II5Wi16/Ovvk+2VfDMDGNAut/sETW4xZf8p/YEiDiOG0lPWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756777;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xifnkUi5b/pmYwWU4i+SKRXlHIvaUjdDfcrp1xdo6jw=;
	b=Of/iT/WEKHBLpzaRAk8V5aofP+st79L9XAaLJ9dGF7LcPaCIX39bYF/VMu6Q7/Ih8wke
	 2tbkVE4JrhejX0pxhylDs5e+8bJn598H0SdR+YLd7zgGpsH9Yp820fasLNULyvjknoyBP
	 IT45wHARl47DRlPmweM4/YL53xgURAwZUjyr+r5rxjDbYyxbO4Qy7sgFWDKzqTaNi/bxZ
	 3AUCvP+zask+d8aM4xAmwDsa36xrixLbAT3HGprpeVd1boY+Zp0FXhYbrzR/PIkOR3qon
	 iVJkmiqHyxdo+pbGPfIk048IizNdx5A7waQPbArOyKlidrpuE4HKNjurmK/wL5R2+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=j0yHUw9W;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04729606A33A;
	Tue,  8 Dec 2026 19:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04729606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=j0yHUw9W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1796756742;
	bh=xifnkUi5b/pmYwWU4i+SKRXlHIvaUjdDfcrp1xdo6jw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j0yHUw9WyKp+cUp/m3Xfq/BQ/N7pKA8Y0JLH9FAgDmZmEpp5+jtyTCYQmGiT3Yske
	 CnTNg7tDRnnvLmbJYR8mWyFFzoTQZpCLwUbFfpk0/HsYjQRo7U7tvOmUXhucodL3xx
	 EvsYFuEpjNqvGnvFAJpPyjAPd5QNhebZjNh073Uc=
Received: from simon-Latitude-5450.fritz.box ([129.217.186.243])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.2/8.19.0.2) with ESMTPSA id 6B8J5awo012048
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 20:05:41 +0100 (CET)
From: Simon Schippers <simon.schippers@tu-dortmund.de>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
        rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
        daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
        sdf@fomichev.me, j.koeppeler@tu-berlin.de,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        bpf@vger.kernel.org, Simon Schippers <simon.schippers@tu-dortmund.de>
Subject: [PATCH net-next v8 2/4] net: add dev->bql flag to allow BQL sysfs for IFF_NO_QUEUE/lltx devices
Date: Tue,  8 Dec 2026 20:05:29 +0100
Message-ID: <20261208190531.72492-3-simon.schippers@tu-dortmund.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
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

From: Jesper Dangaard Brouer <hawk@kernel.org>

Virtual devices with IFF_NO_QUEUE or lltx are excluded from BQL sysfs
by netdev_uses_bql(), since they traditionally lack real hardware
queues. However, some virtual devices like veth implement a real
ptr_ring FIFO with NAPI processing and benefit from BQL to limit
in-flight data and reduce latency.

Add a per-device 'bql' bitfield boolean in the priv_flags_slow section
of struct net_device. When set, it overrides the IFF_NO_QUEUE/lltx
exclusion and exposes BQL sysfs entries (/sys/class/net/<dev>/queues/
tx-<n>/byte_queue_limits/). The flag is still gated on CONFIG_BQL.

This allows drivers that use BQL despite being IFF_NO_QUEUE or lltx to
opt in to sysfs visibility for monitoring and debugging.

Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
Tested-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
Signed-off-by: Simon Schippers <simon.schippers@tu-dortmund.de>
---
 Documentation/networking/net_cachelines/net_device.rst | 1 +
 include/linux/netdevice.h                              | 2 ++
 net/core/net-sysfs.c                                   | 8 +++++++-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/networking/net_cachelines/net_device.rst b/Documentation/networking/net_cachelines/net_device.rst
index 7620d3fcb8dce..f11a78d95e326 100644
--- a/Documentation/networking/net_cachelines/net_device.rst
+++ b/Documentation/networking/net_cachelines/net_device.rst
@@ -170,6 +170,7 @@ unsigned_long:1                     change_proto_down
 unsigned_long:1                     netns_immutable
 unsigned_long:1                     fcoe_mtu
 unsigned_long:1                     xdp_from_upper
+unsigned_long:1                     bql                                                                 netdev_uses_bql(net-sysfs.c)
 struct list_head                    net_notifier_list
 struct macsec_ops*                  macsec_ops
 struct udp_tunnel_nic_info*         udp_tunnel_nic_info
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 694b6d29f6807..d59ed08e89891 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -2110,6 +2110,7 @@ enum netdev_reg_state {
  *	@change_proto_down: device supports setting carrier via IFLA_PROTO_DOWN
  *	@netns_immutable: interface can't change network namespaces
  *	@fcoe_mtu:	device supports maximum FCoE MTU, 2158 bytes
+ *	@bql:		expose BQL sysfs although the device is IFF_NO_QUEUE or lltx
  *
  *	@net_notifier_list:	List of per-net netdev notifier block
  *				that follow this device when it is moved
@@ -2537,6 +2538,7 @@ struct net_device {
 	 *	upper and can't be replaced or removed through this device.
 	 */
 	unsigned long		xdp_from_upper:1;
+	unsigned long		bql:1;
 
 	struct list_head	net_notifier_list;
 
diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
index 5c0402389c6d1..33561b46b592c 100644
--- a/net/core/net-sysfs.c
+++ b/net/core/net-sysfs.c
@@ -1977,10 +1977,16 @@ static const struct kobj_type netdev_queue_ktype = {
 
 static bool netdev_uses_bql(const struct net_device *dev)
 {
+	if (!IS_ENABLED(CONFIG_BQL))
+		return false;
+
+	if (dev->bql)
+		return true;
+
 	if (dev->lltx || (dev->priv_flags & IFF_NO_QUEUE))
 		return false;
 
-	return IS_ENABLED(CONFIG_BQL);
+	return true;
 }
 
 static int netdev_queue_add_kobject(struct net_device *dev, int index)
-- 
2.43.0

