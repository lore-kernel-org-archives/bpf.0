Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087773;
	b=H/if5SS99lCihGFGLXA3NZUf53c2J03Atp3H3M8YyEQw59LuEemVMDnsR0JP2LmBUaOT
	 EPgNq5QKUbfesHVTzsihu2PvkEZzDm0XFBff0A2o5d7lOWXDcC+7XuuahIqV54i+NvPrO
	 il6zbYLlmu/oUjUOpQWbGdqbVDM2fL/51dL6GDc5S14gYWzTTB8WsZ7YgOZPY2EN/rGVX
	 CdLKimPLBykoJmI4c89FeEoOc1G3rbUv12trDEDaOYf0FV7O+cbd3E+Ip6rKVe7d+cBZu
	 lettQqQcJ0Itup5Yu69quPflw2zQmuiutWVbubQ33Uvryot+rd+u2HZFMB1nBOrJ4sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087773;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=seNpPeCTlTWvNc9XH76LCSBaW3Q3wws3DcPGNzUNo38=;
	b=DfP89MRER1aNb7iNLLJnKs5OI+DqwForm+44Ay7W1PV/59DbmmMPeMdhrNPdn24zOgsA
	 xIkwygXcwkFdXL0Mo5j7s+yRUbq5kUsQup5J7YOpbajSLw62kXlQv+6tkylsX9GYJD1NB
	 0sSNrVQM/jlAkVtV4ma77j3xANQ9xnGGbAioQXReOr9WbKriS+xcZpWlBeRzKzL2TTTzY
	 GonFdHBN2O5iXeK0PAmOGrrEWVzDCj7LkLhrWaQhr579mx7eVV4sXQTCUa2aI9MJYqs3e
	 fdiow7ymdq+RV5LsqL76RRipZUCkKKWevcBm/YVXLd2o+Oek1Q4l3kigVSW/2/33YlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=OcBbVSqg;
	arc=none smtp.remote-ip=173.37.86.79
