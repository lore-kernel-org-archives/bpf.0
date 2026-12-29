Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509314;
	b=IyvedVUS0TrQkhBv9CJ3nYBTkwmp/yEfoTOX7fNy2S5g8U30uM82DnpZJ0I4aSybb7im
	 gkApSuvaAkNwMxS2/Wf1QjO4pBUXktgiedZIfmzqoO8OB3VMxZ9MgBzmzo20Z454xv6ec
	 bSfk91SovujWnhpk3b66OkAfeypNtFT8ZEoVRa55JZ0FPhiWFXYBsxdJIvv2WCR5KeLRx
	 oFjuFa5HXyPwzRR9GzCrdZSvEoWMWVBHEvV+0uIp4ywfJrXC8V6y+uQ0sOhfLuLwNRYWz
	 F9H2UHyRWZ/ZaTn/SHLMNfpBJmRnVPjAckUDQmzqAOkGO1Xbe409nOYeDiZesP2mopA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509314;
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
	bh=B6TLWwHPVMN0XjFJiAJbtivLCL4eVfpIGpxxBEdEILw=;
	b=Qy+u62g75kEWeEAPLZLqRtMqm2yukz/Dr2bXt+Aq50UnQUlu9m9Krl8PXdUsNfum0NmB
	 XhZxKC1HH5fogKZ4Dw3cesVoXX9HF3HbP3oSe9PIPbaH4s/fB6B83ZqFDV2XrobeKSFan
	 /yqqxg52oW/4WExM5b1pW8TxjSUWwkSDCs86J2LM8Zwf43bggu912/0Sj+lNNmEv1an3/
	 FXtxZmVqJohy8o+0hT+Wv20D7gpaCOomSMoEeQTjemogtaIOacw9UhJ/Hwu+53ahJvJiK
	 Fishlbuew4U3JtBj71TX1roC/XPUXE31lYY2HvxiGKbUaSoamRSPn00qeVkVepuLTrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="ZpQiiK/H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012046.outbound.protection.outlook.com [52.101.66.46])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176A3606A68A;
	Tue, 29 Dec 2026 01:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176A3606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZpQiiK/H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wZBj5S/XGGgSRpMRtcWDmiegzHdR8OwB0ErDSA/iGqlFfoeUpR/KVP52a7464Bf2IBtmftxE688/ZeEc5KKPUwy1mJI8kjC7XGm59T27u4XNEcnUa2jcKy/z41qAUX62TZ6Hx/l2bNh63ufQrcj8T3czVmbdZPOsC/ncbcsn4oMg4ijzKm1hSiXwUJn6eHePyaXbx3VZf+Dgz5F+BrwXbULDiDZLuFP8f/ECOf9irl2mRhHr4AKH8WSqI4LdehRmY/QLPBDdLkZa3tMhO9LL6T0KVoDNHbsIJM7ekQjvvLRCTrmD/zFl5/g19IW4rJdzig4KXv4oVVcQd7vCbQ8NeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B6TLWwHPVMN0XjFJiAJbtivLCL4eVfpIGpxxBEdEILw=;
 b=TNf5GDQ36t3Fgf1IlnhRRok7ykBacOODtvg73j02/Q+S0LWyI9+pcI+IhDkyJ8ZN6MSvxuVKVKTOcR9r6v8hp1KHcNttn+gTGneAJ2xmWvZKbOmYwFMq6sBbIHxOQ3GFIDciYfzuaoMMbW24RMeBi+ZGoV+u+T4ncH3PtMdCC4EZKyQkobWZHHA21GbDIK/AyH+9yaoORI4bMenevhCSl0QDn6vJ35NB812wOnkjprvyB8WBs2kj3ozetUBiyiy3DOuvdvHG9I/paf4NUoQv0BFQlyDC5rijnJKpP1B0Ba0z7pYgZkRzlxkRIQG8jKZPHGSTwIiPtknEJ5yNBLa0Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B6TLWwHPVMN0XjFJiAJbtivLCL4eVfpIGpxxBEdEILw=;
 b=ZpQiiK/HKELX7s96x5oumYYVThdmfZcZKnkAIyh2iFNyE7o0wIGgrubXJak3PRZPGo/VB7yqB8lxcvhGh7cXQpakIakd5ravf0aGL9rlf3bZyzgkOgl+Fxdqf+t1xk7pxGs69uCkfvH6sS22eD7wjuxCyzVjXLdk4l+/vPzwKaMAdynGuHfyqMm8mFudVyI0dX4wOslE7h9enHlxUeMQFr7VSnBL4a1axeUhkArLkfbvU/jglcP5QqowyehRfW5WYUfgZVBOIMkULAgAXrKmla7WDjD/M51/KF/g/WHEEY+J0adNm/gYCiBFgI8padCs6zcNk6ltG+EgMmJU6W6TIw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB792159.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:10 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:10 +0000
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
Subject: [PATCH net 01/11] net: enetc: make enetc_stop() wait for pending ndo_xdp_xmit()
Date: Tue, 29 Dec 2026 10:00:12 +0800
Message-Id: <20261229020022.2017011-2-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0013.APCP153.PROD.OUTLOOK.COM (2603:1096::23) To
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB792159:EE_
X-MS-PublicTrafficType: Email
client-request-id: 39ca9260-33c0-4a0f-8539-857ee8fb42bd
request-id: c1895ba9-894e-4eee-bd7b-08df654ec539
X-MS-Office365-Filtering-Correlation-Id: c1895ba9-894e-4eee-bd7b-08df654ec539
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|19092799006|376014|261223233116899003|22082099003|18002099003|921020|10067099003|261009223027099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	iyTqJMzkB2f/AO3T3HHObpDz1Hw56R7jSjfaA3KT4494QxcLcPkfUJqb4yZmLN1SdhZaqBvx5utFjNNXiPjDeoyFHnt9A1LDgcTi0Ln31nUrxw/lXF8sC47MCKUTcDSwhAZlululRCa3DsV2EeU0IA38xstGCsJ6CzmgOcW5TX28AwmSJ6Emuh0dPSCcVnwYFMLepvdlbxvW7nVtbXu3PWvnYLzMiVgfGOpWpgQ88/otoSzFRZKEeCU+nPQrh6SmDCXbIj3BVkITuvRaShtwgQgV2OzilgaIUe10XTpmLKV8i7zajoctULGcMy2t1d+KqWci49FxpsTHNS5GEjT+Fm1mHptnoBJ5zHVTpelTMs7C0UaqH4NvtCUtcVB8PUDeK/AroW0VMCtCpk7VzpeWhE352b8K4lM1J6dGVYC/OwVBTzoI9/okAnN0kLev3sV3xWc7XCt8ebdIvI/ytffAIFxnN2tiFkEReNbB6/cqG0qyUwU3tfZ+8DHmhEmSRwpniSObGw16BsGzoq5DJny59BVex8KpkrSyfeVa+1nnPYC3oHz43bztpECdCbb4bXYZjI2s5bFe2oDhcrwUy4Fr+FNisNqZwtG/AAzY8vlNAlxKyAavEbk0VS7xbUybW8F1WbHQ1zTOAM9UDLj42s+yta/BRBZqnG5vU10OTWtxasCKNIMqrheFDRW+30wfky/OYqy4j+/hoaiBp46T+nz8sg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(19092799006)(376014)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261009223027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jicjbhFM0Xa37X8hD9qIW9sMZdqfTAxhaCxlAMNhwHR/FteFMM5G1rhVlXU2?=
 =?us-ascii?Q?2Q376CGnPgy1elQcGso188Sxu3kvfCFi3g4BvgAUyEzJIr9obtyFigL69wSk?=
 =?us-ascii?Q?4QpFACSDVQRcBnZXS34Hb5o59AtpixfRcmCDNC6UbySgZRkYYn+bIGYU7MZZ?=
 =?us-ascii?Q?NFV3biL2icmVpk6Hmb+aPk3GcvYgMjngeUXLr3kOQVPLnt0MfWane1V0k2XS?=
 =?us-ascii?Q?HjjqAEoTvpAQxShKKCUqytUSiwJdPv214MLyPhrsTPeC5Nk6S7kG+5vvi+ag?=
 =?us-ascii?Q?FzekCW8hk+tU0GEnmJIz7EPukzIPLrxcBcsO1uFybLYWL3DaOjy11XO57BwZ?=
 =?us-ascii?Q?+ID9ViPX7P3+hs8X70m5xmuqKEYTykO5wI2qZJIaXlhyPNoojZHFxml8ePqP?=
 =?us-ascii?Q?7BfAEIGkyJApbUr9thEHrHIy19YIjKOhcyX1Ig0Udn2H/a205RaLrN9MChwx?=
 =?us-ascii?Q?BFSZm+A21x5LKcSgdSjIJG8sUhTYUE5XWYx7nWbK6P+2WZ7yBax6sVAEkgud?=
 =?us-ascii?Q?l4Fx+a3SqnQIKV/4GE1eeQV+EFs2fsPw8iJtHhgD7JDVqxMZYwzp9MzebJYu?=
 =?us-ascii?Q?ueRhI9nt5PiC1xWLBlFXYx1A2lZv9GMuVOZ/Y10iIr3x4rnKKZ5IX9IB+mqG?=
 =?us-ascii?Q?o550CQUdacPDFtjmd+D3VcCxa9Sy47KbNSCGyeYjvC8oOqiQeYA+A42nEaHA?=
 =?us-ascii?Q?FKFJhzizRlSvCUopk3saZMczWJW9vCCHLBs4OV0ad5Vf/e864pT2H13agyJQ?=
 =?us-ascii?Q?flO3bslKsXui1QerHpezKt1rq2gu4PvDBt1oSZ4eDoLSuaIRMWVZreYYo7Gn?=
 =?us-ascii?Q?5bm2g/uvG4MzgYZjcOJTsbq7fxfcUp7C1/bf2Gu/4XMhSDXXS3LdhPkcmu8T?=
 =?us-ascii?Q?TA5hhhTcx78YHQAu0KkGZCXwzLsx4QjgQ0bMO62PquSJylYrsSSTPWDNx82h?=
 =?us-ascii?Q?ikQZ6wXWDEo34wBTWpCUj+v74B8yTyVMOh3ymkx+N4Uk/h/g/Ki+H4gfp/cP?=
 =?us-ascii?Q?uoM8tuO7kbYZ1MChVAGLRL25GjOhdkHduSbR44iD0j/weI424nbPL6L2fknJ?=
 =?us-ascii?Q?ZcXrycEzQrJx7M4UboF+GwbBU1BvLUVqMlWe0NRBFoaBCttmtXVHtvg3rRXW?=
 =?us-ascii?Q?7H9fQr0DkMwzKitzzulXYiXwNsHbjZxxLzsPxDun2eLL7HZ+WPRg1YuJNiLx?=
 =?us-ascii?Q?0ARih29ROk2GewpS6DUB9vqfb+du53uLCPQbWWcX7Aw7U3SDXHiGroyqBA4v?=
 =?us-ascii?Q?SQkn6BezN2HOJDV7LoZeThlIOK1HwaJI9kq0+cemKA5ze9g9N651JB63IZ6P?=
 =?us-ascii?Q?dfCXgp38rcibyCWQTuASIHPv2h3OPZxc+5ojRHRspWJRiB7XfQ8YbiPPaN6u?=
 =?us-ascii?Q?FoaJzA/39UOfeET63utcOO2lzt+Taw8e3GBAH4XWHZemhTyjEO781J5OTv1X?=
 =?us-ascii?Q?XkbUtUxlVNdQWaPaIqqxnPZnxVGpFhZ+e9MJ/8s2zhy2C1HpIMJH1f8BpFyb?=
 =?us-ascii?Q?rAjGSL6SMYlo2/hQF+HgfCGIcp/DaLwcpfsSofIYI6xwv41OF+qr5viNWlMz?=
 =?us-ascii?Q?aagBhC+iHirt/gHYXiyjAedBW0R2pTkalykMkon7mNSmjIj1yTGFmdRO9KX4?=
 =?us-ascii?Q?vGX/ZA0ICPkt02SV+hhlxARcpFi8JYrGoNN2yS3bPJBuYTQ2wcQhVIGLM8yK?=
 =?us-ascii?Q?do/C0bFj0JlAh8YdPTGO67xsPEc4Tkte/z1a0t1Rn9L2MG0Lw1QM7cu39pdv?=
 =?us-ascii?Q?+svUqmkkgigJOd2g8kCVv7vAQs5kDyDWCmpyyi0P8MilZL1ZLGRI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1895ba9-894e-4eee-bd7b-08df654ec539
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:10.3243
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yAvb/kPU/Yo0VtUviMzNT3rNT1YOncttdbjOUuFcWKjsmcWNz9V751BFDDfC0TxbB9Tz1LqZQcHXM30fe1vrtbQTiP1vBskrTj062fOlt23pCF0vLh/8Fq5s8uT+9uev
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB792159

