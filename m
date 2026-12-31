Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798706390;
	b=Cf1JZHbFm+BBjMS/fFyRrrS8gbMGDk1UUJmIrMG88Bmcb/hU0J+0Wy66gqxF2HHTHZaQ
	 kpkcdHdHQZAJyOaA6ax83j6nhdvUz7WXrAQfRHUh0DNHdY4ZswoJSehtMYTVs0ttFzgGo
	 QhOL++VGGgvOUJu2A0PE50S/DYx1/VuWnFsJYHmMCsFToCTyLUlpaXlH8f9GmPe6g9XmJ
	 BLmYhNWeGDAiu3yHEYcTCYHOgJLiaE2d823r2SxSsTlMZ2nSYvNu1ewY7mz6np4Zt/0VS
	 dwBoG8bK5cKh4PPLAvjEy5kmzHVcaaMgGRrmGIJMAZ8SxmroCDneY2Oynj/u7dUeA/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706390;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=gjPgOo154dzPeE+c1jQ9IjvxuNLJdnscSctwlOmMeN0=;
	b=jQ0y/i4T6Req7WeXlV2Svp/RJUCzh6ZhT5cU2NeOMQIGgXAULeau/ppjVtDLY2t9HLyx
	 utG1RaVFsqAr5hEC7r1YDs+EPpl2wjF8X+ZelR3PTrULD0y6QTjWOpqdOrs6bBzmmJZ6M
	 ey1ImyHwLDSuLjLihHDNi0/qRQCEjmAY3x+YTq6/pWAVrCYJcp1OJqonQBHnAWzfN0LTy
	 7zoZ1cYvnsB+GJvTeFExXaGaJF3TgkwgquafuK3by1miECPUVK8yi/ssBfGbthaZImYmZ
	 aFhpKrtGWisz0ua+rh8b303Kt2V0wbz1xX0YWfSYFLg7qQoSIv1WROTM7uCpZa004ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GSSWUnXR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013050.outbound.protection.outlook.com [52.101.83.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6E8606A31F;
	Thu, 31 Dec 2026 08:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GSSWUnXR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PVyDbZXbMgaaL7hcO8X6v0XEQPfX5kYQf/Pni7sMP5Y5i3JzzSsKWpaimepL61e0gCEtri10g/CWXiOrdIRWgAM8ax8UmFqWZg3lxYBD+ANw0XwOu8KKCDolQKYiqEXuV2mh+ueW/nZ7vsN5N+8FJvoOMJUTL77bTuX6iZFM2vhtR54mOgcNJYn2CB+12RRQwQkUiroCcS82ZL2rfSOfjLhxaquxfRdvASfC5U7uwUBA4+3DdCkl3DN6HSv2IOgNRpNMpI8pWITQXeb+4wOCzcMIls0qA3sVKmmlFSmiwTGARGTc/6sosCS8+kMcU5TWFTs38MsxNfhmPloICF3/MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gjPgOo154dzPeE+c1jQ9IjvxuNLJdnscSctwlOmMeN0=;
 b=nEZ/Dif0vOMb6xokbHsHv28ShoHiGaGHKpHaeLPcSg3VRgIaMoRsYBsMTxk3Vu2QGdX3Pq7xoT9/WSj0IQQgYN5jGxwQ4PAYuqUK/NQQfSl5g+yBUOR8u4+pLXcpA1NbMsYg9LbV42RAjfNZU74GIkXUyujE67+Ij63Lbl9dDllHWXdcgzGGvusjNhFfU7HWEL959VUqbFybC2U5f0EWOP966IkUJUE21sKqQiKwW53GrrkexkV5B97yh1Fp3Hci29b1sJfHoSK4q/JF9VqGGQaMWmVOWmZpjG/atsYrWaW69Zj5T8fvzT5AQPOehxrGqNFz4bryKzvZ1RQLJRkV2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gjPgOo154dzPeE+c1jQ9IjvxuNLJdnscSctwlOmMeN0=;
 b=GSSWUnXRTpkzTkTQSmioS32KM5qIZXWQstBzPnxpGF6gd/7Jkqgp0NasUvMUUS2XeXwnrxAE3gLK/Pkt57cPQtLb5P6iAohKxPdzk8hd00OleEF5YMI+xRBH23FIoaGCHdAgPzYpRqOAeahNTHm4Ag/56LrzybqzY6MiTgWIPL5pXGfwBBltVBiUHGbfwaKbepJfm4qGY32AXIuaH839DOctGgtI/eSdG8uWsgCUM2nzny8xSEddl0s1PJHtjiDydryzdx9I9dj0zdcdTfOHTmbi/gBZKmwuMnWRN2/8/3LJarUl+hYJELvJ61M69spZP3Kqr5x198KbTS4xyMXz8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by CPJPR04MB511717.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 08:39:46 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 08:39:46 +0000
From: wei.fang@oss.nxp.com
To: frank.li@nxp.com,
	shenwei.wang@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	richardcochran@gmail.com
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net] net: fec: skip MAC restart on XDP setup when the interface is down
Date: Thu, 31 Dec 2026 16:45:07 +0800
Message-Id: <20261231084507.3834822-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SGAP274CA0021.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::33)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|CPJPR04MB511717:EE_
X-MS-PublicTrafficType: Email
client-request-id: 388a1bea-27b2-4df9-b9ee-2d95fc1a153d
request-id: 269acd0d-0bdd-4e57-ced1-08df67199f62
X-MS-Office365-Filtering-Correlation-Id: 269acd0d-0bdd-4e57-ced1-08df67199f62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|1800799024|7416014|376014|261223233116899003|18002099003|921020|10067099003|261022075727099003|261102123227099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Tg8w98e+6QLJ2fThHL1aPy6w7bmWb0EZbbsMSdbO9fFlvZ3a/0H6JOg2/xsNK2gve85Rb7/RcsxhQgd3rZMpZqxGbfwleDH3KlwZNG7xZIuqSL2M/0vWT37+/34yJkxZisssX93h3mqokMVcrnsPpIINVnhq5oN7EAm0TYQsyH9zBvqyGWS1xh4/OS/iFuu7I1QwviJJmpxkLzeT1uvFkOQ16V7yUP5Lq9ntcE3uJr2h2JzSvWSJVZIIycYF+YR6tmTRxiz/DIohapf+XglVMX476FJ3L3WfW06y/UB0r97hvZtyQ+qHQYsmdfhybyjrHzxCKX9qN5OAzwyiJsJz2Hjyz2TeW2LhLxftWlxjI8HXJIdxOOLjoj5vk+doNF1znKyKVeOhZYnVtqsE9OdzQXAMZeoRUqs453gv1BfLP+xnBuXlRY6gVv8R2Y/pSaTKi0NKVh+sRAiM3EUCTPt88ZVs5n2+mpFDF4/6Le8Wki8hslQkTCMoY7uyiJpom8wlMoYJ5OsYDv4R+uIH5eTc3EdmJl32pQw6rUPR8mXy4aKUHni09jYp129lxjS9DI2mIEt5/hBEGqk7VuNnC6BX/tjFlBx+WuFmCSLXgNNP8iSGEp4fc9hcd/EfjTSkURf21gQ2TKCAeZSZuwFMfd7GKTd47QihQrNN8S5D/w4V1vtcFVF6/wkmOcr4l7aM0ZtCkX2CXC1Pa5PpYiOujB0aVw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(7416014)(376014)(261223233116899003)(18002099003)(921020)(10067099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oUEvbqFRSkLV3q4IK74oqfM39+a7010a8Cbdaanrx8tQ06virEB5vNMM7dpM?=
 =?us-ascii?Q?aD5WqyoGpn0tW0/pdrn4QbI4LqWMGYqJM/xoqss3uO7aXomgf2HY111yJVvo?=
 =?us-ascii?Q?4HKxxawywYiy7faoiByW01KC2HvlucTSS49iouH33HZJkaiWQvl90kqQToi3?=
 =?us-ascii?Q?7M6KFtvmQPmmwY1LdELAW6Bf5D2GsTNgAcKzx6tk1qS06r5qFyn9Ugywwdbt?=
 =?us-ascii?Q?wlPCiegnhDEzcTo59W8XMYtqjhVPR7R8fNAVBbzJ4lPxcDZ+vcYY/UMtKTQq?=
 =?us-ascii?Q?NRgH6xyCUyva+0Xzrenl235lK3WZ11kgmdb4k//mEE9egw0sns3S/p0f6Q1V?=
 =?us-ascii?Q?r5XEB2FjSnqLDMzXf84OUx/DuIifSSdNsld7JGh4gOSaUNBey3ESWRxtqCBN?=
 =?us-ascii?Q?WRIQ+MIaL1VNcFD6vzrPxUf6FS7+LZRNi4vgcPrh70Qpu0dhFSIbInKu8u+7?=
 =?us-ascii?Q?fEOBWo0UEIoe3NPZAvkP2LD5y6KE87yBSMYfZhY/ERtNHWRte1Kif1uwKU9p?=
 =?us-ascii?Q?ioexRh8GxaRlDmlz1r7j8VVJ3i9y6jz4bUEaJxYh5Cjzo3BkmMfGYNnmcCvH?=
 =?us-ascii?Q?zwjN8VP/w9POSmgXmKOGwB8oAL1U8D1V0DV8gLpngMtWd4kPFi2Yn0Axyb2T?=
 =?us-ascii?Q?490FrgwOmZ8RrZQW9SWFJcXumEjalcTobuzuYX/5HnDFsG7o9c+pdifJPVV2?=
 =?us-ascii?Q?zlas/WoUxIVVZ/oNKggpzXt8LAzKNe8EbPIaKatx4/tdhelBCJ7aGOcIDSjI?=
 =?us-ascii?Q?rAeDOBJiSSDWAJs6RYmrBXexJFHEXcbL6+miDS7C7hopUryo2kwsK/hKg0Sc?=
 =?us-ascii?Q?Oy0uMBthGovwNWxhlK7YefRQGWjtGrxSUJNOQKi0Lrg1T2R/lGaMSmNoQZeO?=
 =?us-ascii?Q?afY/1QVz/KuEilmtblmtnKlKdUUcn32Tu+lH2Dx9exPCVav7Lnq0c/MHbe9B?=
 =?us-ascii?Q?03SkOYzEHS+LfLL5CGWkwy2AvfRtwiB9gwsche1Ddh7LFJaKEL5lF749rUpl?=
 =?us-ascii?Q?k2B7Cjec6CBnN+H2qLZe4ahGiCZWVfJCQzcX+nJpQDPcpRDs/y62Me9BG9Ml?=
 =?us-ascii?Q?L8BIrtzYesPOFvFhYsjiUntCL+zzzRzaY7VVMoceixCHBiWqOpBy2R4BFpNx?=
 =?us-ascii?Q?mOKeayzOwXqmWJBIQFM48td4WIfG6If451hIvXWR6wB2Kr+DtylszWX5ToFL?=
 =?us-ascii?Q?jCkRQZEwgOrtzBLXCYrhQj9V0Ts+rtbJD6iVlnrlsn0ZxBVecp686GdpVKiP?=
 =?us-ascii?Q?0IISIO/S0gdD7LcMv2Vn6jC+F8ucbtlnJSAdzpl0KlGhM+tcJzxWSEWNdxHl?=
 =?us-ascii?Q?lr/1c/ZynVGTEH7fBzx6voZUbaofWiTYU8ipYXwUwMAUfx9ti5h4WxqLqLUa?=
 =?us-ascii?Q?HZjCk9TivwyWy8hZFY/g0TD/kVEiN9sxpQVbGK7l59bkBAnDDghM0rNLUJLJ?=
 =?us-ascii?Q?Ep+pRpwScVwj7lHMt+N7bbwFCPCDeLVSYu+NpTH9F84LiTew3boGP+FsgFAZ?=
 =?us-ascii?Q?aZPlz8WwX/gBht/US/sxdRpz4TsvQZFTIbC7Dc6G80czya1Oh05WJIcXDwPH?=
 =?us-ascii?Q?88VrFX0TmfYfWpL8cazgZKTbg0ca/ZddLfu2j7ZmKVsT717+M1mWAHNo+U8m?=
 =?us-ascii?Q?uaod95WpQtgIhg5HNBcWEcN/bFJeN8eJPsdtp0/CZP/XZhmMWVwPpp13lIbh?=
 =?us-ascii?Q?Rm8fzSqxwdn2kbjYTgty7nOpz6dIcPr59+x0CEOU1ACy3Vzd3WlzEXChSJVg?=
 =?us-ascii?Q?UfMKzHUllNs49jLK6WVjysQjDZ0/pvzCHY5IYz58OOE8pFN+2/M9?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 269acd0d-0bdd-4e57-ced1-08df67199f62
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 08:39:46.0568
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q+150MneM3/6o0RR1DLPzR0z7XiwTl3nLDUhTr1ijqirc47l6q2/KQ4DvFeO1Wp39q+M3fQSTe1vAB/+RYWhh/GvJYax7t86vBWqfVz0jxOg9QPlEi2zqFVY/Rs/4DKu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR04MB511717

From: Wei Fang <wei.fang@nxp.com>

Attaching or detaching a native XDP program unconditionally restarts the
MAC, even when the interface is down. If the device is runtime suspended,
this accesses registers with the clocks disabled.

Update the XDP program regardless of interface state, but restart the MAC
only when the interface is running. The open path already initializes the
MAC before enabling packet processing.

This issue was found by LLM, and it can be reproduced when running a XDP
program on a 'down' interface. The simplified crash log is as follows:

[  148.321146] pc : fec_ptp_read+0x24/0xa0
[  148.324976] lr : timecounter_read+0x28/0x90
[  148.403696] Call trace:
[  148.406133]  fec_ptp_read+0x24/0xa0 (P)
[  148.409962]  timecounter_read+0x28/0x90
[  148.413793]  fec_ptp_save_state+0x3c/0xc0
[  148.417796]  fec_restart+0x8c8/0x8e0
[  148.421367]  fec_enet_bpf+0x118/0x340
[  148.425025]  dev_xdp_install+0x174/0x3e8
[  148.428942]  dev_xdp_attach+0x1ac/0x4e0
[  148.432772]  dev_change_xdp_fd+0x15c/0x208
[  148.436863]  do_setlink.isra.0+0xcbc/0x1000
[  148.441040]  rtnl_setlink+0x190/0x390

I have tested this change on i.MX93-11x11-EVK board, the crash cannot
be reproduced after applying this change.

Fixes: 6d6b39f180b8 ("net: fec: add initial XDP support")
Cc: stable@vger.kernel.org
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/fec_main.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
index c1d779305de7..a97903406d5b 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -4664,9 +4664,8 @@ static int fec_enet_bpf(struct net_device *dev, struct netdev_bpf *bpf)
 		if (old_prog)
 			bpf_prog_put(old_prog);
 
-		fec_restart(dev);
-
 		if (is_run) {
+			fec_restart(dev);
 			napi_enable(&fep->napi);
 			netif_tx_start_all_queues(dev);
 		}
-- 
2.34.1

