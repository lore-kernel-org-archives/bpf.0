Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509343;
	b=VLnJLWQFfXueSyhzaUheWzGd30c0vVtSSSqTVb1wYrhoePtlD/l1sOn1Tub/hRS6fvob
	 NyfvvG025JVo4GCWfkxdfTa//rVybCn5035UPFDPwgiMK08MErOO/F19y6RBkOZzlU8H+
	 Km02WuqzkTtKaC15QdmfnjoQW9+keB10DPb/fNQNvWQ5NfirvkS6I9uMg7VReFfmYzAAz
	 U97zBLw3iDCtZMcG0hg1grOnRgKFb9v8BzU9Na72LbX0EPhdNKYfR0SXBpY9TidVuE+YQ
	 ZGUkUgLcSgZZ4Fyr03ffJrQg/1F4EVLmkmMRMIO9j+OlM9QYatOmpKKGBs/zW98oKeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509343;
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
	bh=3Hm/M/ebxrDtGKYPNbN7mGSg6yKOuOjPJmCg2SYtYHE=;
	b=eGzukAx/SatJ05fY4p2hUGJI9Qdr4i2H/fz0w3r4uOrBYaLijCFjAXeWaYISgaw5z8C3
	 ILd3ePnFlxuxLHWgZ3xX9+3pWnIj7VjZOw7yCnriSKIHnIc9yYK4A41KHvEbNe/9wfVsK
	 X8DXZOgtak2jUH34zo4H9KlZL51u0WBIaEjs6323S8kvR6b3QK9vdb7CwuB2C/oZ8yV1G
	 qTM0sh7phnOutLMwWrLgeomZ68NP8/Th+gLYL/64yC/AyQ/p8tawi2hPeaMmoO7JyXotG
	 4hINvh09zgsM3kB4D1vIa2VaxModztkFNIroYSLD92fOjyGwCGAIZaUy7/aqmeaaBzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GSIr6PW3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.27
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010027.outbound.protection.outlook.com [52.101.84.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D9E606A687;
	Tue, 29 Dec 2026 01:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D9E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GSIr6PW3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yjx7CAsCRgQF67Az45H6T4N4wvQTxI/nYkq2EwJAYbzuPCYfpQhh/CIAGHlWZhal18XpC5NPtM7u/10mvToru31Y1xl8dQKPzqQxG9uKXdaww6RuRIZYBgC1RWMt0/U0Z6dWLHMtUjon6Y3adMHE9QEkLeJQPc86FdyX8tgJpo9/ZpZjy5kgJz0aaCQgBsDmEkhbwFmbjRIrqqxGpbgDQEpRdjdjV0Ohq30E3H/+ye5wdKhamfDcl8ORPlGZaVeFJfj3AFwAwL3iMXMxsLzLHqrxx+9K9+hz6r6bagemNKUjosy+Cbrj7o63UMQZFZe5fKmlSEsVfd8Xm/W3XTIFWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Hm/M/ebxrDtGKYPNbN7mGSg6yKOuOjPJmCg2SYtYHE=;
 b=NPcvXgzENaQScnMWo/mhfpLEq4QmhzoqZxtIdGHcod+ZD0Br1azQhzY3NEx0MdDubE24uSGz2SC/lr7Ne3ycP0pt07v5o41czdCwNrHZP+IIvn7tY2CQrFh3e2+NGqQfteVGqvJAWSJCuwZP0uLd0AhxeVRq5KJNHv5MxwlZec1iAsvSHRXM3wcVpgW6amVdUFqQq6vjHVu08IqlOz+YkZ3/qVEF39UWq2huVPNyMpWsfeqCh0JQtCJJ7VLtMyHTo99jLO/SWX+7+Gv6r0gYQCXHmgwBv06fpuv+gpPVVQbXpi29qD7DzIMVj4mrkYsi9cNnH1b1h6tIbDafvO8O6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Hm/M/ebxrDtGKYPNbN7mGSg6yKOuOjPJmCg2SYtYHE=;
 b=GSIr6PW3xfbOW5ilH8d5HPhhy7JhvZh0AQdKrbRcn4JeODrZwzhiR+5fU6Tw8FAa87mBZytKtleQQccc7JoKxasTvRz6Zrh2hzg25dHHdzrJrPiqtjfVSxkRiLLzUCToF7+fym6Qc1nA255eO8nxiHKgfEYOmdaLcqFSoxdUV9vNBg9NDnPYVLWy/jCrahoy4TkCQipcPA5niiXpRTy35fakrPi8TiTiXWfick/Y5PI/9gHRczDNRlQAsH1vU8QlAaB3A2ipTjq0LeZVwjXlnB58fGuH1h6pPQpNw4/tfTHpeABr9YFYC87KePSwtJnBByDLd3zIpUxg7h3zcw948w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DU4PR04MB12346.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:41 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:40 +0000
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
Subject: [PATCH net 06/11] net: enetc: ensure enetc_xdp_xmit() calls enetc_update_tx_ring_tail()
Date: Tue, 29 Dec 2026 10:00:17 +0800
Message-Id: <20261229020022.2017011-7-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0005.APCP153.PROD.OUTLOOK.COM (2603:1096::15) To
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DU4PR04MB12346:EE_
X-MS-PublicTrafficType: Email
client-request-id: db274742-0a42-424d-a951-2eae9a28329c
request-id: c7189e2e-2c7c-4724-9466-08df654ed768
X-MS-Office365-Filtering-Correlation-Id: c7189e2e-2c7c-4724-9466-08df654ed768
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|7416014|376014|1800799024|261223233116899003|11063799006|56012099006|6133799003|22082099003|18002099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|921020|261021121427099003|261022105027099003|261009223027099003|261102130727099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qBeyOZtzE9ovMzDpbuRCRpsXVGTZQrdsLeiLn6Ykhz4cX0V2yc/MeqPWWRmFoUhtQ+cNVITfzOc9Exf9s5MxYzaJ+SlqObFT/HdgY8WOHGM9hvDzqJ+2i/IXDS+3DzilBzZl3MRMALF2aLhtLRj8yZZ/PgEzXmXmrnr/8NYbmrwxrTD5n4WgCGfi3ih567GtVKZ2fUV3t6hXYB0xh9X9FSwo+xcQi5cMmF9J88ySoG3YB7Q2LXlQnjBTMi7uXyy++7xM+Wbk6MspZNouzM99g5BftajBysKYQr7bA9STz65F1RNpFQq3VfOGLAvxNicuz9MxJkBt/Xd/Nfg40rt1CREsznqP5RsajDl2isyRrE7EaN67M2cvUUfQdSLvQ7bUUstXJnph055zFLScOq+WjYMuB/Ry5pBSuNB/exIL4seb72hRwcsePLUxCzeXRnwWdiPnQpN+DZGNN12mYZqBKoq7fQdMINg6YH04+uoWnlSYSH8QRglydVDPXqqBj4o83AfFH0yvMTX2IAS5x9r17v7+sJKtmdmaJVnBKK0oZ5MXq4X0RI1dJnt/HN1uvuQwEeFoclXx2jYGsPzJGDXBWoz2rCILWnYqtPAI/2cfJmBnvFvhAdzm7FlKaLppVtBZkp1krGY/9Ev/l22kx2r1nG/Z+kk9zpm5kWj13jtSh8MI0FIffXFWQh7I9xhAX9cwf8aIIImymE7e4JKBXScenA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(7416014)(376014)(1800799024)(261223233116899003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(921020)(261021121427099003)(261022105027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?apQCkBCNEqMoIkJRwAv19CYiDhYHruPLnAeUQW9GrRj+Jwyk9YWIpFuw0b3r?=
 =?us-ascii?Q?EO2fXvRw6HHEdfaUJ4j1K32iUo8BFPlsO1YrWvsWB2lNhq4TvKDUlH34OL27?=
 =?us-ascii?Q?ITvZVLBxmrc0eUnxDUsmTHx1YtIjZD9/f+e8/N999QNa/Y6gqfmX60xKekRe?=
 =?us-ascii?Q?DSfZ1GUslAXVAomwCy7bS6QcFXMdrWoZxwMfsKYi2cJIXWapKIiDgkrQOl+S?=
 =?us-ascii?Q?IX0PvXhK3B+PXKL8B5VdfPYGolBgOIk/NZXZjM9v7EOK3SqRGTYhwP6fhj21?=
 =?us-ascii?Q?KMdA3OKhyBbPfrENVNBQ+Nn0AvLCAnSaDv+0nYGhw0SRu1IY7aCzS3TmCfTH?=
 =?us-ascii?Q?VuXAWp+G2oHI81oIprKqJfQBAnhBJbBXHakPcVwi7c8yijJYh7Te6kgney6C?=
 =?us-ascii?Q?K0QElXUTJOIXTHB9xY9QTCOoiCu8Mc/ZJRRRhpeywuWWyfvdoomO93Bt7zxo?=
 =?us-ascii?Q?SUbG9nGN765R9E1HNMz9iAHChRlIIPHWkJMMLzDkug+MZZi0xtU3QDF+JBTv?=
 =?us-ascii?Q?Tf19/LiM0054q7c9I2QAJZ8er0vyI6oGdOQfMSfHeAfi1P13qxgT1iyUL+wS?=
 =?us-ascii?Q?kEPsETL/15xaueTjVGqX6JYeDlDxOum3hJztpXZdkjMGAgqKx+rrCgFOVuhr?=
 =?us-ascii?Q?B51JFO+is0A61dnYoJlgcupWd5qWyM7BisXzuXlNkI5hbdpQIDKTdQUxE9E0?=
 =?us-ascii?Q?i0MJT+MkDt69jIqdZDjwa97GRkPknwamnMlB2FhVdi9t14B/LKP6nI0z8v5i?=
 =?us-ascii?Q?n9RuXkztOCAJCNLoynBLZjAN0pI/ibru8Hs8MUDJ4HT4y7usLktSYbjdy6q8?=
 =?us-ascii?Q?xkZM3xdYDLgJlwlTVRUcEU0CER7Ne14FJ+3vOIKAS21ygdN7KwxTAZ8pEF44?=
 =?us-ascii?Q?b1smRaloG6W/BHIECE0eWN3toXwGNLIRaJ4CVy1DJj7LXbIPPz6Ug8cA7qLO?=
 =?us-ascii?Q?jhDjhme0r8300o5Mzuvz/MZugnaIsJQKekAMf7JqTTa9tQzqGDHkJuOcUuLo?=
 =?us-ascii?Q?cOl2jj5wX8iXYXpEAWB2o5o97JGKSDmfxCE89+brBobVZb96NtON3t3zumAC?=
 =?us-ascii?Q?PttA7YWNACxxaWjWo/w9DQFTFeXUj2vPBKEQl0CZM8AEDjX0eV5yoQSrWMP2?=
 =?us-ascii?Q?RSp73efE5yC7BWSy63EE1C6EPBZJIZ6E+8tdIPN3Qd3xXt0+hvHyWrDhjZaY?=
 =?us-ascii?Q?mQp8GMbq193vI3l9zjVHnhghvduFy27FJFsS15ceXeKAjEYAGdY+KeaaA3LH?=
 =?us-ascii?Q?64EoApV89Go6uS5iTOFA31GNLeTtASB20KdeOVTog36umXRP/0aZf2hBwgKC?=
 =?us-ascii?Q?xRFrDfU0rxGRGNRdy7Bl1Lg/CKfgPIDQ4B2uCun/semZ+eO5hNmcyag3OsJS?=
 =?us-ascii?Q?H7HXUwmIUYejZmbXqf29L+uJYkUQjrqza1Fe5UD96p9hGJ7WVUFJfqtfuR05?=
 =?us-ascii?Q?tSMeEgqi1R7WfaNHfi5SYZzON5J3ZQrD4hLYtFxW71whnUOr6R3AtVPU/Ib9?=
 =?us-ascii?Q?BLEYxKZrUwemd3cokk+hZlJxtnhZ3Ki6yF7Tuqc5vA4U1k1lfrztAe7ihcl6?=
 =?us-ascii?Q?3Zhqg7sZ4gDwrfbj/O2yLFfOaYySyIkKQwuHDkxixZtintV9MStgsgwsLrsw?=
 =?us-ascii?Q?T7jxitDoOLbD0n6DmrCLAs+1dAIt4XcDdIN6AMqRjLJJlOtPqIXDOlITTjkq?=
 =?us-ascii?Q?mSEDt9OOfdjeHlACRg+SsmVDnMIO1TwH/FdTLK6hb22k/1kdYstRp7qAoXeu?=
 =?us-ascii?Q?Q039euq+qg31PjCV6uwZZKmM+xfTE9mHUFIH63e662t3Ztqz2HVK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7189e2e-2c7c-4724-9466-08df654ed768
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:40.8733
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vYI98iEXMyQj379NPmQ0K8RFZhm8QEWPJBZGaK2OHCk0/XXY9T7woerPJASg25CRcJIwh1SA2v+JW75UmewLzx7IUBpL2MVqF05HXNkJ+Isc3FzrGCv9+LYzeeKq8bfI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB12346

From: Vladimir Oltean <vladimir.oltean@nxp.com>

enetc_xdp_xmit() keeps track of 3 numbers:
- num_frames: total length of passed struct xdp_frame **frames array
- xdp_tx_frm_cnt: number of frames successfully sent
- k: index of currently sent frame from array

With "k != xdp_tx_frm_cnt", the intention was to detect an early break
due to an inability to send a frame, and to trigger a TX doorbell
anyway.

However, that doesn't work because every time when the loop breaks,
k and xdp_tx_frm_cnt are mathematically equal.

Ring the doorbell on an explicit flush even if no frames were queued
in this call, so descriptors from earlier batches reach the hardware.
Without an explicit flush, ring it only if some but not all frames
were queued.

After updating the enetc_update_tx_ring_tail() calling condition, we can
delete the 'xdp_tx_frm_cnt' variable, since it is equal to 'k' after the
loop exits.

Fixes: 9d2b68cc108d ("net: enetc: add support for XDP_REDIRECT")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index 43d07d43c973..60480ae0d779 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -1874,8 +1874,8 @@ int enetc_xdp_xmit(struct net_device *ndev, int num_frames,
 	struct enetc_ndev_priv *priv = netdev_priv(ndev);
 	struct skb_shared_info *shinfo;
 	struct enetc_bdr *tx_ring;
-	int xdp_tx_bd_cnt, i, k;
-	int xdp_tx_frm_cnt = 0;
+	int xdp_tx_bd_cnt;
+	int i, k = 0;
 	int err = 0;
 
 	tx_ring = priv->xdp_tx_ring[smp_processor_id()];
@@ -1910,22 +1910,20 @@ int enetc_xdp_xmit(struct net_device *ndev, int num_frames,
 						    &xdp_redirect_arr[i]);
 			break;
 		}
-
-		xdp_tx_frm_cnt++;
 	}
 
-	if (unlikely((flags & XDP_XMIT_FLUSH) || k != xdp_tx_frm_cnt))
+	if (unlikely((flags & XDP_XMIT_FLUSH) || (k && k < num_frames)))
 		enetc_update_tx_ring_tail(tx_ring);
 
 	enetc_unlock_mdio();
 
 out:
-	atomic_long_add(xdp_tx_frm_cnt, &tx_ring->stats.xdp_tx);
-	if (unlikely(num_frames > xdp_tx_frm_cnt))
-		atomic_long_add(num_frames - xdp_tx_frm_cnt,
+	atomic_long_add(k, &tx_ring->stats.xdp_tx);
+	if (unlikely(num_frames > k))
+		atomic_long_add(num_frames - k,
 				&tx_ring->stats.xdp_tx_drops);
 
-	return err ?: xdp_tx_frm_cnt;
+	return err ?: k;
 }
 EXPORT_SYMBOL_GPL(enetc_xdp_xmit);
 
-- 
2.34.1

