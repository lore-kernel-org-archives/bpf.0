Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509352;
	b=XtWGCHcd4kIU1Va4rplAIhCUVj2GTCrgtS5uBOmXbDauqRbZpw0+trRe3MMN/0LMNraP
	 FnJlSnsZ3HFmR7DYA/13LFEQO+CJVF/1zIZQZ8oogBYojVFeM+cf29Jwq8tEvsdUipGw9
	 nqQcNVMRBZ9B+ICJ6RMdY/WX58RgzbEC7my+qdk8J0IgtLmufptVmVnhTJJxn9n8zHz7Y
	 MbmVvGRitj2KFpwRVTzSPI0VRm7Q1/MTjhYip1285szngoTjAy+c/ZZuFqTK6LuAPb6q4
	 ccgG3UGYnLsxVZTcHMdjZHidAlPVdLTkUp0dM5j6xmn2PTserC00qUfGy0Jb0m4OXNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509352;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fXpWL3mbF2WsvqVU5lK7s4f6Sxfvd2GOmwgvV7MOUvw=;
	b=pPBLsz3tPIM2tVUN2d4rJZuRH1xGse4tptPdpPLuBQ5CUJgLGR9PLOpUtkVOTcYi0LAu
	 RPN+JnkqjNJodMkVv3We57p/WOsRjoqjXfoKR+Z5cFSOyqvWHYDdyMkFhjguWjeJ/BEN0
	 yh5JKt7lS1RzvfXqfOjYWaAYoCTXWbEqmNSPXXNY3ToauMSCZQrs1w46Ys8s4jGY3jGh4
	 G41j6dBVK/1jjWjH5rJe5Oqsz5KB75CEeaxYuuUuJwhWhwaqOei+ZySiuRxOP6sXt2Iga
	 c5QMpF02CEnKHB22NZF7ZXoR7SqRsoHP2QlMlKv4Sus1MhpOTAtLm8qqyVXnqQTNy9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tOTfgtMa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.8
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013008.outbound.protection.outlook.com [40.107.159.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE879606A6B8;
	Tue, 29 Dec 2026 01:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE879606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tOTfgtMa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wGG5dy9VZE9QsRORG2Xj7PIPN1L5XG3oP7js5RbMzwOCKam2nCWCbr05IhQoukaiM+MWju0jJEl6ebdn1AldROiE8NrCo2Tlh1QZBtVRfA8R2uzkv/H2TnNVMCJAa5oecp4vCJOPbk8Fuu6ByeEwtRUU4DMAyXRWly+OutmhLZL/UHiSdr5vPUsyyN9nI/00JX8vrOmxuXLTqYL+19NWKeZzUR8PhHv8boiIH4esqxGUQKfrGaMVtPJY/w9otYFifWPzZGPer0H8/WFZxlGQCzkCFbGKlTSV2Y71h0BWGkXh7LgYtn5PzPvjaVtkgwz2dJkQsrROi6m51Yz+Sl5aEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fXpWL3mbF2WsvqVU5lK7s4f6Sxfvd2GOmwgvV7MOUvw=;
 b=awyMdxzoi6kOHaKM/P+NxIhDd6IpwH04/3TnHNeuLhgM87J8Ge2gJbgkkJiD+bLKj7W/0nebsX+yeh/9F8EeLbwfazJfmYI6AZrpt3dBpwIG891aU1lAlPKBaLcN0PmYicqH0rd03HuxD7GFITbGBKyvzDPcp0Gn18ySAIMtV+GfBwmYKk66Xjq2g2R6OEcXQgZGfQYszQ5geIEYapE2PtqsR/LUqDXZYwj1Xj2LxOz506RUS5Wj64NKiLgljQJTdzvY0TkbAatcHTlLlDgnjdjMSHiifxw+3nE+tVuCd7thmK6Umr2+JhFLmcqMNJ31eLQw+Rb+UjMdRMe+VbzDsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fXpWL3mbF2WsvqVU5lK7s4f6Sxfvd2GOmwgvV7MOUvw=;
 b=tOTfgtMaXdml4Ii8HIyPndj3IX0SwlumxVN4RUXK+UnN+jtTRVKQorjYt+dUL3U3w5tcV4bIxmnwdwuH3gZFEogGpTyG72S6Jex8Wk3ZQOx8HZuMxs9aPvw0dFanAWt32QQvrAM8zFtT6PpCBGKp2xWG1KUHf3vTRRZpwiv00Hkjk6ywA4pnINUvB1VsDUWKcwuBz8XYc6T1V05HLxFODB8HoCdrllikAahR5O+zgBb9lcuY+Enu/gfzxP/uYXE2lqZh8A6EUXkMUyMalVk/B3pMuOd8iVIhFfRU48pTqlzYPPxf2taKX/UM5Dnfn61zQzgwHYQyl0ijX4I6p0LUEQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DB9PR04MB8330.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:46 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:46 +0000
From: wei.fang@oss.nxp.com
To: claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	xiaoning.wang@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net 07/11] net: enetc: sync XDP_TX buffers for the device
Date: Tue, 29 Dec 2026 10:00:18 +0800
Message-Id: <20261229020022.2017011-8-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0008.APCP153.PROD.OUTLOOK.COM (2603:1096::18) To
 VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DB9PR04MB8330:EE_