Received: from rcdn-iport-8.cisco.com (rcdn-iport-8.cisco.com [173.37.86.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1D8606A6B7;
	Tue,  1 Dec 2026 01:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1D8606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=OcBbVSqg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2782; q=dns/txt;
  s=iport01; t=1796087772; x=1797297372;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=seNpPeCTlTWvNc9XH76LCSBaW3Q3wws3DcPGNzUNo38=;
  b=OcBbVSqgVPA+ektEncVf6krJikD3YrIs+Qy9cH9qZgzjCgSrU1sKGHAy
   YQHDQ5sFDT7oR5y+4XYQ5QIHCi+VkzaoPLxIIPWzrbTbdOHP2nXiHFHDF
   Z7qmpITf2xZHE2wEuQcKOwzBpxC7CFsUyEomCBv3njGaXfU57bXF/ZFMY
   pd5lj2LannSkOSxvMeMGMSCgR/eGSixZyyaWnomiFeVeOIMk4cox64XDY
   8eMVLdQLAx3lpbprmi81HWPyYglCddUSZQYUzFVfYFSXXejppHMRnGvpA
   Qn17HTSErVxih+okXXKHxGbB9gmxZZpY8lNJXnAt7Dh+icYsS4e7biC4G
   Q==;
X-CSE-ConnectionGUID: BU+Gzkc2R3eT94fdoMNn/g==
X-CSE-MsgGUID: B7+bQI3GSiqRFqWyTlCvTQ==
X-IPAS-Result: =?us-ascii?q?A0BFAgC6Hg5r/5D/Ja1aglmCV4FVQ0mEV49TgiGeLIF+D?=
 =?us-ascii?q?wEBAQ9RBAEBhQUCjiMCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4ThlyQEwIBAyMEUhAlAiYCAkYQGYMCgnUDuhx6fzOBAYR+2UuBaAELF?=
 =?us-ascii?q?AGBCi6FdIJuAYFxhAmEficbgUlEhH+FEIMPgmoEgxwSmSYJP4ECHANZLAFVE?=
 =?us-ascii?q?w0KCwcFY4EFAzUSKhVuMh2BIzsXL1gbBgWBHIEHBBOBEoEDW4ErJl0BIYEGg?=
 =?us-ascii?q?XYCglGCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAA?=
 =?us-ascii?q?h8IAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQtuGA1IESw3FRkEPQFuB?=
 =?us-ascii?q?5Q0gi1xgQQLgUtIMWGWFQFJjV1roRGEK4FooBABMpdqkwmZCKlGgWg8gVkzG?=
 =?us-ascii?q?ggbFYMiUxkPji4WHNIfJjI9AgcCBw4DC5NmAQE?=
IronPort-Data: A9a23:06dWVK9p1he8yGj7DqnaDrUDv36TJUtcMsCJ2f8bNWPcYEJGY0x3m
 GUbDTiPa//eZmXweo1wO9jloRgFupLdnNRkTlNvpHpEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mtyyHjEAX9gWAtazlMs/jrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kcAM436OV8W1sV+
 MBJdD4BaTWlgaW5lefTpulE3qzPLeHxN48Z/3UlxjbDALN+HtbIQr7B4plT2zJYasJmRKmFI
 ZFGL2AyMVKZP0En1lQ/UPrSmM+zj2X+aD1bqHqepLE85C7YywkZPL3FbYaOIILSG58E9qqej
 kiZvG7AI0o1D92G8xSczWOQgsTRoRquDer+E5X9rJaGmma7ymUNBRg+WVKlrPy9jUCiHdRSN
 yQ84SYghaY18U2gTtTjGRi1yFaGuR4aHdRZCPEz4gyLxoLb5g+YAi4PSTspQNkvv847R3ok1
 12Am9DuGidssZWUT26Q8vGfqjbaES0cImkffmkHRBEB+MLkpqkyiA7CSpBoF6vdptH8HzD9x
 xiLqyczjq8Zit5N0ainlXjOmC6EpZXTSAMxoALNUQqN4w9kYYe3apCA6lXB6/tEaoGDQTGpv
 HEbmOCd4foIAJXLkzaCKM0NG6us/N6GPSfajFopGIMunxyu5nSqVYNd+jdzIAFuKMlsUSTpf
 UbTkQBc/pleOD2td6AfS4u3B94n0uvmGMjpW+78asdIZN56dGev5ChkaEiR93rgnEgljec0P
 pLzWcy0A14EBql9ijm7XeEQ1fks3C9W7WfSQ43riheqy7yTYFaLRrofdliDdOY06OWDugq92
 9JeMdaajhZEXenwfiTM7aYNIl0Qa3s2H5b7r4pQbOHrCgxrBG0sFdfPzr47PY9ohaJYkqHP5
 H7VZ6ND4ED0iXuCLUCBbWpuLeuwG51+tnk8eycrOD5ExkQeXGpm149HH7NfQFXt3LYLISJcJ
 xXdR/i9Pw==
IronPort-HdrOrdr: A9a23:meL4k62UPE/LmVdw7vpz4QqjBJQkLtp133Aq2lEZdPWaSL39qy
 nIppUmPH7P5gr5N0tMpTntAsO9qDbnhPxICOoqUotKIjOHhILAFugLhrcKgQeQeBEWndQw6U
 4PSdkaNDSJNykcse/KpC+lDt0n3N6LtIqshevY0jNRaDsCUdAH0++8YTzranGfg2J9dOMEKK
 Y=
X-Talos-CUID: 9a23:dgCrJG30XkImFchSgRJWtLxfMP1mXW/exy3qeEKEWDpnRLqwb1nX9/Yx
X-Talos-MUID: 9a23:FqawVgS/nA9g54cZRXTG23JoDeYzzJ+vEXojiKoXh82vKxBJbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="543260629"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:11 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 327B9180004BE;
	Tue,  1 Dec 2026 01:16:10 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:31 -0800
Subject: [PATCH RFC net-next 07/12] net: enic: publish partial receive
 descriptor batches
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
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-7-3be5458c9118@cisco.com>
References: <20261130-enic-xdp-rfc-p1-20261130-v1-0-3be5458c9118@cisco.com>
In-Reply-To: <20261130-enic-xdp-rfc-p1-20261130-v1-0-3be5458c9118@cisco.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Magnus Karlsson <magnus.karlsson@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Satish Kharat <satishkh@cisco.com>, 
 Hyong Youb Kim <hyonkim@cisco.com>
X-Mailer: b4 0.15.2
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-07.cisco.com

The receive queue only advanced posted_index at a 16-descriptor
boundary. If refill ran out of buffers before that boundary, the
descriptors already filled in this pass could remain invisible to the
device, including on the admin receive queue.

Publish a nonempty partial tail after each refill attempt, on success
or failure. Preserve the existing full-batch write in vnic_rq_post()
and order descriptor contents before advancing posted_index.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic_admin.c |  8 +++++---
 drivers/net/ethernet/cisco/enic/vnic_rq.h    | 21 ++++++++++++++++++---
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic_admin.c b/drivers/net/ethernet/cisco/enic/enic_admin.c
index d4f3f58a0ec2..3ffd59bbc051 100644
--- a/drivers/net/ethernet/cisco/enic/enic_admin.c
+++ b/drivers/net/ethernet/cisco/enic/enic_admin.c
@@ -88,15 +88,17 @@ static int enic_admin_rq_post_one(struct enic *enic, gfp_t gfp)
 static int enic_admin_rq_fill(struct enic *enic, gfp_t gfp)
 {
 	struct vnic_rq *rq = &enic->admin_rq;
-	int err;
+	struct vnic_rq_buf *first = rq->to_use;
+	int err = 0;
 
 	while (vnic_rq_desc_avail(rq) > 0) {
 		err = enic_admin_rq_post_one(enic, gfp);
 		if (err)
-			return err;
+			break;
 	}
 
-	return 0;
+	vnic_rq_publish_tail(rq, first);
+	return err;
 }
 
 static void enic_admin_rq_drain(struct enic *enic)
diff --git a/drivers/net/ethernet/cisco/enic/vnic_rq.h b/drivers/net/ethernet/cisco/enic/vnic_rq.h
index 9fc2090eac44..6c347599d233 100644
--- a/drivers/net/ethernet/cisco/enic/vnic_rq.h
+++ b/drivers/net/ethernet/cisco/enic/vnic_rq.h
@@ -140,6 +140,19 @@ static inline void vnic_rq_post(struct vnic_rq *rq,
 	}
 }
 
+static inline void vnic_rq_publish_tail(struct vnic_rq *rq,
+					struct vnic_rq_buf *first)
+{
+	/* A full batch was already published by vnic_rq_post(). */
+	if (rq->to_use == first ||
+	    !(rq->to_use->index & VNIC_RQ_RETURN_RATE))
+		return;
+
+	/* Make descriptor contents visible before advancing the device index. */
+	wmb();
+	iowrite32(rq->to_use->index, &rq->ctrl->posted_index);
+}
+
 static inline void vnic_rq_return_descs(struct vnic_rq *rq, unsigned int count)
 {
 	rq->ring.desc_avail += count;
@@ -181,16 +194,18 @@ static inline void vnic_rq_service(struct vnic_rq *rq,
 static inline int vnic_rq_fill(struct vnic_rq *rq,
 	int (*buf_fill)(struct vnic_rq *rq))
 {
-	int err;
+	struct vnic_rq_buf *first = rq->to_use;
+	int err = 0;
 
 	while (vnic_rq_desc_avail(rq) > 0) {
 
 		err = (*buf_fill)(rq);
 		if (err)
-			return err;
+			break;
 	}
 
-	return 0;
+	vnic_rq_publish_tail(rq, first);
+	return err;
 }
 
 void vnic_rq_free(struct vnic_rq *rq);

-- 
2.43.0

