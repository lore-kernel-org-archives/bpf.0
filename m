Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043432;
	b=vAXvkfhXar2sifgUnG4bsd3yjGRQlIknfpEbTBbIGWvmbt/y6qTIZLKxpGzM3ySyvrVV
	 7ApEt+x4+nGRXEkWdhuESH8X28bGzdmTxUWB/Kr3oZteS3DMd7q7zMTv0MCcHS6fEUJNu
	 iu1JIkBuHQyqqIBSsj2EehHIXPPbv9Z1laZmm/ZqwknmYAyPV+oDKjuOW2iUOopcopESq
	 hZMaUo6a/N3gxlPjMDx5gxVAs8gdilZXZeEFtoxmsKZERUcMdPAcGwJ3gcMpq5tsrgOMy
	 LQwRpoCrWNEEYkeq21EuxBPKXxnKbUySWVdGa18qg0Nh4xVBI129R4UkWqlT8OYfv+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043432;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Amd4BzwrJSzV+NUYrh0kHRa99CuIZbAlGfPwVkzvQWE=;
	b=gO3yk0U5qGPEiE5gzagu9BxgAde4LWrjPI294vmRsCGLO8rpsUmt7HOF7hL4xzOplxfq
	 zLY61YPKpHHeVWW/ATQHUcWS8kM4taW0WW8Z/DdNDPvkhHMiBYOIVp5QcuqVc7Q91Rhhy
	 /DnmHMAM0dXuWs9ZhCOEXGlAopl7TPM9eQtCWF9BV2v/ThuzyZWDK9i1sTB+hIvPW31k3
	 q5l2c1GWdcegmyyXbnBxOQutmjvy9pVPOKHBhgj2nZvT1q+YtOi2pMSuJ5BmnCVMgOU5K
	 EF8/zGvEKHv6o1cDPesoEqmXsmCxjh3AgSYZV1WURwsKVa0VN4AjS6xqWplbYC8t1rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia-bell-labs.com;
	spf=fail smtp.mailfrom=nokia-bell-labs.com;
	dkim=pass header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=hS+Kw5I7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.52
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010052.outbound.protection.outlook.com [52.101.69.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FC2606A687;
	Mon, 30 Nov 2026 12:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FC2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=hS+Kw5I7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S5VzKIQLCjXRynTBL2tZnMQqnK82rSMEdAnMonN98EV54wANXGdFiqtmjnJMmDMHq2+8LN9lyNrHdn43a8LGLPkvIyHSA809LJwbQwKeYWjhe34pqdOU3J3AGbGmp/bI/C1oJCMsPcnGzvXI8rdNprJ5VIy3K9o/Sbi0fYTbXV2FAnS8tBqvmopVe6aH3rAwooDLWpjPIaWVGQ8LDLVgiRMyejLiu5AS1J2rdt2/w+pWgaYVk/I4Gc3mOzXvlfXxwZ+OKxB/6XRwJt1FkkcyxHOSbFdtO2WyZLeQ3u3APk1UBgU469smK+rLqm7f/yDNCnfilPXHIQrn4R+lCFG6pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Amd4BzwrJSzV+NUYrh0kHRa99CuIZbAlGfPwVkzvQWE=;
 b=IgMgVforDff0BYMXnB1qCQbN2vG+8iXF6cwQIaNMWvKlf1E4o9P6BopgfpkQndo5/XUHGrdPQGP0oMtH6/N94/IsnmRCc3YDWj/fsW39BYGpi+LFXYPLtNC3BCWBF0nlW7DPb7sHtmEXWXK2B56LWyjCaXplSi/ZdI+ht/ugGr6CW7uVXtrd3XJ0UTGUoKu4KB26aoH5mhMAEwumfGdI4wnBrw2lm2POpnDydtQ/x+t8smfdDD5Lc9kFcwaGcDXruuFw7Byga9eN9JP63ygLvXahWhclsMRK4a6m39dEOpoMW38zsfKhH3fjl+/c4c3XGqeVBxNud8BluV2ZzFo89Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 131.228.2.29) smtp.rcpttodomain=apple.com smtp.mailfrom=nokia-bell-labs.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nokia-bell-labs.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia-bell-labs.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Amd4BzwrJSzV+NUYrh0kHRa99CuIZbAlGfPwVkzvQWE=;
 b=hS+Kw5I79agNnERAOUhWbVO/oTf2FtEubzSBe4t3drvwbyXpIQmMAm/4CZ4PhfuPtrHYAXR1gDS6Kyg/VPWgZS2QEIuOr1A0dOFOuu8LvGIxDf+6FFmr48ZFZ0tMr/zRQfovO3e5DYenxM8R2db1k10gH7fJPOnm0h1HmjdXRE/xqNexetABMBliMYMyQSiwWIweWNc2ZF95QAF0sIgYt8Mq9n5aZtn4mhPx9CFcLuWt43FYzcJ+Bf9PtHxnQ5oEGUgwnUdaqJ2nxO3LRN8GP10dEFAdy5ctOQK2hXYz3KXzB+1irON1fDb5QqMI1TvQAooPq3rTHfpJogEPqiO05A==
