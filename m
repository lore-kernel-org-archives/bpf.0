Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509370;
	b=DsRgJ/Oardov0kcC89mAfeFtKMICs5gd6a+kiY+ENLiC9SOyO8IWcF0n85NUjCJpGSw/
	 iJjIsumt36SZ9mv102ChZpqTeDmt7zJMrOz4pfd4nZ8NVJuTO0ibk/etpBjfBhWvChDL1
	 jJk+J/kchsN+nuBWG+sDaAXiU7ChV0X9Fa/0W4Tp6D1rwSPV1rKOr5iA2tKQv1MyPHDuh
	 n4EXUwss1gVrXR4qCBqsP6sroJ0FhgDq+opxK3VrKmQDboMTYhvNyJ5889xUoFBv96Sok
	 zCBsPZyIZnv8UjJVrN60XbGJuDg6eUzqeW/RSpaN+6cq6cG46hLUJmkWn45CxkaQR3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509370;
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
	bh=hAPBcW+c0GSe3FEiz5eyJs8YG4Dxxi94l4WpvhVLArg=;
	b=jWBoY37qYlhacM4qUbSLsAzq5bZo2P3yrd0c8hgNc++MbUyLZUKbqSJYcIQoTGhFwvgp
	 1zVs8Wp/iyhBtKVXn4zbOxGxO6+0eB5C77owlNlyQUSHtbn9SOEiedhFs/Ze9s1dgMbRK
	 v/RdOqL8XmBD6eJk6hVYED8Iou58PHIz1oJboH7vEL+mSWkNK6SC2ZKXzVs9WsZdd01GF
	 IRzFDtr89FFKXQFGucUSIu0XyMcjpGqSlWFMKdcbq/UK7tFHdTMRJZrNi3ULpGqbj6BOo
	 JIqcs7WvLR2TKitl9ax8HqL/c8Yl4xGRY8Ed6+VI29eBCdTX5VUZe9DOAjcMv44FYYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JXcofRxT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012044.outbound.protection.outlook.com [52.101.66.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B61606A695;
	Tue, 29 Dec 2026 01:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B61606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JXcofRxT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=soJ3H6Bzzija3Nycvk55RItBKXUmGOZpzpqBFXwHy+g9E1TawYVxSZyyYuHe8mtJSL94xfJv7HJ+1UNO7TXmtfdinhAjv75yxMnhANmnjeYJWla2TW105wZfgI25M2t01l6IlaN9HfJAWBQCpnKsQ/Zz638IpJdAH40Tb3cFCQmJDkPAaCohDxUx+ed3w4vHqQgLwolCW6R7ygiGin3ZHMeODgGU5wP8kkLAUTVtSR+GHg6v9STRGmthEONSdVS8QbHNazu7IRZM7M3JBSRCfn0D1yxvwSoinnXZBRWQzYDGVfhJHcjTtJgQn4s9qFiIWNrwfqZMM7LHv5WUAZA7Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hAPBcW+c0GSe3FEiz5eyJs8YG4Dxxi94l4WpvhVLArg=;
 b=TlyoIkkn02tItncsbmn89msufdJZ8o3oFKIoGAZ8nLcarDWc5fyZwduozgJHAJOLxUk2uMGl5X48gE/e5OOK4Q9LeODYdFpOVdw/MNnjI+qDOjRsjpPoDglZ6KQ6d4aLkwwXks+gD6G/JLwOHyx8+d/HbHayu7a/nnt+CNLGtJZU6BTySdAs70hQXCmnKQCwoCTxostwHw1HqNjXEYQwdOdrY/PxNW0WkOZmVFu8vQyvNUobFrGFCFEjCKkr8YrUR85F3RYepzVONeQaKA50C9QVQczlXiOc1UjVG3b/emIM64U66yiEgQCiCjc5G0LqLxytWiIaqkXzIuSy8ROiJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hAPBcW+c0GSe3FEiz5eyJs8YG4Dxxi94l4WpvhVLArg=;
 b=JXcofRxTiFYAMfSDbvYGwpIw0u6T04DUeeGfaqcGU2mUzTqPDzLh4b1sr7XbfC4/XI71WCDdQYc8L6ZbQceySAQWJ0iZb5CA/F8WVtpUEd4sjQ+1S1wowGdFYfHrd+Z9w/zRDDLVaq56h7hlqQ6yRyc6m+KFbMM83aFvafxfRfD2GBzf8m7A/bOwm1anOpOyknkVcKRdMHB6S47yalUNqanSQrRQOKDqnHWUqS31JdtP8+wtZkGbde/n1fCqg5X7iuow1ApduCYCktcyAtz4uNDIcRe/Qhl5P3W2fz9ylmEeZyZ7PxI8bzMSRvGbAU6bt9OxbNmd1mjdSavhAJfsZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PAXPR04MB9279.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:56:04 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:56:03 +0000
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
Subject: [PATCH net 10/11] net: enetc: flip RX buffers before XDP_REDIRECT, not after
Date: Tue, 29 Dec 2026 10:00:21 +0800
Message-Id: <20261229020022.2017011-11-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:285::16) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PAXPR04MB9279:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4c6e8a07-a2e2-4bfa-8153-7b62f2e92fd4
request-id: c867b0f4-5f1a-4d3b-ecd2-08df654ee52e
X-MS-Office365-Filtering-Correlation-Id: c867b0f4-5f1a-4d3b-ecd2-08df654ee52e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|19092799006|366016|23010399003|1800799024|11063799006|56012099006|921020|22082099003|18002099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	oD0SFDcK0aBvoiMT5bVj6HLsnL2YeCRyeu+PxfRz0t+mlOjdDy4w7c7TyyGv8EewNJZuzmyettH7Hd3YwrD0qv+bCfVjntNusR2jlLZ7Olnuz98C7v0rW94Q+KRfgsOrXUwiktiqu09bGgVR+fhRsX6qxNCa+ljEKpyb1PZ+WSRr+Jbw5U5K7LNF0PGU/AQUZ7VmfpFKziLOzd9z5BiCiaTRIbOKZJbCqem6jjZGIfzOI53bzALTMtIrxqd3aHLL+x4xuyCeOaB0eRNtM9AEauXA3wQox3I4oQUDUAKiUjQBnNzyOFh2Mr1QZH0p/f7bklabDwTzwk774AqHM4VPocyaHMCbb6cmo2gu5oUioZBwj3UKb/a28+HqW7DX3O9/7+3UAkkzZwVk0eogNvlZA31GNOQs8OfA14tbAolxr/MwtgOQjPLXRQvRBi0bCWa1IIYk3PZVId4E4jVHS6J6hm4bpxCgFnfwJncs+ECL9LwWEPVOU+sygTqSoEVFEEvhSJ9EomXUJP4LGePwoXH8lQG0WgwjPe43dggGyC88PRY6qS3SSMU8dA6zG3EYxgsMugQYiG1TLe7w9TBf46ybYAb6XJEEbACBT7snuwdavg0LjfEo4RDfNceymxKKfjLgJFWcUKkDbJMaMIMnVYQszMIURssaGu5+1X038zK30MGI+xXPWHvj2U1TUsXn2MNTXVPlrzO4nGb7n/rcEQuJiA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(921020)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5O67Vx24NjFyfwah6G1Fnwt0SdbBq1EChwHNx+cf9m5AFIZUP1WOcSZ6P+9I?=
 =?us-ascii?Q?oJHxCoP7CgwMoxiQKh6V8nSKgAe7rWaHwerGU6t/zxFFoLIvMKN12MGYn+Po?=
 =?us-ascii?Q?6ySQ97DZzMDLd/UP31w2Zm4rqUVBr2FGBBkeQDrn4mXTysymnsZXTGy5TRn7?=
 =?us-ascii?Q?8KkIPmh14cS0AuDBBcqho5Rl6bIuhTp8ZobijXm9/FI/KoHvx93J3GgmH31G?=
 =?us-ascii?Q?Vupf/CZPlwmJNU1mEWbpo/huLmNseRHedEa933x7zww4QHVR2ixvomXmz0I3?=
 =?us-ascii?Q?C0Sfe3Yy6SeLuT6TE3BSzFOloX/cXS9nkCgCSYA6rSBydsI8Ybo4ccKrLq0D?=
 =?us-ascii?Q?cTmGLRrPDBNyBEUZLbwDE5reBw+fntrnJfWDbSCxcJSG2HxH3XfUfsiMYTaE?=
 =?us-ascii?Q?oRZ1QGGFFBTxHbepQgzlAXUwadz8HGcrkGt7VrmnPVoIndz7cemqf8qPt49G?=
 =?us-ascii?Q?0S/zXYI/zfyS/z1yB8Nki+GEnYaHbfHf9LnfuqKwGmBoYTHcy8xtvmxD5WOg?=
 =?us-ascii?Q?kk2ooSnz9Z1wB83XlPs45lMkhqRO60isNUnG8xX26VDqbjNy6x2I5UDnKGw2?=
 =?us-ascii?Q?h1yCd4i0iP3QMXeos+CcVymwRb6s8IUhS7LVg00gNjjl3wr5/zXeRgnVGYG3?=
 =?us-ascii?Q?Md4r7wLqkbL7nAronRSMZyPqPsJmamuTIEJirpMQSeRrJeR1frJcnpPwuAEv?=
 =?us-ascii?Q?RrxGowq+zN80vLpqQKABOzyWR2/rTOrrAbWjUUcB420Qw8Xrjk3axD3C6HJS?=
 =?us-ascii?Q?3gCjrOK3IbFBjwcI+g/GxvWACvkWYsuA4GLFqPzmI9p6Q+dLJ6OjQvTglxX+?=
 =?us-ascii?Q?ZcTtY1No4j38S3aEtM0iRHuvPSpK833CC57LO2onAUYJG0lvMbEzt+tWulgU?=
 =?us-ascii?Q?24zPeMOeuQyiVChQeYy5egrjbq7MH6sZYiQ4Q71l9v/wxgm48kPDtQ+sDD4U?=
 =?us-ascii?Q?yyb5uuYLpZAbInpkSCmB0VIXAZx0XE9YbA+S7oWwDbi6IaqphNl5nhhdbfS1?=
 =?us-ascii?Q?7b53wYn+Qo7QIFHvQ74Mq/hOvY85IxllqVfW9+ueUpQyt/9x6+JB1ZiJTaxu?=
 =?us-ascii?Q?3p3Tvrkodc4RFziD/lPJC+WX/06Vgs4t9tElbcDiG46PQzWtXWaKUf17uagO?=
 =?us-ascii?Q?RA9TFni9kivlg6a0SArNh+s7rVWcJd2u9OKe9qYZIoE/pj7FKzbTBbif252b?=
 =?us-ascii?Q?KtmS+PHrp5v6YFy4EcRZkH78xAW7/VtmxO/XLXZvidw2L0lKZwF1IYPCXT+6?=
 =?us-ascii?Q?nr+XKw5LBQE7GZw3G0otntZN/ofLnb+bvy8SN7CIg13kHpHsVmuSMIryK7MD?=
 =?us-ascii?Q?A7e7xbfFmEvB9GOFkn9JFtdBwc/L/etcw4yiLO6+cpD46K0DFe5VFaUMdqbz?=
 =?us-ascii?Q?FpScq51jLOAYamzs1ySIjqlJwS4EEoRURzzp75ZcTGnjxT73+eciX+ai6pk2?=
 =?us-ascii?Q?e/n2uG8uP+DO9bmCbYS5ropnzAVleXYTp9PuxXthRLB7FXIjxTDFvsZ3li9A?=
 =?us-ascii?Q?jIAp2v1TCB/QNZciq5ZI7pikIZye48k7RZtWzeKLp3JSNelly3RFCKE8XjH3?=
 =?us-ascii?Q?HGpTnNZowOyBLSjmsUOuopZVC4DNTXTllVUJbUUcGpu52jJ1wY6dw06RJuBK?=
 =?us-ascii?Q?NAVW5W1QghDvcqtWA8V3ifwqCJ1lijfrZlocr3/YgKXGzIGtqvVU6Hf5+xKw?=
 =?us-ascii?Q?gUQMaWRVGSRyPH1GD0G6mgahSO7C5JICL5NcZuqBhZhGvX2YXGVBD4Y6rjpW?=
 =?us-ascii?Q?IvKcUtC0AUlQBiSqgpiqtYz3J1Gml6CnCHSVtBKDaOxmvgjQSibA?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c867b0f4-5f1a-4d3b-ecd2-08df654ee52e
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:56:03.7991
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Tbx0k9F6oPPpywYIytqb/Es3cBNvFEGdyMolqQEeyt3NPGDF9EZlUjk28dVMuAbHVTZaKIwdrU4qMXYlkeAU0uDCLTblbWsy/fw7bm9lO4NlMfKlTACBi9MCzwsJ9om
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9279