From: Vladimir Oltean <vladimir.oltean@nxp.com>

The ENETC_TX_DOWN protection added to the beginning of enetc_xdp_xmit()
by the blamed commit is insufficient in protecting against a concurrent
enetc_stop(), because both paths continue execution with no mutual
exclusion between them.

This allows the following situation:

 CPU A                          CPU B
 ----------------------------------------------------------------------
 enetc_xdp_xmit()
 -> test ENETC_TX_DOWN - unset
                                enetc_close()
                                -> enetc_stop()
                                   -> sets ENETC_TX_DOWN
                                -> enetc_assign_tx_resources(priv, NULL)
                                   -> enetc_free_tx_resources()
                                      -> enetc_dma_free_bdr()
                                         -> dma_free_coherent(res->bd_base)
                                   -> priv->tx_ring[i]->bd_base = NULL
                                      (for all 0 <= i < num_tx_rings)
 -> enetc_xdp_tx()
    -> enetc_xdp_map_tx_buff()
       -> ENETC_TXBD(BDR, i)
          (dereferences bd_base)

which leads to either a use-after-free (until bd_base is set to NULL) or
to a NULL pointer dereference (afterwards). Neither is good.

The same race exists with enetc_reconfigure(), where the old resources
are freed and replaced with new ones, resulting in a use-after-free or
in corruption of the newly assigned rings.

