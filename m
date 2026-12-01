Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087770;
	b=kzvuDCVgTOW2Z4nUEhjEdcoTowr2ZbDEITX7N+d/ZWegyRIX5ln7lngVTzYJUmw/GdUc
	 qmLGVPfiqkiAp2t7G9+dPTqZ/YqMs1OkQ2m9dkTFHGzty/Rmi9GfTrsZQ5WRi6Q28PUj3
	 fYtPzndk14T2dUOcgxZyg0mrA02F+TWUWFJMpj0tv/Q7k6rmrwzpfR7cP1mX3jyDhVN7B
	 QFPwMu3yuPYlCPb2EdpwEpNMHUPlLMKQeSDRqOEWlpwTzLJcDAVoUqhukHVponEDPWYc8
	 tZhTCaCf+VTKMJmNiqf3wGRpS5RdBs4YK5ShDy1qZmrxoutWckoMjCl/CwE4T/1e4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087770;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=KQoR5ZzXWBmAtmpS6/+55YdWWZqj0bnhLgaJBrETYMk=;
	b=tSewYCpN8fid1ov+XHnsuJ1ZhsAQYE3mR/jlcDDapIsKxqL8X5m+ErFfIb2cV3pTDwGp
	 2pHa89XZrPgTOxmvVdotv86UMDGuJhB1okoi3NOJutSnYYiWvdTlAqaD/eR7AjgeJPzU7
	 wJpt72GyWY/R6mpAJ4r4cJ/9+YntfQoo5PejYx8TRn/Q2Cs9uHcqIcykVoHB7DyRZV+dD
	 PWFI6d5qf/9MGpMl95O4pmaAr7ZFW+0nEs3ZCTx+P9iL9T6LR3F9pXWvGFKXzvtDlhBjQ
	 gyHkLSjUI02DnD+ACjS5EWI8yievMp8A5JS6Q9V0uJ2Owm0Zwo/dea5s6tQ0tvHa89g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=PjuzRpuG;
	arc=none smtp.remote-ip=173.37.86.75
