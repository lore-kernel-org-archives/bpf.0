Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509340;
	b=AfsWN+JLkAnHBpm+nY0HCIshS0oYm0DlnC+hHd5Takwsdou+zSmehp6gXoK03lewLvJt
	 LFRTWa88cML/aDvSShpiZh8WuN2CkAtokpFlAbC82Rf+fCxTfcuo/8FWZ6Rs6MQRj9Ra+
	 ejgkJdvSV8IK9KaXLC4QUoQJt52MV239tbZCpSgzsPQGqOYC8iWdSWOXpToNML58zCmXF
	 VDVtnV9+0AloSFZZpZVVDtavXBBC27sYpeNVaRaAkoLERqUM9Sgs9mpSaU6Emelm0haiz
	 FDR31HGsuvGH8fcZg3WoX8dXLiCdahQwJ21nx5F4pr5ir+rNO6k/PlPtK86EQAERdIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509340;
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
	bh=tD9Gxw+Q33+TfLRWOulG9ps7PB7+zeNwn9rgefQLc4U=;
	b=LSqNxPTs050TqgKbdupXGlHCH2nl0T+7fraBYn5rYMKWG7Os5L2ZEAfFp5d+8r4+j0EE
	 /fsSOQypvexgtVN4hS4MDeQd21eqgiS9BdyXbOE2dWPMEovYKda0w+Hcvs0Qpmc7MicCi
	 zKO4ldzqcGypSs0zvQOr26lTdQqOm6FRNjtpZVnmYLSnzJQN68BuDXX7vPTgTTzOjnTb7
	 /f0ikPxwgdKPbJtLazK/P/gvaEf0yJ26kmSvfDJe/BL+22iOL9hDFKtNDukeRPOTogHnJ
	 c6jKXBOe6MAIREfDlQiaEuipOhZTnzqK9C92i8i4NaEYaVeNv0IMJ7RY9WzPQeic9kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d6dt8llT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.42
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012042.outbound.protection.outlook.com [52.101.66.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A7D606A685;
	Tue, 29 Dec 2026 01:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A7D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d6dt8llT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P3NjgfesvhokQlhv9CzwrMPXeaqzI91+Q66yES01qXW7UJxVLstyr6TKLVDSf2TgJNM0vcfMYjg8+V9P7O9ByyIA8/UrOHI+VZqmLXhpUGPYfMsb8+5o3h2uc9sW+79Zyrv/ufcQ0L80WA69W+hlTu2ObH0HHTkXWfFrOB4JzdslZflPI5qytSqTgpHUtufg37F4b/qu4SP2mX0DeiYTqtDXafZC2k7iDAX7HEZUdx8UJNMbjYxtTSIHvYg7V/AkBhmNq/PTHfphF0IN5oHJpJVLQVg0Hlb8jHxgZfYU71AukQLP1KJ0TkGEeHi9NB8z8eHU1EQDZwd+n4TxWwhTTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tD9Gxw+Q33+TfLRWOulG9ps7PB7+zeNwn9rgefQLc4U=;
 b=JrXEi3Y8jlbfMe2uGjqRq4IJHs+14QKD1GthBW3nf3fBXrYyLgGGhPz6G+H7XAUl63MnrMkTb2KCZ5JofwzIkzhULrkUYrZ29BnSh3nyZmSBjk2oQi3xXqBLmUbUPJ9Z8E+y9KMvbsh+UAAaliwU1dIn5B6M0e2pYm9U14IqJxyCzY52tC2aG3jnF4qTId1eA5fSK8IlKTd1cyn8+Of8sAa0hfP8iQse1u3SlegfEvCNyqyRD3wKoHnbkNKfGa9nEHXZVkDs/PGswmkt2XiBL9ZQOcmAdKC/kGLymejPazIZp/7EHsCjqygMTe+fXUkoaBtjIOfwHlq8N0406VV60A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tD9Gxw+Q33+TfLRWOulG9ps7PB7+zeNwn9rgefQLc4U=;
 b=d6dt8llTVyNxbmODAAjtGbPnaC7JLRZDv+Yp2g5C9Ai4WUK0gBS9owOzZVWXHVJRKvAsghAJ1bO67R7oye4GNXG04AZH/knLQHzH4JPXWdnF4txZ1SjWHqkteinYOcO2rV0bEaF87L8TlpUCLK8V6ymsw07Sp9onzgKcgE4S6qgriR+HokIQdTHtxXQMqSG29hFi9D8euQS4kubwGWO17ZXU2f8LNcOIC3SEj+Ng6/UYL+/03V6wY2D+F8P1Od1/oCNfjYu3NZ7ARQtUZviTzNABLs4soc14QL/1zO6pFepv6JUMT2Z3OfduXFAm2XEnzuPo6LpoRcSaiQLrqXbb5Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AM8PR04MB7857.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:34 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:34 +0000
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
Subject: [PATCH net 05/11] net: enetc: fix leak of pending XDP_TX frames when going down
Date: Tue, 29 Dec 2026 10:00:16 +0800
Message-Id: <20261229020022.2017011-6-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR01CA0182.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::20) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AM8PR04MB7857:EE_
X-MS-PublicTrafficType: Email
client-request-id: 75dcce20-effa-4ca9-9e34-c0651183f2ff
request-id: f5b8c352-881e-4a98-ef59-08df654ed366
X-MS-Office365-Filtering-Correlation-Id: f5b8c352-881e-4a98-ef59-08df654ed366
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|366016|23010399003|19092799006|376014|7416014|22082099003|18002099003|921020|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	SWgwCZ7JAeks8QboJ+2dVZb3dDsAfRBJq2R5Z/WBVhceTI0MqmWbAt0kFjtlxN1eKfbv4UxcXcgiZya0XIRSEpIrLuaNfGpMCHjlnf0Lno55ts+OMyiAEQIHkARImQyMW5P1wrgUS4oXgpDeJ/4WG7Xhoo3r7i9CnwQVj2RGjXkgHGJ6QZlGsU4opG/xV+E4AN/R+kIhN4C/MOj3nMu7kZ4x2oc4hHI8Afm/8mLXpxK8ofp+UMEBIzsf3cWviX4bqr6zL0z3qMKakKDGNLDcH4QkGgHP1aBHMLzhmz27Gq+1b3gcenpbYD4TqsMKFOLqiDm5jfRsqYEy+UJzcaEQML/hB4V5tGMErjFwTwcnUUSvasPg6MHaOcZ8JKVzrmFb3Om0DiyFbp3ZZOBJI5Yg9RuaJlNEpz1oFA+JKB6A3MddF5AtnYI81dJTuxPQpSAqq1h5tCFgXDY0CVhO/nArWQ+95bKYhxiJ9ZXWrZBDYm9wg6dc9C6vZ3cHPcP4X4Hfm9hTpDB3TdDNg0weH0Z6JZV5atjrsE6t9yd3FmmYMhAReXMitBW7o5kUSDugbOfJmPjWQP97q9JsfWGc4AbN4cKE5Wh+z4JkyhRVsnynWiRrKWsUxidkNEmaEEGDqFpiJrpGgo8UcpgsbDUtFiCIH94YFLvK8a5yY58IFOuvGjX4kDoy0XQ3ZlPC37BWJ7YlMgNEavBHv/JjoYPcaZivLA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(366016)(23010399003)(19092799006)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ht54fnRBhiyOURBZHMfqHGVjNrWBrD6/gnTDJKEPacjP5mXPCONOrmvfQ+u4?=
 =?us-ascii?Q?jaLBiaLzICB4j0IgXvHTlXC+Kwnblfo20KqehScIG2wY/hu8FEEu6Ey6w4fh?=
 =?us-ascii?Q?8FrmNnefLYBDMBMomS0mEYCay097T8lPmK9CJxxgt0jMrwdUqAZpy89H3ldM?=
 =?us-ascii?Q?84msiI8fOS+GomfGtqw3h+DNzgQNGxNNmg/cN7oSJjibh7jr5HcIqI9ueEU4?=
 =?us-ascii?Q?PlU4qGFNXJM/fhc0cxwQwD5krqoC3AL3ed5tjr42v3HImUxZchaHTyXtVE6F?=
 =?us-ascii?Q?87Fe12Dz9xgR4hopVFsAsc0TcECvsnpd4TfG57shKMCPqjDF0XQ/jljZkYIW?=
 =?us-ascii?Q?nPddLvKzn5Q6xpKdyC6v4b5i9hcW+mXDXybqv1Y94pqKNB88ky1dqvffLXX/?=
 =?us-ascii?Q?MeWAQExMZqQ8KM/RFRmKVv0Q6H+Wx2NHqVDJpinHmq92i5M+36rvMgItIFpo?=
 =?us-ascii?Q?1NvMFeEBxa+yJnEVrAJTjSewr4Vwna93fHqapN9pfL/KHBm+66uFXOhFuc9s?=
 =?us-ascii?Q?lRoCNKfQPan/NWON+kHlz++vWt9xS0poPSfn2NxskDdBdZNaneqppXT+W/ym?=
 =?us-ascii?Q?rE+SMO6CkRQrMpVUmOPi1nsFl5LYkG3GuH5bcj1aO1wEbyJiKi9jB2mEBvew?=
 =?us-ascii?Q?xklgvOuEgQlkf70rXFxiP6CtBGIYUT6TNSFbtvdJCL9YX4z9ELVA7bSxpRWX?=
 =?us-ascii?Q?HgVoaOgFZMn3X23d+WbS1KgNCG1oEIx2eFPnO5ir/MWgbY/timw05ZBElAQy?=
 =?us-ascii?Q?s9quWgpDOP9OMEpcWlnd0NjQJDFD/VAuNInfpaS3rfI54oRT8q8ZlbJT7bs4?=
 =?us-ascii?Q?+zX/hsr868z03YbfwWeGijXTZAPH0TLucBPdMXQvAkHL2MK/6FDQj0MTi+LE?=
 =?us-ascii?Q?USQAcHyWFfbzPEtiJkB8AVJ4oQpaHBD+9YAViWVGQGc6qe331YMm2pdLxYj2?=
 =?us-ascii?Q?hQSZaGcCjO90vhxtM5xE39YWAhLxhKYVm681s3aUGtWjufqAH+RsIpfyuTYN?=
 =?us-ascii?Q?8kRn2h7yGkUrwuT+XSN8SnMA4Gv6PSivhk0sgWfgFQWHmbQfxU7VvJhQv+7i?=
 =?us-ascii?Q?yUblc32hzUgdZalr1vhv8Jb4rtkLvyi6PHwNmAKVYLh9TlEX3r2ocSoQmPxi?=
 =?us-ascii?Q?jgK7ztfwEIkHLZoC3gc0uNcP1eueOF2XQvGqEEXejIUSXhaXFsvC0nv+DMzu?=
 =?us-ascii?Q?6QFx26OVpxOkTH41fqnnbUwNyErre8ECZ3/oV4ohx4xv4OjxHPmMWeOa0fpI?=
 =?us-ascii?Q?z92BPuF2iip4vsz9lzivzhHF5SIJZnjuqVtw6tMFGu/dptv9SmCATpVkcoHC?=
 =?us-ascii?Q?CjC7dJXjEQ6Ssr1btN6ogQIFwaRVl4v1g2t3XEyPwLG998dS18ICqrDDYKxB?=
 =?us-ascii?Q?qRpY6q2q4lEk4IZsbnEWPrNSUg80SH6e6XbqS9GknBKDXc33WDKBDJoER5XM?=
 =?us-ascii?Q?SDJxmIOyvzuqGo6+A9C3SaOvpgI6HzL3E8qOrMJDmsGClqrRRC67jTg+TOfo?=
 =?us-ascii?Q?gFdMNdsiH4oIcfibRsPzd8CAowIlJy1R9m47At9rnQUgmbh/V/vnxBoTtUpo?=
 =?us-ascii?Q?4UV8si5US+KS70ScHudub/oRnjF7t2Ya1trd8nRIJzZeFUCj8sH+PtUbS3MN?=
 =?us-ascii?Q?1fka4C8c8E5wb+lvsLL5xByeG0SE1+BtDWZ8SBCEXaAVXYHqzoYMnZ23iL//?=
 =?us-ascii?Q?PbjtZZhk5z/Ite5xvWp499TX4Jwv+h3Asa0+wRrlB6DcmatqrTrzLDq1KMoD?=
 =?us-ascii?Q?qg8XI0g/FyJ6Jb6Df3ADXYWrZj9A96lCuB/yBjGXV/kST5d1g6cP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5b8c352-881e-4a98-ef59-08df654ed366
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:34.1217
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uHECYO5em0ciBl0GEWY6qeZD/CD+5WVBnN1ygIsQhpg/+Idj7IBm1OFyblOA2ZuO2UdEzpD+P0rfZkUzLreRmAAhn2KLaPuWmOTraVDjVagV3htzS9MkpxUaynPUmCD2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7857

