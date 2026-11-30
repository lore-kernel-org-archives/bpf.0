Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043430;
	b=dWYG3S8aWWI73earxCJiVB4DWNo5gIly6nfW+QZO8uzXU+ezqpyo/74VeWuBwGuqWdLQ
	 DYbc8/XbXCodTebYpJTHcc00C1nx+71vY6+bTplElNJvW8F00OD9cNRRba5GtY6nV9KZz
	 5KRjWwdJSpVHBx0x5j06yXlaNNP5VBVFpP1ZguN6hGPlTR4T1qa5b8O0LWWj3uwAn1mcU
	 Z5o+1oQdkP1JIt15zh8xG7jvWwAyC9QE7m90p4lnxgREWKAG3Zv4e5xGm4TMpPMvJmD1J
	 Ld4quD0JtmnFLO4WXIB/afI80KI8U8JnpPaCXPe3iLLJB+61Ig9f2RGlSGKrWEbxqqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043430;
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
	bh=uAJXtHFWxCKCtNnns1HRWKt3PUMwBy6ZbC7qqrCMfkM=;
	b=KatEOrrp2VeLfknzm6f55Rx+vyzXUkPbdSJ1ACJYQSRsr5a2Vnr/5ai0mdrGufLrS6tg
	 1KgODPyOpY6n4cSXRuRQfbEefGix9EBG7fcINcG1kL3tyIrz1oFGrJ9bCQvf8yxI1Ng8i
	 VB70kH/v6SkzHmUgPNol7UBEgaheSbD1hKDB64gt601rEYt4nAwnLB/a+5kL2psXNAr2j
	 O5CKIZtFHXtRBdlUf7ZfYAjgxJk41pOv0T/fHPkT6gBn1Nf/WlTW8iAeuo59k+cJIWLS6
	 bb1IwVdPXWsW3+st+NwOKv9juvxcDCq8YFBthUOSJlKYKU5Cow6CvXRh5z65gXeyIpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia-bell-labs.com;
	spf=fail smtp.mailfrom=nokia-bell-labs.com;
	dkim=pass header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=SFv8079r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.2
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011002.outbound.protection.outlook.com [40.107.130.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD884606A320;
	Mon, 30 Nov 2026 12:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD884606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=SFv8079r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WZwGrRclNXRoHyjGVHU8tXwlX8tRwnbgfaSYDe5wdv7Rt1wEF90ohbbwYexztdrFPQYc9rSwTyqDkXSfRD7Inpf7A4UxRiCnbBqiStDx8XJNA81Are4D6CxuwM3zuFdj6PCElmD3BHEoQ04GJ3zbAVJS4v9XCN7RLXv437xKt/YCUQ8Sg7FpX9cR3hhPwXH3LxAKOo2BKb0EBBtmGB//jdaDok/bau5gZxxUQojotFiE5hxvrNVMuliWCETpd8ItegQoNIzGt8ichZp3X+htlE1pfugaeWpUbL0Bn0eL0Tid2pSxZgMEk20ssLnLATsuwrbvZJ8xA5pV+NeJfIR4RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uAJXtHFWxCKCtNnns1HRWKt3PUMwBy6ZbC7qqrCMfkM=;
 b=b3aUvcXW08ZngZyBR0+zstQUdSBEg7JuHSUvL6PyGSX0DcFp3ivl5o0EO/QBIdn5HtxuCeNRwENsQDsxJBcyWeCGeDWYUtYx5D1QkaxFi0Nijitkvdw86VDwWxEkmJEfAu1iHj9XdlTRwN2417RYYKzW3Rirs0dNzVbh10+IVE7Js+nu4rwnmpcPTXeWtEzrf7g08k0gJz9uLPVypPTQSz3w9QcHVMAvVFR+5AX/EWr3OLXsNnUFLGB4zF3OfcYG9dPg5me6V019Xb/x+HU/IzQfrE+gvDQG1WKJIJfo9FFqDDhC1mLzruLWD5EKSxsOm/lKwfMyt5iJWpsZRby61Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 131.228.2.29) smtp.rcpttodomain=apple.com smtp.mailfrom=nokia-bell-labs.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nokia-bell-labs.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia-bell-labs.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uAJXtHFWxCKCtNnns1HRWKt3PUMwBy6ZbC7qqrCMfkM=;
 b=SFv8079ryIwJx2Ivmbk7pffERVIBNNzKvoHlPdimm5SVpnfLw82z37cdS5+lxbbdT9pQg/aFYwPatp0heXlIqw0teUFnim/QFrDYxTeAEjokkRVyd0Mz8NkWR2az4uzteLcMmWG7vZtmg9JgdVI2l43SguFES8N5tac+tUW6APbfM45cFKfN6s6KZJX4mFMsbX9Di0lHw4iPXqaCo0692HF28Mi+1ohTv7ky0XwSzJetA0UeCK4Aqh064ogjsYkRHDhQFQo4IK0Hk6d8FQibFWnUeuSzxSOKZ9EbsfRuHwtiR7hTiDg2uECANqJZ0bLFnwgsJKhB+ihqq5uudRBsTQ==