Received: from rcdn-iport-4.cisco.com (rcdn-iport-4.cisco.com [173.37.86.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756DE606A32A;
	Tue,  1 Dec 2026 01:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756DE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=PjuzRpuG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2589; q=dns/txt;
  s=iport01; t=1796087769; x=1797297369;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=KQoR5ZzXWBmAtmpS6/+55YdWWZqj0bnhLgaJBrETYMk=;
  b=PjuzRpuG/PXFc/ZOCq/S/NxG7kYOj9mWLe78bdZzlad958/NexUnCvhP
   30BrSVH6LQ2H8O7J9lO8/LHT1kMkwPtNOV/2R1xm4FseEWJn3JCut+E0B
   XxpbX5GvSfwhwB+cv3Tbt8uFxxlbdTOvnAIQjNJT8LTa/i7m0WoXhtevv
   08Kq8Wz45YbieXJdfM512EJdvWVuKUjziNQdk5zPien7QX9NyKqdB+L4I
   ndaJ08HVqbF/15Y8BDC8kynqlYJXC4m4PGJesAvtQMBSyiK/zTsxH28ot
   0SKnPcgOSAWCrq2X1MXGNZ1fHSNkbGQOPoyu+G23eTzsgcEtk4MVQenm1
   A==;
X-CSE-ConnectionGUID: K/BkmzjKQKOSjbz/P/PRCQ==
X-CSE-MsgGUID: ieHNSxQGQda8lM10Q+DVTg==
X-IPAS-Result: =?us-ascii?q?A0BFAgC6Hg5r/5D/Ja1aglmCV4FVQ0mEV49TgiGeLIF+D?=
 =?us-ascii?q?wEBAQ9RBAEBhQUCjiMCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4ThlyQEwIBAyMEUhAlAiYCAkYQEAmDAoJ1A7ocen8zgQGEftlLgWgBC?=
 =?us-ascii?q?xQBgQouhXSCbgGBcYQJhH4nG4FJRIEVg2qFEIMPgmoEgg2BDxKEdIMZkRkJP?=
 =?us-ascii?q?4ECHANZLAFVEw0KCwcFY4EFAzUSKhVuMh2BIzsXL1gbBgWBHIEHBBOBEoEDW?=
 =?us-ascii?q?4ErJl0BIYEGgXYCglGCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmP?=
 =?us-ascii?q?xUMZwgDGgVAAh8IAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQtuGA1IE?=
 =?us-ascii?q?Sw3FRkEPQFuB5Q0gx49PgkKgkUiPJJsAYMrAUmNXWuhEYQrgWigEAEyl2qTC?=
 =?us-ascii?q?ZkIqUaBaDyBWTMaCBsVgyJTGQ+OLhbSOyYyPwcCBw8Ck3EBAQ?=
IronPort-Data: A9a23:zDIjj6jcEDZ2qLILu5VwOOtTX161XxAKZh0ujC45NGQN5FlHY01je
 htvDW+EPP3cNGOjLdp1aouw/E8EuZfQyNFiTAc/ry1mHi5jpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeAULOZ82QsaDxNsvnb8EkHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqU7vcx0BHNM1
 sU7DwsPZALEv6WO+pmCH7wEasQLdKEHPasFsX1miDWcBvE8TNWbHOPB5MRT23E7gcUm8fT2P
 pVCL2EwKk6dPlsWZgt/5JEWxI9EglHkeiFZs1KWpYI84nPYy0p6172F3N/9J4HTGZsOxR/Az
 o7A12X0IjchJOWw8DaMonaJ37f23g/FZI1HQdVU8dYv2jV/3Fc7BBQIWF6TrfCnh0u6XNxDb
 UoZ5kIGtqQ83EKsS9j2XxCm5nuJ1jYeXNpWVeMz8x2EwKfS7y6WA2EFSnhKb9lOnMo/Tj0n1
 BmHntHgAT9or6aWSFqc8KuZqXW5Pi19BWoLaikZVk0G6sPnu5o0iDrOSMpuFOi+ididMT35x
 TGHqAA/gLoehNQB0LX9+13b6xqlvYThTQMv4AjTGGW/4WtRaYK4YoW65ETz7vtaKoudCF6bs
 xAsm8GB78gNAIuLmSjLR/8CdJmp4OyAKxXfjERpEp1n8C6ik1agYIpZyDJzPkFkNoADYzCBS
 FTTpApRzJxeJn2naelweY3ZI80swbLtCpfjW+zYY8RmZoV3ckmM/ElGfUea0mbsuFIhnaE2J
 dGQdsPEJXwCB4x5wzesAeQQy7kmwmY532y7bZT6yQm3lLmTfniYTZ8bP1aUKOM09qWJpEPS6
 dk3H8+LzQhPFe7lby3Z7YMIMXgUInUhQ5P7scpacqiEOAUOMGcsF/Pc35s/dIF/2adYjOHF+
 je6QEAw9bbkrWfMJQPPbjVob6niGM4g63k6Jicre12v3hDPfLqS0UvWTLNvFZFPyQCp5acco
 yUtEylYPslydw==
IronPort-HdrOrdr: A9a23:DzorbakDck4zPL5CWiSXScIqcnHpDfIK3DAbv31ZSRFFG/FwWf
 re+MjzsiWUtN9xYh8dcL+7VZVoLUm3yXcx2/hyAV7AZmbbURWTTL2KhLGKq1bd8m/Fh41gPM
 xbH5SWZueAaGSS9fyKhzWQIpIH3MSN9ryuiKP1yndgShwvVoRbhj0JbDpy1iZNNXF77V1TLu
 vk2vZ6
X-Talos-CUID: =?us-ascii?q?9a23=3ACMV5UWlT/eBZoFfqd2hjvmJwNfTXOV6a5nTVMU2?=
 =?us-ascii?q?bMEVOc7+fWxiov5teuPM7zg=3D=3D?=
X-Talos-MUID: 9a23:wwiNaQrCj7C73u3pr30ezzBvFOFT852BMUwEwZEj4pG9dgBOBzjI2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="551463310"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:03 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 04FE2180004AB;
	Tue,  1 Dec 2026 01:16:01 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:25 -0800
Subject: [PATCH RFC net-next 01/12] net: enic: bound skb TX rollback to
 current packet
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
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-1-3be5458c9118@cisco.com>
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

A DMA mapping failure must unwind only descriptors posted for the
current skb. The old loop stopped at an os_buf marker, but an
outstanding AF_XDP descriptor has no os_buf. Save the producer position
before posting and return to that boundary, restoring one credit per
descriptor. If xmit_more deferred an earlier skb, ring the surviving
producer position before leaving the error path.

Code inspection during shared-WQ AF_XDP work identified this rollback
boundary. A test-only failure after a non-EOP TSO descriptor
exercised rollback with an outstanding XSK descriptor on an E2
VIC 1137:0043 vNIC. With this fix, all 16,000 XSK frames completed
and arrived once, and a concurrent 1 GiB TCP transfer finished.
The test did not force a real DMA mapping failure, ring wrap, or
deferred xmit_more.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic_main.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
index dde9098357d1..f88ae4bd85be 100644
--- a/drivers/net/ethernet/cisco/enic/enic_main.c
+++ b/drivers/net/ethernet/cisco/enic/enic_main.c
@@ -825,6 +825,7 @@ static inline int enic_queue_wq_skb_encap(struct enic *enic, struct vnic_wq *wq,
 static inline int enic_queue_wq_skb(struct enic *enic,
 	struct vnic_wq *wq, struct sk_buff *skb)
 {
+	struct vnic_wq_buf *first = wq->to_use;
 	unsigned int mss = skb_shinfo(skb)->gso_size;
 	unsigned int vlan_tag = 0;
 	int vlan_tag_insert = 0;
@@ -857,16 +858,12 @@ static inline int enic_queue_wq_skb(struct enic *enic,
 	if (unlikely(err)) {
 		struct vnic_wq_buf *buf;
 
-		buf = wq->to_use->prev;
-		/* while not EOP of previous pkt && queue not empty.
-		 * For all non EOP bufs, os_buf is NULL.
-		 */
-		while (!buf->os_buf && (buf->next != wq->to_clean)) {
+		while (wq->to_use != first) {
+			buf = wq->to_use->prev;
 			enic_free_wq_buf(wq, buf);
 			wq->ring.desc_avail++;
-			buf = buf->prev;
+			wq->to_use = buf;
 		}
-		wq->to_use = buf->next;
 		dev_kfree_skb(skb);
 	}
 	return err;
@@ -917,8 +914,12 @@ static netdev_tx_t enic_hard_start_xmit(struct sk_buff *skb,
 		return NETDEV_TX_BUSY;
 	}
 
-	if (enic_queue_wq_skb(enic, wq, skb))
+	if (enic_queue_wq_skb(enic, wq, skb)) {
+		/* Do not strand an earlier skb deferred by xmit_more. */
+		if (wq->to_use != wq->to_clean)
+			vnic_wq_doorbell(wq);
 		goto error;
+	}
 
 	if (vnic_wq_desc_avail(wq) < MAX_SKB_FRAGS + ENIC_DESC_MAX_SPLITS) {
 		netif_tx_stop_queue(txq);

-- 
2.43.0