Similar to other drivers:
- mlx5: commit 407e17b1a69a ("net/mlx5e: XDP, fix redirect resources
  availability check")
- bnxt: commit 27d4073f8d9a ("bnxt_en: Prevent XDP redirect from running
  when stopping TX queue") makes bnxt_xdp_xmit() check
  BNXT_DEV_STATE_CLOSING, which bnxt_tx_disable() sets right before
  synchronize_net().

we can close the race by making enetc_stop() wait for an RCU grace
period, to ensure concurrent ndo_xdp_xmit() calls from other devices'
NAPI contexts have seen our ENETC_TX_DOWN change.

Furthermore, we are in process context with RTNL held, so we can use
synchronize_net(), which expedites the grace period when RTNL is held.

The issue predates the blamed commit (since commit 9d2b68cc108d ("net:
enetc: add support for XDP_REDIRECT")), but the ENETC_TX_DOWN mechanism
is part of the fix, and that only came later. So we're blaming that.

Fixes: c728a95ccf2a ("net: enetc: block concurrent XDP transmissions during ring reconfiguration")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index 0a0d23b31a39..d3f97c5d6887 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -3147,6 +3147,10 @@ void enetc_stop(struct net_device *ndev)
 
 	set_bit(ENETC_TX_DOWN, &priv->flags);
 
+	/* Wait for in-flight .ndo_xdp_xmit() calls to observe ENETC_TX_DOWN */
+	if (ndev->netdev_ops->ndo_xdp_xmit)
+		synchronize_net();
+
 	netif_tx_stop_all_queues(ndev);
 
 	enetc_disable_rx_bdrs(priv);
-- 
2.34.1

