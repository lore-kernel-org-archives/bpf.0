Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043428;
	b=V7ii/e9AX2cO02NqXB4NIVHliyaKq+XaO6/CecZd8WFJxZc9f3w/NVNzrf0yi6yuuVXT
	 MjJd9Y8Z83WLgplJPCPwgo82/VBBQymFdAjEATiGQkMjHRcn1+KQZqTqdaUp6E0bIPLKj
	 992fZ4bvrBjNlAFY8hYhG115FjcauDLuzObrXopv/WEa2xmm0d3ISmWB4d3UQZMy2kNMa
	 SiwdTD6eW39Gl1BTNg/HyF623paK3sSRudWwSS4OYuA0HsnqXFR//EzggYO0Mq71tRwhT
	 CZ9OiZhkpeuyLJS1itTW9qrAnIbfchK/vfyNkwweEVNR2BTSaW1ieMoSKeabU9J0zCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043428;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=o0UyoRLWFDCaDgc7mEOiSKg/QCQT5CVt3q+zMMoHd/I=;
	b=a+J413On2M0Jo+zaYpUdvKDtUAj6WTWdHUEsrszOVkkKG77/XNi5GAcOxYyQ8zinPkGr
	 OssFn+PeGFjw6OO5fp/PkLft3XeK+3EIlz9macfzf78Jy8g6X4AFpKg+FykjkX8a++run
	 U5ovm6HgkdK9snGGEMBaNivjY9WXbvKVcK8ggvIXflLuoGgiBcg3zfggEdhAWLfm/zXxC
	 HkzovSTzxEIy5+TBV2lOybrEv/febSL+dJoOHk9w3gTYOh67wrQztwXTcgWa1DEEgFV4q
	 /2h/WwKaE4x+cY+4G4OxPmX/6lyks/ZCpdcSGE5TsTnQ6O8azaJSTOEt/u20r20YsLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia-bell-labs.com;
	spf=fail smtp.mailfrom=nokia-bell-labs.com;
	dkim=pass header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=gXE0Wjo5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011049.outbound.protection.outlook.com [52.101.65.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EE6606A31C;
	Mon, 30 Nov 2026 12:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EE6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=gXE0Wjo5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MiP6H4cuNcJNhRrlIjzTsuCy8xAtDgg86d4YVjgYnIuP55JpmXf8KPO2NHrUxblhEzetmBfohbWj/NY4GY30skxV3/05K0/ctVJVzKu28mObbS3cEKmyRKq9gtB+q8SLBy6H6vS64w9bwXAVqM/+MLZEP7qFoJgYeVcTTq3qw4iADGJrusLq7GYllcPj8PVAxASdh0kXzlr2KlyAXtFR/d1okX3aIXlyJ7lfbGkCD9SXqhesHGJDY/l5TiPhEaoou64rzB55Zqmz3b9NUKjgUGhMo+StyJEP2Taz7w6QIxMJx+nheWie7HT55S/LWX4d7X2hON30dW3k5vUsBAwoPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o0UyoRLWFDCaDgc7mEOiSKg/QCQT5CVt3q+zMMoHd/I=;
 b=ajSlWSH+cwPOm/SFmMpYrMGH03wxMm0n54SFATaZnImJRuUX1cYFCUZvVeUIrsFQIv1gkF2TzRoFKHa658HIGh6PsN6TCjrM3X+w0NzVGRXnLrq66uWnyu3TkEdlmMSDKglZqXY1lBO6GORT/jp0MwSed0x0gUJoTDdTrSGVRUeWherURuOyKTlma9wMzzPidz1EtHN/hq8zBKKRQsPxHUzuNGLU441Tf2o79jXLcwt3nFF4Q7L60oRrELNf3FINjJSO2a69VIBY3mPYQeBnoaWwcaQ5XlPMlaFzgH7cv7NUVgMCwTNjz+TJVLvWQEDzxaii4TRjEtIAGoolbnDEyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 131.228.2.29) smtp.rcpttodomain=apple.com smtp.mailfrom=nokia-bell-labs.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nokia-bell-labs.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia-bell-labs.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o0UyoRLWFDCaDgc7mEOiSKg/QCQT5CVt3q+zMMoHd/I=;
 b=gXE0Wjo5sIBK8NFa3hSjYtOVOUZ4wwiE9UvV5wCq1mRaDPLzIkw0UCxRRqNVLo9zndnHo5WdPpddDALnGYnbL3vfZPuXhhU008PlF0pUNWlAIlaK9j/ztYZHIxAaStodkGsTfitdAh0f8+b/oxHk/13n75lmpDfFrb0FLVLfn6nxkvFtNXuVA7Uc2HbbnngwohFGWI+VL/vqYJJzpqf3Bfk8grS4hW55QvvvtTYRFj1LeT8yLX2Pdh2nuCpd5GO0vs0fnkPBA5rAHwswJBHq6PafKCAmJxdPfr+Cv4mgtY5/fwAJyzc8SoJs92npA39GPpFH6O/VaIGdifN0TiS35A==