Received: from DUZPR01CA0216.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::14) by AS4PR07MB8708.eurprd07.prod.outlook.com
 (2603:10a6:20b:4f2::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Mon, 30 Nov
 2026 12:57:04 +0000
Received: from MAD0EPF000008B0.eurprd04.prod.outlook.com
 (2603:10a6:10:4b4:cafe::21) by DUZPR01CA0216.outlook.office365.com
 (2603:10a6:10:4b4::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 12:57:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 131.228.2.29) smtp.mailfrom=nokia-bell-labs.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=nokia-bell-labs.com;
Received-SPF: Pass (protection.outlook.com: domain of nokia-bell-labs.com
 designates 131.228.2.29 as permitted sender) receiver=protection.outlook.com;
 client-ip=131.228.2.29; helo=fihe3nok0735.emea.nsn-net.net; pr=C
Received: from fihe3nok0735.emea.nsn-net.net (131.228.2.29) by
 MAD0EPF000008B0.mail.protection.outlook.com (10.167.241.132) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3
 via Frontend Transport; Mon, 30 Nov 2026 12:57:03 +0000
Received: from sarah.nbl.nsn-rdnet.net (sarah.nbl.nsn-rdnet.net [10.0.73.150])
	by fihe3nok0735.emea.nsn-net.net (Postfix) with ESMTP id 4BC9621140;
	Mon, 30 Nov 2026 14:57:02 +0200 (EET)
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
Subject: [PATCH net-next v5 2/4] tcp: rename ECN transmit helper function
Date: Mon, 30 Nov 2026 13:56:56 +0100
Message-Id: <20261130125658.20292-3-chia-yu.chang@nokia-bell-labs.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B0:EE_|AS4PR07MB8708:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: fd1b30bd-64e4-4cdc-f097-08df4ee16ea2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|921020|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	pVMt3zPnJf5a7WzaA7F3qikdTwMcayikIqD/Erv6H67JNLqdALf9xJYv6EQBMaAMQPEAszlemVEUeKdpeteg51CgRLO0XAIDNTtsy2h9oUu8qFnkhOYaoRN2AT3J2mHrapcuhjyj3wyDRdc3fV9Oiliu7oWF8jUE+4NAoUa0MH66pDIwQDzG3todYaaQJCptj0U2TUd1K/4KgaPJQuGeMBAMZ+rffKEt3rk+vyDnz0rlExpmQMiIVCqK7/hFo1TGYY3MgxaNdz1J7ntcDSWulw4uq9lftxnIA4/YOKQCG3T5csQ2+qLXi/z6vEJw/ZGwmgIaRuUsc8SXuEQAOiMX4d3q16gCxrOyQDQKHz6wkkq028jrSwlxmhCQMN2TGSMvRWdO0swWsbT6it2FoQWPHYG+YYqS4DH1kt4Zn14ixIhgk52Juoc/izzablwY49LefivDRg3MD/n8RMMFVIU5o19FmAViL1P4as/8VASrYL1lwJbZh0HYoY7lAo92izp09LRCvh3mtBFOrSHaYf3g2VA2xEyPtuqqpDZN6ZWvt6QDgbt2RBVhs4NUPDft9amr84CAvjsxcpSxT+F4yUQ9OVh2LP2c52V68WFUpyAtM05uDEmUOwJuFhRBXja+TkxTyNr2AuqrMVtrIR2MG79CXL9kvCbf/ZSDKV3tRXAYr5pz4yJTplg1brGVwKhxaqsrgEV+Gp4/pPC6YG66g51rgDnHxGjhp5IzpJYVncOkKKb+gUrzLdiKA2C4Hdw/BPrl
X-Forefront-Antispam-Report:
	CIP:131.228.2.29;CTRY:FI;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:fihe3nok0735.emea.nsn-net.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(921020)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gW3NBZbrX2ZydJB53zDKQRHLhzY7efq7ldO7nMHzejlB2toYQVJc8tCYXX1CoVD5YwbPmbL7Igc/FSGebISScddO4awAVHHFETqCXLgSpzkfPDioEdhCXBqSpCwkAXSXMYgWnSLaXTQDbHiG1oXz3tuyUyGmjuEyhah9+KfnxgsfVWRJ7qYN6Ag6LVxI+XLzb0JDvfuqPIv67NGoiS/Ebu8KTrCe8Sp/EwtWmjBH6KyvczLVBsj4mFWYgJ4jmirjutuSERkZPNQrOn0KmTiLWx9E9FGjxN3mlijoNYA4UZ+R2F/yWuZbLURfzJYAvL9BSKMZJMWa6L4PyfHQk4Z1vnHCIuQSnRmCWmQMJskxbITFWzIXTboxrJ/5xf3qQmvXUb/FNaNyerwrEXbuVUo31il15O2qhW4I67xnqHNR9xBAgfBwO1nONlmOqrPTHaZZ
X-OriginatorOrg: nokia-bell-labs.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:57:03.9250
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fd1b30bd-64e4-4cdc-f097-08df4ee16ea2
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5d471751-9675-428d-917b-70f44f9630b0;Ip=[131.228.2.29];Helo=[fihe3nok0735.emea.nsn-net.net]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MAD0EPF000008B0.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR07MB8708

From: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>

Rename INET_ECN_xmit_ect_1_negotiation() to
INET_ECN_xmit_negotiation_ect(). The previous name suggests that the
helper always uses ECT(1), while it actually chooses the ECT codepoint
to be used during the ECN negotiation.

This renaming also prepares for the introduction of a similarly named
helper function for established connections in the followup patch.

Signed-off-by: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>

---
v5:
- Document detailed comments for INET_ECN_xmit_negotiation_ect()

v3:
- Rename helper to better reflect its behavior
---
 include/net/tcp_ecn.h | 25 +++++++++++++++++++++----
 net/ipv4/tcp_cong.c   |  4 ++--
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/include/net/tcp_ecn.h b/include/net/tcp_ecn.h
index 865d5c5a7718..3bb0b2f692f4 100644
--- a/include/net/tcp_ecn.h
+++ b/include/net/tcp_ecn.h
@@ -32,8 +32,25 @@ enum tcp_accecn_option {
 	TCP_ACCECN_OPTION_PERSIST = 3,
 };
 
-/* Apply either ECT(0) or ECT(1) based on TCP_CONG_ECT_1_NEGOTIATION flag */
-static inline void INET_ECN_xmit_ect_1_negotiation(struct sock *sk)
+/**
+ * INET_ECN_xmit_negotiation_ect - set the ECT codepoint used before CA init
+ * @sk: TCP socket
+ *
+ * Mark the socket ECN-capable for the packets sent while ECN is still being
+ * negotiated (SYN, SYN-ACK), i.e. before tcp_init_congestion_control() runs.
+ *
+ * The codepoint is chosen by the congestion control module:
+ * ECT(1) if TCP_CONG_ECT_1_NEGOTIATION is set, otherwise ECT(0).
+ *
+ * This does not decide whether ECT should be sent at all: callers only use
+ * it when the module (TCP_CONG_NEEDS_ECN) or a BPF program asked for ECT
+ * on these packets.
+ *
+ * This changes the socket TOS/tclass, not a single packet, so the codepoint
+ * stays in effect until tcp_init_congestion_control() or tcp_ecn_send()
+ * selects the one used for the established flow.
+ */
+static inline void INET_ECN_xmit_negotiation_ect(struct sock *sk)
 {
 	__INET_ECN_xmit(sk, tcp_ca_ect_1_negotiation(sk));
 }
@@ -583,7 +600,7 @@ static inline void tcp_ecn_send_synack(struct sock *sk, struct sk_buff *skb)
 		TCP_SKB_CB(skb)->tcp_flags &= ~TCPHDR_ECE;
 	else if (tcp_ca_needs_ecn(sk) ||
 		 tcp_bpf_ca_needs_ecn(sk))
-		INET_ECN_xmit_ect_1_negotiation(sk);
+		INET_ECN_xmit_negotiation_ect(sk);
 
 	if (tp->ecn_flags & TCP_ECN_MODE_ACCECN) {
 		TCP_SKB_CB(skb)->tcp_flags &= ~TCPHDR_ACE;
@@ -618,7 +635,7 @@ static inline void tcp_ecn_send_syn(struct sock *sk, struct sk_buff *skb)
 
 	if (use_ecn) {
 		if (tcp_ca_needs_ecn(sk) || bpf_needs_ecn)
-			INET_ECN_xmit_ect_1_negotiation(sk);
+			INET_ECN_xmit_negotiation_ect(sk);
 
 		TCP_SKB_CB(skb)->tcp_flags |= TCPHDR_ECE | TCPHDR_CWR;
 		if (use_accecn) {
diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index e3f462f161dd..3331679c81d7 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -228,7 +228,7 @@ void tcp_assign_congestion_control(struct sock *sk)
 
 	memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
 	if (ca->flags & TCP_CONG_NEEDS_ECN)
-		INET_ECN_xmit_ect_1_negotiation(sk);
+		INET_ECN_xmit_negotiation_ect(sk);
 	else
 		INET_ECN_dontxmit(sk);
 }
@@ -258,7 +258,7 @@ static void tcp_reinit_congestion_control(struct sock *sk,
 	memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
 
 	if (ca->flags & TCP_CONG_NEEDS_ECN)
-		INET_ECN_xmit_ect_1_negotiation(sk);
+		INET_ECN_xmit_negotiation_ect(sk);
 	else
 		INET_ECN_dontxmit(sk);
 
-- 
2.34.1

