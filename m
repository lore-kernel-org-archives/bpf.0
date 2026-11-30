Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043429;
	b=jI8qDGBXldTkubMCVELUH6p/EgtZd9t0wkhH0esfyUi6c4cS7P0iQrCZfw9/Yb0Bb9my
	 PA5LE4EiREwnckiavjQeGHXmqM8QLkrJd2xxiIYlCyQZ+OFqCroFsK4NAx0ucx/CRGkyo
	 z27jqoxYTDnhhmKKbA0rs8/XpIdx8PAPudBwRGWUFwjFkJMBOQNYz3Wk2dDxK4rSKF3p/
	 YVpdzNcxaDAHRrCxYdJtYRdIpnBmHrKU5PRA9atC7yNYXyMFuqvsyxrBpW+acppQLniBU
	 zfx0FH3lrenDdkqrTP8V49WYvt5GoRv4w50qK0wSXF+EfkwlkcstYVEKT+eXTbi6l3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043429;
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
	bh=9ZxaCtcss/W7aqfuH31dHZKnp//v0/V/cdFmsJ1P9bo=;
	b=KStZo6mgP5BHBLjCKkXGmvlldIHSBjJlLFXuCe8ETSPCIHvp6fUgEojeisJ+pq+3qzdb
	 D6sF7u1OgiY6xhtsRKHuq1B/uxd1C0+8bJWKxqb1LmjkhKquJXZeCKdMWGp/Hsj3fd0YX
	 bzE9Brm760SqAqSGbiVPDw2r2ju3RsRyHWj2fy7ZcQ1mLOrUv5xvNCMY1rHJJQ0Q/ml0W
	 E3QekjUNru5wZyhCZs8rlTaLjd/ijvwDpXbjLTPboyyvXchrzniNqU7s3chkOnJ6QTxzT
	 PH08p9Gx1qz6pZw161dvbj9Ss+aYRf0di1Li4wVDNT1hmzt9czNUUfitjXbfiomwHXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia-bell-labs.com;
	spf=fail smtp.mailfrom=nokia-bell-labs.com;
	dkim=pass header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=iBLhU4Ic;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.4
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011004.outbound.protection.outlook.com [52.101.65.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49665606A336;
	Mon, 30 Nov 2026 12:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49665606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=iBLhU4Ic
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HovD8Yj9M9uanj8Qujm7gEEIog/Gl+z63jguBg2IqiJ57JWgt8zlOlEbN0QK5qNkjRYCIFK+FDcdzwNl90LxX1vaxOiYxUbRdOFCdS0CXV2XwKUkbq4ICoKpHWMWZwqiaJz5/HDzUqULasJjaCj/HNZGaMH38fpWGDeTz5y/hWiIF6beD7ElQn9GIraXxUe0O1GmdQ59j8Gk5Qoe+SHgmPKtSNDekszIzdFv3FzXLz67tpkXTQp7YkS3R/IRbQukyt9JrRq0I4OLX3zxI/T6yIAk/w2jJTmIICa6dU4N7PArXYX30EuwunPm8d0RG2cWR5FJjSPwOJDDKhIcDKHzFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ZxaCtcss/W7aqfuH31dHZKnp//v0/V/cdFmsJ1P9bo=;
 b=lXptsqaHJA2AtmFaPAD7w4MN9VfIVEXf6ubiXLtdawE2xlApssYSeSYshBVBmzMeI6GAFzesqT8LYJn2L/L3p8pq1eyHemUtvgdML4oI8Tv4GWQxdY4MgrQea706CEcy51FohOi1M3SOzh8wAKpr7JIWbjxfr73BsqwTjGV3q3XHO/F/AZAmkQWNq7E9uswMDYTydjYz8LxixW9XQjrEwuntXoelHDRi/AWvM60ZmPBsWyIoBNu8tuHjzyRbjQyb1O5so2hMToeuGdPXXR1Jn+O5KWYnn+4cB037MLmzYraDvN3b7YeqUBzDJghCia5LVe8A8O3h3+i+AEzDhABYMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 131.228.2.29) smtp.rcpttodomain=apple.com smtp.mailfrom=nokia-bell-labs.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nokia-bell-labs.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia-bell-labs.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9ZxaCtcss/W7aqfuH31dHZKnp//v0/V/cdFmsJ1P9bo=;
 b=iBLhU4IcUEhur19RH/pcGqCQw+1r4WNVOiNtdmQDqyYm4M/2OPprHjLll5rn89ZNuQHPH/ZF+035/w/qLubLxjy4M0csknS0Z105DyVPhE9bg14JiXor1VvXOV84MN1u09orDUoJ+I1kPqJgPK0kHfQQhRg1iHFZZDUW4WqgQBeiQF2cXZeNOvgVN81JUvFzyfn0nCeSSAGPxSY4ttfCGYiLvrSzvdu9s+0SOj5a5vwB89iy82GHRabkea57RnC+DKaxvDMcP7hqcuXf45fIQVKH/ht20V9ob5QsFDkWm9/nYBYCb/XjZiaFCWEoGtXRiVOh8nCwQlSdAtwxsD+B/w==
