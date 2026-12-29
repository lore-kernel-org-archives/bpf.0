Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509333;
	b=hRFjdrJHTDjQqmiZJajHehyozARbSCmsv/2PUiZ6VGef+yxT4llzk1XLWHL9ovJ04yzg
	 ImRbpk5rFllqDZ8M6Uj91Hh5Js86kI4BJo8JmWgfj5LJH+uYgZjCIZc5N8ushrU8VmzfG
	 9OVgtdfuUHmFDji4kC7EVawvexcvPfLm3WAZJanqplPaGq1jDwGdWHyyqw58K3ls59Xem
	 nscgLlW324H2Er7FiLmwmlmuSR8vxnqbCcgxxlCupnOdiAwAYxtvbY3/KBNUWQyibSGRj
	 8aGCH2aY9rSNlFAHyJV75gZ1YjboPqUMyt69jLQrVa2USMR9QAqUEjSORgpI1YBGaVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509333;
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
	bh=eOi4Qogj2uFMVQA9EgTvD1LZcbwMguvfADevj+kORsw=;
	b=PyzBIYyAAW29/CHmGbWp4c0nyFLv0yxgGVZwcPsomXtjCwuS1EmQfydVCiTegwL4ny8q
	 7GMkKeVrOX/uRymhAWpBpUACwWJgUAttIiRxlSfBKGxwKVhpn4yxMlKBCXtybZJChl5Xf
	 7bLjYUIjb23PSiDbUG8ZQnyskb4jLvujhGoY7S5kH3HoZ/nUjWNw3nejQg7ey8Udsg4jW
	 bvQlhNBpldGYVnjJp34KmgBFD46KHDdwi95ZcvSG1WndnHGcLAnuBxd4k6G0lkjM932d2
	 +bRvbTK0Yxe5y5eszkSUsD087lqeD1akJBmjFWW4rlDeFOreO3MVKjusrCsXvbzX7lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a8llTQAC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.7
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013007.outbound.protection.outlook.com [40.107.162.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F94B606A686;
	Tue, 29 Dec 2026 01:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F94B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a8llTQAC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BWkAYTL7WI7EuQSFEoDPCLjQWyhzqa2cCVUyzjXt12jrr6jQAyuMeBW3TsfZ7zbp5SXHX/oFnA2PACRUuCDbHjmlSl0XKitQLMEHg2gxvzbOw3zKLrizMN5njPg8o+HEJP9ma6bQfPpTKKZ5d3Y3eGn2E6Wlw1LtqDT8O6Yf7fK6F5IZ3kL/Bhuauuphnl7j3Q9+5CG8OO+MYiPC4YCw1jqnkcMDq2DdTHir/hSXk6azxAuXzdmrMxbnkJvrt9iA4oyENauYjAi0jQI8YVr10vgbHnh7fJOFmxrIja8FmOmjZz1GfTZs8M45iRBek/6gwkU/Kg0G47Qm0pDP8b99PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eOi4Qogj2uFMVQA9EgTvD1LZcbwMguvfADevj+kORsw=;
 b=MuLVWOzozzmm6pN+HeqbIjjAkudM2LKnickrJk0xUCnmGQYvX6MkebMyd2kk1fAbKjVlR4WsIP2dNGASsMxUBGf7OhXRYBmN0znt5C3ewEbJrEzh9wOxHA6GuZ6dUGGSeQQg/DFIbiIpVSRGZQSA4Xpa4g1xb+vzf+hWyhnhZzl3Nm1OyUePEyK9eYjh3FpNrAaRC8ZJPsKJNxd4vySRycYOUQopea/COLmmsyyhlffcO8Z44ehapdysUxQvCZ33CqtEiSNPi9+HssUTy4Ducmx1cWJujImsLKNAGRB9L/RB71TGUwOc1kPiwFEP/uvqfC8tUDcsZRYXHcazP8wZYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eOi4Qogj2uFMVQA9EgTvD1LZcbwMguvfADevj+kORsw=;
 b=a8llTQACdLZ/RRZO4xHawB4mhc+244HZ9EsRQNlwnc9rIUXmzd48Qx0/aOMVS7AQgM/p30UKZBCWM9mOR2xT6mmXps1QFGiaP8TYLl45uMdUtoF5ORHBBHkK2SOBvkUB1DYScENCLgQGQV6KGsp4+MtGJP6hTjNZfwv1dK6CCfUq7XmuM5lge4CW8cIUKSo6+Yxmqc2ZIS9KOohxEcgecBUgn5qxjAwtEaKCyiSgsEaefjB94NzzIO3kK+Kt31LMZfqO6LUj6G6HtmqDvpHYFZnguIvYuRpSAgiP4K6LkhZ60v1jQiUhuFhswSdfVJfN34q3HvymhKT/afZjISX1hg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DU2PR04MB8504.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:29 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:27 +0000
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
Subject: [PATCH net 04/11] net: enetc: scrub tx_swbd when unwinding a TX frame
Date: Tue, 29 Dec 2026 10:00:15 +0800
Message-Id: <20261229020022.2017011-5-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0231.apcprd06.prod.outlook.com
 (2603:1096:4:c8::23) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DU2PR04MB8504:EE_
X-MS-PublicTrafficType: Email
client-request-id: 337e720f-2eb2-44af-929d-4305204c9e84
request-id: 72b56b1c-68be-4912-06ff-08df654ecfc1
X-MS-Office365-Filtering-Correlation-Id: 72b56b1c-68be-4912-06ff-08df654ecfc1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|19092799006|261223233116899003|18002099003|22082099003|921020|10067099003|261022075727099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	7LV8DBhAwlRprC+ZL94bqQqin5tdzTMDTOkfg5KBhohOuAOqwQYILDUFLWIfUgDZbC8xtUvvuGLC+avnSS23Hsp8SOT6Z40tAaAlkTrBu8t7DGeoT8kKOeOngaCsDO3uL23PFT6hE4qJ2SJWgLWj77ACKzEfSr7s0tnQJseJkYJ/fBymELV/xWymNTmvzQb4CP07VfdBbBpY84wJnaFy/MGZCDR3xLdeed94pXNsWvKsZ54ooZF5oBmbWLts66di2mQ1fDI5Mfr5zpuvfHcS/CGWmLaYlrKTV7sgAQExjQKMq1ZIxlp4Fz7j+Y7pnIVqffqdKDaVCjzV5+EkWbTHOKxilztk8kZ59GF4C3+DId19w3lABPb+pTmwPTVovuO0MI+UGPbor1XsoY0qDWFssv16McR26AULRVRksCEAWpxvRDP+pl1aNfuEUin8lwXy2nxZFLsG8/4LBU7hM7/MtTwCe1zG1iuFrc5+b+oI4DNg5nBQ+eu0X9pj0CzoZsU4im6DpbleSCtMVQKHUyfsJ6NUJMHGW9Z0zZ9sDyxGoNt3VBUez0aaD13omf/Cxud100PJj2dtnHy1xxFH6yxmYMpQ/VAzEfZU5fm+mVzo8hefmw0O76dU9LWp45/INdouCP+u1tyDEL1ZWpE/KxZSoNyFbmdXuPMwfnym2anpd+A+KDPSfuPqZo3wuFcOvMDIxwviCqArFyUpuARQdx4ZAQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(19092799006)(261223233116899003)(18002099003)(22082099003)(921020)(10067099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C0hOcieAA1stp1JgGYujjH8KxZcDq9a3eOe+4aPGqe5m04Q3vFUOPDRXTcXY?=
 =?us-ascii?Q?GjV5FALw79vyxAf8GqQMTw1XAC20Zdv5SKKbCz0vghWPbPJlUeDtPySiN7Rv?=
 =?us-ascii?Q?Pkb9ZLWmIFKiIQBQOXxXNM9loEY+0yaoX+SXfaqUOAaCGZm5fHsUM4oasikB?=
 =?us-ascii?Q?W8LHw2F4cgAUrwxWI0UK7ZVF49v1tOrD+Ns8B4RglqLRq10i/0pcT9ohHlGB?=
 =?us-ascii?Q?QpbTxnB/TUfg0VMewyir7xcQn94cEM3CVcmBb+yChabUFEPU9NuGIOrYUsDI?=
 =?us-ascii?Q?AgXYKbF+5adndv1qDzt1uNrgK2+UNajW0qVbdf24s6Qf9n6StLKG0ZAfsQXz?=
 =?us-ascii?Q?MdKsonHdcT2OVCqFgBieAM2cL93xH8hNBh4pAXwWniXutfNsa4oe7jOnWjrQ?=
 =?us-ascii?Q?scFsq4LqBiREQm2A/AjLIkh3VvXpZWq6GSSz5HtgOuGGeHDntM+UhwxEPRGC?=
 =?us-ascii?Q?esA/yRvZM1mtdnbBUqaQZneb+0hY9kRjWmaCxXtfHhGD2uqzH1pLh1+b0NN7?=
 =?us-ascii?Q?q7sj26/vzXkTFD11lQfxrfEm4qxTwVLc1RWFSgQlXUHIAsKMF8x4DNbQK0z2?=
 =?us-ascii?Q?HG+zr62UCliilujc9a/ga+hrM46s4R8GHS7r5VQy69+mA7MvWYdNFsWGyEoH?=
 =?us-ascii?Q?K2nzIyoZxlyT7uBIhnVLGbHgjcveGPdriBVfU8yH7l5P1I5f1qfdI/F0fPvg?=
 =?us-ascii?Q?Dq0ENOY8TopDg+neg2zcnceecEou2GkTrIgcKXry22L2FvMbiBt2W5qn9Z7k?=
 =?us-ascii?Q?+JRUqJ0+xnaI1OIE4ymBQFROikvkCAulvviyyrGQQTABbpgyLtDt4A2s9e0v?=
 =?us-ascii?Q?+0wDUYOMOUKqahB0hyk2SE3kN6qXHYLwi74ukKYgweB7+8HuQR6kUa3vLB/p?=
 =?us-ascii?Q?h8TcZctpzNFpKUJCve9jYHBIprQ4cS/BdD8G83v7050dmemWjXStaNA2UiVR?=
 =?us-ascii?Q?A4mEvVOXiRcIXWCyHefM/oXPd4X1k2CXZ6EMQYGOGLEQowWcZSGOik8WD06S?=
 =?us-ascii?Q?1MnyxG3XG+voEo+M5gUm3rTVWDQEFhXsu/IV/a3HdKnjvq9U+Ym7WqizTVYw?=
 =?us-ascii?Q?YvXoAIvg6qQwkuVcb1LpxqRo1B9+u0Fzzylc0Mi/ViRNBg9Aa+2FTRUB/Qnr?=
 =?us-ascii?Q?sMIhoT8shkjWEFQa+viGsFg7LneHTgk0wsvSjLEn+Zwkkd6tnym9tiTyyChv?=
 =?us-ascii?Q?NVjpxLWJDtLmY8BJxlr7WLxQSgeiRkkPQ76voZBT3J8yMt7BDErO/i+bXn7T?=
 =?us-ascii?Q?XTcNIT0d/hFTxwKSulYRJmfqoAat/vFDYrWUVxAStacxNGpGyOOAefyglONq?=
 =?us-ascii?Q?o3ffnAn0sRK0DEwOjK7rje0gZ0ydrfhw5f5yGfz8AAvieSaJJsmq+KWMV8+H?=
 =?us-ascii?Q?6pRfAwEEH4FGxIHcezEIKqnA7kmdUqPp1LepwjO2hkYpa8DpPMARihYFWC+3?=
 =?us-ascii?Q?MBvMBDfEfoh2nieJe92XPNq5CGHie8j8GK5PMFjobzuD7jRR6rg/TPx8hgoR?=
 =?us-ascii?Q?0oay1cCySZXU9iK108NoyIm3GzzwjqESBEQrN6ScHVG39Q4k4JqfWU0e5Dhc?=
 =?us-ascii?Q?LkM+SmlPmBzu5nWzjkBZv23YqNm71g2jzXNWQ+mxomN66vphaTWefYlZg9F7?=
 =?us-ascii?Q?nQw6O+tIgTKKaUi9gvhzor4ZrRr/+Oz8TQydi4fGNxCXBfIfgujOC9+Jmewv?=
 =?us-ascii?Q?5LTucOaZpo98f40FFlfAi89KIcdXEjJHokkww5s+dMd25XbD5Ah1p/QpXtGE?=
 =?us-ascii?Q?NJlAwTNbjytoNlt0D443rk8Cdi2q0DVCxn8EX7aWNjLARQOw/VA9?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72b56b1c-68be-4912-06ff-08df654ecfc1
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:27.8325
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FubytFOsl+QTaKqXWjwTZCfhEdrEzS2X32k78fV7Q37z6WudwTCiUI86vjw+WyG72l/3dBWbo3l3nj8zzSUtWWYYP4Aszuftf3S6/4CE4+vv5yftK79p1BuuONR3vnbx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8504

From: Vladimir Oltean <vladimir.oltean@nxp.com>

enetc_clean_tx_ring() zeroes each tx_swbd after cleaning it, so that
the xmit paths don't need to reinitialize every field when reusing it.
enetc_unwind_tx_frame() does not do that, so a DMA mapping failure
leaves stale state in the swbds of the unwound frame.

This matters for software TSO, where a frame spans several segments
and enetc_map_tx_tso_data() sets is_eof on the last data BD of each
segment, but never touches is_dma_page. If mapping fails in a later
segment, the slots of earlier segments keep is_eof = 1 and possibly
is_dma_page = 1 (left over from a previous frag BD). When these slots
are reused by a later frame, enetc_clean_tx_ring() may then count a
frame end in the middle of a BD chain, and unmap a dma_map_single()
buffer with dma_unmap_page().

Scrub the swbd in enetc_free_tx_frame(), like enetc_clean_tx_ring()
does. Also make enetc_lso_hw_offload() use enetc_unwind_tx_frame()
instead of its own copy of the same loop, so that it also benefits.

Fixes: fb8629e2cbfc ("net: enetc: add support for software TSO")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 21 ++++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index b9e083ac4b84..d84860c9ff9f 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -166,13 +166,15 @@ static void enetc_free_tx_frame(struct enetc_bdr *tx_ring,
 	if (tx_swbd->dma)
 		enetc_unmap_tx_buff(tx_ring, tx_swbd);
 
-	if (xdp_frame) {
+	if (xdp_frame)
 		xdp_return_frame(tx_swbd->xdp_frame);
-		tx_swbd->xdp_frame = NULL;
-	} else if (skb) {
+	else if (skb)
 		dev_kfree_skb_any(skb);
-		tx_swbd->skb = NULL;
-	}
+
+	/* Like enetc_clean_tx_ring(), scrub the swbd so that no
+	 * stale state is inherited when it is reused during xmit.
+	 */
+	memset(tx_swbd, 0, sizeof(*tx_swbd));
 }
 
 /* Let H/W know BD ring has been updated */
@@ -882,7 +884,6 @@ static int enetc_lso_map_data(struct enetc_bdr *tx_ring, struct sk_buff *skb,
 
 static int enetc_lso_hw_offload(struct enetc_bdr *tx_ring, struct sk_buff *skb)
 {
-	struct enetc_tx_swbd *tx_swbd;
 	struct enetc_lso_t lso = {0};
 	int err, i, count = 0;
 
@@ -906,13 +907,7 @@ static int enetc_lso_hw_offload(struct enetc_bdr *tx_ring, struct sk_buff *skb)
 	return count;
 
 dma_err:
-	do {
-		tx_swbd = &tx_ring->tx_swbd[i];
-		enetc_free_tx_frame(tx_ring, tx_swbd);
-		if (i == 0)
-			i = tx_ring->bd_count;
-		i--;
-	} while (--count);
+	enetc_unwind_tx_frame(tx_ring, count, i);
 
 	return 0;
 }
-- 
2.34.1