X-MS-PublicTrafficType: Email
client-request-id: ee712086-9940-41e4-b26a-4448af2cf6ab
request-id: d827fa11-c694-445f-e3e9-08df654edae5
X-MS-Office365-Filtering-Correlation-Id: d827fa11-c694-445f-e3e9-08df654edae5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|19092799006|261223233116899003|22082099003|18002099003|921020|10067099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	4aL68vx5ZW0ZeQgATV4ppj0ZEcYiS+sWrq6X5EX+chDb7hURJWvnUpKGg08CrOibPQ3N2E2iaK658ZnKnLD3daRNBZZ5caiPoIbzWm0N00ENpdy6zMaUSjVIRc+Wl03uKRXrjedUyf9aAmXAJ/uiQ2LVTUD/4/K9BSM9qdgqQreQkcg9SgBqC1/9TOmA0mJ31cY7i3H6b1YZLCXLekJvS7PcS2kRrGWfbw9AqVGdUDurl4t17NJLNo85c3jFaQS8pwrh2kVhmf4x+h/mPpDRt6nLh8UysAu4XlaAZEwDSjJ1CYa49Uca8zboclRcFWXF8kJDHOQHrUXFjLNt/eXZgONlCVto9bF1ZZdBOAFqjsdXjaHAb7RVBY2W1SubmfqlSLl2PpJGeERsTTZaHRiH0yjGVzgDtC1UNziS2w1pak29Mp58YutpmxioBfCZj3PvsWzTgVUA3cx57s2awHnanYKop4kAWU235WSkrfcvI9r3rADqLtn4bIch7d4X+QH3eFcNMkUZHMt9iNxYOenZyhQ51cDNwWcBaB0zOXq6JdrAp2Yt26X1Tk10K61WIm0nnOpM1lG08VJkLYFNs1kFkrYrboTP8KI1eJjLNjBN8L/vaNkC3N2UrrQ/r5V9HDZmyP34sri+SvxCOAuqemSh0OAOFt2dKhNknuMfS09zcXBoWobGQYp7VOi75v+8EaU8S2Fa8s8p3bwYXG1WZ6VA2Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(19092799006)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K+AWFmb3kqPm4pcw0kfzN4k01nKsioqIqzCv6gZmG+Jc7NQGWm+6KMB58VQx?=
 =?us-ascii?Q?1YaoAS62wK4SvtPp7/2lSkXK5U3kLnXS4vWkt+ayMnmFDJk/AspnqtB/XlK9?=
 =?us-ascii?Q?tWu6Fqi+DAJHWyK7NI1FSmmzSBU3vFdmniSrESHBwegxqjI5ncLaVqWuIyC0?=
 =?us-ascii?Q?D0gfwBDRhcXYJcak4j6ip0JmymvTU/RfgJ4WoJcQScqZHjDyvlq1laUwV1XJ?=
 =?us-ascii?Q?D1pQPo0wdu+S25800KwWMBPXClv2tbG/zJx792T0l3868pRNhHgO1ObbFmfV?=
 =?us-ascii?Q?Iqeoyo2nJyu/C0svlpU9Cw+bQtCwt95o4e6IFjB8k2nqobga5QpToNDMONC2?=
 =?us-ascii?Q?800Du6IVfo0aQSFP5T0k2ts8cXZlP07ajkH/CHrPstMPD4BSgjBqyQF1H9eI?=
 =?us-ascii?Q?578AciPd35eKc9s8hlXUkn9UHmLXXCKVvmZj8aA4zcMUYpI2TRrWiGfnGZkS?=
 =?us-ascii?Q?qmweLyBZLNEueUEXURpsCXmFmM14dUR3u7lMdKBlM3z9X6VWc5yVNU7g+sFD?=
 =?us-ascii?Q?myWc1HbtLVqh3aN3Ln4dXQABsbmesohUsXzLSplZLpJMca4Dtobwm35XzJli?=
 =?us-ascii?Q?Rext7DMB9qWADLLeAKiBUH7LUs3ZMFe3a7CxUGCKXZCCAh8b1BJ4wE0A8x0H?=
 =?us-ascii?Q?JhxQU8rB7l15lhL7FStBaT/oMQ9rYvqA+XYZp/1xte49aVDyBnVQGC35zsJO?=
 =?us-ascii?Q?6melBzair0NK+NphMiGcFCnMyI/V8KyQTSlawJjj32C0rOvXtCu+BcjETM6C?=
 =?us-ascii?Q?dDpcVoRZ4sfpkN7UTA7w5ZnXiu2eArNI4NOEL40vR2hmuEbWvZiOAqS6qJCc?=
 =?us-ascii?Q?GL1DaqdAEifXHT1qcg4gQu0P/rOuN1FK3iZWT+AO9/U3uBuER6KgTBpb2ON8?=
 =?us-ascii?Q?sHYUsDsHaKpstMubc4xCwRzJ8JykPCFIpHl5hWc9CEklprWPLJILa9pVt7eI?=
 =?us-ascii?Q?mcbImbI0B1Mcnqz8tFcPVJ+9E5qsntOZjixZhblT9k1qAMIWuNCAToCXkrkG?=
 =?us-ascii?Q?FHkxk/9XJl/V+CWUmWp2S+72fb4wf1nbat2Z2BZCtIFwLz1OF+zLXRsxU+LS?=
 =?us-ascii?Q?nK7iNFbjQdeIrB53qA4dU9q38KYKuoX4RagR0vzFcpgggFLAnI/XhjKINoHX?=
 =?us-ascii?Q?qjM1TqgTk7HsXIA0s2OxLnN/jOtPqQ2olpJobdw5q04v4aLIjzU3Qqo00RsK?=
 =?us-ascii?Q?IBfupOAhx9OO2ogjv2KUZYh4TJkHHJNT8WllHOjUYcBPE86N7+NqQdtlVwIc?=
 =?us-ascii?Q?sitZYQEnCNLhKqvUhKrVoGlbWvt+K/lg+5ow3JmFPTuI46F9Gqxo2dj0ljjb?=
 =?us-ascii?Q?C7EKrS+OK0ESp2DVRaJ95MQClujmfkSHvBamRqH0TP2qP933f5R/BXguztIl?=
 =?us-ascii?Q?KZMVeFLwaf2FNUO6gvflgRZHaOi7dMJBTjgdjHvvi9kA8IIFnA25pYOrG3r1?=
 =?us-ascii?Q?JefzijACitGDxaTsmHAgsBTkI39UIa1/qvTXVT7AJL485fPBn3UvldBIHdU3?=
 =?us-ascii?Q?y3e8HqZsFwo2MbRSQIiQRWGBychYIkZRccarw/ols6ZVJI1kAstIs8NSNxJC?=
 =?us-ascii?Q?XA2fxqIN3Ke04GgLAXKq7OXs36g6I8ZcIgPedEB9i2CMRhg2DHE78oPQ6dKP?=
 =?us-ascii?Q?JnKGWt7klV1O36B3Yr25wX5MiA1WqcCB5orRlxKZsttDqzC2YRJ4fcaDSv+N?=
 =?us-ascii?Q?jWkx32xLrUlcQR+uZ3KTJjbqGkJQ1VrZinZFQ/EV4/Fm08vxF2zV4pcdLrQo?=
 =?us-ascii?Q?wgZV+YZ635SOcZmbsrcmlF0g/vOtev+XlIiBEHP6Dki4moNopL/r?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d827fa11-c694-445f-e3e9-08df654edae5
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:46.5260
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OTZ1tr/tOqpRiD1znjDe1fruNLjUe+hlkfO/aSVGif0Pzz9R++278GQehDpyu9fNvgnbRHgqLkskjrcCqL8FGwaiYUnVlT/iBbulgTu5xVE9TqcBl6uq6JKEu656srLC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8330