Received: from AS9PR06CA0054.eurprd06.prod.outlook.com (2603:10a6:20b:463::14)
 by BR2PR07MB997887.eurprd07.prod.outlook.com (2603:10a6:2c8:1d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:57:05 +0000
Received: from CPH1EPF00000528.eurprd05.prod.outlook.com
 (2603:10a6:20b:463:cafe::23) by AS9PR06CA0054.outlook.office365.com
 (2603:10a6:20b:463::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 12:57:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 131.228.2.29) smtp.mailfrom=nokia-bell-labs.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=nokia-bell-labs.com;
Received-SPF: Pass (protection.outlook.com: domain of nokia-bell-labs.com
 designates 131.228.2.29 as permitted sender) receiver=protection.outlook.com;
 client-ip=131.228.2.29; helo=fihe3nok0735.emea.nsn-net.net; pr=C
Received: from fihe3nok0735.emea.nsn-net.net (131.228.2.29) by
 CPH1EPF00000528.mail.protection.outlook.com (10.167.241.139) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 12:57:04 +0000
Received: from sarah.nbl.nsn-rdnet.net (sarah.nbl.nsn-rdnet.net [10.0.73.150])
	by fihe3nok0735.emea.nsn-net.net (Postfix) with ESMTP id 63A5F211C4;
	Mon, 30 Nov 2026 14:57:03 +0200 (EET)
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
Subject: [PATCH net-next v5 3/4] tcp: add TCP_ECN_SEND_ECT_1 flag for congestion control
Date: Mon, 30 Nov 2026 13:56:57 +0100
Message-Id: <20261130125658.20292-4-chia-yu.chang@nokia-bell-labs.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF00000528:EE_|BR2PR07MB997887:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6da75cf1-a744-4270-8593-08df4ee16f22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|921020|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	XsAcp72codpp7FM3wEQrIWI+RbtlKHqkTH9Xkz3jXROByQTT+RfNSf0EqqfxdFXNguSIUoYwYR4Go86oKuAsRlDdbqkeHE5PI7TUA3gYCvt4zQbdCCGOWror0vA+aES3cknCp14lG5K2z1oyC6FarW0eKr1icObuOW1G57x0tT8jTAzDJZBaiqn30Oxjhdyfea5S5R7GTdsIR2eAiJ9FfVasUvnbkq/xfftK0IKIUh46SYDvp3M0PEPAjNQVPO34dNdovD7F1se8k2BT79RvHhilg9MNzLw9iSEEAZ9QrEI68YPPL36MS4QQpCDSpj687a5axc+NTGIlOx1pPhwUWhK8Mdg2KvJxz9xK3Mgo+e4rCFqjuKmoKnDM6TClR+zzB+/MQwS7Mao7fCXLFqKpOlFOB4aS8Lfv5ty1J53tCcvitcUP9OulUHfcSGc1KZN+cV9yoMPyQUJzwslAusl7XfuWmITnrEYja0ryXGJPOOq6xAvGnq6quRplrk/5mP34UPrYvV6SrhfPTGYbMFbpNA4wqecY/IyfZf6d2VqUR6JqlMjJKrXRDe7TPQios6SGIXBTPx1WcAex64J+QTNXwzGdPC+H2LXt2Owqb/nRMZcDtQk4lXYqNuOmWeWTjNvkOQcvhV//FGQR2HV/9Lhx48FCjzWOPvXu3GakG7/i8Cw6yIDCdyH/CdgI8UY1UpC0xy/VH1MEvj7BmQazboObxYLUTvCzXaSdlcOwMt7/gTEIbAKj7eoSHSR2ZOTh5a1J
X-Forefront-Antispam-Report:
	CIP:131.228.2.29;CTRY:FI;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:fihe3nok0735.emea.nsn-net.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EXLetC8D4fdu3cfliWP9epR218+zcQozekdEY7lYkqD7v3a0TFy+BSXa67puR+LcJfDjRq1oYvBDeMGF7ZgLlsbauJVwi34awp7VsE6u3Vrk8rPHFmopHTw+J5Tiy8WFGwEaPb5mmOYyXbJoAiEwqrqvxpYmsWEBKM0R0v1mSeQpXzeXJH+oWhNZlduJXW4Tl+kC2n1H/8GwaI37RZ+Nw1ytPtfsmUNhOjFzrq2wkRRo24R5KWQjkvarwZTRisOFd+uuNxSR95JuGdEPmK/v1Qt4MxnwDL+P55N7NAQNqTD+LdIQbpkmAuCahXK0jz82FRMQBuGkIlsG/i7LWWT9pyWkLJOTUxzKSn+rFu79s9pd+JNY+xqweHIqtZAWbVfirnbJj6WKtQIAqMmA1cSZY6bgbJUDl5OwpPxOkPeW3QRDvq2DUUSr2Fcwl4PXIu5s
X-OriginatorOrg: nokia-bell-labs.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:57:04.7800
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6da75cf1-a744-4270-8593-08df4ee16f22
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5d471751-9675-428d-917b-70f44f9630b0;Ip=[131.228.2.29];Helo=[fihe3nok0735.emea.nsn-net.net]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CPH1EPF00000528.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR07MB997887

From: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>

This patch introduces the new TCP_ECN_SEND_ECT_1 bit, which enables
a congestion control module to control whether the connection
transmits using ECT(1) (if the bit is set) or ECT(0) (otherwise),
when congestion control is initialized after ECN negotiation.

A congestion control module, such as the upcoming TCP Prague
using L4S ECN, can set this new TCP_ECN_SEND_ECT_1 bit if it
wants to send the ECT(1) code point in outgoing IP headers.

Signed-off-by: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>

---
v5:
- Document detailed comments for INET_ECN_xmit_established_ect()
- Clear ECT(1) selection from prior CC in tcp_reinit_congestion_control()

v3:
- Update commit message
- Update flag name and helper function name to eliminate confusion
---
 include/net/tcp.h     |  1 +
 include/net/tcp_ecn.h | 22 ++++++++++++++++++++++
 net/ipv4/tcp_cong.c   | 12 +++++++++++-
 net/ipv4/tcp_output.c |  2 +-
 4 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index 12129ae8b06b..1cc3f60da8d6 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -435,6 +435,7 @@ static inline void tcp_dec_quickack_mode(struct sock *sk)
 #define	TCP_ECN_DEMAND_CWR	BIT(2)
 #define	TCP_ECN_SEEN		BIT(3)
 #define	TCP_ECN_MODE_ACCECN	BIT(4)
+#define	TCP_ECN_SEND_ECT_1	BIT(5)
 
 #define	TCP_ECN_DISABLED	0
 #define	TCP_ECN_MODE_PENDING	(TCP_ECN_MODE_RFC3168 | TCP_ECN_MODE_ACCECN)
diff --git a/include/net/tcp_ecn.h b/include/net/tcp_ecn.h
index 3bb0b2f692f4..a8a64be25c1e 100644
--- a/include/net/tcp_ecn.h
+++ b/include/net/tcp_ecn.h
@@ -55,6 +55,28 @@ static inline void INET_ECN_xmit_negotiation_ect(struct sock *sk)
 	__INET_ECN_xmit(sk, tcp_ca_ect_1_negotiation(sk));
 }
 
