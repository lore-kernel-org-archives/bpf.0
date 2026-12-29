Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509321;
	b=KRuoxRKjKTZRjWh4TEJNgbAse0LKFBSSrt/zP/Ryjg9IRPBn/pUsDu2Vg13xtu0XxQZd
	 aP8EXC+M1pndQUhcTOjEH5VYaPVKW3jOtHFSes7ce16FP0nLjd9Abr92GM74djTqb+/e7
	 h2YhUJWwHw6SJs4U/lryXLgS1pXzMNyiQzJUMvgBe7MnNX6fmuMVz8rfQZ55pG2/Go07w
	 c1AmkWGMq8HNvWYrV/ik/OZh2EaD57UE3oOEf+MWhPbuICexM9JVz3VAMH3ZiuMgovI60
	 /dg9SCskWBldYYsafbW3+RefVkknA/kJtlgNF1AISFa70Mqcrq0K6gC2IcF5sHFMnSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509321;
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
	bh=bFxO9yyxdU+jLwuuGNAc0Qm9NRLK6a1LbNZBL+0V4+E=;
	b=4MPf3M5ZBeRpUqiIi2kOomrycAzWZeg8kwrKY1r/UbBdgOtp1pNRnlonJqfb1Jn9JTk5
	 F3F83RMoYjEUuOK/dMd/rtj6DK/XD7pEKDY6jdetgNK1Yt1NZTS31j1ZKZ7ppmSr9/hFt
	 frmL0dDdz09g0AFWhQ8Kcm02mK1bGzIEYZqjwrspftxBK0JmZyRblphRsQecBKIVPLTpt
	 PcvoYGeFB07Q+QT4cL/9ytvwYcj+rDe6ydXVe5DManq7usITiDR4SW0cYHqRv/ELsT2OQ
	 FFxTkRtKPOID3D7cWFxOYxNXWJXePelWoMNR9nQp9SiyjreVJzXbNN4qA1OhewDINQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HlE7NG44;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.11
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012011.outbound.protection.outlook.com [52.101.66.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E68606A335;
	Tue, 29 Dec 2026 01:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E68606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HlE7NG44
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RE+rNjv0AqMTqLsLlQDf1uJhBtrtr5maCoccA/8J0kaEAgPUa7Kjgn7gMoagkvd+Gb/N0GB4GKuGPmlgOKpex4Zbo6JjRs6lmpMdVYGut3ndEPBK5s38n9Nk1oLSxPZiD8jdfYvqyc2oOD5iNoiOm0rbzkuLs4/bQAXcNlsf7H5VVD2C+HenFL5W8JTgC3MtD/HKm3rvh+Uk/GCVw0eDeiQWvH3ke2KF40eXpAVHEpdgL+SopT1U8q/mMeHvqAORY+DSRCg/mfh0J75j5X92KHrmYe2vyvkwZ9eNRMA1weWHkWTsk9iv3rt4Vi8vgq/oCWr8IWjunue9b41RVzwa6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bFxO9yyxdU+jLwuuGNAc0Qm9NRLK6a1LbNZBL+0V4+E=;
 b=ESqbr2e/GKEmBI4J+BVO/4MWZiTuCRYfzpQrC34kJGMeNo2VzvBuH0Fh/pWslJ16+e0eQCdmPLL4KI3GJkxd/wBARNOkafpoX7Kr5hoyVf/ABjzOw0vdCQyMYKKbV8i3rQHaOIoip0F+NTieA5wkMG6CRRphE5OB49iCsM068QMkzKniKQMwGhR0PMKj/IT5CzS5iIxaYY+QFuwWuQZ16FViGRN7eifI6+SdF/BdMY0vVPfIrrAWuhV+C8jiatNPbTBKiA4kXjjeUiM58hd55SejSYuMq3WKnfIWA50bYrDfyTAnZb/pJWIAf9okmrmcNubKF+t3sUFZ6bQdOZvLfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bFxO9yyxdU+jLwuuGNAc0Qm9NRLK6a1LbNZBL+0V4+E=;
 b=HlE7NG4417EIM3IGu/+zoQXfFKIK969xCftNeHaVGJ+C4E2rBh+VlmXYtjxRui36Fg8+8Bmi+8COoxU4/CD+UHeHppotaIXcAXpKJ0788d333aAEmX+gE6QEx4fGX1apuD83oHvaCB/ecy+TWnxtJ9jP7TUTWjVZHI+nZOPHlEJDnQCO8B9Pi+We9v0UEjS9UHCJu17g1HAUckSkegcuadkWzhZVuQAJkEX3tuf3y/I4l/wCd1CCz10uZvnKADScFvAhPEdsZFuqbBlQOpT1GrshNysgwKy/3r+sOcw22Wz6eTCYNW9dhdQ0Dz0qEVpuJxjoSppfmV04skncpIsgoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB233694.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 01:55:16 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:55:16 +0000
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
Subject: [PATCH net 02/11] net: enetc: consistently track dropped frames in enetc_xdp_xmit()
Date: Tue, 29 Dec 2026 10:00:13 +0800
Message-Id: <20261229020022.2017011-3-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0135.apcprd02.prod.outlook.com
 (2603:1096:4:188::23) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB233694:EE_
X-MS-PublicTrafficType: Email
client-request-id: f1280088-82ee-4007-beff-40704b3b216a
request-id: 8335d541-f302-46f8-49a8-08df654ec914
X-MS-Office365-Filtering-Correlation-Id: 8335d541-f302-46f8-49a8-08df654ec914
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|261223233116899003|18002099003|22082099003|921020|10067099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|261102130727099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	pplgRVgg7ZAlfyaMZs5G99EzBJ9Tzdharn2pSa8Omz1BJH3G5dE1ap1k8+CxboRCPUHdhfN5Wl7FjFspT369KcRdqoZadivdw2lQjYk9tvzuH2Frigc6jQogxSZN9KYqLhV3YgRUkEYfLK+Fu882rMEwreBYA0V72MKKteHZfeCjo4tu4kZlgWcNTixD6o/FYir0qK5EiqBNA74UMrUYIHwPVCgEu078+qYc02cvjTYWPhFtsjNl/AtPOr3SfnKLHwXXHg2HKdjnPqr0e4XpAjSscjrSpDjtH7lSO8+2yKLrQW8W6ZoY/0Zz7KSF14Au0j6039btCo0fqaWzsa2SaQ62pO5rRfDM4W1Vo4ZZa5fRiwDNccINME/+YHz1Nxw905LMXTQJ1tPBUbSJorIuquFd7qMxEgOUF6Og5Qe3nJWVQC5VKHHM7lrrgw8WMy91qh0YZ3aDHvuw/6FYNLWWI5O5NONk7V1x7xBUp1IOAyU4UG7AVNT+tH2bWo4V5WorTpwmUA3HUkBYnVrru6M4n5s/PFLQWTZ6+i25MnLQ02O3Inwy6L2F4X27paPx52rJJ1Au8dNtZ1UfQQY345jlWSLxLk1HX32w2Fle2CKKkYnVJZKfQhKw5wKe+GhtK0SgpsiLHJDW3PbQZybcxCxxuuc+gXQMFVZfrcankLLGfcXYTylUNKVV58nF4rxBzTESCxKHkuWfpvpTmfNIejUQ7A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(921020)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(261102130727099003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?T6qNG0hYFv266xE0JOtzj+glUQb2SFHfaufRjfHuI0sAw2XstzYg6eCV/uKS?=
 =?us-ascii?Q?zbJ1CVnKlNu36aEFhESqdMnYOQedTSEhf6A9anCWNc2pG+BS7K/8papAxjuA?=
 =?us-ascii?Q?Xrv5nsroZI75O6OOFjGIYaazCcO1Ks7jsOGpe7rIRjwS6lzmwQkQ2UO+eMcF?=
 =?us-ascii?Q?OLnEAwNwgzculQP5CVE8BQh49CtTQqNOKTwmEffTRUh4illymyeR5Uc0h1xg?=
 =?us-ascii?Q?iDBcwNGypQH79KvQm66jYxW/RBXvhev9Dm6L3a7kIPC3wysHmqxubgp/siaL?=
 =?us-ascii?Q?tvKpv6moFiX+X7UTFO1Ua0DwOxMWFen9bEu196yHeGq5Uphcbltm0IO3KExf?=
 =?us-ascii?Q?ST2Z1OEPbwUSavwEEgM1fCKhiNSy5ZlyYbpXq/xtWhZBWvyrmqN5yHfc8WvN?=
 =?us-ascii?Q?iRpOozVzkhPvrKUpi+1CVtp2Iu77jI3feHvYom1Urk41vkVQaVkKUxFie9lg?=
 =?us-ascii?Q?zAnQTcwyEGFEqktlR4jjCjn5TesEYYrUrXkOO8cdsNqbDcBeCRFjtwhFjPlO?=
 =?us-ascii?Q?zEgbqn496UjLzlwOOWFcbcoFa7wyBZTQVH58mxwoWySnVR6rJRot/H3U20xW?=
 =?us-ascii?Q?vt4XorI2eYDdOmxIz49DQyGoJjCWvtOisbYMV7Icbb7QF2yXF4BbvayrTiDw?=
 =?us-ascii?Q?dz/gYbHu0s1qq0y7F6w+VvcIZFYuQoMfYeof/763nDJpVgiRb4utgCBk1BV0?=
 =?us-ascii?Q?uYdCzDKfO77mwPBpXJjAZ3NAwbN5Ui1KCUT1cf8zyYPLDLp0yPCw0pDbgZFq?=
 =?us-ascii?Q?OVn3TTU7X6kbwgRzrus07cZqzT8wFMEVAjoKEDh80689gcLSPKnVSVBqLYVL?=
 =?us-ascii?Q?f+dxUGIcM1TQ+tLi4gpgdvhvijvNqPBKG/OigYqjnmU0vkaNLFdughJ2De8j?=
 =?us-ascii?Q?vWyjuC4yyYLFFjSjcYE28hGo6BcezQstDnH04BRg6FEtgsURepo5iFyb3yfD?=
 =?us-ascii?Q?JBNtLJSrk5llYkG+AErXMyhdU6A8GKbYjL/uMIbiP1GdZgDh69Q2+9Fzx+6+?=
 =?us-ascii?Q?Ewrs1qYvyIOSweJaekaYUwSkUGMBm7wmXG/Ym0UzBzo88kYVc5iL0dTTbvUK?=
 =?us-ascii?Q?eMDp6RnqWpfDRiYeJJ3yjOUX+Ch+ytt5j8+7/UhvihecRruC0hyKYKtY+V34?=
 =?us-ascii?Q?yQTgI5weiMDHHzg2cKRva9wvBkQtXB+qRJNzJnuNS5/w7jkkVqGFnVUGl9Kb?=
 =?us-ascii?Q?7OxsBHHg8X7s+Nx5IQu/J21PaQNXN0KrODYo2mCSW8YfF9sK8nzLjoCq86rI?=
 =?us-ascii?Q?D7CM9acVcUSMVVqNmqRnG+6oTZWJEREwp9+f8pzivNXsUZxV+Y4UmREWGsHi?=
 =?us-ascii?Q?FiO0Gp+9RMVVfUhNgj2QMe/brzguUNvTGTrpe14QZx/P/doqCSgTCiHb0yE1?=
 =?us-ascii?Q?WbSSM7m/t2Gt0Dks37e8fEQ4/qid4bIH/ppnJH9Z435dLA9kDYdf0bCCCObO?=
 =?us-ascii?Q?kTGycd34ZqDaJnZ5BeGelP03HyruHvTuBh8Vn8EMGdmIYNg5OIF5axmSSBwV?=
 =?us-ascii?Q?MfAvTI03gW1CA5uCi4WFo3eI3tzeHIxkxNJQsDnGn4eWnFtbxrYYHaNC7sLb?=
 =?us-ascii?Q?jh2qP4Rd8mp3kuygrvVtHaJmHqEwEkUGEvmRK77rRJPbRQXgnKUmdjO/f5K1?=
 =?us-ascii?Q?ktTnsNycdTC2tOmQ2OhrXIM3IwVi4FaBwGls9vvH9lYlRwgloBfXmP23K8eG?=
 =?us-ascii?Q?yQSvwLlp1MlYDZ6k2izBsMLR6LgqW7SlcL536hGFXlnQL/8GfZh+oo0R4TUk?=
 =?us-ascii?Q?GFtSSVuLqIYZ8ggRej1pmLRfZ1CTbQ9a3Bi61Sd1fdJlc8VdSwvS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8335d541-f302-46f8-49a8-08df654ec914
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:55:16.6373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ATcqXS20k68HDSR1Qa11PTerCG6aUkJ7QgFVcDhwXr1xNV1/ITbROMRc410tC4lMSklpx4XvHca6UxB8QAUkzABjPcSMCfe4IWRqSKO5NYNAJ41vKEzBDIsMWbmC9wMQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB233694

From: Vladimir Oltean <vladimir.oltean@nxp.com>

2 distinct classes of problems:
(a) the following events from enetc_xdp_xmit() will result in the frames
    being silently dropped without any counter tracking that action:
    - failures in enetc_xdp_frame_to_xdp_tx_swbd(),
    - frames split across too many buffers
    - frames enqueued while the interface is down
    Similar to how enetc_xdp_tx() increments xdp_tx_drops, let's reuse
    this ethtool counter for the above cases too.
(b) enetc_xdp_tx() failures increment xdp_tx_drops by 1, but that is not
    necessarily correct. Wei Fang points out that on .ndo_xdp_xmit()
    failure, bq_xmit_all() drops all remaining frames from the batch,
    not just the current one. So we should in any case increment the
    xdp_tx_drops counter by the remainder, not just by 1.

XDP_TX and enetc_xdp_xmit() can use the same TX ring concurrently. Leave
TX ring serialization to a separate patch. To avoid lost counter updates,
use atomic_long_t for xdp_tx and xdp_tx_drops, and read both counters
atomically when reporting ethtool statistics.

A limitation that remains is that the xdp_tx_drops ethtool statistics
counter (already) tracks XDP_TX and XDP_REDIRECT drops in the same
value. We should distinguish between these at some point, but that is an
ABI change and is out of scope for a bug fix.

Fixes: 9d2b68cc108d ("net: enetc: add support for XDP_REDIRECT")
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c  | 31 ++++++++++++-------
 drivers/net/ethernet/freescale/enetc/enetc.h  |  4 +--
 .../ethernet/freescale/enetc/enetc_ethtool.c  |  4 +--
 3 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index d3f97c5d6887..c6b654ca2ff4 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -1873,15 +1873,18 @@ int enetc_xdp_xmit(struct net_device *ndev, int num_frames,
 	struct enetc_bdr *tx_ring;
 	int xdp_tx_bd_cnt, i, k;
 	int xdp_tx_frm_cnt = 0;
+	int err = 0;
+
+	tx_ring = priv->xdp_tx_ring[smp_processor_id()];
 
 	if (unlikely(test_bit(ENETC_TX_DOWN, &priv->flags) ||
-		     !netif_carrier_ok(ndev)))
-		return -ENETDOWN;
+		     !netif_carrier_ok(ndev))) {
+		err = -ENETDOWN;
+		goto out;
+	}
 
 	enetc_lock_mdio();
 
-	tx_ring = priv->xdp_tx_ring[smp_processor_id()];
-
 	prefetchw(ENETC_TXBD(*tx_ring, tx_ring->next_to_use));
 
 	for (k = 0; k < num_frames; k++) {
@@ -1902,7 +1905,6 @@ int enetc_xdp_xmit(struct net_device *ndev, int num_frames,
 			for (i = 0; i < xdp_tx_bd_cnt; i++)
 				enetc_unmap_tx_buff(tx_ring,
 						    &xdp_redirect_arr[i]);
-			tx_ring->stats.xdp_tx_drops++;
 			break;
 		}
 
@@ -1912,11 +1914,15 @@ int enetc_xdp_xmit(struct net_device *ndev, int num_frames,
 	if (unlikely((flags & XDP_XMIT_FLUSH) || k != xdp_tx_frm_cnt))
 		enetc_update_tx_ring_tail(tx_ring);
 
-	tx_ring->stats.xdp_tx += xdp_tx_frm_cnt;
-
 	enetc_unlock_mdio();
 
-	return xdp_tx_frm_cnt;
+out:
+	atomic_long_add(xdp_tx_frm_cnt, &tx_ring->stats.xdp_tx);
+	if (unlikely(num_frames > xdp_tx_frm_cnt))
+		atomic_long_add(num_frames - xdp_tx_frm_cnt,
+				&tx_ring->stats.xdp_tx_drops);
+
+	return err ?: xdp_tx_frm_cnt;
 }
 EXPORT_SYMBOL_GPL(enetc_xdp_xmit);
 
@@ -2129,7 +2135,7 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
 			tx_ring = priv->xdp_tx_ring[rx_ring->index];
 			if (unlikely(test_bit(ENETC_TX_DOWN, &priv->flags))) {
 				enetc_xdp_drop(rx_ring, orig_i, i);
-				tx_ring->stats.xdp_tx_drops++;
+				atomic_long_inc(&tx_ring->stats.xdp_tx_drops);
 				break;
 			}
 
@@ -2139,9 +2145,8 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
 
 			if (!enetc_xdp_tx(tx_ring, xdp_tx_arr, xdp_tx_bd_cnt)) {
 				enetc_xdp_drop(rx_ring, orig_i, i);
-				tx_ring->stats.xdp_tx_drops++;
+				atomic_long_inc(&tx_ring->stats.xdp_tx_drops);
 			} else {
-				tx_ring->stats.xdp_tx++;
 				rx_ring->xdp.xdp_tx_in_flight += xdp_tx_bd_cnt;
 				xdp_tx_frm_cnt++;
 				/* The XDP_TX enqueue was successful, so we
@@ -2186,8 +2191,10 @@ static int enetc_clean_rx_ring_xdp(struct enetc_bdr *rx_ring,
 		enetc_lock_mdio();
 	}
 
-	if (xdp_tx_frm_cnt)
+	if (xdp_tx_frm_cnt) {
+		atomic_long_add(xdp_tx_frm_cnt, &tx_ring->stats.xdp_tx);
 		enetc_update_tx_ring_tail(tx_ring);
+	}
 
 	if (cleaned_cnt > rx_ring->xdp.xdp_tx_in_flight)
 		enetc_refill_rx_ring(rx_ring, enetc_bd_unused(rx_ring) -
diff --git a/drivers/net/ethernet/freescale/enetc/enetc.h b/drivers/net/ethernet/freescale/enetc/enetc.h
index 303aaeec5545..d899703988a9 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.h
+++ b/drivers/net/ethernet/freescale/enetc/enetc.h
@@ -112,8 +112,8 @@ struct enetc_ring_stats {
 	unsigned long bytes;
 	unsigned long rx_alloc_errs;
 	unsigned long xdp_drops;
-	unsigned long xdp_tx;
-	unsigned long xdp_tx_drops;
+	atomic_long_t xdp_tx;
+	atomic_long_t xdp_tx_drops;
 	unsigned long xdp_redirect;
 	unsigned long xdp_redirect_failures;
 	unsigned long recycles;
diff --git a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
index e9d385fd0929..0b26ade8ba80 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
@@ -407,8 +407,8 @@ static void enetc_get_ethtool_stats(struct net_device *ndev,
 
 	for (i = 0; i < priv->num_tx_rings; i++) {
 		data[o++] = priv->tx_ring[i]->stats.packets;
-		data[o++] = priv->tx_ring[i]->stats.xdp_tx;
-		data[o++] = priv->tx_ring[i]->stats.xdp_tx_drops;
+		data[o++] = atomic_long_read(&priv->tx_ring[i]->stats.xdp_tx);
+		data[o++] = atomic_long_read(&priv->tx_ring[i]->stats.xdp_tx_drops);
 		data[o++] = priv->tx_ring[i]->stats.win_drop;
 	}
 
-- 
2.34.1

