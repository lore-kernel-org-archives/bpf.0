Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509361;
	b=WvOYaKpy9gWk3rfT2Aw91rGw0k4KGzncH5pOFMK+3qMA0bEbAPIdkaQUc1EtEXns2KOz
	 RiSS+pMjMK0epkEEElIBixjbmRIxn4Wt8JL9vDYY+7AmxI9hUEP3d8t0O+WcnH7nm0KV9
	 fPEvaciYl+egG0dfD8OkRcvJc7EhqmOiIijm4z7MYPbt6Pmirs8Fh1uzD02XGH6RnbMc2
	 TW8SVLtlzR2KtsE0U3TNLmkg3KRE7S10jHwmYmAdlg0/wcLVCXJKzCVWvMgzsMHJz9a+D
	 Wpq0gmx6VdThTjn79pUQ+UaanKSNLGWwiW2F6sLa/TRvtd6PtJFyz56KvNfRVb4N4LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509361;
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
	bh=eYHedyDpQA6mEt2HtHG1yxhFSR2upgS3HKdBvoYgrFc=;
	b=iRQCStaIPJsxN8vj1yCycgLe4gu0SQrk+x2dmI435s3CmUok0joA6imdc/xJQZ9nrBA4
	 MgJSXAMq5yLIfs51w2VBEhzQr+exGHC0I7p0q7s+Y3ff1z/Tfld4//kkis7IJDxvilsg5
	 1AY6aBvxR72A4oNVLSC5ikYDhSnyeHqhsx/PYbCzzYFZ7cnttulneVl+RMygUsMIdj5Ve
	 fwj0uQnm1yb+XYp60bRZ32kasDp0QbxC8GTsLWdYnZKBI+oFceLddQjHQXQe8TDodjCpQ
	 BeAz9qto+DvUHobElWM8Cy9uJ8+BHP5TIxTdwi6u9qwBDN19kswc/2GsG9C7UAcpMgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UU715AVM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.20
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011020.outbound.protection.outlook.com [40.107.130.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76400606A6AE;
	Tue, 29 Dec 2026 01:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76400606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UU715AVM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WpOQVfai/28aFDMutZR2xKGvIh3OoM8Ek5RKk7K9+wXKyhy/uf767m0qm8D1YEzKoBcpHXABfdO5Zv8D/a6Y83pElTx3NUYw46Sk0EYAoS4XJ+76bEFo2BniA/DMKEIWToNFqrFDIKAaalCFAnCwhsJTCsvx72rNPACRSvRBG0Bxurp7j6DKtwinozGdlJTG2KTNCE2VihvWCeMDhUmyfe3scW8SCANxVkNpQC7rYmsgnX1Rbdt+so60ev8+njn31uSYQHJk9vrM0xbwkYwsD0IkP8wvTIwSPhFhqZPA1Y1nvlkaLxfgdePR1m92ciiJ+p49VOU8uaQAkdTz4FkWNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eYHedyDpQA6mEt2HtHG1yxhFSR2upgS3HKdBvoYgrFc=;
 b=FhD/HaTDBGn5HmP/n2hb/p6BLFKhpflOgsVr9GczRQ/q3bxlMN1J6fI9bNcI1o0iohRLbiFyLl25dCtanVe1N5nwB6Llrpd307/mwsqybD4fcHmu+wlHpI13Q6vYkC24M/nx5volgE+IEoIloOgW7ALTuEntRuoVvU5R0SHa5fX595xaJszK964v/6dJCtipBMm/G1aeIiTKz3kssKlxbLRAmzMJwmLLIveoWQWZJIUQ6FPU/k7oTSWtbufjuX0WEXqjrbeKp9RKjPofcOQWQUnRrJQwV8ypexhezJPWZ2k5lF9RGWEnV/rYDuP5O3ZZc8ljhpcGrWo+r13NrcP0sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eYHedyDpQA6mEt2HtHG1yxhFSR2upgS3HKdBvoYgrFc=;
 b=UU715AVMxV0IPvDA8oOSyQo/TKJMp537EDeXHF9o/j4hsjjix7TyKZmtQX+pu1YuZ6cTfQrpVuc7bEkdvEtTnb6sE8BB7W/ygUEg42MgYa87jeowUpOFzXIFmTZ9dOYy0eBtVQLhgV/tHgg+D5e/QnJeTtVLRJJoVcT5TN16Xjnt7VxoPjn3VTOzdR5rNa1QY3FGhlHrV+ZrAZ8dJ7AuhMvRY+5DLQXJuFz3FAddCj0NC48n7FnJwCkaWQhDmWdNKcVt1vAqNPV3I7vOWx6Tu/k9rCM73F/z8q1PfFLpSSvzoBKKFkXmBwqhu1kiZCc9ex+d4vJS0IZBLYixMZL2Vw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AM9PR04MB9016.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:52 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:52 +0000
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
Subject: [PATCH net 08/11] net: enetc: honour XDP buffer adjustments on XDP_TX
Date: Tue, 29 Dec 2026 10:00:19 +0800
Message-Id: <20261229020022.2017011-9-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0046.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::15)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AM9PR04MB9016:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1dd22c91-0b5f-45b3-bbf4-49b1faab190f
request-id: 50ae2d82-87dc-4196-df0b-08df654ede92
X-MS-Office365-Filtering-Correlation-Id: 50ae2d82-87dc-4196-df0b-08df654ede92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|19092799006|261223233116899003|22082099003|18002099003|921020|10067099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	kMH8WovAlcmIdAKtOfO+OQn9pb8SwzvX2JHekohSLL2+6Cp4THyrv8SG7p1cR8BBYEwKVApfjS6ajLs64AT2LFmd+jVRIFDjEVH8Gkb6gI8ZQILAjbxsK1MtzwuxrpvP+WfMLby/ZLFGHwsWp8pOjjLtArlLDSzW7Oi2Dg5zKylBQKKBYHCZ7UzdD+VpYxc6e9eJhKK28/I38cqO2lI4uFVS5E9Ykhts+D7VHLPMCnebgSIvqvkm6tKPXhPSOiaNvbC1BuiRZ78gQnUmpmfiYR3f6mCt/LCfk2Mk0Ol9b1usZKVbvcZhM59uOosCBw/Ksaa5zcd6b0SGegxQLaPStdE+rP2uls8DZCmXmY3OQY6UJnhsWpPqYalI4/fEw0tA9uSUXehKVN8oAszrhGvMOtaouDFgMsX40t5MuiYruJB275BiLHC53pJcE2kgyLwX0Tm1euhLiAL2Bt5E0dETGzbL0qcoc0XlYnh0b+TrrurJs42yOEcx66FwPdBaytEu5QP8aA9i5BwhrflAz0eaePj+wqciVnTfPuNzTQmejDz9gkxp2/dzmqF+/skxO5ielEuKowz7RFE+VA2+QfFMSpXKzqhTnR9yJpkCAeC4q5y1mOY9U1sPbQNKPS1yMBLgpdd+FVCT/Y6sFUc2X4WGWKODKjxXsdgA9FG0rKNNBmRiRpG3Cia9bAHeTVbHNCd8mugfJSXxrt+hUkn7kjhqgQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(19092799006)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?srzb5e/VXlfMlMobJUj4bMLz9MygGd8KQ/EBf7HHRZRFJd6sM7canNSPGUpj?=
 =?us-ascii?Q?oDHQlfvesMsZdC6oN7z8bcx+ERbrflmwIJrnBuyV5HpKvyXlHsVrPu8UBOvd?=
 =?us-ascii?Q?h6Xbi+fr7h+CqVnTP1mjrWIH4SQaFizhDppqxIt75WrsDqsj2q8WV6oHszot?=
 =?us-ascii?Q?id3bhv3NYlf5bl+zSaTTT9jIWzRHMCFECAl9EASr7etrhOqMDM0HzTsL4K81?=
 =?us-ascii?Q?CWoV1uht+oKUTcNeBFhDwjmbM/X/KssfRHVGXuYsykZwmxr2vKUlvj/PzeVS?=
 =?us-ascii?Q?vAjRF/cuBeRHgS8agEik99xFUKiX0HUu4uNva9zukzMJtL972qhcPT4V8G+s?=
 =?us-ascii?Q?I63LRv9GMGrO1t9tbPRlqU+InXph1jBjqih6jUD2vWSOND1LX+PJD0VKKg+b?=
 =?us-ascii?Q?I65Cm9j/2QUiUpAq2G/a6G/KPEIcR0PJYT91g4mcfPzxHhBC2TYxXEDlqHHY?=
 =?us-ascii?Q?/DewlcYuNzTW9fViKFqb9SupzC4DC9YsVyJGcRPwf1eiXzAbpsrmqg3QgDlr?=
 =?us-ascii?Q?3mKgoQezRjZobKBAYnU7W8nwp250jTMDmRzsw+3O4VJXaGz2M+NvVFKb+VZj?=
 =?us-ascii?Q?wSr9w0KusBHq5zubIa2fnSfIxBaNUJ9j3mBjRI4/cbUe+srSG0hx2ISXgNvT?=
 =?us-ascii?Q?0zxyL64f+PO+qmTZy2h+FQ1ERj98rs8M2hN83VClxqs+OY05umqKgg3D88ll?=
 =?us-ascii?Q?tGa5vWpglrxPx/pMcBqUXwF73c2tp1NDcXqJdBOqWfjQDoZWoDCH7Cd2XUe8?=
 =?us-ascii?Q?FU/7AJ7wXx/6LXi5QwVq8w7F54aAIXO926Efh5e1LeD8TMnW4TVVmGvzKS5k?=
 =?us-ascii?Q?2+BzUapbmg9fzJ9BJM6LDf258i1D5XQKZlucUxAyVINf3hroJejolhpS6MsR?=
 =?us-ascii?Q?rmxJxmNVls7ZQc9mSVwkXNSM56l2ToG7snc3W7qQSk+ZcreNezX9Da6obYOq?=
 =?us-ascii?Q?rMOKuaAimkH46ECU1uGanyG5I3BZRmYZ7ON2KYrHb50uL409Aowq6n1d0Jd0?=
 =?us-ascii?Q?2NfX3DNKcX25SBXWmTr/I/hi5XO5jJpNoyiMJq6iXnSrvvvXYta3AAdbzaqe?=
 =?us-ascii?Q?XIt5+TVBX/4g5z1XaXypF0s3VqlkWYERioaW9pm0/34nJMeWNg46u2aRFAf9?=
 =?us-ascii?Q?MpM+J27l8xtbDfHq8nIedAZAOBiBwR5g/0F9kh/XZBvrUlq03w/EcBp7k646?=
 =?us-ascii?Q?b9ujOmUBDQBTxjhMAB8LAaP0UBaIPjFkKH4LmdeNdJ4cR1sUWkNkhGgiW2bZ?=
 =?us-ascii?Q?HEG2aMzYE+yqNrZTnuyd2YG3Bkg5PoUDLsunExPRoIJgwDFHbjsznOQOf1tX?=
 =?us-ascii?Q?6ds8HXqAdCpVxYU964Tc9t52gBhYAcahI/7uOQt0+cMqzgERGeOmmQruU+SK?=
 =?us-ascii?Q?nKff9v4z3paKmfbjTJKq6PJf9vmHnngHTWUVow1be0atlL02fLTPzrj/kuI5?=
 =?us-ascii?Q?VqVQE/GWjqRZ/Oel267iTZbsnx615e1vcB6tnBpzmGI3cKBwsltHn2MbfLmh?=
 =?us-ascii?Q?NR6RwDUA9i+/fYKkUmAoHTK9I3X7fa24l2W1G8fjepESYx8q5fj5yFMoHicm?=
 =?us-ascii?Q?3ow9Wwu3V0LW5TLE+jei+P2az7KJYadVr2RPzWsNnwGwm8wX/DbDbf1RPFaK?=
 =?us-ascii?Q?hAF6/34Q6zwfBl6N5Cax/2Fv35QB79xEIHGtryZJpDdvkvkdsD9EM6rl2J7p?=
 =?us-ascii?Q?fhZHrIBL+PGeP5Px/wXTF6EmjO9ulNz13f+O9bqIQn5Y/mx6FnzgpqSbKHSw?=
 =?us-ascii?Q?G+l3slQUKq3cOgvmpU6mDul9BP8kRWuW2HZz2HO9fDWgtWN+hJOj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50ae2d82-87dc-4196-df0b-08df654ede92
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:52.8011
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4LDz6CUF5aP4zz95mDB8TMWb3Rk0lGtLfCUXMioqouUHQHgjCAHqxW+3D3wAUgRogxsJJ09ATZPTQz8bT++fFTXU1pjQegqOtz9hhfMvqO97aHPkJcQxf/Qzuk9N5tGZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB9016

