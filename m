Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087770;
	b=fO9sOs+iaTsg+9WvNqf4fOqcIueLCjV9Wfutin5QnUDZw+xcV5Inl9Zf/Y+FEV3LUGDr
	 LdJ5rWv5mkLpurpRcapUnMau9SNTpsSXHPn8vknR60mmecEh8pWKnK3tvoQXdXEVIGVUL
	 FSgLOtzLBeM7Xl6dPgv5IeEj6viENX8LcvGntXVzqF4+gF3bEqyT3zBNB1sxJDljd9n9P
	 T9sgFeCX/t1W1UBLonpq6V3ZI17nONLrHcoSHTwh2v2cxOlSty3ftkxF7LTDLQ/WseB8G
	 s3FLGmA6kGZuBImFBQVe0dRdk7gT3AnTQd7Noa0EDnIU2EB5jdDHgxvB/Lnn5is9XRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087770;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=5MKuRoV3BbNzC3nltTbnRmpMvIARxixfyLJjZCdmw9k=;
	b=mZfmTEfQ6xu8pQ++R33+bqkhAZd2GOG+NRuFVuF+1ihjaHT7A7+d3M4cqpL/y6tHfN1A
	 teJ+JAEVal45dCvWhXNCdeyX1RT0KQLJIQYxxqCjQhgc4bDyIDVGSLQpQXvR4Yes1pXj0
	 BUJ4H4+rJ6Ed0P3yOJYCTBnc3gXusd/RzvwT7P/nu30d1y3CCP6ydiWRF3EcP7uVhl1bZ
	 WIl2/k3cJLAjrjac9rAmuHOlZXMkdFvud4ZbbO3RKC2xGSr5b/xBSZaHGnoRU289PuvTa
	 6NL5bneWf092LDPE76SFmQzagtCINmoOrpv84uzp9Rzbn31NSbxP7A5dx3oOCnZVb3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=ApdUzHrD;
	arc=none smtp.remote-ip=173.37.86.73