Received: from DU2PR04CA0179.eurprd04.prod.outlook.com (2603:10a6:10:2b0::34)
 by MRWPR07MB998053.eurprd07.prod.outlook.com (2603:10a6:501:8c::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:57:03 +0000
Received: from MAD0EPF000008B1.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0:cafe::8a) by DU2PR04CA0179.outlook.office365.com
 (2603:10a6:10:2b0::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 12:57:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 131.228.2.29) smtp.mailfrom=nokia-bell-labs.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=nokia-bell-labs.com;
Received-SPF: Pass (protection.outlook.com: domain of nokia-bell-labs.com
 designates 131.228.2.29 as permitted sender) receiver=protection.outlook.com;
 client-ip=131.228.2.29; helo=fihe3nok0735.emea.nsn-net.net; pr=C
Received: from fihe3nok0735.emea.nsn-net.net (131.228.2.29) by
 MAD0EPF000008B1.mail.protection.outlook.com (10.167.241.133) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 12:57:02 +0000
Received: from sarah.nbl.nsn-rdnet.net (sarah.nbl.nsn-rdnet.net [10.0.73.150])
	by fihe3nok0735.emea.nsn-net.net (Postfix) with ESMTP id 36AFA212FD;
	Mon, 30 Nov 2026 14:57:01 +0200 (EET)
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
Cc: Olivier Tilmans <olivier.tilmans@nokia.com>,
	Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
Subject: [PATCH net-next v5 1/4] tcp: export CE count in rate_sample
Date: Mon, 30 Nov 2026 13:56:55 +0100
Message-Id: <20261130125658.20292-2-chia-yu.chang@nokia-bell-labs.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B1:EE_|MRWPR07MB998053:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f79f14c-6255-4a64-ba00-08df4ee16e08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|921020|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261022113327099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9NrPaDduF8W3awcK6Ag0Zqdshx49+COyYZKhZquuOb21rmY33fbZACk9fJTTtTdA/ZkCcjVWj0iPpHHH9fahPy2NFbYSqAA0v1JWs6ifoQ/hsZC7tafzmRm8MkS8nFHm/zYBWaXY5wdbVaEdkvBY+SxXF7HDDJc14iR0Pbf7Gaf1T5Gv3RByg+peUQJXOklKGt1q5pPmXPVQg0iPIu0kw7E9NVtDAsa0fCG4i5igjjpaYY2mk7oZw1YgsNIWxHov7io5UVCdpG0zDkCzlvL5K191v1tE0k8u26kboJlBL4ar7ScPYoMEGpGsi4CckL0+I0Ri8FyG0FQ9LbM4C/frqAUc+0nqGrIjquTp6LzypYkdhGhArsRDIdRgS5yWq9vGxnXVAaothg0JKsL0zLJcdFqNQ116D3BTyg3BR4Phq6vWXTzVE+8DqrLK64z/lvcET7C6RjOVZotb7z/jdQYmeKwd0miCfAVF4+j9t3gmH4b3AU0m7kLWYpyllI53ztLceshzBaaFzfqrRfd5ktZV83ZRRrd9Bf2gy1hZApt5X444JzG2Cd+e3mKPqI6RNsPxCvyXNmmISsymDCBQJTMho+7FuAbrbDn4C9jOdq//LX7enK7oW+PH7BofAXgHCSr4Kbt9DcEP0QzDBKpXIQ6jI28wz3xRzucKYpzwXJdFgg+dlrI8oT442OsTh7gKE6Xv3r646XCG3K9QZMkJxhgqfplXvtSAc8majwysRRL61SkGWcg3qIrPtOJ4xe6u+Jki
X-Forefront-Antispam-Report:
	CIP:131.228.2.29;CTRY:FI;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:fihe3nok0735.emea.nsn-net.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(921020)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022113327099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W/9vdoCPtujOc4CNiuV+P2Zuuq8Tq8AACpHpJMnCpcVJkNLU6GGLWWvDv2K/PRn0Ia2DSzmB7RdmlvkO1gsY5ACjB4VTJ6sRF05sTaS++727Yr21ynpRzicjEv++kiPzM5A9fs4i08i6w2n5LyE0W5I47jXtQxzYa3gWr3Bc7gA7KNBbEi7cPrQvodFxPpVm/pkEfbwNdcO3ZeNGuHQ5FCUDXM+IZCCS8XXIrD02PUUAD0akCVITen4H3EN1uFnaphEMVEuv208dWtuMOiqJwShngX5b9nM/lknSZHEUPt4AwROLU4d6vlOlNMK1jd09lZ8aFfaQeBQ6edWwTA+tQLMfv7gmd2pGrnCmK2bQlgf0capBqLMzcYdAbqaI09B+asL7UGCYjDsHhoLF+o5FX69E/vvXiT3U6ide8D7Q2xjiMySyun+DVimyLOytO9i6