From: Vladimir Oltean <vladimir.oltean@nxp.com>

On XDP_TX, enetc_rx_swbd_to_xdp_tx_swbd() builds the TX BDs out of
rx_swbd->page_offset and rx_swbd->len, which are set when the xdp_buff
is built, before running the BPF program. So any change made by the
program to the buffer geometry is ignored:

- bpf_xdp_adjust_head(), for example to strip an encapsulation header,
  has no effect, and the original packet is sent back.
- bpf_xdp_adjust_tail() has no effect on single-buffer frames, and on
  multi-buffer frames, a partially trimmed last frag is still sent in
  full.
- bpf_xdp_pull_data() moves data from the frags into the head buffer,
  possibly shifting the head data into the headroom first. Since we
  send all buffers at their old offsets and lengths, the frame is
  corrupted when the head data was shifted, or when a frag was pulled
  in its entirety.

Take the data offset and length of the head buffer from xdp_buff->data
and xdp_buff->data_end, and those of the frags from the skb_shared_info.
The RX software BDs of the frame correspond one to one to the frags, as
long as the BPF program has not released any frag entirely. Releasing
frags is broken in more ways than this, regardless of the XDP verdict,
and needs to be handled separately.

The area synced for the device must follow the new geometry too, and
it may now include the headroom, to which the BPF program may have
written.