Received: from rcdn-iport-2.cisco.com (rcdn-iport-2.cisco.com [173.37.86.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168D2606A333;
	Tue,  1 Dec 2026 01:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168D2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=ApdUzHrD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2648; q=dns/txt;
  s=iport01; t=1796087770; x=1797297370;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=5MKuRoV3BbNzC3nltTbnRmpMvIARxixfyLJjZCdmw9k=;
  b=ApdUzHrDR9hIiIhFaHIdNsJwMQE95vC/jtagHh/6EbiRhkYF6EpokIHM
   +hdDGyrrdOAK92ekUJsHTd7w1M5zZHYDdfYCvzKluqMI3J32CmFeF3nqy
   aU7NiUtgDYugeo99sVoMn/tt51hJ/zCCE3UYjvbSQ0e7mDMWNtHDzJkus
   23g2qzurreCI1ngUdbYTUfoHHOeyVCMbKKMrhEQAt4pP7ngIiMItg4nYp
   dH6X954nGEewmhy8o693u6rI+Uliy/tUiAaGLvlAvjHHPi4Kqi6Qzaxp5
   a+qsCa9KWxJDDE121Y26AKRkVpqVvyv6iwy1tnyKrMcNZmR+Dus1vrNt6
   A==;
X-CSE-ConnectionGUID: k77sshsQRqSLsE5faK3PpQ==
X-CSE-MsgGUID: V+ZMrR9jQeqDKaKX03P2ig==
X-IPAS-Result: =?us-ascii?q?A0BDAgC6Hg5r/5D/Ja1aglmCV4FVQ0mEV49ToE2Bfg8BA?=
 =?us-ascii?q?QEPUQQBAYUFAo4jAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHB?=
 =?us-ascii?q?YEOE4ZckBMCAQMjVhAlAiYCAkYQGYMCgnUDuhx6gTKBAYR+2UuBaAELFAGBC?=
 =?us-ascii?q?i6FdIJuAYFxhAmEficbgUlEhH+FEIMPgmoEgxwSmSYJP4ECHANZLAFVEw0KC?=
 =?us-ascii?q?wcFY4EFAzUSKhVuMh2BIzsXL1gbBgWBHIEHBBOBEoEDW4ErJl0BIYEGgXYCg?=
 =?us-ascii?q?lGCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAAh8IA?=
 =?us-ascii?q?g0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQtuGA1IESw3FRkEPQFuB5Q0g?=
 =?us-ascii?q?iJ8gQQLghMxlnYBSY1da6ERhCuBaKAQATKEBJNmkwkumFqCWaZtgWg8gVkzG?=
 =?us-ascii?q?ggbFYMiUxkP4H8mMj0CBwIHDgMLk2YBAQ?=
IronPort-Data: A9a23:Fwz/2qsPekMSEJTqhAI3OCLdqefnVGleMUV32f8akzHdYApBsoF/q
 tZmKWnVbKzcN2vye4gnbtu+90MG6MeHmNMxQQVsqX8yFnxAgMeUXt7xwmUckM+xwmwvaGo9s
 q3yv/GZdJhcokf0/0nrb/656ykmiMlkf5KkYMbcICd9WAR4fykojBNnioYRj5Vh6TSDK1vlV
 eja/YuFZzdJ5xYuajhKsvvY8Es11BjPkGpwUmIWNKgjUGD2zxH5PLpHTYmtIn3xRJVjH+LSb
 47r0LGj82rFyAwmA9Wjn6yTWhVirmn6ZFXmZtJ+AsBOszAazsAA+v9T2Mk0NS+7vw60c+VZk
 72hg3AfpTABZcUgkMxFO/VR/roX0aduoNcrKlDn2SCfItGvn3bEm51T4E8K0YIw+bkoGnpO7
 sUiMQspdT3eieuVm4qjc7w57igjBJGD0II3oHpsy3TdSP0hW52GG/qM7t5D1zB2jcdLdRrcT
 5NGMnw0M1KaPkAJYwtLYH49tL/Aan3XaDREqUmVpqof6GnIxws327/oWDbQUoHRGpwFwR/J+
 Aoq+UzHQSM/LubOywOI616Pj8z/xXjDAoMdQejQGvlCxQf7KnYoIBEfS1a+ifWwlEO7X9VRN
 woS9zZGhbM++mSlSdz8VB21vjiBs3Y0Wd1QFas04RqRw6DZ5QqxCW0NTzoHY9sj3OczTDcr2
 13PkdLrDDhst6KOSnO197GIoDf0Mi8QRUcHbCACUBBD4ND5pJooiRTnT9B/HarzhdrwcRn8y
 jaLoSwWhrIcgMcR3aKru1bKn1qEr4PVZg04/APaWiSi9AwRTIOpeomh+1XHxfVNNoCUSh+Gp
 ndss8iX8+MmDpyXkiGJBuIXE9mB5/GfNSb0glN1GZQlsTO39BaLfp1a6Rl9KV1vP8JCfiXmC
 GfIuR5Y5LdQMWGsYKsxZJi+Y+wjy6T6GMumUP3IYtdQSpxscgnB9yEGTVaZ1W3rkWA2nK0/M
 IvdesGpZV4QEapP0jW7XaEe3KUtyyR4wnncLbj/zhK6wf+daWSTRLMtLlSDdKY64bmCrQGT9
 MxQX+OOyhNCQKj9eSTT/5IeNkwiM3c2H9b1ptZRe+rFJRBpcEknBuPdzK0JZYNoheJWm/3O8
 3X7XVVXoGcTnlXdIgmML3QmY7T1UNMn8jQwPDcnOhCj3H1LjZuT0ZrzvqAfJdEPnNGPB9YuJ
 xXZU61s2shydwk=
IronPort-HdrOrdr: A9a23:HjXoj64LjplpwuhOBAPXwO7XdLJyesId70hD6qm+c20wTiX+ra
 GTdZUguyMc5wx9ZJhNo7q90ey7MBHhHP1OjrX5Q43DYOCOggLBR72Kr7GSoAEIcBeTygcy79
 YET0EHMqyWMXFKyeDn/QK/D9EshPOD8KyumKPi6k0Fd3ANV0mlhD0Jcjpy1SZNNXB7OaY=
X-Talos-CUID: =?us-ascii?q?9a23=3Al+d28WoG01YSCdsYTbTsCjHmUcN6LWbGzGzpGVa?=
 =?us-ascii?q?DLX1EFbOcagSo4Joxxg=3D=3D?=
X-Talos-MUID: 9a23:NhOIrwmcimAu3QTCzTnkdnpcd/VN+Z7/CnkAiLklsuq0bXdIYTaS2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="537187196"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:07 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 18E2818000489;
	Tue,  1 Dec 2026 01:16:06 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:28 -0800
Subject: [PATCH RFC net-next 04/12] net: enic: expose per-queue XDP and
 AF_XDP counters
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
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-4-3be5458c9118@cisco.com>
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

Add receive action, AF_XDP fill, and AF_XDP transmit counters to the
existing ethtool per-queue statistics. The data paths added later in
this series update these counters.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h         | 15 +++++++++++++++
 drivers/net/ethernet/cisco/enic/enic_ethtool.c | 15 +++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index 1dc2be74f1cd..02fc3880a22b 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -200,6 +200,10 @@ struct enic_wq_stats {
 	u64 null_pkt;		/* skb length <= 0 */
 	u64 skb_linear_fail;	/* linearize failures */
 	u64 desc_full_awake;	/* TX ring full while queue awake */
+	u64 xsk_tx_pkts;
+	u64 xsk_tx_bytes;
+	u64 xsk_tx_no_room;
+	u64 xsk_tx_completed;
 };
 
 struct enic_rq_stats {
@@ -217,6 +221,17 @@ struct enic_rq_stats {
 	u64 no_skb;			/* out of skbs */
 	u64 desc_skip;			/* Rx pkt went into later buffer */
 	u64 pp_alloc_fail;		/* page pool alloc failure */
+	u64 xdp_pass;
+	u64 xdp_drop;
+	u64 xdp_tx;
+	u64 xdp_tx_drops;
+	u64 xdp_redirect;
+	u64 xdp_redirect_drops;
+	u64 xdp_aborted;
+	u64 xdp_invalid;
+	u64 xsk_rx_pkts;
+	u64 xsk_rx_bytes;
+	u64 xsk_fill_empty;
 };
 
 struct enic_wq {
diff --git a/drivers/net/ethernet/cisco/enic/enic_ethtool.c b/drivers/net/ethernet/cisco/enic/enic_ethtool.c
index 61541fb8db7b..ca1d9ae27d82 100644
--- a/drivers/net/ethernet/cisco/enic/enic_ethtool.c
+++ b/drivers/net/ethernet/cisco/enic/enic_ethtool.c
@@ -51,6 +51,17 @@ static const struct enic_stat enic_per_rq_stats[] = {
 	ENIC_PER_RQ_STAT(napi_repoll),
 	ENIC_PER_RQ_STAT(no_skb),
 	ENIC_PER_RQ_STAT(desc_skip),
+	ENIC_PER_RQ_STAT(xdp_pass),
+	ENIC_PER_RQ_STAT(xdp_drop),
+	ENIC_PER_RQ_STAT(xdp_tx),
+	ENIC_PER_RQ_STAT(xdp_tx_drops),
+	ENIC_PER_RQ_STAT(xdp_redirect),
+	ENIC_PER_RQ_STAT(xdp_redirect_drops),
+	ENIC_PER_RQ_STAT(xdp_aborted),
+	ENIC_PER_RQ_STAT(xdp_invalid),
+	ENIC_PER_RQ_STAT(xsk_rx_pkts),
+	ENIC_PER_RQ_STAT(xsk_rx_bytes),
+	ENIC_PER_RQ_STAT(xsk_fill_empty),
 };
 
 #define NUM_ENIC_PER_RQ_STATS   ARRAY_SIZE(enic_per_rq_stats)
@@ -64,6 +75,10 @@ static const struct enic_stat enic_per_wq_stats[] = {
 	ENIC_PER_WQ_STAT(null_pkt),
 	ENIC_PER_WQ_STAT(skb_linear_fail),
 	ENIC_PER_WQ_STAT(desc_full_awake),
+	ENIC_PER_WQ_STAT(xsk_tx_pkts),
+	ENIC_PER_WQ_STAT(xsk_tx_bytes),
+	ENIC_PER_WQ_STAT(xsk_tx_no_room),
+	ENIC_PER_WQ_STAT(xsk_tx_completed),
 };
 
 #define NUM_ENIC_PER_WQ_STATS   ARRAY_SIZE(enic_per_wq_stats)

-- 
2.43.0

