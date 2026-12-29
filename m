Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509327;
	b=gJDHFjUmNzeTkl7CqEJEv9hE/6deCyaODaRDSv7ZqTwHNFdt2teow25Wb6HXTzdIcV8b
	 hJ8bEGC98kqmqWHRTfFJlmoWtoBQ+x6O3suEWWMFts/xQj6115J9WHnnR3dIli03Li0QR
	 xOr6DDpwjhOykqi/Ae0s2Oqnw/b4dodOkFNBYgCSvM0isVe4ueT4od+1Z34t+knKj3mdm
	 UiXZwstTvfiBFCiPgk/Ru7nF20veOU5ir31qy9LNdJ51/Vw8YAK8WSj9iu7hLHu8hW6X7
	 iWvMil9Ntyt9lSQbnocLZHv+oYTtMq1fJbejQNkxlDcaV8IyFy7GI5e7MqVlzTgLYnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509327;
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
	bh=WHvArT+bzLhKdyx7040+jxY8x1Qo/s5Esc1h2RV3k5g=;
	b=lo9cvrwhV/A0DbfLjgC80uO+opkCHO1aMsamrSNBcL72a93kkurNaYULqr2+gM5miXML
	 +ZLeih1aMDNYFsp7JK50CMYD1+nrTzzjSn0+vMsWNKpIg6oE37Ackx7oMudF+QtCp3AOZ
	 B0zaBLGfUdUMgz5j2I1YnpMtw0FRZn6s6DxqEMLke0FRxprVOeTXhA3X5VZTmU4zHsWG+
	 LCZr+IDAsBrS3Xq60A8qs/SQMqc43BEYt1edX5kXFc0kPrNRENV7aLO+9D66k2/n4qH0y
	 OJPffawbaRbENKderl/0E0OJvcoB9gGOieAwEsjYmwRoSY2z5n/zf/N9lhdTl/qW1nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SbQ3W7bL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.16
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013016.outbound.protection.outlook.com [52.101.83.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4212606A31F;
	Tue, 29 Dec 2026 01:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4212606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SbQ3W7bL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NLNRUlE8XaAgVV6sn4XIMnUOXi+aLUtc9oJ4c7ij5dFWeib/SM16ZRhLu5OAcXDPSXMosccqvf7b69CCmdPHaQCrDnItuLPXQb//cOCevcIhSoMRu+tnDHdh7Zr3XqKH30nP1tG8iMiqQqj4NzH66+SReNYX9lP2CM05pbTZEem7WpIBVev99FzZC2Ggcwbwmu6V1n8wOu7/FKHPEXIgDpHVxHdGKjefgtGPrW2OHB6dlP2MsZ6eoCf9AMMktDjT8VelJq4jkiGfZRt7ucPxMBvR9i46c3YJ9MUszVKe14mlBbr8lI7xJxLXBWEQacxsTtdkEDId5gGSmo3Wo7MRYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WHvArT+bzLhKdyx7040+jxY8x1Qo/s5Esc1h2RV3k5g=;
 b=Z4DBXGv1fzk7/1BkahMn/Sb+d5hvGw9zDXtwG6ncvAJ7uJJ5ZxfYwh4F4Zyz6BfIIWW3W3HeQfbhQ2+MVU8By0Z530O7FruAed8LMYhse5QJ/XPV//IuQvweh1hnBEcHx4HFuV/JAl6wxYMtnTypZCNcCDgvfadroCibNM5RKvqA/+wklXLhfGntORZRwAZEobuLPa0kEFBxW1yilEBzVPC/e9ifHTJ2chKbONIS3Cve+tfHYYZ0zasNIZMikiNsuLw0d8sAqLxs9nD+uq4FQUqZz0FQe3/thxHphIG3Rp5yqZCz6x3vQ89LpfgeEE0fBRiU40XJHzMx8RmOGg3Jqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WHvArT+bzLhKdyx7040+jxY8x1Qo/s5Esc1h2RV3k5g=;
 b=SbQ3W7bLc2ioyUhT+TmQjQZL5A5FpRJej9rsA4+RXgAf9u9NvXATLeHXU/24KpS29gw5p6p8ZjrBPyrDEAx4Jy8DspWv1u98fXuQhL5zXmfT2qJEKCykRc0INE/f83rGbb6BMUKQRNF798rUKiuYaFoZqgvrLp+j5zdFoWgt9mHdadMphDjJ9xhcplfv6AfFq4BNY43I++YBv+z/7r3FWIjSmFqhaDgDl0padJT0kH0MD9vdZd/0OhzALc6nuI5u0PArzMIciaGNWxpbqg0UbNH1MXY7kn/2jPD6McGUU8rq5G3TQXl794z1I7iPwXpny9cf2ZHtcVv/MOAl+yDAMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DB9PR04MB8218.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:22 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:22 +0000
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
Subject: [PATCH net 03/11] net: enetc: advertise ndo_xdp_xmit() only with an XDP program attached
Date: Tue, 29 Dec 2026 10:00:14 +0800
Message-Id: <20261229020022.2017011-4-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0245.apcprd06.prod.outlook.com (2603:1096:4:c8::9)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DB9PR04MB8218:EE_
X-MS-PublicTrafficType: Email
client-request-id: 152cec2a-e61f-416f-b0dd-3cb645bd5443
request-id: a932eb0c-71e3-47d5-f51d-08df654ecc5c
X-MS-Office365-Filtering-Correlation-Id: a932eb0c-71e3-47d5-f51d-08df654ecc5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|376014|7416014|261223233116899003|22082099003|18002099003|921020|261026121527099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	uXqCC074leQT4HLYki7yjwi5d2s3rX/yvh+MO2VUlww989YFVTDvl1rq64H33KgWUrokaz6xqk4J/DeS/bfVwSTijPDqZgjFaGWGhnbHUcANh0qARasPZzjWth3wYdzeDCqOzlfpc3vWwOMoDHqbXMZl7FBOUqzKCztQR8jcsImK186d/b29frcXkydXC+eu9ixkjIlRo/td416t6OjO5OXRhCrZRYuyXDsBIFXJCWFIuCPUQuuwwvzfeB8HNg72pq+MbpJ3ZAXtIXVGDutrxb8AdybcLULM8MGDtlQT7Eq3OIdobKwSQ6EwT2QuZtZLTAsqds5p28bB0aoDTzdfWA32w0b6tKaCPJEkmdTU/K35F7QOC1UjYFigieIT/5Xl2yua+t3o+Q+zrbAYRUidTSXfwv3yusw80HbxbTk1rZxeLQNlRYZaOBqXBXOlmtbLJfd4PXE7qE2uZPEd4ymbBSY7ftIxm1D4Ztoxf6//Bf94r8GaZtYagjp/2FzFgtyMfwpspT07q37J4mr/+QA0m8UnKQKCpa9shHAGJT5jBQeCPb9XbTR7hB3xQOl2DkHpw90V31Wdqqm0GC5JNKE+yvttv5lygNpYltIo8BeZVQrin6o81VsjrS1jHwJhbSxytMO5wWZ1fyJy0gS2DiNYk+u+4aQJtMC4Ekk24G3Lkzi3GXRe+VrcKsseUDzfXBe/4s8NIkW0cutxf3J+zeUXsw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(376014)(7416014)(261223233116899003)(22082099003)(18002099003)(921020)(261026121527099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XyR/oH1cKYrujdVQ/I2etzBpHHHvsHu28G8bJjxcj5HX1x6/TGtfPtRALuJu?=
 =?us-ascii?Q?o+GZgdeObyW1Fp6d0EngGBrgkoAhhuUa7b0aly3BQHwJhEq6zOLNh75VElqu?=
 =?us-ascii?Q?wa8kTr96z7GcLg0gEYEweOJKOHJov2lwNrb+g895Jl3CDyq7BupaZGkCGGAN?=
 =?us-ascii?Q?fQw2LOmdBc4UBBSnxRC9G9/TyZNK5bYW6DG/B1F48EFB54KkfuRy0mAROOIQ?=
 =?us-ascii?Q?XVm/ascYwf7SvZRriZ5lSbVZdrh87/heCi2LbB7C9eWRuF2BN/YdRK8DR6h4?=
 =?us-ascii?Q?rL4sRUPCYsysSxu25V/9DgHwiF/bqy767gHp/Nip/qiZp29A7qWDCCLeSN+2?=
 =?us-ascii?Q?ZKlQvxyxm7hQwG7Mn/ETxIeyyjaG6CN1Qxu5EIQ3Rno/cWnyeTxzP8Ri1nyJ?=
 =?us-ascii?Q?1WjplFBD+IJ/TcWoyGwbOUBg720bBXujEUuM9W8vceEAcqfjOlLGKqWIz13R?=
 =?us-ascii?Q?3j2dKMlHRyY6MOY69TykgfTIiYGQJu18FzXqPbUwh+N/OV5W8R1mFeiTcO8T?=
 =?us-ascii?Q?GJSKM1UbGshTba3jfvlKjGNgyCnwb+p9gqREea/HNAJVaymGKPrXobTbH+Vi?=
 =?us-ascii?Q?xQbccnMoDOh8+EyGxqvuWvTJTwbvM6/fT2Qmc9WqCCwMlgvdDdIW6+rbuAZy?=
 =?us-ascii?Q?80hoTTXIcRxooXOLDxHpMZxzvFcx2/QRn+hoz73F4UlHhrI6MtCtpawPgXeU?=
 =?us-ascii?Q?MJtEux9pQ3M7liTaSjhiUdbHPx8hpHWAhmY3wO1lIseiTu+k5nSZRL4+aO9V?=
 =?us-ascii?Q?VQ0+EBeDMtZwiMkTOtvocFTMkwyrOmN8MFHcARsISkhU4xqIbfIAqixZ+DV2?=
 =?us-ascii?Q?XeYkasp7DVA5ANragRdW6YS4H9NsusSSX5BEVEn2WF/rE5b26Ce83LvJF/Bj?=
 =?us-ascii?Q?A2drT0YS9FvPLK9Hmt0PB0yYltjE+TsUhxKLiCk9bLQjLMpskW/WYWAJ/Zm7?=
 =?us-ascii?Q?1uQz139qfwI3E9nlsxnvXdTta5aB3196d2fylmLzwcBuOwEQONgkE5dQMsSt?=
 =?us-ascii?Q?UbRGE4gSzOe/pEoC72yaWskyWVnQMFKGRqhuNwWlVno5gvOfuEPgjK9B/7/R?=
 =?us-ascii?Q?nWF1nVZAAL5F+eAHLg5+AMtY2JTGo12v/I7P0tbnVvRYBsDJpeY9MSlA+xeh?=
 =?us-ascii?Q?XkOvT3qLwHLbpRf6TqnDcunCLFo26IMtpl82HbIpCguuJeeH6hRCBVKCQ1vl?=
 =?us-ascii?Q?n/bRGbIS9XlVpM8WU5kafdSock1cpb4zjLK9dBvLR8WEDT7GvcF0ANJh5VYZ?=
 =?us-ascii?Q?j7sTdBqCy4XzYh/mTV35CXv9CsLGnOiPmkzrXxXpPDgapgg430pWTHstODBT?=
 =?us-ascii?Q?eyAS/S+hhH6b+bQNHpOZoZX7DM4vS7ttAqLPu/Fw8vhcWSH5L16DzEPfYLng?=
 =?us-ascii?Q?70eIob/GGvHKN5MvX0Qv/tx44zfEEqlbDMUy2PR+ttjBT4LiP8A8RZHr1PMq?=
 =?us-ascii?Q?Bx2yiGfvwz/HYA+IdPkDH9kWkHatn5U9dm9EQy0sjB/uktIRWSBA8mNQ1/QF?=
 =?us-ascii?Q?334jIX6qktZlgBxR7m/QrS4CVN3ZiOcUcSYqbSiZx+I7DMry3OHPu30HtHRc?=
 =?us-ascii?Q?HJuc6u7rAhXl4sbTTb5jJ4D9JXkBoFNQPZ+hwhoBPNoSoyODdS7MTt6YsV5g?=
 =?us-ascii?Q?lVMQNrd+tjnpFpX8W3bb4/FerDIJYU/PayjnjeIlJsz4iY58W24MHc1lUabd?=
 =?us-ascii?Q?6vrVmi/NB8LbZFuAbPZvGumb/BbzFzoGoSyUj4lr6C/tWWNM5DefCf1PKm+a?=
 =?us-ascii?Q?u+0Lx2yGPNprkwI59tzxkB0WeNw+6FFJpIxNqMkaDZhwszwjX4TO?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a932eb0c-71e3-47d5-f51d-08df654ecc5c
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:22.2933
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0rcWgRyNlh6usBIq0itlA2HFbqS3DiR5TIDmlYi0KBPxTMtIg3eVH3X+SE2OABbCLm+HQgtWHWsYafgWUxsQccQK1fGRzGd8mqeCQrqBJIG/1ticg9cMTDBFhWQYeWoi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8218

From: Vladimir Oltean <vladimir.oltean@nxp.com>

enetc_xdp_xmit() transmits on priv->xdp_tx_ring[smp_processor_id()],
without taking the netdev TX queue lock. These TX rings are reserved for
XDP, and hidden from the network stack through
netif_set_real_num_tx_queues(), only while an XDP program is attached
to the interface (see enetc_num_stack_tx_queues()).

Without an XDP program, all TX rings belong to the network stack, but
the driver unconditionally advertises NETDEV_XDP_ACT_NDO_XMIT. So when
another interface redirects frames to an ENETC port with no XDP program
of its own, enetc_xdp_xmit() enqueues to a TX ring which may at the same
time be used by enetc_start_xmit() on another CPU, under the TX queue
lock. The ENETC TX path is not reentrant, so the TX BD ring producer
state (next_to_use, tx_swbd[], the tail pointer register) gets corrupted.

The problem dates back to the original XDP_REDIRECT support, where
enetc_xdp_xmit() used priv->tx_ring[smp_processor_id()], always shared
with the stack. Commit 7eab503b11ee ("net: enetc: use dedicated TX rings
for XDP") fixed it only for the case where an XDP program is attached.

Like other drivers (fec, stmmac, virtio_net, bnxt), advertise
NETDEV_XDP_ACT_NDO_XMIT and NETDEV_XDP_ACT_NDO_XMIT_SG only while an XDP
program is attached, and therefore while the XDP TX rings are reserved.
devmap then rejects ENETC as a redirect target in __xdp_enqueue() and
is_valid_dst().

On program removal, the redirect target flags are cleared before
enetc_reconfigure() hands the XDP TX rings back to the stack, followed
by an RCU grace period. If the interface is running, enetc_stop()
provides it. When the interface is down, ENETC_TX_DOWN only rejects
ndo_xdp_xmit() callers until the next enetc_open(), and nothing in the
open path waits for an RCU grace period. A redirecting NAPI poll may
have enqueued towards ENETC to a devmap bulk queue after enetc_stop()'s
grace period but before IFF_UP was cleared (or, for a bond upper, any
time before the redirect target flags were cleared), and flush it only
at the end of the poll. On PREEMPT_RT, that poll can be preempted in
between for an unbounded time, during which the XDP program may be
removed and the interface reopened, which would let it transmit on a TX
ring now owned by the stack. So wait for a grace period after clearing
the redirect target flags in that case too, like virtio_net does.

When attaching a program, the flags are set only after the XDP TX rings
have been reserved, and only if priv->xdp_prog is set, which covers the
enetc_reconfigure() failure path.

This changes behaviour for users who redirect to an ENETC port without
an XDP program attached to it: they now need to attach one (even a
trivial XDP_PASS program) in order to reserve the XDP TX rings. This is
the same requirement as for other drivers with dedicated XDP TX rings.

Fixes: 9d2b68cc108d ("net: enetc: add support for XDP_REDIRECT")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c  | 24 ++++++++++++++++++-
 .../freescale/enetc/enetc_pf_common.c         |  6 +++--
 2 files changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index c6b654ca2ff4..b9e083ac4b84 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -3417,6 +3417,7 @@ static int enetc_setup_xdp_prog(struct net_device *ndev, struct bpf_prog *prog,
 	int num_xdp_tx_queues = prog ? num_possible_cpus() : 0;
 	struct enetc_ndev_priv *priv = netdev_priv(ndev);
 	bool extended;
+	int err;
 
 	if (priv->min_num_stack_tx_queues + num_xdp_tx_queues >
 	    priv->num_tx_rings) {
@@ -3428,12 +3429,33 @@ static int enetc_setup_xdp_prog(struct net_device *ndev, struct bpf_prog *prog,
 		return -EBUSY;
 	}
 
+	/* The XDP TX rings used by ndo_xdp_xmit() are handed back to the
+	 * network stack when the XDP program is removed. Stop accepting
+	 * redirected frames, and wait for callers which may have seen us as
+	 * a redirect target to finish, before that happens. If the interface
+	 * is running, enetc_stop() waits. Otherwise, ENETC_TX_DOWN keeps
+	 * these callers out only until the next enetc_open(), so wait here.
+	 */
+	if (!prog) {
+		xdp_features_clear_redirect_target(ndev);
+		if (!netif_running(ndev))
+			synchronize_net();
+	}
+
 	extended = !!(priv->active_offloads & ENETC_F_RX_TSTAMP);
 
 	/* The buffer layout is changing, so we need to drain the old
 	 * RX buffers and seed new ones.
 	 */
-	return enetc_reconfigure(priv, extended, enetc_reconfigure_xdp_cb, prog);
+	err = enetc_reconfigure(priv, extended, enetc_reconfigure_xdp_cb, prog);
+
+	/* Advertise ndo_xdp_xmit() support only while XDP TX rings are
+	 * reserved, i.e. while an XDP program is attached.
+	 */
+	if (priv->xdp_prog)
+		xdp_features_set_redirect_target(ndev, true);
+
+	return err;
 }
 
 int enetc_setup_bpf(struct net_device *ndev, struct netdev_bpf *bpf)
diff --git a/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c b/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
index b032b586f07b..c58c420e9d34 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc_pf_common.c
@@ -264,9 +264,11 @@ void enetc_pf_netdev_setup(struct enetc_si *si, struct net_device *ndev,
 	if (!is_enetc_rev1(si))
 		goto end;
 
+	/* NETDEV_XDP_ACT_NDO_XMIT is set only while an XDP program is
+	 * attached, see enetc_setup_xdp_prog().
+	 */
 	ndev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
-			     NETDEV_XDP_ACT_NDO_XMIT | NETDEV_XDP_ACT_RX_SG |
-			     NETDEV_XDP_ACT_NDO_XMIT_SG;
+			     NETDEV_XDP_ACT_RX_SG;
 
 	if (si->hw_features & ENETC_SI_F_PSFP && pf->ops->enable_psfp &&
 	    !pf->ops->enable_psfp(priv)) {
-- 
2.34.1