The TX software BD's page_offset is used by enetc_recycle_xdp_tx_buff()
as the RX buffer offset when putting the page back into the RX ring.
It can no longer be used as such, but the RX buffer offset can be
recovered from it, since the TX data stays within the same half page.

rx_swbd->len was only used for XDP_TX, so remove it.

The XDP_TX path may now produce short frames, which will be handled by
a separate patch. In addition, when XDP removes an entire fragment, the
live fragment list shrinks but XDP_TX still walks the original RX
descriptors. It can use the wrong DMA mapping or emit extra TX
descriptors from stale entries, corrupting the frame. Address this in
a follow-up patch.

Fixes: 7ed2bc80074e ("net: enetc: add support for XDP_TX")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 46 ++++++++++++++------
 drivers/net/ethernet/freescale/enetc/enetc.h |  1 -
 2 files changed, 32 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index ffb2e492163a..dafb36f4b352 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -1271,14 +1271,19 @@ static void enetc_recycle_xdp_tx_buff(struct enetc_bdr *tx_ring,
 	struct enetc_rx_swbd rx_swbd = {
 		.dma = tx_swbd->dma,
 		.page = tx_swbd->page,
-		.page_offset = tx_swbd->page_offset,
 		.dir = tx_swbd->dir,
-		.len = tx_swbd->len,
 	};
 	struct enetc_bdr *rx_ring;
 
 	rx_ring = enetc_rx_ring_from_xdp_tx_ring(priv, tx_ring);
 
+	/* The BPF program may have moved the start of the TX data anywhere
+	 * within the half page, so restore the RX buffer offset.
+	 */
+	rx_swbd.page_offset = ALIGN_DOWN(tx_swbd->page_offset,
+					 ENETC_RXB_TRUESIZE) +
+			      rx_ring->buffer_offset;
+
 	if (likely(enetc_swbd_unused(rx_ring))) {
 		enetc_reuse_page(rx_ring, &rx_swbd);
 
@@ -1933,9 +1938,6 @@ static void enetc_map_rx_buff_to_xdp(struct enetc_bdr *rx_ring, int i,
 	struct enetc_rx_swbd *rx_swbd = enetc_get_rx_buff(rx_ring, i, size);
 	void *hard_start = page_address(rx_swbd->page) + rx_swbd->page_offset;
 
-	/* To be used for XDP_TX */
-	rx_swbd->len = size;
-
 	xdp_prepare_buff(xdp_buff, hard_start - rx_ring->buffer_offset,
 			 rx_ring->buffer_offset, size, false);
 }
@@ -1947,9 +1949,6 @@ static void enetc_add_rx_buff_to_xdp(struct enetc_bdr *rx_ring, int i,
 	struct enetc_rx_swbd *rx_swbd = enetc_get_rx_buff(rx_ring, i, size);
 	skb_frag_t *frag;
 
-	/* To be used for XDP_TX */
-	rx_swbd->len = size;
-
 	if (!xdp_buff_has_frags(xdp_buff)) {
 		xdp_buff_set_frags_flag(xdp_buff);
 		shinfo->xdp_frags_size = size;
@@ -1997,30 +1996,48 @@ static void enetc_build_xdp_buff(struct enetc_bdr *rx_ring, u32 bd_status,
 }
 
 /* Convert RX buffer descriptors to TX buffer descriptors. These will be
- * recycled back into the RX ring in enetc_clean_tx_ring.
+ * recycled back into the RX ring in enetc_clean_tx_ring. The data offset and
+ * length of each buffer are taken from the xdp_buff, because the BPF program
+ * may have changed them.
  */
 static int enetc_rx_swbd_to_xdp_tx_swbd(struct enetc_tx_swbd *xdp_tx_arr,
 					struct enetc_bdr *rx_ring,
+					struct xdp_buff *xdp_buff,
 					int rx_ring_first, int rx_ring_last)
 {
+	struct skb_shared_info *shinfo = xdp_get_shared_info_from_buff(xdp_buff);
 	int n = 0;
 
 	for (; rx_ring_first != rx_ring_last;
 	     n++, enetc_bdr_idx_inc(rx_ring, &rx_ring_first)) {
 		struct enetc_rx_swbd *rx_swbd = &rx_ring->rx_swbd[rx_ring_first];
 		struct enetc_tx_swbd *tx_swbd = &xdp_tx_arr[n];
+		unsigned int page_offset, len;
 
-		/* The BPF program may have written to the buffer */
+		if (n == 0) {
+			page_offset = xdp_buff->data -
+				      page_address(rx_swbd->page);
+			len = xdp_buff->data_end - xdp_buff->data;
+		} else {
+			skb_frag_t *frag = &shinfo->frags[n - 1];
+
+			page_offset = skb_frag_off(frag);
+			len = skb_frag_size(frag);
+		}
+
+		/* The BPF program may have written to the buffer, including
+		 * to the headroom, which was never synced for the CPU.
+		 */
 		dma_sync_single_range_for_device(rx_ring->dev, rx_swbd->dma,
-						 rx_swbd->page_offset,
-						 rx_swbd->len, rx_swbd->dir);
+						 page_offset, len,
+						 rx_swbd->dir);
 
 		/* No need to dma_map, we already have DMA_BIDIRECTIONAL */
 		tx_swbd->dma = rx_swbd->dma;
 		tx_swbd->dir = rx_swbd->dir;
 		tx_swbd->page = rx_swbd->page;
-		tx_swbd->page_offset = rx_swbd->page_offset;
-		tx_swbd->len = rx_swbd->len;
+		tx_swbd->page_offset = page_offset;
+		tx_swbd->len = len;
 		tx_swbd->is_dma_page = true;
 		tx_swbd->is_xdp_tx = true;
 		tx_swbd->is_eof = false;
@@ -2147,6 +2164,7 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
 
 			xdp_tx_bd_cnt = enetc_rx_swbd_to_xdp_tx_swbd(xdp_tx_arr,
 								     rx_ring,
+								     &xdp_buff,
 								     orig_i, i);
 
 			if (!enetc_xdp_tx(tx_ring, xdp_tx_arr, xdp_tx_bd_cnt)) {
diff --git a/drivers/net/ethernet/freescale/enetc/enetc.h b/drivers/net/ethernet/freescale/enetc/enetc.h
index d899703988a9..08ee0cc4f725 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.h
+++ b/drivers/net/ethernet/freescale/enetc/enetc.h
@@ -91,7 +91,6 @@ struct enetc_rx_swbd {
 	struct page *page;
 	u16 page_offset;
 	enum dma_data_direction dir;
-	u16 len;
 };
 
 /* ENETC overhead: optional extension BD + 1 BD gap */
-- 
2.34.1