X-OriginatorOrg: nokia-bell-labs.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:57:02.8655
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f79f14c-6255-4a64-ba00-08df4ee16e08
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5d471751-9675-428d-917b-70f44f9630b0;Ip=[131.228.2.29];Helo=[fihe3nok0735.emea.nsn-net.net]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MAD0EPF000008B1.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR07MB998053

From: Ilpo Järvinen <ij@kernel.org>

Store the number of newly ACKed/SACKed CE-marked packets in rate_sample.
This will be used by upcoming congestion control algorithms, e.g.,
TCP Prague, that need access to AccECN-derived congestion info.

For RFC3168 ECN mode, acked_sacked_ce equals delivered when FLAG_ECE
is present. For AccECN mode, it carries the derived CE-marked packets
from AccECN options or ACE field based on RFC9768.

Signed-off-by: Ilpo Järvinen <ij@kernel.org>
Co-developed-by: Olivier Tilmans <olivier.tilmans@nokia.com>
Signed-off-by: Olivier Tilmans <olivier.tilmans@nokia.com>
Co-developed-by: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
Signed-off-by: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>

---
v5:
- Rebase to the latest net-next tree
- Clarify acked_sacked_ce comment to document that it carries
  the exact CE-marked packet count under AccECN, while under RFC3168
  ECN it equals acked_sacked when the ECE flag is present.