From: Vladimir Oltean <vladimir.oltean@nxp.com>

enetc_stop() calls enetc_disable_tx_bdrs() and this abruptly breaks the
natural flow where enetc_recycle_xdp_tx_buff() returns XDP_TX buffers to
the RX ring.

There are two problems. One is that frames remain stuck in the TX ring,
the other is that enetc_free_tx_ring() removes their DMA mapping but
otherwise loses track of them, i.e. does not do what
enetc_recycle_xdp_tx_buff() does, and leaves the RX ring waiting for
buffers that will never come.

We concentrate only on the latter here. The RX ring refuses to refill
itself because xdp_tx_in_flight is high, but after we bring up the
interface again, in reality we have no buffers. So all ingress traffic
will be dropped.

Fixes: 7ed2bc80074e ("net: enetc: add support for XDP_TX")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index d84860c9ff9f..43d07d43c973 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -166,10 +166,18 @@ static void enetc_free_tx_frame(struct enetc_bdr *tx_ring,
 	if (tx_swbd->dma)
 		enetc_unmap_tx_buff(tx_ring, tx_swbd);
 
-	if (xdp_frame)
+	if (tx_swbd->is_xdp_tx) {
+		struct enetc_ndev_priv *priv = netdev_priv(tx_ring->ndev);
+		struct enetc_bdr *rx_ring;
+
+		rx_ring = enetc_rx_ring_from_xdp_tx_ring(priv, tx_ring);
+		rx_ring->xdp.xdp_tx_in_flight--;
+		__free_page(tx_swbd->page);
+	} else if (xdp_frame) {
 		xdp_return_frame(tx_swbd->xdp_frame);
-	else if (skb)
+	} else if (skb) {
 		dev_kfree_skb_any(skb);
+	}
 
 	/* Like enetc_clean_tx_ring(), scrub the swbd so that no
 	 * stale state is inherited when it is reused during xmit.
-- 
2.34.1