Received: from DUZP191CA0015.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:4f9::14)
 by GV4PR07MB10361.eurprd07.prod.outlook.com (2603:10a6:150:29d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:57:06 +0000
Received: from DU2PEPF00028D11.eurprd03.prod.outlook.com
 (2603:10a6:10:4f9:cafe::6f) by DUZP191CA0015.outlook.office365.com
 (2603:10a6:10:4f9::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 12:57:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 131.228.2.29) smtp.mailfrom=nokia-bell-labs.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=nokia-bell-labs.com;
Received-SPF: Pass (protection.outlook.com: domain of nokia-bell-labs.com
 designates 131.228.2.29 as permitted sender) receiver=protection.outlook.com;
 client-ip=131.228.2.29; helo=fihe3nok0735.emea.nsn-net.net; pr=C
Received: from fihe3nok0735.emea.nsn-net.net (131.228.2.29) by
 DU2PEPF00028D11.mail.protection.outlook.com (10.167.242.25) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 12:57:05 +0000
Received: from sarah.nbl.nsn-rdnet.net (sarah.nbl.nsn-rdnet.net [10.0.73.150])
	by fihe3nok0735.emea.nsn-net.net (Postfix) with ESMTP id 7284D21339;
	Mon, 30 Nov 2026 14:57:04 +0200 (EET)
From: chia-yu.chang@nokia-bell-labs.com
To: emil@etsalapatis.com,
	martin.lau@kernel.org,
	ast@kernel.org,
	kafai.wan@linux.dev,
	bpf@vger.kernel.org,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuniyu@google.com,
	ij@kernel.org,
	ncardwell@google.com,
	koen0607@gmail.com,
	g.white@cablelabs.com,
	ingemar.s.johansson@ericsson.com,
	mirja.kuehlewind@ericsson.com,
	cheshire@apple.com,
	rs.ietf@gmx.at,
	Jason_Livingood@comcast.com,
	vidhi_goel@apple.com,
	Mike_Rudolph@comcast.com,
	Jeff_Howe@comcast.com,
	srichard@netapp.com
Cc: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
Subject: [PATCH net-next v5 4/4] tcp: add MSS ceiling callback for congestion control
Date: Mon, 30 Nov 2026 13:56:58 +0100
Message-Id: <20261130125658.20292-5-chia-yu.chang@nokia-bell-labs.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130125658.20292-1-chia-yu.chang@nokia-bell-labs.com>
References: <20261130125658.20292-1-chia-yu.chang@nokia-bell-labs.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D11:EE_|GV4PR07MB10361:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 943ad651-d57b-4eea-b6cc-08df4ee16fc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|921020|10067099003|56012099006|5023799004|11063799006|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102130727099003|261102123227099003|22082099003|18002099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	RNJysYc/zre1GBRsaYw1mL2JDZV6AD9kaYOnmc0PuRhfCyo8iY2jknV8kD7V/Y6gz1jtK+60aREch8ic6tKotSUolz6qkn2k8rzwG0953Bm0EJKCWEky07arBDCQSmSJfpAIkerD4yUqK/mw+m8jRGynNVl1r0BMXRh9a6Wd/6Z8vmL881F/coC5v3TcvuYcQrKkCzZAYUAo3MeN8OTnDXP7+V8spCjW28nmh2l3VCM1uNi3w2JDH4cApdQLJAjpAZ3che7/iOsnD76MVSVhLocIpuvRzB1JgAcThXtCbChe1KS3QdB+4N1Qyv3/SqNhc3IkTuOwjnXbjoy5J+Y7OWZxkA9YGXREMk3ehBCbL0aNTRaXl4GTX3OLPPP2m7mwjrQiZ8tfWw5tVLnHMqpCQrmdoJAqTgbk+qdaCwpVXmAywfFr/nKuV5AKXN9jXQ+e6WZCqTqcgO/JwQUCTJj4uaKpvHK138E5+ePqijipOGInXCzXqXkIbWhfFi075Z9cCo5k+LLkT4kgy7rhXcd2JH/TIZsBLTviRiAIKXN+t4jt29GeSOeOdNinIhU8Z1Nx9G4NNkSmzDITHqQqr7lhqj477ycZX7vIOR0vIU4ELGhT6xLiGCgfjLs/lfDLsgiQEbEbUoDJ9iu5t6ruoGSAxmJndWwkrNR8edMkNd9o4RGiPK/ZKSmVBg5B4HBqinHVSY8rlUXDsW8/mNFBkC3TL0GDfxfxKZHPV/61QvXEAeGK9w+8N4Jg2TySmUcDH9e4
X-Forefront-Antispam-Report:
	CIP:131.228.2.29;CTRY:FI;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:fihe3nok0735.emea.nsn-net.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(921020)(10067099003)(56012099006)(5023799004)(11063799006)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102130727099003)(261102123227099003)(22082099003)(18002099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8H4iWI1pTsliBdCC1zxZcEBn6kd2rycWdmlANIvM0f3jx/8qRRk7nt1viH2cY3mcZDriuI2G2nePSkHeAys0aR9JNNqTtGuMzJyOYUghNkPtax1mZ30hPkcjgCX8crZkcdzMXbskGFGVsksafmw4k7uLTitcdyH4MOr/B4z7+z2bqS6vzrwxPIEkrbi6IXNUEMHGjmBN8mQw8T4tadMbbBZVQaKbgtwpg224zWfHnxmXmFEkad0Sm2Er4kr1vJ1XdSn56PPwngC97wJiy4y2TPBqraF1Ho5afp49VczWfRY4TDZDaN59MuHFvzY/d1Wmls9AEyfb2MH9KW6jCQiIWZFrTV3c8JHwyl+KA55af7XTfpweRrTZSfvvIg4woTxp7qH1ZlnKava1uslR2Klq7PLbJMTlK9bp34STjx0XUzBtKJugsPBzLtxL1O9LItLM
X-OriginatorOrg: nokia-bell-labs.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:57:05.8661
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 943ad651-d57b-4eea-b6cc-08df4ee16fc6
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5d471751-9675-428d-917b-70f44f9630b0;Ip=[131.228.2.29];Helo=[fihe3nok0735.emea.nsn-net.net]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DU2PEPF00028D11.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR07MB10361

From: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>

Allow congestion control modules to provide an optional MSS ceiling
through the new mss_ceiling() callback. The callback returns an upper
bound for tp->mss_cache and therefore uses the same units and semantics
as mss_cache.

The TCP stack derives MSS from PMTU discovery and other existing
constraints, while congestion control may further reduce the effective
MSS when needed. The ceiling is applied during MSS calculation and
remains subject to existing PMTU updates and other TCP MSS constraints.

Add tcp_update_mss_ceiling() to allow congestion control modules to
request immediate recomputation of mss_cache after changing their MSS
ceiling. This will be used by upcoming congestion controls, e.g., TCP
Prague, that perform fine-grained rate control at very low rates
(e.g., sub-Mbps) to improve latency characteristics.

The motivation for this facility and its performance impact on low-rate
Prague traffic are in: https://dl.acm.org/doi/10.1145/3822163.3827934

Signed-off-by: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>

---
v5:
- Apply mss_ceiling() in tcp_sync_mss() instead of __tcp_mtu_to_mss()
- Only invoke mss_ceiling() after congestion control initialization
- Document mss_ceiling() callback semantics and update commit message
- Add tcp_update_mss_ceiling() helper to recompute mss_cache after
  congestion-control MSS ceiling updates
- Clamp excessively small MSS ceilings to the effective minimum send MSS
- Add BPF struct_ops support for mss_ceiling()

v3:
- Replace mss_cache_set_by_cca with mss_ceiling() callback
- Add tcp_update_mss() helper for immediate MSS recomputation
---
 include/net/tcp.h     |  7 +++++++
 net/ipv4/bpf_tcp_ca.c |  7 +++++++
 net/ipv4/tcp_output.c | 27 +++++++++++++++++++++++++++
 3 files changed, 41 insertions(+)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index 1cc3f60da8d6..01402ccad477 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -865,6 +865,7 @@ static inline void tcp_clear_xmit_timers(struct sock *sk)
 
 unsigned int tcp_sync_mss(struct sock *sk, u32 pmtu);
 unsigned int tcp_current_mss(struct sock *sk);
+unsigned int tcp_update_mss_ceiling(struct sock *sk);
 u32 tcp_clamp_probe0_to_user_timeout(const struct sock *sk, u32 when);
 
 u32 tcp_tso_autosize(const struct sock *sk, unsigned int mss_now,
@@ -1439,6 +1440,12 @@ struct tcp_congestion_ops {
 	/* returns the multiplier used in tcp_sndbuf_expand (optional) */
 	u32 (*sndbuf_expand)(struct sock *sk);
 
+	/*
+	 * Return the maximum value allowed for tp->mss_cache (optional)
+	 * The returned value uses the same units and semantics as mss_cache.
+	 */
+	u32 (*mss_ceiling)(struct sock *sk);
+
 /* control/slow paths put last */
 	/* get info for inet_diag (optional) */
 	size_t (*get_info)(struct sock *sk, u32 ext, int *attr,
diff --git a/net/ipv4/bpf_tcp_ca.c b/net/ipv4/bpf_tcp_ca.c
index 2a71dc81562f..b03cc9e9c064 100644
--- a/net/ipv4/bpf_tcp_ca.c
+++ b/net/ipv4/bpf_tcp_ca.c
@@ -195,6 +195,7 @@ BTF_ID_FLAGS(func, tcp_reno_undo_cwnd)
 BTF_ID_FLAGS(func, tcp_slow_start)
 BTF_ID_FLAGS(func, tcp_cong_avoid_ai)
 BTF_ID_FLAGS(func, tcp_tso_autosize)
+BTF_ID_FLAGS(func, tcp_update_mss_ceiling)
 BTF_KFUNCS_END(bpf_tcp_ca_check_kfunc_ids)
 
 static const struct btf_kfunc_id_set bpf_tcp_ca_kfunc_set = {
@@ -290,6 +291,11 @@ static u32 bpf_tcp_ca_tso_segs(struct sock *sk, u32 mss_now)
 	return 0;
 }
 
+static u32 bpf_tcp_ca_mss_ceiling(struct sock *sk)
+{
+	return 0;
+}
+
 static void bpf_tcp_ca_cong_control(struct sock *sk, u32 ack, int flag,
 				    const struct rate_sample *rs)
 {
@@ -322,6 +328,7 @@ static struct tcp_congestion_ops __bpf_ops_tcp_congestion_ops = {
 	.in_ack_event = bpf_tcp_ca_in_ack_event,
 	.pkts_acked = bpf_tcp_ca_pkts_acked,
 	.tso_segs = bpf_tcp_ca_tso_segs,
+	.mss_ceiling = bpf_tcp_ca_mss_ceiling,
 	.cong_control = bpf_tcp_ca_cong_control,
 	.undo_cwnd = bpf_tcp_ca_undo_cwnd,
 	.sndbuf_expand = bpf_tcp_ca_sndbuf_expand,
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 7b694479095e..96ed9ba7abe6 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -2147,6 +2147,21 @@ unsigned int tcp_sync_mss(struct sock *sk, u32 pmtu)
 	mss_now = tcp_mtu_to_mss(sk, pmtu);
 	mss_now = tcp_bound_to_half_wnd(tp, mss_now);
 
+	/*
+	 * Apply an optional MSS ceiling requested by the congestion control
+	 * module. Values below the effective minimum send MSS are clamped.
+	 */
+	if (icsk->icsk_ca_initialized && icsk->icsk_ca_ops->mss_ceiling) {
+		u32 mss_ceiling = icsk->icsk_ca_ops->mss_ceiling(sk);
+
+		if (mss_ceiling && mss_ceiling < mss_now) {
+			u32 min_snd_mss = READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_min_snd_mss) -
+					  (tcp_sk(sk)->tcp_header_len - sizeof(struct tcphdr));
+
+			mss_now = max(mss_ceiling, min_snd_mss);
+		}
+	}
+
 	/* And store cached results */
 	icsk->icsk_pmtu_cookie = pmtu;
 	if (icsk->icsk_mtup.enabled)
@@ -2190,6 +2205,18 @@ unsigned int tcp_current_mss(struct sock *sk)
 	return mss_now;
 }
 
+__bpf_kfunc unsigned int tcp_update_mss_ceiling(struct sock *sk)
+{
+	struct inet_connection_sock *icsk = inet_csk(sk);
+
+	if (icsk->icsk_ca_initialized &&
+	    icsk->icsk_ca_ops->mss_ceiling &&
+	    icsk->icsk_pmtu_cookie)
+		return tcp_sync_mss(sk, icsk->icsk_pmtu_cookie);
+	return tcp_sk(sk)->mss_cache;
+}
+EXPORT_SYMBOL_GPL(tcp_update_mss_ceiling);
+
 /* RFC2861, slow part. Adjust cwnd, after it was not full during one rto.
  * As additional protections, we do not touch cwnd in retransmission phases,
  * and if application hit its sndbuf limit recently.
-- 
2.34.1