v3:
- Improve commit message
- Rename ece_delta to acked_sacked_ce
- Remove redundant rate_sample initializer
---
 include/net/tcp.h    |  7 +++++++
 net/ipv4/tcp_input.c | 36 ++++++++++++++++--------------------
 2 files changed, 23 insertions(+), 20 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index 68a60268d19d..12129ae8b06b 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -1369,6 +1369,13 @@ struct rate_sample {
 	long rtt_us;		/* RTT of last (S)ACKed packet (or -1) */
 	int  losses;		/* number of packets marked lost upon ACK */
 	u32  acked_sacked;	/* number of packets newly (S)ACKed upon ACK */
+	/*
+	 * Number of packets newly (S)ACked associated with congestion
+	 * signalling upon ACK.
+	 * For AccECN, this is the number of newly CE-marked packets.
+	 * For RFC3168, this equals acked_sacked when the ECE flag is present.
+	 */
+	u32  acked_sacked_ce;
 	u32  prior_in_flight;	/* in flight before this ACK */
 	u32  last_end_seq;	/* end_seq of most recently ACKed packet */
 	bool is_app_limited;	/* is sample from packet with bubble in pipe? */
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 801c76744ed8..a37660275e35 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -606,9 +606,9 @@ static u32 __tcp_accecn_process(struct sock *sk, const struct sk_buff *skb,
 	return safe_delta;
 }
 
-static u32 tcp_accecn_process(struct sock *sk, const struct sk_buff *skb,
-			      u32 delivered_pkts, u32 delivered_bytes,
-			      int *flag)
+static void tcp_accecn_process(struct sock *sk, struct rate_sample *rs,
+			       const struct sk_buff *skb, u32 delivered_pkts,
+			       u32 delivered_bytes, int *flag)
 {
 	struct tcp_sock *tp = tcp_sk(sk);
 	u32 delta;
@@ -618,11 +618,11 @@ static u32 tcp_accecn_process(struct sock *sk, const struct sk_buff *skb,
 	if (delta > 0) {
 		tcp_count_delivered_ce(tp, delta);
 		*flag |= FLAG_ECE;
+		rs->acked_sacked_ce = delta;
 		/* Recalculate header predictor */
 		if (tp->pred_flags)
 			tcp_fast_path_on(tp);
 	}
-	return delta;
 }
 
 /* Buffer size and advertised window tuning.
@@ -4249,8 +4249,8 @@ static void tcp_xmit_recovery(struct sock *sk, int rexmit)
 }
 
 /* Returns the number of packets newly acked or sacked by the current ACK */
-static u32 tcp_newly_delivered(struct sock *sk, u32 prior_delivered,
-			       u32 ecn_count, int flag)
+static u32 tcp_newly_delivered(struct sock *sk, struct rate_sample *rs,
+			       u32 prior_delivered, int flag)
 {
 	const struct net *net = sock_net(sk);
 	struct tcp_sock *tp = tcp_sk(sk);
@@ -4261,8 +4261,9 @@ static u32 tcp_newly_delivered(struct sock *sk, u32 prior_delivered,
 
 	if (flag & FLAG_ECE) {
 		if (tcp_ecn_mode_rfc3168(tp))
-			ecn_count = delivered;
-		NET_ADD_STATS(net, LINUX_MIB_TCPDELIVEREDCE, ecn_count);
+			rs->acked_sacked_ce = delivered;
+		NET_ADD_STATS(net, LINUX_MIB_TCPDELIVEREDCE,
+			      rs->acked_sacked_ce);
 	}
 
 	return delivered;
@@ -4327,7 +4328,6 @@ static int tcp_ack(struct sock *sk, const struct sk_buff *skb, int flag)
 	u32 delivered = tp->delivered;
 	u32 lost = tp->lost;
 	int rexmit = REXMIT_NONE; /* Flag to (re)transmit to recover losses */
-	u32 ecn_count = 0;	  /* Did we receive ECE/an AccECN ACE update? */
 	u32 prior_fack;
 
 	sack_state.first_sackt = 0;
@@ -4445,10 +4445,8 @@ static int tcp_ack(struct sock *sk, const struct sk_buff *skb, int flag)
 	tcp_rack_update_reo_wnd(sk, &rs);
 
 	if (tcp_ecn_mode_accecn(tp))
-		ecn_count = tcp_accecn_process(sk, skb,
-					       tp->delivered - delivered,
-					       sack_state.delivered_bytes,
-					       &flag);
+		tcp_accecn_process(sk, &rs, skb, tp->delivered - delivered,
+				   sack_state.delivered_bytes, &flag);
 
 	tcp_in_ack_event(sk, flag);
 
@@ -4474,7 +4472,7 @@ static int tcp_ack(struct sock *sk, const struct sk_buff *skb, int flag)
 	if ((flag & FLAG_FORWARD_PROGRESS) || !(flag & FLAG_NOT_DUP))
 		sk_dst_confirm(sk);
 
-	delivered = tcp_newly_delivered(sk, delivered, ecn_count, flag);
+	delivered = tcp_newly_delivered(sk, &rs, delivered, flag);
 
 	lost = tp->lost - lost;			/* freshly marked lost */
 	rs.is_ack_delayed = !!(flag & FLAG_ACK_MAYBE_DELAYED);
@@ -4485,16 +4483,14 @@ static int tcp_ack(struct sock *sk, const struct sk_buff *skb, int flag)
 
 no_queue:
 	if (tcp_ecn_mode_accecn(tp))
-		ecn_count = tcp_accecn_process(sk, skb,
-					       tp->delivered - delivered,
-					       sack_state.delivered_bytes,
-					       &flag);
+		tcp_accecn_process(sk, &rs, skb, tp->delivered - delivered,
+				   sack_state.delivered_bytes, &flag);
 	tcp_in_ack_event(sk, flag);
 	/* If data was DSACKed, see if we can undo a cwnd reduction. */
 	if (flag & FLAG_DSACKING_ACK) {
 		tcp_fastretrans_alert(sk, prior_snd_una, num_dupack, &flag,
 				      &rexmit);
-		tcp_newly_delivered(sk, delivered, ecn_count, flag);
+		tcp_newly_delivered(sk, &rs, delivered, flag);
 	}
 	/* If this ack opens up a zero window, clear backoff.  It was
 	 * being used to time the probes, and is probably far higher than
@@ -4521,7 +4517,7 @@ static int tcp_ack(struct sock *sk, const struct sk_buff *skb, int flag)
 						&sack_state);
 		tcp_fastretrans_alert(sk, prior_snd_una, num_dupack, &flag,
 				      &rexmit);
-		tcp_newly_delivered(sk, delivered, ecn_count, flag);
+		tcp_newly_delivered(sk, &rs, delivered, flag);
 		tcp_xmit_recovery(sk, rexmit);
 	}
 
-- 
2.34.1

