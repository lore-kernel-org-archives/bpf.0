Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509362;
	b=fyUNlnDL6hG5XHUoQq2K7RJaJ3V6FMz2UtGbvFQ0QmjlRVSQo3mY17smhkvuWCY1dBiL
	 qbxJ1eVN7qQgpKys+PcqbmxZFh2BWrAFVhmIhCQxg488tgw8KXPsSpeyQ2SvnjrVxq1uG
	 CPQT4vtxti1TPHtQ9JtEveVb6MObApl+6vmPTavt4cAsZ6K5PQFs7O4ID3H7GbvbGpBTl
	 E+SD4sceucPzL8rwUrcL+kPx99Ap8KFfBxFlU4UurNl3OGBIIo9jZNA3suIqMTq1T5OMy
	 qudI5rDyNPwNwRfDQKKhoeWzdi6DmR61gOdiqkMhFAUWiYAzkcSDhkmsf8p7PQ+QRjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509362;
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
	bh=0etiHvSQIDFC/gBO9cqH/yTK9k+PD0yiNZWS2IY8J98=;
	b=CLLT9vqxH9kSEH6N+Ekznp5BNgZWyL+A3FFYTePajXWSaZ1enHfnezFfcP8ztkTP+rr/
	 0i+y4YJnmXaRsDaBYHBB1vLeYLnC9Ee0TNWHRS6sxdmAlHFmzmSGXIR+Ei0yE6d8B+5eb
	 VSE/qYV4lVDhd30Y4FU+qcIm1Bmys4X2X2s26w6dY76Qg04VPI3Nx0zXjuLgxQRnwlNrn
	 NHAQ+sHFnr9S5ITlH+fv8sG/UYJ7Z+roLfPn8Co/U9OCuu/Hk51nUOFEUJd7SVuhFHKbo
	 HdhI0fXO+3v8dnjtfI5RBO6ZrY4OZGFgyXV5sv2ubQ2R9b3J4K/1BG13BctpG0ZDOAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vg2sOJ2S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.59
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011059.outbound.protection.outlook.com [40.107.130.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAE9606A695;
	Tue, 29 Dec 2026 01:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EAE9606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vg2sOJ2S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nJqseIh34aQp2UWJGORJ/7C0zeSIyU+TbMQbWVcWQeQcH6cr4QlDU+gsK7f6HiOB/0NTDOmNp8VaMBrNBIgCJcbkaLaH8CNEao/xfPH18AkayF07Gwt79mR5iChiQ2tcY+duXJi7arfcmGAblz+aIe8nw827lpbOuETN6fbySOTcLfk1lhvUg2c9pBio4nxBK7oVI+o+z6C/Ubeo3KjJoJFkXHDQhIu91ThEvVgoEsuWa5V/aXQq2v7K+qKGFqW4heC2jXSjzXEEMEpPMxAq5SJRb+qhhUwz1fFqL3G1cPZHv44aWaIDUZ+5Scb+vAzfjjdkutnxrSRo6VRb1cMs+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0etiHvSQIDFC/gBO9cqH/yTK9k+PD0yiNZWS2IY8J98=;
 b=bamJPxdohfZQ+5fBCui5CX1McqTQ8wruJ/oUfmzek5gGLrqWE6bORBMyZT75Q1J7WeS+MkKqn6FV0u+NgeaEXQEZLx5vru+w/GRgj+rx2ZCEuJO6sTr6C1p/qO39g02YZMQysywuBl3i/FuT4pemhPNklwAJU0Kdx/DtySPsYzsRM3LkHucjJWthqTdShJB2Og8E+TquRw0b4Bw5MfUdxX8ENhnPvY74gs/fJOBgyv4DTf29ivR9+z1HzC6inwkmEvrpA5Rl+sdIVAAzWmJCCgkTwu4yt37BT4hvKEDt19ipBszyiIf9ca+9ik8vY6iv5NgsfCh9/947kBC0o/qEpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0etiHvSQIDFC/gBO9cqH/yTK9k+PD0yiNZWS2IY8J98=;
 b=vg2sOJ2St9bNFo8okaL+rgQ0p4TpvFRYF+J+/NJhIYy/YVSntUJctXpWZYVbf3TH6nV6WcQyA6NakRHBjNVv7HPLu49bNf3/d20UmqeZo3QVvkv6gh74WZEdgRakIGDHmEKd1N8Xjfbm/CZrrQk+dDUl5VKcAO+MfdQPigVceRQfbh7CVOFoa0W8DcZmnFLQBAKx8EzZxvrBXWNAMJ462WplslJR/f6V1rfa86VxH0kkR8x95qGYTdZdzDtzJ7VzYe/kl3VOqZ6y1GGtyUuiCyr0f3mlRrlWWh0fhrnDmoj2ZLs18JexMFLTPE+/NK3msWKsvMG/WShk3eDB7UyNYA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DU4PR04MB11435.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:57 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:57 +0000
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
Subject: [PATCH net 09/11] net: enetc: skip CPU sync when unmapping RX pages
Date: Tue, 29 Dec 2026 10:00:20 +0800
Message-Id: <20261229020022.2017011-10-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR03CA0123.apcprd03.prod.outlook.com
 (2603:1096:4:182::23) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DU4PR04MB11435:EE_
X-MS-PublicTrafficType: Email
client-request-id: c809dde4-32e3-4722-9514-7d8319619577
request-id: 538dbe54-e957-45a0-2c64-08df654ee188
X-MS-Office365-Filtering-Correlation-Id: 538dbe54-e957-45a0-2c64-08df654ee188
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|261223233116899003|22082099003|18002099003|921020|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|261028144727099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	EhfUVngregwkD5yxukxS0YBJq6EFnsmPbnM44U2lDhWq3YxBtTTHMeZs/qvuk5Si8RrFZuaaGsd4qYSh5JV2DMm/2L509eMsaEkAiSn/MpeV1N851b2Woxg8hwhNscaifjUvoa7BxmYnTetgQeX9hHu6Wxqoiy/iEwSj2qZafsyQmIyG9xEjXXA72HknMMbBGa5Cs6ANq7TDnd8SQRMTT0bgQJsUcgPTgPUOyYj6fe+A0XTXfjFW9LpxjbyhLn5HTwd/TluS/BwvDc4sSAWhmwIizdtmQUAgSDCGpmKkAnb8DtCvlp3Qn+zxL7TiFSAR+wzq4dQbiZYhv//AwPQhQ0dmqsVh+7+oxaK6GRNIioFrNcjlWiCbrdsKMaUQOgvkIPw5InJSD57TzFrBqtXhEhAr0iEOow4LC2UKJwM2hDsp9xX1P3uxvI9D+HWcJiKU4udVD1ToW5mkKs0P3Ss0THo0WPJ7Gxd0TTvaqdMXJ2KUnfQWnEOXgdTvQgL1apI0V28QWqrpjYYkp9syDKMgr3CZkrG/8qv0VFNb0O1ZxgkJAK3jUmLnfjxXCIQwpzSsAiH8b+EnW06i3kcvlXUbsDTaOiTpd098iSSKNjD1fEtozy3phHEoXoNsmTZ6L74vR0d6mwSDC2DNf5u5AukpOsKdDtdpDO4+1sYiP5PMT32teL8dwsrTt4dhASJs1EWoj/7zKVlfRryc61FRfgymog==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(261028144727099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Vl7mxdzeDWX9jDDGZrD3nYsnzpEUtXBTwAi/Bri0hdcwMJZHyrLCKZEneX3g?=
 =?us-ascii?Q?oj70uEtx2uGT6x2NAvSHXmMu/XbmQSXW/jSfL1IkX0DCkWypCkSy9ZMgsUTu?=
 =?us-ascii?Q?bCexHafFAT/aKSEkwQ9BN4gmJeMXP09Qg4BWvLpR2Ds8CjnUfrLkLwQapHE5?=
 =?us-ascii?Q?fiYaU0Hw10zAmWo9IOsxKwS8Zi+C0nctefhDuX4REyO8daif7uWmNkYh3ODD?=
 =?us-ascii?Q?gdsBCHaLqFzG1U8k7FaqpCUQvdJ1OnakWDdMyHw681Llz41xiPMyzLGAA8oD?=
 =?us-ascii?Q?+FnZmaQvtofUnp87rHndny0hx2cZezKAon4PZgRlx1JrGJE40SDI1Zx3Q4VW?=
 =?us-ascii?Q?pqi4cO7dVdnYN/Gi0hWIxDA82UDZKQ5rwNex/hN1gQ7LHiLZSPNluuf7rCrp?=
 =?us-ascii?Q?8fDJ74+a5D7OkK3lvzM0gsSmfisoNhplbJ+wu0NLK/7y7E24duH1z4+M9bD3?=
 =?us-ascii?Q?YkizYo4UvCFg7VbrNNL/3/d3jyaT6oEWJfLAam0kzYxFCdCKh30glYiWj+iA?=
 =?us-ascii?Q?Yw5Gxa0VMrLRWNBeGJbxvlk36phZMP5We1G1aKEeE4t3lXX2Y4H5x+F/abRN?=
 =?us-ascii?Q?ht5QP041a8Ec5wLAziJQUQadkB7ZIGUewtwWpxHgc/EtXReEv8gliZYglVaA?=
 =?us-ascii?Q?ov+ZrHXJ6ngefq/g3ysmp/Nq0HxDAOelU5qQpUN882t85n61ozL/F83eOjTL?=
 =?us-ascii?Q?hl4ob2lUvgEl0q9JDPtv3fBvx5VmuBDnkMf2sL9nOam4ngCh4GCqZqpmnBiK?=
 =?us-ascii?Q?Zhi0d9ahZWU3yfDTaWsVA13yVTfBKw8GUj+h94uHJKsxEMsA8iQZVPx8BMXg?=
 =?us-ascii?Q?rFQgfLy07TBKIx3xrn4syOYISfFlnwV7zhlHDE+4X5/5wwWbzhpR7vz3R1nU?=
 =?us-ascii?Q?FfnEnHh8iG2py0+LLzu1/anmDpeCYfal7ItCtFNvar49Dd0SXZHTIMzI6bbM?=
 =?us-ascii?Q?ZgBJR+J53Z3aOXAbtb5+gkh7DEXcTd+eT3s0ppnW3CVjsRsdS/oePdlTmJO7?=
 =?us-ascii?Q?muHAzeVo1DHTFAIB7CABbrUuFV8gVsqET+uRM5RVQRZmpDURx40OFfgSKWMI?=
 =?us-ascii?Q?AdL35zlLhTzABwaB2HrRm5Ev7Q91SoazxKYbntzyRNO6p7Q0rF/sf4/fIg/8?=
 =?us-ascii?Q?/MGXEDw+4iCXorFtK5cZiiRvq5ii4NxLV7Rlv7mRG65fhCXSYqsrCXVktxM2?=
 =?us-ascii?Q?KVeqcM5APSWaDJiQqtu6n+zlfBJj71yVFV6HNlX7JN+GAZ2US08g8fqIrZh/?=
 =?us-ascii?Q?wADGLbYJaYC4c4FtItfKq7VmKVzMeZQIGgN2FdMMtnsk1tTs1iCi6dv8xP5K?=
 =?us-ascii?Q?+LMIp4SGztSPYJ2NZYvt0I8S+PsK0GKE119lLyd+ZtonvbR3tl8yg9SL6Xv7?=
 =?us-ascii?Q?VDUnZjV92d6rxS0tQnAoZI9uRt/0fEB0dLN1YC2j0VvS12MGcLV9ari98Urx?=
 =?us-ascii?Q?njfaECOOUE5YoT1tBRoBtyydLPhjSiUAaRCEGwiWAP8BDELLp796HI+P4T8z?=
 =?us-ascii?Q?06gMqgnswLb1iW+JMjkQHA/DmI1cNK//kPbM3Rf9OKG9+E5gZ/6ANwmQ4HNj?=
 =?us-ascii?Q?o7f8oarD6mtg17AtY/S8/VDznZ/tctlq0OhW9ViinhA08dVsdN6EatiE/j7B?=
 =?us-ascii?Q?3xx+wQFDGzWP1i9Gf2XESzzGAifpQkRr739M8crxV5zBD+ahjTzcxl2i90L2?=
 =?us-ascii?Q?OqAqcBsQak51Q39FwjOZ5CwqlQvQhDboHLheroJ8Tao9RYB/3EfjHfliXQGo?=
 =?us-ascii?Q?BJUyk6OUT6I3a1fMJ+HZj8HzUsGXZ0wIJ/FiWxMdGZuuqJR42jA4?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 538dbe54-e957-45a0-2c64-08df654ee188
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:57.6853
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AbkPLCT902n4L72a1ncJxCYXpgEQJt2ivXe1qxZleyIAy+n3aU6gERfcBdHXNKTQBnQitaMbiiPSItOpprpZMK0MMmU+9iTVwqiM35fzW9q+yMxQRkxiZBtXuV368Vvq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11435

From: Vladimir Oltean <vladimir.oltean@nxp.com>

The driver maps each RX page once, for its entire size, and keeps the
mapping for as long as the page is recycled through the RX ring (and
through the XDP_TX path). The page is split into two halves, which can
have different owners: one half may be in the RX ring while the other
is owned by the network stack.

The data area of each received buffer is synced for the CPU by
enetc_get_rx_buff(), and from that point on, the CPU writes to the
page: build_skb() initialises the skb_shared_info at the end of the
half page, the BPF program may modify the packet, and the network stack
may modify the other half which it owns.

When the page eventually needs to be unmapped, the driver does so with
dma_unmap_page(), which implies a sync for the CPU of the entire page.
For DMA_FROM_DEVICE and DMA_BIDIRECTIONAL mappings, that sync may
discard what the CPU has written in the meantime:

- On arm64 platforms where ENETC is not DMA-coherent, such as i.MX95
  and i.MX94, arch_sync_dma_for_cpu() invalidates the data cache for the
  entire page. Architecturally, dirty cache lines may be discarded by
  the invalidation.
- When the mapping is bounced through swiotlb, the bounce buffer is
  copied back over the entire page, overwriting the CPU's writes with
  stale data.

This affects the following unmap calls:

- enetc_flip_rx_buff(), when the page is not reusable. That is
  precisely when the other half is still owned by the stack, and it
  happens right after build_skb() or after running the BPF program.
- enetc_recycle_xdp_tx_buff(), when the RX ring is full and the XDP_TX
  page is released instead of being recycled.
- enetc_unmap_tx_buff() for XDP_TX pages, when tearing down the TX ring.
- enetc_free_rx_ring(), when tearing down the RX ring.

None of these need the device's writes to be made visible to the CPU:
either the buffer was already synced for the CPU, or it is being freed,
or it was used for transmission. So pass DMA_ATTR_SKIP_CPU_SYNC.

In enetc_unmap_tx_buff(), the attribute is also passed for skb frags,
where it makes no difference since they are mapped as DMA_TO_DEVICE.

Fixes: d4fd0404c1c9 ("enetc: Introduce basic PF and VF ENETC ethernet drivers")
Fixes: 7ed2bc80074e ("net: enetc: add support for XDP_TX")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 30 ++++++++++++++------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index dafb36f4b352..d4cf92c2cc02 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -146,11 +146,17 @@ static void enetc_unmap_tx_buff(struct enetc_bdr *tx_ring,
 	/* For XDP_TX, pages come from RX, whereas for the other contexts where
 	 * we have is_dma_page_set, those come from skb_frag_dma_map. We need
 	 * to match the DMA mapping length, so we need to differentiate those.
+	 *
+	 * The device does not write to TX buffers, so there is nothing to sync
+	 * for the CPU. For XDP_TX, the other half of the page may be owned by
+	 * the stack, and syncing the entire page for the CPU could discard its
+	 * writes. For DMA_TO_DEVICE mappings, skipping the sync is a no-op.
 	 */
 	if (tx_swbd->is_dma_page)
-		dma_unmap_page(tx_ring->dev, tx_swbd->dma,
-			       tx_swbd->is_xdp_tx ? PAGE_SIZE : tx_swbd->len,
-			       tx_swbd->dir);
+		dma_unmap_page_attrs(tx_ring->dev, tx_swbd->dma,
+				     tx_swbd->is_xdp_tx ? PAGE_SIZE :
+				     tx_swbd->len, tx_swbd->dir,
+				     DMA_ATTR_SKIP_CPU_SYNC);
 	else
 		dma_unmap_single(tx_ring->dev, tx_swbd->dma,
 				 tx_swbd->len, tx_swbd->dir);
@@ -1300,8 +1306,8 @@ static void enetc_recycle_xdp_tx_buff(struct enetc_bdr *tx_ring,
 		 */
 		rx_ring->stats.recycle_failures++;
 
-		dma_unmap_page(rx_ring->dev, rx_swbd.dma, PAGE_SIZE,
-			       rx_swbd.dir);
+		dma_unmap_page_attrs(rx_ring->dev, rx_swbd.dma, PAGE_SIZE,
+				     rx_swbd.dir, DMA_ATTR_SKIP_CPU_SYNC);
 		__free_page(rx_swbd.page);
 	}
 
@@ -1582,8 +1588,13 @@ static void enetc_flip_rx_buff(struct enetc_bdr *rx_ring,
 
 		enetc_put_rx_buff(rx_ring, rx_swbd);
 	} else {
-		dma_unmap_page(rx_ring->dev, rx_swbd->dma, PAGE_SIZE,
-			       rx_swbd->dir);
+		/* The buffer was already synced for the CPU by
+		 * enetc_get_rx_buff(), and the CPU may have written to the
+		 * page since then (skb_shared_info, BPF program, the stack
+		 * owning the other half). Don't let the unmap discard that.
+		 */
+		dma_unmap_page_attrs(rx_ring->dev, rx_swbd->dma, PAGE_SIZE,
+				     rx_swbd->dir, DMA_ATTR_SKIP_CPU_SYNC);
 		rx_swbd->page = NULL;
 	}
 }
@@ -2570,8 +2581,9 @@ static void enetc_free_rx_ring(struct enetc_bdr *rx_ring)
 		if (!rx_swbd->page)
 			continue;
 
-		dma_unmap_page(rx_ring->dev, rx_swbd->dma, PAGE_SIZE,
-			       rx_swbd->dir);
+		/* The other half of the page may be owned by the stack */
+		dma_unmap_page_attrs(rx_ring->dev, rx_swbd->dma, PAGE_SIZE,
+				     rx_swbd->dir, DMA_ATTR_SKIP_CPU_SYNC);
 		__free_page(rx_swbd->page);
 		rx_swbd->page = NULL;
 	}
-- 
2.34.1