From: Vladimir Oltean <vladimir.oltean@nxp.com>

The RX ring recycles half pages: when a buffer is passed up the stack or
redirected, enetc_flip_rx_buff() checks whether the page refcount is 1,
and if it is, takes another reference and puts the other half of the
page back into the RX ring. A refcount of 1 is interpreted as: the only
reference is the one now owned by the consumer of the current buffer,
so nobody else is using the other half.

On XDP_REDIRECT, the flip is done after xdp_do_redirect() returns. That
interpretation is only valid while the redirect target still holds its
reference, which is not always the case. Some targets consume the
buffer synchronously:

- AF_XDP sockets in copy mode: xsk_rcv() copies the data into the UMEM
  and calls xdp_return_buff() right away.
- devmap broadcast with no destination, for example when using
  BPF_F_EXCLUDE_INGRESS and the map only contains the ingress port:
  dev_map_enqueue_multi() calls xdp_return_frame_rx_napi() and returns
  success.

For MEM_TYPE_PAGE_SHARED, returning the buffer calls page_frag_free(),
which drops the reference. So by the time enetc_bulk_flip_buff() runs,
the refcount no longer means what the driver thinks it means:

- If the other half of the page is held by the network stack, for
  example by a previous XDP_PASS skb sitting in a socket queue, the
  refcount is now 1, the page is considered reusable, and the half
  owned by the skb is put back into the RX ring. The next frame
  received by ENETC overwrites the skb's data. This is easy to
  reproduce with an AF_XDP copy mode program which passes the
  non-matching traffic to the stack.