From: Vladimir Oltean <vladimir.oltean@nxp.com>

The RX buffers are synced for the CPU by enetc_get_rx_buff() before
running the BPF program, which may then write to them. A typical XDP_TX
program, for example, swaps the source and destination MAC addresses
before sending the packet back.

The RX buffers are mapped as DMA_BIDIRECTIONAL in XDP mode, so that
XDP_TX does not need to map them again for transmission. But that does
not make the DMA mapping exempt from synchronisation: the buffer area
which ENETC will read must be synced for the device after the CPU has
written to it. Otherwise, on platforms where ENETC is not DMA-coherent,
the BPF program's writes may still be sitting in the CPU cache when the
hardware reads the buffer from memory, and ENETC transmits stale data.

The LS1028A ENETC is DMA-coherent, so it is not affected, but the NETC
instances on i.MX95 and i.MX94 are not marked as dma-coherent.

Sync each XDP_TX buffer for the device before handing it to the TX
ring.

Fixes: 7ed2bc80074e ("net: enetc: add support for XDP_TX")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index 60480ae0d779..ffb2e492163a 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -2010,6 +2010,11 @@ static int enetc_rx_swbd_to_xdp_tx_swbd(struct enetc_tx_swbd *xdp_tx_arr,
 		struct enetc_rx_swbd *rx_swbd = &rx_ring->rx_swbd[rx_ring_first];
 		struct enetc_tx_swbd *tx_swbd = &xdp_tx_arr[n];
 
+		/* The BPF program may have written to the buffer */
+		dma_sync_single_range_for_device(rx_ring->dev, rx_swbd->dma,
+						 rx_swbd->page_offset,
+						 rx_swbd->len, rx_swbd->dir);
+
 		/* No need to dma_map, we already have DMA_BIDIRECTIONAL */
 		tx_swbd->dma = rx_swbd->dma;
 		tx_swbd->dir = rx_swbd->dir;
-- 
2.34.1

