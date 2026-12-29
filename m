Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509374;
	b=A4zWyLlX9D5JvU+VvgWG20dqHUR426EAlbHJ/KLT37aegLV7tjdpaydDl+NH3Qu0czWx
	 7IpW+Np6zR11sBAjkpzrMN3cil0+V1iDoDYkwJnfFY5d5VH5+mjWRfKWXwImCU4nj91ww
	 E/StteuWiukNvM7PX9Qm4vTIRwUaOje6tdjzsrLnJKfKHV2Db8ZOOWpL71HkOYtSF7nmD
	 AMrNW6riV8WdH700avK64s/DbPyDgKQSFROn20fL3Yp0ZFAOTDDi4O1454m96Vtx6T1Zy
	 xylZwDgFuYhIQImJ5Otohc7vK4RW6WIuBw9mbsKW49CAEb+cQwRQi9ZYlgHrAbY/B5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509374;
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
	bh=+Ba6Gv45UUyio7iBCUwYD+Nt5QPDBqMFqBIhOoIhLVY=;
	b=uQ3ino/sD/NUhx7IFRFMncIlLwxoY382zCGdgjrLhOHdI2zGMVO5Pg6GlSUawBkHtpnd
	 JBcB0NoFLZU/p8eh4szbdj2CmJBe0RxHX5TuX56omB6WOgnqVK5njH9a3fCea+4xCIzpJ
	 suh4sJMKTzXjcYEvsOv3WHTCu/J0aQvCeVZLpfZ/pmo0YTYD9NbHw2JWniBiJ11kbKfku
	 a8XAOcSZV6dmF2cI7IPSnI7qjKnunGUWPF+cKZmZf5DahA+g3fNK9KshYr6Y/5YRet16Y
	 KqjHGD4bF/Nk+Qc8kL1L/2Y5uzcmliUDN9GUlQHTqwO/ni4jmzHiD13Esg1AXdJVHzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ayRQAXe+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.18
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013018.outbound.protection.outlook.com [40.107.162.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC00B606A68C;
	Tue, 29 Dec 2026 01:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC00B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ayRQAXe+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=azGiPe+aST3xV2pbAbSI3oL9PsSymmpiAqwLcbn5izfSpDyoj1weN4xukXyDXHaXf6RqM/9Wlqy8x/DCcGMkgBr3OJ7kSELMeYsD7kgaXknElDCQonotmBhWEM1ElP8WtShf/vH/Cvan9kcCClDCStf38tMBWrxw92mvkaCOuSyOxf4XVE0Qh+a9Kr5Oay6LVAABsGH9PuBw2LECNSQqkiqhoq1E6R5E3kaw6hN3NCSZ+IkphcVMlVCy8nBIIh5g+ox/Lqjx38SG0OsBPb97orsvYUOuVs3h0/z5IwtK2b8LIBa5oB+SxlXCjIZPrwnsJ2nGK3qfUX/+tPZfQHNR8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Ba6Gv45UUyio7iBCUwYD+Nt5QPDBqMFqBIhOoIhLVY=;
 b=L4/yciLDS8Gqh6hTWeKQ4Na2EP6/+O+zKa98dIQktAZVqy/ak1cBzkxB4g+RrYX00j+JS8/QN4fNpn4zMXQ5zVvvrfruXIJ3plaWevUZcz53KQgax4DOVONg9u18kby2a4asxN9rRxQXI0V8rgMpJT5v5Y4S1QBUIhk1JwY3vjV3g1nnec10wplu2Ah3SEwHUoS6buC/x5HFEk/m9lXSssrdcg2b5JFYi8O9/hq5qQuvu1DFanDiCrkiCUj692OqUtJTOaqvdvyadPIZHk/SGqaaCN23+7eJi+tJy49pmNnDfKUPtMobSjTZ0IAzVvzwDDs75T+2IuaxNzz7jhZBMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Ba6Gv45UUyio7iBCUwYD+Nt5QPDBqMFqBIhOoIhLVY=;
 b=ayRQAXe+BnoG/5npAw0tP+Y7qq6k6/sE8G+yb72PC0w4lI1+J7XJqouV/FgzXDHwGeNi9bvYJGEkhieWXdgJCNZx+YCpGmKCANFX9GglEH3bgHXJyUvRvxet3fMjUDM5rc35S1+rX0Fu2P2AB11lLX9zQF0lNUeM1gzyqJ08vzsznNLh+P6Qfa84G1423C7AF/QQsEAKpamuxZWD3Q4XmjogVT77HpYcOorV3K3U7H+ujT8wTQxRMMYr+q65YeJJgVMO6C+pPFW91peyA17G+EXRS6bYYhxt2sRBwZIPJkXgHZVdT+Cr6JBy+bdzhJXnHAhyKNH28T6JQeIpZakvSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB792159.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:56:10 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:56:10 +0000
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
Subject: [PATCH net 11/11] net: enetc: forget XDP frags released by the BPF program
Date: Tue, 29 Dec 2026 10:00:22 +0800
Message-Id: <20261229020022.2017011-12-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0166.apcprd02.prod.outlook.com
 (2603:1096:4:181::20) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB792159:EE_
X-MS-PublicTrafficType: Email
client-request-id: 058d3c0a-e505-4e8f-bb36-355e720c43a9
request-id: 94f161b0-6f0f-402d-d317-08df654ee8dc
X-MS-Office365-Filtering-Correlation-Id: 94f161b0-6f0f-402d-d317-08df654ee8dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|19092799006|376014|261223233116899003|22082099003|18002099003|921020|10067099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	x+ZOehbFBwy3CD6DpSAeNxnAZsZtyVR702wnNQ3oZ6NsanKyMIUAf+RydHVyEeiL//6qYwp9XDy93vZNKTOEDVvusVbPqwpUCyZlhFibxwSJ8L8+y7/u/xgfPPArahAqokzY3BQnOOF0hVc5AYKINNeXNKk75c0pgruP2Lg6tfVnpIj9f2mCoWEyUz9CQ/DYGD6Lxk2nSB7HHubp2kbMHg9A0wmuoVDvBlpNwMXHgAhPheg5g94KJTiFbxxSW2i2iGmDRTDtOg7kY2o3c35X0wmKMQywf67qWEvKaTIU5Lthpz9cfcm6vpO/Eayxq9q57DnHfPJRBHwgberwcAQlSvXcDQB0y5RyyQGHkRPMsEKfB5JfOkvgjabYvFm0HQQKEwPxAHovq0+XrEdOk5I7bhz74663UzOqtJpBG3piHz5wvusVJLhlgMftaaZ3r32Gew6oEo66awXRcWs4Na3/SvON5JD47d5eV/GW5Cvt2LUpkxGO63tb2n03PH1hPdTkxNH6uwiumMsd1va62arIXrqpK3VSOXg2fAMTQSfZimAVcjvgf8HGpfY8qCRRaqxi1Ci7i8KGWAYUsSKzNd3e1dnxs/SV91F9UUfGaMT7EzORH1wZFzUWM0INBClpJW2kyXFxBjJqpdtfp23KYQ+kMjT0/EtudKqqjY460A9TCj3Ug1q7z1iORh5JrN2zWDuKfCTsQd4oocpYUXeasDPw0A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(19092799006)(376014)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v/1sNtk6iYRr3oXHtyaBU3WnXxuOZjCMltN2n4O3xfgGnQYqWDDz/EEuJuhH?=
 =?us-ascii?Q?3DWX5xqCcc/BW2QlslWVbAgtAKnqMdFdUKyN/W4S3ABJSMis8GUgE0roiXm3?=
 =?us-ascii?Q?KSwfEz4KHOWX96nwbOL5va9hP9KL4+PwGcXu2zQlflroEIs9urinpLWpZtia?=
 =?us-ascii?Q?ZJLU964/yF5BM2ilQoLTuUp2xEXtGaeeSEy8Nl3rdgwoxdNU3VZMHAkAcsut?=
 =?us-ascii?Q?IkJYL7SGaNwuqdbcrhie1/WfQcgr6FeyOawUeCyFCvEJG0bqqIkjRUNkMpEl?=
 =?us-ascii?Q?dYjr25iktuYA/zrzc9f092UG+x7zHE1uelJNXVTeupoKtJHxegiflWeEbbux?=
 =?us-ascii?Q?4+oRGwdECTJaYpCKQNUqUlnC1UGSxJOZQVaSgvzwWGhzbnYh90z13TZe2OH6?=
 =?us-ascii?Q?OrDiVLTMwEAqgh0LMm/8+Lrp98zaz7VrSpjgtpeLWnCNw1Wofd1xvA2cm9sV?=
 =?us-ascii?Q?Dv/mvej0bROP4IDQPE2AVcV2eFzfExDFWilQQC6/S+yg532QvtDAXvf6GirI?=
 =?us-ascii?Q?5OBcTdEbo+hbKARFC8p7JtnWtEOfEWibUbJGgIY70rLNMXMgqNPd9UOaSV7Z?=
 =?us-ascii?Q?vFYt3fuMc9VvGGSqEDZ3t2WzhURhhVT8itiKbWmQioHaD4AVk9RIQq2gYc5I?=
 =?us-ascii?Q?DAmHdbhMLJ7u5RePmqyPRwtyOvAvCSqYaR54ftC/bDxRJypdk7M8OfUl9eFY?=
 =?us-ascii?Q?yjINYMah7RF/LDg4/hMxYyKiKXYiP0sHV8cg1Qbd+6520JeMvrkO8ZM1JMeL?=
 =?us-ascii?Q?zg1B0sHnjjCckPw29WD51trL382z6L4KDOM25wpM2hG+GI/DQVXT2mPZCF4C?=
 =?us-ascii?Q?x+7gjewnlcSPlriiu6PXhy2H31O/LcWlwllC8B1v2Vu2L5Ert/WT42qJCMnr?=
 =?us-ascii?Q?y0dDowI+/6M1BJuzDKvdckYAaPtxUheyx5s4Afy7Bis/SnYIZFcIovULkYYh?=
 =?us-ascii?Q?LINc/6cVr/TO9StYWcnyCYHISfFToDzDn6Ub/pThivu3vbhBBD9GDiC9L0XD?=
 =?us-ascii?Q?/Pyzn8Q4HDEe54q7caVmaQ1kV7G3Ig4LIeJgh62tVy65b9c2KIrQa5ncqNK7?=
 =?us-ascii?Q?/Nv34qkHRZgM99hhVWUx979hEInfZKsALbW3Rrez5LcVA+7+AU959wG6o2kw?=
 =?us-ascii?Q?4czMGFmAE8U1ql2FbYVJ34MRoe/4eS0yGPCBV0XjjgVOm3sR9NVUrS4pcsv0?=
 =?us-ascii?Q?AHDTXhRMkUduLOAEvKMkBn+0lA7EAskQyBFhNBNTcFVd7yu9DNublCrcVVkX?=
 =?us-ascii?Q?CeMyMIWHMxO54VZEh64VkfapRvGOrYmNndhP1BYJvIyTTdNKcB0rl63O+S/A?=
 =?us-ascii?Q?EhUhZv/3SvGZlk3sjDFe8srGY22OClRojyrrhsb7XdYpQYNwCrG9sAQSVUG+?=
 =?us-ascii?Q?E22SZgYPI+CoLUM9CHPly/FgudLh7VRx8yh+sM/Yy6Es9t8g589QfOLbxWmC?=
 =?us-ascii?Q?dbJdKx5rCwW6Rk/PyxaMs2ffBLt2Z/HRHBhSYs3iJhM+H59dItHUiItMsiND?=
 =?us-ascii?Q?OrRVYb7rXg1670worpgvypZdy85bStd5rEpcB307bccpUhR98tUo248aebfW?=
 =?us-ascii?Q?xjk4r9JNj0m+uyAaed7+M7RIqCA8trdFuuDbmWlQqDYwZVwZuX62ICFlpm0w?=
 =?us-ascii?Q?9TTnMLTwRNpKd5/EMSBc/bJQK48lijiv6BreAQEeJ2mg5Y9y0/QnxwX4vkh+?=
 =?us-ascii?Q?XWWZ9D8zPh5UgmnoKtyT0saoi0btCFZZq0aOYruEcMdMbNi5oDO8Vc6Ni3qW?=
 =?us-ascii?Q?iuYpZj3uSG8g9aldcxwRlgwYDHxUZlooi3dSRsPPkCKh6Mp0RxTY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94f161b0-6f0f-402d-d317-08df654ee8dc
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:56:10.0485
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cuUE3BfvlQLpUWQ3Lx2fur5tSdkyBxreVNbXhsO+fearcnfZZyM+tnFxVuZ+KK/qBuvwYjzpXumiRjNydM3L8rIdRhOvrWiefmESo9dzC6HdY1pgT5lnSCujlkDLkcYh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB792159

From: Vladimir Oltean <vladimir.oltean@nxp.com>

The driver registers its XDP RX queues with MEM_TYPE_PAGE_SHARED, and
builds multi-buffer xdp_buffs since it started setting the frags flag.

A frags-aware BPF program can release some of these frags, either from
the tail using bpf_xdp_adjust_tail() with a negative offset, or from the
front using the bpf_xdp_pull_data() kfunc. In both cases,
bpf_xdp_shrink_data() calls __xdp_return() on the frag, which for
MEM_TYPE_PAGE_SHARED means page_frag_free(), i.e. put_page().

The driver is unaware of this, and keeps the page in its RX software
BDs, but the page reference it was holding is now gone. Depending on
the XDP verdict, enetc_xdp_drop() puts the page back into the RX ring,
enetc_bulk_flip_buff() increments its refcount and reuses the other
half, or XDP_TX transmits it and recycles it later. In all cases this
is a use-after-free.

The page must not be freed while the RX ring still has it DMA-mapped,
but the driver cannot run code between the helper dropping the
reference and the page being freed. So, for multi-buffer frames, take a
temporary extra reference on the frag pages before running the BPF
program. A frag release then only consumes the temporary reference, and
the page stays alive.

After running the BPF program, walk the RX software BDs of the frame and
match the remaining frags against them by page. The remaining frags keep
their relative order, so this is enough to identify the released
buffers. For the frags which were kept, drop the temporary reference.
For the released ones, unmap the page, then drop the RX ring's own
reference, and clear rx_swbd->page, so that the verdict handlers skip
them and enetc_refill_rx_ring() allocates new pages in their place.

No BPF helper can release the head buffer, so it does not need the
temporary reference, and single-buffer frames are not affected.

The XDP_TX path does not account the released buffers in
xdp_tx_in_flight, since they will not be recycled, so the refill logic
also handles them correctly. Skipping them also restores the one to one
correspondence between the RX software BDs of an XDP_TX frame and its
frags, which enetc_rx_swbd_to_xdp_tx_swbd() relies upon.

Fixes: 8feb020f92a5 ("net: ethernet: enetc: unlock XDP_REDIRECT for XDP non-linear buffers")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 103 +++++++++++++++++--
 1 file changed, 97 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index f71ca8e7612b..55253b3935be 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -2020,7 +2020,7 @@ static int enetc_rx_swbd_to_xdp_tx_swbd(struct enetc_tx_swbd *xdp_tx_arr,
 	int n = 0;
 
 	for (; rx_ring_first != rx_ring_last;
-	     n++, enetc_bdr_idx_inc(rx_ring, &rx_ring_first)) {
+	     enetc_bdr_idx_inc(rx_ring, &rx_ring_first)) {
 		struct enetc_rx_swbd *rx_swbd = &rx_ring->rx_swbd[rx_ring_first];
 		struct enetc_tx_swbd *tx_swbd = &xdp_tx_arr[n];
 		unsigned int page_offset, len;
@@ -2030,8 +2030,13 @@ static int enetc_rx_swbd_to_xdp_tx_swbd(struct enetc_tx_swbd *xdp_tx_arr,
 				      page_address(rx_swbd->page);
 			len = xdp_buff->data_end - xdp_buff->data;
 		} else {
-			skb_frag_t *frag = &shinfo->frags[n - 1];
+			skb_frag_t *frag;
 
+			/* Skip frags released by the BPF program */
+			if (!rx_swbd->page)
+				continue;
+
+			frag = &shinfo->frags[n - 1];
 			page_offset = skb_frag_off(frag);
 			len = skb_frag_size(frag);
 		}
@@ -2052,6 +2057,7 @@ static int enetc_rx_swbd_to_xdp_tx_swbd(struct enetc_tx_swbd *xdp_tx_arr,
 		tx_swbd->is_dma_page = true;
 		tx_swbd->is_xdp_tx = true;
 		tx_swbd->is_eof = false;
+		n++;
 	}
 
 	/* We rely on caller providing an rx_ring_last > rx_ring_first */
@@ -2060,12 +2066,86 @@ static int enetc_rx_swbd_to_xdp_tx_swbd(struct enetc_tx_swbd *xdp_tx_arr,
 	return n;
 }
 
+static int enetc_xdp_buff_nr_frags(struct xdp_buff *xdp_buff)
+{
+	if (likely(!xdp_buff_has_frags(xdp_buff)))
+		return 0;
+
+	return xdp_get_shared_info_from_buff(xdp_buff)->nr_frags;
+}
+
+/* The BPF program may release frags of a multi-buffer xdp_buff, using
+ * bpf_xdp_adjust_tail() or bpf_xdp_pull_data(). These helpers call
+ * __xdp_return() on the frag, which for MEM_TYPE_PAGE_SHARED drops a page
+ * reference. The RX ring still has the page DMA-mapped, so take a temporary
+ * extra reference on the frag pages while the BPF program runs, to ensure that
+ * a released page cannot be freed before the RX ring unmaps it.
+ *
+ * No BPF helper can release the head buffer: bpf_xdp_adjust_head() and
+ * bpf_xdp_adjust_meta() only move pointers within it, bpf_xdp_adjust_tail()
+ * stops shrinking at ETH_HLEN and only moves xdp->data_end once it runs out
+ * of frags, and bpf_xdp_pull_data() copies data into it. So the head buffer
+ * does not need the extra reference, and single-buffer frames, which are the
+ * common case, do not pay for it.
+ */
+static void enetc_xdp_get_frags(struct enetc_bdr *rx_ring, int rx_ring_first,
+				int rx_ring_last)
+{
+	/* Skip the head buffer */
+	enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
+
+	while (rx_ring_first != rx_ring_last) {
+		page_ref_inc(rx_ring->rx_swbd[rx_ring_first].page);
+		enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
+	}
+}
+
+/* Drop the temporary references taken by enetc_xdp_get_frags(). The frags
+ * which were not released keep their relative order, so they can be matched
+ * against the RX software BDs by page. For a released frag, the temporary
+ * reference was already consumed by __xdp_return(), and the RX ring must
+ * forget about the buffer: unmap the page, drop the RX ring's own reference,
+ * and let enetc_refill_rx_ring() allocate a new page in its place.
+ */
+static void enetc_xdp_put_frags(struct enetc_bdr *rx_ring,
+				struct xdp_buff *xdp_buff, int rx_ring_first,
+				int rx_ring_last)
+{
+	struct skb_shared_info *shinfo = xdp_get_shared_info_from_buff(xdp_buff);
+	int f = 0, nr_frags = enetc_xdp_buff_nr_frags(xdp_buff);
+
+	/* Skip the head buffer */
+	enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
+
+	while (rx_ring_first != rx_ring_last) {
+		struct enetc_rx_swbd *rx_swbd = &rx_ring->rx_swbd[rx_ring_first];
+
+		if (f < nr_frags &&
+		    skb_frag_page(&shinfo->frags[f]) == rx_swbd->page) {
+			page_ref_dec(rx_swbd->page);
+			f++;
+		} else {
+			/* The other half of the page may be owned by the stack */
+			dma_unmap_page_attrs(rx_ring->dev, rx_swbd->dma,
+					     PAGE_SIZE, rx_swbd->dir,
+					     DMA_ATTR_SKIP_CPU_SYNC);
+			put_page(rx_swbd->page);
+			rx_swbd->page = NULL;
+		}
+
+		enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
+	}
+}
+
 static void enetc_xdp_drop(struct enetc_bdr *rx_ring, int rx_ring_first,
 			   int rx_ring_last)
 {
 	while (rx_ring_first != rx_ring_last) {
-		enetc_put_rx_buff(rx_ring,
-				  &rx_ring->rx_swbd[rx_ring_first]);
+		struct enetc_rx_swbd *rx_swbd = &rx_ring->rx_swbd[rx_ring_first];
+
+		/* Skip frags released by the BPF program */
+		if (rx_swbd->page)
+			enetc_put_rx_buff(rx_ring, rx_swbd);
 		enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
 	}
 }
@@ -2074,8 +2154,11 @@ static void enetc_bulk_flip_buff(struct enetc_bdr *rx_ring, int rx_ring_first,
 				 int rx_ring_last)
 {
 	while (rx_ring_first != rx_ring_last) {
-		enetc_flip_rx_buff(rx_ring,
-				   &rx_ring->rx_swbd[rx_ring_first]);
+		struct enetc_rx_swbd *rx_swbd = &rx_ring->rx_swbd[rx_ring_first];
+
+		/* Skip frags released by the BPF program */
+		if (rx_swbd->page)
+			enetc_flip_rx_buff(rx_ring, rx_swbd);
 		enetc_bdr_idx_inc(rx_ring, &rx_ring_first);
 	}
 }
@@ -2104,6 +2187,7 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
 		struct sk_buff *skb;
 		int orig_i, err;
 		u32 bd_status;
+		int nr_frags;
 
 		rxbd = enetc_rxbd(rx_ring, i);
 		bd_status = le32_to_cpu(rxbd->r.lstatus);
@@ -2131,8 +2215,15 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
 			rx_byte_cnt += VLAN_HLEN;
 		rx_byte_cnt += xdp_get_buff_len(&xdp_buff);
 
+		nr_frags = enetc_xdp_buff_nr_frags(&xdp_buff);
+		if (unlikely(nr_frags))
+			enetc_xdp_get_frags(rx_ring, orig_i, i);
+
 		xdp_act = bpf_prog_run_xdp(prog, &xdp_buff);
 
+		if (unlikely(nr_frags))
+			enetc_xdp_put_frags(rx_ring, &xdp_buff, orig_i, i);
+
 		switch (xdp_act) {
 		default:
 			bpf_warn_invalid_xdp_action(rx_ring->ndev, prog, xdp_act);
-- 
2.34.1