- If nobody else held the page, it has already been freed. The flip
  reads the refcount of a free page and unmaps it. If the page has been
  reallocated in the meantime with a refcount of 1, ENETC will DMA into
  memory owned by somebody else.

Flip the buffers before calling xdp_do_redirect(), like XDP_PASS
already does before napi_gro_receive(). As a side effect, the DMA
mapping of a non-reusable page is now also removed before the page is
handed over, rather than after.

On redirect failure, the buffers no longer belong to the RX ring, so
release them with xdp_return_buff() instead of recycling them with
enetc_xdp_drop().

Fixes: 9d2b68cc108d ("net: enetc: add support for XDP_REDIRECT")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index d4cf92c2cc02..f71ca8e7612b 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -2198,14 +2198,21 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
 			}
 			break;
 		case XDP_REDIRECT:
+			/* The redirect target may free the buffers before
+			 * xdp_do_redirect() returns, so the RX ring must take
+			 * its references to the other page halves, and decide
+			 * whether they are reusable, while the buffers still
+			 * hold their own references.
+			 */
+			enetc_bulk_flip_buff(rx_ring, orig_i, i);
+
 			enetc_unlock_mdio();
 			err = xdp_do_redirect(rx_ring->ndev, &xdp_buff, prog);
 			enetc_lock_mdio();
 			if (unlikely(err)) {
-				enetc_xdp_drop(rx_ring, orig_i, i);
+				xdp_return_buff(&xdp_buff);
 				rx_ring->stats.xdp_redirect_failures++;
 			} else {
-				enetc_bulk_flip_buff(rx_ring, orig_i, i);
 				xdp_redirect_frm_cnt++;
 				rx_ring->stats.xdp_redirect++;
 			}
-- 
2.34.1