+/**
+ * INET_ECN_xmit_established_ect - set the ECT codepoint after CA init
+ * @sk: TCP socket
+ *
+ * Unlike INET_ECN_xmit_negotiation_ect(), which selects the codepoint
+ * used during ECN negotiation (SYN/SYN-ACK), this helper selects the
+ * ECN codepoint used by the established flow.
+ *
+ * The codepoint is chosen according to TCP_ECN_SEND_ECT_1:
+ * ECT(1) when the bit is set, ECT(0) otherwise.
+ *
+ * This helper does not determine whether ECN should be enabled.
+ * Callers invoke it only after congestion control initialization,
+ * with the congestion control module selecting the codepoint to use.
+ *
+ * This changes the socket TOS/tclass rather than a single packet.
+ */
+static inline void INET_ECN_xmit_established_ect(struct sock *sk)
+{
+	__INET_ECN_xmit(sk, tcp_sk(sk)->ecn_flags & TCP_ECN_SEND_ECT_1);
+}
+
 static inline void tcp_ecn_queue_cwr(struct tcp_sock *tp)
 {
 	/* Do not set CWR if in AccECN mode! */
diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index 3331679c81d7..34617106f5e5 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -240,7 +240,14 @@ void tcp_init_congestion_control(struct sock *sk)
 	tcp_sk(sk)->prior_ssthresh = 0;
 	if (icsk->icsk_ca_ops->init)
 		icsk->icsk_ca_ops->init(sk);
-	if (tcp_ca_needs_ecn(sk))
+	/*
+	 * Select the initial ECN codepoint based on the congestion
+	 * control module flag, while each module is responsible for
+	 * handling fallback cases when negotiation did not succeed.
+	 */
+	if (tcp_ca_needs_accecn(sk))
+		INET_ECN_xmit_established_ect(sk);
+	else if (tcp_ca_needs_ecn(sk))
 		INET_ECN_xmit(sk);
 	else
 		INET_ECN_dontxmit(sk);
@@ -251,12 +258,15 @@ static void tcp_reinit_congestion_control(struct sock *sk,
 					  const struct tcp_congestion_ops *ca)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
+	struct tcp_sock *tp = tcp_sk(sk);
 
 	tcp_cleanup_congestion_control(sk);
 	WRITE_ONCE(icsk->icsk_ca_ops, ca);
 	icsk->icsk_ca_setsockopt = 1;
 	memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
 
+	/* Reset ECT(1) selection before initializing a new CC */
+	tp->ecn_flags &= ~TCP_ECN_SEND_ECT_1;
 	if (ca->flags & TCP_CONG_NEEDS_ECN)
 		INET_ECN_xmit_negotiation_ect(sk);
 	else
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 08d0d4a639fe..7b694479095e 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -350,7 +350,7 @@ static void tcp_ecn_send(struct sock *sk, struct sk_buff *skb,
 	if (tcp_ecn_mode_accecn(tp)) {
 		if (!tcp_accecn_ace_fail_recv(tp) &&
 		    !tcp_accecn_ace_fail_send(tp))
-			INET_ECN_xmit(sk);
+			INET_ECN_xmit_established_ect(sk);
 		else
 			INET_ECN_dontxmit(sk);
 		tcp_accecn_set_ace(tp, skb, th);
-- 
2.34.1

